using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Web.Services;
using System.Configuration;
using System.Diagnostics;
using System.Data;

public partial class User_User_UI_ChatSirvice : System.Web.UI.Page
{
    private static int senderID;

    protected void Page_Load(object sender, EventArgs e)
    {

    }

    [WebMethod]
    public static List<Message> GetMessages()
    {
        List<Message> messages = new List<Message>();
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = @"SELECT Messages.*, TaiKhoan.TenDangNhap
                         FROM Messages
                         INNER JOIN TaiKhoan ON Messages.SenderID = TaiKhoan.TaiKhoanID
                         ORDER BY Messages.Timestamp";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                con.Open();
                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        Message message = new Message();

                        if (!reader.IsDBNull(reader.GetOrdinal("SenderID")))
                        {
                            message.SenderID = reader.GetInt32(reader.GetOrdinal("SenderID"));
                        }
                        else
                        {
                            message.SenderID = 0;
                        }

                        if (!reader.IsDBNull(reader.GetOrdinal("ReceiverID")))
                        {
                            message.ReceiverID = reader.GetInt32(reader.GetOrdinal("ReceiverID"));
                        }
                        else
                        {
                            message.ReceiverID = 0; 
                        }

                        if (!reader.IsDBNull(reader.GetOrdinal("MessageText")))
                        {
                            message.MessageText = reader.GetString(reader.GetOrdinal("MessageText"));
                        }
                        else
                        {
                            message.MessageText = ""; 
                        }

                        if (!reader.IsDBNull(reader.GetOrdinal("Timestamp")))
                        {
                            message.Timestamp = reader.GetDateTime(reader.GetOrdinal("Timestamp"));
                        }
                        else
                        {
                            message.Timestamp = DateTime.MinValue; 
                        }

                        message.SenderUsername = (string)reader["TenDangNhap"];
                        messages.Add(message);
                    }

                }
            }
        }

        return messages;
    }

    [WebMethod(EnableSession = true)]
    public static void SendMessage(string messageText)
    {
        try
        {
            int senderID = HttpContext.Current.Session["TaiKhoanID"] != null ? (int)HttpContext.Current.Session["TaiKhoanID"] : 0;
            if (senderID == 0)
            {
                throw new Exception("User not logged in or session expired.");
            }

            string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                // Lấy danh sách tất cả người dùng có loại tài khoản là admin hoặc nhân viên
                string query = "SELECT TaiKhoanID FROM TaiKhoan WHERE LoaiTaiKhoanID IN (1, 2)";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    con.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    while (reader.Read())
                    {
                        int receiverID = (int)reader["TaiKhoanID"];
                        AddMessage(senderID, receiverID, messageText);
                        break;
                    }
                }
            }

            System.Diagnostics.Debug.WriteLine("Message sent successfully: " + messageText);
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("Error sending message: " + ex.Message);
            throw;
        }
    }

    private static void AddMessage(int senderID, int receiverID, string messageText)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string getSenderUsernameQuery = "SELECT TenDangNhap FROM TaiKhoan WHERE TaiKhoanID = @SenderID";
            string senderUsername = string.Empty;

            using (SqlCommand getSenderUsernameCmd = new SqlCommand(getSenderUsernameQuery, con))
            {
                getSenderUsernameCmd.Parameters.AddWithValue("@SenderID", senderID);
                con.Open();
                senderUsername = (string)getSenderUsernameCmd.ExecuteScalar();
                con.Close();
            }

            // Chèn tin nhắn vào bảng Messages
            string insertMessageQuery = "INSERT INTO Messages (SenderID, ReceiverID, MessageText, Timestamp, ReceiverType, SenderUsername) VALUES (@SenderID, @ReceiverID, @MessageText, @Timestamp, @ReceiverType, @SenderUsername)";
            using (SqlCommand insertMessageCmd = new SqlCommand(insertMessageQuery, con))
            {
                insertMessageCmd.Parameters.AddWithValue("@SenderID", senderID);
                insertMessageCmd.Parameters.AddWithValue("@ReceiverID", receiverID);
                insertMessageCmd.Parameters.AddWithValue("@MessageText", messageText);
                insertMessageCmd.Parameters.AddWithValue("@Timestamp", DateTime.Now);
                insertMessageCmd.Parameters.AddWithValue("@ReceiverType", GetReceiverType(receiverID));
                insertMessageCmd.Parameters.AddWithValue("@SenderUsername", senderUsername);

                con.Open();
                insertMessageCmd.ExecuteNonQuery();
            }
        }
    }
    private static string GetReceiverType(int receiverID)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;
        string receiverType = "";

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "SELECT LoaiTaiKhoanID FROM TaiKhoan WHERE TaiKhoanID = @ReceiverID";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@ReceiverID", receiverID);
                con.Open();
                int loaiTaiKhoanID = (int)cmd.ExecuteScalar();
                // Xác định loại người nhận dựa trên loại tài khoản của họ
                if (loaiTaiKhoanID == 1)
                {
                    receiverType = "Admin";
                }
                else if (loaiTaiKhoanID == 2)
                {
                    receiverType = "Nhân viên";
                }
            }
        }

        return receiverType;
    }
    public class Message
    {
        public int SenderID { get; set; }
        public int ReceiverID { get; set; }
        public string MessageText { get; set; }
        public DateTime Timestamp { get; set; }
        public string SenderUsername { get; set; }
    }

    private static void InsertMessage(int senderID, int receiverID, string messageText)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["HTQLBHConnectionString"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "INSERT INTO Messages (SenderID, ReceiverID, MessageText, Timestamp) VALUES (@SenderID, @ReceiverID, @MessageText, @Timestamp)";
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@SenderID", senderID);
                cmd.Parameters.AddWithValue("@ReceiverID", receiverID);
                cmd.Parameters.AddWithValue("@MessageText", messageText);
                cmd.Parameters.AddWithValue("@Timestamp", DateTime.Now);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }


    [WebMethod(EnableSession = true)]
    public static bool IsUserLoggedIn()
    {
        return HttpContext.Current.Session["TaiKhoanID"] != null;
    }
}

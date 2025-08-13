using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace SmartHometest
{
    public partial class ManageRoom : System.Web.UI.Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["SmartHomeDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadRooms();
            }
        }

        private void LoadRooms()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter("SELECT RoomId, RoomType FROM Room", conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                ddlRooms.DataSource = dt;
                ddlRooms.DataTextField = "RoomType";
                ddlRooms.DataValueField = "RoomId";
                ddlRooms.DataBind();
                ddlRooms.Items.Insert(0, new ListItem("Select Room", "0"));
            }
        }

        protected void btnAddRoom_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("INSERT INTO Room (RoomType, RoomSize, HouseId) VALUES (@Type, @Size, 1)", conn);
                cmd.Parameters.AddWithValue("@Type", txtRoomType.Text);
                cmd.Parameters.AddWithValue("@Size", txtRoomSize.Text);
                cmd.ExecuteNonQuery();
            }
            LoadRooms();
        }

        protected void ddlRooms_SelectedIndexChanged(object sender, EventArgs e)
        {
            string roomId = ddlRooms.SelectedValue;
            if (roomId != "0")
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    SqlCommand cmd = new SqlCommand("SELECT DeviceId, DeviceName, Status FROM Device WHERE RoomId = @RoomId", conn);
                    cmd.Parameters.AddWithValue("@RoomId", roomId);
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvDevices.DataSource = dt;
                    gvDevices.DataBind();
                }
            }
            else
            {
                gvDevices.DataSource = null;
                gvDevices.DataBind();
            }
        }

        protected void btnToggle_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;
            string deviceId = btn.CommandArgument;
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("UPDATE Device SET Status = CASE WHEN Status = 'On' THEN 'Off' ELSE 'On' END WHERE DeviceId = @DeviceId", conn);
                cmd.Parameters.AddWithValue("@DeviceId", deviceId);
                cmd.ExecuteNonQuery();
            }
            ddlRooms_SelectedIndexChanged(sender, e);
        }
    }
}
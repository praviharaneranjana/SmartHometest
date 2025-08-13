using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace SmartHometest
{
    public partial class ManageDevice : System.Web.UI.Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["SmartHomeDB"].ConnectionString;

        

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDevices();
                LoadRooms();
            }
        }

        private void LoadDevices()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter("SELECT DeviceId, DeviceName, DeviceType, Status FROM Device", conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvDevices.DataSource = dt;
                gvDevices.DataBind();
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
            }
        }

        protected void btnAddDevice_Click(object sender, EventArgs e)
        {


            if (string.IsNullOrEmpty(txtDeviceName.Text) || string.IsNullOrEmpty(txtDeviceType.Text) || string.IsNullOrEmpty(ddlRooms.SelectedValue))
            {
                Response.Write("Please fill all fields and select a room.");
                return;
            }

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("INSERT INTO Device (DeviceName, DeviceType, RoomId) VALUES (@Name, @Type, @RoomId)", conn);
                cmd.Parameters.AddWithValue("@Name", txtDeviceName.Text);
                cmd.Parameters.AddWithValue("@Type", txtDeviceType.Text);
                cmd.Parameters.AddWithValue("@RoomId", ddlRooms.SelectedValue);
                cmd.ExecuteNonQuery();
            }
            LoadDevices();
        }

            protected void gvDevices_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvDevices.EditIndex = e.NewEditIndex;
            LoadDevices();
        }

        protected void gvDevices_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvDevices.EditIndex = -1;
            LoadDevices();
        }

        protected void gvDevices_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            GridViewRow row = gvDevices.Rows[e.RowIndex];
            string deviceName = ((TextBox)row.Cells[0].Controls[0]).Text;
            string deviceType = ((TextBox)row.Cells[1].Controls[0]).Text;
            string status = ((TextBox)row.Cells[2].Controls[0]).Text;


            int deviceId = Convert.ToInt32(gvDevices.DataKeys[e.RowIndex].Value);

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(
                    "UPDATE Device SET DeviceName=@Name, DeviceType=@Type, Status=@Status WHERE DeviceId=@Id", conn);
                cmd.Parameters.AddWithValue("@Name", deviceName);
                cmd.Parameters.AddWithValue("@Type", deviceType);
                cmd.Parameters.AddWithValue("@Status", status);
                cmd.Parameters.AddWithValue("@Id", deviceId);
                cmd.ExecuteNonQuery();
            }

            gvDevices.EditIndex = -1;
            LoadDevices();
        }

        private int GetDeviceIdByName(string deviceName)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("SELECT DeviceId FROM Device WHERE DeviceName = @Name", conn);
                cmd.Parameters.AddWithValue("@Name", deviceName);
                return Convert.ToInt32(cmd.ExecuteScalar());
            }
        }

    }
}

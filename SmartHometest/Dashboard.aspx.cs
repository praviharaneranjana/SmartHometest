using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace SmartHometest
{
    public partial class Dashboard : System.Web.UI.Page
    {
        
        private string connectionString = ConfigurationManager.ConnectionStrings["SmartHomeDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadStats();
                LoadRooms();

                LoadEnergyPerType();
            }
        }

        
        private void LoadStats()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();

                // Rooms counT
                SqlCommand cmdRooms = new SqlCommand("SELECT COUNT(*) FROM Room", conn);
                lblRoomCount.Text = cmdRooms.ExecuteScalar()?.ToString() ?? "0";

                // Devices count
                SqlCommand cmdDevices = new SqlCommand("SELECT COUNT(*) FROM Device", conn);
                lblDeviceCount.Text = cmdDevices.ExecuteScalar()?.ToString() ?? "0";

                // Residents count
                SqlCommand cmdResidents = new SqlCommand("SELECT COUNT(*) FROM Resident", conn);
                lblResidentCount.Text = cmdResidents.ExecuteScalar()?.ToString() ?? "0";

                // T energyconsumption
                SqlCommand cmdEnergy = new SqlCommand("SELECT ISNULL(SUM(EnergyConsumption), 0) FROM DeviceUsage", conn);
                lblEnergyTotal.Text = cmdEnergy.ExecuteScalar()?.ToString() + " kWh";

                // on devices
                SqlCommand cmdActive = new SqlCommand("SELECT COUNT(*) FROM Device WHERE Status = 1", conn);

                lblActiveDevices.Text = cmdActive.ExecuteScalar()?.ToString() ?? "0";
            }
        }

        private void LoadRooms()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("SELECT RoomID, RoomType FROM Room", conn);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                ddlRooms.DataSource = dt;
                ddlRooms.DataTextField = "RoomType";
                ddlRooms.DataValueField = "RoomID";
                ddlRooms.DataBind();

                ddlRooms.Items.Insert(0, new ListItem("-- Select Room --", ""));
            }
        }
        protected void btnToggle_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;
            int deviceId = Convert.ToInt32(btn.CommandArgument);

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();

               
                SqlCommand cmdGet = new SqlCommand("SELECT Status FROM Device WHERE DeviceId = @DeviceId", conn);
                cmdGet.Parameters.AddWithValue("@DeviceId", deviceId);
                bool currentStatus = Convert.ToBoolean(cmdGet.ExecuteScalar());

                // Toggle 
                SqlCommand cmdUpdate = new SqlCommand("UPDATE Device SET Status = @Status WHERE DeviceId = @DeviceId", conn);
                cmdUpdate.Parameters.AddWithValue("@Status", !currentStatus);
                cmdUpdate.Parameters.AddWithValue("@DeviceId", deviceId);
                cmdUpdate.ExecuteNonQuery();
            }

            // Refresh 
            ddlRooms_SelectedIndexChanged(null, null);
        }
        protected void ddlRooms_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(ddlRooms.SelectedValue))
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    SqlCommand cmd = new SqlCommand("SELECT DeviceId, DeviceName, CASE WHEN Status = 1 THEN 'On' ELSE 'Off' END AS Status FROM Device WHERE RoomID = @RoomID", conn);
                    cmd.Parameters.AddWithValue("@RoomID", ddlRooms.SelectedValue);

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
      protected void btnGenerateReport_Click(object sender, EventArgs e)
        {
            string startDate = txtStartDate.Text;
            string endDate = txtEndDate.Text;

            if (!string.IsNullOrEmpty(startDate) && !string.IsNullOrEmpty(endDate))
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    SqlCommand cmd = new SqlCommand(@"
                        SELECT R.ResidentName, D.DeviceName, RM.RoomType, DU.UsageStart, DU.UsageEnd, DU.EnergyConsumption
                        FROM DeviceUsage DU
                        JOIN Device D ON DU.DeviceId = D.DeviceId
                        JOIN Resident R ON DU.ResidentId = R.ResidentId
                        JOIN Room RM ON D.RoomId = RM.RoomId
                        WHERE DU.UsageStart >= @Start AND DU.UsageEnd <= @End", conn);

                    cmd.Parameters.AddWithValue("@Start", startDate);
                    cmd.Parameters.AddWithValue("@End", endDate);

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    gvUsageReport.DataSource = dt;
                    gvUsageReport.DataBind();
                }
            }
            else
            {
                gvUsageReport.DataSource = null;
                gvUsageReport.DataBind();
            }
        }

        // t energy 
        private void LoadEnergyPerType()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter(@"
                    SELECT D.DeviceType, SUM(DU.EnergyConsumption) AS TotalEnergy
                    FROM DeviceUsage DU
                    JOIN Device D ON DU.DeviceId = D.DeviceId
                    GROUP BY D.DeviceType", conn);

                DataTable dt = new DataTable();
                da.Fill(dt);

                rptEnergyPerType.DataSource = dt;
                rptEnergyPerType.DataBind();
            }
        }

       
        protected void ManageRoom_Click(object sender, EventArgs e) => Response.Redirect("ManageRoom.aspx");
        protected void ManageDevice_Click(object sender, EventArgs e) => Response.Redirect("ManageDevice.aspx");
        protected void AddDevice_Click(object sender, EventArgs e) => Response.Redirect("AddDevice.aspx");
        protected void ManageResident_Click(object sender, EventArgs e) => Response.Redirect("ManageResident.aspx");
        protected void ViewUsage_Click(object sender, EventArgs e) => Response.Redirect("ViewUsage.aspx");
    }
}

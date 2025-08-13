using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.DataVisualization.Charting;

namespace SmartHometest
{
    public partial class ViewUsage : System.Web.UI.Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["SmartHomeDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDevices();
            }
        }

        private void LoadDevices()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter("SELECT DeviceId, DeviceName FROM Device", conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                ddlDevices.DataSource = dt;
                ddlDevices.DataTextField = "DeviceName";
                ddlDevices.DataValueField = "DeviceId";
                ddlDevices.DataBind();
                ddlDevices.Items.Insert(0, new System.Web.UI.WebControls.ListItem("-- Select Device --", ""));
            }
        }

        protected void ddlDevices_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(ddlDevices.SelectedValue))
            {
                LoadUsageChart();
                LoadUsageTable();
            }
        }

        private void LoadUsageChart()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter(@"
                    SELECT CONVERT(varchar(10), UsageTime, 120) AS UsageDate, COUNT(*) AS UsageCount
                    FROM DeviceUsage
                    WHERE DeviceId = @DeviceId
                    GROUP BY CONVERT(varchar(10), UsageTime, 120)
                    ORDER BY UsageDate", conn);
                da.SelectCommand.Parameters.AddWithValue("@DeviceId", ddlDevices.SelectedValue);
                DataTable dt = new DataTable();
                da.Fill(dt);

                usageChart.Series["UsageSeries"].Points.Clear();
                foreach (DataRow row in dt.Rows)
                {
                    usageChart.Series["UsageSeries"].Points.AddXY(row["UsageDate"].ToString(), Convert.ToInt32(row["UsageCount"]));
                }
            }
        }

        private void LoadUsageTable()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter(@"
                    SELECT u.UsageTime, r.ResidentName
                    FROM DeviceUsage u
                    INNER JOIN Resident r ON u.ResidentId = r.ResidentId
                    WHERE u.DeviceId = @DeviceId
                    ORDER BY u.UsageTime DESC", conn);
                da.SelectCommand.Parameters.AddWithValue("@DeviceId", ddlDevices.SelectedValue);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvUsage.DataSource = dt;
                gvUsage.DataBind();
            }
        }
    }
}

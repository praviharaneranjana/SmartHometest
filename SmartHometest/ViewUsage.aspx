<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewUsage.aspx.cs" Inherits="SmartHometest.ViewUsage" %>

<%@ Register Assembly="System.Web.DataVisualization, Version=4.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35"
    Namespace="System.Web.UI.DataVisualization.Charting" TagPrefix="asp" %>


<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Device Usage</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: linear-gradient(to bottom, #111b34 0%, #647288 100%);
            color: #fff;
        }
        .top-bar {
            background-color: #224a68;
            padding: 10px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .logo { font-size: 24px; font-weight: bold; }
        .sidebar {
            background-color: #224a68;
            width: 200px;
            position: fixed;
            height: 100%;
            padding: 20px;
        }
        .sidebar a {
            display: block;
            color: white;
            padding: 10px;
            text-decoration: none;
            border-radius: 5px;
        }
        .sidebar a:hover {
            background-color: #3c7196;
        }
        .main {
            margin-left: 220px;
            padding: 20px;
            background-color: rgba(36, 74, 104, 0.8);
            min-height: 100vh;
        }
        .usage-grid {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        .usage-grid th, .usage-grid td {
            padding: 10px;
            border: 1px solid #647288;
            text-align: center;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="top-bar">
            <div class="logo">SHMS</div>
            <div class="title">Smart Home Control Panel</div>
        </div>

        <div class="sidebar">
            <a href="Dashboard.aspx">Dashboard</a>
            <a href="ManageRoom.aspx">Manage Room</a>
            <a href="ManageDevice.aspx">Manage Device</a>
            <a href="ManageResident.aspx">Manage Resident</a>
            <a href="ViewUsage.aspx">View Usage</a>
        </div>

        <div class="main">
            <h2>Device Usage</h2>
            <asp:DropDownList ID="ddlDevices" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlDevices_SelectedIndexChanged"></asp:DropDownList>

            <asp:Chart ID="usageChart" runat="server" Width="800px" Height="400px">
                <Series>
                    <asp:Series Name="UsageSeries" ChartType="Column"></asp:Series>
                </Series>
                <ChartAreas>
                    <asp:ChartArea Name="MainArea"></asp:ChartArea>
                </ChartAreas>
            </asp:Chart>

            <asp:GridView ID="gvUsage" runat="server" CssClass="usage-grid" AutoGenerateColumns="true"></asp:GridView>
        </div>
    </form>
</body>
</html>

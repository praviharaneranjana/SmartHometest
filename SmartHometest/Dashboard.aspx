<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="SmartHometest.Dashboard" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Smart Home Dashboard</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: linear-gradient(to bottom, #111b34 0%, #647288 100%);
            color: #fff;
        }
        .top-bar {
            background-color: #224a68;
            color: white;
            padding: 10px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .logo { font-size: 24px; font-weight: bold; }
        .user-info { display: flex; align-items: center; gap: 10px; }
        .user-info img { width: 30px; height: 30px; border-radius: 50%; }
        .sidebar {
            background-color: #224a68;
            color: white;
            width: 200px;
            position: fixed;
            height: 100%;
            padding: 20px;
            box-shadow: 2px 0 5px rgba(0,0,0,0.2);
        }
        .sidebar a { display: block; color: white; padding: 10px; text-decoration: none; border-radius: 5px; }
        .sidebar a:hover { background-color: #3c7196; color: #bcdbe9; }
        .main {
            margin-left: 220px;
            padding: 20px;
            background-color: rgba(36, 74, 104, 0.8);
            min-height: 100vh;
        }
        .welcome { font-size: 20px; margin-bottom: 20px; }
        .stats-container, .actions-container, .energy-per-type {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 20px;
            margin-bottom: 40px;
        }
        .stat-tile, .action-tile, .energy-tile {
            padding: 15px;
            border-radius: 5px;
            color: white;
            text-align: center;
            box-shadow: 0 2px 5px rgba(0,0,0,0.2);
            transition: opacity 0.3s;
        }
        .stat-tile:hover, .action-tile:hover, .energy-tile:hover { opacity: 0.9; }
        .stat-number { font-size: 32px; font-weight: bold; }
        .stat-icon { font-size: 24px; margin-bottom: 5px; }
        .stat-rooms { background-color: #5789a7; }
        .stat-devices { background-color: #609dbf; }
        .stat-residents { background-color: #7eb6d2; }
        .stat-energy { background-color: #bcdbe9; }
        .stat-active { background-color: #25455f; }
        .action-manage-room { background-color: #3c7196; }
        .action-manage-device { background-color: #14131f; }
        .action-add-device { background-color: #111b34; }
        .action-manage-resident { background-color: #647288; }
        .action-view-usage { background-color: #25455f; }
        .energy-light { background-color: #7eb6d2; }
        .energy-thermostat { background-color: #5789a7; }
        .energy-other { background-color: #609dbf; }
        .room-section, .report-section { margin-bottom: 40px; background-color: #25455f; padding: 15px; border-radius: 5px; }
        .device-grid, .report-grid { width: 100%; border-collapse: collapse; }
        .device-grid th, .device-grid td, .report-grid th, .report-grid td { padding: 10px; border: 1px solid #647288; text-align: center; }
        .toggle-btn { background-color: #224a68; color: white; border: none; padding: 5px 10px; cursor: pointer; }
        .toggle-btn:hover { background-color: #3c7196; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="top-bar">
            <div class="logo">SHMS</div>
            <div class="title">Smart Home Control Panel</div>
            <div class="user-info">
                <img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png" alt="Profile" />
                <asp:Label ID="lblUser" runat="server" Text="admin"></asp:Label>
            </div>
        </div>
        <div class="sidebar">
            <a href="Dashboard.aspx">Dashboard</a>
            <a href="ManageRoom.aspx">Manage Room</a>
            <a href="ManageDevice.aspx">Manage Device</a>
            
            <a href="ManageResident.aspx">Manage Resident</a>
            <a href="ViewUsage.aspx">View Usage</a>
            
        </div>
        <div class="main">
            <div class="welcome">Welcome, <asp:Label ID="lblWelcomeUser" runat="server" Text="admin"></asp:Label>!</div>
            <div class="stats-container">
                <asp:Panel ID="PanelRooms" runat="server" CssClass="stat-tile stat-rooms">
                    <div class="stat-icon">&#128682;</div>
                    <div class="stat-number"><asp:Label ID="lblRoomCount" runat="server" Text="0"></asp:Label></div>
                    Rooms
                </asp:Panel>
                <asp:Panel ID="PanelDevices" runat="server" CssClass="stat-tile stat-devices">
                    <div class="stat-icon">&#128161;</div>
                    <div class="stat-number"><asp:Label ID="lblDeviceCount" runat="server" Text="0"></asp:Label></div>
                    Devices
                </asp:Panel>
                <asp:Panel ID="PanelResidents" runat="server" CssClass="stat-tile stat-residents">
                    <div class="stat-icon">&#128100;</div>
                    <div class="stat-number"><asp:Label ID="lblResidentCount" runat="server" Text="0"></asp:Label></div>
                    Residents
                </asp:Panel>
                <asp:Panel ID="PanelEnergy" runat="server" CssClass="stat-tile stat-energy">
                    <div class="stat-icon">&#9889;</div>
                    <div class="stat-number"><asp:Label ID="lblEnergyTotal" runat="server" Text="0 kWh"></asp:Label></div>
                    Energy
                </asp:Panel>
                <asp:Panel ID="PanelActive" runat="server" CssClass="stat-tile stat-active">
                    <div class="stat-icon">&#10004;</div>
                    <div class="stat-number"><asp:Label ID="lblActiveDevices" runat="server" Text="0"></asp:Label></div>
                    Active Devices
                </asp:Panel>
            </div>
            <div class="room-section">
                <h3>Select Room to View Devices</h3>
                <asp:DropDownList ID="ddlRooms" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlRooms_SelectedIndexChanged"></asp:DropDownList>
                <asp:GridView ID="gvDevices" runat="server" CssClass="device-grid" AutoGenerateColumns="false">
                    <Columns>
                        <asp:BoundField DataField="DeviceName" HeaderText="Device Name" />
                        <asp:BoundField DataField="Status" HeaderText="Status" />
                        <asp:TemplateField HeaderText="Toggle">
                            <ItemTemplate>
                                <asp:Button ID="btnToggle" runat="server" Text="Toggle" CssClass="toggle-btn" CommandArgument='<%# Eval("DeviceId") %>' OnClick="btnToggle_Click" />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
            <div class="actions-container">
                
                <asp:Panel ID="PanelViewUsage" runat="server" CssClass="action-tile action-view-usage" OnClick="ViewUsage_Click">
                    <div class="stat-icon">&#128200;</div>View Usage
                </asp:Panel>
            </div>
           
            <div class="report-section">
                <h3>Device Usage Report</h3>
                <asp:Label ID="lblStartDate" runat="server" Text="Start Date:"></asp:Label>
                <asp:TextBox ID="txtStartDate" runat="server" TextMode="Date"></asp:TextBox>
                <asp:Label ID="lblEndDate" runat="server" Text="End Date:"></asp:Label>
                <asp:TextBox ID="txtEndDate" runat="server" TextMode="Date"></asp:TextBox>
                <asp:Button ID="btnGenerateReport" runat="server" Text="Generate Report" CssClass="toggle-btn" OnClick="btnGenerateReport_Click" />
                <asp:GridView ID="gvUsageReport" runat="server" CssClass="report-grid" AutoGenerateColumns="false">
                    <Columns>
                        <asp:BoundField DataField="ResidentName" HeaderText="Resident Name" />
                        <asp:BoundField DataField="DeviceName" HeaderText="Device Name" />
                        <asp:BoundField DataField="RoomType" HeaderText="Room Type" />
                        <asp:BoundField DataField="UsageStart" HeaderText="Usage Start" />
                        <asp:BoundField DataField="UsageEnd" HeaderText="Usage End" />
                        <asp:BoundField DataField="EnergyConsumption" HeaderText="Energy Consumption" />
                    </Columns>
                </asp:GridView>
            </div>
            <div class="energy-per-type">
                <asp:Repeater ID="rptEnergyPerType" runat="server">
                    <ItemTemplate>
                        <div class="energy-tile energy-<%# Eval("DeviceType").ToString().ToLower() %>">
                            <div class="stat-icon">&#9889;</div>
                            <div class="stat-number"><%# Eval("TotalEnergy") %> kWh</div>
                            <%# Eval("DeviceType") %>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </form>
</body>
</html>

<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageRoom.aspx.cs" Inherits="SmartHometest.ManageRoom" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manage Room</title>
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
            <h2>Manage Rooms</h2>
            <h3>Add Room</h3>
            <asp:TextBox ID="txtRoomType" runat="server" Placeholder="Room Type"></asp:TextBox>
            <asp:TextBox ID="txtRoomSize" runat="server" Placeholder="Room Size"></asp:TextBox>
            <asp:Button ID="btnAddRoom" runat="server" Text="Add Room" OnClick="btnAddRoom_Click" />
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
    </form>
</body>
</html>
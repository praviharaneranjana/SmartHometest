<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageDevice.aspx.cs" Inherits="SmartHometest.ManageDevice" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manage Device</title>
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
        .device-grid {
            width: 100%;
            border-collapse: collapse;
        }
        .device-grid th, .device-grid td {
            padding: 10px;
            border: 1px solid #647288;
            text-align: center;
        }
        input[type=text], select {
            padding: 8px;
            margin: 5px 0;
            border-radius: 5px;
            border: none;
        }
        .btn {
            padding: 8px 15px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
        .btn-add {
            background-color: black;
            color: white;
        }
        .btn-add:hover {
            background-color: #aaa;
            color: black;
        }
        .device-grid input[type=text] {
            padding: 6px;
            border-radius: 4px;
            border: 1px solid #ccc;
        }

        .device-grid .aspNet-GridView {
            background-color: #1f2b3a;
        }

        .device-grid a {
            color: #00ffcc;
            text-decoration: none;
}
        .device-grid a:hover {
            color: yellow;
        }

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
            <h2>Manage Devices</h2>
            <asp:GridView ID="gvDevices" runat="server" CssClass="device-grid" AutoGenerateColumns="false"
                DataKeyNames="DeviceId"
                OnRowEditing="gvDevices_RowEditing"
                OnRowCancelingEdit="gvDevices_RowCancelingEdit"
                OnRowUpdating="gvDevices_RowUpdating">
                <Columns>
                   <asp:BoundField DataField="DeviceName" HeaderText="Device Name" />
                   <asp:BoundField DataField="DeviceType" HeaderText="Device Type" />
                   <asp:BoundField DataField="Status" HeaderText="Status" />
                   <asp:CommandField ShowEditButton="True" />
                </Columns>
            </asp:GridView>


            <h3>Add Device</h3>
            <asp:TextBox ID="txtDeviceName" runat="server" Placeholder="Device Name"></asp:TextBox><br />
            <asp:TextBox ID="txtDeviceType" runat="server" Placeholder="Device Type"></asp:TextBox><br />
            <asp:DropDownList ID="ddlRooms" runat="server"></asp:DropDownList><br />
            <asp:Button ID="btnAddDevice" runat="server" CssClass="btn btn-add" Text="Add Device" OnClick="btnAddDevice_Click" />
        </div>
    </form>
</body>
</html>

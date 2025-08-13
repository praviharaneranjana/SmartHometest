<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="SmartHometest.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
           <title>Login</title>
    <style>
        body {
    overflow: hidden;
    display: flex;
    justify-content: center;
    align-items: center;
    margin: 0;
    font-size: large;
    height: 100vh;
    background-color: #f5f5f5;
    font-family: Arial, sans-serif;
    background: url('Images/73c54da3bed260bf5400b0da66fac326.jpg') no-repeat center center fixed;
    background-size: cover;
}

form {
    border-radius: 10px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.1);
    display: flex;
    flex-direction: column;
    width: 300px;
    height: 450px;
    padding: 30px 40px;
    justify-content: center;
    align-items: center; 
    backdrop-filter: blur(20px);
    position: relative; 
}

.login-container {
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center; 
    margin-top: 20px; 
}

.check {
    margin-top: 10px;
    margin-bottom: 5px;
    font-size: 12px;
    display: flex;
    align-items: center;
    justify-content: center; 
    width: 100%;
    margin-bottom: 15px;
}

.titlelogin {
    color: #0b1f3a;
    font-size: 28px;
    font-weight: 700;
    margin-bottom: 20px; 
    align-self: center;
}

#tbuname, #tbpass {
    width: 250px;
    padding: 10px;
    margin-bottom: 15px;
    border-radius: 5px;
    border: 1px solid #ccc;
    letter-spacing: 1px;
    background-color: #dcdcdc;
}

.show-pass {
    width: 100%;
    display: flex;
    justify-content: center;
    gap: 6px;
    align-items: center;
    margin-bottom: 12px;
    font-size: 13px;
    margin-left: 0; 
}

.show-pass input[type="checkbox"] {
    transform: scale(0.85);
    margin-right: 4px;
}

.uname, .pass {
    width: 100%;
    display: flex;
    flex-direction: column;
    align-items: center;
    margin-bottom: 2px;
}

.btn-group {
    width: 100%;
    display: flex;
    justify-content: center;
    gap: 12px;
    margin-top: 8px;
}

.btn-login, .btn-can {
    width: 100px;
    height: 40px;
    border-radius: 6px;
    border: none;
    cursor: pointer;
    font-size: 14px;
}

.btn-login { 
    background: #000; 
    color: #fff; 

}
.btn-login:hover { 
    background: #ADD8E6 !important; 
    color: #000 !important; 

}
.btn-can { 
    background: maroon; 
    color: #fff; 

}
.btn-can:hover { 
    background: #b85c5c !important; 

}

div {
    padding: 5px;
}
    </style>


    
</head>

<body>


    <form id="form1" runat="server">
       
        <div accesskey="L"  class="login-container">
            

             <asp:Label CssClass="titlelogin" ID="Label1" runat="server" Text="Login" align="center"></asp:Label> 


             <div class="uname">
                  <asp:Label ID="lable2" Text="Username" runat="server" />
                  <br />
                  <asp:TextBox ID="tbuname" runat="server" />
             </div>

             <div class="pass">
                  <asp:Label ID="Label3" Text="Password" runat="server" /> 
                 <br />
                  <asp:TextBox ID="tbpass" runat="server" TextMode="Password" />
             </div>

            <div class="show-pass">

             <input type="checkbox"  onchange="document.getElementById('tbpass').type=this.checked? 'text': 'password'" />Show Password
            </div>

             <div class="btn-group">
                  <asp:Button CssClass="btn-login" ID="btnlogin" Text="Login" runat="server" BackColor="Black" ForeColor="White" Height="40px" Width="80px" OnClick="btnlogin_Click" />
                  <asp:Button CssClass="btn-can" ID="btncan" Text="Cancel" runat="server" BackColor="Maroon" ForeColor="White" Height="40px" Width="80px" />
             </div>
        </div>
        <div>
            <asp:Label ID="lblMessage" runat="server" ForeColor="Red"></asp:Label>
        </div>
        
        
        <p>
            &nbsp;</p>
        <p>
            &nbsp;</p>
    </form>
</body>
</html>

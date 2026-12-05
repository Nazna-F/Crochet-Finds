<%@ Page Title="Login"
    Language="C#"
    MasterPageFile="~/userlogin.master"
    AutoEventWireup="true"
    CodeBehind="login.aspx.cs"
    Inherits="EcommerseWebsite.login" %>

<asp:Content
    ID="Content1"
    ContentPlaceHolderID="ContentPlaceHolder1"
    runat="server">

    <div class="cf-login-content">

        <div class="cf-login-logo">
            CROCHET <span>FINDS</span>
        </div>

        <div class="cf-login-welcome">
            <h1>Welcome back</h1>
            <p>
                Sign in to continue to Crochet Finds.
            </p>
        </div>

        <div class="cf-field">
            Username

            <asp:TextBox
                ID="tbusername"
                runat="server"
                CssClass="cf-input"
                placeholder="Enter your email"></asp:TextBox>
        </div>

        <div class="cf-field">

            <div class="cf-password-label">

                <label>Password</label>

            </div>

            <asp:TextBox
                ID="tbpassword"
                runat="server"
                CssClass="cf-input"
                TextMode="Password"
                placeholder="Enter your password">
            </asp:TextBox>

        </div>

        <asp:Button
            ID="btlogin"
            runat="server"
            Text="Sign in"
            CssClass="cl-login01__submit" OnClick="btlogin_Click" />

        <asp:Label
            ID="Label1"
            runat="server"
            CssClass="cf-message"></asp:Label>

        <p class="cf-register">
            New to Crochet Finds?
            <a href="registeruser.aspx">
                Create an account
            </a>
        </p>

    </div>


    <div class="cf-login-image">

        
            <img runat="server"
     src="~/login template/images/loginopen.png"
     alt="Crochet handmade sunflower" />
        
            

        <div class="cf-image-overlay">

            <h2>
                Handmade<br />
                with love ♡
            </h2>

            <p>
                Beautiful crochet pieces<br />
                made specially for you.
            </p>

        </div>

    </div>

</asp:Content>
<%@ Page Title="Register"
    Language="C#"
    MasterPageFile="~/userlogin.master"
    AutoEventWireup="true"
    CodeBehind="registeruser.aspx.cs"
    Inherits="EcommerseWebsite.registeruser" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="ContentPlaceHolder1"
    runat="server">

    <div class="cf-register-page">

        <!-- LOGO -->

        <div class="cf-login-logo">
            CROCHET <span>FINDS</span>
        </div>


        <!-- HEADING -->

        <div class="cf-login-welcome">

            <h1>Create account</h1>

            <p>
                Create your Crochet Finds account.
            </p>

        </div>


        <!-- NAME -->

        <div class="cf-field">

            <label>Name</label>

            <asp:TextBox
                ID="tbname"
                runat="server"
                CssClass="cf-input"
                placeholder="Enter your name">
            </asp:TextBox>

        </div>


        <!-- PHONE -->

        <div class="cf-field">

            <label>Phone</label>

            <asp:TextBox
                ID="tbphone"
                runat="server"
                CssClass="cf-input"
                TextMode="Phone"
                placeholder="Enter your phone number">
            </asp:TextBox>

        </div>


        <!-- ADDRESS -->

        <div class="cf-field">

            <label>Address</label>

            <asp:TextBox
                ID="tbaddress"
                runat="server"
                CssClass="cf-input cf-address"
                TextMode="MultiLine"
                Rows="3"
                placeholder="Enter your address">
            </asp:TextBox>

        </div>


        <!-- USERNAME -->

        <div class="cf-field">

            <label>Username</label>

            <asp:TextBox
                ID="tbusername"
                runat="server"
                CssClass="cf-input"
                placeholder="Choose a username">
            </asp:TextBox>

        </div>


        <!-- PASSWORD -->

        <div class="cf-field">

            <label>Password</label>

            <asp:TextBox
                ID="tbpassword"
                runat="server"
                CssClass="cf-input"
                TextMode="Password"
                placeholder="Create a password">
            </asp:TextBox>

        </div>


        <!-- CREATE ACCOUNT -->

        <asp:Button
            ID="btregister"
            runat="server"
            Text="Create Account"
            CssClass="cl-login01__submit" OnClick="btregister_Click"
             />


        <!-- MESSAGE -->

        <asp:Label
            ID="Label1"
            runat="server"
            CssClass="cf-message"></asp:Label>


        <!-- LOGIN LINK -->

        <p class="cf-register">

            Already have an account?

            <a href="login.aspx">
                Sign in
            </a>

        </p>

    </div>

</asp:Content>
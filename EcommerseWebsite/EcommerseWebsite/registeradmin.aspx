<%@ Page Title="" Language="C#" MasterPageFile="~/userlogin.Master" AutoEventWireup="true" CodeBehind="registeradmin.aspx.cs" Inherits="EcommerseWebsite.registeradmin" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div class="cf-register-page">

        <!-- LOGO -->

        <div class="cf-login-logo">
            CROCHET <span>FINDS</span>
        </div>


        <!-- HEADING -->

        <div class="cf-login-welcome">

            <h1>Create Admin Account</h1>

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


        <!-- EMAIL -->

        <div class="cf-field">

            <label>Email</label>

            <asp:TextBox
                ID="tbemail"
                runat="server"
                CssClass="cf-input"
                TextMode="Email"
                placeholder="Enter your email">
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

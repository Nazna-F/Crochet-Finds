
<%@ Page Title="" Language="C#" MasterPageFile="~/DesignPage.Master"
    AutoEventWireup="true" CodeBehind="OrderSuccess.aspx.cs"
    Inherits="EcommerseWebsite.OrderSuccess" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<style>
    /* HIDE MASTER PAGE BANNER */

    .banner,
    .banner.header-text,
    .home-banner {
        display: none !important;
        height: 0 !important;
        min-height: 0 !important;
        margin: 0 !important;
        padding: 0 !important;
        border: none !important;
    }

    /* STICKY HEADER */

    header {
        position: sticky !important;
        top: 0 !important;
        margin-top: 0 !important;
        z-index: 9999 !important;
    }

    /* SUCCESS PAGE */

    .success-page {
        min-height: 65vh;
        background: #f8f1e9;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 50px 20px;
        margin: 25px 0 50px !important;
        font-family: Arial, sans-serif;
        box-sizing: border-box;
    }

    .success-container {
        width: 100%;
        max-width: 550px;
        background: white;
        padding: 50px 35px;
        text-align: center;
        border-radius: 12px;
        box-shadow: 0 5px 20px rgba(0,0,0,0.08);
    }

    .success-icon {
        width: 75px;
        height: 75px;
        border: 2px solid #c86f70;
        border-radius: 50%;
        color: #c86f70;
        font-size: 38px;
        line-height: 75px;
        margin: 0 auto 25px;
    }

    .success-title {
        color: #5b4034;
        font-family: Georgia, serif;
        font-size: 30px;
        margin-bottom: 15px;
    }

    .success-message {
        color: #75645b;
        line-height: 1.8;
        font-size: 15px;
        margin-bottom: 30px;
    }

    .success-buttons {
        display: flex;
        justify-content: center;
        margin-top: 30px;
    }

    .success-button {
        padding: 13px 28px;
        font-size: 13px;
        cursor: pointer;
        text-decoration: none;
        display: inline-block;
        background: #c86f70;
        color: white;
        border: 1px solid #c86f70;
        border-radius: 5px;
        transition: 0.3s;
    }

    .success-button:hover {
        background: #a95759;
        color: white;
    }

    .brand-name {
        color: #5b4034;
        font-family: Georgia, serif;
        letter-spacing: 5px;
        font-size: 20px;
        margin-top: 35px;
    }

    /* MOBILE */

    @media (max-width: 600px) {
        .success-page {
            margin: 5px 0 20px !important;
            padding: 30px 15px;
        }

        .success-container {
            padding: 35px 20px;
        }

        .success-title {
            font-size: 24px;
        }
    }
</style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="success-page">

        <div class="success-container">

            <div class="success-icon">&#10003;</div>

            <h1 class="success-title">ORDER PLACED SUCCESSFULLY!</h1>

            <p class="success-message">
                Thank you for shopping with Crochet Finds.<br />
                Your order has been confirmed successfully.
            </p>

            <div class="success-buttons">

                <asp:HyperLink ID="lnkShopping" runat="server"
                    NavigateUrl="~/Home.aspx"
                    CssClass="success-button">
                    CONTINUE SHOPPING
                </asp:HyperLink>

            </div>

            <div class="brand-name">CROCHET FINDS</div>

        </div>

    </div>

</asp:Content>


<%@ Page Title="My Account" Language="C#" MasterPageFile="~/DesignPage.Master"
    AutoEventWireup="true" CodeBehind="Account.aspx.cs"
    Inherits="EcommerseWebsite.Account" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

  <style>
    /* HIDE HOME BANNER ON ACCOUNT PAGE */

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

    /* PIN HEADER ONLY ON ACCOUNT PAGE */

    header {
        position: sticky !important;
        top: 0 !important;
        margin-top: 0 !important;
        z-index: 9999 !important;
    }

    /* PAGE CONTAINER */

    .page-container {
        max-width: 1100px;
        margin: 25px auto 50px !important;
        padding: 20px 25px !important;
        box-sizing: border-box;
    }

    /* PAGE HEADING */

    .page-heading {
        display: block !important;
        visibility: visible !important;
        opacity: 1 !important;
        position: relative !important;
        height: auto !important;
        min-height: 40px !important;
        overflow: visible !important;
        text-align: center !important;
        margin: 15px 0 20px !important;
        padding: 0 !important;
    }

    .page-heading p {
        display: block !important;
        visibility: visible !important;
        opacity: 1 !important;
        color: #c86f70 !important;
        font-size: 13px !important;
        font-weight: 700 !important;
        letter-spacing: 2px;
        margin: 0 0 5px !important;
    }

    .page-heading h1 {
        font-size: 29px;
        line-height: 1.4;
    }

    .page-heading h1 span {
        color: #c86f70;
    }

    /* MAIN CARD */

    .checkout-card {
        display: grid;
        grid-template-columns: 1.1fr 0.9fr;
        background: #fffaf5;
        border-radius: 15px;
        overflow: hidden;
        box-shadow: 0 8px 30px rgba(91,64,52,0.09);
        border: 1px solid #f0e4da;
        margin-top: 0 !important;
    }

    /* LEFT SIDE */

    .account-side {
        padding: 100px 85px;
        border-right: 1px solid #eadbd0;
    }

    .side-tag {
        color: #c86f70;
        font-size: 10px;
        font-weight: 700;
        letter-spacing: 2px;
        margin-bottom: 7px;
    }

    .account-side h2 {
        font-size: 25px;
        margin-bottom: 5px;
    }

    .side-description {
        color: #a18b7e;
        font-size: 12px;
        line-height: 1.6;
        margin-bottom: 23px;
    }

    .section-title {
        font-size: 14px;
        font-weight: 700;
        margin-bottom: 14px;
    }

    /* INPUTS */

    .form-group {
        margin-bottom: 15px;
    }

    .form-group label {
        display: block;
        font-size: 12px;
        font-weight: 600;
        margin-bottom: 6px;
    }

    .form-control {
        width: 100%;
        padding: 11px 12px;
        border: 1px solid #e5d5ca;
        border-radius: 7px;
        background: #fff;
        color: #5b4034;
        font-size: 13px;
        outline: none;
        text-align: left !important;
        direction: ltr !important;
    }

    /* FORCE ACCOUNT INPUT VALUES TO THE LEFT */

    #ContentPlaceHolder1_txtAccNo,
    #ContentPlaceHolder1_txtIfsc,
    #ContentPlaceHolder1_txtBalance {
        text-align: left !important;
        direction: ltr !important;
        padding-left: 12px !important;
    }

    .form-control:focus {
        border-color: #c86f70;
        box-shadow: 0 0 0 3px rgba(200,111,112,0.08);
    }

    /* EXISTING ACCOUNT */

    .detail-box {
        background: #f9f0e9;
        padding: 14px;
        border-radius: 8px;
        margin-bottom: 13px;
        border: 1px solid #f0e4da;
        text-align: left !important;
        direction: ltr !important;
    }

    .detail-label {
        display: block;
        font-size: 10px;
        color: #a18b7e;
        font-weight: 600;
        letter-spacing: 1px;
        margin-bottom: 6px;
        text-align: left !important;
    }

    .detail-value {
        display: block;
        font-size: 14px;
        font-weight: 700;
        color: #5b4034;
        word-break: break-word;
        text-align: left !important;
        direction: ltr !important;
    }

    /* RIGHT SIDE */

    .summary-side {
        padding: 30px 35px;
        background: #fcf6f0;
    }

    .summary-side h2 {
        font-size: 25px;
        margin-bottom: 5px;
    }

    .summary-description {
        color: #a18b7e;
        font-size: 12px;
        margin-bottom: 23px;
    }

    /* ORDER SUMMARY */

    .summary-box {
        background: #fffaf5;
        padding: 22px;
        border-radius: 10px;
        border: 1px solid #f0e4da;
    }

    .summary-heading {
        font-size: 14px;
        font-weight: 700;
        margin-bottom: 20px;
        padding-bottom: 13px;
        border-bottom: 1px solid #eadbd0;
    }

    .summary-row {
        display: flex;
        justify-content: space-between;
        gap: 12px;
        margin-bottom: 19px;
        padding: 12px 0;
        font-size: 17px;
        color: #967c70;
    }

    .summary-value {
        color: #5b4034;
        font-weight: 700;
        text-align: right !important;
        word-break: break-word;
    }

    .summary-row span:last-child {
        font-size: 18px;
        font-weight: 600;
    }

    .summary-total {
        display: flex;
        justify-content: space-between;
        gap: 12px;
        border-top: 1px solid #eadbd0;
        padding-top: 16px;
        margin-top: 5px;
        font-size: 21px;
        font-weight: bold;
        color: #c86f70;
    }

    .summary-total .summary-value {
        color: #c86f70;
        font-size: 18px;
    }

    /* BUTTON */

    .account-btn {
        width: 100%;
        padding: 13px 25px;
        border: none;
        border-radius: 7px;
        background: #c86f70;
        color: white;
        font-size: 17px;
        font-weight: 600;
        cursor: pointer;
        margin-top: 18px;
        transition: 0.3s;
    }

    .account-btn:hover {
        background: #ae5b5d;
        box-shadow: 0 5px 12px rgba(200,111,112,0.18);
    }

    .message {
        display: block;
        text-align: center;
        margin-top: 10px;
        font-size: 12px;
        color: #c86f70;
    }

    .note {
        text-align: center;
        color: #b49c8e;
        font-size: 9px;
        margin-top: 14px;
        letter-spacing: 1px;
    }

    /* SHORT DESKTOP SCREENS */

    @media (min-width: 801px) and (max-height: 800px) {

        .page-container {
            margin-top: 5px !important;
            margin-bottom: 12px !important;
        }

        .page-heading {
            margin-bottom: 10px !important;
        }

        .account-side,
        .summary-side {
            padding-top: 20px;
            padding-bottom: 20px;
        }

        .side-description,
        .summary-description {
            margin-bottom: 16px;
        }

        .form-group {
            margin-bottom: 11px;
        }

        .summary-row {
            margin-bottom: 14px;
        }

        .note {
            margin-top: 10px;
        }
    }

    /* MOBILE */

    @media (max-width: 800px) {

        .checkout-card {
            grid-template-columns: 1fr;
        }

        .account-side {
            border-right: none;
            border-bottom: 1px solid #eadbd0;
        }

        .account-side,
        .summary-side {
            padding: 25px;
        }

        .page-container {
            margin: 5px auto 20px !important;
            padding: 0 15px !important;
        }
    }

    /* SMALL MOBILE */

    @media (max-width: 480px) {

        .page-heading h1 {
            font-size: 25px;
        }
    }

</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="page-container">

        <!-- PAGE HEADING -->
        
    <div class="page-heading"
     style="display:block !important;
            visibility:visible !important;
            opacity:1 !important;
            position:relative !important;
            z-index:9999 !important;
            width:100% !important;
            min-height:90px !important;
            text-align:center !important;
            padding:15px 0 !important;
            margin:15px 0 20px !important;
            background: transparent !important;">

    <p style="display:block !important; color:#c86f70 !important;">
        ALMOST THERE!
    </p>

    <h1 style="display:block !important;
           visibility:visible !important;
           opacity:1 !important;
           position:relative !important;
           z-index:10000 !important;
           color:#5b4034 !important; 
           font-size:29px !important;
           line-height:1.4 !important;
           margin:0 !important;">
    Complete Your <span style="color:#c86f70 !important;">Order</span>
</h1>

</div>
 

        <!-- MAIN CARD -->

        <div class="checkout-card">

            <!-- LEFT SIDE: MY ACCOUNT -->

            <div class="account-side">

                <div class="side-tag"></div>

                <h2>My Account</h2>

                <p class="side-description">
                    Verify Your Account Details
                </p>

                <!-- NEW USER -->

                <div id="divAccountForm" runat="server">

                    <div class="section-title">
                        Account Information
                    </div>

                    <div class="form-group">
                        <label>Account Number</label>

                        <asp:TextBox ID="txtAccNo" runat="server"
                            CssClass="form-control"
                            placeholder="Enter account number">
                        </asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label>IFSC Code</label>

                        <asp:TextBox ID="txtIfsc" runat="server"
                            CssClass="form-control"
                            placeholder="Enter IFSC code">
                        </asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label>Initial Balance (₹)</label>

                        <asp:TextBox ID="txtBalance" runat="server"
                            CssClass="form-control"
                            TextMode="Number"
                            placeholder="Enter initial balance">
                        </asp:TextBox>
                    </div>

                </div>

                <!-- EXISTING USER -->

                <div id="divAccountDetails" runat="server" visible="false">

                    <div class="section-title">
                        Your Account Details
                    </div>

                    <div class="detail-box">

                        <span class="detail-label">
                            ACCOUNT NUMBER
                        </span>

                        <asp:Label ID="lblAccNo" runat="server"
                            CssClass="detail-value">
                        </asp:Label>

                    </div>

                    <div class="detail-box">

                        <span class="detail-label">
                            IFSC CODE
                        </span>

                        <asp:Label ID="lblIfsc" runat="server"
                            CssClass="detail-value">
                        </asp:Label>

                    </div>

                </div>

            </div>

            <!-- RIGHT SIDE: ORDER SUMMARY -->

            <div class="summary-side">

                <h2>Order Summary</h2>

                <p class="summary-description">
                    Here's a quick overview of your order.
                </p>

                <div class="summary-box">

                    <div class="summary-heading">
                        Your Order Details
                    </div>

                    <div class="summary-row">
                        <span>Bill Number</span>

                        <asp:Label ID="lblBillNo" runat="server"
                            CssClass="summary-value">
                        </asp:Label>
                    </div>

                    <div class="summary-row">
                        <span>Subtotal</span>

                        <asp:Label ID="lblSubtotal" runat="server"
                            CssClass="summary-value">
                        </asp:Label>
                    </div>

                    <div class="summary-row">
                        <span>Delivery</span>

                        <asp:Label ID="lblDelivery" runat="server"
                            CssClass="summary-value">
                        </asp:Label>
                    </div>

                    <div class="summary-total">
                        <span>Total</span>

                        <asp:Label ID="lblTotal" runat="server"
                            CssClass="summary-value">
                        </asp:Label>
                    </div>

                </div>

                <!-- PLACE ORDER BUTTON -->

                <asp:Button ID="btnSave" runat="server"
                    Text="Place Order"
                    CssClass="account-btn"
                    OnClick="btnSave_Click" />

                <asp:Label ID="lblMessage" runat="server"
                    CssClass="message"
                    Visible="False">
                </asp:Label>

                <p class="note">
                    THANK YOU FOR CHOOSING CROCHET FINDS
                </p>

            </div>

        </div>

    </div>

</asp:Content>

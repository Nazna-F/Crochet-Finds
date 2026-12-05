<%@ Page Title="Contact Us" Language="C#" MasterPageFile="~/DesignPage.Master"
    AutoEventWireup="true" CodeBehind="ContactUs.aspx.cs"
    Inherits="EcommerseWebsite.ContactUs" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>
/* Hide banner completely on Contact Us page */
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

/* Page wrapper fitting viewport height & matching site background */
.contact-page {
    background: transparent !important;
    padding: 40px 6% 35px;
    margin: 0;
    color: #594237;
    font-family: 'Plus Jakarta Sans', 'Poppins', sans-serif;
    box-sizing: border-box;
    min-height: calc(100vh - 76px);
    display: flex;
    align-items: center;
}

.contact-container {
    max-width: 1020px;
    width: 100%;
    margin: auto;
}

/* --- Clean Heading Without Dark Box --- */
.contact-heading {
    text-align: center;
    margin-bottom: 24px;
    background: transparent !important;
    background-color: transparent !important;
    position: relative;
    padding: 0;
    box-shadow: none !important;
    border: none !important;
}

.contact-heading::before,
.contact-heading::after {
    content: none !important;
    display: none !important;
}

.contact-heading h1 {
    font-size: 32px;
    font-weight: 700;
    color: #594237 !important;
    margin: 0 0 6px 0;
    letter-spacing: -0.5px;
    background: transparent !important;
}

.contact-heading p {
    color: #8B7568 !important;
    font-size: 14px;
    margin: 6px 0 0 0;
    background: transparent !important;
}

/* Soft Rose Accent Line */
.contact-divider {
    width: 48px;
    height: 3px;
    background: #C86F70 !important;
    border: none !important;
    border-radius: 2px;
    margin: 8px auto 6px auto;
}

/* Main Grid */
.contact-content {
    display: grid;
    grid-template-columns: 0.95fr 1.25fr;
    gap: 30px;
    align-items: center;
}

/* Left column containing badges + card */
.contact-left-col {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 12px;
}

/* Brand Trust Badges */
.trust-badges-bar {
    display: flex;
    gap: 8px;
    width: 100%;
    justify-content: space-between;
}

.trust-badge {
    background: rgba(200, 111, 112, 0.12);
    border: 1px solid rgba(200, 111, 112, 0.25);
    border-radius: 20px;
    padding: 5px 12px;
    font-size: 11.5px;
    font-weight: 600;
    color: #594237;
    display: inline-flex;
    align-items: center;
    gap: 5px;
    white-space: nowrap;
    transition: transform 0.2s ease, background 0.2s ease;
}

.trust-badge:hover {
    background: rgba(200, 111, 112, 0.2);
    transform: translateY(-2px);
}

.trust-badge span.badge-icon {
    font-size: 13px;
}

/* Welcome Box: Animated card */
.contact-welcome {
    position: relative;
    background: #C86F70;
    border-radius: 14px;
    padding: 24px 24px 22px;
    color: #FFF9F3;
    box-sizing: border-box;
    width: 100%;
    height: fit-content;
    box-shadow: 0 8px 24px rgba(200, 111, 112, 0.22);
    transition: transform 0.3s ease;
    perspective: 800px;
}

.contact-welcome:hover {
    transform: translateY(-3px);
}

/* Top bar with tag & interactive mail envelope */
.welcome-top-bar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 10px;
}

.contact-welcome .small-heading {
    font-size: 11px;
    letter-spacing: 2px;
    text-transform: uppercase;
    color: #FDF1ED;
    font-weight: 700;
}

/* Envelope badge container */
.envelope-badge {
    width: 38px;
    height: 38px;
    background: rgba(255, 249, 243, 0.22);
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    animation: gentleFloat 3s ease-in-out infinite alternate;
}

/* 3D Envelope Animation */
.envelope-svg {
    width: 22px;
    height: 18px;
    overflow: visible;
}

.env-pocket {
    fill: #FFF9F3;
}

.env-letter {
    fill: #F1E6D9;
    transform-origin: center bottom;
    transition: transform 0.45s cubic-bezier(0.34, 1.56, 0.64, 1) 0.12s;
}

.env-flap {
    fill: #EBD3C5;
    transform-origin: 12px 6px;
    transition: transform 0.4s ease-in-out, fill 0.4s ease;
}

.contact-welcome:hover .env-flap {
    transform: rotateX(180deg);
    fill: #D8BBB0;
}

.contact-welcome:hover .env-letter {
    transform: translateY(-6px);
}

@keyframes gentleFloat {
    0% {
        transform: translateY(0px);
    }
    100% {
        transform: translateY(-3px);
    }
}

.contact-welcome h2 {
    font-size: 21px;
    line-height: 1.25;
    font-weight: 700;
    color: #FFF9F3;
    margin: 0 0 10px 0;
}

.contact-welcome p {
    font-size: 13px;
    line-height: 1.6;
    color: #FFF4EF;
    margin: 0;
}

/* Form Container */
.contact-form {
    background: #FFFDFB;
    border: 1px solid #E5D4C8;
    padding: 24px 28px;
    border-radius: 14px;
    box-shadow: 0 4px 18px rgba(89, 66, 55, 0.06);
    box-sizing: border-box;
}

.contact-form h2 {
    font-size: 19px;
    color: #594237;
    font-weight: 700;
    margin: 0 0 14px 0;
}

.form-row {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 14px;
}

.form-group {
    margin-bottom: 12px;
}

.form-group label {
    display: block;
    color: #594237;
    font-size: 12.5px;
    font-weight: 600;
    margin-bottom: 5px;
}

.contact-input {
    width: 100%;
    padding: 9px 12px;
    border: 1px solid #E5D4C8;
    border-radius: 8px;
    background: #FFF9F3;
    color: #594237;
    font-family: inherit;
    font-size: 13px;
    box-sizing: border-box;
    outline: none;
    transition: border-color 0.2s ease, box-shadow 0.2s ease;
}

.contact-input:focus {
    border-color: #C86F70;
    box-shadow: 0 0 0 3px rgba(200, 111, 112, 0.15);
    background: #FFFFFF;
}

.contact-textarea {
    min-height: 70px;
    max-height: 95px;
    resize: none;
}

/* Submit LinkButton styling with icon */
.contact-submit {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    background: #C86F70;
    color: white !important;
    text-decoration: none !important;
    border: none;
    padding: 10px 24px;
    border-radius: 8px;
    font-size: 13.5px;
    font-weight: 600;
    cursor: pointer;
    transition: background 0.2s ease, transform 0.15s ease;
}

.contact-submit:hover {
    background: #B75E60;
    color: white !important;
    transform: translateY(-1px);
}

.btn-envelope-icon {
    width: 16px;
    height: 16px;
    fill: currentColor;
    display: inline-block;
    transition: transform 0.2s ease;
}

.contact-submit:hover .btn-envelope-icon {
    transform: translateX(2px);
}

.contact-status {
    display: inline-block;
    margin-left: 10px;
    font-size: 12.5px;
    color: #594237;
}

/* Mobile responsive */
@media (max-width: 768px) {
    .contact-page {
        min-height: auto;
        padding: 30px 4% 30px;
        display: block;
    }

    .contact-content {
        grid-template-columns: 1fr;
        gap: 18px;
    }

    .trust-badges-bar {
        justify-content: center;
        flex-wrap: wrap;
        gap: 6px;
    }

    .form-row {
        grid-template-columns: 1fr;
        gap: 0;
    }

    .contact-welcome {
        padding: 20px;
    }

    .contact-form {
        padding: 18px;
    }
}
    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="contact-page">

        <div class="contact-container">

            <div class="contact-heading">
                <h1>Contact Us</h1>
                <div class="contact-divider"></div>
                <p>We're always happy to hear from you.</p>
            </div>

            <div class="contact-content">

                <!-- Left Column with Badges & Welcome Box -->
                <div class="contact-left-col">

                    <!-- Brand Trust Badges -->
                    <div class="trust-badges-bar">
                        <div class="trust-badge">
                            <span class="badge-icon">🧶</span>
                            <span>100% Handcrafted</span>
                        </div>
                        <div class="trust-badge">
                            <span class="badge-icon">✨</span>
                            <span>Custom Orders</span>
                        </div>
                        <div class="trust-badge">
                            <span class="badge-icon">⏱</span>
                            <span>Quick Response</span>
                        </div>
                    </div>

                    <!-- Welcome Box -->
                    <div class="contact-welcome">
                        <div class="welcome-top-bar">
                            <span class="small-heading">Crochet Finds</span>
                            
                            <!-- Animated Flip-Open Envelope -->
                            <div class="envelope-badge" title="Send us a message">
                                <svg class="envelope-svg" viewBox="0 0 24 20">
                                    <rect class="env-letter" x="4" y="6" width="16" height="10" rx="1.5" />
                                    <path class="env-pocket" d="M2 6h20v12a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V6z" />
                                    <polygon class="env-flap" points="2,6 12,14 22,6" />
                                </svg>
                            </div>
                        </div>

                        <h2>Let's Stay Connected!</h2>
                        <p>
                            Have a question about our handmade creations?
                            We'd love to hear from you. Send us a message and we'll get back to you soon.
                        </p>
                    </div>

                </div>

                <!-- Contact Form -->
                <div class="contact-form">

                    <h2>Send Us a Message</h2>

                    <div class="form-row">
                        <div class="form-group">
                            <label>Your Name</label>
                            <asp:TextBox ID="txtName" runat="server"
                                CssClass="contact-input"
                                placeholder="Enter your name" />
                        </div>

                        <div class="form-group">
                            <label>Email Address</label>
                            <asp:TextBox ID="txtEmail" runat="server"
                                CssClass="contact-input"
                                TextMode="Email"
                                placeholder="Enter your email" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label>Subject</label>
                        <asp:TextBox ID="txtSubject" runat="server"
                            CssClass="contact-input"
                            placeholder="Enter subject" />
                    </div>

                    <div class="form-group">
                        <label>Message</label>
                        <asp:TextBox ID="txtMessage" runat="server"
                            CssClass="contact-input contact-textarea"
                            TextMode="MultiLine"
                            Rows="3"
                            placeholder="Write your message here..." />
                    </div>

                    <div>
                        <!-- LinkButton with clean SVG icon -->
                        <asp:LinkButton ID="btnSend" runat="server"
                            CssClass="contact-submit"
                            OnClick="btnSend_Click">
                            <svg class="btn-envelope-icon" viewBox="0 0 24 24">
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <path d="M20 4H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V6c0-1.1-.9-2-2-2zm0 4l-8 5-8-5V6l8 5 8-5v2z"/>
                                
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </svg>
                            <span>Send Message</span>
                        </asp:LinkButton>

                        <asp:Label ID="lblStatus" runat="server"
                            CssClass="contact-status" />
                    </div>

                </div>

            </div>

        </div>

    </div>

</asp:Content>
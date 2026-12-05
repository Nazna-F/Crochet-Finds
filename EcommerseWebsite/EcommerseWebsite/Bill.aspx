
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Bill.aspx.cs" Inherits="EcommerseWebsite.Bill" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Crochet Finds - Invoice</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 30px 15px;
            font-family: Arial, sans-serif;
            background: #f8f1e9;
            color: #5b4034;
        }

        .bill-content {
            width: 100%;
        }

        .bill-container {
            max-width: 850px;
            margin: auto;
            padding: 40px;
            background: white;
            border: 1px solid #eadfd5;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(91, 64, 52, 0.08);
        }

        .brand {
            text-align: center;
            padding-bottom: 20px;
            border-bottom: 2px solid #f0e5dc;
        }

        .brand h1 {
            margin: 0;
            color: #c86f70;
            letter-spacing: 2px;
            font-size: 30px;
        }

        .brand p {
            margin: 8px 0 0;
            color: #8a6c5c;
        }

        .bill-title {
            text-align: center;
            margin: 25px 0;
        }

        .bill-title h2 {
            letter-spacing: 3px;
            margin-bottom: 10px;
        }

        .confirmed {
            color: #568365;
            font-weight: bold;
        }

        .bill-info {
            display: flex;
            justify-content: space-between;
            gap: 15px;
            flex-wrap: wrap;
            padding: 15px;
            background: #fcf8f4;
            border-radius: 8px;
        }

        .section-title {
            margin: 28px 0 12px;
            padding-bottom: 8px;
            border-bottom: 1px solid #eadfd5;
            font-size: 18px;
        }

        .customer-details p {
            margin: 10px 0;
            line-height: 1.5;
        }

        .bill-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        .bill-table th {
            background: #f8f1e9;
            text-align: left;
        }

        .bill-table th,
        .bill-table td {
            padding: 13px 10px;
            border-bottom: 1px solid #eadfd5;
        }

        .bill-table th:nth-child(2),
        .bill-table td:nth-child(2) {
            text-align: center;
        }

        .bill-table th:last-child,
        .bill-table td:last-child {
            text-align: right;
        }

        .total-section {
            width: 100%;
            max-width: 370px;
            margin: 25px 0 0 auto;
        }

        .amount-row {
            display: flex;
            justify-content: space-between;
            gap: 15px;
            padding: 10px 0;
        }

        .grand-total {
            display: flex;
            justify-content: space-between;
            gap: 15px;
            margin-top: 8px;
            padding: 18px;
            background: #fcf3f0;
            border-radius: 8px;
            font-size: 20px;
            font-weight: bold;
        }

        .total-amount {
            color: #c86f70;
            white-space: nowrap;
        }

        .bill-buttons {
            display: flex;
            justify-content: flex-end;
            align-items: center;
            gap: 12px;
            margin-top: 18px;
        }

        .place-order-btn {
            background: #c86f70;
            color: white;
            border: 1px solid #c86f70;
            padding: 14px 25px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
            white-space: nowrap;
        }

        .place-order-btn:hover {
            background: #ad595a;
        }

        .cancel-btn {
            background: white;
            color: #5b4034;
            border: 1px solid #5b4034;
            padding: 14px 25px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            white-space: nowrap;
        }

        .cancel-btn:hover {
            background: #5b4034;
            color: white;
        }

        .thank-you {
            margin-top: 35px;
            text-align: center;
            color: #8a6c5c;
            font-style: italic;
            line-height: 1.6;
        }

        @media print {
            @page {
                size: auto;
                margin: 12mm;
            }

            body {
                margin: 0;
                padding: 0;
                background: white;
                color: #5b4034;
                -webkit-print-color-adjust: exact;
                print-color-adjust: exact;
            }

            body * {
                visibility: hidden;
            }

            .bill-content,
            .bill-content * {
                visibility: visible;
            }

            .bill-content {
                position: absolute;
                left: 0;
                top: 0;
                width: 100%;
            }

            .bill-container {
                width: 100%;
                max-width: 100%;
                margin: 0;
                padding: 10px;
                border: none;
                border-radius: 0;
                box-shadow: none;
            }

            .bill-table {
                width: 100%;
                page-break-inside: auto;
            }

            .bill-table tr,
            .total-section,
            .grand-total,
            .thank-you {
                page-break-inside: avoid;
            }

            .bill-buttons,
            #lblMessage {
                display: none !important;
            }
        }

        @media (max-width: 600px) {
            body {
                padding: 15px 8px;
            }

            .bill-container {
                padding: 20px 12px;
            }

            .brand h1 {
                font-size: 24px;
            }

            .bill-table th,
            .bill-table td {
                padding: 8px 4px;
                font-size: 12px;
                overflow-wrap: anywhere;
            }

            .grand-total {
                font-size: 17px;
                padding: 14px 10px;
            }

            .bill-buttons {
                flex-wrap: wrap;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="bill-content">

            <div class="bill-container">

                <div class="brand">
                    <h1>CROCHET FINDS</h1>
                    <p>Handmade with love ♡</p>
                </div>

                <div class="bill-title">
                    <h2>&nbsp;</h2>
                    <p class="confirmed">Order Summary</p>
                </div>

                <div class="bill-info">
                    <div>
                        <strong>Bill Number: </strong>
                        <asp:Label ID="lblBillNo" runat="server" />
                    </div>

                    <div>
                        <strong>Bill Date: </strong>
                        <asp:Label ID="lblBillDate" runat="server" />
                    </div>
                </div>

                <h3 class="section-title">Customer Details</h3>

                <div class="customer-details">
                    <p>
                        <strong>Name: </strong>
                        <asp:Label ID="lblName" runat="server" />
                    </p>

                    <p>
                        <strong>Phone: </strong>
                        <asp:Label ID="lblPhone" runat="server" />
                    </p>

                    <p>
                        <strong>Delivery Address:</strong><br />
                        <asp:Label ID="lblAddress" runat="server" />
                    </p>
                </div>

                <h3 class="section-title">Order Details</h3>

                <asp:GridView ID="Gridview1" runat="server"
                    AutoGenerateColumns="False"
                    CssClass="bill-table"
                    GridLines="None"
                    EmptyDataText="No products found for this order.">

                    <Columns>
                        <asp:ImageField DataImageUrlField="photo"
                            HeaderText="Photo">
                            <ControlStyle Height="70px" Width="70px" />
                        </asp:ImageField>

                        <asp:BoundField DataField="prod_name"
                            HeaderText="Product" />

                        <asp:BoundField DataField="quantity"
                            HeaderText="Quantity" />

                        <asp:BoundField DataField="price"
                            HeaderText="Price"
                            DataFormatString="₹{0:N0}" />

                        <asp:BoundField DataField="subtotal"
                            HeaderText="Subtotal"
                            DataFormatString="₹{0:N0}" />
                    </Columns>

                </asp:GridView>

                <!-- TOTALS -->
                <div class="total-section">

                    <div class="amount-row">
                        <span>Product Subtotal</span>
                        <asp:Label ID="lblSubtotal" runat="server" />
                    </div>

                    <div class="amount-row">
                        <span>Delivery Charge</span>
                        <asp:Label ID="lblDelivery" runat="server" />
                    </div>

                    <div class="grand-total">
                        <span>Grand Total</span>
                        <asp:Label ID="lblGrandTotal" runat="server"
                            CssClass="total-amount" />
                    </div>

                    <!-- BUTTONS BELOW GRAND TOTAL -->
                    <div class="bill-buttons">

                        <asp:Button ID="btnProceedToCheckout" runat="server"
                            Text="PROCEED TO CHECKOUT"
                            CssClass="place-order-btn"
                            OnClick="btnProceedToCheckout_Click" />

                        <asp:HyperLink ID="btnCancel" runat="server"
                            Text="CANCEL"
                            NavigateUrl="~/Home.aspx"
                            CssClass="cancel-btn" />

                    </div>

                    <br />

                    <asp:Label ID="lblMessage" runat="server"
                        ForeColor="#33CC33"
                        Visible="False">
                    </asp:Label>

                </div>

                <p class="thank-you">
                    Thank you for supporting handmade crafts!<br />
                    We hope you love your purchase ♡
                </p>

            </div>

        </div>

    </form>
</body>
</html>

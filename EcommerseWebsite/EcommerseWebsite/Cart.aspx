<%@ Page Title="" Language="C#" MasterPageFile="~/DesignPage.Master" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="EcommerseWebsite.Cart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
<style>
   .banner, .home-banner {
        display: none !important;
        height: 0 !important;
        min-height: 0 !important;
        margin: 0 !important;
        padding: 0 !important;
        border: none !important;
    }

    /* Pin the header ONLY on the cart page */
    header {
        position: sticky !important;
        top: 0 !important;
        margin-top: 0 !important;
        z-index: 9999 !important;
    }

    .cart-page {
        max-width: 1100px;
        margin: 25px auto 50px;
        padding: 20px;
        box-sizing: border-box;
    }

.cart-page h1 {
    display: block;
    margin-top: 20px;
    margin-bottom: 15px;
    padding-top: 5px;
    line-height: 1.4;
    overflow: visible;
}

    .cart-layout {
        display: flex;
        flex-direction: column;
        gap: 30px;
    }

    .cart-items {
        width: 100%;
    }

    .cart-grid {
        width: 100%;
        margin-top: 25px;
        color: #5b4034;
        border-collapse: collapse;
    }

    .cart-grid th {
        font-weight: bold;
        text-align: left;
        padding: 15px;
        border-bottom: 2px solid #5b4034;
        color: #5b4034;
    }

    .cart-grid td {
        padding: 25px 15px;
        border-bottom: 1px solid #eaded3;
        vertical-align: middle;
        font-size: 17px;
        color: #5b4034;
    }

    .cart-grid img {
        width: 100px;
        height: 100px;
        object-fit: cover;
        border-radius: 10px;
    }

   .cart-summary {
    width: 100% !important;
    max-width: 100% !important;
    background: transparent !important;
    padding: 20px 0 !important;
    margin-top: 25px !important;
    box-sizing: border-box !important;
}

.cart-summary h3 {
    margin: 0 0 16px 0 !important;
    color: #5b4034 !important;
    font-size: 24px !important;
    font-weight: 700 !important;
}

.checkout-btn {
    display: block !important;
    width: 100% !important;
    padding: 16px !important;
    background: #5b4034 !important;
    color: #FFFFFF !important;
    border: none !important;
    border-radius: 8px !important;
    cursor: pointer !important;
    font-size: 16px !important;
    font-weight: 600 !important;
    box-sizing: border-box !important;
    transition: background 0.25s ease !important;
}

.checkout-btn:hover {
    background: #C86F70 !important;
}

    @media (max-width: 700px) {
        .cart-page {
            margin: 35px auto 20px;
            padding: 12px;
        }

        .cart-page h1 {
            margin-top: 15px;
        }

        .cart-grid td,
        .cart-grid th {
            padding: 10px 5px;
            font-size: 13px;
        }

        .cart-grid img {
            width: 65px;
            height: 65px;
        }

        .cart-summary {
            padding: 20px 15px;
        }

        .checkout-btn {
            width: 100%;
        }
    }
    .quantity-control {
    display: flex;
    align-items: center;
    gap: 8px;
}

.quantity-control button {
    width: 32px;
    height: 32px;
    background: #5b4034;
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    font-size: 18px;
}

.quantity-control input {
    width: 50px;
    text-align: center;
}
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="cart-page">
        <h1>My Shopping Cart</h1>
        <p>Your handmade favourites, all in one place.</p>

        <div class="cart-layout">
            <div class="cart-items">
    
<asp:GridView ID="GridView1" runat="server"
    AutoGenerateColumns="False"
    GridLines="None"
    CssClass="cart-grid" DataKeyNames="cart_id,prod_id" OnRowDeleting="GridView1_RowDeleting" HeaderStyle-Font-Bold="True" OnRowCancelingEdit="GridView1_RowCancelingEdit" OnRowEditing="GridView1_RowEditing" OnRowUpdating="GridView1_RowUpdating">

    <Columns>
        <asp:TemplateField HeaderText="photo">
            <EditItemTemplate>
                <asp:Image ID="Image2" runat="server" ImageUrl='<%# Eval("photo") %>' />
            </EditItemTemplate>
            <ItemTemplate>
                <asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("photo") %>' />
            </ItemTemplate>
        </asp:TemplateField>

        <asp:BoundField DataField="prod_name" HeaderText="Product Name" >

        <ControlStyle ForeColor="#663300" />
        </asp:BoundField>

        <asp:BoundField DataField="price"
            DataFormatString="₹ {0}" HeaderText="Price" />

          <asp:TemplateField HeaderText="Quantity">
    <ItemTemplate>
        <asp:Label ID="Label1" runat="server"
            Text='<%# Eval("quantity") %>'></asp:Label>
    </ItemTemplate>

    <EditItemTemplate>
        <div class="quantity-control">
            <button type="button" onclick="changeQty(this, -1)">−</button>

            <asp:TextBox ID="txtQuantity" runat="server"
                Text='<%# Eval("quantity") %>'
                TextMode="Number" />

            <button type="button" onclick="changeQty(this, 1)">+</button>
            <br />
            <asp:Label ID="Label2" runat="server" ForeColor="#FF3300" Text="Label" Visible="False"></asp:Label>
        </div>
    </EditItemTemplate>
</asp:TemplateField>

        <asp:BoundField DataField="total"
            DataFormatString="₹ {0}" HeaderText="Total" />

        <asp:CommandField
            ShowDeleteButton="True" DeleteText="Remove" >
        <ControlStyle ForeColor="#663300" />
        </asp:CommandField>
        <asp:CommandField HeaderText="Edit" ShowEditButton="True">
        <ControlStyle ForeColor="#663300" />
        </asp:CommandField>
    </Columns>

<HeaderStyle Font-Bold="True"></HeaderStyle>
</asp:GridView>
            </div>

            <div class="cart-summary">
    <h3>
        Total: ₹ <asp:Label ID="lblTotal" runat="server" Text="0" />
    </h3>

    <asp:Button ID="btnCheckout" runat="server"
        Text="Confirm ✔"
        CssClass="checkout-btn" OnClick="btnCheckout_Click" />
</div>
        </div>
    </div>
    <script>
    function changeQty(button, change) {
        var txt = button.parentElement.querySelector("input[type='number']");
        var q = parseInt(txt.value) || 1;

        q = q + change;

        if (q < 1) q = 1;
        if (q > 10) q = 10;

        txt.value = q;
    }
    </script>
</asp:Content>
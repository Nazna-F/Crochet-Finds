<%@ Page Title="Product Details"
    Language="C#"
    MasterPageFile="~/DesignPage.Master"
    AutoEventWireup="true"
    CodeBehind="ProductDetails.aspx.cs"
    Inherits="EcommerseWebsite.ProductDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
    .banner {
        display: none;
    }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <section class="details-section">
        <div class="details-container">

            <div class="details-breadcrumb">
                <a href="Home.aspx">Home</a>
                <span>›</span>
                <a href="OurProducts.aspx">Our Products</a>
                <span>›</span>
                <span>Product Details</span>
            </div>

            <div class="details-row">

                <!-- Product Image -->
                <div class="details-image-section">
                    <asp:Image
                        ID="imgProduct"
                        runat="server"
                        CssClass="main-product-image"
                        AlternateText="Product image" />
                </div>

                <!-- Product Information -->
                <div class="details-info">

                    <span class="handmade-label">
                        ♥ &nbsp; HANDMADE WITH LOVE
                    </span>

                    <h1 class="details-title">
                        <asp:Label
                            ID="lblProductName"
                            runat="server">
                        </asp:Label>
                    </h1>

                    <asp:Label
                        ID="lblProductPrice"
                        runat="server"
                        CssClass="details-price">
                    </asp:Label>

                    <hr class="details-divider" />

                    <div class="details-description">
                        <asp:Label
                            ID="lblProductDescription"
                            runat="server">
                        </asp:Label>
                    </div>

                    <!-- Stock -->
                    <div class="detail-row">
                        <span class="detail-icon">▣</span>
                        <span class="detail-label">Stock</span>
                        <asp:Label
                            ID="lblStock"
                            runat="server"
                            CssClass="detail-value">
                        </asp:Label>
                    </div>

                    <!-- Category -->
                    <div class="detail-row">
                        <span class="detail-icon">✿</span>
                        <span class="detail-label">Category</span>
                        <asp:Label
                            ID="lblCategory"
                            runat="server"
                            CssClass="detail-value">
                        </asp:Label>
                    </div>


                    <!-- Buttons -->
                    
<div class="details-buttons">

    <asp:Button ID="btnAddToCart" runat="server"
        Text="♡ Add to Cart"
        CssClass="add-cart-btn"
        OnClick="btnAddToCart_Click" />

    <asp:Button ID="btnMinus" runat="server" Text="−"
        CssClass="quantity-btn" OnClick="btnMinus_Click" />

    <asp:TextBox ID="txtQuantity" runat="server" Text="1"
        CssClass="quantity-input" Width="40px" />

    <asp:Button ID="btnPlus" runat="server" Text="+"
        CssClass="quantity-btn" OnClick="btnPlus_Click" />

    <br />
    <asp:Label ID="Label1" runat="server"
        Visible="False"></asp:Label>

</div>


                </div>
            </div>

            <!-- Additional Product Details -->
            <div class="description-box">

                <div class="description-content">
                    <h2>Product Details</h2>

                    <p>
                        Every Crochet Finds creation is handmade with care
                        and attention to detail. Each piece has its own
                        special charm, making it lovely for gifting,
                        decorating, or everyday use.
                    </p>

                    <div class="feature-row">

                        <div class="feature-item">
                            <span class="feature-icon">♡</span>
                            <span>Handmade with love</span>
                        </div>

                        <div class="feature-item">
                            <span class="feature-icon">✿</span>
                            <span>Unique and special</span>
                        </div>

                        <div class="feature-item">
                            <span class="feature-icon">✧</span>
                            <span>Perfect for gifting</span>
                        </div>

                    </div>
                </div>

                <div class="yarn-decoration">♡</div>

            </div>

        </div>
    </section>

</asp:Content>
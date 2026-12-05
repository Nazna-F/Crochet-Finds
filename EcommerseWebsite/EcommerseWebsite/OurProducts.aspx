<%@ Page Title="Our Products"
    Language="C#"
    MasterPageFile="~/DesignPage.Master"
    AutoEventWireup="true"
    CodeBehind="OurProducts.aspx.cs"
    Inherits="EcommerseWebsite.OurProducts" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    
<style>
    .banner {
        display: none !important;
    }
</style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <section class="product-section">

        <div class="product-heading">
            <h2>Our Products</h2>
            <p>Handmade with love ♥</p>
        </div>

        <asp:DataList
            ID="dlProducts"
            runat="server"
            CssClass="product-list"
            RepeatColumns="5"
            RepeatDirection="Horizontal"
            RepeatLayout="Flow" OnItemCommand="dlProducts_ItemCommand">

            <ItemTemplate>

                <div class="product-card">

                    <asp:ImageButton
                        ID="imgProduct"
                        runat="server"
                        CssClass="product-image"
                        ImageUrl='<%# Eval("photo") %>'
                        AlternateText='<%# Eval("prod_name") %>' CommandArgument='<%# Eval("prod_id") %>' CommandName="ViewProduct" />

                    <div class="product-info">

                        <asp:Label
                            ID="lblProductName"
                            runat="server"
                            CssClass="product-name"
                            Text='<%# Eval("prod_name") %>'>
                        </asp:Label>

                        <asp:Label
                            ID="lblProductPrice"
                            runat="server"
                            CssClass="product-price"
                            Text='<%# "₹ " + Eval("price") %>'>
                        </asp:Label>

                    </div>

                </div>

            </ItemTemplate>

        </asp:DataList>

    </section>

</asp:Content>
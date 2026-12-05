<%@ Page Title="Products"
    Language="C#"
    MasterPageFile="~/AdminDashboard.Master"
    AutoEventWireup="true"
    CodeBehind="products.aspx.cs"
    Inherits="EcommerseWebsite.products" %>


<asp:Content ID="Content1"
    ContentPlaceHolderID="title"
    runat="server">

    Products

</asp:Content>


<asp:Content ID="Content2"
    ContentPlaceHolderID="head"
    runat="server">
        <style>
        .banner {
        display: none;
        }
    </style>
</asp:Content>


<asp:Content ID="Content3"
    ContentPlaceHolderID="ContentPlaceHolder1"
    runat="server">

    <h1 class="dashboard-title">
        Products
    </h1>

    <p class="dashboard-subtitle">
        Add and manage your crochet products.
    </p>


    <!-- ADD PRODUCT FORM -->

    <div class="admin-form">

        <h3>
            Add New Product
        </h3>


        <div class="form-group">

            <label>
                Product Name
            </label>

            <asp:TextBox
                ID="tbProductName"
                runat="server"
                CssClass="form-control"
                placeholder="Enter product name">
            </asp:TextBox>

        </div>


        <br />


        <div class="form-group">

            <label>
                Category
            </label>

            <asp:DropDownList
                ID="ddlCategory"
                runat="server"
                CssClass="form-control">

                <asp:ListItem
                    Text="Select Category"
                    Value="">
                </asp:ListItem>

            </asp:DropDownList>

        </div>


        <br />


        <div class="form-group">

            <label>
                Description
            </label>

            <asp:TextBox
                ID="tbDescription"
                runat="server"
                CssClass="form-control"
                TextMode="MultiLine"
                Rows="4"
                placeholder="Enter product description">
            </asp:TextBox>

        </div>


        <br />


        <div class="row">

            <div class="col-md-6">

                <div class="form-group">

                    <label>
                        Price
                    </label>

                    <asp:TextBox
                        ID="tbPrice"
                        runat="server"
                        CssClass="form-control"
                        placeholder="Enter price">
                    </asp:TextBox>

                </div>

            </div>


            <div class="col-md-6">

                <div class="form-group">

                    <label>
                        Stock
                    </label>

                    <asp:TextBox
                        ID="tbStock"
                        runat="server"
                        CssClass="form-control"
                        placeholder="Enter stock quantity">
                    </asp:TextBox>

                </div>

            </div>

        </div>


        <br />


        <div class="form-group">

            <label>
                Product Image
            </label>

            <asp:FileUpload
                ID="fuProductImage"
                runat="server"
                CssClass="form-control" />

        </div>


        <br />


        <asp:Button
            ID="btnAddProduct"
            runat="server"
            Text="ADD PRODUCT"
            CssClass="admin-btn" OnClick="btnAddProduct_Click" />
&nbsp;<asp:Label ID="Label1" runat="server" Text="Label" Visible="False"></asp:Label>

        <br />
<br />

<div style="width: 200px;">

    <asp:Button
        ID="btnViewProducts"
        runat="server"
        Text="VIEW PRODUCTS"
        CssClass="admin-btn admin-view-btn"
        PostBackUrl="~/productlist.aspx" BackColor="#6B5143" ForeColor="White" />

</div>
</asp:Content>
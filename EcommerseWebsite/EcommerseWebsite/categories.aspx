<%@ Page Title="" Language="C#" MasterPageFile="~/AdminDashboard.Master" AutoEventWireup="true" CodeBehind="categories.aspx.cs" Inherits="EcommerseWebsite.categories" %>
<asp:Content ID="Content1"
    ContentPlaceHolderID="title"
    runat="server">

    Category

</asp:Content>


<asp:Content ID="Content2"
    ContentPlaceHolderID="head"
    runat="server">
</asp:Content>


<asp:Content ID="Content3"
    ContentPlaceHolderID="ContentPlaceHolder1"
    runat="server">

    <h1 class="dashboard-title">
        Category
    </h1>

    <p class="dashboard-subtitle">
        Add and manage your crochet categories.
    </p>
 <div class="admin-form">

        <h3>
            Add New Category
        </h3>


        <div class="form-group">

            <label>
                Category Name
            </label>

            <asp:TextBox
                ID="tbCategoryName"
                runat="server"
                CssClass="form-control"
                placeholder="Enter category name">
            </asp:TextBox>

        </div>


        <br />


        <div class="form-group">

    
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
                placeholder="Enter category description">
            </asp:TextBox>

            <br />

        </div>

            <div class="form-group">

            <label>
                Category Image
            </label>

            <asp:FileUpload
                ID="fuCategoryImage"
                runat="server"
                CssClass="form-control" />

        </div>


        <br />
  <asp:Button
            ID="btnAddProduct"
            runat="server"
            Text="ADD CATEGORY"
            CssClass="admin-btn" OnClick="btnAddProduct_Click" />
&nbsp;<asp:Label ID="Label1" runat="server" Text="Label" Visible="False"></asp:Label>

        <div style="width: 200px;">

    <asp:Button
        ID="btnViewCategories"
        runat="server"
        Text="VIEW CATEGORIES"
        CssClass="admin-btn admin-view-btn"
        PostBackUrl="~/categorylist.aspx" BackColor="#6B5143" ForeColor="White" />

</div>

</asp:Content>
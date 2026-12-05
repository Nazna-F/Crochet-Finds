<%@ Page Title="Product List"
    Language="C#"
    MasterPageFile="~/AdminDashboard.Master"
    AutoEventWireup="true"
    CodeBehind="productlist.aspx.cs"
    Inherits="EcommerseWebsite.productlist" %>


<asp:Content ID="Content1"
    ContentPlaceHolderID="title"
    runat="server">

    Product List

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
        Product List
    </h1>

    <p class="dashboard-subtitle">
        View and manage your crochet products.
    </p>


    <div class="admin-table-container">

        <h3 class="admin-table-title">
            All Products
        </h3>


       <asp:GridView
    ID="GridView1"
    runat="server"
    CssClass="admin-table"
    AutoGenerateColumns="False"
    Width="100%" DataKeyNames="prod_id,photo" OnRowCancelingEdit="GridView1_RowCancelingEdit" OnRowDeleting="GridView1_RowDeleting" OnRowEditing="GridView1_RowEditing" OnRowUpdating="GridView1_RowUpdating">

    <Columns>

        <asp:BoundField
            DataField="prod_id"
            HeaderText="Product ID" />

        <asp:BoundField
            DataField="cat_id"
            HeaderText="Category ID" />

        <asp:BoundField
            DataField="prod_name"
            HeaderText="Product Name" />

        <asp:BoundField
            DataField="prod_description"
            HeaderText="Description" />

        <asp:BoundField
            DataField="price"
            HeaderText="Price" />

        <asp:BoundField
            DataField="stock"
            HeaderText="Stock" />

        <asp:TemplateField HeaderText="Photo">

            <EditItemTemplate>
                <asp:FileUpload ID="FileUpload1" runat="server" />
            </EditItemTemplate>

            <ItemTemplate>

                <asp:Image
                    ID="imgProduct"
                    runat="server"
                    ImageUrl='<%# Eval("photo") %>'
                    Width="132px"
                    Height="118px" />

            </ItemTemplate>

        </asp:TemplateField>

        <asp:CommandField HeaderText="Edit" ShowEditButton="True" />
        <asp:CommandField HeaderText="Delete" ShowDeleteButton="True" />

    </Columns>

</asp:GridView>

    </div>

</asp:Content>
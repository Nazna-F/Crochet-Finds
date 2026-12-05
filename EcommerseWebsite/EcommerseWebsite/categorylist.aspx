<%@ Page Title="Category List"
    Language="C#"
    MasterPageFile="~/AdminDashboard.Master"
    AutoEventWireup="true"
    CodeBehind="categorylist.aspx.cs"
    Inherits="EcommerseWebsite.categorylist" %>


<asp:Content ID="Content1"
    ContentPlaceHolderID="title"
    runat="server">

    Category List

</asp:Content>


<asp:Content ID="Content2"
    ContentPlaceHolderID="head"
    runat="server">
</asp:Content>


<asp:Content ID="Content3"
    ContentPlaceHolderID="ContentPlaceHolder1"
    runat="server">

    <h1 class="dashboard-title">
        Category List
    </h1>

    <p class="dashboard-subtitle">
        View and manage your product categories.
    </p>


    <div class="admin-table-container">

        <h3 class="admin-table-title">
            All Categories
        </h3>


        <asp:GridView
            ID="GridView1"
            runat="server"
            CssClass="admin-table"
            AutoGenerateColumns="False"
            Width="100%" DataKeyNames="cat_id,cat_photo" OnRowCancelingEdit="GridView1_RowCancelingEdit" OnRowDeleting="GridView1_RowDeleting" OnRowEditing="GridView1_RowEditing" OnRowUpdating="GridView1_RowUpdating">

            <Columns>

                <asp:BoundField
                    DataField="cat_id"
                    HeaderText="Category ID" />

                <asp:BoundField
                    DataField="cat_name"
                    HeaderText="Category Name" />

                <asp:BoundField
                    DataField="cat_description"
                    HeaderText="Description" />

                <asp:TemplateField HeaderText="Photo">
                    <EditItemTemplate>
                        <asp:FileUpload ID="FileUpload1" runat="server" />
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Image ID="Image1" runat="server" Height="106px" ImageUrl='<%# Eval("cat_photo") %>' Width="130px" />
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:CommandField HeaderText="Edit" ShowEditButton="True" />
                <asp:CommandField HeaderText="Delete" ShowDeleteButton="True" />

            </Columns>

        </asp:GridView>

    </div>

</asp:Content>

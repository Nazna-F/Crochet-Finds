<%@ Page Title="Crochet Finds"
    Language="C#"
    MasterPageFile="~/DesignPage.Master"
    AutoEventWireup="true"
    CodeBehind="Home.aspx.cs"
    Inherits="EcommerseWebsite.Admin" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="head"
    runat="server">
</asp:Content>

<asp:Content ID="Content2"
    ContentPlaceHolderID="ContentPlaceHolder1"
    runat="server">

    <section class="category-section">

        <div class="category-heading">
            <h2>Shop by Category</h2>
            <p>Find what makes you smile ♥</p>
        </div>

        <asp:DataList
            ID="dlCategories"
            runat="server"
            RepeatColumns="4"
            RepeatDirection="Horizontal"
            CssClass="category-list" OnItemCommand="dlCategories_ItemCommand">

            <ItemTemplate>

                <div class="category-card">

                    <asp:ImageButton
                        ID="imgCategory"
                        runat="server"
                        CssClass="category-image"
                        ImageUrl='<%# Eval("cat_photo") %>'
                        AlternateText='<%# Eval("cat_name") %>' Height="152px" Width="194px" CommandArgument='<%# Eval("cat_id") %>' CommandName="Select_Category" />

                    <div class="category-bottom">

                        <asp:Label
                            ID="lblCategoryName"
                            runat="server"
                            CssClass="category-name"
                            Text='<%# Eval("cat_name") %>'></asp:Label>

                        <span class="category-arrow">→</span>

                    </div>

                </div>

            </ItemTemplate>

        </asp:DataList>

    </section>

</asp:Content>
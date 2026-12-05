<%@ Page Title="Dashboard"
    Language="C#"
    MasterPageFile="~/AdminDashboard.Master"
    AutoEventWireup="true"
    CodeBehind="dashboard.aspx.cs"
    Inherits="EcommerseWebsite.dashboard" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="title"
    runat="server">
    Dashboard
</asp:Content>

<asp:Content ID="Content2"
    ContentPlaceHolderID="head"
    runat="server">
</asp:Content>

<asp:Content ID="Content3"
    ContentPlaceHolderID="ContentPlaceHolder1"
    runat="server">

    <h1 class="dashboard-title">
        Dashboard
    </h1>

    <p class="dashboard-subtitle">
        Welcome to your Crochet Finds admin panel.
    </p>

    <div class="welcome-box">

        <h3>
            Welcome, Admin
        </h3>

        <p>
            Manage your crochet products and categories from here.
        </p>

    </div>

    <div class="row">

        <div class="col-md-6 mb-4">

            <div class="stat-card">

                <div class="stat-icon">
                    <i class="fas fa-shopping-bag"></i>
                </div>

                <div class="stat-info">

                    <h6>
                        Total Products
                    </h6>

                    <h2>
    <asp:Label ID="lblProducts" runat="server"></asp:Label>
                   </h2>

                </div>

            </div>

        </div>

        <div class="col-md-6 mb-4">

            <div class="stat-card">

                <div class="stat-icon">
                    <i class="fas fa-tags"></i>
                </div>

                <div class="stat-info">

                    <h6>
                        Total Categories
                    </h6>

                    <h2>
    <asp:Label ID="lblCategories" runat="server"></asp:Label>
                   </h2>

                </div>

            </div>

        </div>

    </div>

    <div class="dashboard-section">

        

            <div class="col-md-6 mb-4">

                <a href="Categories.aspx"
                   class="action-card">

                    <i class="fas fa-folder-plus"></i>

                    <h5>
                        Manage Categories
                    </h5>

                    <p>
                        Add and manage product categories.
                    </p>

                </a>

            </div>

        </div>

    </div>

</asp:Content>
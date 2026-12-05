<%@ Page Title="About Us" Language="C#" MasterPageFile="~/DesignPage.Master"
    AutoEventWireup="true" CodeBehind="AboutUs.aspx.cs"
    Inherits="EcommerseWebsite.AboutUs" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>
        /* Hide banner only on About Us page */
        .banner.header-text {
            display: none !important;
        }

        .about-page {
            display: block;
            visibility: visible;
            background-color: #F1E6D9;
            padding: 100px 8% 60px;
            margin: 0 !important;
            min-height: auto;
            color: #5B4034;
            font-family: 'Poppins', sans-serif;
            border-bottom: 1px solid #E2D2C3;
        }

        .about-container {
            max-width: 1100px;
            margin: 0 auto;
            text-align: center;
        }

        .about-title {
            display: block;
            visibility: visible;
            font-size: 38px;
            font-weight: 700;
            color: #5B4034 !important;
            margin: 0 0 15px;
        }

        .about-line {
            width: 70px;
            height: 4px;
            background-color: #B87575;
            margin: 0 auto 30px;
            border: none;
        }

        .about-intro {
            font-size: 16px;
            line-height: 1.9;
            max-width: 800px;
            margin: 0 auto 45px;
            color: #6B5145;
        }

        .about-subtitle {
            font-size: 25px;
            color: #B87575;
            margin-bottom: 15px;
            font-weight: 600;
        }

        .about-cards {
            display: flex;
            justify-content: center;
            gap: 25px;
            flex-wrap: wrap;
            margin-top: 30px;
            margin-bottom: 60px;
        }

        .about-card {
            background-color: #FFF9F3;
            border: 1px solid #E2D2C3;
            border-radius: 12px;
            padding: 30px 22px;
            width: 280px;
            box-sizing: border-box;
            text-align: center;
            transition: transform 0.25s ease, box-shadow 0.25s ease;
        }

        .about-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 6px 18px rgba(91, 64, 52, 0.08);
        }

        .about-card h3 {
            color: #B87575;
            font-size: 19px;
            margin-bottom: 15px;
            font-weight: 600;
        }

        .about-card p {
            color: #6B5145;
            font-size: 14px;
            line-height: 1.8;
            margin: 0;
        }

        /* --- Customer Reviews Section --- */
        .reviews-section {
            border-top: 1px dashed #D6C2B0;
            padding-top: 55px;
        }

        .reviews-heading {
            font-size: 27px;
            font-weight: 700;
            color: #5B4034;
            margin: 0 0 10px;
        }

        .reviews-subtext {
            color: #80675A;
            font-size: 14px;
            margin: 0 auto 35px;
            max-width: 600px;
        }

        .reviews-grid {
            display: flex;
            justify-content: center;
            gap: 24px;
            flex-wrap: wrap;
        }

        .review-card {
            background-color: #FFF9F3;
            border: 1px solid #E2D2C3;
            border-radius: 14px;
            padding: 24px;
            width: 320px;
            box-sizing: border-box;
            text-align: left;
            position: relative;
            box-shadow: 0 4px 14px rgba(91, 64, 52, 0.05);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .review-stars {
            color: #E29E4B;
            font-size: 15px;
            margin-bottom: 12px;
            letter-spacing: 2px;
        }

        .review-text {
            color: #5B4034;
            font-size: 13.5px;
            line-height: 1.7;
            font-style: italic;
            margin: 0 0 18px 0;
            flex-grow: 1;
        }

        .review-author {
            display: flex;
            align-items: center;
            gap: 12px;
            border-top: 1px solid #EFE4D8;
            padding-top: 14px;
        }

        .author-avatar {
            width: 38px;
            height: 38px;
            border-radius: 50%;
            background-color: #B87575;
            color: #FFF9F3;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            font-size: 14px;
            flex-shrink: 0;
        }

        .author-details {
            display: flex;
            flex-direction: column;
        }

        .author-name {
            font-size: 13px;
            font-weight: 700;
            color: #5B4034;
        }

        .author-verified {
            font-size: 11px;
            color: #8C6A5A;
            display: flex;
            align-items: center;
            gap: 4px;
        }

        .purchased-tag {
            font-size: 10.5px;
            background: #F1E6D9;
            color: #8C6A5A;
            padding: 2px 7px;
            border-radius: 4px;
            display: inline-block;
            margin-top: 3px;
            width: fit-content;
        }

        @media (max-width: 600px) {
            .about-page {
                padding: 60px 5% 40px;
            }

            .about-title {
                font-size: 30px;
            }

            .about-card,
            .review-card {
                width: 100%;
            }
        }
    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="about-page">
        <div class="about-container">

            <!-- Title & Intro -->
            <h1 class="about-title">A Little About Us</h1>
            <hr class="about-line" />

            <p class="about-intro">
                Welcome to <strong>Crochet Finds!</strong>
                We believe that every handmade creation carries a little
                piece of love and creativity. Our collection is made for
                people who appreciate the beauty of unique and carefully
                crafted crochet products.
            </p>

            <h2 class="about-subtitle">What Makes Us Special?</h2>

            <!-- Feature Cards -->
            <div class="about-cards">

                <div class="about-card">
                    <h3>Handmade with Care</h3>
                    <p>
                        Every creation is made with attention to detail
                        and care, making each piece special.
                    </p>
                </div>

                <div class="about-card">
                    <h3>Unique Creations</h3>
                    <p>
                        We celebrate creativity through unique crochet
                        designs that bring charm to everyday life.
                    </p>
                </div>

                <div class="about-card">
                    <h3>Made with Love</h3>
                    <p>
                        Each product represents the warmth, patience
                        and love behind handmade craftsmanship.
                    </p>
                </div>

            </div>

            <!-- Customer Reviews Section -->
            <div class="reviews-section">
                <h2 class="reviews-heading">Loved by Our Community</h2>
                <p class="reviews-subtext">
                    Here's what fellow crochet lovers say about their orders!
                </p>

                <div class="reviews-grid">

                    <!-- Review 1 -->
                    <div class="review-card">
                        <div class="review-stars">★★★★★</div>
                        <p class="review-text">
                            "The stitching quality is unbelievable! I ordered a custom tote bag and get compliments on it everywhere I go. You can truly tell how much love went into making it."
                        </p>
                        <div class="review-author">
                            <div class="author-avatar">A</div>
                            <div class="author-details">
                                <span class="author-name">Ananya M.</span>
                                <span class="author-verified">✓ Verified Buyer</span>
                                <span class="purchased-tag">Daisy Tote Bag</span>
                            </div>
                        </div>
                    </div>

                    <!-- Review 2 -->
                    <div class="review-card">
                        <div class="review-stars">★★★★★</div>
                        <p class="review-text">
                            "Ordered a set of plush keychains as gifts for my friends. The yarn is super soft, sturdy, and the packaging was lovely with a handwritten note. 10/10 recommend!"
                        </p>
                        <div class="review-author">
                            <div class="author-avatar">R</div>
                            <div class="author-details">
                                <span class="author-name">Riya K.</span>
                                <span class="author-verified">✓ Verified Buyer</span>
                                <span class="purchased-tag">Mini Plush Keychains</span>
                            </div>
                        </div>
                    </div>

                    <!-- Review 3 -->
                    <div class="review-card">
                        <div class="review-stars">★★★★★</div>
                        <p class="review-text">
                            "Finding genuine handmade crochet at such reasonable prices is so rare. The attention to detail on the floral coaster set is pristine. Will definitely order again!"
                        </p>
                        <div class="review-author">
                            <div class="author-avatar">P</div>
                            <div class="author-details">
                                <span class="author-name">Pooja S.</span>
                                <span class="author-verified">✓ Verified Buyer</span>
                                <span class="purchased-tag">Flower Coaster Set</span>
                            </div>
                        </div>
                    </div>

                </div>
            </div>

        </div>
    </div>

</asp:Content>
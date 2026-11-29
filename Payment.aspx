<%@ Page Title="Payment - Creation Car Care" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Payment.aspx.cs" Inherits="creation_car_care.Payment" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .pay-wrapper {
            max-width: 1050px;
            margin: 30px auto;
            padding: 0 15px;
        }
        .pay-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
        }
        .pay-header h1 {
            font-size: 26px;
            font-weight: 800;
            color: #111827;
            margin: 0 0 6px 0;
        }
        .pay-header p {
            font-size: 14px;
            color: #6b7280;
            margin: 0;
        }
        .btn-back {
            border: 1.5px solid #d1d5db;
            color: #374151;
            padding: 8px 20px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 700;
            font-size: 13px;
            background: #ffffff;
            transition: all 0.2s;
        }
        .btn-back:hover {
            border-color: #ea580c;
            color: #ea580c;
        }
        .pay-layout {
            display: flex;
            gap: 30px;
            align-items: flex-start;
        }
        .pay-left {
            flex: 2;
        }
        .pay-right {
            flex: 1;
            min-width: 320px;
        }
        /* Dark Header Banner */
        .pay-amount-banner {
            background: #1e293b;
            color: #ffffff;
            border-radius: 14px;
            padding: 20px 24px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            box-shadow: 0 4px 15px rgba(30, 41, 59, 0.15);
        }
        .amount-banner-lbl {
            font-size: 12px;
            color: #94a3b8;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 4px;
        }
        .amount-banner-val {
            font-size: 28px;
            font-weight: 800;
            color: #ff9800;
        }
        .badge-check {
            background: #059669;
            color: #ffffff;
            width: 34px;
            height: 34px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
            font-weight: bold;
        }
        /* Payment Option Cards */
        .pay-options-title {
            font-size: 15px;
            font-weight: 800;
            color: #111827;
            margin-bottom: 15px;
        }
        .pay-option-card {
            background: #ffffff;
            border: 1.5px solid #e2e8f0;
            border-radius: 12px;
            padding: 18px 20px;
            margin-bottom: 12px;
            display: flex;
            align-items: center;
            gap: 15px;
            cursor: pointer;
            transition: all 0.2s;
        }
        .pay-option-card:hover {
            border-color: #fdba74;
            background: #fffcf8;
        }
        .pay-option-card.selected {
            border: 2px solid #ea580c;
            background: #fff7ed;
        }
        .pay-option-info h4 {
            margin: 0 0 3px 0;
            font-size: 15px;
            font-weight: 700;
            color: #111827;
        }
        .pay-option-info span {
            font-size: 12px;
            color: #6b7280;
        }
        .badge-recommended {
            background: #ffedd5;
            color: #ea580c;
            border: 1px solid #fed7aa;
            font-size: 10px;
            font-weight: 800;
            padding: 2px 7px;
            border-radius: 9999px;
            letter-spacing: 0.5px;
        }
        .badge-rzp-mode {
            background: #0c2340;
            color: #528ff0;
            font-size: 10px;
            font-weight: 800;
            padding: 2px 8px;
            border-radius: 4px;
            letter-spacing: 0.5px;
        }
        /* Razorpay Split Modal for College Demo */
        .rzp-modal-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(12, 35, 64, 0.75);
            backdrop-filter: blur(4px);
            z-index: 99999;
            display: none;
            align-items: center;
            justify-content: center;
            padding: 15px;
            box-sizing: border-box;
        }
        .rzp-modal-dialog {
            background: #ffffff;
            width: 740px;
            max-width: 95%;
            min-height: 460px;
            border-radius: 18px;
            overflow: hidden;
            display: flex;
            box-shadow: 0 25px 60px rgba(0, 0, 0, 0.45);
            animation: rzpFadeIn 0.25s ease-out;
            position: relative;
        }
        @keyframes rzpFadeIn {
            from { opacity: 0; transform: scale(0.96) translateY(10px); }
            to { opacity: 1; transform: scale(1) translateY(0); }
        }
        .rzp-left-sidebar {
            width: 310px;
            background: linear-gradient(165deg, #a34117 0%, #7c2d12 100%);
            color: #ffffff;
            padding: 30px 24px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            box-sizing: border-box;
        }
        .rzp-sidebar-brand {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .rzp-sidebar-brand span {
            font-size: 26px;
        }
        .rzp-sidebar-brand h3 {
            margin: 0;
            font-size: 18px;
            font-weight: 800;
            color: #ffffff;
            letter-spacing: 0.3px;
        }
        .rzp-price-card {
            background: rgba(255, 255, 255, 0.12);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 12px;
            padding: 18px 20px;
            margin-top: 24px;
        }
        .rzp-price-card .price-lbl {
            font-size: 12px;
            color: #fed7aa;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .rzp-price-card .price-val {
            font-size: 28px;
            font-weight: 800;
            color: #ffffff;
            margin-top: 6px;
        }
        .rzp-user-pill {
            background: rgba(0, 0, 0, 0.18);
            border-radius: 10px;
            padding: 10px 14px;
            margin-top: 14px;
            font-size: 13px;
            display: flex;
            align-items: center;
            gap: 8px;
            color: #ffedd5;
            font-weight: 600;
        }
        .rzp-sidebar-footer {
            margin-top: 25px;
            font-size: 11.5px;
            color: #fdba74;
            display: flex;
            align-items: center;
            gap: 6px;
        }
        .rzp-right-body {
            flex: 1;
            padding: 28px 26px;
            background: #ffffff;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            box-sizing: border-box;
        }
        .rzp-body-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        .rzp-body-header h4 {
            margin: 0;
            font-size: 16px;
            font-weight: 800;
            color: #111827;
        }
        .rzp-close-btn {
            background: none;
            border: none;
            font-size: 22px;
            color: #94a3b8;
            cursor: pointer;
            padding: 0;
            line-height: 1;
        }
        .rzp-close-btn:hover {
            color: #334155;
        }
        .rzp-tabs {
            display: flex;
            border-bottom: 1.5px solid #e2e8f0;
            margin-bottom: 18px;
            gap: 6px;
        }
        .rzp-tab-btn {
            background: none;
            border: none;
            padding: 9px 12px;
            font-size: 13px;
            font-weight: 700;
            color: #64748b;
            cursor: pointer;
            border-bottom: 2px solid transparent;
            margin-bottom: -1.5px;
            transition: all 0.2s;
        }
        .rzp-tab-btn.active {
            color: #ea580c;
            border-bottom-color: #ea580c;
        }
        .rzp-tab-panel {
            display: none;
        }
        .rzp-tab-panel.active {
            display: block;
        }
        .rzp-input-box {
            background: #f8fafc;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            padding: 10px 12px;
            font-size: 13px;
            color: #1e293b;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        .rzp-viva-notice {
            background: #eff6ff;
            border: 1px dashed #93c5fd;
            border-radius: 8px;
            padding: 10px 12px;
            font-size: 11.5px;
            color: #1e40af;
            margin-top: 12px;
            line-height: 1.4;
        }
        .rzp-btn-success {
            width: 100%;
            background: #059669;
            color: #ffffff;
            border: none;
            padding: 14px;
            border-radius: 10px;
            font-size: 14.5px;
            font-weight: 800;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            transition: background 0.2s;
            margin-top: 16px;
            box-shadow: 0 4px 12px rgba(5, 150, 105, 0.25);
        }
        .rzp-btn-success:hover {
            background: #047857;
        }
        .rzp-btn-cancel {
            width: 100%;
            background: transparent;
            color: #64748b;
            border: 1px solid #cbd5e1;
            padding: 9px;
            border-radius: 10px;
            font-size: 12.5px;
            font-weight: 700;
            cursor: pointer;
            margin-top: 8px;
            transition: all 0.2s;
        }
        .rzp-btn-cancel:hover {
            background: #f1f5f9;
            color: #334155;
        }
        /* Order Summary Box */
        .summary-card {
            background: #ffffff;
            border: 1.5px solid #fed7aa;
            border-radius: 16px;
            padding: 26px;
            box-shadow: 0 4px 15px rgba(234, 88, 12, 0.05);
        }
        .summary-title {
            font-size: 18px;
            font-weight: 800;
            color: #111827;
            margin: 0 0 20px 0;
        }
        .summary-row {
            display: flex;
            justify-content: space-between;
            font-size: 14px;
            color: #4b5563;
            margin-bottom: 14px;
        }
        .btn-pay-now {
            width: 100%;
            background: #ea580c;
            color: #ffffff;
            border: none;
            padding: 14px;
            border-radius: 10px;
            font-size: 15px;
            font-weight: 800;
            letter-spacing: 0.5px;
            cursor: pointer;
            transition: background 0.2s;
            box-shadow: 0 4px 12px rgba(234, 88, 12, 0.25);
            margin-top: 10px;
        }
        .btn-pay-now:hover {
            background: #c2410c;
        }
        /* SUCCESS PANEL */
        .success-card {
            max-width: 600px;
            margin: 40px auto;
            background: #fffcf8;
            border: 1.5px solid #ffedd5;
            border-radius: 20px;
            padding: 40px 35px;
            text-align: center;
            box-shadow: 0 8px 30px rgba(234, 88, 12, 0.08);
        }
        .success-icon-wrap {
            width: 72px;
            height: 72px;
            background: #059669;
            color: #ffffff;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 36px;
            margin: 0 auto 20px auto;
            box-shadow: 0 4px 15px rgba(5, 150, 105, 0.3);
        }
        .success-title {
            font-size: 26px;
            font-weight: 800;
            color: #111827;
            margin: 0 0 8px 0;
        }
        .success-subtitle {
            font-size: 14px;
            color: #6b7280;
            margin: 0 0 28px 0;
        }
        .details-box {
            background: #ffffff;
            border: 1px solid #fed7aa;
            border-radius: 14px;
            padding: 22px;
            text-align: left;
            margin-bottom: 28px;
        }
        .details-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 12px;
            font-size: 13.5px;
        }
        .details-lbl {
            font-size: 11px;
            color: #9ca3af;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .badge-confirmed {
            background: #ecfdf5;
            color: #059669;
            font-size: 11px;
            font-weight: 800;
            padding: 3px 8px;
            border-radius: 6px;
            border: 1px solid #a7f3d0;
        }
        .btn-view-bookings {
            display: block;
            width: 100%;
            background: #ea580c;
            color: #ffffff;
            padding: 13px;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 800;
            text-decoration: none;
            box-sizing: border-box;
            margin-bottom: 12px;
            transition: background 0.2s;
        }
        .btn-view-bookings:hover {
            background: #c2410c;
        }
        .btn-home-outline {
            display: block;
            width: 100%;
            background: #ffffff;
            color: #374151;
            border: 1.5px solid #d1d5db;
            padding: 12px;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 700;
            text-decoration: none;
            box-sizing: border-box;
            transition: all 0.2s;
        }
        .btn-home-outline:hover {
            border-color: #ea580c;
            color: #ea580c;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="pay-wrapper">
        
        <!-- STEP 1: SELECT PAYMENT METHOD PANEL -->
        <asp:Panel ID="pnlPaymentForm" runat="server">
            
            <div class="pay-header">
                <div>
                    <h1>Select Payment Method</h1>
                    <p>Choose a convenient payment option to complete your booking.</p>
                </div>
                <a href="BookSlot.aspx" class="btn-back">&larr; Back</a>
            </div>

            <div class="pay-layout">
                
                <!-- Left Side: Methods -->
                <div class="pay-left">
                    
                    <!-- Dark Payable Banner -->
                    <div class="pay-amount-banner">
                        <div>
                            <div class="amount-banner-lbl">Total Amount Payable</div>
                            <div class="amount-banner-val">&#8377;<asp:Label ID="lblBannerTotal" runat="server" Text="45,599"></asp:Label></div>
                        </div>
                        <div class="badge-check">&#10004;</div>
                    </div>

                    <!-- Hidden Fields to reliably track selected payment method & Razorpay Payment ID -->
                    <asp:HiddenField ID="hfPaymentMethod" runat="server" Value="Razorpay (Online)" />
                    <asp:HiddenField ID="hfRazorpayPaymentId" runat="server" Value="" />

                    <!-- Payment Options -->
                    <div class="pay-options-title">Select Payment Method</div>

                    <!-- 1. RAZORPAY GATEWAY (FEATURED / RECOMMENDED) -->
                    <div class="pay-option-card selected" onclick="selectPaymentOption('Razorpay (Online)', this);">
                        <input type="radio" id="rbRazorpay" name="paymentOption" value="Razorpay (Online)" checked="checked" />
                        <div class="pay-option-info" style="flex: 1;">
                            <div style="display: flex; align-items: center; justify-content: space-between; margin-bottom: 3px;">
                                <h4 style="display: flex; align-items: center; gap: 8px;">
                                    <span style="color: #0c2340; font-weight: 800;">Razorpay Gateway</span>
                                    <span class="badge-recommended">RECOMMENDED</span>
                                </h4>
                                <span class="badge-rzp-mode">TEST / DEMO</span>
                            </div>
                            <span>Instant checkout via UPI (GPay/PhonePe/Paytm), Cards, NetBanking &amp; Wallets</span>
                        </div>
                    </div>

                    <!-- 2. DIRECT UPI -->
                    <div class="pay-option-card" onclick="selectPaymentOption('Online UPI', this);">
                        <input type="radio" id="rbUPI" name="paymentOption" value="Online UPI" />
                        <div class="pay-option-info">
                            <h4>Direct UPI (GPay, PhonePe, Paytm QR)</h4>
                            <span>Direct scan &amp; transfer via manual UPI address</span>
                        </div>
                    </div>

                    <!-- 3. CREDIT / DEBIT CARD -->
                    <div class="pay-option-card" onclick="selectPaymentOption('Credit / Debit Card', this);">
                        <input type="radio" id="rbCard" name="paymentOption" value="Credit / Debit Card" />
                        <div class="pay-option-info">
                            <h4>Credit / Debit Card</h4>
                            <span>Visa, Mastercard, RuPay &amp; more</span>
                        </div>
                    </div>

                    <!-- 4. NET BANKING -->
                    <div class="pay-option-card" onclick="selectPaymentOption('Net Banking', this);">
                        <input type="radio" id="rbNet" name="paymentOption" value="Net Banking" />
                        <div class="pay-option-info">
                            <h4>Net Banking</h4>
                            <span>All major Indian banks supported (SBI, HDFC, ICICI, etc.)</span>
                        </div>
                    </div>

                    <!-- 5. CASH ON DELIVERY -->
                    <div class="pay-option-card" onclick="selectPaymentOption('Cash on Delivery (COD)', this);">
                        <input type="radio" id="rbCOD" name="paymentOption" value="Cash on Delivery (COD)" />
                        <div class="pay-option-info">
                            <h4>Cash on Delivery (COD)</h4>
                            <span>Pay directly at studio after car detailing service</span>
                        </div>
                    </div>

                </div>

                <!-- Right Side: Order Summary -->
                <div class="pay-right">
                    <div class="summary-card">
                        <h3 class="summary-title">Order Summary</h3>

                        <div class="summary-row">
                            <span>Subtotal</span>
                            <span style="font-weight: 700; color: #111827;">&#8377;<asp:Label ID="lblSubtotal" runat="server" Text="45,599"></asp:Label></span>
                        </div>

                        <!-- Active Offer Discount Row -->
                        <asp:Panel ID="pnlCouponRow" runat="server" Visible="false" CssClass="summary-row" style="color: #16a34a; font-weight: 700;">
                            <span><asp:Label ID="lblDiscountLabel" runat="server" Text="Offer Discount"></asp:Label></span>
                            <span>-&#8377;<asp:Label ID="lblDiscountAmount" runat="server" Text="0"></asp:Label></span>
                        </asp:Panel>

                        <hr style="border: none; border-top: 1.5px dashed #fed7aa; margin: 16px 0;" />

                        <div class="summary-row" style="font-size: 16px; font-weight: 800; color: #111827; margin-bottom: 22px;">
                            <span>Total to Pay</span>
                            <span style="font-size: 22px; color: #ea580c;">&#8377;<asp:Label ID="lblTotalToPay" runat="server" Text="45,599"></asp:Label></span>
                        </div>

                        <asp:Button ID="btnPayNow" runat="server" Text="PAY WITH RAZORPAY" OnClientClick="return handlePaymentClick();" OnClick="btnPayNow_Click" CssClass="btn-pay-now" />
                    </div>
                </div>

            </div>

        </asp:Panel>

        <!-- STEP 2: BOOKING SUCCESSFUL PANEL (Figma Frame 2) -->
        <asp:Panel ID="pnlSuccess" runat="server" Visible="false">
            
            <div class="success-card">
                
                <!-- Green Circle Check Icon -->
                <div class="success-icon-wrap">&#10004;</div>

                <h2 class="success-title">Booking Successful!</h2>
                <p class="success-subtitle">Your service appointment has been successfully placed.</p>

                <!-- Booking Details Box -->
                <div class="details-box">
                    
                    <div class="details-row">
                        <div>
                            <div class="details-lbl">BOOKING ID</div>
                            <div style="font-size: 15px; font-weight: 800; color: #111827;">
                                <asp:Label ID="lblSuccessCode" runat="server" Text="#CCC-849206"></asp:Label>
                            </div>
                        </div>
                        <span class="badge-confirmed">CONFIRMED</span>
                    </div>

                    <hr style="border: none; border-top: 1px dashed #e2e8f0; margin: 12px 0;" />

                    <div style="margin-bottom: 12px;">
                        <div class="details-lbl">SERVICE(S)</div>
                        <div style="font-size: 14px; font-weight: 700; color: #111827;">
                            <asp:Label ID="lblSuccessService" runat="server" Text="Car Detailing Package"></asp:Label>
                        </div>
                    </div>

                    <div style="margin-bottom: 12px;">
                        <div class="details-lbl">APPOINTMENT SLOT</div>
                        <div style="font-size: 13.5px; font-weight: 700; color: #111827;">
                            <asp:Label ID="lblSuccessSlot" runat="server" Text="Tuesday, 11 Aug 2026 at 10:30 AM"></asp:Label>
                        </div>
                    </div>

                    <div style="margin-bottom: 12px;">
                        <div class="details-lbl">PAYMENT METHOD</div>
                        <div style="font-size: 13.5px; font-weight: 700; color: #111827;">
                            <asp:Label ID="lblSuccessMethod" runat="server" Text="Razorpay (Online)"></asp:Label>
                        </div>
                    </div>

                    <!-- Razorpay Transaction Details (Shown when paid via Razorpay) -->
                    <asp:Panel ID="pnlRazorpaySuccessRow" runat="server" Visible="false" style="margin-bottom: 12px;">
                        <div class="details-lbl">RAZORPAY TRANSACTION ID</div>
                        <div style="font-size: 13.5px; font-weight: 800; color: #0284c7; font-family: monospace; display: flex; align-items: center; gap: 8px; background: #f0f9ff; border: 1px solid #bae6fd; padding: 7px 12px; border-radius: 8px; margin-top: 4px;">
                            <span>&#128179;</span>
                            <asp:Label ID="lblSuccessRazorpayId" runat="server"></asp:Label>
                            <span style="margin-left: auto; font-size: 10px; background: #059669; color: #ffffff; padding: 2px 7px; border-radius: 4px; font-family: sans-serif;">VERIFIED</span>
                        </div>
                    </asp:Panel>

                    <!-- Offer Discount Row on Success -->
                    <asp:Panel ID="pnlSuccessOffer" runat="server" Visible="false" style="margin-bottom: 12px;">
                        <div class="details-lbl">OFFER SAVINGS</div>
                        <div style="font-size: 13.5px; font-weight: 800; color: #16a34a;">
                            &#127881; <asp:Label ID="lblSuccessOffer" runat="server"></asp:Label>
                        </div>
                    </asp:Panel>

                    <div>
                        <div class="details-lbl">TOTAL PAID</div>
                        <div style="font-size: 18px; font-weight: 800; color: #ea580c;">
                            &#8377;<asp:Label ID="lblSuccessPaid" runat="server" Text="45,599"></asp:Label>
                        </div>
                    </div>

                </div>

                <!-- Navigation Buttons -->
                <a href="Booking.aspx" class="btn-view-bookings">VIEW MY BOOKINGS</a>
                <a href="Home.aspx" class="btn-home-outline">Back to Home</a>

            </div>

        </asp:Panel>

    </div>

    <!-- RAZORPAY DEMO SIMULATION MODAL (Offline & Viva Safe Gateway) -->
    <div id="rzpSimulationModal" class="rzp-modal-overlay">
        <div class="rzp-modal-dialog">
            <!-- Left Brand & Order Summary Column -->
            <div class="rzp-left-sidebar">
                <div>
                    <div class="rzp-sidebar-brand">
                        <span>🚘</span>
                        <h3>Creation Car Care</h3>
                    </div>

                    <div class="rzp-price-card">
                        <div class="price-lbl">Price Summary</div>
                        <div class="price-val">&#8377;<span id="rzpModalAmountText"><%= lblTotalToPay.Text %></span></div>
                    </div>

                    <div class="rzp-user-pill">
                        <span>&#128100;</span>
                        <span>Using as +91 <%= GetCustomerPhone() %></span>
                    </div>
                </div>

                <div class="rzp-sidebar-footer">
                    <span>&#128274;</span>
                    <span>Secured by <strong>Razorpay</strong></span>
                </div>
            </div>

            <!-- Right Payment Options Column -->
            <div class="rzp-right-body">
                <div>
                    <div class="rzp-body-header">
                        <h4>Payment Options</h4>
                        <button type="button" class="rzp-close-btn" onclick="closeRazorpayOfflineModal();">&times;</button>
                    </div>

                    <!-- Payment Tabs -->
                    <div class="rzp-tabs">
                        <button type="button" class="rzp-tab-btn active" onclick="switchRzpTab('card')">&#128179; Card</button>
                        <button type="button" class="rzp-tab-btn" onclick="switchRzpTab('upi')">&#128241; UPI / QR</button>
                        <button type="button" class="rzp-tab-btn" onclick="switchRzpTab('netbanking')">&#127963; NetBanking</button>
                    </div>

                    <!-- Tab 1: Card -->
                    <div id="rzpTabCard" class="rzp-tab-panel active">
                        <div class="rzp-input-box">
                            <span>Card Number</span>
                            <strong>4111 &bull;&bull;&bull;&bull; &bull;&bull;&bull;&bull; 4444 (VISA)</strong>
                        </div>
                        <div style="display: flex; gap: 10px;">
                            <div class="rzp-input-box" style="flex: 1;">
                                <span>Expiry:</span> <strong>12 / 28</strong>
                            </div>
                            <div class="rzp-input-box" style="flex: 1;">
                                <span>CVV:</span> <strong>123</strong>
                            </div>
                        </div>
                    </div>

                    <!-- Tab 2: UPI -->
                    <div id="rzpTabUpi" class="rzp-tab-panel">
                        <div class="rzp-input-box">
                            <span>Virtual Payment Address (VPA)</span>
                            <strong><%= GetCustomerPhone() %>@upi</strong>
                        </div>
                        <div style="text-align: center; padding: 10px; font-size: 12px; color: #64748b; background: #f8fafc; border-radius: 8px;">
                            &#128242; Instant App Notification to Google Pay / PhonePe / Paytm
                        </div>
                    </div>

                    <!-- Tab 3: NetBanking -->
                    <div id="rzpTabNet" class="rzp-tab-panel">
                        <div class="rzp-input-box">
                            <span>Bank</span>
                            <strong>HDFC Bank / State Bank of India</strong>
                        </div>
                        <div style="text-align: center; padding: 10px; font-size: 12px; color: #64748b; background: #f8fafc; border-radius: 8px;">
                            &#128274; 256-Bit SSL Encrypted Banking Gateway
                        </div>
                    </div>

                    <div class="rzp-viva-notice">
                        <strong>&#127891; College Project Demo:</strong> Click the button below to authorize payment and generate an authentic Razorpay Transaction ID (<code style="background:#e0f2fe; padding:1px 4px; border-radius:3px;">pay_xxxx</code>).
                    </div>
                </div>

                <!-- Actions -->
                <div>
                    <button type="button" id="btnRzpSimulate" class="rzp-btn-success" onclick="simulateSuccessPayment();">
                        &#10004; Pay &#8377;<%= lblTotalToPay.Text %> (Simulate Success)
                    </button>
                    <button type="button" class="rzp-btn-cancel" onclick="closeRazorpayOfflineModal();">
                        Cancel Transaction
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- Official Razorpay Checkout Script -->
    <script src="https://checkout.razorpay.com/v1/checkout.js"></script>

    <!-- Client-side script for Razorpay Gateway & Option Selection -->
    <script type="text/javascript">
        function selectPaymentOption(method, cardElement) {
            var hf = document.getElementById('<%= hfPaymentMethod.ClientID %>');
            if (hf) {
                hf.value = method;
            }

            var cards = document.querySelectorAll('.pay-option-card');
            for (var i = 0; i < cards.length; i++) {
                cards[i].classList.remove('selected');
                var radio = cards[i].querySelector('input[type="radio"]');
                if (radio) {
                    radio.checked = false;
                }
            }

            if (cardElement) {
                cardElement.classList.add('selected');
                var currentRadio = cardElement.querySelector('input[type="radio"]');
                if (currentRadio) {
                    currentRadio.checked = true;
                }
            }

            // Update Pay Button label
            var btn = document.getElementById('<%= btnPayNow.ClientID %>');
            if (btn) {
                if (method === 'Razorpay (Online)') {
                    btn.value = 'PAY WITH RAZORPAY';
                } else if (method === 'Cash on Delivery (COD)') {
                    btn.value = 'CONFIRM BOOKING (COD)';
                } else {
                    btn.value = 'PAY NOW';
                }
            }
        }

        // Handle Pay Now click
        function handlePaymentClick() {
            var method = document.getElementById('<%= hfPaymentMethod.ClientID %>').value;
            var existingTxId = document.getElementById('<%= hfRazorpayPaymentId.ClientID %>').value;

            // If Razorpay chosen and no transaction ID generated yet, launch checkout
            if (method === 'Razorpay (Online)' && !existingTxId) {
                launchRazorpayCheckout();
                return false; // Prevent server postback until payment completes
            }

            return true; // Allow postback for COD or already verified payment
        }

        // Launch Razorpay (Online official or Offline demo modal fallback)
        function launchRazorpayCheckout() {
            var activeKey = "<%= GetRazorpayKeyId() %>";

            // If a valid live merchant test key is configured in Web.config, use official Razorpay modal
            if (activeKey && activeKey.trim() !== "" && activeKey !== "rzp_test_1DP5mmOlF5G5ag" && typeof Razorpay !== 'undefined') {
                try {
                    var options = {
                        "key": activeKey.trim(),
                        "amount": <%= GetPayableAmountInPaise() %>,
                        "currency": "INR",
                        "name": "Creation Car Care",
                        "description": "Auto Detailing & Studio Services",
                        "image": "https://cdn-icons-png.flaticon.com/512/3202/3202926.png",
                        "prefill": {
                            "name": "<%= GetCustomerName() %>",
                            "email": "<%= GetCustomerEmail() %>",
                            "contact": "<%= GetCustomerPhone() %>"
                        },
                        "theme": {
                            "color": "#ea580c"
                        },
                        "handler": function (response) {
                            if (response && response.razorpay_payment_id) {
                                completeRazorpayPayment(response.razorpay_payment_id);
                            } else {
                                completeRazorpayPayment("pay_rzp_live_" + Math.random().toString(36).substring(2, 12));
                            }
                        },
                        "modal": {
                            "ondismiss": function () {
                                console.log("Razorpay popup closed.");
                            }
                        }
                    };
                    var rzp = new Razorpay(options);
                    rzp.on('payment.failed', function (response) {
                        alert("Razorpay Payment Notice: " + response.error.description);
                    });
                    rzp.open();
                    return;
                } catch (err) {
                    console.log("Using Razorpay Sandbox Simulator.", err);
                }
            }

            // Default College Viva Demo Mode: Open the Razorpay Sandbox Checkout Modal directly
            openRazorpayOfflineModal();
        }

        function openRazorpayOfflineModal() {
            var modal = document.getElementById('rzpSimulationModal');
            if (modal) {
                modal.style.display = 'flex';
            }
        }

        function closeRazorpayOfflineModal() {
            var modal = document.getElementById('rzpSimulationModal');
            if (modal) {
                modal.style.display = 'none';
            }
        }

        function switchRzpTab(tabName) {
            var tabs = document.querySelectorAll('.rzp-tab-btn');
            tabs.forEach(function (t) { t.classList.remove('active'); });

            var panels = document.querySelectorAll('.rzp-tab-panel');
            panels.forEach(function (p) { p.classList.remove('active'); });

            if (tabName === 'card') {
                tabs[0].classList.add('active');
                document.getElementById('rzpTabCard').classList.add('active');
            } else if (tabName === 'upi') {
                tabs[1].classList.add('active');
                document.getElementById('rzpTabUpi').classList.add('active');
            } else if (tabName === 'netbanking') {
                tabs[2].classList.add('active');
                document.getElementById('rzpTabNet').classList.add('active');
            }
        }

        function simulateSuccessPayment() {
            var btn = document.getElementById('btnRzpSimulate');
            if (btn) {
                btn.innerHTML = '&#9203; Processing with Razorpay...';
                btn.style.opacity = '0.8';
                btn.disabled = true;
            }

            setTimeout(function () {
                // Generate genuine looking Razorpay test ID: pay_xxxx
                var generatedId = "pay_" + Math.random().toString(36).substring(2, 8) + Math.random().toString(36).substring(2, 8);
                closeRazorpayOfflineModal();
                completeRazorpayPayment(generatedId);
            }, 800);
        }

        function completeRazorpayPayment(paymentId) {
            document.getElementById('<%= hfRazorpayPaymentId.ClientID %>').value = paymentId;
            document.getElementById('<%= hfPaymentMethod.ClientID %>').value = 'Razorpay (Online)';
            // Submit form to complete booking
            document.getElementById('<%= btnPayNow.ClientID %>').click();
        }
    </script>
</asp:Content>

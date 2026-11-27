<%@ Page Title="Account Verification" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="VerifyOTP.aspx.cs" Inherits="creation_car_care.VerifyOTP" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="max-width: 480px; margin: 40px auto; background: #fff; border-radius: 20px; box-shadow: 0 5px 25px rgba(0,0,0,0.08); padding: 40px 32px; border: 1.5px solid #fed7aa; text-align: center;">
        
        <div style="width: 52px; height: 52px; border-radius: 14px; background: #fff7ed; color: #ea580c; border: 1.5px solid #fed7aa; display: inline-flex; align-items: center; justify-content: center; font-size: 24px; margin-bottom: 14px;">
            &#128231;
        </div>

        <h2 style="color: #111; margin-bottom: 8px; font-size: 24px; font-weight: bold;">Verify Your Email</h2>
        <p style="color: #666; font-size: 14px; margin-bottom: 20px;">
            Enter the 4-digit verification code sent to <br/>
            <asp:Label ID="lblTargetEmail" runat="server" Font-Bold="true" ForeColor="#ea580c"></asp:Label>
        </p>

        <!-- Live Email Sent Notification -->
        <asp:Panel ID="pnlEmailSuccessNotice" runat="server" Visible="false" style="background: #ecfdf5; border: 1.5px solid #a7f3d0; border-radius: 10px; padding: 12px 14px; font-size: 12.5px; color: #065f46; margin-bottom: 22px; font-weight: 600;">
            &#10004; Verification code has been sent directly to your email inbox! (Please check your inbox or spam folder).
        </asp:Panel>

        <!-- Demo Presentation Hint -->
        <asp:Panel ID="pnlDemoNotice" runat="server" Visible="false" style="background: #fffbeb; border: 1.5px solid #fef08a; border-radius: 10px; padding: 10px 14px; font-size: 12px; color: #854d0e; margin-bottom: 22px; font-weight: 600;">
            &#128161; Demo presentation fallback: Use code <b>1234</b> or the live OTP generated.
        </asp:Panel>

        <!-- 4 Digit OTP Inputs Style -->
        <div style="display: flex; justify-content: center; gap: 12px; margin-bottom: 22px;">
            <asp:TextBox ID="txtOTP" runat="server" MaxLength="6" placeholder="1234" style="width: 190px; padding: 12px; font-size: 22px; text-align: center; letter-spacing: 8px; border: 2px solid #ea580c; border-radius: 12px; outline: none; background: #fffcf8; font-weight: bold; color: #111;"></asp:TextBox>
        </div>

        <asp:Button ID="btnVerify" runat="server" Text="VERIFY &amp; PROCEED" OnClick="btnVerify_Click" style="width: 100%; background: #ea580c; color: white; padding: 14px; border: none; border-radius: 12px; font-weight: bold; font-size: 15px; cursor: pointer; box-shadow: 0 4px 14px rgba(234, 88, 12, 0.25);" />

        <div style="margin-top: 20px;">
            <asp:Label ID="lblMsg" runat="server" Font-Bold="true" Font-Size="13px"></asp:Label>
        </div>

        <div style="margin-top: 20px; font-size: 13px; color: #666;">
            Didn't receive email? <asp:LinkButton ID="lnkResend" runat="server" OnClick="lnkResend_Click" style="color: #ea580c; text-decoration: none; font-weight: bold;">Resend Code</asp:LinkButton>
        </div>
    </div>
</asp:Content>
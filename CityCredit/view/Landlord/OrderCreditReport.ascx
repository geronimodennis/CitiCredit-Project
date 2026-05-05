<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="OrderCreditReport.ascx.cs" Inherits="CitiCredit.Landlord.OrderCreditReport1" %>
    <div style="width:100%; float:left;">                       
        <div style="width:20%; float:left;">f
            First Name:<span class="red">*</span><br />
            <asp:TextBox ID="txtTenantFirstName" runat="server" Columns="12"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rqdTenantFirstName" runat="server" ControlToValidate="txtTenantFirstName" 
            CssClass="failureNotification" ErrorMessage="Tenant First Name is required." ToolTip="Tenant First Name is required."
            ValidationGroup="RegisterUserValidationGroup">*
            </asp:RequiredFieldValidator>  
        </div>   
        <div style="width:20%; float:left;">
            Last Name:<span class="red">*</span><br />
            <asp:TextBox ID="txtTenantLastName" runat="server" Columns="12"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rqdtxtTenantLastName" runat="server" ControlToValidate="txtTenantLastName" 
            CssClass="failureNotification" ErrorMessage="Tenant Last Name is required." ToolTip="Tenant Last Name is required."
            ValidationGroup="RegisterUserValidationGroup">*
            </asp:RequiredFieldValidator>  
        </div>  
        <div style="width:20%; float:left;">
            Email:<span class="red">*</span><br />
            <asp:TextBox ID="txtTenantEmail" runat="server" Columns="15"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rqdtxtTenantEmail" runat="server" ControlToValidate="txtTenantEmail" 
            CssClass="failureNotification" ErrorMessage="Tenant Email is required." ToolTip="Tenant Email is required."
            ValidationGroup="RegisterUserValidationGroup">*
            </asp:RequiredFieldValidator>  
        </div>  
        <div style="width:20%; float:left;">
            Social Security Number:<span class="red">*</span><br />
            <asp:TextBox ID="txtTenantSSN" runat="server" Columns="12"></asp:TextBox>
            <br />(e.g. xxx-xx-xxxx)
            <asp:RequiredFieldValidator ID="rqdtxtTenantSSN" runat="server" ControlToValidate="txtTenantSSN" 
            CssClass="failureNotification" ErrorMessage="Tenant Social Security Number is required." ToolTip="Tenant Social Security Number is required."
            ValidationGroup="RegisterUserValidationGroup">*
            </asp:RequiredFieldValidator>  
        </div>
        <div style="width:20%; float:left;">
            Date of Birth:<span class="red">*</span><br />
            <asp:TextBox ID="txtDOB" runat="server"  Columns="10"></asp:TextBox>
            <br />(e.g. mm-dd-yyyy)
            <asp:RequiredFieldValidator ID="rqdtxtDOB" runat="server" ControlToValidate="txtDOB" 
            CssClass="failureNotification" ErrorMessage="Tenant Date of Birth is required." ToolTip="Tenant Date of Birth is required."
            ValidationGroup="RegisterUserValidationGroup">*
            </asp:RequiredFieldValidator>  
        </div>        
    </div> 
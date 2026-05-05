<%@ Page Title="Order Credit Report for Group" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="OrderCreditReportGroup.aspx.cs" Inherits="CityCredit.Landlord.OrderCreditReportGroup" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link href="../Styles/landlord.css" rel="stylesheet" type="text/css" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>    
    <asp:UpdatePanel ID="updError" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
            <asp:Label ID="lblErrorMessage" runat="server" Text="" Font-Bold="True" Font-Size="Medium" Font-Italic="True" EnableViewState="False" ForeColor="#990000">
            </asp:Label>
        </ContentTemplate>
    </asp:UpdatePanel>   

    <div class="wholePortion">        
        <div class="leftPortion">
            <div id="menu2">
                <ul>
                    <!-- CSS Tabs -->
                    <li><asp:HyperLink ID="lnkAddProperty" runat="server" NavigateUrl="~/view/Landlord/AddProperty.aspx">Add Property</asp:HyperLink></li>
                    <li><asp:HyperLink ID="lnkOrderCreditReportIndividual" runat="server" NavigateUrl="~/view/Landlord/OrderCreditReport.aspx">Order Credit Report (Individual)</asp:HyperLink></li>
                    <li><asp:HyperLink ID="lnkOrderCreditReportGroup" runat="server" NavigateUrl="~/view/Landlord/OrderCreditReportGroup.aspx">Order Credit Report (Group)</asp:HyperLink></li>
                    <li><asp:HyperLink ID="lnkEditOrder" runat="server" NavigateUrl="~/view/Landlord/EditOrder.aspx">Edit Order</asp:HyperLink></li>
                    <li><asp:HyperLink ID="lnkEditProperty" runat="server" NavigateUrl="~/view/Landlord/EditProperty.aspx">Edit Property</asp:HyperLink></li>
                    <li><asp:HyperLink ID="lnkEditProfile" runat="server" NavigateUrl="~/view/Landlord/EditProfile.aspx">Edit   Profile</asp:HyperLink></li>
                </ul>
           </div>
        </div>
        <div class="rightPortion">
            <h1 style="color:Green; font-size:Large; text-align:center;">Order Credit Report for Tenants As A Group</h1>
            <span class="failureNotification">
                <asp:Literal ID="ErrorMessage" runat="server"></asp:Literal>
            </span>
            <asp:ValidationSummary ID="RegisterUserValidationSummary" runat="server" CssClass="failureNotification" 
                ValidationGroup="RegisterUserValidationGroup"/>  
            <asp:SqlDataSource ID="sqlAddTenant" runat="server" 
                ConnectionString="<%$ ConnectionStrings:mainconnection %>"               
                InsertCommand="INSERT INTO Order_Tenant 
                                 (PropertyId, UnitNo, RentAmt, DepositAmt, LeaseTerm, TenantLastName, TenantFirstName, TenantEmail, TenantPhoneNo, TenantExt, 
                                 Date, TenantSSNo, TenantDOB, TenantStreet, TenantCity, TenantState , TenantZip, isActive, TenantGroupId, UserId)  
                               VALUES(@PropertyId, @UnitNo, @RentAmt, @DepositAmt, @LeaseTerm, @TenantLastName, @TenantFirstName, @TenantEmail, @TenantPhoneNo, @TenantExt, 
                                 GETDATE(), @TenantSSNo, @TenantDOB, @TenantStreet, @TenantCity, @TenantState , @TenantZip, 1, @TenantGroupId, @UserId);
                                 SELECT @OrderId = SCOPE_IDENTITY()" 
                oninserted="sqlAddTenant_Inserted" 
                >
                <InsertParameters>
                    <asp:Parameter Name="OrderId" Direction="Output" Type="Int32" />
                </InsertParameters>
            </asp:SqlDataSource>    
            <asp:FormView ID="fmvAddTenant" runat="server" DefaultMode="Insert" 
                EnableViewState="False" DataSourceID="sqlAddTenant"                               
                oniteminserted="fmvAddTenant_ItemInserted" 
                oniteminserting="fmvAddTenant_ItemInserting" Width="100%">
                <InsertItemTemplate>          
                    <fieldset>
                    <legend>Property Information</legend>                    
                        <div style="width:100%; float:left;">                       
                            <div style="width:25%; float:left;">
                                Rental Property Name:<span class="red">*</span><br />
                                <asp:SqlDataSource ID="sqlProperty" runat="server" ConnectionString="<%$ ConnectionStrings:mainconnection %>" 
                                    OnSelecting="sqlProperty_OnSelecting"
                                    SelectCommand="SELECT 0 AS PropertyId, 'Choose a Property' AS PropertyName UNION SELECT PropertyId, PropertyName 
                                        FROM Property WHERE UserId = @UserId AND isActive = 1">
                                    <SelectParameters>
                                        <asp:Parameter name="UserId" type="String"/>                                  
                                    </SelectParameters>                            
                                </asp:SqlDataSource>                                                                       
                                <asp:DropDownList ID="drdProperty" runat="server" DataSourceID="sqlProperty" SelectedValue='<%# Bind("PropertyId") %>'
                                    DataTextField="PropertyName" DataValueField="PropertyId" EnableViewState="False">   
                                </asp:DropDownList>
                                <asp:RequiredFieldValidator id="rqdProperty" runat="server" ErrorMessage="You must choose a property." 
                                    CssClass="failureNotification" ControlToValidate="drdProperty" InitialValue="0"
                                    ValidationGroup="RegisterUserValidationGroup">*
                                </asp:RequiredFieldValidator>
                            </div>
                            <div style="width:15%; float:left;">
                                Unit Number:<span class="red">*</span><br />
                                <asp:TextBox ID="txtUnitNo" runat="server" Columns="7" Text='<%# Bind("UnitNo") %>'></asp:TextBox>
                            </div>
                            <div style="width:15%; float:left;">
                                Rent Amount:<span class="red">*</span><br />
                                $<asp:TextBox ID="txtRentAmt" runat="server" Columns="7" Text='<%# Bind("RentAmt") %>'></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rqdRentAmt" runat="server" ControlToValidate="txtRentAmt" 
                                    CssClass="failureNotification" ErrorMessage="Rent amount is required." ToolTip="Rent amount is required."
                                    ValidationGroup="RegisterUserValidationGroup">*
                                </asp:RequiredFieldValidator>  
                            </div>
                            <div style="width:15%; float:left;">
                                Deposit Amount:<span class="red">*</span><br />
                                $<asp:TextBox ID="txtDepositAmount" runat="server" Columns="7" Text='<%# Bind("DepositAmt") %>'></asp:TextBox>                            
                            </div>
                            <div style="width:20%; float:left;">
                                Lease Term:<span class="red">*</span><br />
                                <asp:TextBox ID="txtLeaseTerm" runat="server" Columns="7" Text='<%# Bind("LeaseTerm") %>'></asp:TextBox>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtLeaseTerm" 
                                    CssClass="failureNotification" ErrorMessage="Lease term is required." ToolTip="Lease term is required."
                                    ValidationGroup="RegisterUserValidationGroup"  Display="None">
                                </asp:RequiredFieldValidator>Months  
                            </div>
                        </div>
                    </fieldset>            
                    <fieldset>
                        <legend>Tenant</legend>
                        <div style="width:100%; float:left;">                       
                            <div style="width:20%; float:left;">
                                First Name:<span class="red">*</span><br />
                                <asp:TextBox ID="txtTenantFirstName" runat="server" Columns="12" Text='<%# Bind("TenantFirstName") %>'></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rqdTenantFirstName" runat="server" ControlToValidate="txtTenantFirstName" 
                                CssClass="failureNotification" ErrorMessage="Tenant First Name is required." ToolTip="Tenant First Name is required."
                                ValidationGroup="RegisterUserValidationGroup">*
                                </asp:RequiredFieldValidator>  
                            </div>                            
                            <div style="width:20%; float:left;">
                                Last Name:<span class="red">*</span><br />
                                <asp:TextBox ID="txtTenantLastName" runat="server" Columns="12" Text='<%# Bind("TenantLastName") %>'></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rqdtxtTenantLastName" runat="server" ControlToValidate="txtTenantLastName" 
                                CssClass="failureNotification" ErrorMessage="Tenant Last Name is required." ToolTip="Tenant Last Name is required."
                                ValidationGroup="RegisterUserValidationGroup">*
                                </asp:RequiredFieldValidator>  
                            </div>  
                            <div style="width:20%; float:left;">
                                Email:<span class="red">*</span><br />
                                <asp:TextBox ID="txtTenantEmail" runat="server" Columns="15" Text='<%# Bind("TenantEmail") %>'></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rqdtxtTenantEmail" runat="server" ControlToValidate="txtTenantEmail" 
                                CssClass="failureNotification" ErrorMessage="Tenant Email is required." ToolTip="Tenant Email is required."
                                ValidationGroup="RegisterUserValidationGroup">*
                                </asp:RequiredFieldValidator>  
                            </div>  
                            <div style="width:30%; float:left;">
                                Phone:<span class="red">*</span><br />
                                <asp:TextBox ID="txtTenantPhoneNo1" runat="server" MaxLength="3" Columns="3"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rqdtxtTenantPhoneNo1" runat="server" ControlToValidate="txtTenantPhoneNo1" 
                                    CssClass="failureNotification" ErrorMessage="1st 3 Digits of Phone number is required." ToolTip="1st 3 Digits of Phone number is required."
                                     ValidationGroup="RegisterUserValidationGroup" Display="None">
                                </asp:RequiredFieldValidator>- 
                                <asp:TextBox ID="txtTenantPhoneNo2" runat="server" MaxLength="3" Columns="3"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rqdtxtTenantPhoneNo2" runat="server" ControlToValidate="txtTenantPhoneNo2" 
                                    CssClass="failureNotification" ErrorMessage="Next 3 Digits of Phone number is required." ToolTip="Next 3 Digits of Phone number is required."
                                     ValidationGroup="RegisterUserValidationGroup" Display="None">
                                </asp:RequiredFieldValidator>- 
                                <asp:TextBox ID="txtTenantPhoneNo3" runat="server" MaxLength="4" Columns="4"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rqdtxtTenantPhoneNo3" runat="server" ControlToValidate="txtTenantPhoneNo3" 
                                    CssClass="failureNotification" ErrorMessage="Last 4 Digits of Phone number is required." ToolTip="Last 4 Digits of Phone number is required."
                                     ValidationGroup="RegisterUserValidationGroup" Display="None">
                                </asp:RequiredFieldValidator> 
                                <br />(e.g. xxx-xxx-xxxx)    
                            </div>  
                            <div style="width:10%; float:left;">
                                Ext:<span class="red">*</span><br />
                                <asp:TextBox ID="txtTenantExt" runat="server" Columns="7" Text='<%# Bind("TenantExt") %>'></asp:TextBox>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtTenantExt" 
                                CssClass="failureNotification" ErrorMessage="Tenant Phone Ext is required." ToolTip="Tenant Phone Ext is required."
                                ValidationGroup="RegisterUserValidationGroup">*
                                </asp:RequiredFieldValidator>  
                            </div>  
                        </div>
                        <div style="width:100%; float:left;">
                            <div style="width:40%; float:left;">
                                SS Number:<span class="red">*</span><br />
                                <asp:TextBox ID="txtTenantSSN1" runat="server" MaxLength="3" Columns="3"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rqdtxtTenantSSN1" runat="server" ControlToValidate="txtTenantSSN1" 
                                CssClass="failureNotification" ErrorMessage="1st 3 Digits of Social Security Number is required." ToolTip="1st 3 Digits of Social Security Number is required."
                                 ValidationGroup="RegisterUserValidationGroup" Display="None">
                                </asp:RequiredFieldValidator>- 
                                <asp:TextBox ID="txtTenantSSN2" runat="server" MaxLength="2" Columns="2"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rqdtxtTenantSSN2" runat="server" ControlToValidate="txtTenantSSN2" 
                                CssClass="failureNotification" ErrorMessage="Next 2 Digits of Social Security Number is required." ToolTip="Next 2 Digits of Social Security Number is required."
                                 ValidationGroup="RegisterUserValidationGroup" Display="None">
                                </asp:RequiredFieldValidator>- 
                                <asp:TextBox ID="txtTenantSSN3" runat="server" MaxLength="4" Columns="4"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rqdtxtTenantSSN3" runat="server" ControlToValidate="txtTenantSSN3" 
                                CssClass="failureNotification" ErrorMessage="Last 4 Digits of Social Security Number is required." ToolTip="Last 4 Digits of Social Security Number is required."
                                 ValidationGroup="RegisterUserValidationGroup" Display="None">
                                </asp:RequiredFieldValidator> 
                                <br />(e.g.  xxx-xx-xxxx)         
                            </div>
                            <div style="width:30%; float:left;">
                                Date of Birth:<span class="red">*</span><br />
                                <asp:TextBox ID="txtTenanttDOB1" runat="server" MaxLength="2" Columns="2"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rqdtxtTenanttDOB1" runat="server" ControlToValidate="txtTenanttDOB1" 
                                CssClass="failureNotification" ErrorMessage="1st 3 Digits of Social Security Number is required." ToolTip="1st 3 Digits of Social Security Number is required."
                                 ValidationGroup="RegisterUserValidationGroup" Display="None">
                                </asp:RequiredFieldValidator>- 
                                <asp:TextBox ID="txtTenanttDOB2" runat="server" MaxLength="2" Columns="2"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rqdtxtTenanttDOB2" runat="server" ControlToValidate="txtTenanttDOB2" 
                                CssClass="failureNotification" ErrorMessage="Next 2 Digits of Social Security Number is required." ToolTip="Next 2 Digits of Social Security Number is required."
                                 ValidationGroup="RegisterUserValidationGroup" Display="None">
                                </asp:RequiredFieldValidator>- 
                                <asp:TextBox ID="txtTenanttDOB3" runat="server" MaxLength="4" Columns="4"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rqdtxtTenanttDOB3" runat="server" ControlToValidate="txtTenanttDOB3" 
                                CssClass="failureNotification" ErrorMessage="Last 4 Digits of Social Security Number is required." ToolTip="Last 4 Digits of Social Security Number is required."
                                 ValidationGroup="RegisterUserValidationGroup" Display="None">
                                </asp:RequiredFieldValidator>
                                <br />(e.g. mm-dd-yyyy)  
                            </div>        
                        </div>
                        <div style="width:100%; float:left;"> 
                            <div style="width:40%; float:left;">
                                Street:<span class="red">*</span><br />
                                <asp:TextBox ID="txtTenantStreet" runat="server" Columns="30" Text='<%# Bind("TenantStreet") %>'></asp:TextBox>                                
                                <asp:RequiredFieldValidator ID="rqdtxtTenantStreet" runat="server" ControlToValidate="txtTenantStreet" 
                                CssClass="failureNotification" ErrorMessage="Tenant Street Address is required." ToolTip="Tenant Street Address is required."
                                ValidationGroup="RegisterUserValidationGroup">*
                                </asp:RequiredFieldValidator>                                
                            </div>
                            <div style="width:20%; float:left;">
                                City:<span class="red">*</span><br />
                                <asp:TextBox ID="txtTenantCity" runat="server" Columns="12" Text='<%# Bind("TenantCity") %>'></asp:TextBox>                                
                                <asp:RequiredFieldValidator ID="rqdTxtTenantCity" runat="server" ControlToValidate="txtTenantCity" 
                                CssClass="failureNotification" ErrorMessage="Tenant City is required." ToolTip="Tenant City is required."
                                ValidationGroup="RegisterUserValidationGroup">*
                                </asp:RequiredFieldValidator>                                
                            </div>
                            <div style="width:20%; float:left;">
                                State:<span class="red">*</span><br />
                                <asp:TextBox ID="txtTenantState" runat="server" Columns="12" Text='<%# Bind("TenantState") %>'></asp:TextBox>                                
                                <asp:RequiredFieldValidator ID="rqdTxtTenantState" runat="server" ControlToValidate="txtTenantState" 
                                CssClass="failureNotification" ErrorMessage="Tenant State is required." ToolTip="Tenant State is required."
                                ValidationGroup="RegisterUserValidationGroup">*
                                </asp:RequiredFieldValidator>                                
                            </div>
                            <div style="width:20%; float:left;">
                                Zip Code:<span class="red">*</span><br />
                                <asp:TextBox ID="txtTenantZip" runat="server" Columns="7" Text='<%# Bind("TenantZip") %>'></asp:TextBox>                                
                                <asp:RequiredFieldValidator ID="rqdtxtTenantZip" runat="server" ControlToValidate="txtTenantZip" 
                                CssClass="failureNotification" ErrorMessage="Tenant Zip Code is required." ToolTip="Tenant Zip Code is required."
                                ValidationGroup="RegisterUserValidationGroup">*
                                </asp:RequiredFieldValidator>                                
                            </div>
                        </div>   
                    </fieldset>
                    <div style="width:100%; float:left; text-align:center">
                        <asp:Button id="InsertButton" text="Add Tenant" commandname="Insert" runat="server" EnableViewState="False" CssClass="button" />&nbsp;&nbsp;&nbsp;
                        <asp:Button id="CancelButton" text="Cancel" commandname="Cancel" runat="server" EnableViewState="False" CssClass="button" />
                    </div>
                </InsertItemTemplate>   
            </asp:FormView>            
            <fieldset>
            <legend>Tenant Group</legend>
            <asp:SqlDataSource ID="sqlShowOrders" runat="server" ConnectionString="<%$ ConnectionStrings:mainconnection %>"
                OnSelecting="sqlShowOrders_OnSelecting"
                SelectCommand="SELECT OrderId, PropertyId, UnitNo, RentAmt, DepositAmt, LeaseTerm, TenantLastName, TenantMiddleName, TenantFirstName, 
                    TenantEmail, TenantPhoneNo, TenantExt, OrderAmt, Date, TenantSSNo, TenantDOB, TenantStreet, TenantCity, TenantState, TenantZip, UserId 
                    FROM Order_Tenant WHERE TenantGroupId = @TenantGroupId AND isActive = 1"
                 DeleteCommand="DELETE FROM Order_Tenant WHERE OrderId = @OrderId"
                >
                <SelectParameters>
                    <asp:Parameter name="TenantGroupId" type="String"/>                                  
                </SelectParameters>
                <DeleteParameters>
                    <asp:Parameter Type="Int32" Name="OrderId" />
                </DeleteParameters>     
            </asp:SqlDataSource>        
            <asp:UpdatePanel ID="updTenants" runat="server" UpdateMode="Conditional">
            <ContentTemplate>
                <asp:DataList ID="dtaTenant" runat="server" HorizontalAlign="Center" DataSourceID="sqlShowOrders" DataKeyField="OrderId" 
                    OnDeleteCommand="dtaTenant_DeleteCommand">
                    <ItemTemplate>                      
                        <div style="width:100%; float:left;">                       
                            <div style="width:20%; float:left;">
                                First Name:<span class="red">*</span><br />
                                <asp:TextBox ID="txtFirstName" runat="server" Columns="12" Text='<%# Eval("TenantFirstName") %>'></asp:TextBox>                                
                            </div>                            
                            <div style="width:20%; float:left;">
                                Last Name:<span class="red">*</span><br />
                                <asp:TextBox ID="txtLastName" runat="server" Columns="12" Text='<%# Eval("TenantLastName") %>'></asp:TextBox>                                
                            </div>  
                            <div style="width:20%; float:left;">
                                Email:<span class="red">*</span><br />
                                <asp:TextBox ID="txtEmail" runat="server" Columns="15" Text='<%# Eval("TenantEmail") %>'></asp:TextBox>                                
                            </div>  
                            <div style="width:30%; float:left;">
                                Phone:<span class="red">*</span><br />
                                <asp:TextBox ID="txtPhoneNo" runat="server" Columns="12" Text='<%# Eval("TenantPhoneNo") %>'></asp:TextBox>                                                     </div>  
                            <div style="width:10%; float:left;">
                                Ext:<span class="red">*</span><br />
                                <asp:TextBox ID="txtExt" runat="server" Columns="7" Text='<%# Eval("TenantExt") %>'></asp:TextBox>                                
                            </div>  
                        </div>
                        <div style="width:100%; float:left;">
                            <div style="width:40%; float:left;">
                                SS Number:<span class="red">*</span><br />
                                <asp:TextBox ID="txtSSN" runat="server" Columns="12" Text='<%# Eval("TenantSSNo") %>'></asp:TextBox>                                     
                            </div>
                            <div style="width:30%; float:left;">
                                Date of Birth:<span class="red">*</span><br />
                                <asp:TextBox ID="txtDOB" runat="server" Columns="12" Text='<%# Eval("TenantDOB") %>'></asp:TextBox>                            
                            </div>        
                        </div>
                        <div style="width:100%; float:left;"> 
                            <div style="width:40%; float:left;">
                                Street:<span class="red">*</span><br />
                                <asp:TextBox ID="txtStreet" runat="server" Columns="30" Text='<%# Eval("TenantStreet") %>'></asp:TextBox>                                                     
                            </div>
                            <div style="width:20%; float:left;">
                                City:<span class="red">*</span><br />
                                <asp:TextBox ID="txtCity" runat="server" Columns="12" Text='<%# Eval("TenantCity") %>'></asp:TextBox>                                                          
                            </div>
                            <div style="width:20%; float:left;">
                                State:<span class="red">*</span><br />
                                <asp:TextBox ID="txtState" runat="server" Columns="12" Text='<%# Eval("TenantState") %>'></asp:TextBox>                                                    
                            </div>
                            <div style="width:20%; float:left;">
                                Zip Code:<span class="red">*</span><br />
                                <asp:TextBox ID="txtZip" runat="server" Columns="7" Text='<%# Eval("TenantZip") %>'></asp:TextBox>                                                       
                            </div>
                        </div>
                        <p>
                            <asp:Button ID="Delete" Runat="server" Text="Delete"  CommandName="delete" EnableViewState="False" CssClass="button" />
                        </p> 
                    </ItemTemplate>
                </asp:DataList>                        
            </ContentTemplate>
            </asp:UpdatePanel>
                <asp:Button ID="PlaceOrder" runat="server" Text="Button" 
                    onclick="PlaceOrder_Click" style="height: 26px" />
           </fieldset>             
        </div>        
   </div>
   <br />
   <br />
   <br />
</asp:Content>

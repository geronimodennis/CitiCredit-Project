<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="CreateProperty.aspx.cs" Inherits="CitiCredit.Landlord.CreateProperty" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <script language="javascript" type="text/javascript">
// <![CDATA[



// ]]>
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

	<fieldset>
    <legend>Property Information</legend>
    <table border='0' cellspacing='5' cellpadding='0'>
        <tr valign='top'>
            <td>
                <strong>Property Name</strong><span class="red">*</span>
                <br />
                <input runat="server" name="PropName" type="text" id="PropName" class='long' value="" /><br />

                <span class='smalltxt'>(For example: My Only Rental, Smith Apts, etc.)</span>
            </td>
            <td>
                <strong>Phone</strong><span class="red">*</span>
                <table border="0" cellspacing="0" cellpadding="0">
                    <tr>
                        <td>

                            <input runat="server" name="phone1" type="text" maxlength="3" id="phone1" class="small" />
                        </td>
                        <td>-</td>
                        <td>
                            <input runat="server" name="phone2" type="text" maxlength="3" id="phone2" class="small" value="" />
                        </td>
                        <td>-</td>
                        <td>

                            <input runat="server" name="phone3" type="text" maxlength="4" id="phone3" class="small" />
                        </td>
                        <td>
                            <strong> &nbsp; &nbsp; &nbsp;Ext:</strong></td>
                        <td>
                            <input runat="server" name="PhoneExt" type="text" maxlength="6" id="PhoneExt" class="small" value="" />
                        </td>

                    </tr>
                </table>
            </td>
        </tr>
    </table>
    <table border="0" cellspacing="5" cellpadding="0">
        <tr>
            <td>
                <strong>Address</strong><span class="red">*</span>

                <br />
                <input runat="server" name="Street" type="text" id="Street" class="long" value="" />
            </td>
            <td>
                <strong>City</strong><span class="red">*</span>
                <br />
                <input runat="server" name="City" type="text" id="City" class="med" value="" />
            </td>

            <td>
                <strong>State</strong><span class="red">*</span>
                <br />
                <select name="State" id="State" class='med'>
                        <option value=''>Select</option>
                        <option value='AK'>Alaska</option>
                        <option value='AL'>Alabama</option>
                        <option value='AR'>Arkansas</option>
                        <option value='AZ'>Arizona</option>
                        <option value='CA'>California</option>
                        <option value='CO'>Colorado</option>
                        <option value='CT'>Connecticut</option>
                        <option value='DC'>District of Columbia</option>
                        <option value='DE'>Delaware</option>
                        <option value='FL'>Florida</option>
                        <option value='GA'>Georgia</option>
                        <option value='HI'>Hawaii</option>
                        <option value='IA'>Iowa</option>
                        <option value='ID'>Idaho</option>
                        <option value='IL'>Illinois</option>
                        <option value='IN'>Indiana</option>
                        <option value='KS'>Kansas</option>
                        <option value='KY'>Kentucky</option>
                        <option value='LA'>Louisiana</option>
                        s<option value='MA'>Massachusetts</option>
                        <option value='MD'>Maryland</option>
                        <option value='ME'>Maine</option>
                        <option value='MI'>Michigan</option>
                        <option value='MN'>Minnesota</option>
                        <option value='MO'>Missouri</option>
                        <option value='MS'>Mississippi</option>
                        <option value='MT'>Montana</option>
                        <option value='NC'>North Carolina</option>
                        <option value='ND'>North Dakota</option>
                        <option value='NE'>Nebraska</option>
                        <option value='NH'>New Hampshire</option>
                        <option value='NJ'>New Jersey</option>
                        <option value='NM'>New Mexico</option>
                        <option value='NV'>Nevada</option>
                        <option value='NY'>New York</option>
                        <option value='OH'>Ohio</option>
                        <option value='OK'>Oklahoma</option>
                        <option value='OR'>Oregon</option>
                        <option value='PA'>Pennsylvania</option>
                        <option value='PR'>Puerto Rico</option>
                        <option value='RI'>Rhode Island</option>
                        <option value='SC'>South Carolina</option>
                        <option value='SD'>South Dakota</option>
                        <option value='TN'>Tennessee</option>
                        <option value='TX'>Texas</option>
                        <option value='UT'>Utah</option>
                        <option value='VA'>Virginia</option>
                        <option value='VT'>Vermont</option>
                        <option value='WA'>Washington</option>
                        <option value='WI'>Wisconsin</option>
                        <option value='WV'>West Virginia</option>
                        <option value='WY'>Wyoming</option>

                </select>
            </td>
            <td>
                <strong>Zip</strong><span class="red">*</span>
                <br />
                <input runat="server" name="Zip" type="text" maxlength="5" id="Zip" class="small" value="" />
            </td>
        </tr>
    </table>

<%--                         <table>
                            <tr>
                                <% for (int i = 0; i < 3; i++)
                                   { %>>
                                    <td> <% Response.Write(i + ""); %></td>
                                <% } %>
                            </tr>
                         </table>--%>

    </fieldset>
 	<fieldset>
        <legend>Property Question</legend>
        <asp:GridView ID="grdquestion" runat="server"  AutoGenerateColumns="false" CellPadding="4" 
            ForeColor="#333333" GridLines="None" 
            onrowcreated="grdquestion_RowCreated" >
            <AlternatingRowStyle BackColor="White" />
            <Columns>
                <asp:TemplateField  FooterText = "Question" HeaderText="Property Question">
                    <ItemTemplate>

                         <asp:label id = "lblquestion" runat="server" Text="<%# ((BLL.entity.PropertyQuestion)Container.DataItem).QuestionText %>" ></asp:label>

                            <asp:RadioButtonList ID="OptionAns" runat="server">

                            </asp:RadioButtonList>
                            
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <FooterStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
            <HeaderStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
            <PagerStyle BackColor="#FFCC66" ForeColor="#333333" HorizontalAlign="Center" />
            <RowStyle BackColor="#FFFBD6" ForeColor="#333333" />
            <SelectedRowStyle BackColor="#FFCC66" Font-Bold="True" ForeColor="Navy" />
            <SortedAscendingCellStyle BackColor="#FDF5AC" />
            <SortedAscendingHeaderStyle BackColor="#4D0000" />
            <SortedDescendingCellStyle BackColor="#FCF6C0" />
            <SortedDescendingHeaderStyle BackColor="#820000" />
        </asp:GridView>
    </fieldset>
        

    <br>

    <asp:Button  id = "cmdcreateproperty" Text = "Create Property" runat="server" 
        onclick="cmdcreateproperty_Click" />

</asp:Content>

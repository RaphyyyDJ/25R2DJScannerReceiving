
<%@ Page Language="C#" MasterPageFile="~/MasterPages/FormDetail.master" AutoEventWireup="true" ValidateRequest="false" CodeFile="RE000001.aspx.cs" Inherits="Page_RE000001" Title="PO Barcode Receiving" %>
<%@ MasterType VirtualPath="~/MasterPages/FormDetail.master" %>

<asp:Content ID="cont1" ContentPlaceHolderID="phDS" runat="Server">

  <px:PXDataSource
    ID="ds"
    runat="server"
    Visible="True"
    Width="100%"
    TypeName="DJScannerReceiving.DJPOBarcodeReceivingEntry"
    PrimaryView="MasterView">

    <CallbackCommands>

      <px:PXDSCallbackCommand
        Name="ResetScan"
        CommitChanges="True" />

      <px:PXDSCallbackCommand
        Name="SkipScan"
        CommitChanges="True" />

      <px:PXDSCallbackCommand
        Name="CreatePOReceipt"
        CommitChanges="True" />

    </CallbackCommands>

  </px:PXDataSource>

</asp:Content>

<asp:Content ID="cont2" ContentPlaceHolderID="phF" runat="Server">

  <px:PXFormView
    ID="form"
    runat="server"
    DataSourceID="ds"
    DataMember="MasterView"
    DefaultControlID="edBarcode"
    Width="100%"
    AllowAutoHide="False">

    <Template>

      <px:PXLayoutRule
        ID="rule1"
        runat="server"
        StartColumn="True"
        LabelsWidth="M"
        ControlSize="L" />

      <px:PXTextEdit
        ID="edBarcode"
        runat="server"
        DataField="Barcode"
        CommitChanges="True"
        Enabled="True" />

      <px:PXTextEdit
        ID="edPONbr"
        runat="server"
        DataField="PONbr"
        Enabled="False" />

      <px:PXTextEdit
        ID="edOrderType"
        runat="server"
        DataField="OrderType"
        Enabled="False" />

      <px:PXSelector
        ID="edInventoryID"
        runat="server"
        DataField="InventoryID"
        Enabled="False" />

      <px:PXSelector
        ID="edSiteID"
        runat="server"
        DataField="SiteID"
        Enabled="False" />

      <px:PXSelector
        ID="edLocationID"
        runat="server"
        DataField="LocationID"
        Enabled="False" />

      <px:PXTextEdit
        ID="edLotSerClassID"
        runat="server"
        DataField="LotSerClassID"
        Enabled="False" />

      <px:PXTextEdit
        ID="edLotSerialNbr"
        runat="server"
        DataField="LotSerialNbr"
        Enabled="False" />

      <px:PXDateTimeEdit
        ID="edExpireDate"
        runat="server"
        DataField="ExpireDate"
        Enabled="False" />

      <px:PXNumberEdit
        ID="edReceivedQty"
        runat="server"
        DataField="ReceivedQty"
        Enabled="False" />

      <px:PXDropDown
        ID="edState"
        runat="server"
        DataField="State"
        Enabled="False" />

      <px:PXLayoutRule
        ID="rule2"
        runat="server"
        StartColumn="True"
        LabelsWidth="S"
        ControlSize="L" />

      <px:PXTextEdit
        ID="edMessage"
        runat="server"
        DataField="Message"
        TextMode="MultiLine"
        Height="80px"
        SuppressLabel="True"
        Enabled="False" />

    </Template>

    <AutoSize
      Container="Window"
      Enabled="True"
      MinHeight="300" />

  </px:PXFormView>

</asp:Content>

<asp:Content ID="cont3" ContentPlaceHolderID="phG" runat="Server">

  <px:PXGrid
    ID="grid"
    runat="server"
    DataSourceID="ds"
    Width="100%"
    Height="350px"
    SkinID="Details"
    SyncPosition="True"
    AllowPaging="True"
    AdjustPageSize="Auto">

    <Levels>

      <px:PXGridLevel DataMember="DetailsView">

        <RowTemplate>

          <px:PXNumberEdit
            ID="edLineNbr"
            runat="server"
            DataField="LineNbr"
            Enabled="False" />

          <px:PXSelector
            ID="edGridInventoryID"
            runat="server"
            DataField="InventoryID"
            Enabled="False" />

          <px:PXSelector
            ID="edGridSiteID"
            runat="server"
            DataField="SiteID"
            Enabled="False" />

          <px:PXSelector
            ID="edGridLocationID"
            runat="server"
            DataField="LocationID"
            Enabled="False" />

          <px:PXTextEdit
            ID="edGridLotSerClassID"
            runat="server"
            DataField="LotSerClassID"
            Enabled="False" />

          <px:PXTextEdit
            ID="edGridLotSerialNbr"
            runat="server"
            DataField="LotSerialNbr"
            Enabled="False" />

          <px:PXDateTimeEdit
            ID="edGridExpireDate"
            runat="server"
            DataField="ExpireDate"
            Enabled="False" />

          <px:PXNumberEdit
            ID="edOrderedQty"
            runat="server"
            DataField="OrderedQty"
            Enabled="False" />

          <px:PXNumberEdit
            ID="edGridReceivedQty"
            runat="server"
            DataField="ReceivedQty"
            Enabled="False" />

          <px:PXTextEdit
            ID="edDescription"
            runat="server"
            DataField="Description"
            Enabled="False" />

        </RowTemplate>

        <Columns>

          <px:PXGridColumn
            DataField="LineNbr"
            Width="75px"
            AllowUpdate="False" />

          <px:PXGridColumn
            DataField="InventoryID"
            Width="140px"
            AllowUpdate="False" />

          <px:PXGridColumn
            DataField="SiteID"
            Width="110px"
            AllowUpdate="False" />

          <px:PXGridColumn
            DataField="LocationID"
            Width="110px"
            AllowUpdate="False" />

          <px:PXGridColumn
            DataField="LotSerClassID"
            Width="120px"
            AllowUpdate="False" />

          <px:PXGridColumn
            DataField="LotSerialNbr"
            Width="150px"
            AllowUpdate="False" />

          <px:PXGridColumn
            DataField="ExpireDate"
            Width="120px"
            AllowUpdate="False" />

          <px:PXGridColumn
            DataField="OrderedQty"
            Width="110px"
            AllowUpdate="False" />

          <px:PXGridColumn
            DataField="ReceivedQty"
            Width="110px"
            AllowUpdate="False" />

          <px:PXGridColumn
            DataField="Description"
            Width="250px"
            AllowUpdate="False" />

        </Columns>

        <Mode
          AllowAddNew="False"
          AllowDelete="False"
          AllowUpdate="False" />

      </px:PXGridLevel>

    </Levels>

    <ActionBar>
      <Actions>
        <AddNew Enabled="False" ToolBarVisible="False" />
        <Delete Enabled="False" ToolBarVisible="False" />
      </Actions>
    </ActionBar>

    <AutoSize
      Enabled="True"
      Container="Window"
      MinHeight="250" />

  </px:PXGrid>

</asp:Content>
object frmCMVReport: TfrmCMVReport
  Left = 0
  Top = 0
  Caption = 'CMV Report Dashboard - v1.2'
  ClientHeight = 700
  ClientWidth = 1000
  Color = 15987958
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  TextHeight = 15
  object pnlSidebar: TPanel
    Left = 0
    Top = 0
    Width = 200
    Height = 700
    Align = alLeft
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 0
    object lblFiltersTitle: TLabel
      Left = 20
      Top = 20
      Width = 46
      Height = 15
      Caption = 'FILTROS'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblRecentReports: TLabel
      Left = 20
      Top = 500
      Width = 111
      Height = 15
      Caption = 'Relatorios Recentes'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblDateRange: TLabel
      Left = 20
      Top = 50
      Width = 43
      Height = 15
      Caption = 'Periodo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblBranch: TLabel
      Left = 20
      Top = 135
      Width = 24
      Height = 15
      Caption = 'Filial'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblCategory: TLabel
      Left = 20
      Top = 300
      Width = 53
      Height = 15
      Caption = 'Categoria'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object edtStartDate: TEdit
      Left = 20
      Top = 70
      Width = 160
      Height = 23
      TabOrder = 0
      Text = '01/10/2023'
    end
    object edtEndDate: TEdit
      Left = 20
      Top = 100
      Width = 160
      Height = 23
      TabOrder = 1
      Text = '31/10/2023'
    end
    object cbbBranch: TComboBox
      Left = 20
      Top = 155
      Width = 160
      Height = 23
      TabOrder = 2
      Text = 'Matriz - Sao Paulo'
    end
    object rgConsolidation: TRadioGroup
      Left = 20
      Top = 190
      Width = 160
      Height = 100
      Caption = ' Consolidacao '
      ItemIndex = 0
      Items.Strings = (
        'Detalhado (Produto)'
        'Por Grupo'
        'Por Agrupamento')
      TabOrder = 3
    end
    object lbCategory: TListBox
      Left = 20
      Top = 320
      Width = 160
      Height = 100
      ItemHeight = 15
      TabOrder = 4
    end
    object btnApplyFilters: TButton
      Left = 20
      Top = 440
      Width = 160
      Height = 35
      Caption = 'Aplicar Filtros'
      TabOrder = 5
      OnClick = btnApplyFiltersClick
    end
    object lbRecentReports: TListBox
      Left = 20
      Top = 520
      Width = 160
      Height = 130
      BorderStyle = bsNone
      ItemHeight = 15
      TabOrder = 6
    end
  end
  object pnlMain: TPanel
    Left = 200
    Top = 0
    Width = 800
    Height = 700
    Align = alClient
    BevelOuter = bvNone
    Padding.Left = 20
    Padding.Top = 20
    Padding.Right = 20
    Padding.Bottom = 20
    TabOrder = 1
    object pnlCards: TPanel
      Left = 20
      Top = 20
      Width = 760
      Height = 120
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 0
      object pnlCardGreen: TPanel
        Left = 0
        Top = 0
        Width = 240
        Height = 120
        BevelOuter = bvNone
        Color = 5025616
        ParentBackground = False
        TabOrder = 0
        object lblTotalComprasTitle: TLabel
          Left = 15
          Top = 15
          Width = 78
          Height = 15
          Caption = 'Total Compras'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblTotalComprasValue: TLabel
          Left = 15
          Top = 40
          Width = 142
          Height = 25
          Caption = 'R$ 1.250.780,50'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -19
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblTotalComprasTrend: TLabel
          Left = 15
          Top = 85
          Width = 120
          Height = 13
          Caption = '+12.5% vs Mes Anterior'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
      end
      object pnlCardBlue: TPanel
        Left = 260
        Top = 0
        Width = 240
        Height = 120
        BevelOuter = bvNone
        Color = 2201331
        ParentBackground = False
        TabOrder = 1
        object lblTotalVendasTitle: TLabel
          Left = 15
          Top = 15
          Width = 69
          Height = 15
          Caption = 'Total Vendas'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblTotalVendasValue: TLabel
          Left = 15
          Top = 40
          Width = 142
          Height = 25
          Caption = 'R$ 1.980.650,22'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -19
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblTotalVendasTrend: TLabel
          Left = 15
          Top = 85
          Width = 120
          Height = 13
          Caption = '+15.2% vs Mes Anterior'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
      end
      object pnlCardOrange: TPanel
        Left = 520
        Top = 0
        Width = 240
        Height = 120
        BevelOuter = bvNone
        Color = 39167
        ParentBackground = False
        TabOrder = 2
        object lblCMVTitle: TLabel
          Left = 15
          Top = 15
          Width = 79
          Height = 15
          Caption = 'CMV Estimado'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblCMVValue: TLabel
          Left = 15
          Top = 40
          Width = 54
          Height = 25
          Caption = '63.2%'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -19
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblCMVSubtitle: TLabel
          Left = 15
          Top = 85
          Width = 105
          Height = 13
          Caption = 'Baseado nas Vendas'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
      end
    end
    object pnlGridContainer: TPanel
      Left = 20
      Top = 160
      Width = 760
      Height = 520
      Align = alBottom
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 1
      object lblProductDetails: TLabel
        Left = 20
        Top = 20
        Width = 139
        Height = 15
        Caption = 'DETALHES DO PRODUTO'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object edtSearch: TEdit
        Left = 20
        Top = 45
        Width = 720
        Height = 23
        TabOrder = 0
        TextHint = 'Pesquisar produto...'
      end
      object lvProducts: TListView
        Left = 20
        Top = 90
        Width = 720
        Height = 410
        Columns = <
          item
            Caption = 'Filial'
          end
          item
            Caption = 'ID'
            Width = 60
          end
          item
            Caption = 'Descricao'
            Width = 200
          end
          item
            Caption = 'Ref'
            Width = 80
          end
          item
            Caption = 'Barra'
            Width = 100
          end
          item
            Caption = 'Uni'
            Width = 40
          end
          item
            Caption = 'Ult. Custo'
            Width = 80
          end
          item
            Caption = 'Qtd Compra'
            Width = 80
          end
          item
            Caption = 'Vlr Compra'
            Width = 80
          end
          item
            Caption = 'Qtd Venda'
            Width = 80
          end
          item
            Caption = 'Vlr Venda'
            Width = 80
          end
          item
            Caption = 'CMV Est.'
            Width = 100
          end>
        GridLines = True
        ReadOnly = True
        RowSelect = True
        TabOrder = 1
        ViewStyle = vsReport
      end
    end
  end
end

unit UCMVReport;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.ComCtrls;

type
  TfrmCMVReport = class(TForm)
    pnlSidebar: TPanel;
    pnlMain: TPanel;
    lblFiltersTitle: TLabel;
    lblDateRange: TLabel;
    lblBranch: TLabel;
    lblCategory: TLabel;
    lblRecentReports: TLabel;
    edtStartDate: TEdit;
    edtEndDate: TEdit;
    cbbBranch: TComboBox;
    lbCategory: TListBox;
    btnApplyFilters: TButton;
    lbRecentReports: TListBox;
    pnlCards: TPanel;
    pnlCardGreen: TPanel;
    pnlCardBlue: TPanel;
    pnlCardOrange: TPanel;
    lblTotalComprasTitle: TLabel;
    lblTotalComprasValue: TLabel;
    lblTotalComprasTrend: TLabel;
    lblTotalVendasTitle: TLabel;
    lblTotalVendasValue: TLabel;
    lblTotalVendasTrend: TLabel;
    lblCMVTitle: TLabel;
    lblCMVValue: TLabel;
    lblCMVSubtitle: TLabel;
    pnlGridContainer: TPanel;
    lblProductDetails: TLabel;
    edtSearch: TEdit;
    lvProducts: TListView;
    rgConsolidation: TRadioGroup;
    procedure FormCreate(Sender: TObject);
    procedure btnApplyFiltersClick(Sender: TObject);
  private
    { Private declarations }
    function BuildCompleteSQL(ALevel: Integer): string;
  public
    { Public declarations }
  end;

var
  frmCMVReport: TfrmCMVReport;

const
  // Bloco Comum (CTEs) usado por todos os niveis
  SQL_COMMON_CTES = 
    'WITH COMPRA_PERIODO AS ( ' +
    '    SELECT ic.ID_FILIAL, ic.ID_PRODUTO, SUM(COALESCE(ic.QTDE, 0)) AS QTDE_COMPRADA, SUM(COALESCE(ic.VALOR_TOTAL, 0)) AS VALOR_COMPRADO ' +
    '    FROM ITENS_COMPRA ic INNER JOIN COMPRAS c ON c.ID_COMPRA = ic.ID_COMPRA ' +
    '    WHERE ic."DATA" BETWEEN :DATA_INI AND :DATA_FIM AND (:ID_FILIAL IS NULL OR ic.ID_FILIAL = :ID_FILIAL) ' +
    '    GROUP BY ic.ID_FILIAL, ic.ID_PRODUTO), ' +
    'VENDA_PERIODO AS ( ' +
    '    SELECT iv.ID_FILIAL, iv.ID_PRODUTO, SUM(COALESCE(iv.QTDE, 0)) AS QTDE_VENDIDA, SUM(COALESCE(iv.TOTAL_ITEM, 0)) AS VALOR_VENDIDO ' +
    '    FROM ITENS_VENDA iv INNER JOIN VENDAS v ON v.ID_VENDA = iv.ID_VENDA ' +
    '    WHERE iv."DATA" BETWEEN :DATA_INI AND :DATA_FIM AND (:ID_FILIAL IS NULL OR iv.ID_FILIAL = :ID_FILIAL) ' +
    '    AND COALESCE(v.DEVOLUCAO, 0) = 0 AND COALESCE(v.SITUACAO, '''') NOT IN (''CANCELADA'', ''CANCELADO'') ' +
    '    GROUP BY iv.ID_FILIAL, iv.ID_PRODUTO), ' +
    'ULTIMO_CUSTO AS ( ' +
    '    SELECT x.ID_FILIAL, x.ID_PRODUTO, x.CUSTO_COMPRA FROM ( ' +
    '        SELECT ic.ID_FILIAL, ic.ID_PRODUTO, ic.CUSTO_COMPRA, ' +
    '        ROW_NUMBER() OVER (PARTITION BY ic.ID_FILIAL, ic.ID_PRODUTO ORDER BY ic."DATA" DESC, ic.ID_ITEM DESC) AS RN ' +
    '        FROM ITENS_COMPRA ic WHERE ic."DATA" <= :DATA_FIM AND (:ID_FILIAL IS NULL OR ic.ID_FILIAL = :ID_FILIAL)) x ' +
    '    WHERE x.RN = 1) ';

  // Nivel 0: Detalhado (Produto)
  SQL_SELECT_DETAILED = 
    'SELECT COALESCE(cp.ID_FILIAL, vp.ID_FILIAL) AS ID_FILIAL, COALESCE(cp.ID_PRODUTO, vp.ID_PRODUTO) AS ID_PRODUTO, ' +
    'p.DESCRICAO AS DESCRICAO_PRODUTO, p.REFERENCIA, p.CODBARRA, p.UNIDADE, p.ID_GRUPO, g.DESCRICAO AS DESCRICAO_GRUPO, g.AGRUPAMENTO, ' +
    'COALESCE(uc.CUSTO_COMPRA, 0) AS ULTIMO_CUSTO, COALESCE(cp.QTDE_COMPRADA, 0) AS QTDE_COMPRADA, COALESCE(vp.QTDE_VENDIDA, 0) AS QTDE_VENDIDA, ' +
    'COALESCE(cp.VALOR_COMPRADO, 0) AS VALOR_COMPRADO, COALESCE(vp.VALOR_VENDIDO, 0) AS VALOR_VENDIDO, ' +
    'COALESCE(vp.QTDE_VENDIDA, 0) * COALESCE(uc.CUSTO_COMPRA, 0) AS CMV_ESTIMADO_ULTIMO_CUSTO ' +
    'FROM COMPRA_PERIODO cp FULL JOIN VENDA_PERIODO vp ON vp.ID_FILIAL = cp.ID_FILIAL AND vp.ID_PRODUTO = cp.ID_PRODUTO ' +
    'LEFT JOIN ULTIMO_CUSTO uc ON uc.ID_FILIAL = COALESCE(cp.ID_FILIAL, vp.ID_FILIAL) AND uc.ID_PRODUTO = COALESCE(cp.ID_PRODUTO, vp.ID_PRODUTO) ' +
    'LEFT JOIN PRODUTO p ON p.ID_PRODUTO = COALESCE(cp.ID_PRODUTO, vp.ID_PRODUTO) ' +
    'LEFT JOIN GRUPOS g ON g.ID_GRUPO = p.ID_GRUPO ORDER BY g.AGRUPAMENTO, g.DESCRICAO, p.DESCRICAO;';

  // Nivel 1 e 2: Base CTE (Encapsula o detalhado para somar depois)
  SQL_BASE_CTE = 
    ', BASE AS ( ' +
    '    SELECT COALESCE(cp.ID_FILIAL, vp.ID_FILIAL) AS ID_FILIAL, COALESCE(cp.ID_PRODUTO, vp.ID_PRODUTO) AS ID_PRODUTO, ' +
    '    p.ID_GRUPO, g.DESCRICAO AS DESCRICAO_GRUPO, g.AGRUPAMENTO, COALESCE(uc.CUSTO_COMPRA, 0) AS ULTIMO_CUSTO, ' +
    '    COALESCE(cp.QTDE_COMPRADA, 0) AS QTDE_COMPRADA, COALESCE(vp.QTDE_VENDIDA, 0) AS QTDE_VENDIDA, ' +
    '    COALESCE(cp.VALOR_COMPRADO, 0) AS VALOR_COMPRADO, COALESCE(vp.VALOR_VENDIDO, 0) AS VALOR_VENDIDO, ' +
    '    COALESCE(vp.QTDE_VENDIDA, 0) * COALESCE(uc.CUSTO_COMPRA, 0) AS CMV_ESTIMADO_ULTIMO_CUSTO ' +
    '    FROM COMPRA_PERIODO cp FULL JOIN VENDA_PERIODO vp ON vp.ID_FILIAL = cp.ID_FILIAL AND vp.ID_PRODUTO = cp.ID_PRODUTO ' +
    '    LEFT JOIN ULTIMO_CUSTO uc ON uc.ID_FILIAL = COALESCE(cp.ID_FILIAL, vp.ID_FILIAL) AND uc.ID_PRODUTO = COALESCE(cp.ID_PRODUTO, vp.ID_PRODUTO) ' +
    '    LEFT JOIN PRODUTO p ON p.ID_PRODUTO = COALESCE(cp.ID_PRODUTO, vp.ID_PRODUTO) LEFT JOIN GRUPOS g ON g.ID_GRUPO = p.ID_GRUPO) ';

  // Nivel 1: Por Grupo
  SQL_SELECT_GROUP = 
    'SELECT ID_FILIAL, AGRUPAMENTO, ID_GRUPO, DESCRICAO_GRUPO, SUM(QTDE_COMPRADA) AS QTDE_COMPRADA, SUM(QTDE_VENDIDA) AS QTDE_VENDIDA, ' +
    'SUM(VALOR_COMPRADO) AS VALOR_COMPRADO, SUM(VALOR_VENDIDO) AS VALOR_VENDIDO, SUM(CMV_ESTIMADO_ULTIMO_CUSTO) AS CMV_ESTIMADO_ULTIMO_CUSTO ' +
    'FROM BASE GROUP BY ID_FILIAL, AGRUPAMENTO, ID_GRUPO, DESCRICAO_GRUPO ORDER BY AGRUPAMENTO, DESCRICAO_GRUPO;';

  // Nivel 2: Por Agrupamento
  SQL_SELECT_AGRUPADO = 
    'SELECT ID_FILIAL, AGRUPAMENTO, SUM(QTDE_COMPRADA) AS QTDE_COMPRADA, SUM(QTDE_VENDIDA) AS QTDE_VENDIDA, ' +
    'SUM(VALOR_COMPRADO) AS VALOR_COMPRADO, SUM(VALOR_VENDIDO) AS VALOR_VENDIDO, SUM(CMV_ESTIMADO_ULTIMO_CUSTO) AS CMV_ESTIMADO_ULTIMO_CUSTO ' +
    'FROM BASE GROUP BY ID_FILIAL, AGRUPAMENTO ORDER BY AGRUPAMENTO;';

implementation

{$R *.dfm}

procedure TfrmCMVReport.FormCreate(Sender: TObject);
begin
  lvProducts.Items.Clear;
end;

function TfrmCMVReport.BuildCompleteSQL(ALevel: Integer): string;
begin
  case ALevel of
    0: Result := SQL_COMMON_CTES + SQL_SELECT_DETAILED;
    1: Result := SQL_COMMON_CTES + SQL_BASE_CTE + SQL_SELECT_GROUP;
    2: Result := SQL_COMMON_CTES + SQL_BASE_CTE + SQL_SELECT_AGRUPADO;
  else
    Result := SQL_COMMON_CTES + SQL_SELECT_DETAILED;
  end;
end;

procedure TfrmCMVReport.btnApplyFiltersClick(Sender: TObject);
var
  LSql: string;
begin
  // 1. Gera o SQL correto baseado na escolha de consolidacao (0=Detalhado, 1=Grupo, 2=Agrupamento)
  LSql := BuildCompleteSQL(rgConsolidation.ItemIndex);

  // 2. Explicação da Filtragem (Como voce deve aplicar no seu componente):
  {
    qryRelatorio.Close;
    qryRelatorio.SQL.Text := LSql;
    
    // Filtro por Periodo:
    // O SQL usa :DATA_INI e :DATA_FIM nos CTEs de Compra e Venda.
    qryRelatorio.ParamByName('DATA_INI').AsDate := StrToDate(edtStartDate.Text);
    qryRelatorio.ParamByName('DATA_FIM').AsDate := StrToDate(edtEndDate.Text);
    
    // Filtro por Filial:
    // O SQL usa a clausula (:ID_FILIAL IS NULL OR ic.ID_FILIAL = :ID_FILIAL)
    // Isso permite que se o parametro for nulo, ele tras todas as filiais.
    if cbbBranch.Text <> 'Todas' then
      qryRelatorio.ParamByName('ID_FILIAL').AsInteger := 1 // Aqui voce pega o ID real da filial selecionada
    else
      qryRelatorio.ParamByName('ID_FILIAL').Clear;
      
    qryRelatorio.Open;
  }

  ShowMessage('Executando Nivel: ' + rgConsolidation.Items[rgConsolidation.ItemIndex] + #13#10 +
              'SQL dinamico montado com CTEs e Filtros aplicados via parametros.');
end;

end.

unit Dsalon.Cadastro;

interface

uses
  System.SysUtils, System.Classes,Dsalon.Connection, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys,
  FireDAC.Phys.MySQL, FireDAC.Phys.MySQLDef, FireDAC.ConsoleUI.Wait, Data.DB,
  FireDAC.Comp.Client, FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf,
  FireDAC.DApt, FireDAC.Comp.DataSet,System.JSON,System.Generics.Collections,
  FireDAC.VCLUI.Wait,Providers.Paginacao, Providers.Filtro;

type
  TDsalonCadastro = class(TDataModulePai)
    Connection: TFDConnection;
    QryPesquisa: TFDQuery;
    QryCadastro: TFDQuery;
    QryRecordCount: TFDQuery;
    QryRecordCountCOUNTALL: TLargeintField;
  public
    function ListAll (const AQueryParams : TDictionary<string,string>): TDataSet; virtual;
    function GetById ( const AId: Int64): TDataSet;
    function Append (const AValue: TJSONObject): Boolean; virtual;
    function Update (const AValue: TJSONObject): Boolean; virtual;
    function Delete :Boolean;
    function GetRecordCount() :Int64;
  protected
    function GetQueryPesquisa :Tarray<TFDQuery>;

  end;

implementation
{$R *.dfm}
uses
DataSet.Serialize;

function TDsalonCadastro.Append(const AValue: TJSONObject): Boolean;
begin
  QryCadastro.SQL.Add('where controle is null');
  QryCadastro.Open();
  QryCadastro.LoadFromJSON(AValue, false);
  Result := true;

end;

function TDsalonCadastro.Delete: Boolean;
begin
  QryCadastro.Delete;
  Result := true;
end;

function TDsalonCadastro.GetById(const AId: Int64): TDataSet;
begin
  QryCadastro.SQL.Add('WHERE controle = :controle');
  QryCadastro.ParamByName('controle').AsLargeInt := AId;
  QryCadastro.Open();
  Result := QryCadastro;
end;

function TDsalonCadastro.GetQueryPesquisa: Tarray<TFDQuery>;
begin
  Result := [QryPesquisa,QryRecordCount];
end;

function TDsalonCadastro.GetRecordCount: Int64;
begin
  QryRecordCount.Open();
  Result := QryRecordCountCOUNTALL.AsLargeInt;
end;

function TDsalonCadastro.ListAll(const AQueryParams: TDictionary<string, string>): TDataSet;
begin
  for var LQuery in GetQueryPesquisa do
    begin
      Providers.Filtro.SetFiltro(LQuery,AQueryParams);
    end;
  //Provider.Filtro.SetFiltro(QryPesquisa,AQueryParams);
  Providers.Paginacao.SetOrdenacao(QryPesquisa,AQueryParams);
  Providers.Paginacao.Pagination(QryPesquisa,AQueryParams);
  QryPesquisa.SQL.Text;
  QryPesquisa.Open();
  Result := QryPesquisa;
end;

function TDsalonCadastro.Update(const AValue: TJSONObject): Boolean;
begin
  QryCadastro.MergeFromJSONObject(Avalue,false);
  Result := true;
end;

end.

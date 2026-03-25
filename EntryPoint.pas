unit EntryPoint;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, RestClient.Example,
  Builder, Dext.Threading.CancellationToken,
  IUseCase, Dext.DI.Interfaces, ProdutoEntity, ContainerDI,
  ThreadingAsync.Example, Vcl.ExtCtrls;

type
  TForm2 = class(TForm)
    btnTestar: TButton;
    Panel1: TPanel;
    btnCancelar: TButton;
    btnEnviar: TButton;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    memoErro: TMemo;
    memoSucesso: TMemo;
    Splitter1: TSplitter;
    procedure btnTestarClick(Sender: TObject);
    procedure btnEnviarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FCTS: TCancellationTokenSource;
    function BuscaPedidosComPagamentoAtrasado: TArray<Integer>;
  public
    { Public declarations }
  end;

var
  Form2: TForm2;

implementation

{$R *.dfm}

procedure TForm2.btnTestarClick(Sender: TObject);
var
  LProvider: IServiceProvider;
  LBuscarProdutoUseCase: IBuscarProdutoUseCase;
  LProdutoResult: TProduto;
begin
  LProvider := TBuilderApplication.Initialize;

  LBuscarProdutoUseCase := TContainerDI.Resolve<IBuscarProdutoUseCase>
    (LProvider);
  LProdutoResult := LBuscarProdutoUseCase.Executar(123);
end;

function TForm2.BuscaPedidosComPagamentoAtrasado: TArray<Integer>;
begin
  Result := [123, 321, 231, 132, 999];
end;

procedure TForm2.btnEnviarClick(Sender: TObject);
var
  LPedidos: TArray<Integer>;
  LId: Integer;
begin
  memoSucesso.Lines.Clear;
  memoErro.Lines.Clear;

  if Assigned(FCTS) then
  begin
    FCTS.Cancel;
    FreeAndNil(FCTS);
  end;
  FCTS := TCancellationTokenSource.Create;

  LPedidos := BuscaPedidosComPagamentoAtrasado;

  for LId in LPedidos do
  begin
    var
    LPedidoId := LId;
    TThreadingAsyncExample.EnviarEmailPedido(LPedidoId, FCTS.Token,
      procedure(pResult: string)
      begin
        TThread.Queue(nil,
          procedure
          begin
            memoSucesso.Lines.Add(pResult);
          end);
      end,

      procedure(pErro: string)
      begin
        TThread.Queue(nil,
          procedure
          begin
            memoErro.Lines.Add(pErro);
          end);
      end);
  end;
end;

procedure TForm2.btnCancelarClick(Sender: TObject);
begin
  if Assigned(FCTS) then
  begin
    FCTS.Cancel;
    FreeAndNil(FCTS);
  end;
end;

procedure TForm2.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if Assigned(FCTS) then
  begin
    FCTS.Cancel;
    FreeAndNil(FCTS);
  end;
end;

end.

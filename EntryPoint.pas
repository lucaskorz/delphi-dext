unit EntryPoint;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, RestClient.Example, Builder,
  IUseCase, DEXT.DI.Interfaces, ProdutoEntity, ContainerDI;

type
  TForm2 = class(TForm)
    btnTestar: TButton;
    procedure btnTestarClick(Sender: TObject);
  private
    { Private declarations }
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

  LBuscarProdutoUseCase := TContainerDI.Resolve<IBuscarProdutoUseCase>(LProvider);
  LProdutoResult := LBuscarProdutoUseCase.Executar(123);
end;

end.

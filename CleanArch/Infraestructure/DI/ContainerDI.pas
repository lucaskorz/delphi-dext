unit ContainerDI;

interface

uses
  DEXT.DI.Interfaces,
  ProdutoRepository,
  IProdutoRepository,
  IUseCase,
  System.Rtti,
  System.SysUtils,
  BuscarProdutoUseCase,
  System.TypInfo;

type
  TContainerDI = class
  private
    LService: IServiceCollection;

    procedure RegisterClass<T: IInterface; C: class>;
  public
    constructor Create(pService: IServiceCollection);

    procedure RegisterConcreteImplementations;
    class function Resolve<T>(pServiceProvider: IServiceProvider): T; static;
  end;

implementation

constructor TContainerDI.Create(pService: IServiceCollection);
begin
  LService := pService;
end;

procedure TContainerDI.RegisterClass<T; C>;
begin
  TDextServices.Create(LService).AddSingleton<T, C>;
end;

procedure TContainerDI.RegisterConcreteImplementations;
begin
  RegisterClass<IProdutoRepo, TProdutoRepositoryFireDac>;
  RegisterClass<IBuscarProdutoUseCase, TBuscarProdutoUseCase>;
end;

class function TContainerDI.Resolve<T>(pServiceProvider: IServiceProvider): T;
var
  LIntf: IInterface;
  LGuid: TGUID;
begin
  LIntf := pServiceProvider.GetServiceAsInterface(TypeInfo(T));

  if LIntf = nil then
    raise Exception.Create('Serviço não resolvido.');

  LGuid := GetTypeData(TypeInfo(T))^.Guid;

  if not Supports(LIntf, LGuid, Result) then
    raise Exception.Create('Falha ao converter serviço para a interface solicitada.');
end;

end.

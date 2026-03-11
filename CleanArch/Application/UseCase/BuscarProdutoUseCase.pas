unit BuscarProdutoUseCase;

interface

uses
  ProdutoEntity, IProdutoRepository, IUseCase;

type
  TBuscarProdutoUseCase = class(TInterfacedObject, IBuscarProdutoUseCase)
  private
    FProdutoRepo: IProdutoRepo;
  public
    constructor Create(pProdutoRepository: IProdutoRepo);
    function Executar(pId: Integer): TProduto;
  end;

implementation

constructor TBuscarProdutoUseCase.Create(pProdutoRepository: IProdutoRepo);
begin
  FProdutoRepo := pProdutoRepository;
end;

function TBuscarProdutoUseCase.Executar(pId: Integer): TProduto;
begin
  Result := FProdutoRepo.BuscarPorId(pId);
end;

end.




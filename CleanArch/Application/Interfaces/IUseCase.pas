unit IUseCase;

interface

uses
  ProdutoEntity;

type
  IBuscarProdutoUseCase = interface(IInterface)
    ['{7A1C7C5A-7C0B-4D3A-9C0F-2E8C7E5A9B1F}']
    function Executar(pId: Integer): TProduto;
  end;

implementation

end.

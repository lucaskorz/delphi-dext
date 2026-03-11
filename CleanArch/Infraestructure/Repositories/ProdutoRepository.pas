unit ProdutoRepository;

interface

uses
  ProdutoEntity, IProdutoRepository, System.SysUtils;

type
  TProdutoRepositoryFireDac = class(TInterfacedObject, IProdutoRepo)
  public
    function BuscarPorId(pId: Integer): TProduto;
  end;

implementation

function TProdutoRepositoryFireDac.BuscarPorId(pId: Integer): TProduto;
begin
  if pId <= 0 then
  begin
    raise Exception.Create('ID não encontrado!');
  end;

  Writeln('Consultando no banco de dados...');
  Sleep(3000);

  Result := TProduto.Create;
  Result.Codigo := 123;
  Result.Nome := 'Cadeira';
  Result.Preco := 49.9;
end;

end.

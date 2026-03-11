unit ProdutoEntity;

interface

type
  TProduto = class
  private
    FCodigo: Integer;
    FNome: string;
    FPreco: Double;
  public
    property Codigo: Integer read FCodigo write FCodigo;
    property Nome: string read FNome write FNome;
    property Preco: Double read FPreco write FPreco;
  end;

implementation

end.

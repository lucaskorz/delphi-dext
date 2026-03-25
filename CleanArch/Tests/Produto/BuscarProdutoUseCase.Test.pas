unit BuscarProdutoUseCase.Test;

interface

uses
  Dext.Testing,
  Dext.Mocks,
  BuscarProdutoUseCase,
  ProdutoRepository,
  ProdutoEntity;

type
  [TestFixture]
  TBuscarProdutoUseCaseTest = class
  private
    FUseCase: TBuscarProdutoUseCase;
    FMockRepo: Mock<TProdutoRepositoryFireDac>;
  public
    [Setup]
    procedure Setup;

    [Test]
    procedure GetUser_ReturnsUser_WhenExists;
  end;

implementation

procedure TBuscarProdutoUseCaseTest.Setup;
begin
  FMockRepo := Mock<TProdutoRepositoryFireDac>.Create;
  FUseCase := TBuscarProdutoUseCase.Create(FMockRepo.Instance);
end;

procedure TBuscarProdutoUseCaseTest.GetUser_ReturnsUser_WhenExists;
var
  LProdutoMock, LProdutoResult: TProduto;
begin
  // Arrange
  LProdutoMock := TProduto.Create;
  LProdutoMock.Nome := 'Lucas';
  FMockRepo.Setup.Returns(LProdutoMock).When.BuscarPorId(Arg.Any<Integer>);

  // Act
  LProdutoResult := FUseCase.Executar(1);

  // Assert
  Should(LProdutoResult).NotBeNil;
  Should(LProdutoResult.Nome).Be(LProdutoMock.Nome);

  // Verify
  FMockRepo.Received(Times.Once).BuscarPorId(1);
end;

end.

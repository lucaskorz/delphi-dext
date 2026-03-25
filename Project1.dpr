program Project1;

uses
  Vcl.Forms,
  Dext.Utils,
  Dext.Testing,
  EntryPoint in 'EntryPoint.pas' {Form2},
  RestClient.Example in 'RestClient\RestClient.Example.pas',
  Builder in 'CleanArch\Builder.pas',
  ProdutoEntity in 'CleanArch\Domain\Entities\ProdutoEntity.pas',
  ContainerDI in 'CleanArch\Infraestructure\DI\ContainerDI.pas',
  ProdutoRepository in 'CleanArch\Infraestructure\Repositories\ProdutoRepository.pas',
  IProdutoRepository in 'CleanArch\Domain\Repositories\IProdutoRepository.pas',
  BuscarProdutoUseCase in 'CleanArch\Application\UseCase\BuscarProdutoUseCase.pas',
  IUseCase in 'CleanArch\Application\Interfaces\IUseCase.pas',
  Utils in 'CleanArch\Shared\Utils.pas',
  Configure.Test in 'CleanArch\Tests\Configure.Test.pas',
  BuscarProdutoUseCase.Test in 'CleanArch\Tests\Produto\BuscarProdutoUseCase.Test.pas',
  ThreadingAsync.Example in 'ThreadingAsync\ThreadingAsync.Example.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm2, Form2);
  Application.Run;  
end.

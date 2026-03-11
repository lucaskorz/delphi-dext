program Project1;

uses
  Vcl.Forms,
  EntryPoint in 'EntryPoint.pas' {Form2},
  RestClient.Example in 'RestClient\RestClient.Example.pas',
  Builder in 'CleanArch\Builder.pas',
  CriaProdutoUseCase in 'CleanArch\Application\UseCase\CriaProdutoUseCase.pas',
  ProdutoEntity in 'CleanArch\Domain\Entities\ProdutoEntity.pas',
  ContainerDI in 'CleanArch\Infraestructure\DI\ContainerDI.pas',
  ProdutoRepository in 'CleanArch\Infraestructure\Repositories\ProdutoRepository.pas',
  IProdutoRepository in 'CleanArch\Domain\Repositories\IProdutoRepository.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm2, Form2);
  Application.Run;
end.

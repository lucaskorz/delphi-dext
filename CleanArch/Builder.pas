unit Builder;

interface

uses
  System.SysUtils,
  ContainerDI,
  DEXT.Web.Interfaces,
  DEXT.DI.Core,
  DEXT.DI.Interfaces,
  DEXT.WebHost,IUseCase;

type
  TBuilderApplication = class
  private
  public
    class function Initialize: IServiceProvider; static;
  end;

implementation

class function TBuilderApplication.Initialize: IServiceProvider;
var
  LContainerDI: TContainerDI;
  LService: IServiceCollection;
begin
  LService := TDextServiceCollection.Create;

  LContainerDI := TContainerDI.Create(LService);
  LContainerDI.RegisterConcreteImplementations;

  Result := LService.BuildServiceProvider;
end;

end.

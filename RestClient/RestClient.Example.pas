unit RestClient.Example;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, System.Generics.Collections,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Dext.Net.RestClient, Vcl.StdCtrls;

type
  TUser = class
  private
    FuserId: Integer;
    Fid: Integer;
    Ftitle: string;
    Fbody: string;
  public
    property userId: Integer read FuserId write FuserId;
    property id: Integer read Fid write Fid;
    property title: string read Ftitle write Ftitle;
    property body: string read Fbody write Fbody;
  end;

  TRestClientExample = class
    private
    public
      class procedure EfetuaRequisicao; static;
  end;

implementation

class procedure TRestClientExample.EfetuaRequisicao;
var
  LUsers: TList<TUser>;
begin
  LUsers := Dext.Net.RestClient.RestClient('https://jsonplaceholder.typicode.com')
    .Timeout(5000)
    .Get<TList<TUser>>('/posts')
    .Await;
end;

end.

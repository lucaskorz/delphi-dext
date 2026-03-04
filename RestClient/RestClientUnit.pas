unit RestClient.Unit;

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

  TForm1 = class(TForm)
    Button1: TButton;
    procedure Button1Click(Sender: TObject);
  private
    procedure EfetuaRequisicao;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}
                                                     s
procedure TForm1.Button1Click(Sender: TObject);
begin
  EfetuaRequisicao;
end;

procedure TForm1.EfetuaRequisicao;
var
  Users: TList<TUser>;
begin
  Users := RestClient('https://jsonplaceholder.typicode.com')
    .Timeout(5000)
    .Get<TList<TUser>>('posts')
    .Await;
end;

end.

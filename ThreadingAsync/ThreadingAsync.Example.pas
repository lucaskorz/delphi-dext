unit ThreadingAsync.Example;

interface

uses
  Dext.Threading.Async,
  Dext.Threading.CancellationToken,
  System.SysUtils,
  System.SyncObjs;

type
  TPedido = class
  private
    Fnumero: string;
    FclienteId: Integer;
    FvalorTotal: Double;
  public
    property numero: string read Fnumero write Fnumero;
    property clienteId: Integer read FclienteId write FclienteId;
    property valorTotal: Double read FvalorTotal write FvalorTotal;
  end;

  TThreadingAsyncExample = class
  private
    class function BuscarPedido(pId: Integer): TPedido; static;
    class procedure EnviarEmail(pClienteId: Integer; pConteudo: string); static;
  public
    class procedure EnviarEmailPedido(
      pPedidoId: Integer;
      pToken: ICancellationToken;
      pOnSuccess: TProc<string>;
      pOnError: TProc<string>
    );
  end;

var
  GSemaphore: TSemaphore;

implementation

class function TThreadingAsyncExample.BuscarPedido(pId: Integer): TPedido;
begin
  Sleep(1500);

  if pId = 321 then
    raise Exception.Create('Pedido não encontrado');

  Result := TPedido.Create;
  Result.numero := 'PED-' + IntToStr(pId);
  Result.clienteId := pId;
  Result.valorTotal := 199.90;
end;

class procedure TThreadingAsyncExample.EnviarEmail(pClienteId: Integer; pConteudo: string);
begin
  Sleep(1000);

  if pClienteId = 231 then
    raise Exception.Create('Erro ao enviar email');

  // simulação
end;

class procedure TThreadingAsyncExample.EnviarEmailPedido(
  pPedidoId: Integer;
  pToken: ICancellationToken;
  pOnSuccess: TProc<string>;
  pOnError: TProc<string>
);
begin
  TAsyncTask.Run<TPedido>(
    function: TPedido
    begin
      if pToken.IsCancellationRequested then
        raise EOperationCancelled.Create('');

      GSemaphore.Acquire;

      try
        if pToken.IsCancellationRequested then
          raise EOperationCancelled.Create('');

        Result := BuscarPedido(pPedidoId);
      except
        GSemaphore.Release;
        raise;
      end;
    end)

  .WithCancellation(pToken)

  .ThenBy<string>(
    function(pPedido: TPedido): string
    var
      LConteudo: string;
    begin
      try
        if pToken.IsCancellationRequested then
          raise EOperationCancelled.Create('');

        LConteudo :=
          'Pedido: ' + pPedido.numero + sLineBreak +
          'Valor: ' + FloatToStr(pPedido.valorTotal);

        EnviarEmail(pPedido.clienteId, LConteudo);

        Result := 'OK - Email enviado do pedido ' + pPedido.numero;
      finally
        pPedido.Free;
        GSemaphore.Release;
      end;
    end)

  .OnComplete(
    procedure(pResult: string)
    begin
      pOnSuccess(pResult);
    end)

  .OnException(
    procedure(E: Exception)
    begin
      if E is EOperationCancelled then
        pOnError('[Pedido ' + IntToStr(pPedidoId) + '] cancelado')
      else
        pOnError('[Pedido ' + IntToStr(pPedidoId) + '] ' + E.Message);
    end)

  .Start;
end;

initialization
  GSemaphore := TSemaphore.Create(nil, 3, 3, '');

finalization
  GSemaphore.Free;

end.

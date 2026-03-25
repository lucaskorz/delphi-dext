object Form2: TForm2
  Left = 0
  Top = 0
  Caption = 'EntryPoint'
  ClientHeight = 236
  ClientWidth = 679
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnClose = FormClose
  TextHeight = 15
  object btnTestar: TButton
    Left = 532
    Top = 144
    Width = 1
    Height = 25
    Caption = 'Testar Clean Arch'
    TabOrder = 0
    OnClick = btnTestarClick
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 679
    Height = 41
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 1
    ExplicitLeft = 256
    ExplicitTop = 232
    ExplicitWidth = 185
    object btnCancelar: TButton
      Left = 351
      Top = 9
      Width = 114
      Height = 25
      Caption = 'Cancelar Envio'
      TabOrder = 0
      OnClick = btnCancelarClick
    end
    object btnEnviar: TButton
      Left = 167
      Top = 10
      Width = 121
      Height = 25
      Caption = 'Enviar Emails'
      TabOrder = 1
      OnClick = btnEnviarClick
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 41
    Width = 679
    Height = 195
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 2
    ExplicitLeft = 256
    ExplicitTop = 232
    ExplicitWidth = 185
    ExplicitHeight = 41
    object Splitter1: TSplitter
      Left = 325
      Top = 0
      Height = 195
      Align = alRight
      ExplicitLeft = 336
      ExplicitTop = 160
      ExplicitHeight = 100
    end
    object GroupBox1: TGroupBox
      Left = 0
      Top = 0
      Width = 325
      Height = 195
      Align = alClient
      Caption = 'Sucesso'
      TabOrder = 0
      ExplicitWidth = 413
      ExplicitHeight = 426
      object memoSucesso: TMemo
        Left = 2
        Top = 17
        Width = 321
        Height = 176
        Align = alClient
        TabOrder = 0
        ExplicitLeft = 0
        ExplicitTop = -48
        ExplicitWidth = 185
        ExplicitHeight = 153
      end
    end
    object GroupBox2: TGroupBox
      Left = 328
      Top = 0
      Width = 351
      Height = 195
      Align = alRight
      Caption = 'Erro'
      TabOrder = 1
      ExplicitHeight = 426
      object memoErro: TMemo
        Left = 2
        Top = 17
        Width = 347
        Height = 176
        Align = alClient
        TabOrder = 0
        ExplicitLeft = 78
        ExplicitTop = 208
        ExplicitWidth = 185
        ExplicitHeight = 153
      end
    end
  end
end

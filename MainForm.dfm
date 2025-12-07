object FormMain: TFormMain
  Left = 0
  Top = 0
  Caption = 'Georgian Name Transliteration'
  ClientHeight = 400
  ClientWidth = 600
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object lblFirstName: TLabel
    Left = 24
    Top = 24
    Width = 84
    Height = 13
    Caption = 'Georgian First Name:'
  end
  object lblLastName: TLabel
    Left = 24
    Top = 72
    Width = 84
    Height = 13
    Caption = 'Georgian Last Name:'
  end
  object lblResult: TLabel
    Left = 24
    Top = 168
    Width = 112
    Height = 13
    Caption = 'Transliterated Result:'
  end
  object lblExamples: TLabel
    Left = 24
    Top = 216
    Width = 50
    Height = 13
    Caption = 'Examples:'
  end
  object edtFirstName: TEdit
    Left = 24
    Top = 40
    Width = 320
    Height = 21
    TabOrder = 0
  end
  object edtLastName: TEdit
    Left = 24
    Top = 88
    Width = 320
    Height = 21
    TabOrder = 1
  end
  object btnTransliterate: TButton
    Left = 24
    Top = 128
    Width = 150
    Height = 25
    Caption = 'Transliterate'
    TabOrder = 2
    OnClick = btnTransliterateClick
  end
  object edtResult: TEdit
    Left = 24
    Top = 184
    Width = 520
    Height = 21
    ReadOnly = True
    TabOrder = 3
  end
  object memoExamples: TMemo
    Left = 24
    Top = 232
    Width = 520
    Height = 145
    ReadOnly = True
    ScrollBars = ssVertical
    TabOrder = 4
  end
end

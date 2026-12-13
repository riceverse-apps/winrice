; WinRice NSIS uninstall hook: warns when "Speed up" tweaks are still applied.
; optimize-backup.json only exists while there is something to restore.
!macro NSIS_HOOK_PREUNINSTALL
  ${If} ${FileExists} "$APPDATA\WinRice\optimize-backup.json"
    MessageBox MB_YESNO|MB_ICONEXCLAMATION "Speed-up tweaks are still applied and will stay after uninstalling. To undo them, open WinRice and use 'Restore original Windows' first.$\r$\n$\r$\nOs ajustes de velocidade continuam aplicados e vao permanecer. Para desfazer, abra o WinRice e use 'Voltar ao Windows original' antes.$\r$\n$\r$\nUninstall anyway? / Desinstalar mesmo assim?" /SD IDYES IDYES winrice_continue
    Abort
    winrice_continue:
  ${EndIf}
!macroend

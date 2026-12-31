import re
P = 'build/d5/com/lianhezhuli/hyfit/function/dial/activity/WatchFaceEditActivity.smali'
s = open(P).read()
if 'YuggHome;->captureAnalogPick' not in s:
    def prepend(sig, code):
        global s
        pat = re.compile(r'(^\.method [^\n]*? ' + re.escape(sig) + r'[^\n]*\n    \.registers \d+\n)', re.M)
        m = pat.search(s)
        assert m, sig
        s = s[:m.end()] + code + s[m.end():]
    prepend('setFilePath(Ljava/lang/String;)V', '''
    invoke-static {p0, p1}, Lcom/yugg/backup/YuggHome;->captureAnalogPick(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :yugg_orig

    return-void

    :yugg_orig
''')
    prepend('lambda$new$0$com-lianhezhuli-hyfit-function-dial-activity-WatchFaceEditActivity(Landroid/net/Uri;)V', '''
    invoke-static {p1}, Lcom/yugg/backup/YuggHome;->pickerResult(Landroid/net/Uri;)V
''')
    prepend('onActivityResult(IILandroid/content/Intent;)V', '''
    invoke-static {p1, p2}, Lcom/yugg/backup/YuggHome;->nativeResult(II)V
''')
    open(P, 'w').write(s)
    print('patched WatchFaceEditActivity')
else:
    print('already patched')

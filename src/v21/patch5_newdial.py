import re
import sys

def patch_newdial(smali_path):
    s = open(smali_path).read()
    if 'YuggPreview;->applyNewDialAnalog' in s:
        print('already patched')
        return
    pat = re.compile(r'(^\.method private initShow\(\)V\n    \.registers \d+\n)', re.M)
    m = pat.search(s)
    assert m, 'NewDialActivity.initShow() not found'
    hook = '''
    invoke-static {p0}, Lcom/yugg/backup/YuggPreview;->applyNewDialAnalog(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :yugg_orig_initshow

    return-void

    :yugg_orig_initshow
'''
    s = s[:m.end()] + hook + s[m.end():]
    open(smali_path, 'w').write(s)
    print('patched NewDialActivity.initShow() in', smali_path)

if __name__ == '__main__':
    patch_newdial(sys.argv[1])

import subprocess,re
def N(s):
  s=re.sub(r'\\math(?:bf|bb)\s*(?:\{\s*1\s*\}|1(?!\d))|\\emptystrand(?![a-zA-Z])|\\varnothing(?![a-zA-Z])','<U>',s)
  s=re.sub(r'0_1 = T_\{1,0\}|T_\{1,0\} = 0_1','<O>',s)
  s=re.sub(r'K_\{0_1\}|T_\{1,0\}|(?<![0-9a-zA-Z{])0_1(?!\d)|\{0_1\}|\\unknot(?![a-zA-Z])|\\bigcirc(?![a-zA-Z])|\\(?:text|mathrm)\{unknot\}','<O>',s)
  s=s.replace('{<O>}','<O>')
  return re.sub(r'\s+','',s)
bad=[];ok=0
for f in subprocess.check_output(['git','diff','--name-only','origin/main','--','folio'],text=True).split():
  if f.endswith('.md'):
    if N(open(f).read())==N(subprocess.check_output(['git','show','origin/main:'+f],text=True)): ok+=1
    else: bad.append(f)
print(ok,'symbol-only; other:',*bad,sep='\n')

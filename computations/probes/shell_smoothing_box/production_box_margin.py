# unmodified production method, only the literal box margin changed in a copy of the source
from pathlib import Path
import sys,json
sys.path.insert(0,str(Path(__file__).resolve().parents[2])); import sensitivity
src=open(Path(__file__).resolve().parents[2]/'nuclear_shell_term.py').read(); assert src.count('8 * LAM')==1
for m in (6,8,10,12):
    ns={'__name__':f'm{m}'}; exec(compile(src.replace('8 * LAM',f'{m} * LAM'),'x','exec'),ns)
    t=ns['ShellTerm'](sensitivity.MP,sensitivity.Q0)
    print(m,[round(float(t.delta_b(Z,N,sensitivity.bpre(Z,N))),3) for Z,N in ((8,8),(20,20),(50,82),(82,126))],flush=True)
print('witness',[sensitivity.bsh(*n) for n in ((8,8),(20,20),(50,82),(82,126))])

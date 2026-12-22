import re
from fractions import Fraction as F
def load(fn):
    s=open(fn).read().strip()
    s=s.rstrip(':').strip()
    s=s.replace(']]:',']]').replace('^','**')
    s=re.sub(r'(-?\d+)\s*/\s*(\d+(?:\*\*\d+)?)',r'F(\1,\2)',s)
    s=s.replace(':','')
    return eval(s,{'F':F})
if __name__=='__main__':
    import sys
    d=load(sys.argv[1])
    top=d[1]; print(top[:4]); par=top[5]
    print(par[0]); body=par[1]
    print([type(x) for x in body], len(body))
    elim,den,params=body[0],body[1],body[2]
    print('elim deg',elim[0],'den deg',den[0],'nparams',len(params), [ (p[0][0], p[1]) for p in params])

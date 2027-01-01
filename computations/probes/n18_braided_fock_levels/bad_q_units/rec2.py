import sympy as sp
exec(open('/tmp/claude-0/zprobe/rec.py').read().split("for n in")[0])
for n in [5,6]:
    N=n+1; al=be=ga=de=b**(-N)
    print('depth',n)
    for y in range(n):
        A=(1-al*b**(y+1))*(1-al*be*b**(y+1))*(1-be*de*b**(y+1))*(1-ga*b**(y+1))/((1-al*be*b**(2*y+1))*(1-al*be*b**(2*y+2)))
        C=b*(1-b**y)*(1-be*b**y)*(ga-al*be*b**y)*(de-al*b**y)/((1-al*be*b**(2*y))*(1-al*be*b**(2*y+1))) if y>0 else sp.Integer(0)
        row=[]
        for x in range(n+1):
            mu=-(1-b**(-x))*(1-ga*de*b**(x+1))
            row.append(low((A+C+mu)/A))
        print('  y',y,'C/A',low(C/A) if y>0 else None,'P(x)=',row)

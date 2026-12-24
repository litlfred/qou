import sympy as sp, os
src=open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'second_order_probe.py')).read().split("t1=y3+2*y21")[0]
exec(src)
t1=y3+2*y21
V=[(0,1),(1,-1)]
words={'mu   = s0^4 s1^-1':[(0,1)]*4+[(1,-1)],
       'mu   = s0^4 s1^-1 s1 s1^-1':[(0,1)]*4+[(1,-1),(1,1),(1,-1)],
       'e    = s0 s1 s0':[(0,1),(1,1),(0,1)],
       'e    = s1 s0 s1':[(1,1),(0,1),(1,1)],
       'e    = s0 s1 s0 s0 s0^-1':[(0,1),(1,1),(0,1),(0,1),(0,-1)]}
M,_=word([(0,1),(0,-1)],eps)
print('s0 s0^-1 on eps-line:',sp.simplify(M))
for n,l in words.items():
    r=tr(l+V,eps)/tr(l,eps)
    s=sp.series(r,eps,0,3).removeO()
    print(f'{n:40s} rho1={sp.simplify(s.coeff(eps,1))}  rho2(q->1)={sp.limit(sp.simplify(s.coeff(eps,2)),q,1)}')

import sympy as sp
from itertools import product
q=sp.symbols('q',positive=True); h=q-1/q
a,b,d=sp.symbols('a b d')
s0=sp.diag(q,-1/q); s1=sp.Matrix([[a,b],[b,d]])
sol=sp.solve([a+d-h,a*d-b**2+1,(s0*s1*s0-s1*s0*s1)[0,1],(s0*s1*s0-s1*s0*s1)[0,0]],[a,b,d],dict=True)
S1=sp.simplify(s1.subs(sol[1]))
# q0 = the substrate q quoted to 12 significant digits (qou_substrate.constants.q_at),
# kept exact: entries lie in Q(sqrt(q0^4+q0^2+1)); traces and norms are exact,
# evaluated only to print them.
Q0=sp.Rational('1.10997858275')
rep={'3':(sp.Matrix([[q]]),sp.Matrix([[q]])),'111':(sp.Matrix([[-1/q]]),sp.Matrix([[-1/q]])),'21':(s0,S1)}
def L(g,c=1,dd=0,r=None):
    A=rep[r][g]; return c*A+dd*sp.eye(A.shape[0])
def letter(r,g,kind):
    A=rep[r][g]; I=sp.eye(A.shape[0])
    return {'u':A,'d':A-h*I,'ud':A-h/2*I,'inv':A-h*I}[kind]
def word(r,letters):
    M=sp.eye(rep[r][0].shape[0])
    for g,k in letters: M=M*letter(r,g,k)
    return M
core=[(0,'u'),(1,'d')]*3; glu=[(0,'u'),(0,'u')]
W={'proton':core+[(0,'u'),(0,'ud'),(1,'ud')]+glu,
   'neutron':core+[(0,'ud'),(0,'ud'),(1,'d')]+glu,
   'core V^3':core,'electron s0s1s0':[(0,'u'),(1,'u'),(0,'u')],
   'positron (inverse)':[(0,'d'),(1,'d'),(0,'d')][::-1],
   'photon 1+s0+s1+s0s1^-1':None}
def photon(r):
    I=sp.eye(rep[r][0].shape[0]); return I+word(r,[(0,'u')])+word(r,[(1,'u')])+word(r,[(0,'u'),(1,'d')])
print('word | block | trace | frobenius norm   (q0=1.10997858275)')
amp={}
for n,w in W.items():
    for r in ['3','21','111']:
        M=photon(r) if w is None else word(r,w)
        Mx=M.subs(q,Q0)  # entries in Q(sqrt(q0^4+q0^2+1)), exact
        tr=sp.expand(Mx.trace()); fn=sp.sqrt(sp.expand(sum(x**2 for x in Mx)))
        amp[(n,r)]=(tr,fn)
        print(f'{n} | {r} | {sp.N(tr,8)} | {sp.N(fn,8)}')
print('proton-neutron difference of trace per block:')
for r in ['3','21','111']: print(r, sp.N(amp[('proton',r)][0]-amp[('neutron',r)][0],8))
# channel exponents for (3,3): LR via content-sum for partitions of 6
def content(p): return sum(j-i for i,row in enumerate(p) for j in range(row))
# LR coefficients for partitions of 3 x 3 -> partitions of 6 (known)
LR={(( 3,),(3,)):[(6,),(5,1),(4,2),(3,3)],
((3,),(2,1)):[(5,1),(4,2),(4,1,1),(3,2,1)],
((3,),(1,1,1)):[(4,1,1),(3,1,1,1)],
((2,1),(2,1)):[(4,2),(4,1,1),(3,3),(3,2,1),(3,2,1),(3,1,1,1),(2,2,2),(2,2,1,1)],
((2,1),(1,1,1)):[(3,2,1),(3,1,1,1),(2,2,1,1),(2,1,1,1,1)],
((1,1,1),(1,1,1)):[(2,2,2),(2,2,1,1),(2,1,1,1,1),(1,1,1,1,1,1)]}
print('block pair | exponents 2(c(nu)-c(l)-c(m))')
for (l,m),nus in LR.items():
    print(l,m,sorted(set(2*(content(n)-content(l)-content(m)) for n in nus)))

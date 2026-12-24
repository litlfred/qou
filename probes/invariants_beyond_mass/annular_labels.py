"""Annular (solid-torus) labels of braid words on 2 and 3 strands.

Method: the closure map H_n -> skein of the annulus factors through the cocenter
H_n/[H_n,H_n], which has basis the minimal-length class representatives
(Geck-Pfeiffer): n=2: 1 -> A1^2, s1 -> A2;  n=3: 1 -> A1^3, s1 -> A1 A2, s1 s2 -> A3.
Coordinates are found by solving chi_lambda(x) = sum_mu c_mu chi_lambda(b_mu) with the
Hecke character table (invertible for generic q). Skein relation s^2 = h s + 1, h = q - 1/q.
No measured values.
"""
import sympy as sp
q,dl,z=sp.symbols('q delta z')
h=q-1/q
A1,A2,A3=sp.symbols('A1 A2 A3')
I2=sp.eye(2)
s1=sp.Matrix([[q,0],[1,-1/q]]); s2=sp.Matrix([[-1/q,1],[0,q]])
R3={'3':(sp.Matrix([[q]]),sp.Matrix([[q]])),'111':(sp.Matrix([[-1/q]]),sp.Matrix([[-1/q]])),'21':(s1,s2)}
R2={'2':(sp.Matrix([[q]]),),'11':(sp.Matrix([[-1/q]]),)}
def img(rep,w):
    M=sp.eye(rep[0].shape[0])
    for x in w:
        g=rep[abs(x)-1]; M=M*(g if x>0 else g.inv())
    return M
def chars(R,w): return [sp.simplify(img(R[l],w).trace()) for l in R]
def label(n,w):
    if n==2: R,basis,mon=R2,[[],[1]],[A1**2,A2]
    else: R,basis,mon=R3,[[],[1],[1,2]],[A1**3,A1*A2,A3]
    T=sp.Matrix([chars(R,b) for b in basis]).T   # rows lambda, cols mu
    c=T.LUsolve(sp.Matrix(chars(R,w)))
    return sp.expand(sp.simplify(sum(ci*m for ci,m in zip(c,mon)).subs(q, (sp.Symbol('h')+sp.sqrt(sp.Symbol('h')**2+4))/2))), c, T
def planar(lab):
    return sp.factor(lab.subs({A1:dl,A2:dl**2*z,A3:dl**3*z**2}))
words={
 'meson s0^2 (2)':(2,[1,1]),
 'mirror meson s0^-2 (2)':(2,[-1,-1]),
 'electron s0 s1 s0 (3)':(3,[1,2,1]),
 'muon s0^4 s1^-1 (3)':(3,[1,1,1,1,-2]),
 'tau s0^6 s1^-1 (3)':(3,[1,1,1,1,1,1,-2]),
 'W T(2,4) s0^4 (2)':(2,[1,1,1,1]),
 'Z T(2,6) s0^6 (2)':(2,[1,1,1,1,1,1]),
 'proton (s0 s1^-1)^3 (3)':(3,[1,-2]*3),
 '4_1 (s0 s1^-1)^2 (3)':(3,[1,-2]*2),
 'trefoil s0^3 (2)':(2,[1,1,1]),
}
H=sp.Symbol('h')
if __name__=='__main__':
    for k,(n,w) in words.items():
        lab,c,T=label(n,w)
        lab=sp.expand(sp.simplify(lab))
        print(f'{k:28s} label = {lab}')
        print(f'{"":28s} planar = {planar(lab)}')
    print('det H3 character table:', sp.factor(label(3,[1])[2].det()))
    print('det H2 character table:', sp.factor(label(2,[1])[2].det()))

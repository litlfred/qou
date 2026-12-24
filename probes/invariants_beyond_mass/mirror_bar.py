"""Mirror (crossing reversal) acts on the framing-corrected mass as q -> 1/q.
Convention-D weights y3 = (q^4+1)/(q^2+1)^2, y21 = q^2/(q^2+1)^2 (no (1,1,1) block),
y2 = (q^4+q^2+1)/(q^2+1)^2, y11 = q^2/(q^2+1)^2. No measured values."""
import sympy as sp
q=sp.symbols('q')
s1=sp.Matrix([[q,0],[1,-1/q]]); s2=sp.Matrix([[-1/q,1],[0,q]])
y3=(q**4+1)/(q**2+1)**2; y21=q**2/(q**2+1)**2
y2=(q**4+q**2+1)/(q**2+1)**2; y11=q**2/(q**2+1)**2
def mass3(word):
    w=sum(1 if x>0 else -1 for x in word)
    M=sp.eye(2)
    for x in word:
        g=s1 if abs(x)==1 else s2
        M=M*(g if x>0 else g.inv())
    return sp.factor(sp.simplify((q+1/q)**3*q**(-2*w)*(y3*q**w+y21*M.trace())))
def mass2(w): return sp.factor((q+1/q)**2*q**(-2*w)*(y2*q**w+y11*(-1/q)**w))
words={'electron':[1,2,1],'muon':[1,1,1,1,-2],'tau':[1]*6+[-2],'proton':[1,-2]*3,'4_1':[1,-2]*2,'trefoil s0^3 s1':[1,1,1,2]}
if __name__=='__main__':
    for k,wd in words.items():
        m=mass3(wd); mb=mass3([-x for x in wd])
        print(f'{k:16s} m={m}   mirror={mb}   mirror==m(1/q): {sp.simplify(mb-m.subs(q,1/q))==0}   ratio={sp.factor(mb/m)}')
    for w in range(1,7):
        print('2-strand w',w, sp.simplify(mass2(-w)-mass2(w).subs(q,1/q))==0, sp.factor(mass2(-w)/mass2(w)))

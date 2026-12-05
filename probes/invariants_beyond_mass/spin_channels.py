"""Spin-channel split of the three-strand mass: V^{(x)3} = V_{3/2} + 2 V_{1/2}.
Convention-D weights are y3 = [4]/[2]^3, y21 = [2]/[2]^3, so
m(beta) = q^{-2w} ( [4] chi_(3)(beta) + [2] chi_(2,1)(beta) ) = m_{3/2} + m_{1/2}.
No measured values."""
import sympy as sp
from mirror_bar import mass3, s1, s2, words, q
def qi(n): return sp.simplify((q**n-q**-n)/(q-1/q))
def chans(word):
    w=sum(1 if x>0 else -1 for x in word)
    M=sp.eye(2)
    for x in word:
        g=s1 if abs(x)==1 else s2
        M=M*(g if x>0 else g.inv())
    c3=q**w
    m32=sp.factor(q**(-2*w)*qi(4)*c3); m12=sp.factor(q**(-2*w)*qi(2)*sp.simplify(M.trace()))
    return m32,m12
if __name__=='__main__':
    for k,wd in words.items():
        m32,m12=chans(wd); tot=mass3(wd)
        assert sp.simplify(m32+m12-tot)==0
        print(f'{k:16s} spin-3/2: {m32}   spin-1/2: {m12}')

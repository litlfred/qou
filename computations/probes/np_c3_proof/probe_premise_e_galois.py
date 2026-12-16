"""Premise E through the Galois pairing, E1-E4 (PREREGISTRATION-premise-e-galois.md, commit 5055a714a).
Exact sympy in Q(q); no measured value."""
import itertools, json, pathlib
import sympy as sp

q = sp.symbols("q", positive=True)
h = q - 1/q; two = q + 1/q
br = lambda n: sp.simplify((q**n - q**-n)/(q - 1/q))
bar = lambda e: sp.simplify(e.subs(q, 1/q))
zero = lambda e: sp.simplify(e) == 0
R = sp.zeros(4, 4); ix = lambda a, b: 2*a + b
R[ix(0,0), ix(0,0)] = q; R[ix(1,1), ix(1,1)] = q
R[ix(0,1), ix(1,0)] = 1; R[ix(1,0), ix(0,1)] = 1; R[ix(1,0), ix(1,0)] = h

def sectors(M, n):
    st = list(itertools.product([0, 1], repeat=n))
    Kw = [sp.Mul(*[(q if a else 1/q) for a in s]) for s in st]
    return [sp.simplify(sum(Kw[i]*M[i, i] for i, s in enumerate(st) if sum(s) == k)) for k in range(n + 1)]

out = {}
# E1, E2: Hopf braid R^2 on V(x)V
S = sectors(R*R, 2)
out["E1_sectors_R2"] = [str(sp.factor(x)) for x in S]
out["E1_S_uu=1,S_dd=q^4"] = zero(S[0] - 1) and zero(S[2] - q**4)
out["E1_q^-2_S_bar_paired"] = zero(bar(S[0]/q**2) - S[2]/q**2)
m_rw = two*h/q**2
out["E1_q^-2(S_dd-S_uu)=q^2 m_rw"] = zero((S[2] - S[0])/q**2 - q**2*m_rw)
out["E2_middle=2+h^2"] = zero(S[1] - (2 + h**2))
out["E2_middle_bar_even"] = zero(bar(S[1]) - S[1])
# E3
t = 3 - h**4*br(3)
oN = h*t
oE = (S[2] - S[0])/q**2
ratio = sp.simplify((oN/h)/(oE/h))
out["E3_ratio"] = str(sp.factor(ratio))
out["E3_ratio=t/[2]"] = zero(ratio - t/two)
out["E3_ratio_bar_even"] = zero(bar(ratio) - ratio)
T = 1/(1 - (1 - 1/q)**2)
out["E3_cell=[2]^2 (t/3)/([2]q^-2) T"] = zero(two*q**2*(t/3)*T - two**2*(t/3)/(two/q**2)*T)
# E4: B3 electron word s0 s1 s0
s0 = sp.kronecker_product(R, sp.eye(2)); s1 = sp.kronecker_product(sp.eye(2), R)
E = sp.simplify(s0*s1*s0)
Tr = sectors(E, 3)
out["E4_sectors_s0s1s0"] = [str(sp.factor(x)) for x in Tr]
out["E4_Tr0=1,Tr3=q^6"] = zero(Tr[0] - 1) and zero(Tr[3] - q**6)
out["E4_extremal_odd=q^3 h[3]"] = zero(Tr[3] - Tr[0] - q**3*h*br(3))
out["E4_nucleon_odd_over_h"] = str(sp.factor(sp.simplify((Tr[2] - Tr[1])/h)))
pathlib.Path(__file__).with_name("result_premise_e_galois.json").write_text(json.dumps(out, indent=2, ensure_ascii=False) + "\n")
print(json.dumps(out, indent=2, ensure_ascii=False))

"""P1, P2, P5 of PREREGISTRATION.md. Exact sympy over Q(q). No measured value. Scope (a)."""
import sympy as sp, itertools
q = sp.symbols("q", positive=True); h = q - 1/q
# --- H_2 regular rep, basis (1, s)
Ls = sp.Matrix([[0, 1], [1, h]]); Lsi = Ls - h * sp.eye(2)
assert sp.simplify(Ls**2 - h*Ls - sp.eye(2)) == sp.zeros(2)
assert sp.simplify(Ls * Lsi - sp.eye(2)) == sp.zeros(2)
D = Ls + Lsi; Dodd = Ls - Lsi
print("H2: sigma+sigma^-1 =", D.tolist(), " sigma-sigma^-1 =", sp.simplify(Dodd).tolist())
D2 = sp.simplify(D * D); print("D^2 =", D2.tolist(), " expected h^2+4 =", sp.simplify(h**2 + 4))
assert sp.simplify(D2 - (h**2 + 4) * sp.eye(2)) == sp.zeros(2)          # P1
# lift / preserve / lower split of L_sigma (degree 0->1 lift, diagonal preserve, 1->0 lower)
U = sp.Matrix([[0, 0], [1, 0]]); Dn = sp.Matrix([[0, 1], [0, 0]]); P = sp.Matrix([[0, 0], [0, h]])
assert Ls == U + Dn + P
Ui = U + sp.Matrix([[-h, 0], [0, 0]]); assert Lsi == Ui + Dn  # sigma^-1 lifts with a -h degree-0 admixture
print("lift of sigma: 1 -> sigma ; lift of sigma^-1: 1 -> sigma - h*1 (handedness reversal changes the degree-0 admixture by -h)")
# classical value and cost
cost = sp.simplify(D2[0, 0] - D2.subs(q, 1)[0, 0]); print("degree-change cost in D^2:", sp.factor(cost))
print("parity in h: cost(1/q) - cost(q) =", sp.simplify(cost.subs(q, 1/q) - cost), " (0 => bar-even)")  # P2
# eigenvalues
print("eig sigma:", Ls.eigenvals(), " eig D:", sp.simplify(D).eigenvals())
# --- H_3 regular rep via S_3 words: build left multiplication on basis T_w (6 elements)
# reduced words and left multiplication by T_s: T_s T_w = T_{sw} if l(sw)>l(w) else h T_w + T_{sw}
perms = list(itertools.permutations(range(3)))
def length(p): return sum(1 for i in range(3) for j in range(i+1, 3) if p[i] > p[j])
def sw(i, p):  # left mult by transposition (i,i+1) acts on values
    return tuple((i+1 if v == i else i if v == i+1 else v) for v in p)
idx = {p: k for k, p in enumerate(perms)}
def Lgen(i):
    M = sp.zeros(6)
    for p in perms:
        r = sw(i, p)
        if length(r) > length(p): M[idx[r], idx[p]] += 1
        else: M[idx[r], idx[p]] += 1; M[idx[p], idx[p]] += h
    return M
L0, L1 = Lgen(0), Lgen(1)
assert sp.simplify(L0*L0 - h*L0 - sp.eye(6)) == sp.zeros(6) and sp.simplify(L0*L1*L0 - L1*L0*L1) == sp.zeros(6)
D3 = L0 + L0.inv() + L1 + L1.inv()
Dodd3 = (L0 - L0.inv()) + (L1 - L1.inv())
print("H3: sigma_i - sigma_i^-1 =", sp.simplify(Dodd3 - 2*h*sp.eye(6)) == sp.zeros(6), "(= h * identity per generator)")
D3sq = sp.simplify(D3 * D3)
ev = sp.simplify(D3sq).eigenvals(); print("H3 D^2 eigenvalues at q=1:", sp.simplify(D3sq.subs(q, 1)).eigenvals())
print("H3 D^2 trace/6 :", sp.factor(sp.simplify(D3sq.trace()/6)), " classical:", sp.simplify((D3sq.trace()/6).subs(q, 1)))
# --- P5: SU(2) characters table
j2 = range(0, 7)  # 2j
def qn(n): return sp.simplify((q**n - q**-n)/(q - 1/q))
print("2j | dim | [2j+1]_q (dim_q) | Casimir q^(2j+1)+q^-(2j+1) | twist q^(j(j+1)) | W_j^up dim (2j+1)(2j+2) | W_j^down dim 2j(2j+1)")
for t in j2:
    jj = sp.Rational(t, 2); print(t, 2*jj+1, sp.factor(qn(t+1)), sp.simplify(q**(t+1) + q**-(t+1)), q**(jj*(jj+1)), (2*jj+1)*(2*jj+2), 2*jj*(2*jj+1))
    assert sp.simplify(qn(t+1).subs(q, 1/q) - qn(t+1)) == 0
print("OK")

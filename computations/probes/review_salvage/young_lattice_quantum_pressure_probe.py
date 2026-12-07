"""Quantum pressure on the Young lattice with convention-D Markov weights (exact, sympy).

Preregistered in docs/audits/2026-12-03-review-salvage.md (P3). No measured input.
Graph: Young lattice, lambda |- n joined to lambda + box, n <= N.
Convention D: z = q^3/(q^2+1).  Markov idempotent trace t_lambda solves the branching
t_lambda = sum_{mu = lambda + box} t_mu with Ocneanu weights; for two-row shapes
t_(n-r,r) = [n-2r+1]/[2]^n and three-row shapes get 0 (checked below from the n=3 weights).
Q_A(a) = -sum_B (a_B/a_A - 1) over neighbours B (unit edge weights).
"""
import sympy as sp

q = sp.symbols('q', positive=True)
def qi(k): return (q**k - q**-k)/(q - 1/q)
two = qi(2)
zD = q**3/(q**2+1)

# E3.1: n=3 Ocneanu weights at z_D (same closed forms as HeckeMarkov3.lean)
w0 = (q*zD+1)*(q**3*zD+q*zD+1)/((q**2+1)*(q**4+q**2+1))
w1 = q**2*(zD-q)*(zD*(q**2+1)-q**3)/((q**2+1)*(q**4+q**2+1))
w2 = -q*(zD-q)*(q*zD+1)/(q**4+q**2+1)
print("E3.1 w(3) =", sp.factor(w0), " w(1^3) =", sp.simplify(w1), " w(2,1) =", sp.factor(w2))
print("     w(3) - [4]/[2]^3 =", sp.simplify(w0 - qi(4)/two**3), "; w(2,1) - [2]/[2]^3 =", sp.simplify(w2 - qi(2)/two**3))

N = 8
def shapes(n):
    return [(n-r, r) for r in range(0, n//2+1)]
def tA(lam):  # level-normalised Markov idempotent trace
    n = sum(lam); return qi(lam[0]-lam[1]+1)/two**n
def dB(lam):  # unnormalised TL / sl2 quantum dimension
    return qi(lam[0]-lam[1]+1)
def nbrs(lam):
    n = sum(lam); out = []
    for mu in shapes(n+1)+shapes(n-1) if n >= 1 else shapes(n+1):
        if sum(mu) in (n-1, n+1) and abs(mu[0]-lam[0]) + abs(mu[1]-lam[1]) == 1:
            if sum(mu) <= N: out.append(mu)
    return out
# Markov branching check (up edges)
ok = all(sp.simplify(tA(l) - sum(tA(m) for m in nbrs(l) if sum(m) == sum(l)+1)) == 0
         for n in range(0, N) for l in shapes(n))
print("Markov branching t_lam = sum_up t_mu (n<N):", ok)

print("\nlambda   deg  Q_A (Markov, level-normalised)            Q_B (qdim)")
carrier = -(sp.sqrt(q) - 1/sp.sqrt(q))**2
q0 = sp.Rational('1.1099785827513808')
for n in range(1, N):
    for l in shapes(n):
        nb = nbrs(l)
        QA = sp.simplify(-sum(tA(m)/tA(l) - 1 for m in nb))
        QB = sp.simplify(-sum(dB(m)/dB(l) - 1 for m in nb))
        print(l, len(nb), sp.factor(QA), " |", sp.factor(QB),
              "| bulk? QB==2*carrier:", sp.simplify(QB - 2*carrier) == 0, " QA==2-[3]:", sp.simplify(QA - (2 - qi(3))) == 0,
              "| QA(q0)=", sp.N(QA.subs(q, q0), 12))
h = q - 1/q
print("\nbulk identities: 2-[3] == -(1+h^2):", sp.simplify((2 - qi(3)) + 1 + h**2) == 0,
      "; 2*carrier == 4-2[2]:", sp.simplify(2*carrier - (4 - 2*two)) == 0,
      "; Q_down(bulk, Markov, k=3) = 2-[2]^2:", sp.simplify(-(two*(qi(4)+qi(2))/qi(3) - 2) - (2 - two**2)) == 0,
      "; Q_up = 1, so Q_A = 3-[2]^2 = 2-[3]")
print("\ncarrier -(q^1/2-q^-1/2)^2 at q0 =", sp.N(carrier.subs(q, q0), 12), "; 2-[2] =", sp.N((2-two).subs(q, q0), 12))

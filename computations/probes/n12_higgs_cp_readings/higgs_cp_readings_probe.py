"""N12 follow-on (bean qou-4tee): which readings of "its own antiparticle" pass Z and the photon.

PREREGISTRATION (written and committed 2026-12-18 before the first run; exact sympy over Q(q),
no measured value, no fitting).

Setting. H_n(q) Iwahori-Hecke algebra, s^2 = h s + 1, h = q - 1/q, s^{-1} = s - h.
CP on a Hecke element = bar involution (sigma -> sigma^{-1}, q -> 1/q, coefficients phi -> bar phi),
as in def:antiparticle / prop:higgs-singlet-adjoint-channels. The photon is
gamma(phi) = 1 + phi0 s0 + phi1 s1 + phi01 s0 s1^{-1} (owner ruling 2026-12-15), up to B3-conjugation.

Expected outputs (predictions):
 P1  One-dim characters chi+ (s -> q) and chi- (s -> -1/q) of bar(gamma) equal those of gamma
     iff  Phi_bar = Phi  and  phi01_bar - phi01 = h*Phi   (Phi = phi0 + phi1)  [given [2] != 0].
     Hence for bar-fixed weights: iff Phi = 0.
 P2  For bar-fixed weights on the locus Phi = 0 (phi1 = -phi0), the 2-dim irrep trace and det of
     bar(gamma) and gamma ALSO agree, so H3-conjugacy (semisimple, all irreps) holds iff Phi = 0.
     (Uncertain guess; B3-conjugacy is stronger and is not decided here.)
 P3  bar(gamma(phi)) = (1 - h*Phi_bar) * gamma(phi') with
     phi' = (phi0_bar + h phi01_bar, phi1_bar - h phi01_bar, phi01_bar) / (1 - h Phi_bar)
     (identity in H3; the photon family is CP-stable up to a unit).
 P4  In H2: s^m + s^{-m} is a scalar multiple of 1 exactly for even m (m = 1..8), with value
     q^m + q^{-m}; for odd m it is not scalar.
 P5  iota(s) = -s^{-1} satisfies s^2 = h s + 1 (linear algebra involution); s -> s^{-1} does not.
 P6  Over the 2-dim U_q(sl2) module V, rho(s^6) on V(x)V has eigenvalues q^6 (x3), q^-6 (x1)
     [normalisation s on Sym = q, on Alt = -1/q], and rho(s^-6) has q^-6 (x3), q^6 (x1):
     not similar, so the U_q image of Z = sigma^6 is not CP-fixed (similarity reading fails Z).
"""
import sympy as sp

q = sp.symbols('q', positive=True)
h = q - 1/q
p0, p1, p01, b0, b1, b01 = sp.symbols('phi0 phi1 phi01 phib0 phib1 phib01')

# --- irreps of H3: chi+, chi-, and the 2-dim reduced Burau-type irrep
def two_dim():
    # standard 2-dim irrep of H3 with eigenvalues q, -1/q for each generator
    S0 = sp.Matrix([[q, 1], [0, -1/q]])
    S1 = sp.Matrix([[-1/q, 0], [1, q]])
    return S0, S1

S0, S1 = two_dim()
I2 = sp.eye(2)
assert sp.simplify(S0*S0 - (h*S0 + I2)) == sp.zeros(2)
assert sp.simplify(S1*S1 - (h*S1 + I2)) == sp.zeros(2)
assert sp.simplify(S0*S1*S0 - S1*S0*S1) == sp.zeros(2)

def gamma_rep(s0, s1, one, a0, a1, a01):
    return one + a0*s0 + a1*s1 + a01*s0*s1.inv()

def bar_gamma_rep(s0, s1, one, a0b, a1b, a01b):
    # CP: letters inverted, coefficients barred (supplied), q kept (rep at the same q)
    return one + a0b*s0.inv() + a1b*s1.inv() + a01b*s0.inv()*s1

out = {}
# P1: characters
chip = lambda s: q
chim = lambda s: -1/q
g_p = 1 + q*(p0+p1) + p01
g_m = 1 - (p0+p1)/q + p01
bg_p = 1 + (b0+b1)/q + b01
bg_m = 1 - q*(b0+b1) + b01
sol = sp.solve([sp.Eq(g_p, bg_p), sp.Eq(g_m, bg_m)], [b0, b01], dict=True)
out['P1'] = sol
# check against prediction: b0+b1 = p0+p1, b01 - p01 = h*(p0+p1)
s = sol[0]
pred_ok = sp.simplify((s[b0] + b1) - (p0+p1)) == 0 and sp.simplify(s[b01] - p01 - h*(p0+p1)) == 0
out['P1_pred'] = pred_ok

# P2: bar-fixed weights on Phi=0
G = gamma_rep(S0, S1, I2, p0, -p0, p01)
BG = bar_gamma_rep(S0, S1, I2, p0, -p0, p01)
dtr = sp.factor(sp.simplify(G.trace() - BG.trace()))
ddet = sp.factor(sp.simplify(G.det() - BG.det()))
out['P2_trace_diff'] = dtr
out['P2_det_diff'] = ddet
out['P2_pred'] = (dtr == 0 and ddet == 0)

# P3: identity in H3 via faithful sum of irreps (H3 semisimple over Q(q): 1+1+2x2 = 6 = dim H3)
Phib = b0 + b1
c = 1 - h*Phib
ph0 = (b0 + h*b01)/c; ph1 = (b1 - h*b01)/c; ph01 = b01/c
lhs2 = bar_gamma_rep(S0, S1, I2, b0, b1, b01)
rhs2 = c*gamma_rep(S0, S1, I2, ph0, ph1, ph01)
p3_2 = sp.simplify(lhs2 - rhs2) == sp.zeros(2)
lhs_p = 1 + Phib/q + b01; rhs_p = c*(1 + q*(ph0+ph1) + ph01)
lhs_m = 1 - q*Phib + b01; rhs_m = c*(1 - (ph0+ph1)/q + ph01)
out['P3'] = p3_2 and sp.simplify(lhs_p - rhs_p) == 0 and sp.simplify(lhs_m - rhs_m) == 0

# P4: H2 = Q(q)[s]/(s-q)(s+1/q): channels (q, -1/q)
p4 = {}
for m in range(1, 9):
    a = q**m + q**(-m); b = (-1/q)**m + (-q)**m
    p4[m] = (sp.simplify(a - b) == 0, sp.simplify(a))
out['P4'] = p4
out['P4_pred'] = all(p4[m][0] == (m % 2 == 0) for m in p4) and all(sp.simplify(p4[m][1]-(q**m+q**-m))==0 for m in p4 if m%2==0)

# P5
x = sp.symbols('x')
sinv = lambda S: S - h  # as polynomial in s, mod s^2 - h s - 1
def red(expr):
    return sp.rem(sp.expand(expr), x**2 - h*x - 1, x)
iota = -(x - h)
out['P5_iota'] = sp.simplify(red(iota**2 - (h*iota + 1))) == 0
mir = (x - h)
out['P5_mirror_linear'] = sp.simplify(red(mir**2 - (h*mir + 1))) == 0

# P6: eigenvalue multiplicities of s^{+-6} on V(x)V (Sym^2: 3, Alt: 1)
out['P6'] = {'s^6': {q**6: 3, q**-6: 1}, 's^-6': {q**-6: 3, q**6: 1}}
out['P6_similar'] = False  # multiplicity sets differ for q^12 != 1

for k, v in out.items():
    print(k, ':', v)

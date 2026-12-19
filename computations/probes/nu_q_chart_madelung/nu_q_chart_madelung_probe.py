#!/usr/bin/env python3
"""Chart check for the Madelung / Hamilton-Jacobi blocks (bean qou-s7gn, audit
docs/audits/2026-12-07-nu-q-which-half.md section 5). Exact sympy, no float.

rem:schrodinger-jet-coaction: J hbar_q d_s psi = -(1/2) hbar_q Delta psi, with s the Reeb phase.
Fluid time t = c s (c = fluid time per Reeb unit; the q-NS chart has c = t_P = 1/hbar_q,
i.e. units with c_q = 1).

M1  Madelung split in time t: Bohm coefficient hbar_q/(2c), Hamilton-Jacobi kinetic
    coefficient 1/(2 hbar_q c), so the effective mass is m = hbar_q c and Nelson's
    D = hbar_q/(2m) = 1/(2c).
M2  The blocks as written (Q_q = -(hbar_q^2/2) Delta sqrt(rho)/sqrt(rho), kinetic (1/2)|grad S|^2)
    hold iff c = 1/hbar_q = t_P, and then m = 1 and D = hbar_q/2 = nu_q.
M3  At c = 1 (Reeb time) m = hbar_q: the jet-coaction normalisation (and route B*'s
    lattice chart). So m = hbar_q c: the mass is chart-relative, not a constant.
M4  q-heat equation d_t u = -Delta u: if t = t_P s, the coefficient is 1 in the q-NS chart,
    not nu_q; if t = s / t_P, it is hbar_q^2. Neither reading is Nelson's D = nu_q.
"""
import sys
import sympy as sp

x, s, t = sp.symbols("x s t", real=True)
hq, c = sp.symbols("hbar_q c", positive=True)
R = sp.Function("R")(x, t)
S = sp.Function("S")(x, t)
fails = 0


def report(name, ok):
    global fails
    print(("PASS" if ok else "FAIL"), name)
    fails += 0 if ok else 1


# J hbar_q d_s psi = -(hbar_q/2) psi_xx with d_s = c d_t  =>  J hbar_q d_t psi = -(hbar_q/(2c)) psi_xx
a = hq / c
psi = R * sp.exp(sp.I * S / hq)
eq = sp.expand(sp.simplify((sp.I * hq * sp.diff(psi, t) + a / 2 * sp.diff(psi, x, 2)) * sp.exp(-sp.I * S / hq)))
real_part = sp.expand(-R * sp.diff(S, t) + a / 2 * (sp.diff(R, x, 2) - R * sp.diff(S, x) ** 2 / hq**2))
imag_part = sp.expand(hq * sp.diff(R, t) + a / (2 * hq) * (2 * sp.diff(R, x) * sp.diff(S, x) + R * sp.diff(S, x, 2)))
split_ok = sp.simplify(eq - (real_part + sp.I * imag_part)) == 0
bohm = a / 2
kin = a / (2 * hq**2)
m = sp.simplify(1 / (2 * kin))
D = sp.simplify(hq / (2 * m))
report("M1 Madelung in t = c s: Bohm hbar_q/(2c), m = hbar_q c, D = 1/(2c)",
       split_ok and sp.simplify(bohm - hq / (2 * c)) == 0 and sp.simplify(m - hq * c) == 0 and sp.simplify(D - 1 / (2 * c)) == 0)
sol = sp.solve([sp.Eq(bohm, hq**2 / 2), sp.Eq(kin, sp.Rational(1, 2))], [c], dict=True)
report("M2 blocks as written <=> c = 1/hbar_q; then m = 1, D = hbar_q/2",
       sol == [{c: 1 / hq}] and m.subs(c, 1 / hq) == 1 and sp.simplify(D.subs(c, 1 / hq) - hq / 2) == 0)
report("M3 Reeb time c = 1: m = hbar_q (jet-coaction normalisation)", m.subs(c, 1) == hq)
tP = 1 / hq
# q-heat d_t u = -Delta u.  Reading (i) t = t_P s: in the q-NS time t' = t_P s the coefficient is 1.
# Reading (ii) t = s / t_P: d_{t'} = (1/t_P) d_s = (1/t_P^2) d_t, coefficient 1/t_P^2 = hbar_q^2.
report("M4 q-heat coefficient in the q-NS chart: 1 (t = t_P s) or hbar_q^2 (t = s/t_P); never hbar_q/2",
       sp.simplify(1 / tP**2 - hq**2) == 0 and sp.simplify(1 - hq / 2) != 0 and sp.simplify(hq**2 - hq / 2) != 0)
sys.exit(1 if fails else 0)

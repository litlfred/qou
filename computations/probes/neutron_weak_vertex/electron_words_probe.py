"""e⁻V³ and the W* loop under the ruled definitions (bean qou-sbgk).

Preregistered in PREREGISTRATION-electron-words.md, committed before this file.
Reuses the functional of neutron_weak_vertex_probe.py. Exact sympy; no floats.
"""
import contextlib
import io
import os
import sys

import sympy as sp

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
with contextlib.redirect_stdout(io.StringIO()):
    import neutron_weak_vertex_probe as P

q = P.q
V3 = [1, -2] * 3          # 1-based letters: (σ₀σ₁⁻¹)³
CLASP = V3 + [3, 3]       # V³·σ₂²
LOOP = V3 + [3, 2, 1, 1, 2, 3]  # V³·J, J = σ₂σ₁σ₀σ₀σ₁σ₂

clasp_closed = -(q + 1) * (q**16 - 3*q**14 + 2*q**12 + q**10 - 13*q**8 + 13*q**6 - 11*q**4
                           + 5*q**2 - 1) / (q**3 * (2*q - 1) * (q**2 + 1) ** 4)
loop_closed = -(q + 1) * (q**16 - q**14 - 4*q**12 + 3*q**10 - 9*q**8 + 8*q**6 - 7*q**4
                          + 4*q**2 - 1) / (q * (2*q - 1) * (q**2 + 1) ** 4)

rc = P.R(4, P.word(4, CLASP))
rl = P.R(4, P.word(4, LOOP))
grid = [sp.Rational(x) for x in ("1", "11/10", "6/5", "3/2", "2", "3", "10")]

checks = [
    ("E1 R(e-V3)(1) == 3/4", P.at_one(rc) == sp.Rational(3, 4)),
    ("E2 R(W* loop)(1) == 3/4", P.at_one(rl) == sp.Rational(3, 4)),
    ("E3 clasp closed form", sp.simplify(rc - clasp_closed) == 0),
    ("E3 loop closed form", sp.simplify(rl - loop_closed) == 0),
    ("E4 R <= 3/4 on the grid (both)",
     all(sp.Rational(3, 4) - f.subs(q, g) >= 0 for f in (clasp_closed, loop_closed) for g in grid)),
]
for g in grid:
    print("q =", g, " clasp", clasp_closed.subs(q, g), " loop", loop_closed.subs(q, g))
for name, ok in checks:
    print("PASS" if ok else "FAIL", name)
print(f"{sum(ok for _, ok in checks)}/{len(checks)}")

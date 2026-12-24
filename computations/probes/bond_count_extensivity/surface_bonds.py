"""Surface bond deficit s(A) on the production FCC placement (issue #12639).

Preregistration: PREREGISTRATION-surface.md. Pure counting: exact integers and Fractions; the one slope
is a certified Arb ball (python-flint, 300-bit), so the S2 check is a certified interval test. No measured value."""
from fractions import Fraction as Fr
import json, os, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))
from flint import arb, ctx
from tetrahedral_3d_simplicial_binding import build_fcc_shell_ordering

ctx.prec = 300
AMAX = 300
sites = build_fcc_shell_ordering(AMAX)
bonds, E = 0, [0]
for k, (x, y, z) in enumerate(sites):
    bonds += sum(1 for (a, b, c) in sites[:k] if (x - a) ** 2 + (y - b) ** 2 + (z - c) ** 2 == 2)
    E.append(bonds)  # E[A] = bonds among first A sites
g = {A: Fr(2 * E[A], 12 * A) for A in range(2, AMAX + 1)}
closures = [A for A in (4, 16, 28, 44, 68, 80, 92, 116, 140, 164, 188, 212, 236, 260, 284) if A <= AMAX]
S1a = all(0 < g[A] < 1 for A in g)
S1b = all(g[closures[i]] <= g[closures[i + 1]] for i in range(len(closures) - 1))
xs = [arb(A).log() for A in range(20, AMAX + 1)]
ys = [(1 - arb(g[A].numerator) / g[A].denominator).log() for A in range(20, AMAX + 1)]
n = len(xs)
mx = sum(xs) / n; my = sum(ys) / n
slope = sum((a - mx) * (b - my) for a, b in zip(xs, ys)) / sum((a - mx) ** 2 for a in xs)
S2 = bool(slope > arb(-45) / 100) and bool(slope < arb(-25) / 100)
gH = {28: Fr(70, 100), 200: Fr(84, 100)}
S3 = all(g[A] < gH[A] for A in gH)
out = {
    "E": {A: E[A] for A in [4, 16, 28, 44, 68, 80, 100, 140, 200, 300]},
    "g_bond": {A: f"{g[A]} = {float(g[A]):.4f}" for A in [4, 16, 28, 44, 68, 80, 100, 140, 200, 300]},
    "g_bond_at_closures": {A: f"{float(g[A]):.4f}" for A in closures},
    "slope_ln(1-g)_vs_lnA_20..300": slope.str(12, radius=False),
    "S1_bounds": S1a, "S1_monotone_closures": S1b, "S2_slope_in_range": S2,
    "S3_below_gH_at_28_and_200": S3,
}
print(json.dumps(out, indent=1))

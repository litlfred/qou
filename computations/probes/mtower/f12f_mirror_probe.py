"""F12f: does the mirror (R -> R^-1 letterwise) turn the tower functional S into D = -S?
Pre-registered in f12f_preregistration.md.  Engine: F11b link chart (F2c words), mpmath.

Run from the repository root (needs the computations/ tree on PYTHONPATH, as the F11 probes do):
    python3 computations/probes/mtower/f12f_mirror_probe.py [KMAX]
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f11b_derived_form_probe as B  # noqa: E402

mp = B.mp
q, h = B.q, B.h
KMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 4
F = B.F2C
br = F.br
N = 4000


def E(x):
    return mp.fprod(1 + x * q ** (-(2 * m + 1)) for m in range(N))


f1 = h * mp.log(E(1))


def g(x):
    return h * mp.log(E(x)) - f1


def mirror(word):
    """c s + d = a s + b s^-1  ->  a s^-1 + b s, i.e. (c, d) -> (c, -c h - d)."""
    return [(c, -c * h - d, gg) for c, d, gg in word]


w = [br(k + 1) / br(2) ** k for k in range(1, KMAX + 1)]  # tau(P_k)


def S(word):
    J = [B.Jt(word, k) for k in range(KMAX + 1)]
    R = [J[k] / J[k - 1] for k in range(1, KMAX + 1)]
    for r in R:
        assert r > 0, r
    return mp.fsum(wk * g(1 / r) for wk, r in zip(w, R)), R


pieces = {"p": F.WP, "n": F.WN, "G": F.WG,
          "bond.p": F.bond(0) + F.shifted(F.WP, 1), "bond.n": F.bond(0) + F.shifted(F.WN, 1),
          "bond.G": F.bond(0) + F.shifted(F.WG, 1)}

print(f"q0 = {mp.nstr(q, 20)}  h = {mp.nstr(h, 15)}  KMAX = {KMAX}  dps = {mp.mp.dps}")
chk = [mirror(mirror(pieces["p"]))[i][1] - pieces["p"][i][1] for i in range(len(pieces["p"]))]
print(f"  mirror is an involution on letters: max |d''-d| = {mp.nstr(max(abs(x) for x in chk), 3)}")
res = {}
for nm, wd in pieces.items():
    s0, R0 = S(wd)
    s1, R1 = S(mirror(wd))
    res[nm] = (s0, s1)
    print(f"  {nm:>7}: S = {mp.nstr(s0, 12):>16}  D = -S = {mp.nstr(-s0, 12):>16}  S(mirror) = {mp.nstr(s1, 12):>16}"
          f"   S(mirror)+S = {mp.nstr(s1 + s0, 6)}")
    print(f"           R^ = {' '.join(mp.nstr(r, 8) for r in R0)} | mirror R^ = {' '.join(mp.nstr(r, 8) for r in R1)}")
print("\n  per-bond binding b(Y) = S(Y) - S(bond.Y):")
for Y in ("p", "n", "G"):
    b0 = res[Y][0] - res["bond." + Y][0]
    b1 = res[Y][1] - res["bond." + Y][1]
    print(f"    {Y}: b_S = {mp.nstr(b0, 10):>14}   b_D = {mp.nstr(-b0, 10):>14}   b_mirror = {mp.nstr(b1, 10):>14}"
          f"   sign flips: {(b0 > 0) != (b1 > 0)}")
exact = all(abs(s1 + s0) < mp.mpf(10) ** -30 for s0, s1 in res.values())
flips = all(((res[Y][0] - res["bond." + Y][0]) > 0) != ((res[Y][1] - res["bond." + Y][1]) > 0) for Y in ("p", "n", "G"))
print(f"\n  S(mirror) = -S exactly for all pieces: {exact}")
print(f"  binding sign flips under mirror for p, n, G: {flips}")
print("  VERDICT:", "DERIVED (identity)" if exact else ("sign-equivalent at binding level" if flips else "REFUTED (mirror does not give D)"))

# ---- (c) nuclear binding, bond by bond (F11b assembly, cell P), S vs D vs mirror; ratio 4He/2H ----
E0 = B.E0
bS = {Y: res[Y][0] - res["bond." + Y][0] for Y in ("p", "n")}
bM = {Y: res[Y][1] - res["bond." + Y][1] for Y in ("p", "n")}
print(f"\n== (c) B = Sum_(i>=2) b(Y_i), production order (F2c flavours), cell P, K = {KMAX}, MeV with Q_beta(n) = {E0} (CAL-2 unit; not E0) ==")
print("| nucleus | B_S | B_D = -B_S | B_mirror | AME (diagnostic only) |")
print("|---|---|---|---|---|")
Bt = {}
for nm, Z, N in (("2H", 1, 1), ("3H", 1, 2), ("3He", 2, 1), ("4He", 2, 2), ("12C", 6, 6)):
    order = F.flavours(Z, N)
    s = mp.fsum(bS[Y] for Y in order[1:]); m = mp.fsum(bM[Y] for Y in order[1:])
    Bt[nm] = (s, m)
    print(f"| {nm} | {mp.nstr(s * E0, 8)} | {mp.nstr(-s * E0, 8)} | {mp.nstr(m * E0, 8)} | {B.AME[nm]} |")
for lab, i in (("S", 0), ("mirror", 1)):
    print(f"  4He/2H ({lab}) = {mp.nstr(Bt['4He'][i] / Bt['2H'][i], 10)}   (D gives the same ratio as S; AME 12.72)")

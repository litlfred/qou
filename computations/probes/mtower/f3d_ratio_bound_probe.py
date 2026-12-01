"""Front F3d (splay bound), part 2: a rigorous all-K bound on the whole-word ratio 4He/2H (F10j(c)).

SUPERSEDED for the binding measure by the owner's cluster-decomposition ruling (2026-12-01): see
f3d_cluster_upper_probe.py. Kept because its engine wrappers are imported by the cluster probes.

Objects as in F10j(c) (PR #10540 @ c63da54e5): M(w) = Sum_{k>=0} w_k f(x_k(w)), x_k = 1/R^_k, x_0 = 1,
w_k = [k+1]/[2]^k (Sum_{k>=0} w_k = [2]^2), f = -Li_2^q(-.). Variant V keeps the k = 0 vacuum term; variant N drops it.

Two elementary facts, both exact:
  (i)  0 < x_k <= 1 (Cauchy-Schwarz, R^_k >= 1), f increasing with f(0) = 0, so 0 <= f(x_k) <= f(1);
  (ii) B_whole(nucleus) = Sum_Y M(Y) - M(W) <= (A-1) w_0 f(1) [V only] + Sum_{k>=1} w_k Sum_Y f(x_k(Y)),
       because f(x_k(W)) >= 0. This holds for ANY whole word W (any coupler: T1, T2, ...).
Hence, with the nucleon values exact to colour K_N and the tail bounded by f(1) T(K) (T(K) = Sum_{k>K} w_k):
  U(nucleus) = (A-1) f(1) + Sum_{k=1..K_N} w_k Sum_Y f(x_k(Y)) + A f(1) T(K_N)
  L(2H)      = f(1) + Sum_{k=1..K_D} w_k [f(x_k(p)) + f(x_k(n)) - f(x_k(pn))] - f(1) T(K_D)
and  B_whole(nucleus)/B(2H) <= U/L  at every truncation K >= max(K_N, K_D) and at K = infinity, provided L > 0.
(For a truncation K, the same U and L bound B_K: partial sums of nonnegative tails.)

The coloured traces are F7's fusion engine (PR #10545, computations/mtower_fusion_engine.py, arb balls), checked here
against F10's unframed k = 1 values. pn is F10j(c)'s pair word: W_p (x) W_n with the R33^2 coupler.

Run from the repository root, with F7's engine in F7_DIR:
    python3 computations/probes/mtower/f3d_ratio_bound_probe.py F7_DIR K_N K_D
"""
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
F7_DIR = sys.argv[1]
K_N = int(sys.argv[2]) if len(sys.argv) > 2 else 8
K_D = int(sys.argv[3]) if len(sys.argv) > 3 else 4
sys.argv = sys.argv[:1] + ["1"]  # the F6b engine reads KMAX from argv[1]
sys.path.insert(0, str(Path(__file__).resolve().parents[3] / "computations" / "substrate"))  # registry
from codata_constants import (AME_B_DEUTERON_MEV_VALIDATION, AME_B_TRITIUM_MEV_VALIDATION,  # noqa: E402
                              AME_B_HE3_MEV_VALIDATION, AME_B_HE4_MEV_VALIDATION)
import f2c_gg_bond_links_probe as F2C  # noqa: E402

mp = F2C.mp
mp.mp.dps = 90
sys.path.insert(0, F7_DIR)
import mtower_fusion_engine as E  # noqa: E402
from flint import arb  # noqa: E402

X, q, h = F2C.X, F2C.q, F2C.h
SIG = F2C.SIG
AME = {"2H": AME_B_DEUTERON_MEV_VALIDATION, "3H": AME_B_TRITIUM_MEV_VALIDATION, "3He": AME_B_HE3_MEV_VALIDATION, "4He": AME_B_HE4_MEV_VALIDATION}  # registry, AME2020


def R33(a=0):
    w = []
    for t in range(3):
        w += [SIG(a + 2 + t), SIG(a + 1 + t), SIG(a + t)]
    return w


def br(m):
    return (q ** m - q ** -m) / h


def f(x):
    tot, t, step = mp.mpf(0), x / q, q ** -2
    while True:
        term = mp.log1p(t)
        tot += term
        if term < mp.mpf(10) ** -95:
            return h * tot
        t *= step


def conv(w):
    out = []
    for c, d, g in X.shift(w)[0]:
        assert abs(c - 1) < mp.mpf(10) ** -60
        out.append((1, arb(mp.nstr(d, 90)), g))
    return out


def to_mp(a):
    return mp.mpf(a.mid().str(95, radius=False))


def rhats(word, K, label, t0):
    n = X.strands(X.shift(word)[0])
    cw, cdw = conv(word), conv(X.dag(word) + word)
    H = E.Q() - 1 / E.Q()
    out, rad = [], mp.mpf(0)
    for k in range(1, K + 1):
        a = E.J_hecke(cw, k, n, H)
        b = E.J_hecke(cdw, k, n, H)
        rad = max(rad, to_mp(a.rad()) / abs(to_mp(a)), to_mp(b.rad()) / abs(to_mp(b)))
        out.append(br(k + 1) ** n * to_mp(b) / to_mp(a) ** 2)
        print(f"    {label} (n={n}) k={k}: R^ = {mp.nstr(out[-1], 15)}   [{time.time() - t0:.0f}s]", flush=True)
    return out, rad


def main():
    t0 = time.time()
    E.set_q(mp.nstr(q, 90))
    w = lambda k: br(k + 1) / br(2) ** k
    T = lambda K: br(2) ** 2 - mp.fsum(w(k) for k in range(K + 1))
    f1 = f(mp.mpf(1))
    print(f"q0 = {mp.nstr(q, 25)}  work dps 90  K_N = {K_N}  K_D = {K_D}  f(1) = {mp.nstr(f1, 20)}")
    print(f"  T(K_N) = {mp.nstr(T(K_N), 15)}  T(K_D) = {mp.nstr(T(K_D), 15)}  (Sum_k w_k = [2]^2 = {mp.nstr(br(2) ** 2, 15)})")
    Rp, rp = rhats(F2C.WP, K_N, "p", t0)
    Rn, rn = rhats(F2C.WN, K_N, "n", t0)
    pn = F2C.WP + F2C.shifted(F2C.WN, 3) + R33(0) + R33(0)
    Rpn, rpn = rhats(pn, K_D, "pn.R33^2", t0)
    print(f"  check vs F10 (k = 1): R^(p) = {mp.nstr(Rp[0], 12)} (4.03908097872)  R^(n) = {mp.nstr(Rn[0], 12)} (5.44906329653)"
          f"  R^(pn) = {mp.nstr(Rpn[0], 12)} (16.4077361765)")
    print(f"  max relative arb radius: {mp.nstr(max(rp, rn, rpn), 3)}")
    fp = [f(1 / r) for r in Rp]
    fn = [f(1 / r) for r in Rn]
    fpn = [f(1 / r) for r in Rpn]
    SN = {"p": mp.fsum(w(k + 1) * fp[k] for k in range(K_N)), "n": mp.fsum(w(k + 1) * fn[k] for k in range(K_N))}
    bracket = mp.fsum(w(k + 1) * (fp[k] + fn[k] - fpn[k]) for k in range(K_D))
    print(f"  Sum_(k<=K_N) w_k f(x_k): p {mp.nstr(SN['p'], 15)}  n {mp.nstr(SN['n'], 15)}")
    print(f"  2H bracket Sum_(k<=K_D) w_k [f(x_p)+f(x_n)-f(x_pn)] = {mp.nstr(bracket, 15)}  (k = 1 part {mp.nstr(fp[0] + fn[0] - fpn[0], 15)})")
    print(f"  per-k 2H bracket: " + ", ".join(mp.nstr(fp[k] + fn[k] - fpn[k], 8) for k in range(K_D)))
    nuclei = {"3H": "pnn", "3He": "ppn", "4He": "pnpn"}
    for var, vac in (("V (k = 0 vacuum kept, F10j(c) 'whole')", 1), ("N (k >= 1, F10j(c) 'whole k>=1')", 0)):
        L = vac * f1 + bracket - f1 * T(K_D)
        print(f"\n  variant {var}:  L(2H) = {mp.nstr(L, 12)}")
        for nm, s in nuclei.items():
            A = len(s)
            U = vac * (A - 1) * f1 + mp.fsum(SN[Y] for Y in s) + A * f1 * T(K_N)
            tgt = AME[nm] / AME["2H"]
            if L > 0:
                r = U / L
                verdict = "FAILS factor-2 (decided)" if r < tgt / 2 else "undecided"
                print(f"    {nm}: U = {mp.nstr(U, 12)}  ratio {nm}/2H <= {mp.nstr(r, 8)}   AME {mp.nstr(tgt, 6)}  (factor-2 floor {mp.nstr(tgt / 2, 6)})  -> {verdict}")
            else:
                print(f"    {nm}: U = {mp.nstr(U, 12)}  L <= 0: no bound (undecided)")
    print(f"\n  [{time.time() - t0:.0f}s]")


if __name__ == "__main__":
    main()

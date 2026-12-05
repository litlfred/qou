"""M5 (bean qou-jkyz): is the centre chart R^Z_k invariant under Markov stabilisation W -> W s_n^(+-1)?

The herm chart picks up a universal factor c+ / c- per stabilisation (F10k/F10l, Lean stab_factor_plus/minus).
The centre chart R^Z_k = [k+1]^n Sum_J [J+1] t_J^2/d_J / J_k(W)^2 is conjugation invariant (CentreAveraging.lean).
This probe evaluates it on W and on W s_n^(+-1) (n -> n+1) at q0 for k = 1..K and prints the ratio.
Run from the repository root:  python3 computations/probes/mtower/m5_centre_stab_probe.py [K]
"""
import sys
from pathlib import Path
K = int(sys.argv[1]) if len(sys.argv) > 1 and __name__ == "__main__" else 3
sys.argv = ["x"]
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE)); sys.path.insert(0, str(HERE.parents[1]))
import f10j_rhat_probe as RH  # noqa: E402
import mtower_fusion_engine as E  # noqa: E402
from flint import arb  # noqa: E402
mp, C, F2C, X = RH.mp, RH.C, RH.F2C, RH.F2C.X
q = RH.q
E.set_q(mp.nstr(q, 90)); H = E.Q() - 1 / E.Q()
SIG, SINV = C.SIG, C.SINV
conv = lambda w: [(1, arb(mp.nstr(d, 80)), g) for c, d, g in X.shift(w)[0]]
tomp = lambda a: mp.mpf(a.mid().str(60, radius=False))
cp = (q**2 + 1) * (q**4 + 1) / q**6


def rz(word, n, k):
    j, num = E.centre_fidelity(conv(word), k, n, H)
    return tomp(E.qint(k + 1) ** n * num / (j * j))


def main():
    WORDS = {"s0^2 (Hopf, meson)": ([SIG(0), SIG(0)], 2), "s0 s1 s0 (electron)": ([SIG(0), SIG(1), SIG(0)], 3),
             "s0^3 (trefoil)": ([SIG(0)] * 3, 2), "G cell": (F2C.WG, 3)}
    print(f"q0 = {mp.nstr(q, 20)};  herm universal factor c+ = {mp.nstr(cp, 12)}")
    for name, (w, n) in WORDS.items():
        for k in range(1, K + 1):
            r0 = rz(w, n, k)
            rp = rz(w + [SIG(n - 1)], n + 1, k)
            rm = rz(w + [SINV(n - 1)], n + 1, k)
            print(f"{name:22s} k={k}  R^Z={mp.nstr(r0, 12):>16s}  stab+/R={mp.nstr(rp / r0, 12):>16s}  stab-/R={mp.nstr(rm / r0, 12):>16s}")


if __name__ == "__main__":
    main()

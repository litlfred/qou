"""M3 (Dec 4 2026): the nucleon colour tower M = sum_k f(1/r_k), r_k = J^fr_k / J^fr_(k-1), to K = KMAX
with the fusion engine, at two working precisions (the difference bounds the round-off).
f(x) = -Li_2^q(-x) = sum_n (-1)^(n+1) x^n / (n [n]_q); for 0 <= x <= 1 the series alternates with
decreasing terms, so 0 <= f(x) <= x (used for the tail cut).
Result (tower_tail.out.txt, K = 40, dps 150 vs 250 agree): S_40(p) = 0.42633861292809408241228..., S_40(n) = 0.70800715517172258766345...;
(1/r_{k+1})/(1/r_k) rises to q0^-14 = 0.2320575 from below for k >= 7 (both nucleons; 14 = the shared
bottom-degree Newton slope of nucleon_slopes_and_framing_invariant_spans); 1 ppQ of S is reached at K ~ 25.
From k ~ 14 on J_k(p) and J_k(n) agree to 10+ digits: the high colours see only the shared extreme state.
Run from the repository root:  python3 computations/probes/mtower/m3_fusion/tower_tail.py [KMAX]
"""
import sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent)); sys.path.insert(0, str(HERE))
import mpmath as mp  # noqa: E402
from fusion_engine import Fusion  # noqa: E402

Q0 = "1.109978582751380807591669"   # f6b probes' q0 (X.q), first 25 digits; enough for the tail study
KMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 30
# sign-weighted lifts of the nucleon words (f6b_colored_trace_probe.lift; weights 1/4 each, q-independent)
P_WORDS = None


def words(Z, N):
    import f3_presentation_invariance_probe as F
    import f6b_colored_trace_probe as C
    t = C.lift(F.M.atom_braid_word_3A(Z, N, q=F.X.q))
    return [(mp.mpf(1) / 4, w) for _, w in t]


def f(x, q):
    s = mp.mpf(0); n = 1; xn = x
    while True:
        qn = (q ** n - q ** (-n)) / (q - 1 / q)
        t = xn / (n * qn)
        if abs(t) < mp.mpf(10) ** (-mp.mp.dps - 5):
            return s
        s += t if n % 2 else -t
        n += 1; xn *= x


def tower(dps, W):
    with mp.workdps(dps):
        q = mp.mpf(Q0); E = Fusion(q)
        J = [mp.mpf(1)] + [mp.fsum(c * E.Jfr(w, k) for c, w in W) for k in range(1, KMAX + 1)]
        r = [None] + [J[k] / J[k - 1] for k in range(1, KMAX + 1)]
        terms = [None] + [f(1 / r[k], q) for k in range(1, KMAX + 1)]
        return J, r, terms


if __name__ == "__main__":
    for nm, Z, N in (("p", 1, 0), ("n", 0, 1)):
        W = words(Z, N)
        Ja, ra, ta = tower(150, W)
        Jb, rb, tb = tower(250, W)
        print(f"== {nm}: k, J^fr_k, r_k, 1/r_k ratio to previous, term f(1/r_k), partial sum S_k, |S(150)-S(250)|")
        S = mp.mpf(0); Sb = mp.mpf(0)
        for k in range(1, KMAX + 1):
            S += ta[k]; Sb += tb[k]
            rat = (ra[k - 1] / ra[k]) if k > 1 else mp.mpf(0)
            print(f"  {k:>2} {mp.nstr(Ja[k], 12):>22} {mp.nstr(ra[k], 12):>20} {mp.nstr(rat, 8):>12} "
                  f"{mp.nstr(ta[k], 8):>16} {mp.nstr(S, 25):>30} {mp.nstr(abs(S - Sb), 3):>10}")

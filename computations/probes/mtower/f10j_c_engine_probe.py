"""Front F10j(c), K >= 2 slice: 2H (6 strands) to K = 3 with F7's multiplicity-space engine.

Engine: computations/mtower_fusion_engine.py (F7, branch claude/mtower-production-colour-fidelity @ b24c609bd;
validated against F6b to 1e-70 for k <= 3). Its cost is ~ L * Sum_J dim(M_J)^3. For n = 6: 980 / 1.4e5 / 5.4e6 for
k = 1 / 2 / 3, so K = 3 is affordable. For n = 9 the cost is 1.1e9 at k = 2 and for n = 12 it is 1.1e13, so 3H/3He/4He stay
at K = 1 (f10j_c_probe). The test is therefore UNDECIDED at this compute, not failed.

R^_k = [k+1]^n J_k(W^+ W)/J_k(W)^2 (F7 convention, J(unknot) = [k+1]); M = Sum_{k=0..K} w_k f(1/R^_k),
w_k = [k+1]/[2]^k, f unsubtracted. For 2H the whole word and the piece-local control coincide (one cable pair; T1 = T2 = R33^2).

Run from the repository root, with F7's engine on the path (computations/ once merged):
    python3 computations/probes/mtower/f10j_c_engine_probe.py
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parents[1]))
import f10j_c_probe as P  # noqa: E402  (units, words, couplers, w, f, Mtower)
import mtower_fusion_engine as E  # noqa: E402  (F7)
from flint import arb  # noqa: E402

mp, C, F2C = P.mp, P.C, P.F2C
X = F2C.X
q, h, qi, shifted, f, w = P.q, P.h, P.qi, P.shifted, P.f, P.w
KMAX = 3


def e(v, d=12):
    return mp.nstr(v, d)


E.set_q(mp.nstr(q, 90))
H = E.Q() - 1 / E.Q()


def conv(word):
    out = []
    for c, d, g in X.shift(word)[0]:
        assert abs(c - 1) < mp.mpf(10) ** -60
        out.append((1, arb(mp.nstr(d, 80)), g))
    return out


def to_mp(a):
    return mp.mpf(a.mid().str(70, radius=False))


def rhat_k(word, n, k):
    W = conv(word)
    WW = conv(X.dag(word) + word)
    J1 = E.J_hecke(W, k, n, H)
    J2 = E.J_hecke(WW, k, n, H)
    R = (E.qint(k + 1) ** n) * J2 / (J1 * J1)
    return to_mp(R), R.rad()


def main():
    print(f"q0 = {e(q, 25)}  KMAX = {KMAX}")
    Wp, Wn = F2C.WP, F2C.WN
    R = {}
    for nm, wd, n in (("p", Wp, 3), ("n", Wn, 3), ("pn.R33^2", Wp + shifted(Wn, 3) + C.R33(0) + C.R33(0), 6)):
        R[nm] = []
        for k in range(1, KMAX + 1):
            r, rad = rhat_k(wd, n, k)
            R[nm].append(r)
            print(f"  {nm} k = {k}: R^_k = {e(r, 20)}  (arb radius {rad})", flush=True)
    tail = qi(2) ** 2 - mp.fsum(w(k) for k in range(KMAX + 1))
    for K in range(1, KMAX + 1):
        Mp, Mn, Mb = (P.Mtower(R[x][:K]) for x in ("p", "n", "pn.R33^2"))
        B = Mp + Mn - Mb
        vac = w(0) * f(mp.mpf(1))
        tK = qi(2) ** 2 - mp.fsum(w(k) for k in range(K + 1))
        print(f"  2H K = {K}: B = {e(B)}  (k>=1 part {e(B - vac)}; vacuum w0 f(1) = {e(vac)})  remainder bound +-{e(3 * tK, 4)}"
              f"  MeV x Q_beta {e(B * P.QB, 6)} [E0 {e(B * P.E0, 5)}, me {e(B * P.ME, 5)}]")
    print(f"  tail mass after K = {KMAX}: {e(tail, 6)}")


if __name__ == "__main__":
    main()

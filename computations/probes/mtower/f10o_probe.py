"""Front F10o (epic qou-mfx2): the free neutron in the ruled tower mass D (register: briefs/f10o_free_neutron_register.md,
committed before this file).

D(W) = Sum_k tau(P_k) (f(1) - f(x_k)), x_k = 1/R^_k(W), R^_k = [k+1]^n J_k(W^dag W)/J_k(W)^2 (def's unframed J; dag = word
reversal, the production convention), tau(P_k) = [k+1]/[2]^k, f(x) = h Sum_m ln(1 + x q^-(2m+1)).
J_k from F7's engine computations/mtower_fusion_engine.py (branch claude/mtower-production-colour-fidelity @ b24c609bd,
PR #10545; arb balls, no float64). Put that file on PYTHONPATH (or in computations/) to run:
    python3 computations/probes/mtower/f10o_probe.py
"""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parents[1]))
import f2c_gg_bond_links_probe as F2C  # noqa: E402  (q0, nucleon words)
import mtower_fusion_engine as E  # noqa: E402  (F7)
from flint import arb  # noqa: E402

from _precision import set_compute_dps  # noqa: E402
mp = F2C.mp
set_compute_dps(max(60, mp.mp.dps))
Q0 = F2C.q
KMAX = 3
from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
ME = +_CODATA_M_E          # CODATA 2022, MeV (CAL-1)
DNP = mp.mpf("1.29333251")            # m_n - m_p, CODATA 2022, MeV (comparison only)
QB = DNP - ME                         # Q_beta(n) (comparison only; CAL-2 proxy)


def e(v, d=12):
    return mp.nstr(v, d)


def lam_pattern(word, h0):
    """lambda in {0, 1, 1/2} of each letter s_g - lambda h (exact rationals, recovered from the q0 word)."""
    out = []
    for c, d, g in word:
        assert c == 1
        r = -mp.mpf(d) / h0
        lamb = min((mp.mpf(0), mp.mpf(1), mp.mpf(1) / 2), key=lambda t: abs(t - r))
        assert abs(lamb - r) < mp.mpf(10) ** -40, r
        out.append((lamb, g))
    return out


H0 = Q0 - 1 / Q0
PAT = {"p": lam_pattern(F2C.WP, H0), "n": lam_pattern(F2C.WN, H0),
       "e": [(mp.mpf(0), 0), (mp.mpf(0), 1), (mp.mpf(0), 0)]}      # electron sigma0 sigma1 sigma0 in B_3


def to_mp(a):
    return mp.mpf(a.mid().str(70, radius=False))


def rhat(pat, k, q):
    E.set_q(mp.nstr(q, 80))
    Hq = E.Q() - 1 / E.Q()
    h = q - 1 / q
    word = [(1, arb(mp.nstr(-lamb * h, 80)), g) for lamb, g in pat]
    n = max(g for _, g in pat) + 2
    J1 = E.J_hecke(word, k, n, Hq)
    J2 = E.J_hecke(list(reversed(word)) + word, k, n, Hq)
    R = E.qint(k + 1) ** n * J2 / (J1 * J1)
    return to_mp(R), R.rad()


def fq(x, q):
    """h * sum_{m>=0} log(1 + x q^{-(2m+1)}) via exact head + alternating rearranged tail.

    Split at M where r = x q^{-(2M+1)} <= 1/4; the tail equals the alternating series
    sum_{k>=1} (-1)^{k-1} r^k / (k (1 - q^{-2k})), whose Leibniz remainder after K terms
    is bounded by r^{K+1} / ((K + 1) (1 - q^{-2(K+1)})).
    """
    h = q - 1 / q
    qi = 1 / q
    p = qi * qi
    if x == 0:
        return mp.mpf(0)
    tol = mp.mpf(10) ** (-(mp.mp.dps + 5)) / max(h, mp.mpf(1))
    M = 0
    r = x * qi
    while r > mp.mpf(1) / 4:
        M += 1
        r *= p
    head = mp.mpf(0)
    t = x * qi
    for _ in range(M):
        head += mp.log(1 + t)
        t *= p
    tail_sum = mp.mpf(0)
    rk = r
    pk = p
    k = 1
    sgn = 1
    while True:
        tail_sum += sgn * (rk / (k * (1 - pk)))
        rk *= r
        pk *= p
        k += 1
        sgn = -sgn
        if rk / (k * (1 - pk)) < tol:
            break
    return h * (head + tail_sum)


def qi(m, q):
    return (q ** m - q ** -m) / (q - 1 / q)


def tau(k, q):
    return qi(k + 1, q) / qi(2, q) ** k


def D_partial_sum(Rs, q):
    f1 = fq(mp.mpf(1), q)
    return mp.fsum(tau(k, q) * (f1 - fq(1 / r, q)) for k, r in enumerate(Rs, start=1))


def tail(K, q):
    return qi(2, q) ** 2 - mp.fsum(tau(k, q) for k in range(K + 1))


def run_q(q, K, label):
    R = {w: [rhat(PAT[w], k, q)[0] for k in range(1, K + 1)] for w in PAT}
    f1 = fq(mp.mpf(1), q)
    out = []
    for KK in range(1, K + 1):
        D = {w: D_partial_sum(R[w][:KK], q) for w in PAT}
        rem = f1 * tail(KK, q)
        dnp = D["n"] - D["p"]
        out.append((KK, D, dnp, rem))
    print(f"\n== {label}: q = {e(q, 20)}  h = {e(q - 1 / q, 12)}  f(1) = {e(f1)}  [2]^2 = {e(qi(2, q) ** 2)}")
    for w in PAT:
        print(f"  R^_k({w}) k=1..{K}: " + "  ".join(e(r, 14) for r in R[w]))
    for KK, D, dnp, rem in out:
        rho = dnp / D["e"]
        print(f"  K = {KK}: D(p) = {e(D['p'])}  D(n) = {e(D['n'])}  D(e) = {e(D['e'])}  Delta_D = {e(dnp)}"
              f"  (+- {e(rem, 4)} per word)  rho_np = Delta_D/D(e) = {e(rho, 10)}")
    return R, out


def main():
    print(f"q0 = {e(Q0, 25)}  dps = {mp.mp.dps}")
    print(f"  f check: fq(1/2, q0) = {e(fq(mp.mpf(1) / 2, Q0), 20)}  production tower_term_li2q(1/2) = "
          f"{e(F2C.M.tower_term_li2q(mp.mpf(1) / 2), 20)}")
    R0, out0 = run_q(Q0, KMAX, "q0 (proton pin)")
    print(f"  engine check k = 1 vs F7/TL: R^(p) = {e(R0['p'][0], 12)} (4.03908097872), R^(n) = {e(R0['n'][0], 12)} (5.44906329653)")

    print("\n== H1 sign: R^_k(n) > R^_k(p) at each k  (f increasing => D(n) > D(p) termwise) ==")
    for k in range(1, KMAX + 1):
        print(f"  k = {k}: R^(n) - R^(p) = {e(R0['n'][k - 1] - R0['p'][k - 1], 10)}")

    print("\n== H2 unit-free ratio rho_np = Delta_D / D(e) vs (m_n-m_p)/m_e and Q_beta/m_e ==")
    print(f"  targets: (m_n - m_p)/m_e = {e(DNP / ME, 10)}   Q_beta/m_e = {e(QB / ME, 10)}")
    for KK, D, dnp, rem in out0:
        lo_n, hi_n = dnp - rem, dnp + rem
        lo_d, hi_d = D["e"], D["e"] + rem
        print(f"  K = {KK}: rho_np = {e(dnp / D['e'], 10)}   rigorous range [{e(lo_n / hi_d, 6)}, {e(hi_n / lo_d, 6)}]")

    print("\n== H3 MeV diagnostic (unscored units; Q_beta(n) NOT used as a unit) ==")
    E0 = ME / (Q0 * (Q0 - 1))
    for KK, D, dnp, rem in out0:
        print(f"  K = {KK}: Delta_D x E0 = {e(dnp * E0, 8)} MeV   Delta_D x m_e = {e(dnp * ME, 8)} MeV"
              f"   (CODATA m_n - m_p {e(DNP, 9)}, Q_beta {e(QB, 9)})")

    print("\n== H4 q -> 1 (K = 1, 2) ==")
    for qq in (mp.mpf("1.05"), mp.mpf("1.01"), mp.mpf("1.001")):
        run_q(qq, 2, "H4")


if __name__ == "__main__":
    main()

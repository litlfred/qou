"""F12c: is the colour measure Sum_k tau(P_k)(.) forced (O2), and is the MeV multiplier derived (O7)?

Pre-registered in f12c_preregistration.md. Exact arithmetic for O2 (sympy over Q(q)); mpmath at the
proton q0 for O7 (no float64). No fitting; CODATA enters only as the value already used by production.

Run from the repository root:
    python3 computations/probes/mtower/f12c_colour_measure_probe.py
"""
import sympy as sp
import mpmath as mp
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[3] / "computations" / "substrate"))  # registry
from q_parameter import Q_MP  # noqa: E402  (proton pin, 71 digits)

q = sp.symbols("q", positive=True)


def br(n):
    """Balanced q-integer [n] = (q^n - q^-n)/(q - q^-1), as a Laurent polynomial."""
    return sp.expand(sp.cancel((q ** n - q ** (-n)) / (q - 1 / q)))


D = br(2)  # delta = [2]


def tauP(k):
    return br(k + 1) / D ** k


def ballot(n, k):
    """Number of Bratteli paths 0 -> k of length n on N (reflecting wall at 0)."""
    if (n - k) % 2 or k > n or k < 0:
        return 0
    return sp.binomial(n, (n - k) // 2) - sp.binomial(n, (n - k) // 2 - 1)


def z(e):
    return sp.simplify(sp.cancel(e)) == 0


ok = 0
fail = 0


def check(name, cond):
    global ok, fail
    print(("  PASS " if cond else "  FAIL ") + name)
    ok += cond
    fail += (not cond)


print("== O2 T1: level-n decomposition of tau, weights b(n,k)[k+1]/[2]^n vs tau(P_k) ==")
for n in range(1, 7):
    ws = {k: ballot(n, k) * br(k + 1) / D ** n for k in range(n % 2, n + 1, 2)}
    check(f"n={n}: sector weights sum to 1", z(sum(ws.values()) - 1))
    for k, w in ws.items():
        same = z(w - tauP(k))
        print(f"     k={k}: weight = {sp.factor(w)}   equals tau(P_k)? {same}")
check("T1 identity tau|TL_2 = Sum_k tau(P_k) e_k REFUTED (k=0 weight 1/[2]^2 != tau(P_0) = 1)",
      not z(ballot(2, 0) * br(1) / D ** 2 - tauP(0)))

print("\n== O2 T3: the path measure tau induces (Doob transform of the walk on N) ==")
up = lambda k: br(k + 2) / (D * br(k + 1))
dn = lambda k: br(k) / (D * br(k + 1))
check("transitions sum to 1: [k+2] + [k] = [2][k+1] (k = 0..8)", all(z(up(k) + dn(k) - 1) for k in range(9)))
check("k = 0 goes up with probability 1", z(up(0) - 1))
check("P(path stays one-row through level k) = prod up = tau(P_k), k = 0..8",
      all(z(sp.prod([up(j) for j in range(k)]) - tauP(k)) for k in range(9)))
PN = lambda m: tauP(m) - tauP(m + 1)  # P(first down step after exactly m up steps)
check("P(N = m) = [m]/[2]^(m+1), m = 1..8", all(z(PN(m) - br(m) / D ** (m + 1)) for m in range(1, 9)))
check("T weight [k+1]/[2]^(k+2) = P(N = k+1) = tau(P_k)/[2]^2, k = 0..8",
      all(z(PN(k + 1) - br(k + 1) / D ** (k + 2)) and z(tauP(k) / D ** 2 - PN(k + 1)) for k in range(9)))
t = sp.symbols("t")
gen = sp.summation  # generating function, exact: Sum_k [k+1] t^k = 1/(1 - [2] t + t^2)
G = 1 / (1 - D * t + t ** 2)
ser = sp.series(G, t, 0, 7).removeO()
check("generating function Sum_k [k+1] t^k = 1/(1 - [2]t + t^2) (to t^6)",
      all(z(ser.coeff(t, k) - br(k + 1)) for k in range(7)))
check("Sum_k tau(P_k) = G(1/[2]) = [2]^2", z(G.subs(t, 1 / D) - D ** 2))
check("E[N] = Sum_(k>=1) tau(P_k) = [2]^2 - 1 = [3]", z(D ** 2 - 1 - br(3)))

print("\n== O2 T2 numeric: law of large numbers of the walk, k_n/n -> (q - q^-1)/(q + q^-1) ==")
with mp.workdps(max(40, mp.mp.dps)):
    q0 = +Q_MP  # proton pin (registry)
    drift_lim = (q0 - 1 / q0) / (q0 + 1 / q0)
    for kk in (10, 100, 1000):
        pu = (q0 ** (kk + 2) - q0 ** -(kk + 2)) / ((q0 + 1 / q0) * (q0 ** (kk + 1) - q0 ** -(kk + 1)))
        print(f"  drift at k={kk}: p_up - p_down = {mp.nstr(2 * pu - 1, 15)}   limit {mp.nstr(drift_lim, 15)}")
    print("  The walk is transient with deterministic speed: the boundary point of tau is a single point,")
    print("  so tau carries no nontrivial measure on colour sectors at infinity (cf. extremality, T2).")

    print("\n== O7: the binding multiplier E_0 = Q_beta(n) against derived MeV scales, at proton q0 ==")
    from qou_substrate.constants import M_E_MEV_STR  # noqa: E402
    from pyhecke.constants import Q_BETA_N_MEV  # noqa: E402
    me = mp.mpf(M_E_MEV_STR)
    Qb = mp.mpf(str(Q_BETA_N_MEV))
    h = q0 - 1 / q0
    E0d = me / (q0 * (q0 - 1))
    dnet = abs(h * (h - 2) / 2)
    formA = me * abs(q0 ** 2 - 2 * q0 - 1) * (q0 + 1) / (2 * q0 ** 3)
    qs = sp.symbols("qs", positive=True)
    hs = qs - 1 / qs
    check("exact: Form A = |h(h-2)/2| * m_e/(q(q-1))",
          z((qs ** 2 - 2 * qs - 1) * (qs + 1) / (2 * qs ** 3) - (hs * (hs - 2) / 2) / (qs * (qs - 1))))
    check("exact: qdim M(-1) = Sum_j q^-(2j+1) = q^-1/(1 - q^-2) = 1/h  (geometric series, q > 1)",
          z((1 / qs) / (1 - qs ** -2) - 1 / hs))
    print(f"  |Delta(net)| = |h(h-2)/2| at q0 = {mp.nstr(dnet, 12)};  Q_beta/E_0^der = {mp.nstr(Qb / E0d, 12)}")
    rows = [("m_e (CAL-1 unit)", me), ("derived E_0 = m_e/(q(q-1))", E0d),
            ("Form A = |h(h-2)/2| E_0^der (retired z=1 cell)", formA),
            ("z_D-ruled cell (AGENTS, 2026-09-08)", mp.mpf("0.4447004")),
            ("m_e * h", me * h)]
    print(f"  Q_beta(n) used by binding_3A_tower = {mp.nstr(Qb, 12)} MeV (pyhecke.constants.Q_BETA_N_MEV)")
    for nm, v in rows:
        print(f"  {nm:48s} {mp.nstr(v, 12):>16} MeV   Q_beta/value = {mp.nstr(Qb / v, 10)}")
    print(f"\n  PASS {ok}  FAIL {fail}")

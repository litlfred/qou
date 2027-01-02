"""M_tower front F1 (epic qou-mtwr, PR #10489): q-base product, Jensen split, vacuum, shapes.

Owner ruling 2026-11-30 (card "F1/G3 Jensen split"): report f(|lambda|) and f(lambda) side by side.

Items (brief computations/probes/mtower/briefs/f1_qbase_jensen_vacuum.md):

P1(a)  -Li_2^q(-x) = h * sum_{m>=0} ln(1 + x q^{-1-2m}),  h = q - 1/q, checked three ways:
       the defining series sum_n (-1)^{n+1} x^n/(n [n]_q) (only where it converges, x < q),
       an independent product evaluation here, and the production `tower_term_li2q`.
       Coefficient form: 1/(n [n]_q) = (h/n) sum_m q^{-(1+2m) n}, checked exactly in sympy.
G3     Jensen split of the single-slot term. Each slot word W_i = alpha_i s_i + beta_i
       = lam_+ P_+ + lam_- P_-, lam_+ = alpha q + beta, lam_- = beta - alpha/q, and by the Markov
       property tr_M(P_+) = t_+ = (z + 1/q)/(q + 1/q), t_- = 1 - t_+ for EVERY slot. So
         code:   f(|V_i|),  V_i = t_+ lam_+ + t_- lam_-   (= z alpha + beta)
         split:  t_+ f(lam_+) + t_- f(lam_-)   [abs: f(|lam|);  fc: f(lam), functional calculus]
       Pair terms z^2 f(|V_i V_j|) are left as in the code (adjacent W_i, W_j do not commute,
       so their spectral split is not two-point; that is front F2's object).
A1     Vacuum: an identity slot carries f(1) = -Li_2^q(-1) != 0. Tower per nucleon raw and with
       g = f - f(1) in every slot and pair term; Ursell-connected pair u_ij = g(V_iV_j) - g(V_i) - g(V_j)
       (vanishes whenever one slot is the identity). Attribution of the ~1e7/A column of
       probes/local_hamiltonian/exact_atom_trace.out.txt (historical Phi_q, clip 0.98 q).
A2     p_- = tau(W^dag P_- W)/tau(W^dag W) on the two slots of (s_0 s_1^{-1})^k, k = 1..3, in H_3,
       exactly in sympy as a rational function of q, versus ideal-tetrahedron shape data.

No float64 in reported numbers: mpmath at COMPUTE_DPS, sympy exact. No fitting.
Run from the repository root:
    python3 computations/probes/mtower/f1_qbase_jensen_vacuum_probe.py
"""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import sys
from functools import lru_cache
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "computations"))
sys.path.insert(0, str(ROOT / "computations" / "substrate"))
sys.path.insert(0, str(ROOT / "computations" / "probes" / "local_hamiltonian"))
from _precision import set_compute_dps, COMPUTE_DPS  # noqa: E402

set_compute_dps()
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from q_parameter import Q_MP  # noqa: E402
from closed_form_tau_M import markov_z  # noqa: E402
import mass_at_3A_proper as M  # noqa: E402
import exact_atom_trace as X  # noqa: E402  (reuses its Ocneanu trace; its module q is Q_MP)
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[3] / "tools" / "qou-substrate" / "python"))
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)

mp.mp.dps = COMPUTE_DPS
q = Q_MP
qi = 1 / q
h = q - qi
z = markov_z(q)
tp = (z + qi) / (q + qi)
tm = 1 - tp
E0 = mp.mpf(str(M.E_0_CALIBRATION_MEV))  # CAL constant, used only to label a MeV column
EPS = mp.mpf(10) ** (-(COMPUTE_DPS - 5))


def s(x, n=12):
    return mp.nstr(x, n)


# ---------------------------------------------------------------- f and its three evaluations

@lru_cache(maxsize=None)
def f_prod(x):
    """h * sum_m ln(1 + x q^{-1-2m}) for real x; complex (principal log) past the first pole x < -q."""
    tot = mp.mpf(0)
    w = qi
    while True:
        t = mp.log(1 + x * w) if (1 + x * w) > 0 else mp.log(mp.mpc(1 + x * w))
        tot += t
        if abs(t) < EPS:
            break
        w *= qi * qi
    return h * tot


def f_series(x, nmax=200000):
    """-Li_2^q(-x) = sum_n (-1)^{n+1} x^n / (n [n]_q); converges only for |x| < q."""
    if abs(x) >= q:
        return None
    tot, xp, qp, qip = mp.mpf(0), mp.mpf(1), mp.mpf(1), mp.mpf(1)
    for n in range(1, nmax):
        xp *= -x
        qp *= q
        qip *= qi
        t = -xp / (n * (qp - qip) / h)
        tot += t
        if abs(t) < EPS:
            return tot
    raise RuntimeError("series not converged")


f = f_prod
F1 = f(mp.mpf(1))


# ---------------------------------------------------------------- slots

def slots(Z, N, inter=True):
    word = M.atom_braid_word_3A(Z, N, q=q, include_inter=inter)
    n = 3 * (Z + N) - 1
    out = [(mp.mpf(0), mp.mpf(1)) for _ in range(n)]
    for c, d, g in word:
        a, b = out[g]
        c, d = mp.mpf(c), mp.mpf(d)
        out[g] = (a * c * h + a * d + b * c, a * c + b * d)
    return out


def tower_parts(ab, single="code", g_shift=mp.mpf(0)):
    """Returns (prod, single-sum, pair-sum incl. z^2). single in {code, abs, fc}."""
    V = [z * a + b for a, b in ab]
    prod = abs(mp.fprod(V))
    sg = mp.mpf(0)
    npole = 0
    for a, b in ab:
        lp, lm = a * q + b, b - a * qi
        if single == "code":
            sg += f(abs(z * a + b)) - g_shift
        elif single == "abs":
            sg += tp * f(abs(lp)) + tm * f(abs(lm)) - g_shift
        else:
            npole += (lp <= -q) + (lm <= -q)
            sg += tp * f(lp) + tm * f(lm) - g_shift
    pr = mp.mpf(0)
    n = len(V)
    for i in range(n):
        for j in range(i + 1, n):
            pr += f(abs(V[i] * V[j])) - g_shift
    return prod, sg, z ** 2 * pr, npole, V


NUCLEI = [(_lab, *_nuclide(_lab).zn) for _lab in ("p", "n", "2H", "3H", "3He", "4He", "6Li", "7Li", "8Be", "9Be", "10B", "11B", "12C")]


def main():
    print(f"q0 = {s(q, 20)}  h = {s(h, 20)}  z = q^3/(q^2+1) = {s(z, 20)}  dps = {mp.mp.dps}")
    print(f"t+ = tr_M(P+) = {s(t_p := tp, 20)}   t- = {s(tm, 20)}")
    print()

    # ---------------- P1(a)
    print("== P1(a): -Li_2^q(-x) = h sum_m ln(1 + x q^{-1-2m}) ==")
    q_, n_, m_ = sp.symbols("q n m", positive=True)
    lhs = 1 / (n_ * (q_ ** n_ - q_ ** -n_) / (q_ - 1 / q_))
    geo = (q_ - 1 / q_) / n_ * q_ ** -n_ / (1 - q_ ** (-2 * n_))  # closed sum of the m-series
    print(f"  coefficient identity, sympy simplify(lhs - (h/n) sum_m q^(-(1+2m)n)) = "
          f"{sp.simplify(lhs - geo)}")
    he4 = [z * a + b for a, b in slots(2, 2)]
    xs = [("0.3", mp.mpf(3) / 10), ("1", mp.mpf(1))] + [(f"4He V{i}", abs(v)) for i, v in enumerate(he4)]
    worst = mp.mpf(0)
    for lab, x in xs:
        p_ = f_prod(x)
        sr = f_series(x)
        code = M.tower_term_li2q(x)  # production path (float64 boundary documented there)
        d1 = abs(p_ - sr) if sr is not None else None
        d2 = abs(p_ - code)
        worst = max(worst, d1 or 0)
        print(f"  {lab:>10} x={s(x, 14):>18}  product={s(p_, 20):>24}  "
              f"|prod-series|={s(d1, 3) if d1 is not None else 'series diverges (x>=q)':>10}  "
              f"|prod-code|={s(d2, 3)}")
    print(f"  worst |product - series| where the series converges: {s(worst, 3)}")
    print(f"  f(1) = -Li_2^q(-1) = {s(F1, 25)}  (nonzero vacuum value)")
    print()

    # ---------------- G3 + A1
    print("== G3: Jensen split of the single-slot term (pairs as in code) ==")
    print("  per nucleon; T = |prod V| + sum f(|V_i|) + z^2 sum_{i<j} f(|V_iV_j|) (cross_mode full)")
    print(f"{'nuc':>4} {'A':>2} {'slots':>5} {'lam-<0':>6} {'|lam|>=q':>8} {'dT_abs/A atom':>18} "
          f"{'dT_fc/A atom':>18} {'fc poles':>8} {'dB_abs/A [tower]':>18} {'dB_fc/A [tower]':>18} "
          f"{'dB_abs/A*E0 MeV':>16}")
    rows = {}
    for name, Z, N in NUCLEI:
        A = Z + N
        ab_a = slots(Z, N, True)
        ab_f = slots(Z, N, False)
        res = {}
        for tag, ab in (("atom", ab_a), ("free", ab_f)):
            for mode in ("code", "abs", "fc"):
                pr, sg, pa, npole, V = tower_parts(ab, mode)
                res[(tag, mode)] = (pr + sg + pa, pr, sg, pa, npole, V)
        lamneg = sum(1 for a, b in ab_a if b - a * qi < 0)
        big = sum((abs(a * q + b) >= q) + (abs(b - a * qi) >= q) for a, b in ab_a)
        dTa = (res[("atom", "abs")][0] - res[("atom", "code")][0]) / A
        dTf = (res[("atom", "fc")][0] - res[("atom", "code")][0]) / A
        B = {m: res[("free", m)][0] - res[("atom", m)][0] for m in ("code", "abs", "fc")}
        dBa = (B["abs"] - B["code"]) / A
        dBf = (B["fc"] - B["code"]) / A
        poles = res[("atom", "fc")][4]
        print(f"{name:>4} {A:>2} {len(ab_a):>5} {lamneg:>6} {big:>8} {s(dTa, 10):>18} "
              f"{s(dTf, 10):>18} {poles:>8} {s(dBa, 10):>18} {s(dBf, 10):>18} {s(dBa * E0, 8):>16}")
        rows[name] = (A, res, ab_a, ab_f)
    print()

    # cross-check V = z alpha + beta against the production per_generator_V_hat_3A where it runs
    print("  cross-check V_i(closed form) vs production per_generator_V_hat_3A (jones_wenzl):")
    for name, Z, N in (("p", 1, 0), ("2H", 1, 1)):
        prod_v = M.per_generator_V_hat_3A(Z, N, include_inter=True)
        mine = [z * a + b for a, b in slots(Z, N, True)]
        d = max(abs(mp.mpf(v["full"]) - w) for v, w in zip(prod_v, mine))
        print(f"    {name}: max |V_code - (z alpha + beta)| = {s(d, 3)}  "
              f"(production builds slot sigma at float Q0_PROTON; this is its floor)")
    print()

    print("== A1: vacuum. f(1) per slot and per pair ==")
    print(f"{'nuc':>4} {'T_atom/A raw':>18} {'T_atom/A g=f-f(1)':>20} {'vac share/A':>14} "
          f"{'B/A raw':>16} {'B/A g':>16} {'z^2 sum u_ij /A atom':>22} {'same, free':>16}")
    for name, Z, N in NUCLEI:
        A, res, ab_a, ab_f = rows[name]
        n = len(ab_a)
        T_raw = res[("atom", "code")][0]
        vac = n * F1 + z ** 2 * (n * (n - 1) // 2) * F1
        T_g = T_raw - vac
        B_raw = res[("free", "code")][0] - T_raw
        # B with g: the vacuum counts are equal in atom and free (same slot count), so B_g == B_raw
        B_g = (res[("free", "code")][0] - vac) - T_g
        urs = []
        for ab in (ab_a, ab_f):
            V = [z * a + b for a, b in ab]
            g = lambda x: f(abs(x)) - F1
            u = mp.fsum(g(V[i] * V[j]) - g(V[i]) - g(V[j])
                        for i in range(n) for j in range(i + 1, n))
            urs.append(z ** 2 * u / A)
        print(f"{name:>4} {s(T_raw / A, 10):>18} {s(T_g / A, 10):>20} {s(vac / A, 8):>14} "
              f"{s(B_raw / A, 10):>16} {s(B_g / A, 10):>16} {s(urs[0], 10):>22} {s(urs[1], 10):>16}")
    print("  vacuum share/A = [(3A-1) + z^2 (3A-1)(3A-2)/2] f(1) / A grows like (9/2) z^2 f(1) A.")
    print("  B is vacuum-blind: atom and free have the same slot count, so B_g == B_raw identically.")
    print()
    print("  Exact regrouping: sum_{i<j} g(V_iV_j) = (n-1) sum_i g(V_i) + sum_{i<j} u_ij, so")
    print("    T_g = |prod V| + [1 + z^2 (n-1)] sum_i g(V_i) + z^2 sum_{i<j} u_ij.")
    print("  The disconnected multiplicity 1 + z^2(n-1), n = 3A-1, grows with A. Per-nucleon split of B/A:")
    print(f"{'nuc':>4} {'1+z^2(n-1)':>12} {'d|prodV|/A':>16} {'mult*d sum g/A':>16} {'z^2 d sum u/A':>16} "
          f"{'B/A (check)':>14} {'B_conn/A (mult->1)':>20}")
    for name, Z, N in NUCLEI:
        A, res, ab_a, ab_f = rows[name]
        n = len(ab_a)
        parts = {}
        for tag, ab in (("atom", ab_a), ("free", ab_f)):
            V = [z * a + b for a, b in ab]
            g = lambda x: f(abs(x)) - F1
            sg = mp.fsum(g(v) for v in V)
            su = mp.fsum(g(V[i] * V[j]) - g(V[i]) - g(V[j]) for i in range(n) for j in range(i + 1, n))
            parts[tag] = (abs(mp.fprod(V)), sg, su)
        mult = 1 + z ** 2 * (n - 1)
        dp = (parts["free"][0] - parts["atom"][0]) / A
        dg = (parts["free"][1] - parts["atom"][1]) / A
        du = z ** 2 * (parts["free"][2] - parts["atom"][2]) / A
        print(f"{name:>4} {s(mult, 8):>12} {s(dp, 10):>16} {s(mult * dg, 10):>16} {s(du, 10):>16} "
              f"{s(dp + mult * dg + du, 10):>14} {s(dp + dg + du, 10):>20}")
    print()

    print("== A1: attribution of the historical Phi_q 0.98-clip column (~1e7/A) ==")
    def phi(x):
        return 1 / mp.qp(x / q, qi)  # prod_{k>=1} 1/(1 - q^{-k} x), pole at x = q
    for cap in (mp.mpf("0.97"), mp.mpf("0.98"), mp.mpf("0.99")):
        print(f"  Phi_q(cap*q) at cap = {cap}: {s(phi(cap * q), 10)}")
    print(f"{'nuc':>4} {'clip atom':>9} {'clip free':>9} {'dTower/A Phi clip.98':>22} "
          f"{'(n_a-n_f)Phi(cap)/A':>20} {'ratio':>10} {'same @0.99 / @0.98':>20}")
    for name, Z, N in NUCLEI[2:]:
        A, res, ab_a, ab_f = rows[name]
        out = {}
        for cap in (mp.mpf("0.98"), mp.mpf("0.99")):
            C = cap * q
            tow, ncl = {}, {}
            for tag, ab in (("atom", ab_a), ("free", ab_f)):
                V = [z * a + b for a, b in ab]
                terms = [(abs(v), 1) for v in V] + [(abs(V[i] * V[j]), z ** 2)
                                                   for i in range(len(V)) for j in range(i + 1, len(V))]
                ncl[tag] = sum(w for x, w in terms if x >= C)
                tow[tag] = abs(mp.fprod(V)) + mp.fsum(w * phi(min(x, C)) for x, w in terms)
            out[cap] = ((tow["free"] - tow["atom"]) / A, ncl, phi(C))
        d98, ncl, P98 = out[mp.mpf("0.98")]
        est = (ncl["free"] - ncl["atom"]) * P98 / A
        print(f"{name:>4} {s(ncl['atom'], 4):>9} {s(ncl['free'], 4):>9} {s(d98, 8):>22} "
              f"{s(est, 8):>20} {s(d98 / est, 8):>10} {s(out[mp.mpf('0.99')][0] / d98, 8):>20}")
    print("  (clip counts are weighted: a pair counts z^2.)")
    print()

    # ---------------- A2
    print("== A2: p_- = tau(W^dag P_- W)/tau(W^dag W) on (s0 s1^-1)^k in H_3 ==")
    Q = sp.symbols("q", positive=True)
    H = Q - 1 / Q
    Zs = Q ** 3 / (Q ** 2 + 1)

    def rmul(x, g):
        out = {}
        for w, c in x.items():
            ws = list(w); ws[g], ws[g + 1] = ws[g + 1], ws[g]; ws = tuple(ws)
            out[ws] = out.get(ws, 0) + c
            if w[g] > w[g + 1]:
                out[w] = out.get(w, 0) + H * c
        return out

    def letter(x, c, d, g):
        y = rmul(x, g)
        o = {w: d * v for w, v in x.items()}
        for w, v in y.items():
            o[w] = o.get(w, 0) + c * v
        return o

    @lru_cache(maxsize=None)
    def tb(w):
        n = len(w)
        if n <= 1:
            return sp.Integer(1)
        if w[n - 1] == n - 1:
            return tb(w[:-1])
        p = w.index(n - 1)
        u = list(w)
        for j in range(p, n - 1):
            u[j], u[j + 1] = u[j + 1], u[j]
        x = {tuple(u)[:-1]: sp.Integer(1)}
        for j in range(n - 3, p - 1, -1):
            x = rmul(x, j)
        return Zs * sum(c * tb(v) for v, c in x.items())

    def trw(word, n=3):
        x = {tuple(range(n)): sp.Integer(1)}
        for c, d, g in word:
            x = letter(x, c, d, g)
        return sp.together(sum(c * tb(w) for w, c in x.items()))

    K = 1 / (Q + 1 / Q)
    Pm = lambda g: (-K, Q * K, g)
    s0, s1inv = (1, 0, 0), (1, -H, 1)
    print("  t- = tau(P-) = (q - z)/(q + 1/q):", sp.factor(sp.simplify(trw([Pm(0)]))),
          " q0:", s(mp.mpf(1) - tp, 15))
    shapes = {"4_1 regular ideal tetrahedron (angles pi/3)": "1/3 (angle/pi), 1/2 (Re e^{i pi/3})",
              "Borromean regular ideal octahedron (angles pi/2)": "1/2 (angle/pi)"}
    for k in (1, 2, 3):
        W = [s0, s1inv] * k
        den = trw(list(reversed(W)) + W)
        for g in (0, 1):
            num = trw(list(reversed(W)) + [Pm(g)] + W)
            pm = sp.factor(sp.simplify(num / den))
            v0 = sp.N(pm.subs(Q, sp.Rational(1)), 30) if sp.simplify(pm.subs(Q, 1)).is_finite else None
            vq = mp.mpf(str(sp.N(pm.subs(Q, sp.Float(mp.nstr(q, COMPUTE_DPS), COMPUTE_DPS)), COMPUTE_DPS)))
            # cross-check with exact_atom_trace's mp implementation
            Wm = [(mp.mpf(1), mp.mpf(0), 0), (mp.mpf(1), -h, 1)] * k
            vx = X.tr_word(list(reversed(Wm)) + [X.P_minus(g)] + Wm, 3) / X.tr_word(list(reversed(Wm)) + Wm, 3)
            print(f"  k={k} slot {g}: p_-(q) = {pm}")
            print(f"           q->1: {v0}   q0: {s(vq, 20)}   |sympy - exact_atom_trace| = {s(abs(vq - vx), 3)}")
    print("  shape data compared:", shapes)


if __name__ == "__main__":
    main()

"""Which premise fails in the muon-proton q0 gap? See PREREGISTRATION.md. Diagnostic only."""
from __future__ import annotations

import itertools
import sys
from fractions import Fraction
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
for sub in ("computations", "computations/probes", "tools/qou-substrate/python"):
    sys.path.insert(0, str(ROOT / sub))

import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
import alpha_em_two_term_q0_pull_probe as P  # noqa: E402
from per_observable_100x_status import _alpha_em_inv_form_c_at as alpha_c  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from two_term_qtrace_weighting import connected_trace_p  # noqa: E402


def hecke_traces():
    """|tr_M| of the family words on H_3(q), exact, as sympy functions of q.

    tr_M = chi_(3) [4]/[2]^3 + chi_(21) /[2]^2 (canonical z; the (1^3) weight is 0).
    """
    q = sp.symbols("q", positive=True)
    h = q - 1 / q
    s1 = sp.Matrix([[q, 1], [0, -1 / q]])
    s2 = sp.Matrix([[-1 / q, 0], [1, q]])
    assert sp.simplify(s1 * s2 * s1 - s2 * s1 * s2) == sp.zeros(2)
    for s in (s1, s2):
        assert sp.simplify(s * s - h * s - sp.eye(2)) == sp.zeros(2)
    two, four = q + 1 / q, (q**4 - q**-4) / h
    gen = {1: s1, 2: s2, -1: s1 - h * sp.eye(2), -2: s2 - h * sp.eye(2)}

    def tr(word):
        m = sp.eye(2)
        for g in word:
            m = (m * gen[g]).applyfunc(sp.together)
        wr = sum(1 if g > 0 else -1 for g in word)
        return sp.factor(q**wr * four / two**3 + m.trace() / two**2)

    assert sp.simplify(tr([]) - 1) == 0
    assert sp.simplify(tr([1]) - q**3 / (q**2 + 1)) == 0
    v = [1, -2]
    words = {"1": [], "V": v, "V2": v * 2, "V3": v * 3, "V4": v * 4, "V5": v * 5,
             "FT": [1, 2] * 3, "s1s2s1": [1, 2, 1], "s1^4s2^-1": [1, 1, 1, 1, -2]}
    out = {n: tr(w) for n, w in words.items()}
    bor = (4 + h**2 - 3 * h**4 - h**6) / (h**2 + 4)
    assert sp.simplify(out["V3"] - bor) == 0
    return {n: sp.lambdify(q, e, "mpmath") for n, e in out.items()}


def simplest_rational(lo, hi):
    """Fraction of least denominator in [lo, hi] (exact continued-fraction walk)."""
    fl = lo.numerator // lo.denominator
    if fl == lo:
        return Fraction(fl)
    if fl + 1 <= hi:
        return Fraction(fl + 1)
    r = simplest_rational(1 / (hi - fl), 1 / (lo - fl))
    return fl + 1 / r


def main() -> int:
    set_compute_dps(70)
    s, ppb = P.s, P.PPB
    ref = mp.mpf(P.Q_50_DIGIT_STR)
    pi, mu = P.MP_ME, P.MMU_ME
    q1 = P.solve(P.mp_one_term, pi, ref)
    qm = P.solve(P.mmu_model, mu, ref)
    gap = (qm / q1 - 1) * ppb

    print(f"gap (muon pin over one-term proton pin): {s(gap, 8)} ppb of q")
    print("\nA. electromagnetic term in the proton law")
    for name, wt, ins in (("(i) all-pairs, derived (ruled)", "derived", "all_pairs"),
                          ("(ii) adjacent, derived", "derived", "adjacent"),
                          ("(iii) adjacent, plain", "plain", "adjacent")):
        qx = P.solve(lambda t: P.mp_one_term(t) + abs(connected_trace_p(t, wt, ins)), pi, q1)
        left = (qm / qx - 1) * ppb
        print(f"  {name}: shift {s((qx / q1 - 1) * ppb, 8)}, gap left {s(left, 8)} ppb "
              f"({s(100 * left / gap, 5)} %), m_mu {s(P.ppb(P.mmu_model(qx), mu), 7)} ppb, "
              f"1/alpha(C) {s(P.ppb(alpha_c(qx), P.AINV), 6)} ppb")

    def c_of(m, p):
        return 2 * P.F_Bor(P.solve(P.mmu_model, m, qm)) * m - p

    c = c_of(mu, pi)
    sig = mp.sqrt(((c_of(mu + P.MMU_ME_U, pi) - c_of(mu - P.MMU_ME_U, pi)) / 2) ** 2 + P.MP_ME_U**2)
    print("\nB. constant needed if everything else is exact")
    print(f"  c = {s(c, 12)} +- {s(sig, 4)};  12 is {s((12 - c) / sig, 5)} sigma away")
    for n in (1, 2, 3):
        lo, hi = (Fraction(mp.nstr(c + e * n * sig, 40)) for e in (-1, 1))
        print(f"  {n} sigma window: simplest rational {simplest_rational(lo, hi)}")

    print("\nC. look-elsewhere for an integer constant")
    traces = {n: abs(f(qm)) for n, f in hecke_traces().items()}
    b2, b3 = P.qn(2, qm), P.qn(3, qm)
    mods = {"1": mp.mpf(1), "[2]": b2, "[3]": b3, "[2][3]": b2 * b3, "[2]^2": b2**2, "[3]^2": b3**2}
    avals = [Fraction(1, 3), Fraction(1, 2), Fraction(2, 3), Fraction(1), Fraction(3, 2),
             Fraction(2), Fraction(3), Fraction(4), Fraction(6)]
    d0 = abs(c - 12)
    seen, total = {}, 0
    for a, (w, t), (m, mv), k in itertools.product(avals, traces.items(), mods.items(), range(-6, 7)):
        total += 1
        cc = mp.mpf(a.numerator) / a.denominator * t * mv * qm**k * mu - pi
        if abs(cc) <= 20:
            seen.setdefault(mp.nstr(cc, 30), (cc, f"{a}*|tr {w}|*{m}*q^{k}"))
    near = sorted(seen.values(), key=lambda x: abs(x[0] - mp.nint(x[0])))
    n_near = len(near)
    print(f"  members {total}, distinct near members {n_near}, d0 = {s(d0, 6)}")
    print(f"  expected chance hits 2*d0*N_near = {s(2 * d0 * n_near, 4)}")
    for cc, lab in near[:5]:
        dist = abs(cc - mp.nint(cc))
        print(f"   {lab}: C = {s(cc, 10)}, distance {s(dist, 5)}{'  HIT' if dist <= d0 * (1 + mp.mpf(10)**-20) else ''}")

    print("\nD. three values of q0 (offset from the one-term proton pin, ppb)")
    qa = P.solve(alpha_c, P.AINV, q1)
    sp_ = P.MP_ME_U / pi / abs(P.dlog(P.mp_one_term, q1)) * ppb
    sm_ = P.MMU_ME_U / mu / abs(P.dlog(P.mmu_model, qm)) * ppb
    sa_ = P.AINV_U / P.AINV / abs(P.dlog(alpha_c, qa)) * ppb
    da = (qa / q1 - 1) * ppb
    print(f"  proton 0 +- {s(sp_, 3)};  alpha(C) {s(da, 5)} +- {s(sa_, 3)};  muon {s(gap, 7)} +- {s(sm_, 4)}")
    print(f"  alpha-proton {s(abs(da) / mp.hypot(sa_, sp_), 4)} sigma; muon-proton "
          f"{s(gap / mp.hypot(sm_, sp_), 4)} sigma; muon-alpha {s((gap - da) / mp.hypot(sm_, sa_), 4)} sigma")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

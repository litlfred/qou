"""Direct local strong-dB (cells incident to the flipped site) vs two-absolute difference, A<=20.

Prereg: PREREG_word_difference.md. E1 is checked EXACTLY as a combinatorial identity: for every transition,
every edge / face / tetrahedron / hinge cell whose proton-count indicator changes under Z -> Z+1 contains the
flipped site, so the local sum and the difference of absolute sums are the same finite sum (no tolerance).
The numbers (cell weights and caps) are the production evaluator's and are computed at its own working
precision contract (`mass_table_comprehensive.COMPUTE_DPS`); this probe sets no precision of its own. The AME
regression is exact in Q.
"""
import sys, os, json
from fractions import Fraction
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
sys.path.insert(0, os.path.join(ROOT, "computations")); sys.path.insert(0, HERE)
import mpmath as mp
from mass_table_comprehensive import borromean_mass_prediction, M_E_MEV, COMPUTE_DPS
from qou_substrate.constants import q_at
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
from qou_substrate.witness import atomic_write_json
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator
from _exact_data import load_rows, measured_set, show

q = q_at(COMPUTE_DPS)
nuc = borromean_mass_prediction(q, 1, 0)
ev = TetrahedralSimplicialEvaluator(q, mp.mpf(str(M_E_MEV)), nuc["m_p_pred_MeV"], max_a=30)
rows = load_rows(); meas, bame = measured_set()


def labels(comp, Z, A):
    pp, npf = comp["p_pref"], comp["n_pref"]; is_p = [False] * A
    for i in (pp[:Z] if Z <= len(pp) else pp + npf[:Z - len(pp)]):
        is_p[i] = True
    return is_p


def indicators(L, comp):
    """The production cell indicators of strong_contact_budget_mev, as integers per cell."""
    return {
        "edge": [int(L[u] != L[v]) for u, v, _c in comp["edge_caps"]],
        "tri": [int((L[i] + L[j] + L[k]) in (1, 2)) for i, j, k, _c in comp["tri_caps"]],
        "tet": [int(L[i] + L[j] + L[k] + L[m] == 2) for i, j, k, m, _c in comp["tet_caps"]],
        "hinge": [int(sum(L[x] for x in t1) == 2 and sum(L[x] for x in t2) == 2) for _u, _v, t1, t2, _c in comp["hinge_caps"]],
    }


def cells(comp):
    return {"edge": [(u, v) for u, v, _c in comp["edge_caps"]], "tri": [(i, j, k) for i, j, k, _c in comp["tri_caps"]],
            "tet": [(i, j, k, m) for i, j, k, m, _c in comp["tet_caps"]],
            "hinge": [tuple(set(t1) | set(t2)) for _u, _v, t1, t2, _c in comp["hinge_caps"]]}


def local_diff(Z, N):
    A = Z + N; comp = ev.complex_for_a(A); a = labels(comp, Z, A); b = labels(comp, Z + 1, A)
    flipped = [i for i in range(A) if a[i] != b[i]]
    if len(flipped) != 1 or not b[flipped[0]]:
        return None, None
    f = flipped[0]
    Ia, Ib, C = indicators(a, comp), indicators(b, comp), cells(comp)
    # E1, exact: a cell whose indicator changes contains the flipped site.
    e1 = all(f in C[t][n] for t in Ia for n in range(len(Ia[t])) if Ia[t][n] != Ib[t][n])
    s = mp.mpf(1) / 2
    bl = ev.b_pair_mev * ev.w_like_ratio
    wf = ev.b_pair_mev * ev.rho_q1; wt = ev.b_pair_mev * ev.rho_q1 ** 2
    e = lambda L, u, v: ev.b_pair_mev if L[u] != L[v] else bl
    d = s * mp.fsum(e(b, u, v) - e(a, u, v) for u, v, _c in comp["edge_caps"] if f in (u, v))
    d += wf * mp.fsum(c * (Ib["tri"][n] - Ia["tri"][n]) for n, (i, j, k, c) in enumerate(comp["tri_caps"]) if f in (i, j, k))
    d += wt * mp.fsum(c * (Ib["tet"][n] - Ia["tet"][n]) for n, (i, j, k, m, c) in enumerate(comp["tet_caps"]) if f in (i, j, k, m))
    d += ev.w_hinge * mp.fsum(c * (Ib["hinge"][n] - Ia["hinge"][n]) for n, (_u, _v, t1, t2, c) in enumerate(comp["hinge_caps"])
                              if f in set(t1) | set(t2))
    return d, e1


T = []
e1_all = True
for (A, Z), _ in rows.items():
    if A > 20 or (A, Z) not in meas or (A, Z + 1) not in bame or (A, Z) not in bame:
        continue
    ld, e1 = local_diff(Z, A - Z)
    if ld is None:
        continue
    e1_all = e1_all and e1
    absd = ev.strong_contact_budget_mev(Z + 1, A - Z - 1) - ev.strong_contact_budget_mev(Z, A - Z)
    T.append((A, Z, ld, absd, bame[(A, Z + 1)] - bame[(A, Z)], meas[(A, Z)]))
maxdiff = max(abs(t[2] - t[3]) for t in T)


def fit(x, y):
    n = len(x); mx = sum(x) / n; my = sum(y) / n
    sxx = sum((a - mx) ** 2 for a in x); sxy = sum((a - mx) * (b - my) for a, b in zip(x, y)); syy = sum((b - my) ** 2 for b in y)
    c = sxy / sxx
    return c, sxy ** 2 / (sxx * syy)


x = [Fraction(4 * (t[0] - 2 * t[1] - 1), t[0]) for t in T]
cl, rl = fit([mp.mpf(xx.numerator) / xx.denominator for xx in x], [t[2] for t in T])  # production weights
ce, re_ = fit(x, [t[4] for t in T])                                                     # AME, exact in Q
out = dict(n=len(T), E1_exact_cell_identity=e1_all, E1_max_abs_local_minus_absolute_MeV=mp.nstr(maxdiff, 5),
           slope_local=mp.nstr(cl, 5), r2_local=mp.nstr(rl, 4), slope_ame=show(ce), r2_ame=show(re_, 4))
print(json.dumps(out, indent=1, default=_mpfj))
atomic_write_json(os.path.join(HERE, "beta-word-difference.witness.json"), dict(
    description="Local word-difference vs absolute, A<=20, strong part only (scope a); E1 exact as a cell identity",
    q0Anchor="proton", checks={"E1_exact": e1_all}, allPassed=e1_all, data=out), indent=1, ensure_ascii=True)

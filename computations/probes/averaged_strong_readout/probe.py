"""Averaged (weight-space trace) strong readout. Preregistration: PREREGISTRATION.md (this dir).

Diagnostic only; production unchanged. AME is the comparison side only. mpmath throughout.
Arms: U (uniform over arrangements), Q- (strand weight q^(-2 inv)), Q+ (q^(+2 inv)).
"""
import itertools
import json
import os
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
sys.path.insert(0, os.path.join(ROOT, "computations"))
sys.path.insert(0, os.path.join(ROOT, "computations", "probes", "beta_conversion_strong_split"))
import _path_bridge  # noqa: F401,E402
import mpmath as mp  # noqa: E402
from mpmath import mpf, nstr  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402
import beta_conversion_strong_split_probe as P  # noqa: E402

DPS = 40


def median(xs):
    s = sorted(xs)
    n = len(s)
    return s[n // 2] if n % 2 else (s[n // 2 - 1] + s[n // 2]) / 2


def binom(n, k):
    if k < 0 or k > n:
        return 0
    return mp.binomial(n, k)


class Cells:
    """Cells of the complex for one A, as (weight, sites, accepting patterns-by-proton-count)."""

    def __init__(self, ev, A):
        comp = ev.complex_for_a(A)
        self.A = A
        self.order = comp["p_pref"] + comp["n_pref"]
        self.rank = {s: r for r, s in enumerate(self.order)}
        b_pair = ev.b_pair_mev
        b_like = b_pair * ev.w_like_ratio
        w_face = b_pair * ev.rho_q1
        w_tet = b_pair * ev.rho_q1 ** 2
        self.const = b_like * mp.fsum(mpf(c) for _u, _v, c in comp["edge_caps"])
        # (coefficient, site tuple, predicate on the 0/1 pattern tuple)
        cells = []
        for u, v, c in comp["edge_caps"]:
            cells.append(((b_pair - b_like) * mpf(c), (u, v), lambda t: t[0] != t[1]))
        for i, j, k, c in comp["tri_caps"]:
            cells.append((w_face * mpf(c), (i, j, k), lambda t: sum(t) in (1, 2)))
        for i, j, k, m, c in comp["tet_caps"]:
            cells.append((w_tet * mpf(c), (i, j, k, m), lambda t: sum(t) == 2))
        for _u, _v, t1, t2, c in comp["hinge_caps"]:
            sites = tuple(dict.fromkeys(tuple(t1) + tuple(t2)))
            i1 = [sites.index(x) for x in t1]
            i2 = [sites.index(x) for x in t2]
            cells.append((ev.w_hinge * mpf(c), sites,
                          lambda t, i1=i1, i2=i2: sum(t[a] for a in i1) == 2 and sum(t[a] for a in i2) == 2))
        self.cells = cells

    def strong_delta(self, protons):
        """Strong part on one arrangement (set of proton sites) — check C0."""
        tot = self.const
        for coef, sites, pred in self.cells:
            if pred(tuple(1 if s in protons else 0 for s in sites)):
                tot += coef
        return tot

    def strong_uniform(self, Z):
        A = self.A
        den = binom(A, Z)
        tot = self.const
        cache = {}
        for coef, sites, pred in self.cells:
            k = len(sites)
            key = (k, pred.__code__, getattr(pred, "__defaults__", None) and tuple(map(tuple, pred.__defaults__)))
            if key not in cache:
                pr = mpf(0)
                for t in itertools.product((0, 1), repeat=k):
                    if pred(t):
                        pr += binom(A - k, Z - sum(t))
                cache[key] = pr / den
            tot += coef * cache[key]
        return tot

    def strong_mallows(self, Z, x):
        """Arrangement weight x^inv, inv = #(n before p) in self.order."""
        A = self.A
        G = [[mpf(0)] * (A + 1) for _ in range(A + 1)]
        G[0][0] = mpf(1)
        for L in range(1, A + 1):
            for m in range(0, L + 1):
                G[L][m] = (G[L - 1][m - 1] if m >= 1 else 0) + (x ** m) * G[L - 1][m]
        xp = [x ** e for e in range(A + 1)]

        def weight(fixed):  # fixed: sorted list of (rank, value)
            dp = {0: mpf(1)}
            pos = 0
            for r, val in fixed + [(A, None)]:
                L = r - pos
                if L:
                    nd = {}
                    for p, w in dp.items():
                        nbefore = pos - p
                        for m in range(0, min(L, Z - p) + 1):
                            nd[p + m] = nd.get(p + m, 0) + w * G[L][m] * xp[nbefore] ** m
                    dp = nd
                    pos = r
                if val is None:
                    break
                nd = {}
                for p, w in dp.items():
                    if val == 1:
                        if p + 1 <= Z:
                            nd[p + 1] = nd.get(p + 1, 0) + w * xp[pos - p]
                    else:
                        nd[p] = nd.get(p, 0) + w
                dp = nd
                pos += 1
            return dp.get(Z, mpf(0))

        den = G[A][Z]
        tot = self.const
        for coef, sites, pred in self.cells:
            ranks = [self.rank[s] for s in sites]
            orderk = sorted(range(len(sites)), key=lambda a: ranks[a])
            pr = mpf(0)
            for t in itertools.product((0, 1), repeat=len(sites)):
                if pred(t):
                    pr += weight([(ranks[a], t[a]) for a in orderk])
            tot += coef * pr / den
        return tot


def main():
    t0 = time.time()
    set_compute_dps(DPS)
    q = P.mtc.q_at(P.mtc.COMPUTE_DPS)
    m_p = P.mtc.borromean_mass_prediction(q, 1, 0)["m_p_pred_MeV"]
    set_compute_dps(max(mp.mp.dps, P.mtc.COMPUTE_DPS))
    ev = P.TetrahedralSimplicialEvaluator(q, mpf(str(P.mtc.M_E_MEV)), m_p, max_a=430)
    q = ev.q0
    w = json.load(open(os.path.join(ROOT, "computations/mass-table-comprehensive.witness.json")))
    prod = {}
    for r in w["data"]["rows"]:
        if r.get("B_pred_MeV") and r["A"] >= 2:
            prod[(r["A"], r["Z"])] = mpf(r["B_pred_MeV"])
    ame = json.load(open(os.path.join(ROOT, "computations/data/ame2020.json")), parse_float=str)
    bame = {}
    for e in ame["entries"]:
        if e.get("binding_energy_total_keV") is not None:
            bame[(int(e["A"]), int(e["Z"]))] = mpf(str(e["binding_energy_total_keV"])) / 1000

    cells_cache = {}

    def cells(A):
        if A not in cells_cache:
            cells_cache[A] = Cells(ev, A)
        return cells_cache[A]

    def s_prod(A, Z):
        return ev.evaluate(Z, A - Z)["b_strong_MeV"]

    # C0: delta measure reproduces production
    c0 = mpf(0)
    for (A, Z) in [(4, 2), (12, 6), (27, 13), (40, 20)]:
        C = cells(A)
        c0 = max(c0, abs(C.strong_delta(set(C.order[:Z])) - s_prod(A, Z)))
    print("C0 max abs", nstr(c0, 5), flush=True)

    # Arm U on the full table
    su, rows = {}, []
    keys = sorted(prod)
    for n_done, (A, Z) in enumerate(keys):
        if (A, Z) not in su:
            su[(A, Z)] = cells(A).strong_uniform(Z)
        if n_done % 200 == 0:
            print(f"U {n_done}/{len(keys)} A={A} t={time.time()-t0:.0f}s", flush=True)
        if A > 120:
            cells_cache.pop(A, None)
    p1 = mpf(0)
    for (A, Z) in keys:
        if (A, A - Z) in su:
            p1 = max(p1, abs(su[(A, Z)] - su[(A, A - Z)]))
    shift_u, err_prod, err_u = [], [], []
    for (A, Z) in keys:
        sp = s_prod(A, min(Z, A - Z))
        shift_u.append((su[(A, Z)] - sp) / sp)
        if (A, Z) in bame and bame[(A, Z)] > 0:
            bu = prod[(A, Z)] - sp + su[(A, Z)]
            err_prod.append(abs(prod[(A, Z)] - bame[(A, Z)]) / bame[(A, Z)])
            err_u.append(abs(bu - bame[(A, Z)]) / bame[(A, Z)])
        rows.append(dict(A=A, Z=Z, S_prod_mirror=nstr(sp, 12), S_U=nstr(su[(A, Z)], 12)))

    # Arms Q-/Q+ on mirror pairs and N=Z
    qkeys = set()
    for A in (3, 7, 11, 13, 15, 17, 23, 27, 39, 41):
        Z = (A - 1) // 2
        if (A, Z) in prod and (A, A - Z) in prod:
            qkeys |= {(A, Z), (A, A - Z)}
    for A in range(4, 41, 2):
        if (A, A // 2) in prod:
            qkeys.add((A, A // 2))
    qm, qp = {}, {}
    for (A, Z) in sorted(qkeys):
        C = cells(A)
        qm[(A, Z)] = C.strong_mallows(Z, q ** -2)
        qp[(A, Z)] = C.strong_mallows(Z, q ** 2)
        print(f"Q A={A} Z={Z} t={time.time()-t0:.0f}s", flush=True)
    qrows = []
    for (A, Z) in sorted(qkeys):
        qrows.append(dict(A=A, Z=Z, S_prod_atZ=nstr(s_prod(A, Z), 12), S_prod_mirror=nstr(s_prod(A, min(Z, A - Z)), 12),
                          S_U=nstr(su.get((A, Z), cells(A).strong_uniform(Z)), 12),
                          S_Qminus=nstr(qm[(A, Z)], 12), S_Qplus=nstr(qp[(A, Z)], 12)))
    mir = []
    for (A, Z) in sorted(qkeys):
        if 2 * Z < A and (A, A - Z) in qm:
            mir.append(dict(A=A, Z=Z, Qminus_asym=nstr(qm[(A, Z)] - qm[(A, A - Z)], 8),
                            Qplus_asym=nstr(qp[(A, Z)] - qp[(A, A - Z)], 8),
                            prod_unmirrored_asym=nstr(s_prod(A, Z) - s_prod(A, A - Z), 8)))
    rel_qm = [abs(qm[k] - s_prod(k[0], min(k[1], k[0] - k[1]))) / s_prod(k[0], min(k[1], k[0] - k[1])) for k in qkeys]
    pct = lambda x: nstr(100 * x, 5)
    out = dict(
        C0_max_abs_MeV=nstr(c0, 5),
        P1_U_max_mirror_asym_MeV=nstr(p1, 5),
        P2_U_shift_median_pct=pct(median(shift_u)), P2_U_shift_min_pct=pct(min(shift_u)),
        P2_U_shift_max_pct=pct(max(shift_u)), n_U=len(keys),
        P3_Qminus_rel_to_prod_median_pct=pct(median(rel_qm)), P3_Qminus_rel_to_prod_max_pct=pct(max(rel_qm)),
        P4_M4_median_rel_err_pct=dict(production=pct(median(err_prod)), U=pct(median(err_u)), n=len(err_u)),
        mirror_asymmetry=mir, q_rows=qrows,
    )
    for k, v in out.items():
        if k not in ("q_rows", "mirror_asymmetry"):
            print(k, v)
    for m in mir:
        print(m)
    witness = dict(description="Averaged (weight-space trace) strong readout probe; prereg PREREGISTRATION.md; diagnostic, nothing wired",
                   q0=nstr(q, 30), data=out, u_rows=rows, elapsed_s=round(time.time() - t0, 1))
    from qou_substrate.constants import Q_50_DIGIT_STR as _Q0_STAMP  # noqa: E402
    witness.update({"q0Anchor": "proton", "q0Value": _Q0_STAMP,
                 "q0AnchorReason": "evaluates at P.mtc.q_at, the proton default"})
    from witness_base import WitnessBuilder as _WB_prov  # noqa: E402  provenance (bean qou-7aum)
    _WB_prov.stamp_staleness_metadata(witness, script_path=__file__, engine=witness.get("engine") or "python")
    atomic_write_json(os.path.join(HERE, "probe.witness.json"), witness)


if __name__ == "__main__":
    main()

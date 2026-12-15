#!/usr/bin/env python3
# polynomial_q_not_applicable: Archimedean nuclear binding readout at proton-pinned q_0.
"""Is production's proton placement the ground state of the strong readout? (Addendum 2.)

G1: for scored nuclides with A <= 16, brute-force max of S_P over all C(A, Z) arrangements.
G2: for every scored nuclide, whether some single proton-neutron swap from production's
    placement (min(Z, N) protons on p_pref) raises S_P, and by how much.

S_P is production's `strong_contact_budget_mev` counting (bond share 1/2 on every edge,
capped face/tetrahedron/hinge cells) with protons on P. mpmath only.
"""
from __future__ import annotations

import itertools
import json
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import averaged_strong_readout_probe as base  # noqa: E402  (sets paths and dps)
from averaged_strong_readout_probe import mp, fmt, set_compute_dps, mtc, TetrahedralSimplicialEvaluator  # noqa: E402


class Cells:
    def __init__(self, ev, a):
        comp = ev.complex_for_a(a)
        s = mp.mpf(1) / 2
        self.a = a
        self.b_un = s * ev.b_pair_mev
        self.b_like = s * ev.b_pair_mev * ev.w_like_ratio
        wf = ev.b_pair_mev * ev.rho_q1
        wt = ev.b_pair_mev * ev.rho_q1 ** 2
        # cell = (vertex tuple(s), kind, weight)
        self.cells = []
        for u, v, _c in comp["edge_caps"]:
            self.cells.append(("e", (u, v), None))
        for i, j, k, c in comp["tri_caps"]:
            self.cells.append(("f", (i, j, k), wf * c))
        for i, j, k, m, c in comp["tet_caps"]:
            self.cells.append(("t", (i, j, k, m), wt * c))
        for _u, _v, t1, t2, c in comp["hinge_caps"]:
            self.cells.append(("h", (tuple(t1), tuple(t2)), ev.w_hinge * c))
        self.at = [[] for _ in range(a)]
        for idx, (kind, vs, _w) in enumerate(self.cells):
            verts = set(vs[0] + vs[1]) if kind == "h" else set(vs)
            for x in verts:
                self.at[x].append(idx)
        self.nbr = [set() for _ in range(a)]
        for x in range(a):
            for idx in self.at[x]:
                kind, vs, _w = self.cells[idx]
                self.nbr[x] |= set(vs[0] + vs[1]) if kind == "h" else set(vs)
            self.nbr[x].discard(x)
        self.p_pref, self.n_pref = comp["p_pref"], comp["n_pref"]

    def val(self, idx, is_p):
        kind, vs, w = self.cells[idx]
        if kind == "e":
            return self.b_un if is_p[vs[0]] != is_p[vs[1]] else self.b_like
        if kind == "f":
            return w if (is_p[vs[0]] + is_p[vs[1]] + is_p[vs[2]]) in (1, 2) else 0
        if kind == "t":
            return w if sum(is_p[x] for x in vs) == 2 else 0
        return w if (sum(is_p[x] for x in vs[0]) == 2 and sum(is_p[x] for x in vs[1]) == 2) else 0

    def total(self, is_p):
        return mp.fsum(self.val(i, is_p) for i in range(len(self.cells)))

    def production_isp(self, z_lab):
        is_p = [False] * self.a
        pp, npf = self.p_pref, self.n_pref
        for idx in (pp[:z_lab] if z_lab <= len(pp) else pp + npf[: z_lab - len(pp)]):
            is_p[idx] = True
        return is_p

    def delta(self, sites, is_p):
        idxs = set()
        for x in sites:
            idxs.update(self.at[x])
        before = mp.fsum(self.val(i, is_p) for i in idxs)
        for x in sites:
            is_p[x] = not is_p[x]
        after = mp.fsum(self.val(i, is_p) for i in idxs)
        for x in sites:
            is_p[x] = not is_p[x]
        return after - before

    def best_swap(self, is_p):
        prot = [x for x in range(self.a) if is_p[x]]
        neut = [x for x in range(self.a) if not is_p[x]]
        if not prot or not neut:
            return mp.mpf(0)
        fi = {i: self.delta([i], is_p) for i in prot}
        fj = {j: self.delta([j], is_p) for j in neut}
        js = sorted(neut, key=lambda j: fj[j], reverse=True)
        best = None
        for i in prot:
            for j in js:            # best non-adjacent partner: first one not a neighbour
                if j not in self.nbr[i]:
                    d = fi[i] + fj[j]
                    best = d if best is None or d > best else best
                    break
            for j in self.nbr[i]:   # adjacent partners exactly
                if not is_p[j]:
                    d = self.delta([i, j], is_p)
                    best = d if best is None or d > best else best
        return best


def main():
    t0 = time.time()
    q = mtc.q_at(base.COMPUTE_DPS)
    nucleon = mtc.borromean_mass_prediction(q, 1, 0)
    set_compute_dps(base.COMPUTE_DPS)  # borromean_mass_prediction lowers the global precision
    ev = TetrahedralSimplicialEvaluator(q, mp.mpf(str(mtc.M_E_MEV)), nucleon["m_p_pred_MeV"], max_a=430)
    ame = json.loads((base.ROOT / "computations" / "data" / "ame2020.json").read_text(), parse_float=str)
    scored = {(int(e["Z"]), int(e["N"])) for e in ame["entries"]
              if e.get("binding_energy_total_keV") is not None and mp.mpf(e["binding_energy_total_keV"]) > 0}
    nuclides = sorted({(z, n) for _nm, z, n in mtc.ISOTOPES if z + n >= 2 and (z, n) in scored},
                      key=lambda t: (t[0] + t[1], t[0]))
    cache = {}

    def cells(a):
        if a not in cache:
            cache.clear()
            cache[a] = Cells(ev, a)
        return cache[a]

    g1 = []
    for z, n in nuclides:
        a = z + n
        if a > 16:
            break
        C = cells(a)
        zl = min(z, n)
        s_prod = C.total(C.production_isp(zl))
        assert abs(s_prod - ev.strong_contact_budget_mev(z, n)) < mp.mpf(10) ** -60
        best = None
        for prot in itertools.combinations(range(a), zl):
            is_p = [False] * a
            for x in prot:
                is_p[x] = True
            v = C.total(is_p)
            best = v if best is None or v > best else best
        g1.append({"Z": z, "N": n, "S_prod": fmt(s_prod, 12), "S_max": fmt(best, 12),
                   "gap_MeV": fmt(best - s_prod, 8)})
        print(f"G1 Z={z} N={n} S={mp.nstr(s_prod, 8)} max={mp.nstr(best, 8)} gap={mp.nstr(best - s_prod, 4)}"
              f"  {time.time()-t0:.0f}s", flush=True)

    g2_rows, n_improvable, worst = [], 0, mp.mpf(0)
    for k, (z, n) in enumerate(nuclides):
        C = cells(z + n)
        d = C.best_swap(C.production_isp(min(z, n)))
        if d > mp.mpf(10) ** -40:
            n_improvable += 1
        worst = max(worst, d)
        g2_rows.append({"Z": z, "N": n, "best_single_swap_gain_MeV": fmt(d, 10)})
        if k % 250 == 0:
            print(f"G2 {k}/{len(nuclides)} A={z+n} improvable={n_improvable} max_gain={mp.nstr(worst, 6)}"
                  f"  {time.time()-t0:.0f}s", flush=True)
    out = {
        "schema": "averaged-strong-readout-ground-state/v1",
        "preregistration": "computations/probes/averaged_strong_readout_budget/PREREGISTRATION.md (Addendum 2)",
        "G1_bruteforce_A_le_16": g1,
        "G2_n_nuclides": len(nuclides),
        "G2_n_improvable_by_one_swap": n_improvable,
        "G2_max_gain_MeV": fmt(worst, 10),
        "G2_rows": g2_rows,
        "wall_seconds": int(time.time() - t0),
    }
    from qou_substrate.constants import Q_50_DIGIT_STR as _Q0_STAMP  # noqa: E402
    out.update({"q0Anchor": "proton", "q0Value": _Q0_STAMP,
                 "q0AnchorReason": "evaluates at mtc.q_at, the proton default"})
    (HERE / "ground-state-check.witness.json").write_text(json.dumps(out, indent=1) + "\n")
    print(f"G2 done: {n_improvable}/{len(nuclides)} improvable, max gain {mp.nstr(worst, 6)} MeV", flush=True)


if __name__ == "__main__":
    main()

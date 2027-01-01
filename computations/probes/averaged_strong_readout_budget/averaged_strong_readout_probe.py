#!/usr/bin/env python3
# polynomial_q_not_applicable: Archimedean nuclear binding readout at proton-pinned q_0.
"""Averaged strong readout: the production strong part averaged over all proton arrangements.

Preregistration: PREREGISTRATION.md in this directory (committed before this script ran).

Production `strong_contact_budget_mev(Z, N)` puts min(Z, N) protons on one fixed site list
(`p_pref`). This probe computes, for the same sites, weights and caps,

    S_avg(Z, N) = (1 / C(A, Z)) * sum over Z-subsets P of the A sites of S_P,

exactly, by linearity: every cell term depends only on the protons inside that cell, so its
average is a rational hypergeometric probability times the cell weight. No mirror rule.

Checks:
  * self-test: S_avg equals brute-force enumeration over all subsets for small A;
  * H0: S_avg(Z, N) == S_avg(N, Z) for every nuclide in the table whose mirror is also there.

mpmath only; probabilities are exact Fractions. Usage:
    python3 -u averaged_strong_readout_probe.py [--max-a N] [--no-shell] [--selftest-only]
"""
from __future__ import annotations
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401

import argparse
import itertools
import json
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
import sys
import time
from fractions import Fraction
from math import comb
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
for p in (ROOT / "computations", ROOT / "computations" / "substrate",
          ROOT / "tools" / "qou-substrate" / "python"):
    sys.path.insert(0, str(p))

import mpmath as mp  # noqa: E402
from _precision import set_compute_dps, fmt  # noqa: E402

COMPUTE_DPS = 95
set_compute_dps(COMPUTE_DPS)

import mass_table_comprehensive as mtc  # noqa: E402
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator  # noqa: E402
from coulomb_energy import coulomb_energy_mev  # noqa: E402
from nuclear_shell_term import ShellTerm  # noqa: E402

BANDS = [(2, 16), (17, 56), (57, 150), (151, 300), (301, 10**6)]


def p_count(n: int, k: int, a: int, z: int) -> Fraction:
    """P(exactly k protons among n given sites), Z protons uniformly on A sites."""
    if k < 0 or k > n or z - k < 0 or z - k > a - n:
        return Fraction(0)
    return Fraction(comb(n, k) * comb(a - n, z - k), comb(a, z))


def p_hinge(m: int, a: int, z: int) -> Fraction:
    """P(both tetrahedra hold exactly 2 protons), tetrahedra sharing m vertices."""
    shared = range(m)
    t1_only = range(m, 4)
    t2_only = range(4, 8 - m)
    u = 8 - m
    tot = Fraction(0)
    for bits in itertools.product((0, 1), repeat=u):
        s1 = sum(bits[i] for i in shared) + sum(bits[i] for i in t1_only)
        s2 = sum(bits[i] for i in shared) + sum(bits[i] for i in t2_only)
        if s1 == 2 and s2 == 2:
            k = sum(bits)
            if 0 <= z - k <= a - u:
                tot += Fraction(comb(a - u, z - k), comb(a, z))
    return tot


class Averager:
    """Per-A cell sums, grouped so the average needs only a few probabilities."""

    def __init__(self, ev: TetrahedralSimplicialEvaluator):
        self.ev = ev
        self._grp: dict[int, dict] = {}

    def groups(self, a: int) -> dict:
        g = self._grp.get(a)
        if g is None:
            comp = self.ev.complex_for_a(a)
            hinge_by_m: dict[int, mp.mpf] = {}
            for _u, _v, t1, t2, c in comp["hinge_caps"]:
                m = len(set(t1) & set(t2))
                hinge_by_m[m] = hinge_by_m.get(m, mp.mpf(0)) + c
            g = {
                "E": len(comp["edge_caps"]),
                "tri": mp.fsum(c for *_x, c in comp["tri_caps"]),
                "tet": mp.fsum(c for *_x, c in comp["tet_caps"]),
                "hinge_by_m": hinge_by_m,
            }
            self._grp[a] = g
        return g

    def s_avg(self, z: int, n: int) -> mp.mpf:
        a = z + n
        if a < 2:
            return mp.mpf(0)
        ev, g = self.ev, self.groups(a)
        s = mp.mpf(1) / 2
        b_like = ev.b_pair_mev * ev.w_like_ratio
        w_face = ev.b_pair_mev * ev.rho_q1
        w_tet = ev.b_pair_mev * ev.rho_q1 ** 2
        p_un = p_count(2, 1, a, z)
        e_avg = g["E"] * (b_like + (ev.b_pair_mev - b_like) * mp.mpf(p_un.numerator) / p_un.denominator)
        p_tri = p_count(3, 1, a, z) + p_count(3, 2, a, z)
        p_tet = p_count(4, 2, a, z)
        fr = lambda f: mp.mpf(f.numerator) / f.denominator  # noqa: E731
        cells = w_face * fr(p_tri) * g["tri"] + w_tet * fr(p_tet) * g["tet"]
        cells += ev.w_hinge * mp.fsum(fr(p_hinge(m, a, z)) * c for m, c in g["hinge_by_m"].items())
        return s * e_avg + cells


def s_brute(ev: TetrahedralSimplicialEvaluator, z: int, n: int) -> mp.mpf:
    """Direct average over all Z-subsets, same counting as production (self-test only)."""
    a = z + n
    comp = ev.complex_for_a(a)
    s = mp.mpf(1) / 2
    b_like = ev.b_pair_mev * ev.w_like_ratio
    w_face = ev.b_pair_mev * ev.rho_q1
    w_tet = ev.b_pair_mev * ev.rho_q1 ** 2
    acc, cnt = mp.mpf(0), 0
    for prot in itertools.combinations(range(a), z):
        is_p = [False] * a
        for i in prot:
            is_p[i] = True
        e = mp.fsum(ev.b_pair_mev if is_p[u] != is_p[v] else b_like for u, v, _c in comp["edge_caps"])
        cells = (
            w_face * mp.fsum(c for i, j, k, c in comp["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
            + w_tet * mp.fsum(c for i, j, k, m, c in comp["tet_caps"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
            + ev.w_hinge * mp.fsum(c for _u, _v, t1, t2, c in comp["hinge_caps"]
                                   if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2)
        )
        acc += s * e + cells
        cnt += 1
    return acc / cnt


def band_of(a: int) -> str:
    for lo, hi in BANDS:
        if lo <= a <= hi:
            return f"{lo}-{hi}" if hi < 10**6 else f"{lo}+"
    return "?"


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--max-a", type=int, default=10**6)
    ap.add_argument("--no-shell", action="store_true")
    ap.add_argument("--selftest-only", action="store_true")
    ap.add_argument("--ame-full", action="store_true",
                    help="score every ISOTOPES nuclide with a positive binding in computations/data/ame2020.json "
                         "(addendum set; the preregistered set is mass_table_comprehensive.AME_BINDING)")
    args = ap.parse_args()
    t0 = time.time()

    q = mtc.q_at(COMPUTE_DPS)
    nucleon = mtc.borromean_mass_prediction(q, 1, 0)
    m_p_pred = nucleon["m_p_pred_MeV"]
    set_compute_dps(COMPUTE_DPS)  # borromean_mass_prediction lowers the global precision
    ev = TetrahedralSimplicialEvaluator(q, mp.mpf(str(mtc.M_E_MEV)), m_p_pred, max_a=430)
    av = Averager(ev)

    # Self-test against brute force.
    worst = mp.mpf(0)
    for z, n in [(1, 1), (1, 2), (2, 2), (2, 3), (3, 3), (3, 4), (4, 4), (2, 6), (5, 5), (4, 7)]:
        d = abs(av.s_avg(z, n) - s_brute(ev, z, n))
        worst = max(worst, d)
    print(f"selftest: max |S_avg - brute| = {mp.nstr(worst, 5)} MeV  ({time.time()-t0:.1f}s)", flush=True)
    if worst > mp.mpf(10) ** (-(COMPUTE_DPS - 20)):
        print("SELFTEST FAILED", flush=True)
        return 1
    if args.selftest_only:
        return 0

    if args.ame_full:
        ame = json.loads((ROOT / "computations" / "data" / "ame2020.json").read_text(), parse_float=str)
        b_ame = {(int(e["Z"]), int(e["N"])): mp.mpf(e["binding_energy_total_keV"]) / 1000
                 for e in ame["entries"] if e.get("binding_energy_total_keV") is not None}
    else:
        b_ame = {(z, n): mtc.AME_BINDING[nm] for nm, z, n in mtc.ISOTOPES
                 if mtc.AME_BINDING.get(nm, mp.mpf(0)) > 0}
    nuclides = [(nm, z, n) for nm, z, n in mtc.ISOTOPES
                if 2 <= z + n <= args.max_a and b_ame.get((z, n), mp.mpf(0)) > 0]
    print(f"{len(nuclides)} scored nuclides", flush=True)
    rows = []
    for i, (nm, z, n) in enumerate(nuclides):
        s_prod = ev.strong_contact_budget_mev(z, n)
        s_av = av.s_avg(z, n)
        e_c = mp.mpf(coulomb_energy_mev(z, z + n))
        rows.append({"name": nm, "Z": z, "N": n, "S": s_prod, "S_avg": s_av, "E_C": e_c,
                     "B_AME": b_ame[(z, n)]})
        if i % 500 == 0:
            print(f"  {i}/{len(nuclides)}  A={z+n}  {time.time()-t0:.0f}s", flush=True)

    # H0: mirror symmetry of S_avg.
    by_zn = {(r["Z"], r["N"]): r for r in rows}
    h0_worst, h0_pairs = mp.mpf(0), 0
    for (z, n), r in by_zn.items():
        if z < n and (n, z) in by_zn:
            h0_worst = max(h0_worst, abs(r["S_avg"] - by_zn[(n, z)]["S_avg"]))
            h0_pairs += 1
    # Also direct, for every nuclide (mirror need not be in the table).
    for r in rows[:: max(1, len(rows) // 400)]:
        h0_worst = max(h0_worst, abs(r["S_avg"] - av.s_avg(r["N"], r["Z"])))
    print(f"H0: {h0_pairs} mirror pairs in table; max |S_avg(Z,N)-S_avg(N,Z)| = {mp.nstr(h0_worst, 5)}", flush=True)

    shell_done = False
    if not args.no_shell:
        st = ShellTerm(m_p_pred, q)
        items = []
        for r in rows:
            items.append((r["Z"], r["N"], r["S"] - r["E_C"]))
            items.append((r["Z"], r["N"], r["S_avg"] - r["E_C"]))
        print(f"shell prefetch {len(items)} items ...", flush=True)
        st.prefetch(items)
        for r in rows:
            r["sh"] = mp.mpf(st.delta_b(r["Z"], r["N"], r["S"] - r["E_C"]))
            r["sh_avg"] = mp.mpf(st.delta_b(r["Z"], r["N"], r["S_avg"] - r["E_C"]))
        shell_done = True
        print(f"shell done {time.time()-t0:.0f}s", flush=True)

    def stats(sel, key_pred):
        if not sel:
            return None
        errs = [(key_pred(r) - r["B_AME"]) / r["B_AME"] * 100 for r in sel]
        return {"n": len(sel), "mean_signed_pct": fmt(mp.fsum(errs) / len(errs), 12),
                "mean_abs_pct": fmt(mp.fsum(abs(e) for e in errs) / len(errs), 12)}

    cols = {
        "pre_shell_production": lambda r: r["S"] - r["E_C"],
        "pre_shell_averaged": lambda r: r["S_avg"] - r["E_C"],
    }
    if shell_done:
        cols["with_shell_production"] = lambda r: r["S"] - r["E_C"] + r["sh"]
        cols["with_shell_averaged"] = lambda r: r["S_avg"] - r["E_C"] + r["sh_avg"]
    summary = {}
    for label, sel in [("all", rows)] + [
        (band_of(lo), [r for r in rows if lo <= r["Z"] + r["N"] <= hi]) for lo, hi in BANDS
    ]:
        summary[label] = {c: stats(sel, f) for c, f in cols.items()}
        if sel:
            dl = [r["S_avg"] - r["S"] for r in sel]
            summary[label]["delta_S_mean_MeV"] = fmt(mp.fsum(dl) / len(dl), 12)
            summary[label]["frac_S_avg_below_S"] = fmt(mp.mpf(sum(1 for d in dl if d < 0)) / len(dl), 6)

    print(json.dumps(summary, indent=1, default=_mpf_strict_json_default), flush=True)
    out = {
        "schema": "averaged-strong-readout/v1",
        "preregistration": "computations/probes/averaged_strong_readout_budget/PREREGISTRATION.md",
        "compute_dps": COMPUTE_DPS,
        "selftest_max_abs_MeV": fmt(worst, 6),
        "H0_mirror_max_abs_MeV": fmt(h0_worst, 6),
        "H0_mirror_pairs_in_table": h0_pairs,
        "shell_term_included": shell_done,
        "scored_set": "ame2020.json (addendum)" if args.ame_full else "mass_table_comprehensive.AME_BINDING (preregistered)",
        "summary": summary,
        "rows": [{"name": r["name"], "Z": r["Z"], "N": r["N"],
                  "S_MeV": fmt(r["S"], 15), "S_avg_MeV": fmt(r["S_avg"], 15),
                  "E_C_MeV": fmt(r["E_C"], 15), "B_AME_MeV": fmt(r["B_AME"], 15),
                  **({"shell_MeV": fmt(r["sh"], 12), "shell_avg_MeV": fmt(r["sh_avg"], 12)} if shell_done else {})}
                 for r in rows],
        "wall_seconds": int(time.time() - t0),
    }
    name = "averaged-strong-readout" + ("-ame-full" if args.ame_full else "") + (
        "" if args.max_a >= 10**6 else f"-maxA{args.max_a}") + ".witness.json"
    from qou_substrate.constants import Q_50_DIGIT_STR as _Q0_STAMP  # noqa: E402
    out.update({"q0Anchor": "proton", "q0Value": _Q0_STAMP,
                 "q0AnchorReason": "evaluates at mtc.q_at, the proton default"})
    (HERE / name).write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")
    print(f"wrote {name}  ({time.time()-t0:.0f}s)", flush=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

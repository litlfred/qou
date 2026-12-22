#!/usr/bin/env python3
# polynomial_q_not_applicable: Archimedean nuclear binding readout at proton-pinned q_0.
"""Ground-state strong readout S_gs = max over charge-Z arrangements of S_P (Addendum 3).

Sample (fixed in PREREGISTRATION.md, Addendum 3): every scored nuclide with A <= 16 (exact maximum by
enumeration), and for each A > 16 divisible by 10 the scored nuclide at the lower-median Z.
Above A = 16 the value is a local maximum reached by best-improvement single swaps from production's
placement (cap 2000 swaps): a LOWER BOUND on S_gs. mpmath only.
"""
from __future__ import annotations

import itertools
import json
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import averaged_strong_readout_probe as base  # noqa: E402
from averaged_strong_readout_probe import (  # noqa: E402
    mp, fmt, set_compute_dps, mtc, TetrahedralSimplicialEvaluator, coulomb_energy_mev, ShellTerm, BANDS, band_of)
from ground_state_check import Cells  # noqa: E402

CAP = 2000


def ascend(C: Cells, is_p):
    """Best-improvement swaps until none improves. Returns (value gain, swaps, hit_cap)."""
    gain, steps = mp.mpf(0), 0
    tol = mp.mpf(10) ** -60
    while steps < CAP:
        prot = [x for x in range(C.a) if is_p[x]]
        neut = [x for x in range(C.a) if not is_p[x]]
        fi = {i: C.delta([i], is_p) for i in prot}
        fj = {j: C.delta([j], is_p) for j in neut}
        js = sorted(neut, key=lambda j: fj[j], reverse=True)
        best, arg = None, None
        for i in prot:
            for j in js:
                if j not in C.nbr[i]:
                    d = fi[i] + fj[j]
                    if best is None or d > best:
                        best, arg = d, (i, j)
                    break
            for j in C.nbr[i]:
                if not is_p[j]:
                    d = C.delta([i, j], is_p)
                    if best is None or d > best:
                        best, arg = d, (i, j)
        if best is None or best <= tol:
            return gain, steps, False
        i, j = arg
        is_p[i], is_p[j] = False, True
        gain += best
        steps += 1
    return gain, steps, True


def main():
    t0 = time.time()
    q = mtc.q_at(base.COMPUTE_DPS)
    nucleon = mtc.borromean_mass_prediction(q, 1, 0)
    set_compute_dps(base.COMPUTE_DPS)  # borromean_mass_prediction lowers the global precision
    m_p = nucleon["m_p_pred_MeV"]
    ev = TetrahedralSimplicialEvaluator(q, mp.mpf(str(mtc.M_E_MEV)), m_p, max_a=430)
    ame = json.loads((base.ROOT / "computations" / "data" / "ame2020.json").read_text(), parse_float=str)
    b_ame = {(int(e["Z"]), int(e["N"])): mp.mpf(e["binding_energy_total_keV"]) / 1000
             for e in ame["entries"] if e.get("binding_energy_total_keV") is not None}
    scored = sorted({(z, n) for _nm, z, n in mtc.ISOTOPES
                     if z + n >= 2 and b_ame.get((z, n), mp.mpf(0)) > 0}, key=lambda t: (t[0] + t[1], t[0]))
    by_a: dict[int, list] = {}
    for z, n in scored:
        by_a.setdefault(z + n, []).append((z, n))
    sample = [t for t in scored if t[0] + t[1] <= 16]
    for a in sorted(by_a):
        if a > 16 and a % 10 == 0:
            zs = sorted(by_a[a])
            sample.append(zs[(len(zs) - 1) // 2])
    print(f"sample {len(sample)} nuclides", flush=True)

    rows = []
    for z, n in sample:
        a = z + n
        C = Cells(ev, a)
        zl = min(z, n)
        is_p = C.production_isp(zl)
        s_prod = C.total(is_p)
        if a <= 16:
            best = None
            for prot in itertools.combinations(range(a), zl):
                ip = [False] * a
                for x in prot:
                    ip[x] = True
                v = C.total(ip)
                best = v if best is None or v > best else best
            s_gs, steps, cap, exact = best, None, False, True
        else:
            g, steps, cap = ascend(C, is_p)
            s_gs, exact = s_prod + g, False
        rows.append({"Z": z, "N": n, "S": s_prod, "S_gs": s_gs, "steps": steps, "cap": cap, "exact": exact,
                     "E_C": mp.mpf(coulomb_energy_mev(z, a)), "B_AME": b_ame[(z, n)]})
        print(f"Z={z} N={n} S={mp.nstr(s_prod, 8)} S_gs={mp.nstr(s_gs, 8)} "
              f"gain={mp.nstr((s_gs - s_prod) / s_prod * 100, 4)}% steps={steps} cap={cap} {time.time()-t0:.0f}s",
              flush=True)

    st = ShellTerm(m_p, q)
    st.prefetch([(r["Z"], r["N"], r[k] - r["E_C"]) for r in rows for k in ("S", "S_gs")])
    for r in rows:
        r["B_prod"] = r["S"] - r["E_C"] + mp.mpf(st.delta_b(r["Z"], r["N"], r["S"] - r["E_C"]))
        r["B_gs"] = r["S_gs"] - r["E_C"] + mp.mpf(st.delta_b(r["Z"], r["N"], r["S_gs"] - r["E_C"]))

    def stats(sel, key):
        if not sel:
            return None
        e = [(r[key] - r["B_AME"]) / r["B_AME"] * 100 for r in sel]
        return {"n": len(sel), "mean_signed_pct": fmt(mp.fsum(e) / len(e), 10),
                "mean_abs_pct": fmt(mp.fsum(abs(x) for x in e) / len(e), 10)}

    summary = {}
    for label, sel in [("all", rows)] + [(band_of(lo), [r for r in rows if lo <= r["Z"] + r["N"] <= hi])
                                         for lo, hi in BANDS]:
        summary[label] = {"production": stats(sel, "B_prod"), "ground_state": stats(sel, "B_gs")}
    print(json.dumps(summary, indent=1), flush=True)
    out = {
        "schema": "ground-state-strong-readout/v1",
        "preregistration": "computations/probes/averaged_strong_readout_budget/PREREGISTRATION.md (Addendum 3)",
        "note": "A > 16 values are local maxima from production's placement: lower bounds on S_gs.",
        "summary": summary,
        "rows": [{"Z": r["Z"], "N": r["N"], "exact": r["exact"], "steps": r["steps"], "hit_cap": r["cap"],
                  "S_MeV": fmt(r["S"], 15), "S_gs_MeV": fmt(r["S_gs"], 15),
                  "B_prod_MeV": fmt(r["B_prod"], 12), "B_gs_MeV": fmt(r["B_gs"], 12),
                  "B_AME_MeV": fmt(r["B_AME"], 12)} for r in rows],
        "wall_seconds": int(time.time() - t0),
    }
    from qou_substrate.constants import Q_50_DIGIT_STR as _Q0_STAMP  # noqa: E402
    out.update({"q0Anchor": "proton", "q0Value": _Q0_STAMP,
                 "q0AnchorReason": "evaluates at mtc.q_at, the proton default"})
    from witness_base import WitnessBuilder as _WB_prov  # noqa: E402  provenance (bean qou-7aum)
    _WB_prov.stamp_staleness_metadata(out, script_path=__file__, engine=out.get("engine") or "python")
    (HERE / "ground-state-readout.witness.json").write_text(json.dumps(out, indent=1) + "\n")
    print(f"done {time.time()-t0:.0f}s", flush=True)


if __name__ == "__main__":
    main()

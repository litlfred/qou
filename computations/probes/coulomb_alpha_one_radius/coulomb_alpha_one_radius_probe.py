#!/usr/bin/env python3
"""One radius law for Coulomb and α? Plus quasi-spin preformation ratios.

Preregistered in PREREGISTRATION.md (same directory), committed before this file.
Beans qou-usft, qou-q0gw. AME2020 / NUBASE2020 are the comparison boundary only:
no measured value enters a predicted number.

Part R: the Coulomb cell c = q₀² (owner-confirmed 2026-12-04, Conditional on
CellFibreSteps) and the α-WKB FCC packing radius r₀ = (3/(4π√2))^{1/3}(3/2)λ̄_π are
swapped between the two sectors.
Part P: S ∝ W_p·W_n, W(N, Ω) = N(Ω − N + 1) (quasi-spin pair removal); ratios only.
"""
from __future__ import annotations

import importlib.util
import json
import sys
from pathlib import Path
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default, WitnessBuilder as _WB
from qou_substrate.witness import q0_stamped  # noqa: E402

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[2]
for p in (_ROOT / "tools" / "qou-substrate" / "python", _ROOT / "computations",
          _ROOT / "computations" / "substrate"):
    if str(p) not in sys.path:
        sys.path.insert(0, str(p))

import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402

WORK_DPS = 50
set_compute_dps(WORK_DPS)
set_compute_dps(WORK_DPS)


def _load(name: str, path: Path):
    spec = importlib.util.spec_from_file_location(name, path)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


ALPHA = _load("alpha_n126", _ROOT / "computations" / "probes" /
              "alpha_decay_n126_and_derived_qalpha" / "alpha_decay_n126_qalpha_probe.py")
set_compute_dps(WORK_DPS)
import coulomb_energy as CE  # noqa: E402
import mirror_nuclei_coulomb_systematics as MIR  # noqa: E402
set_compute_dps(WORK_DPS)


def main() -> int:
    q0 = q_at(dps=WORK_DPS)
    one, two, three, four = (mp.mpf(k) for k in (1, 2, 3, 4))
    c_cell = q0 ** 2
    hbar_c = (codata("Planck constant").value / (2 * mp.pi)
              * codata("speed of light in vacuum").value
              / (codata("elementary charge").value * mp.mpf("1e6"))) * mp.mpf("1e15")
    c_fm_s = codata("speed of light in vacuum").value * mp.mpf("1e15")
    m_e = codata("electron mass energy equivalent in mev").value
    u = codata("atomic mass constant energy equivalent in mev").value
    lam_pi = hbar_c / ALPHA.M_PI_CHARGED_MEV
    c_fcc = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * three / two
    alpha_q = one / ALPHA.solve_form_c_alpha_inv(q0)
    out: dict = {"q0": fmt(q0, dps=30), "c_cell_q0sq": fmt(c_cell, dps=30),
                 "c_fcc": fmt(c_fcc, dps=30), "ratio_cell_over_fcc": fmt(c_cell / c_fcc, dps=30)}

    # ---------------- Part R2/R3: mirror Coulomb ----------------
    mir = []
    for nm, z1, z2, A in MIR.PAIRS:
        split = MIR.split_ame(z1, z2, A)
        dec1 = mp.mpf(CE.mirror_displacement_mev(z2, z1, A, cell="one"))  # c = 1 numerator (default is now q0sq)
        row = {"pair": nm, "A": A, "split_AME": split}
        for lab, c in (("c1", one), ("q0sq", c_cell), ("fcc", c_fcc)):
            row["dEC_" + lab] = dec1 / c
            row["err_" + lab] = dec1 / c / split - 1
        row["c_req"] = dec1 / split          # ΔE_C ∝ 1/c
        mir.append(row)

    # ---------------- Part R1/R3: α WKB ----------------
    ame = ALPHA.load_ame2020_by_za(ALPHA.AME_JSON_PATH)
    ea = ame[(2, 4)]
    m_alpha = four * u + mp.mpf(ea["mass_excess_keV"]) / 1000 - two * m_e
    wkb = []
    for name, zp, ap, hl, unit, _note in ALPHA.NUBASE2020_ALPHA_EMITTERS:
        zd, ad = zp - 2, ap - 4
        ep, ed = ame[(zp, ap)], ame[(zd, ad)]
        Q = (mp.mpf(ep["mass_excess_keV"]) - mp.mpf(ed["mass_excess_keV"])
             - mp.mpf(ea["mass_excess_keV"])) / 1000
        m_d = ad * u + mp.mpf(ed["mass_excess_keV"]) / 1000 - zd * m_e
        mu = m_d * m_alpha / (m_d + m_alpha)
        t_exp = mp.mpf(hl) * mp.mpf(unit)
        row = {"emitter": name, "Z": zp, "A": ap, "Q_AME": Q, "T_exp": t_exp}
        for lab, c in (("fcc", c_fcc), ("q0sq", c_cell), ("c1", one)):
            w = ALPHA.gamow_wkb_half_life_s(zd, ad, Q, mu, c * lam_pi, alpha_q, hbar_c, c_fm_s)
            row["dex_" + lab] = mp.log10(w["T_half_s"] / t_exp) if w else None
        # touching coefficient needed at S = 1 (bisection on log T)
        f = lambda c: mp.log10(ALPHA.gamow_wkb_half_life_s(  # noqa: E731
            zd, ad, Q, mu, c * lam_pi, alpha_q, hbar_c, c_fm_s)["T_half_s"] / t_exp)
        lo, hi = mp.mpf("0.3"), mp.mpf("1.6")
        if ALPHA.gamow_wkb_half_life_s(zd, ad, Q, mu, hi * lam_pi, alpha_q, hbar_c, c_fm_s) is None:
            hi = mp.mpf("1.2")
        if f(lo) > 0 > f(hi):
            for _ in range(200):
                mid = (lo + hi) / 2
                lo, hi = (mid, hi) if f(mid) > 0 else (lo, mid)
            row["c_touch_req_S1"] = (lo + hi) / 2
        else:
            row["c_touch_req_S1"] = None
        row["S_req_fcc"] = mp.mpf(10) ** row["dex_fcc"] if row["dex_fcc"] is not None else None
        wkb.append(row)

    # ---------------- Part P: quasi-spin ratios ----------------
    W = lambda N, Om: mp.mpf(N) * (Om - N + 1)  # noqa: E731
    qs = {"210Po": W(1, 5) * W(1, 1), "212Po": W(1, 5) * W(1, 5), "214Po": W(1, 5) * W(2, 5)}
    mj = {"210Po": mp.mpf(1) / 10 * mp.mpf(1) / 2, "212Po": mp.mpf(1) / 100,
          "214Po": mp.mpf(1) / 10 * (mp.mpf(2) * 4 / (2 * 25))}
    sreq = {r["emitter"]: r["S_req_fcc"] for r in wkb}
    P = []
    for x in ("212Po", "214Po"):
        emp = sreq[x] / sreq["210Po"]
        P.append({"emitter": x, "ratio_qs": qs[x] / qs["210Po"], "ratio_mj": mj[x] / mj["210Po"],
                  "ratio_emp": emp,
                  "dex_qs": mp.log10(qs[x] / qs["210Po"] / emp),
                  "dex_mj": mp.log10(mj[x] / mj["210Po"] / emp)})
    kappa_210 = sreq["210Po"] / qs["210Po"]

    # ---------------- checks (as preregistered) ----------------
    heavy = [r for r in wkb if r["Z"] >= 80]
    R1 = all(r["dex_q0sq"] is None or r["dex_fcc"] - r["dex_q0sq"] > mp.mpf("1.5") for r in heavy)
    m3 = next(r for r in mir if r["A"] == 3)
    m39 = next(r for r in mir if r["A"] == 39)
    R2 = m3["err_fcc"] > mp.mpf("0.40") and abs(m39["err_fcc"]) < mp.mpf("0.15")
    creq = [r["c_req"] for r in mir]
    R3 = all(creq[i + 1] <= creq[i] * mp.mpf("1.05") for i in range(len(creq) - 1))
    P1 = all(abs(p["dex_qs"]) < mp.mpf("0.30") for p in P)
    P2 = abs(next(p for p in P if p["emitter"] == "212Po")["dex_mj"]) > 1
    checks = {"R1_cell_fails_as_touching_radius": R1, "R2_fcc_overshoots_3H_and_fits_39K": R2,
              "R3_c_req_nonincreasing": R3, "P1_quasispin_ratios_within_0p3dex": P1,
              "P2_mayer_jensen_ratio_misses_by_1dex": P2}

    def s(v):
        return None if v is None else (fmt(v, dps=12) if isinstance(v, mp.mpf) else v)
    out["mirror"] = [{k: s(v) for k, v in r.items()} for r in mir]
    out["wkb"] = [{k: s(v) for k, v in r.items()} for r in wkb]
    out["preformation_ratios"] = [{k: s(v) for k, v in r.items()} for r in P]
    out["kappa_from_210Po_comparison_only"] = s(kappa_210)
    out["checks"] = checks

    print(f"q0^2 = {mp.nstr(c_cell, 8)}  c_fcc = {mp.nstr(c_fcc, 8)}  ratio = {mp.nstr(c_cell / c_fcc, 6)}")
    print("\nMirror ΔE_C error vs AME  (c=1 | c=q0² | c=fcc)   c_req")
    for r in mir:
        print(f"  {r['pair']:<10} {mp.nstr(100*r['err_c1'],4):>8}% {mp.nstr(100*r['err_q0sq'],4):>8}% "
              f"{mp.nstr(100*r['err_fcc'],4):>8}%   {mp.nstr(r['c_req'],5)}")
    print("\nWKB log10(T/T_exp)  (fcc | q0² | c=1)   c_touch needed at S=1")
    for r in wkb:
        f6 = lambda v: "  n/a " if v is None else mp.nstr(v, 4)  # noqa: E731
        print(f"  {r['emitter']:<6} {f6(r['dex_fcc']):>8} {f6(r['dex_q0sq']):>8} {f6(r['dex_c1']):>8}"
              f"   {f6(r['c_touch_req_S1'])}")
    print("\nPreformation ratios vs 210Po  (quasi-spin | MJ | empirical)  dex(qs) dex(MJ)")
    for p in P:
        print(f"  {p['emitter']}  {mp.nstr(p['ratio_qs'],4)} | {mp.nstr(p['ratio_mj'],4)} | "
              f"{mp.nstr(p['ratio_emp'],4)}   {mp.nstr(p['dex_qs'],3)}  {mp.nstr(p['dex_mj'],3)}")
    print(f"\nkappa (210Po, comparison only) = {mp.nstr(kappa_210, 6)}")
    print("\nchecks:", json.dumps(checks, indent=1, default=_mpf_json_default))
    (_HERE / "coulomb-alpha-one-radius.witness.json").write_text(
        json.dumps(_WB.stamp_staleness_metadata(q0_stamped({"id": "coulomb-alpha-one-radius", "prereg": "PREREGISTRATION.md",
                    "dps": WORK_DPS, "data": out}, "proton"), script_path=__file__, engine="mpmath", q0_anchor="proton"), indent=1, ensure_ascii=False, default=_mpf_json_default) + "\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

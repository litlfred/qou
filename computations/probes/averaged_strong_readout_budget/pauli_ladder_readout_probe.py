"""Corpus Pauli kinetic term added to the ground-state readout (PREREGISTRATION.md Addendum 9).

B9 = B - ladder_shift(N, Z), with ladder_shift copied from computations/pauli_ladder_conditional.py
(exact rational ladder times eps_F at the FCC density). Reads the B values already recorded in
isobar-coulomb.witness.json and ground-state-exact-maximum-rescore.witness.json; recomputes nothing else.

    python3 -u pauli_ladder_readout_probe.py
"""
from __future__ import annotations

import json
import sys
from fractions import Fraction
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import averaged_strong_readout_probe as base  # noqa: E402
from averaged_strong_readout_probe import mp, fmt, set_compute_dps  # noqa: E402
from isobar_coulomb_probe import ols3  # noqa: E402
from coulomb_energy import HBAR_C_MEV_FM, R0_FM  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

BANDS = [("A_17_to_56", 17, 56), ("A_57_to_150", 57, 150), ("A_151_plus", 151, 10_000)]


def ladder(n: int, d: Fraction) -> Fraction:
    m = n // 2
    return d * m * (m - 1) if n % 2 == 0 else d * m * m


def ladder_coeff(n_n: int, z: int) -> Fraction:
    """Exact rational c with ladder_shift = eps_F * c (pauli_ladder_conditional.ladder_shift)."""
    a = n_n + z
    d = Fraction(8, 3 * a)
    m_ref = Fraction(a, 4)
    c = ladder(n_n, d) + ladder(z, d) - 2 * d * m_ref * (m_ref - 1)
    if a >= 4 and n_n == z and z % 2:
        c += d / 2
    return c


def fr(c: Fraction):
    return mp.mpf(c.numerator) / c.denominator


def main():
    set_compute_dps(base.COMPUTE_DPS)
    s = json.loads((base.ROOT / "computations/mass-table-comprehensive.witness.json").read_text())["data"]["summary"]
    m_n = (mp.mpf(s["m_p_pred_MeV"]) + mp.mpf(s["m_n_pred_MeV"])) / 2
    r0 = mp.cbrt(3 / (4 * mp.pi * mp.sqrt(2))) * mp.mpf(3) / 2 * mp.mpf(R0_FM)
    eps_f = mp.cbrt(9 * mp.pi / 8) ** 2 * mp.mpf(HBAR_C_MEV_FM) ** 2 / (2 * m_n * r0 ** 2)
    a_kin = eps_f / 3
    print("eps_F", mp.nstr(eps_f, 12), "a_kin", mp.nstr(a_kin, 12), flush=True)

    iso = json.loads((HERE / "isobar-coulomb.witness.json").read_text())
    rows = [{k: (mp.mpf(v) if k.endswith("_MeV") else v) for k, v in r.items()} for r in iso["rows"]]
    for r in rows:
        r["A"] = r["Z"] + r["N"]
        r["L"] = eps_f * fr(ladder_coeff(r["N"], r["Z"]))
    isobars = sorted({r["A"] for r in rows})
    isobar = {}
    for arm in ("P", "G"):
        out = {}
        for tag, sub in (("before", 0), ("after", 1)):
            kap, asy = {}, {}
            for a in isobars:
                sel = [r for r in rows if r["A"] == a]
                y = [r["B_AME_MeV"] - (r["B_" + arm + "_MeV"] - sub * r["L"]) for r in sel]
                _c0, k, ka = ols3(y, [r["E_C_MeV"] for r in sel], [mp.mpf((r["N"] - r["Z"]) ** 2) / a for r in sel])
                kap[a], asy[a] = k, ka
            out[tag] = {"mean_kappa": fmt(mp.fsum(kap.values()) / len(kap), 6),
                        "mean_asym_coeff_MeV": fmt(mp.fsum(asy.values()) / len(asy), 6),
                        "asym_coeff_by_A": {str(a): fmt(v, 6) for a, v in asy.items()},
                        "kappa_by_A": {str(a): fmt(v, 6) for a, v in kap.items()}}
        shift = mp.mpf(out["after"]["mean_asym_coeff_MeV"]) - mp.mpf(out["before"]["mean_asym_coeff_MeV"])
        c9 = mp.mpf(out["after"]["mean_asym_coeff_MeV"])
        out["P1_shift_MeV"] = fmt(shift, 6)
        out["P1_pass"] = bool(abs(shift - a_kin) <= 2)
        out["verdict"] = ("CLOSES" if abs(c9) <= 5 else "PARTLY CLOSES" if abs(c9) <= 15 else "DOES NOT CLOSE")
        isobar[arm] = out
        print(arm, json.dumps(out), flush=True)

    resc = json.loads((HERE / "ground-state-exact-maximum-rescore.witness.json").read_text())["rows"]
    bands = {}
    brow = []
    for r in resc:
        z, n = r["Z"], r["N"]
        a = z + n
        b, be = mp.mpf(r["B_best_MeV"]), mp.mpf(r["B_AME_MeV"])
        b9 = b - eps_f * fr(ladder_coeff(n, z))
        brow.append({"Z": z, "N": n, "B_best_MeV": fmt(b, 12), "B9_MeV": fmt(b9, 12), "B_AME_MeV": fmt(be, 12)})
        for name, lo, hi in BANDS:
            if lo <= a <= hi:
                bands.setdefault(name, []).append(((b - be) / be, (b9 - be) / be))
    band_out = {}
    for name, v in bands.items():
        n = len(v)
        band_out[name] = {"count": n,
                          "before_mean_abs_pct": fmt(100 * mp.fsum(abs(x[0]) for x in v) / n, 6),
                          "after_mean_abs_pct": fmt(100 * mp.fsum(abs(x[1]) for x in v) / n, 6),
                          "before_signed_pct": fmt(100 * mp.fsum(x[0] for x in v) / n, 6),
                          "after_signed_pct": fmt(100 * mp.fsum(x[1] for x in v) / n, 6)}
    print(json.dumps(band_out, indent=1), flush=True)
    out = {"schema": "pauli-ladder-readout-probe/v1",
           "preregistration": "computations/probes/averaged_strong_readout_budget/PREREGISTRATION.md (Addendum 9)",
           "source_term": "computations/pauli_ladder_conditional.py ladder_shift (Conditional; radius law a Reading)",
           "q0Anchor": iso["q0Anchor"], "q0Value": iso["q0Value"],
           "eps_F_MeV": fmt(eps_f, 30), "a_kin_MeV": fmt(a_kin, 30),
           "isobar": isobar, "bands": band_out, "band_rows": brow}
    atomic_write_json(HERE / "pauli-ladder-readout.witness.json", out, indent=1)  # fills engine/scriptFile/commitSha (I14)


if __name__ == "__main__":
    main()

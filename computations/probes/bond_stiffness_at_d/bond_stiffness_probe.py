#!/usr/bin/env python3
"""Stiffness of the strand-pair bond at d (bean qou-mbfv). See PREREGISTRATION.md. mpmath."""
from __future__ import annotations
from qou_substrate.witness import _mpf_strict_json_default
from qou_substrate.witness import q0_stamped  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
import json
from pathlib import Path
import mpmath as mp
set_compute_dps(50)
_HERE = Path(__file__).resolve().parent
MPI = mp.mpf("139.57039")      # CAL-3 proxy, MeV (comparison/unit only)
MN_OVER_MPI = mp.mpf("938.919") / MPI  # comparison value, premise B3
n = lambda x, k=6: mp.nstr(x, k)  # noqa: E731


def hw(eps, d_over_lam, mn_over_mpi=MN_OVER_MPI):
    """sqrt(hbar^2 |V''(d)| / mu), lengths in lambda, energies in MeV. V = -eps exp(-2 r/lam)."""
    kappa_lam2 = 4 * eps * mp.exp(-2 * d_over_lam)          # |V''| * lam^2
    hb2_over_mu_lam2 = MPI ** 2 / (MPI * mn_over_mpi / 2)    # (hbar c/lam)^2 / (mu c^2)
    return mp.sqrt(kappa_lam2 * hb2_over_mu_lam2)


def main():
    out = {"id": "bond-stiffness-at-d", "prereg": "PREREGISTRATION.md", "rows": {}}
    # S1 numeric check of sign on a grid
    vp = all((2 / mp.mpf(1)) * mp.exp(-2 * r) > 0 for r in [mp.mpf(i) / 10 for i in range(1, 60)])
    vpp = all(-4 * mp.exp(-2 * r) < 0 for r in [mp.mpf(i) / 10 for i in range(1, 60)])
    lit = 41 / mp.cbrt(3)
    # d* from its producer, not a 7-digit paste (bean qou-q5pf).
    dstar = mp.mpf(json.loads((_HERE.parent / "bond_length_d_derivation" / "bond-length-d.witness.json")
                              .read_text())["d_star_R2"])
    for dl, d in (("3/2", mp.mpf(3) / 2), ("d*", dstar)):
        for el, eps in (("m_pi", MPI), ("hbar_c/d", MPI / d)):
            w = hw(eps, d)
            mu = MPI * MN_OVER_MPI / 2
            sig = mp.sqrt(MPI ** 2 / (2 * mu * w))   # sigma0/lam = sqrt(hbar^2/(2 mu w))/lam
            out["rows"][f"d={dl},eps={el}"] = {"hbar_omega_MeV": n(w), "over_41_A^-1/3_at_A3": n(w / lit), "sigma0_over_lam": n(sig)}
            print(dl, el, "hw=", n(w), "MeV  ratio to 41A^-1/3(A=3)=", n(w / lit), " sigma0/lam=", n(sig))
    r = out["rows"]
    out["checks"] = {
        "S1_monotone_antispring": bool(vp and vpp),
        "S2_within_1p5_of_lit_A3": bool(mp.mpf(2) / 3 < mp.mpf(r["d=3/2,eps=m_pi"]["over_41_A^-1/3_at_A3"]) < mp.mpf(3) / 2),
        "S3_unit_choice_changes_gt30pct": bool(abs(mp.mpf(r["d=3/2,eps=hbar_c/d"]["hbar_omega_MeV"]) / mp.mpf(r["d=3/2,eps=m_pi"]["hbar_omega_MeV"]) - 1) > mp.mpf("0.3")),
        "S4_sigma0_below_half_lam": bool(mp.mpf(r["d=3/2,eps=m_pi"]["sigma0_over_lam"]) < mp.mpf("0.5")),
    }
    print(json.dumps(out["checks"], indent=1, default=_mpf_strict_json_default))
    from qou_substrate.witness import WitnessBuilder as _WB
    _payload = q0_stamped(out, "independent", "constants (m_pi, m_N) and exp(-2d) only; never reads q0")
    _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="independent")
    (_HERE / "bond-stiffness.witness.json").write_text(json.dumps(_payload, indent=1, default=_mpf_strict_json_default) + "\n")


main()

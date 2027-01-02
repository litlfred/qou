"""Alpha half-lives for the two site placements of the daughter nucleus.

The rows of the scorecard that use `def:prolate-fcc-quadrupole-wkb` read the deformation of the
daughter from the polar placement above 208 nucleons. The tetrahedral binding energy of the same
nucleus uses the radial placement. Neither follows from the axioms, and no distance bound of the
polar placement is singled out (`QOU.Nuclear.PolarBoundFree.exists_bound_with_other_placement`), so
this probe computes the rows for both. Only the deformation changes: decay energies, reduced masses
and preformation factors are read from the production witness. It also evaluates the tetrahedral
binding on both placements.

No version is selected here.
"""
from __future__ import annotations

import json
import sys
from itertools import combinations
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parent.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/nuclear",
    "computations/probes",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402

from _precision import fmt, set_compute_dps  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from q_parameter import Q_50_DIGIT_STR, q_at  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from radial_star_qalpha_and_prolate_wkb_probe import (  # noqa: E402
    build_polar_valence_fcc_ordering,
    cluster_inertia_quadrupole_85dps,
    froman_prolate_wkb_half_life,
)
from simplicial_regime_topological_splice_probe import evaluate_sites_certified  # noqa: E402
from tetrahedral_3d_simplicial_binding import (  # noqa: E402
    TetrahedralSimplicialEvaluator,
    build_fcc_shell_ordering,
    solve_form_c_alpha,
)
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 110
SOURCE = REPO / "computations/nuclear/alpha-spectrum-preformation.witness.json"
LEVELS = {"CK": "S_BCS_30sub_CK", "RMF": "S_BCS_30sub_RMF"}
BOUND = ((90, 230), (90, 234))


def median(xs: list[mp.mpf]) -> mp.mpf:
    s, n = sorted(xs), len(xs)
    return s[n // 2] if n % 2 else (s[n // 2 - 1] + s[n // 2]) / 2


def main() -> int:
    set_compute_dps(WORK_DPS)
    q0 = q_at(WORK_DPS)
    alpha = solve_form_c_alpha(q0)
    c_light = codata("speed of light in vacuum").value
    hbar_c = (
        codata("Planck constant").value / (2 * mp.pi) * c_light
        / (codata("elementary charge").value * mp.mpf("1e6")) * mp.mpf("1e15")
    )
    c_fm = c_light * mp.mpf("1e15")
    r0 = mp.cbrt(3 / (4 * mp.pi * mp.sqrt(2))) * mp.mpf(3) / 2 * hbar_c / mp.mpf(str(M_PI_PM_MEV_VALIDATION))

    radial = build_fcc_shell_ordering(260)
    polar = build_polar_valence_fcc_ordering(radial, core_a=208, max_a=252)
    emitters = json.loads(SOURCE.read_text(encoding="utf-8"), parse_float=str)["data"]["emitters_13"]

    def beta2(sites, a: int) -> mp.mpf:
        return cluster_inertia_quadrupole_85dps(sites[:a])["beta2_FCC"]

    rows: dict[str, dict] = {}
    dex: dict[tuple[str, str], dict[str, mp.mpf]] = {(l, v): {} for l in LEVELS for v in ("polar", "radial")}
    worst = mp.mpf(0)
    for name, r in emitters.items():
        z_d, a_d = int(r["Z"]) - 2, int(r["A"]) - 4
        t_exp = mp.mpf(r["T_half_exp_s"])
        row = {}
        for version, sites in (("polar", polar), ("radial", radial)):
            b2 = beta2(sites, a_d)
            t = froman_prolate_wkb_half_life(
                z_d, a_d, mp.mpf(r["Q_alpha_exp_MeV"]), mp.mpf(r["mu_reduced_QOU_MeV"]), b2, r0, alpha, hbar_c, c_fm
            )["T_half_prolate_s"]
            if version == "polar":
                worst = max(worst, abs(t / mp.mpf(r["T_half_prolate_bare_s"]) - 1))
            row[version] = {"daughter_beta2": fmt(b2), "T_half_bare_s": fmt(t)}
            for level, key in LEVELS.items():
                d = mp.log10(t / mp.mpf(r[key]) / t_exp)
                dex[level, version][name] = d
                row[version][f"T_half_{level}_s"] = fmt(t / mp.mpf(r[key]))
                row[version][f"dex_{level}"] = fmt(d)
        rows[name] = row

    cohorts = {
        "canonical_6": [n for n, r in emitters.items() if r["in_canonical_6"]],
        "extended_12": [n for n in emitters if n != "234U"],
    }
    summary = {
        f"{c}_{level}_{version}": {
            "mean_abs_dex": fmt(mp.fsum(abs(v[n]) for n in names) / len(names)),
            "median_abs_dex": fmt(median([abs(v[n]) for n in names])),
        }
        for c, names in cohorts.items()
        for (level, version), v in dex.items()
    }

    m_p, _ = proton_neutron_mass_mev()
    ev = TetrahedralSimplicialEvaluator(q0, mp.mpf(str(M_E_MEV)), m_p, max_a=240)
    binding, radial_binds_more = {}, True
    for z, a in BOUND:
        vals = {}
        for version, sites in (("polar", polar), ("radial", radial)):
            s = list(sites[:a])
            bonds = sum(sum((x - y) ** 2 for x, y in zip(p, q)) == 2 for p, q in combinations(s, 2))
            vals[version] = (bonds, mp.mpf(evaluate_sites_certified(ev, s, z)["b_pred_beta_MeV"]))
        binding[f"Z{z}_A{a}"] = {v: {"bonds": n, "binding_MeV": fmt(b)} for v, (n, b) in vals.items()}
        radial_binds_more &= vals["radial"][1] > vals["polar"][1]

    wb = WitnessBuilder("alpha-decay-shape-versions", engine="mpmath", output_dir=HERE)
    wb.set_description(
        "Alpha half-lives with the daughter's deformation read from the polar placement and from the radial "
        "placement of the tetrahedral binding energy; both versions are reported and none is selected."
    )
    wb.add_data("emitters", rows)
    wb.add_data("cohorts", summary)
    wb.add_data("tetrahedral_binding_of_both_placements", binding)
    wb.add_data("selected", None)
    wb.add_assertion("polar_version_reproduces_production", fmt(worst), "0", "1e-80",
                     source="computations/nuclear/alpha-spectrum-preformation.witness.json")
    wb.add_assertion("radial_placement_binds_more", int(radial_binds_more), 1, 0,
                     source="tetrahedral_3d_simplicial_binding.TetrahedralSimplicialEvaluator")
    print(f"witness -> {wb.save(extra={'q0Anchor': 'proton', 'q0Value': Q_50_DIGIT_STR})}")
    for k, v in summary.items():
        print(k, mp.nstr(mp.mpf(v["mean_abs_dex"]), 4), mp.nstr(mp.mpf(v["median_abs_dex"]), 4))
    print({k: {v: mp.nstr(mp.mpf(x["binding_MeV"]), 7) for v, x in b.items()} for k, b in binding.items()})
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())

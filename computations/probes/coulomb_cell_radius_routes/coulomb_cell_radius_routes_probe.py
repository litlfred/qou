"""Routes to the Coulomb cell radius c (R = c·λ̄_π·A^{1/3}); pre-registered in
preregistration.md (same directory). mpmath 50 dps, proton pin. Comparison values (AME)
enter only the comparison block and the c-needed diagnostic; nothing is selected."""
from __future__ import annotations

import json
import sys
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
for p in (COMP / "substrate", COMP, COMP / "probes"):
    sys.path.insert(0, str(p))
import coulomb_energy as ce  # noqa: E402
from q_parameter import Q_50_DIGIT_STR  # noqa: E402
from canonical_mass import nucleon_mass_mev  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps(max(50, mp.mp.dps))
q0 = mp.mpf(Q_50_DIGIT_STR)
SQ35 = mp.sqrt(mp.mpf(3) / 5)
LPI = ce.LAMBDA_BAR_PI_FM
M_PI = mp.mpf("139.57039")                      # CAL-3 proxy, as in coulomb_energy
M_N = mp.mpf(str(nucleon_mass_mev("p")))        # model proton mass (canonical facade)
from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
KAPPA = 2 * 8 * mp.catalan * +_CODATA_M_E * mp.log(q0)   # = 9-strand Q_n
qh = json.loads((COMP / "probes" / "coulomb-shape-factor-qbessel-probe.witness.json").read_text())
RHO0 = mp.mpf(str(qh["data"]["rows"]["primary_nu_half_p_1_over_q0"]["r_rms"]))

routes = {
    "R1 lattice unit = lambda_bar_pi": RHO0 / SQ35,
    "R2 lattice unit = hbar c / m_N": RHO0 * (M_PI / M_N) / SQ35,
    "R2' no lattice, c = m_pi/m_N": M_PI / M_N,
    "R3 Casimir gap r_p = 1.345 fm (audit 11-27 s9)": mp.mpf("1.345") / (SQ35 * LPI),
    "R4 one pion volume per strand, c^3 = 3": mp.cbrt(3),
    "arm B c^3 = 3/2 (non-blind, recorded)": mp.cbrt(mp.mpf(3) / 2),
    # R5: two meridian steps in the exceptional divisor, holonomy q per step (audit s4-s5).
    # Conjecture class QOU.Nuclear.CoulombCellFibreSteps.CellFibreSteps. Non-blind.
    "R5 two divisor steps, c = q0^2 (CellFibreSteps)": q0 ** 2,
    "main c = 1 (placeholder)": mp.mpf(1),
}

# Model pieces at c = 1 (derived shape, PR #11007). E_C ∝ 1/c.
dEC_3H = ce.mirror_displacement_mev(2, 1, 3, cell="one")
dEC_14C = ce.mirror_displacement_mev(7, 6, 14, cell="one")
twist_14C = mp.mpf("1.5627985")   # from nuclear-qbeta-binding-pieces witness (κ·Δ[T(T+1)])
wit = json.loads((COMP / "probes" / "nuclear_qbeta_binding" / "nuclear-qbeta-binding-pieces.witness.json").read_text())

# COMPARISON ONLY
AME_3H = mp.mpf("0.76375488")
AME_Q14C = mp.mpf("0.156476")
PAIRS = [("3H/3He", 3, 1, "0.76375488"), ("7Li/7Be", 7, 3, "1.64392"), ("11B/11C", 11, 5, "2.7636"),
         ("13C/13N", 13, 6, "3.003"), ("15N/15O", 15, 7, "3.5367")]

checks = []
print(f"rho0 (0s lattice rms) = {mp.nstr(RHO0, 12)};  lambda_bar_pi = {mp.nstr(LPI, 10)} fm;  m_N(model) = {mp.nstr(M_N, 10)}")
print(f"kappa = Q_n(9-strand) = {mp.nstr(KAPPA, 10)} MeV; dE_C(3H,c=1) = {mp.nstr(dEC_3H, 8)}; dE_C(14C,c=1) = {mp.nstr(dEC_14C, 8)}\n")
rows = {}
print(f"{'route':48s} {'c':>8s} {'dE_C 3H':>9s} {'3H err':>8s} {'Q(3H)':>9s} {'Q(14C)':>9s}   [AME Q: 3H 0.018591, 14C 0.156476]")
for name, c in routes.items():
    d3 = dEC_3H / c
    q14 = KAPPA - (dEC_14C / c - twist_14C)
    q3 = KAPPA - d3
    rows[name] = {"c": mp.nstr(c, 30), "dEC_3H": mp.nstr(d3, 20), "err_3H_pct": mp.nstr(100 * (d3 / AME_3H - 1), 6),
                  "Q_3H_MeV": mp.nstr(q3, 12), "Q_14C_MeV": mp.nstr(q14, 12)}
    print(f"{name:48s} {mp.nstr(c,6):>8s} {mp.nstr(d3,5):>9s} {mp.nstr(100*(d3/AME_3H-1),3):>7s}% {mp.nstr(q3,4):>9s} {mp.nstr(q14,4):>9s}")

print("\nDIAGNOSTIC (comparison only): c each mirror pair would need, derived shape")
need = {}
for name, A, zl, d in PAIRS:
    c_n = ce.mirror_displacement_mev(zl + 1, zl, A, cell="one") / mp.mpf(d)
    need[name] = mp.nstr(c_n, 12)
    print(f"  {name:9s} A={A:2d}  c_needed = {mp.nstr(c_n, 6)}")
c14 = dEC_14C / (KAPPA - AME_Q14C + twist_14C)
need["14C Q_beta"] = mp.nstr(c14, 12)
print(f"  14C Q_beta   c_needed = {mp.nstr(c14, 6)}  (with the kappa twist as is)")

# R5 over the full mirror-systematics set (same pairs/splits as
# mirror-nuclei-coulomb-systematics.witness.json). COMPARISON ONLY.
mir = json.loads((COMP / "mirror-nuclei-coulomb-systematics.witness.json").read_text())["data"]["mirror_pairs"]
C5 = q0 ** 2
r5_rows, r5_ratios = [], []
for pr in mir:
    A = int(pr["A"]); zl = {3: 1, 7: 3, 11: 5, 13: 6, 15: 7, 23: 11, 27: 13, 39: 19}[A]
    model = ce.mirror_displacement_mev(zl + 1, zl, A, cell="one") / C5
    ratio = mp.mpf(pr["split_AME"]) / model
    r5_ratios.append(ratio)
    r5_rows.append({"pair": pr["pair"], "A": A, "dEC_model_MeV": mp.nstr(model, 20),
                    "split_AME_MeV": pr["split_AME"], "ratio_split_over_model": mp.nstr(ratio, 20)})
n5 = mp.mpf(len(r5_ratios))
r5_mean = mp.fsum(r5_ratios) / n5
r5_rms = mp.sqrt(mp.fsum((r - r5_mean) ** 2 for r in r5_ratios) / n5)
r5_mad = mp.fsum(abs(r - 1) for r in r5_ratios) / n5
print(f"\nR5 c = q0^2 over {len(r5_ratios)} mirror pairs: ratio mean {mp.nstr(r5_mean, 6)}, RMS {mp.nstr(r5_rms, 4)}, mean |ratio-1| {mp.nstr(r5_mad, 4)}")
for r in r5_rows:
    print(f"  {r['pair']:10s} A={r['A']:2d} ratio {mp.nstr(mp.mpf(r['ratio_split_over_model']), 6)}")
mirror_r5 = {"c": mp.nstr(C5, 30), "pairs": r5_rows, "ratio_mean": mp.nstr(r5_mean, 30),
             "ratio_rms_scatter": mp.nstr(r5_rms, 30), "mean_abs_rel_err": mp.nstr(r5_mad, 30),
             "status": "Conditional on CellFibreSteps (two meridian steps in the divisor; no instance)"}
# The mirror-systematics producer evaluates at the production cell c = q0^2
# (mirror_nuclei_coulomb_systematics.py, cell="q0sq", since 3d48ea3c73), so its
# "ratio" is already the R5 ratio; multiplying it by q0^2 again double-counted
# the cell and failed on main (bean qou-ty63).
checks.append(("R5 3H ratio equals the production mirror ratio (cell c = q0^2)", abs(mp.mpf(r5_rows[0]["ratio_split_over_model"]) - mp.mpf(mir[0]["ratio"])) < mp.mpf("1e-12")))
KAPPA_WIT = mp.mpf(json.loads((COMP / "probes" / "ring-mass-alpha-beta.witness.json").read_text(), parse_float=str)["data"]["kappa_MeV"])
checks.append(("kappa reproduces ring-mass-alpha-beta witness kappa_MeV", abs(KAPPA - KAPPA_WIT) < mp.mpf("1e-11")))
checks.append(("R1 c matches pre-registered 1.780 to 3 digits", abs(routes["R1 lattice unit = lambda_bar_pi"] - mp.mpf("1.780")) < mp.mpf("0.002")))
checks.append(("c = 1 row reproduces 14C Q = -0.981", abs(mp.mpf(rows["main c = 1 (placeholder)"]["Q_14C_MeV"]) + mp.mpf("0.9808")) < mp.mpf("0.001")))
ok = all(v for _, v in checks)
for n, v in checks:
    print(("PASS " if v else "FAIL ") + n)

out = {"description": "Routes to the Coulomb cell radius c, pre-registered; none is forced. AME enters only the comparison and c-needed diagnostic.",
       "producer": "computations/probes/coulomb_cell_radius_routes/coulomb_cell_radius_routes_probe.py",
       "scriptFile": Path(__file__).name,
       "scriptHash": __import__("hashlib").sha256(Path(__file__).read_bytes()).hexdigest()[:12],
       "computedAt": __import__("datetime").datetime.now(__import__("datetime").timezone.utc).isoformat(),
       "q0Anchor": "proton", "q0Value": Q_50_DIGIT_STR, "mp_dps": 50,
       "data": {"rho0_lattice": mp.nstr(RHO0, 30), "routes": rows, "c_needed_comparison_only": need,
                "mirror_systematics_at_R5": mirror_r5},
       "checks": {n: bool(v) for n, v in checks}}
from qou_substrate.witness import atomic_write_json  # noqa: E402
atomic_write_json(HERE / "coulomb-cell-radius-routes.witness.json", out, default=str)
sys.exit(0 if ok else 1)

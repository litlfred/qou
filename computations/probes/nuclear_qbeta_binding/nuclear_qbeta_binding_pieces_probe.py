"""
nuclear_qbeta_binding_pieces_probe.py — issue for "Derive light-nuclei binding differences"
(2026-12-03). Preregistration: `preregistration.md` in this directory (committed first).

Assembles nuclear Q_β = Q_n − ΔB for ³H → ³He and ¹⁴C → ¹⁴N from pieces already on main.
No new constant is introduced and nothing is chosen here:

  ΔB_model = ΔE_C − Δ_twist
  ΔE_C     = coulomb_energy.mirror_displacement_mev(Z+1, Z, A, cell="one")   (cell radius c = 1 selected)
  Δ_twist  = κ·[T(T+1)_parent − T(T+1)_daughter], lowest block T = |T_z|,
             κ = 2·(8G·m_e)·ln q₀   (proxy scale; G5 open)
  Q_n arm  = 2·(8G·m_e)·ln q₀       (9-strand row, conditional on C9-F, C9-H, C9-Λ)

Charge symmetry of the strong part is assumed (no CSB term). AME2020 and the ENSDF ¹⁴N
analog energy are COMPARISON ONLY and never enter a model number.
"""
from __future__ import annotations
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401

import sys
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
COMP = HERE.parent.parent
sys.path.insert(0, str(COMP / "substrate"))
sys.path.insert(0, str(COMP))

from _precision import set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402
import coulomb_energy as ce  # noqa: E402

try:
    from witness_base import WitnessBuilder  # noqa: E402
except ImportError:  # pragma: no cover
    WitnessBuilder = None

set_compute_dps()

from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
M_E = +_CODATA_M_E  # the literal the scorecard and the twist probe use

# Comparison only (MeV). AME2020 binding energies, Q_n, ENSDF 14N T=1 analog (2312.80 keV).
CMP = {
    "Qn": mp.mpf("0.782347"),
    "dB_3H": mp.mpf("0.763756"),          # B(3H) − B(3He)
    "Q_3H": mp.mpf("0.018591"),
    "dB_14C": mp.mpf("0.625870"),         # B(14C) − B(14N)
    "Q_14C": mp.mpf("0.156477"),
    "analog_14N": mp.mpf("2.312800"),
}


def tt1(two_t: int) -> mp.mpf:
    t = mp.mpf(two_t) / 2
    return t * (t + 1)


def main() -> int:
    q = q_at(60)
    lam = 8 * mp.catalan * M_E
    kappa = 2 * lam * mp.log(q)
    qn_model = kappa  # identical expression: the 9-strand release 2Λ ln q₀

    cases = {
        # name: (Z_parent, A, 2T_parent, 2T_daughter)
        "3H": (1, 3, 1, 1),
        "14C": (6, 14, 2, 0),
    }
    rows = {}
    for name, (z, a, tp, td) in cases.items():
        dEC = ce.mirror_displacement_mev(z + 1, z, a, cell="one")
        dtw = kappa * (tt1(tp) - tt1(td))
        dB = dEC - dtw
        rows[name] = {}
        for arm, qn in (("Qn_9strand_conditional", qn_model), ("Qn_measured_cmp", CMP["Qn"])):
            Q = qn - dB
            ref = CMP["Q_" + name]
            weak = qn - CMP["Qn"]
            bind = -(dB - CMP["dB_" + name])
            rows[name][arm] = {
                "dE_C": dEC, "d_twist": dtw, "dB_model": dB, "Q_model": Q,
                "Q_rel_err": (Q - ref) / ref,
                "weak_part_MeV": weak, "binding_part_MeV": bind,
                "binding_share": abs(bind) / (abs(bind) + abs(weak)),
            }
    # Diagnostics only (never adopted): what each single piece would need.
    dEC14 = rows["14C"]["Qn_measured_cmp"]["dE_C"]
    kappa_needed_14C = (dEC14 - CMP["dB_14C"]) / 2
    twist_vs_analog = 2 * kappa / CMP["analog_14N"]
    dEC3 = rows["3H"]["Qn_measured_cmp"]["dE_C"]
    c_needed_3H = dEC3 / CMP["dB_3H"]   # Coulomb scales as 1/c
    c_needed_14C_coulomb_only = None

    print(f"q0 = {mp.nstr(q, 20)}")
    print(f"Lambda = 8G m_e = {mp.nstr(lam, 12)} MeV;  kappa = 2 Lambda ln q0 = {mp.nstr(kappa, 12)} MeV")
    print("kappa equals the 9-strand Q_n release exactly (same expression).")
    for name, arms in rows.items():
        for arm, r in arms.items():
            print(f"{name:4s} {arm:24s} dE_C={mp.nstr(r['dE_C'], 8)} twist={mp.nstr(r['d_twist'], 8)} "
                  f"dB={mp.nstr(r['dB_model'], 8)} Q={mp.nstr(r['Q_model'], 8)} "
                  f"err={mp.nstr(100 * r['Q_rel_err'], 6)}% binding share={mp.nstr(100 * r['binding_share'], 5)}%")
    print("diagnostics (comparison only, not adopted):")
    print(f"  14C: kappa needed with dE_C as is = {mp.nstr(kappa_needed_14C, 8)} MeV "
          f"(ratio to kappa {mp.nstr(kappa_needed_14C / kappa, 6)})")
    print(f"  14C: 2 kappa / ENSDF T=1 analog = {mp.nstr(twist_vs_analog, 6)}")
    print(f"  3H : cell radius c needed (Coulomb only, zero CSB) = {mp.nstr(c_needed_3H, 8)}")
    print(f"  3H : ln(c_needed)/ln(q0) = {mp.nstr(mp.log(c_needed_3H) / mp.log(q), 6)}")

    checks = {
        "kappa_equals_9strand_release": abs(kappa - mp.mpf("0.781399")) < mp.mpf("1e-6"),
        "3H_twist_zero": rows["3H"]["Qn_measured_cmp"]["d_twist"] == 0,
        "14C_twist_positive": rows["14C"]["Qn_measured_cmp"]["d_twist"] > 0,
    }
    for k, v in checks.items():
        print(f"check {k}: {'PASS' if v else 'FAIL'}")
    if WitnessBuilder is not None:
        wb = WitnessBuilder("nuclear-qbeta-binding-pieces", engine="mpmath")
        wb.set_description(
            "Nuclear Q_beta = Q_n - dB for 3H and 14C from pieces on main: derived-shape Coulomb "
            "(cell radius c = 1 selected), isospin twist kappa*T(T+1) (proxy scale 8G m_e, G5 open), "
            "charge symmetry assumed. Comparison values never enter a model number. Scope (a).")
        wb.add_data("rows", rows)
        wb.add_data("kappa_MeV", kappa)
        wb.add_data("diagnostics_not_adopted", {
            "kappa_needed_14C": kappa_needed_14C, "two_kappa_over_analog": twist_vs_analog,
            "c_needed_3H": c_needed_3H})
        for k, v in checks.items():
            wb.add_assertion(name=k, computed=str(int(bool(v))), expected="1", tolerance=0,
                             source="probe self-check")
        print(f"witness: {wb.save({'q0Anchor': 'proton'})}")
    return 0 if all(checks.values()) else 1


if __name__ == "__main__":
    raise SystemExit(main())

#!/usr/bin/env python3
"""85-dps proton-pinned probe: the 9-strand n -> p e- nubar KMS amplitude (issue #10846).

Owner, 2026-12-02: "promote 9 strand w/ conjectures if needed. work conjectures".

Lean:
  - folio/quantum-observable-universe/lean/QOU/Nuclear/NineStrandBetaAmplitude.lean
  - folio/quantum-observable-universe/lean/QOU/Transcendental/Nuclear/NineStrandBetaAmplitudeReal.lean

What it computes (no fitted constant; every arm is pre-registered below, before any comparison):

  release = 2 * Lambda * ln q0         (nine_strand_release, Lean-proved given C9-F)
  Q_beta  = release                    (with C9-H: the electron's Hopf quantum is carried through)
  Q_beta  = release - m_e              (without C9-H: the log-law reading, owner 2026-11-28)

for each corpus scale Lambda:
  ruled unit = m_e / (-ln tau_e)         (C9-Lambda-e; SCORED since owner card 2026-12-03, option B)
  alpha_bind = m_e * Vol(B3) = 8 G m_e   (C9-Lambda; labelled backup reading since 2026-12-03)
  E0_tower   = 4.22748... MeV            (ruled binding log-law scale; posited, per-observable witness)
  E0_order0  = m_e / (q0 (q0 - 1))       (C3 scale)
  m_e                                    (CAL-1)

The (1 + alpha/(2 pi)) dressing is reported as an UNSCORED comparison: it is not derived.

Comparison values (CODATA 2022) enter only at the comparison boundary, never in a step above.
"""

from __future__ import annotations

import argparse
import json
import os
import sys
from pathlib import Path

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402

WORK_DPS = 85
OUT_DPS = 50

# Ruled binding log-law scale, read from the per-observable witness (posited, not derived).
_E0_TOWER_SOURCE = "computations/per-observable-100x-status.witness.json"


def _e0_tower() -> mp.mpf:
    data = json.loads((_ROOT / _E0_TOWER_SOURCE).read_text(encoding="utf-8"))
    found: list[str] = []

    def walk(node: object) -> None:
        if isinstance(node, dict):
            for k, v in node.items():
                if k == "E0_MeV" and isinstance(v, str):
                    found.append(v)
                walk(v)
        elif isinstance(node, list):
            for v in node:
                walk(v)

    walk(data)
    if not found:
        raise RuntimeError(f"E0_MeV not found in {_E0_TOWER_SOURCE}")
    if len(set(found)) != 1:
        raise RuntimeError(f"E0_MeV is not unique in {_E0_TOWER_SOURCE}: {sorted(set(found))}")
    return mp.mpf(found[0])


def _entry(name: str) -> tuple[mp.mpf, mp.mpf]:
    e = codata(name)
    return mp.mpf(e.value_str), mp.mpf(e.uncertainty_str if e.has_uncertainty else "0")


def _closure_topology(word: list[tuple[int, int]], n: int) -> dict[str, object]:
    """Components of the braid closure and twice the pairwise linking numbers (exact, integer)."""
    p = list(range(n))
    crossings = []
    for i, s in word:
        a, b = p[i], p[i + 1]
        crossings.append((a, b, s))
        p[i], p[i + 1] = b, a
    end = {p[k]: k for k in range(n)}
    seen: set[int] = set()
    comps: list[list[int]] = []
    for j in range(n):
        if j in seen:
            continue
        c, x = [], j
        while x not in seen:
            seen.add(x)
            c.append(x)
            x = end[x]
        comps.append(c)
    cid = {x: i for i, c in enumerate(comps) for x in c}
    twice_lk: dict[str, int] = {}
    for a, b, s in crossings:
        if cid[a] != cid[b]:
            key = f"{min(cid[a], cid[b])}-{max(cid[a], cid[b])}"
            twice_lk[key] = twice_lk.get(key, 0) + s
    return {"components": comps, "twice_linking": twice_lk}


def run_probe() -> dict[str, object]:
    set_compute_dps(WORK_DPS + 5)
    mp.dps = WORK_DPS + 5

    q0 = q_at(WORK_DPS + 5)
    ln_q0 = mp.log(q0)
    me, _ = _entry("electron mass energy equivalent in MeV")
    alpha = 1 / _entry("inverse fine-structure constant")[0]

    vol_b3 = 8 * mp.catalan  # Vol(Borromean rings) = 8 G
    # Ruled electron unit (cal1_unique, PR #9718; wired 2026-11-27): one KMS temperature anchored
    # on the electron gives Lambda = m_e / (-ln tau_e), tau_e = tr_D(s1 s2 s1) = q^3 (q^4 + 1) / (q^2 + 1)^2.
    # Owner card 2026-12-03 ("B. Score on the ruled unit"): this is the scored arm; 8G is the backup.
    tau_e = q0**3 * (q0**4 + 1) / (q0**2 + 1) ** 2
    scales = {
        "ruled_electron_unit": (me / (-mp.log(tau_e)), "C9-Lambda-e: m_e / (-ln tau_e), ruled electron unit (scored arm)"),
        "alpha_bind_8G_me": (me * vol_b3, "C9-Lambda: m_e * Vol(B3) = 8 G m_e (labelled backup reading)"),
        "E0_tower": (_e0_tower(), "ruled binding log-law scale (posited; per-observable witness)"),
        "E0_order0": (me / (q0 * (q0 - 1)), "C3 scale m_e / (q0 (q0 - 1))"),
        "m_e": (me, "CAL-1"),
    }

    # ---- comparison boundary (CODATA 2022); nothing above reads these ----
    dnp_exp, dnp_sig = _entry("neutron-proton mass difference energy equivalent in MeV")
    me_sig = _entry("electron mass energy equivalent in MeV")[1]
    qb_exp = dnp_exp - me
    qb_sig = mp.sqrt(dnp_sig**2 + me_sig**2)

    def cmp(val: mp.mpf, ref: mp.mpf, sig: mp.mpf) -> dict[str, str]:
        return {
            "value_MeV": fmt(val, OUT_DPS),
            "rel_err_pct": fmt((val / ref - 1) * 100, 12),
            "rel_err_ppm": fmt((val / ref - 1) * mp.mpf(10) ** 6, 12),
            "pull_sigma": fmt((val - ref) / sig, 12),
        }

    arms = {}
    for key, (lam, label) in scales.items():
        release = 2 * lam * ln_q0
        arms[key] = {
            "scale_label": label,
            "Lambda_MeV": fmt(lam, OUT_DPS),
            "release_2Lambda_ln_q0_MeV": fmt(release, OUT_DPS),
            "with_C9H": {
                "Q_beta": cmp(release, qb_exp, qb_sig),
                "Delta_m_np": cmp(me + release, dnp_exp, dnp_sig),
                "Q_beta_over_me": fmt(release / me, OUT_DPS),
            },
            "without_C9H_log_law_reading": {
                "Q_beta": cmp(release - me, qb_exp, qb_sig),
                "Delta_m_np": cmp(release, dnp_exp, dnp_sig),
            },
        }

    lam_b = me * vol_b3
    rel_b = 2 * lam_b * ln_q0
    schwinger = rel_b * (1 + alpha / (2 * mp.pi))

    # Scale that would be needed for exact agreement (diagnostic only; not used anywhere).
    lam_needed = qb_exp / (2 * ln_q0)

    # ---- C9-F check: uniform K-weighting (issue #10846, working C9-F) ----
    # Every sector weighted by q^(2u - n) times its trace. Up count and strand count are conserved
    # across n(x)Omega -> p(x)L (1+3 = 2+2 ups), so the K-weights cancel
    # (Lean: uniform_release_eq_lepton_ratio) and the release is Lambda*ln(t_L/t_Omega), with t_L the
    # 2-up and t_Omega the 3-up trace of the cost-minimal six-strand word V0^2 V1 (closed forms
    # from the Jimbo weight-space action; all three cyclic rotations agree).
    q2, q4, q6 = q0**2, q0**4, q0**6
    t_L = -(4 * q6 - 8 * q4 + 4 * q2 - 3) / q4
    t_Om = -2 * (3 * q6 - 5 * q4 + 3 * q2 - 2) / q4
    ln_ratio = mp.log(t_L / t_Om)
    uniform = {
        "t_L_2up": fmt(t_L, OUT_DPS),
        "t_Omega_3up": fmt(t_Om, OUT_DPS),
        "ln_tL_over_tOmega": fmt(ln_ratio, OUT_DPS),
        "two_ln_q0": fmt(2 * ln_q0, OUT_DPS),
        "C9F_needs_tL_eq_q2_tOmega": fmt(t_L / (q2 * t_Om), 30),
        "arms": {
            key: cmp(lam * ln_ratio, qb_exp, qb_sig) for key, (lam, _label) in scales.items()
        },
        "note": ("Under uniform K-weighting with Omega neutral the quark q^2 cancels and C9-F's "
                 "Z_L = Z_Omega fails at q0 (t_L / (q^2 t_Omega) != 1). The 2 Lambda ln q release "
                 "needs the lepton sector traced WITHOUT its K-weight. Scope (a)."),
    }

    # ---- The extra rule (owner 2026-12-02 "work the extra rule") ----
    # Fixed-sector core; release = Lambda (2 ln q + ln Z_L - ln Z_Omega)
    # (Lean: release_decomposition, release_eq_two_log_iff). Three lepton bookkeepings:
    #  R1 closure: both lepton factors are the full-module quantum (Markov) trace of the same word,
    #     (q^2+1)^3 (q^4+1)/q^8 for V0^2 V1 on 6 strands, so Z_L = Z_Omega.
    #  R2 conserved K-charge: Z_L = q^-2 t_L, Z_Omega = t_Omega.
    #  R3 sector traces without K-weight: Z_L = t_L, Z_Omega = t_Omega.
    full_qtr = (q2 + 1) ** 3 * (q4 + 1) / q0**8
    shifts = {
        "R1_closure_full_quantum_trace": mp.mpf(0),
        "R2_conserved_K_charge": mp.log(t_L / (q2 * t_Om)),
        "R3_sector_trace_no_K_weight": mp.log(t_L / t_Om),
    }
    extra_rule = {
        "full_module_quantum_trace_V0sqV1": fmt(full_qtr, OUT_DPS),
        "release_over_Lambda": {k: fmt(2 * ln_q0 + v, OUT_DPS) for k, v in shifts.items()},
        "Q_beta_on_8G_me": {
            k: cmp(me * vol_b3 * (2 * ln_q0 + v), qb_exp, qb_sig) for k, v in shifts.items()
        },
        "note": ("Only R1 gives 2 Lambda ln q. R1 makes the lepton factor a closed (Markov) trace, "
                 "the same for the charged and the neutral sector, so the weight does not conserve "
                 "the K-charge. R2 conserves it and gives the trace ratio. Which bookkeeping is "
                 "right is not derived. Scope (a)."),
    }

    # ---- R1 vs C9-H (owner 2026-12-02 "work on conjectures") ----
    # V0 = s0 s1^-1, V1 = s1 s2^-1; the closure of V0^2 V1 on 6 strands is the lepton object R1
    # uses for both Omega and L. If it is not split and holds a linking-number-1 pair, a rest
    # energy that is a closure invariant gives E_Omega = E_L = m_e: the log-law reading
    # (Lean: closure_rest_refutes_hopf).
    topo = _closure_topology([(0, 1), (1, -1), (0, 1), (1, -1), (1, 1), (2, -1)], 6)
    r1_vs_c9h = {
        "closure_V0sqV1": topo,
        "Q_beta_log_reading_8G_me": cmp(me * vol_b3 * 2 * ln_q0 - me, qb_exp, qb_sig),
        "Lambda_needed_log_reading_over_me": fmt((dnp_exp / (2 * ln_q0)) / me, 30),
        "note": ("Closure = one 3-strand component linked once (lk = 1) with an unknot, plus two "
                 "idle unknots: not a split union of two massless photons. Under R1 with a "
                 "closure-invariant rest energy, C9-H fails and Q_beta = 2 Lambda ln q - m_e."),
    }

    scored = arms["ruled_electron_unit"]["with_C9H"]
    backup = arms["alpha_bind_8G_me"]["with_C9H"]
    return {
        "q0Anchor": "proton",
        "q0_proton": fmt(q0, OUT_DPS),
        "ln_q0": fmt(ln_q0, OUT_DPS),
        "Vol_B3_8G": fmt(vol_b3, OUT_DPS),
        "m_e_MeV_CAL1": fmt(me, 15),
        "comparison": {
            "Q_beta_CODATA2022_MeV": fmt(qb_exp, 15),
            "Q_beta_sigma_MeV": fmt(qb_sig, 6),
            "Delta_m_np_CODATA2022_MeV": fmt(dnp_exp, 15),
            "Delta_m_np_sigma_MeV": fmt(dnp_sig, 6),
        },
        "scored": {
            "status": "Conditional",
            "conditional_on": ["C9-F", "C9-H", "C9-Lambda-e"],
            "scale": "ruled electron unit m_e / (-ln tau_e) (owner card 2026-12-03, option B)",
            "tau_e": fmt(tau_e, OUT_DPS),
            "Lambda_over_me": fmt(1 / (-mp.log(tau_e)), OUT_DPS),
            "Q_beta_MeV": scored["Q_beta"]["value_MeV"],
            "Q_beta_rel_err_pct": scored["Q_beta"]["rel_err_pct"],
            "Q_beta_pull_sigma": scored["Q_beta"]["pull_sigma"],
            "Delta_m_np_MeV": scored["Delta_m_np"]["value_MeV"],
            "Delta_m_np_rel_err_pct": scored["Delta_m_np"]["rel_err_pct"],
            "Q_beta_over_me": scored["Q_beta_over_me"],
            "Q_beta_over_me_exp": fmt(qb_exp / me, 30),
            "agreement": "discrepant (pull >> 3 sigma)",
        },
        "backup_8G": {
            "status": "labelled backup reading (not scored); scale selected among corpus scales",
            "conditional_on": ["C9-F", "C9-H", "C9-Lambda"],
            "Q_beta_MeV": backup["Q_beta"]["value_MeV"],
            "Q_beta_rel_err_pct": backup["Q_beta"]["rel_err_pct"],
            "Q_beta_pull_sigma": backup["Q_beta"]["pull_sigma"],
        },
        "arms": arms,
        "C9F_uniform_K_weight_check": uniform,
        "C9F_extra_rule_candidates": extra_rule,
        "R1_vs_C9H": r1_vs_c9h,
        "unscored_comparison": {
            "schwinger_dressed_release_MeV": fmt(schwinger, OUT_DPS),
            "schwinger_rel_err_ppm": fmt((schwinger / qb_exp - 1) * mp.mpf(10) ** 6, 12),
            "note": "(1 + alpha/(2 pi)) is not derived for this release; reported, not scored.",
        },
        "diagnostic": {
            "Lambda_needed_for_exact_Q_beta_MeV": fmt(lam_needed, 30),
            "Lambda_needed_over_me": fmt(lam_needed / me, 30),
            "Vol_B3": fmt(vol_b3, 30),
            "note": "Diagnostic only: the scale that would close the gap. Not used anywhere.",
        },
        "steps": [
            {"id": "S1", "claim": "KMS energy additive over split unions",
             "status": "lean-proved", "decl": "QOU.Nuclear.NineStrandBetaAmplitude.kmsEnergy_split"},
            {"id": "S2", "claim": "core weights: eps_p = q^2 eps_n for every spectator",
             "status": "lean-proved", "decl": "QOU.Nuclear.NineStrandBetaAmplitude.epsPc_eq_sq_mul_epsNc"},
            {"id": "S3", "claim": "cost-minimal six-strand gamma-gamma lepton words share one W_L trace",
             "status": "lean-proved", "decl": "QOU.Nuclear.NineStrandBetaAmplitude.lepton_minimal_words_equal_trace"},
            {"id": "S4", "claim": "factorised saddle releases 2 Lambda L(q), independent of coupling and lepton trace",
             "status": "lean-proved", "decl": "QOU.Nuclear.NineStrandBetaAmplitude.nine_strand_release"},
            {"id": "S5", "claim": "connected 9-strand saddle factorises with a common coupling; release = pole - split threshold",
             "status": "conjecture", "label": "C9-F", "class": "NineStrandSaddleFactorises"},
            {"id": "S6", "claim": "electron Hopf quantum carried through: m_n - m_p = m_e + Delta F (release is Q_beta, not Delta m_np)",
             "status": "conjecture", "label": "C9-H", "class": "NineStrandHopfQuantum"},
            {"id": "S7", "claim": "Q_beta = 2 Lambda L(q) under C9-F and C9-H",
             "status": "lean-proved (conditional)", "decl": "QOU.Nuclear.NineStrandBetaAmplitude.qbeta_eq_release"},
            {"id": "S8", "claim": "without C9-H the same release gives Q_beta = 2 Lambda L(q) - m_e",
             "status": "lean-proved (conditional)", "decl": "QOU.Nuclear.NineStrandBetaAmplitude.qbeta_without_hopf"},
            {"id": "S9", "claim": "escape from monotone_excluded: lepton pair m_e > 0 and Q_beta > 0 together",
             "status": "lean-proved (conditional)",
             "decl": "QOU.Transcendental.Nuclear.NineStrandBetaAmplitudeReal.nine_strand_escapes_monotone"},
            {"id": "S10", "claim": "KMS scale of the core is Lambda = m_e Vol(B3) = 8 G m_e",
             "status": "conjecture (selected among corpus scales)", "label": "C9-Lambda",
             "class": "NineStrandKMSScale"},
            {"id": "S10e", "claim": "one KMS temperature anchored on the electron: m_e = -Lambda ln tau_e (scored arm)",
             "status": "conjecture (ruled unit, cal1_unique)", "label": "C9-Lambda-e",
             "class": "NineStrandElectronAnchor"},
            {"id": "S11", "claim": "Q_beta / m_e = 2 Vol(B3) ln q under C9-F, C9-H, C9-Lambda",
             "status": "lean-proved (conditional)",
             "decl": "QOU.Transcendental.Nuclear.NineStrandBetaAmplitudeReal.qbeta_over_me"},
            {"id": "S12", "claim": "uniform K-weighting cancels the quark q^2; release = Lambda (L t_L - L t_Omega)",
             "status": "lean-proved",
             "decl": "QOU.Nuclear.NineStrandBetaAmplitude.uniform_release_eq_lepton_ratio"},
            {"id": "S13", "claim": "fixed-sector core: release = 2 Lambda L q iff the lepton factors have equal log-weight",
             "status": "lean-proved",
             "decl": "QOU.Nuclear.NineStrandBetaAmplitude.release_eq_two_log_iff"},
        ],
    }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write-witness", action="store_true",
                        help="Write the proton-pinned witness next to this script.")
    args = parser.parse_args()

    payload = run_probe()
    if args.write_witness:
        witness = {
            "schema": "probe-witness/v1",
            "probe": "qbeta_nine_strand_kms_amplitude_probe",
            "issue": 10846,
            "lean": [
                "QOU/Nuclear/NineStrandBetaAmplitude.lean",
                "QOU/Transcendental/Nuclear/NineStrandBetaAmplitudeReal.lean",
            ],
            "scriptFile": os.path.basename(__file__),
            **payload,
        }
        WitnessBuilder.stamp_staleness_metadata(
            witness, script_path=str(_HERE), engine="mpmath", q0_anchor="proton"
        )
        out_path = _HERE.with_name("qbeta-nine-strand-kms-amplitude.witness.json")
        atomic_write_json(out_path, witness, indent=2)

    print(json.dumps(payload, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

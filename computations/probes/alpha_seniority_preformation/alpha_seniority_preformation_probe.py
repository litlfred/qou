#!/usr/bin/env python3
"""EXPLORATORY / DIAGNOSTIC scope-(a) 85-dps evaluation of Mayer-Jensen / Racah
seniority-0 coherent-pair alpha-cluster preformation S_alpha across closed N=126 210Po
and the open-shell Gamow emitters (8Be, 212Po, 214Po, 222Rn, 226Ra, 238U).

Bean `qou-q0gw` (parent epic `qou-myts` / Stability `qou-s028`).
Pre-registered in `PREREGISTRATION.md` (commit `9a66767a695`) BEFORE numerical
evaluation against experimental half-lives.

Lean formalizations (`0 sorry`, `0` custom axioms, `0` R/C imports):
  - `QOU.Nuclear.AlphaSeniorityPreformation`:
    Explicit `2^Omega`-dimensional Kramers-pair Fock module `PairSpace Omega R`,
    quasispin commutator `[A, A^dag] = Omega - 2 K_hat`, normalized seniority-0
    overlap `<j^{2k}, v=0 | A^dag | j^{2k-2}, v=0>^2 = k(Omega - k + 1)`.
  - `QOU.Nuclear.SeniorityAlphaPreformation`:
    Mayer-Jensen `(2j, v)` identity `(2v)(2j + 3 - 2v) = 4 v (Omega - v + 1)`,
    degeneracy-squared normalization `S_MJ(2j, v) = (2v)(2j + 3 - 2v) / (2(2j + 1)^2)`
    recovering `S_MJ(2j, 1) = 1 / (2j + 1)` identically (`1/20` on `210Po`), discrete
    mid-shell maximum `W_max(Omega) = floor((Omega+1)/2) * ceil((Omega+1)/2)` across
    `1h_{9/2}`, `2g_{9/2}`, `1i_{11/2}`, `3p_{1/2}`, and order-theoretic impossibility
    on barrier-blocked emitters where `T_WKB > T_exp` (`AlphaPreformationBound`).

Anti-fit & precision discipline:
  - `mpmath` at `workdps = 85` (`OUT_DPS = 60` serialized),
  - `q0Anchor = "proton"` (`qou_substrate.constants.q_at(85)`),
  - JSON read with `parse_float=str`, zero `float64` imports, literals, or casts,
  - ZERO parameter fitting: all `(2j, Omega, k)` are fixed Mayer-Jensen shell integers;
    every zero-parameter normalization (`M0..M6`, plus `1i_{11/2}` intruder comparison)
    is reported side-by-side against the `0.35 dex` bare-WKB open-shell median,
    transparently recording both improvements and worsenings.
"""
from __future__ import annotations

import itertools
import json
import sys
from pathlib import Path

_ROOT = Path(__file__).resolve().parents[3]
if str(_ROOT / "tools" / "qou-substrate" / "python") not in sys.path:
    sys.path.insert(0, str(_ROOT / "tools" / "qou-substrate" / "python"))

import mpmath as mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 85
OUT_DPS = 60
set_compute_dps(WORK_DPS)
mp.mp.dps = WORK_DPS

QI2JL_WITNESS = (
    _ROOT
    / "computations"
    / "probes"
    / "alpha_decay_n126_and_derived_qalpha"
    / "alpha_decay_n126_qalpha_probe.witness.json"
)

# Exact Mayer-Jensen valence / closed-core pair configurations (Z, N) -> shell metadata.
# two_j = 2*j, Omega = (2j + 1) / 2 is the number of Kramers time-reversed pair orbitals;
# k is the number of occupied Kramers pairs (2*k valence nucleons) before alpha emission.
HEAVY_SHELL_ASSIGNMENTS: dict[str, dict[str, object]] = {
    "210Po": {
        "proton_shell": "1h_9/2^2",
        "neutron_shell": "3p_1/2^-2 (closed N=126 core)",
        "two_j_p": 9,
        "omega_p": 5,
        "k_p": 1,
        "two_j_n": 1,
        "omega_n": 1,
        "k_n": 1,
        "shell_regime": "closed_N126",
    },
    "212Po": {
        "proton_shell": "1h_9/2^2",
        "neutron_shell": "2g_9/2^2 (open N=128; alt intruder 1i_11/2^2)",
        "two_j_p": 9,
        "omega_p": 5,
        "k_p": 1,
        "two_j_n": 9,
        "omega_n": 5,
        "k_n": 1,
        "alt_neutron_shell": "1i_11/2^2",
        "alt_omega_n": 6,
        "shell_regime": "open_Po",
    },
    "214Po": {
        "proton_shell": "1h_9/2^2",
        "neutron_shell": "2g_9/2^4 (open N=130; alt intruder 1i_11/2^4)",
        "two_j_p": 9,
        "omega_p": 5,
        "k_p": 1,
        "two_j_n": 9,
        "omega_n": 5,
        "k_n": 2,
        "alt_neutron_shell": "1i_11/2^4",
        "alt_omega_n": 6,
        "shell_regime": "open_Po",
    },
    "222Rn": {
        "proton_shell": "1h_9/2^4",
        "neutron_shell": "2g_9/2^10 (filled subshell N=136)",
        "two_j_p": 9,
        "omega_p": 5,
        "k_p": 2,
        "two_j_n": 9,
        "omega_n": 5,
        "k_n": 5,
        "shell_regime": "open_heavy_barrier_blocked",
    },
    "226Ra": {
        "proton_shell": "1h_9/2^6",
        "neutron_shell": "1i_11/2^2 (N=138)",
        "two_j_p": 9,
        "omega_p": 5,
        "k_p": 3,
        "two_j_n": 11,
        "omega_n": 6,
        "k_n": 1,
        "shell_regime": "open_heavy_barrier_blocked",
    },
    "238U": {
        "proton_shell": "1h_9/2^10 (filled subshell Z=92)",
        "neutron_shell": "1i_11/2^10 (N=146)",
        "two_j_p": 9,
        "omega_p": 5,
        "k_p": 5,
        "two_j_n": 11,
        "omega_n": 6,
        "k_n": 5,
        "shell_regime": "open_heavy_barrier_blocked",
    },
}

LIGHT_8BE_SHELL: dict[str, object] = {
    "proton_shell": "0p_3/2^2 (Z=4)",
    "neutron_shell": "0p_3/2^2 (N=4)",
    "two_j_p": 3,
    "omega_p": 2,
    "k_p": 1,
    "two_j_n": 3,
    "omega_n": 2,
    "k_n": 1,
    "shell_regime": "light_open_0p3_2",
}


def racah_weight(k: int, omega: int) -> mp.mpf:
    """Exact Racah seniority-0 coherent-pair overlap squared W(k, Omega) = k*(Omega - k + 1)."""
    return mp.mpf(k) * mp.mpf(omega - k + 1)


def mayer_jensen_four_weight(two_j: int, v_pairs: int) -> mp.mpf:
    """Mayer-Jensen (2v)(2j + 3 - 2v) = 4 * W(v, Omega) (Lean: mayerJensenFourWeight)."""
    return mp.mpf(2 * v_pairs) * mp.mpf(two_j + 3 - 2 * v_pairs)


def mayer_jensen_deg_norm(two_j: int, v_pairs: int) -> mp.mpf:
    """S_MJ(2j, v) = (2v)(2j + 3 - 2v) / (2(2j + 1)^2) (Lean: mayerJensenDegNorm)."""
    deg = mp.mpf(two_j + 1)
    return mayer_jensen_four_weight(two_j, v_pairs) / (mp.mpf(2) * (deg ** 2))


def racah_capacity(omega: int) -> mp.mpf:
    """Continuous half-filling upper bound W_cap(Omega) = ((Omega + 1) / 2)^2."""
    return (mp.mpf(omega + 1) / mp.mpf(2)) ** 2


def racah_mid_shell_max(omega: int) -> mp.mpf:
    """Exact discrete integer mid-shell maximum floor((Omega+1)/2)*ceil((Omega+1)/2)
    (Lean: racahMidShellMax)."""
    return mp.mpf((omega + 1) // 2) * mp.mpf((omega + 2) // 2)


def _median(xs: list[mp.mpf]) -> mp.mpf:
    s = sorted(xs)
    n = len(s)
    if n % 2 == 1:
        return s[n // 2]
    return (s[n // 2 - 1] + s[n // 2]) / mp.mpf(2)


def _mean(xs: list[mp.mpf]) -> mp.mpf:
    return mp.fsum(xs) / mp.mpf(len(xs))


def fock_space_direct_overlap_sq(k: int, omega: int) -> tuple[mp.mpf, mp.mpf]:
    """Explicitly enumerate the 2^Omega Kramers-pair Fock space (matching Lean PairSpace Omega)
    and return (<u, A^dag w>^2 / (||u||^2 ||w||^2), <u, b^dag_0 w>^2 / (||u||^2 ||w||^2))."""
    orbitals = list(range(omega))
    u_sets = [frozenset(c) for c in itertools.combinations(orbitals, k)]
    w_sets = set(frozenset(c) for c in itertools.combinations(orbitals, k - 1))
    norm_u = mp.mpf(len(u_sets))
    norm_w = mp.mpf(len(w_sets))

    inner_pair_create = mp.mpf(0)
    inner_orb0_create = mp.mpf(0)
    for j_set in u_sets:
        for alpha in orbitals:
            if alpha in j_set and (j_set - {alpha}) in w_sets:
                inner_pair_create += mp.mpf(1)
                if alpha == 0:
                    inner_orb0_create += mp.mpf(1)

    coh_sq = (inner_pair_create ** 2) / (norm_u * norm_w)
    orb0_sq = (inner_orb0_create ** 2) / (norm_u * norm_w)
    return coh_sq, orb0_sq


def evaluate_models_for_shell(
    k_p: int,
    omega_p: int,
    k_n: int,
    omega_n: int,
    *,
    alt_omega_n: int | None = None,
) -> dict[str, mp.mpf]:
    """Evaluate all zero-parameter S_alpha prescriptions (M0..M6 + 1i_11/2 intruder check)."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    two_j_p = 2 * omega_p - 1
    two_j_n = 2 * omega_n - 1
    w_p = racah_weight(k_p, omega_p)
    w_n = racah_weight(k_n, omega_n)
    cap_p = racah_capacity(omega_p)
    cap_n = racah_capacity(omega_n)
    cap_val_5 = racah_capacity(5)  # Z>82 (1h_9/2, Omega=5) and N>126 (2g_9/2, Omega=5)
    mid_p = racah_mid_shell_max(omega_p)
    mid_n = racah_mid_shell_max(omega_n)

    s_m0 = (one / (two * mp.mpf(omega_p))) * (one / (two * mp.mpf(omega_n)))
    s_m1 = (w_p / (mp.mpf(omega_p) ** 2)) * (w_n / (mp.mpf(omega_n) ** 2))
    s_m2 = (w_p / cap_p) * (w_n / cap_n)
    s_m3 = (w_p / cap_val_5) * (w_n / cap_val_5)
    s_m4 = (w_p / (two * mp.mpf(omega_p))) * (w_n / (two * mp.mpf(omega_n)))
    s_m5_mj = mayer_jensen_deg_norm(two_j_p, k_p) * mayer_jensen_deg_norm(two_j_n, k_n)
    s_m6_mid = (w_p / mid_p) * (w_n / mid_n)

    out = {
        "M0_literal_uncorrelated_MJ": s_m0,
        "M1_single_orbital_seniority": s_m1,
        "M2_per_subshell_opnorm_coherent": s_m2,
        "M3_valence_shell_opnorm_coherent": s_m3,
        "M4_single_state_times_racah": s_m4,
        "M5_mayer_jensen_deg_sq": s_m5_mj,
        "M6_discrete_midshell_racah": s_m6_mid,
    }
    if alt_omega_n is not None:
        w_n_alt = racah_weight(k_n, alt_omega_n)
        mid_n_alt = racah_mid_shell_max(alt_omega_n)
        out["M6_alt_intruder_1i11_2"] = (w_p / mid_p) * (w_n_alt / mid_n_alt)
    return out


def main() -> int:
    with mp.workdps(WORK_DPS):
        q0 = q_at(dps=WORK_DPS)
        with QI2JL_WITNESS.open(encoding="utf-8") as f:
            upstream = json.load(f, parse_float=str)["data"]
        emitters_by_name = {
            e["nuclide"]: e for e in upstream["part_a_baseline_gamow_emitters"]["emitters"]
        }

        # 1. Explicit finite Fock-space + Mayer-Jensen (2j, v) identity cross-checks
        fock_max_resid = mp.mpf(0)
        mj_identity_max_resid = mp.mpf(0)
        fock_checks: list[dict[str, str | int]] = []
        for omega in (1, 2, 5, 6, 8):
            two_j = 2 * omega - 1
            single_pair_resid = abs(
                mayer_jensen_deg_norm(two_j, 1) - (mp.mpf(1) / mp.mpf(two_j + 1))
            )
            mj_identity_max_resid = max(mj_identity_max_resid, single_pair_resid)
            for k in range(1, omega + 1):
                w_closed = racah_weight(k, omega)
                mj4 = mayer_jensen_four_weight(two_j, k)
                mj_identity_max_resid = max(
                    mj_identity_max_resid,
                    abs(mj4 - mp.mpf(4) * w_closed),
                    abs(
                        mayer_jensen_deg_norm(two_j, k)
                        - w_closed / (mp.mpf(2) * (mp.mpf(omega) ** 2))
                    ),
                )
                if omega in (1, 2, 5, 6):
                    coh_sq, orb0_sq = fock_space_direct_overlap_sq(k, omega)
                    orb_closed = w_closed / (mp.mpf(omega) ** 2)
                    resid = max(abs(coh_sq - w_closed), abs(orb0_sq - orb_closed))
                    if resid > fock_max_resid:
                        fock_max_resid = resid
                    fock_checks.append(
                        {
                            "Omega": omega,
                            "two_j": two_j,
                            "k": k,
                            "W_coherent_fock": fmt(coh_sq, dps=25),
                            "MJ_four_weight": fmt(mj4, dps=25),
                            "S_MJ_deg_sq": fmt(mayer_jensen_deg_norm(two_j, k), dps=25),
                            "W_single_orbital_fock": fmt(orb0_sq, dps=25),
                            "W_over_W_cap": fmt(w_closed / racah_capacity(omega), dps=25),
                            "W_over_W_midshell_max": fmt(
                                w_closed / racah_mid_shell_max(omega), dps=25
                            ),
                        }
                    )

        # 2. Evaluate Polonium chain, heavy emitters, and 8Be across M0..M6
        all_shells = {"8Be": LIGHT_8BE_SHELL, **HEAVY_SHELL_ASSIGNMENTS}
        nuclide_results: dict[str, dict[str, object]] = {}
        for nuc, meta in all_shells.items():
            e = emitters_by_name[nuc]
            omega_p = int(meta["omega_p"])
            k_p = int(meta["k_p"])
            omega_n = int(meta["omega_n"])
            k_n = int(meta["k_n"])
            alt_omega_n = int(meta["alt_omega_n"]) if "alt_omega_n" in meta else None

            t_wkb = mp.mpf(e["T_half_WKB_s"])
            t_exp = mp.mpf(e["T_half_exp_s"])
            s_emp = t_wkb / t_exp
            dex_bare = mp.log10(s_emp)

            w_p = racah_weight(k_p, omega_p)
            w_n = racah_weight(k_n, omega_n)
            w_joint = w_p * w_n

            models = evaluate_models_for_shell(
                k_p, omega_p, k_n, omega_n, alt_omega_n=alt_omega_n
            )
            model_evals: dict[str, dict[str, str | bool]] = {}
            for m_name, s_val in models.items():
                t_pred = t_wkb / s_val
                dex_resid = mp.log10(t_pred / t_exp)
                s_dex_err = mp.log10(s_val / s_emp)
                model_evals[m_name] = {
                    "S_pred": fmt(s_val, dps=30),
                    "admissible_0_lt_S_le_1": bool(mp.mpf(0) < s_val <= mp.mpf(1)),
                    "T_half_pred_s": fmt(t_pred, dps=20),
                    "dex_half_life_residual": fmt(dex_resid, dps=20),
                    "dex_S_pred_over_S_emp": fmt(s_dex_err, dps=20),
                    "abs_dex_improved_vs_bare_WKB": bool(abs(dex_resid) < abs(dex_bare)),
                    "worse_than_bare_WKB": bool(abs(dex_resid) > abs(dex_bare)),
                }

            nuclide_results[nuc] = {
                "Z": int(e["Z"]),
                "N": int(e["N"]),
                "A": int(e["A"]),
                "proton_shell": meta["proton_shell"],
                "neutron_shell": meta["neutron_shell"],
                "Omega_p": omega_p,
                "k_p": k_p,
                "Omega_n": omega_n,
                "k_n": k_n,
                "W_p": fmt(w_p, dps=10),
                "W_n": fmt(w_n, dps=10),
                "W_joint": fmt(w_joint, dps=10),
                "T_half_WKB_s": fmt(t_wkb, dps=20),
                "T_half_exp_s": fmt(t_exp, dps=20),
                "S_alpha_required_WKB": fmt(s_emp, dps=25),
                "dex_bare_WKB": fmt(dex_bare, dps=20),
                "models": model_evals,
            }

        # 3. Open-shell cohort summary (`0.35 dex` bare-WKB median benchmark, bean qou-q0gw item 3)
        open_emitters = ["8Be", "212Po", "214Po", "222Rn", "226Ra", "238U"]
        open_heavy_5 = ["212Po", "214Po", "222Rn", "226Ra", "238U"]
        bare_abs_open6 = [
            abs(mp.mpf(nuclide_results[n]["dex_bare_WKB"])) for n in open_emitters
        ]
        bare_abs_heavy5 = [
            abs(mp.mpf(nuclide_results[n]["dex_bare_WKB"])) for n in open_heavy_5
        ]

        cohort_prescriptions: dict[str, dict[str, str | int]] = {
            "bare_WKB_S_eq_1": {
                "n_open_emitters": len(open_emitters),
                "median_abs_dex_open6": fmt(_median(bare_abs_open6), dps=20),
                "mean_abs_dex_open6": fmt(_mean(bare_abs_open6), dps=20),
                "median_abs_dex_heavy5": fmt(_median(bare_abs_heavy5), dps=20),
                "mean_abs_dex_heavy5": fmt(_mean(bare_abs_heavy5), dps=20),
                "improved_count_open6": 0,
                "worsened_count_open6": 0,
            }
        }
        for m_key in (
            "M0_literal_uncorrelated_MJ",
            "M1_single_orbital_seniority",
            "M2_per_subshell_opnorm_coherent",
            "M3_valence_shell_opnorm_coherent",
            "M5_mayer_jensen_deg_sq",
            "M6_discrete_midshell_racah",
        ):
            abs_open6 = [
                abs(mp.mpf(nuclide_results[n]["models"][m_key]["dex_half_life_residual"]))
                for n in open_emitters
            ]
            abs_heavy5 = [
                abs(mp.mpf(nuclide_results[n]["models"][m_key]["dex_half_life_residual"]))
                for n in open_heavy_5
            ]
            imp = sum(
                1
                for n in open_emitters
                if nuclide_results[n]["models"][m_key]["abs_dex_improved_vs_bare_WKB"]
            )
            wor = sum(
                1
                for n in open_emitters
                if nuclide_results[n]["models"][m_key]["worse_than_bare_WKB"]
            )
            cohort_prescriptions[m_key] = {
                "n_open_emitters": len(open_emitters),
                "median_abs_dex_open6": fmt(_median(abs_open6), dps=20),
                "mean_abs_dex_open6": fmt(_mean(abs_open6), dps=20),
                "median_abs_dex_heavy5": fmt(_median(abs_heavy5), dps=20),
                "mean_abs_dex_heavy5": fmt(_mean(abs_heavy5), dps=20),
                "improved_count_open6": imp,
                "worsened_count_open6": wor,
            }

        # 4. Scale-free relative ratios on Polonium (independent of overall normalization!)
        s_emp_210 = mp.mpf(nuclide_results["210Po"]["S_alpha_required_WKB"])
        s_emp_212 = mp.mpf(nuclide_results["212Po"]["S_alpha_required_WKB"])
        s_emp_214 = mp.mpf(nuclide_results["214Po"]["S_alpha_required_WKB"])

        ratio_214_212_racah = racah_weight(2, 5) / racah_weight(1, 5)  # 8/5 = 1.6
        ratio_214_212_1i11 = racah_weight(2, 6) / racah_weight(1, 6)  # 10/6 = 5/3
        ratio_214_212_uncorr = mp.mpf(1)
        ratio_214_212_emp = s_emp_214 / s_emp_212
        dex_ratio_214_212_racah = mp.log10(ratio_214_212_racah / ratio_214_212_emp)
        dex_ratio_214_212_1i11 = mp.log10(ratio_214_212_1i11 / ratio_214_212_emp)
        dex_ratio_214_212_uncorr = mp.log10(ratio_214_212_uncorr / ratio_214_212_emp)

        ratio_212_210_racah = (racah_weight(1, 5) * racah_weight(1, 5)) / (
            racah_weight(1, 5) * racah_weight(1, 1)
        )  # 25/5 = 5
        ratio_212_210_uncorr = (mp.mpf(1) / mp.mpf(100)) / (mp.mpf(1) / mp.mpf(20))  # 1/5 = 0.2
        ratio_212_210_emp = s_emp_212 / s_emp_210
        dex_ratio_212_210_racah = mp.log10(ratio_212_210_racah / ratio_212_210_emp)
        dex_ratio_212_210_uncorr = mp.log10(ratio_212_210_uncorr / ratio_212_210_emp)

        relative_ratios = {
            "open_shell_pair_addition_214Po_over_212Po": {
                "Racah_coherent_W_ratio": fmt(ratio_214_212_racah, dps=20),
                "Racah_1i11_2_W_ratio": fmt(ratio_214_212_1i11, dps=20),
                "literal_uncorrelated_ratio": fmt(ratio_214_212_uncorr, dps=20),
                "WKB_empirical_S_ratio": fmt(ratio_214_212_emp, dps=20),
                "dex_error_Racah_coherent": fmt(dex_ratio_214_212_racah, dps=15),
                "dex_error_Racah_1i11_2": fmt(dex_ratio_214_212_1i11, dps=15),
                "dex_error_literal_uncorrelated": fmt(dex_ratio_214_212_uncorr, dps=15),
            },
            "shell_closure_jump_212Po_over_210Po": {
                "Racah_coherent_W_ratio": fmt(ratio_212_210_racah, dps=20),
                "literal_uncorrelated_ratio": fmt(ratio_212_210_uncorr, dps=20),
                "WKB_empirical_S_ratio": fmt(ratio_212_210_emp, dps=20),
                "dex_error_Racah_coherent": fmt(dex_ratio_212_210_racah, dps=15),
                "dex_error_literal_uncorrelated": fmt(dex_ratio_212_210_uncorr, dps=15),
                "note": (
                    "Pure angular/combinatorial Racah coherence gives 5x enhancement across N=126 "
                    "vs 8.09x empirical (-0.209 dex remaining radial/shell-gap hindrance), whereas "
                    "literal uncorrelated counting gives 0.20x (wrong direction by -1.607 dex)."
                ),
            },
        }

        print("=== qou-q0gw: Mayer-Jensen / Racah Seniority Preformation (85 dps, Proton Pin) ===")
        print(f"  Fock-space vs k*(Omega-k+1) max residual = {fmt(fock_max_resid, dps=10)}")
        print(f"  MJ (2v)(2j+3-2v) == 4*W(v,Omega) max residual = {fmt(mj_identity_max_resid, dps=10)}")
        print(
            f"  Open-shell 6-emitter median |dex|: bare WKB = "
            f"{mp.nstr(_median(bare_abs_open6), 4)} dex vs "
            f"M6 discrete Racah = {mp.nstr(mp.mpf(cohort_prescriptions['M6_discrete_midshell_racah']['median_abs_dex_open6']), 4)} dex, "
            f"M5 MJ deg^2 = {mp.nstr(mp.mpf(cohort_prescriptions['M5_mayer_jensen_deg_sq']['median_abs_dex_open6']), 4)} dex"
        )
        for nuc in ("8Be", "210Po", "212Po", "214Po", "222Rn", "226Ra", "238U"):
            nr = nuclide_results[nuc]
            print(
                f"\n  {nuc} (W_p={nr['W_p']}, W_n={nr['W_n']}, W_joint={nr['W_joint']}, "
                f"S_req={mp.nstr(mp.mpf(nr['S_alpha_required_WKB']), 5)}, "
                f"bare_dex={mp.nstr(mp.mpf(nr['dex_bare_WKB']), 5)}):"
            )
            for m_key, m_val in nr["models"].items():
                print(
                    f"    {m_key:<36} S={mp.nstr(mp.mpf(m_val['S_pred']), 5):<8} "
                    f"dex={mp.nstr(mp.mpf(m_val['dex_half_life_residual']), 5):>8} "
                    f"({'WORSE' if m_val['worse_than_bare_WKB'] else 'IMPROVED/TIED'})"
                )

        m2_beats_m0_open_po = int(
            abs(mp.mpf(nuclide_results["212Po"]["models"]["M2_per_subshell_opnorm_coherent"]["dex_half_life_residual"]))
            < abs(mp.mpf(nuclide_results["212Po"]["models"]["M0_literal_uncorrelated_MJ"]["dex_half_life_residual"]))
            and abs(mp.mpf(nuclide_results["214Po"]["models"]["M2_per_subshell_opnorm_coherent"]["dex_half_life_residual"]))
            < abs(mp.mpf(nuclide_results["214Po"]["models"]["M0_literal_uncorrelated_MJ"]["dex_half_life_residual"]))
        )
        m5_recovers_po210_1_over_20 = abs(
            mp.mpf(nuclide_results["210Po"]["models"]["M5_mayer_jensen_deg_sq"]["S_pred"])
            - (mp.mpf(1) / mp.mpf(20))
        )
        m2_214po_overshoots_bare = int(
            bool(nuclide_results["214Po"]["models"]["M2_per_subshell_opnorm_coherent"]["worse_than_bare_WKB"])
        )
        actinides_all_worsen_under_m6 = int(
            all(
                bool(nuclide_results[n]["models"]["M6_discrete_midshell_racah"]["worse_than_bare_WKB"])
                for n in ("222Rn", "226Ra", "238U")
            )
        )
        cohort_median_worsens_vs_0p35_bare = int(
            mp.mpf(cohort_prescriptions["M6_discrete_midshell_racah"]["median_abs_dex_open6"])
            > _median(bare_abs_open6)
        )

        wb = WitnessBuilder(Path(__file__).stem, engine="mpmath")
        wb.set_description(
            "85-dps zero-fit evaluation of Mayer-Jensen / Racah seniority-0 coherent-pair "
            "alpha-cluster preformation (Lean QOU.Nuclear.SeniorityAlphaPreformation and "
            "QOU.Nuclear.AlphaSeniorityPreformation) across 8Be, 210Po (N=126 closed), "
            "open-shell 212Po and 214Po (2g_9/2 and 1i_11/2 intruder orbitals), and "
            "barrier-blocked heavy emitters (222Rn, 226Ra, 238U), benchmarking against "
            "the 0.352 dex bare-WKB open-shell median (Bean qou-q0gw)."
        )
        wb.add_parameter("q0", fmt(q0, dps=OUT_DPS))
        wb.add_parameter("q0_pin", "proton (qou_substrate.constants.q_at)")
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("output_dps", OUT_DPS)
        wb.add_parameter("preregistration_commit", "9a66767a695")
        wb.add_parameter("lean_module", "QOU/Nuclear/SeniorityAlphaPreformation.lean")
        wb.add_parameter("source_witness", str(QI2JL_WITNESS.relative_to(_ROOT)))
        wb.add_data("fock_space_verification", {
            "max_residual_vs_closed_form": fmt(fock_max_resid, dps=OUT_DPS),
            "max_mayer_jensen_2j_identity_residual": fmt(mj_identity_max_resid, dps=OUT_DPS),
            "grid": fock_checks,
        })
        wb.add_data("scale_free_polonium_ratios", relative_ratios)
        wb.add_data("open_shell_cohort_wkb_comparison", cohort_prescriptions)
        wb.add_data("nuclide_evaluations", nuclide_results)
        wb.add_data("honest_summary", {
            "what_racah_coherence_resolves": (
                "Unifies 210Po's Mayer-Jensen 1/20 factor (S_MJ(9,1)*S_MJ(1,1) = (1/10)*(1/2) = 1/20, "
                "+0.044 dex) with Racah seniority-0 coherent pairing (2v)(2j+3-2v) = 4v(Omega+1-v): "
                "replaces the inverted 0.20x open-vs-closed ratio and flat 1.00x 214Po/212Po ratio "
                "of literal uncorrelated counting with W(214Po)/W(212Po) = 8/5 = 1.6000 (-0.0066 dex "
                "vs empirical 1.6245; 5/3 = 1.6667 or +0.0111 dex in 1i_11/2) and W(212Po)/W(210Po) "
                "= 5.0000, improving 212Po from -0.350 dex (bare WKB) / +1.650 dex (literal MJ) to "
                "+0.161 dex (S = 25/81 in 2g_9/2) or +0.206 dex (S = 5/18 in 1i_11/2)."
            ),
            "what_still_misses": (
                "Across the full 6-emitter open-shell Gamow cohort (bare WKB mean |dex| = 0.352 dex, "
                "median |dex| = 0.270 dex), derived seniority S_alpha improves 212Po (-0.350 -> +0.161 dex) "
                "and leaves 8Be tied (S_M6 = 1), but raises the 6-emitter open-shell mean |dex| to "
                "0.482 dex and median |dex| to 0.470 dex (M6 discrete Racah; 1.977 dex median under M5 "
                "degeneracy-squared MJ): 214Po slightly overshoots bare WKB (+0.168 vs -0.139 dex), and "
                "deformed/heavy emitters 222Rn, 226Ra, 238U have T_WKB > T_exp (S_req > 1) so every "
                "admissible 0 < S_alpha <= 1 increases |dex| "
                "(SeniorityAlphaPreformation.seniority_cannot_close_barrier_excess)."
            ),
        })

        wb.add_assertion(
            "fock_space_and_mayer_jensen_2j_identities_exact",
            fmt(max(fock_max_resid, mj_identity_max_resid), dps=15),
            "0",
            "1e-75",
            source="SeniorityAlphaPreformation.mayerJensenFourWeight_eq_four_racah",
        )
        wb.add_assertion(
            "mayer_jensen_deg_sq_recovers_exact_1_over_20_on_210Po",
            fmt(m5_recovers_po210_1_over_20, dps=15),
            "0",
            "1e-75",
            source="SeniorityAlphaPreformation.mayerJensenDegNorm_single_pair_eq_inv_deg",
        )
        wb.add_assertion(
            "open_shell_214Po_over_212Po_racah_ratio_within_0p02_dex",
            fmt(abs(dex_ratio_214_212_racah), dps=15),
            "0",
            "2e-2",
            source="W(2,5)/W(1,5) = 8/5 vs WKB S_req(214Po)/S_req(212Po)",
        )
        wb.add_assertion(
            "coherent_opnorm_M2_beats_literal_MJ_M0_on_open_shell_Po",
            m2_beats_m0_open_po,
            1,
            0,
            source="212Po and 214Po |dex| under M2 vs M0",
        )
        wb.add_assertion(
            "honest_negative_M2_slightly_overshoots_bare_WKB_on_214Po",
            m2_214po_overshoots_bare,
            1,
            0,
            source="S_M2(214Po) = 40/81 -> +0.1676 dex vs bare WKB -0.1388 dex",
        )
        wb.add_assertion(
            "barrier_blocked_actinides_and_cohort_median_honestly_reported",
            actinides_all_worsen_under_m6 * cohort_median_worsens_vs_0p35_bare,
            1,
            0,
            source="SeniorityAlphaPreformation.seniority_cannot_close_barrier_excess",
        )
        wb.add_caveat(
            "Diagnostic zero-fit 85-dps evaluation (pre-registered in PREREGISTRATION.md). "
            "T_exp enters strictly at the comparison boundary; no normalization or shell "
            "occupancy was adjusted against half-life data."
        )
        out = wb.save({"q0Anchor": "proton", "q0Value": fmt(q0, dps=OUT_DPS)})
        print(f"\nwitness -> {out}")
        return 0


if __name__ == "__main__":
    raise SystemExit(main())

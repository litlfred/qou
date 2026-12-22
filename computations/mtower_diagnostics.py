"""M_tower wiring and diagnostic routes (front F7b, 2026-12-01).

Owner, 2026-12-01 (relayed by the M_tower lead): "wire o=up all slots/biding we can to compute... what still
outstanding that is tracatable?". Nothing here is a new choice and nothing is fitted. This producer
  (1) asserts the derived slot function: f(x) = h Sum_m ln(1 + x q^-(2m+1)) = -Li_2^q(-x), its closed-form slot
      constant (F18 N1, PR #10607: f(1) = h(pi^2/(24 ln q) - ln q/24) + O(e^(-pi^2/ln q)), from E(1) = p^(1/48) 𝔣(tau),
      𝔣 the Weber function) and the Gaussian orientation identity (F18 N3: f(x) + f(1/x) = 2 f(1) + h ln^2 x/(4 ln q)
      + O(e^(-pi^2/ln q))). The remainder is asserted at the size F18 states, not tighter;
  (2) checks the scored production row (form S, PR #10545) against its definition;
  (3)-(5) records the diagnostic (UNSCORED) binding routes and side quantities with their verdicts and Lean
      citations, reading their numbers from the merged probe outputs.

Run from the repository root:
    python3 computations/mtower_diagnostics.py
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parent
for _p in (str(HERE), str(HERE / "substrate"), str(REPO / "tools" / "qou-substrate" / "python")):
    if _p not in sys.path:
        sys.path.insert(0, _p)

import mpmath as mp  # noqa: E402

WORK_DPS = 100
OUT_DPS = 40

from _li_2_q_util import load_q_50dps  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402
from closed_form_cuts import geometric_bracket_sum  # noqa: E402

PRODUCTION = REPO / "computations" / "mtower-colour-fidelity.witness.json"


def fmt(v, d=OUT_DPS):
    return mp.nstr(v, d)


def slot_function(q):
    h = q - 1 / q

    def f(x):
        tot, t, step = mp.mpf(0), x / q, q ** -2
        while True:
            term = mp.log1p(t)
            tot += term
            if abs(term) < mp.mpf(10) ** (-(WORK_DPS + 5)):
                return h * tot
            t *= step

    lnq = mp.log(q)
    f1 = f(mp.mpf(1))
    f1_closed = h * (mp.pi ** 2 / (24 * lnq) - lnq / 24)
    remainder_scale = mp.exp(-mp.pi ** 2 / lnq)
    gauss = []
    for x in (mp.mpf("0.2475"), mp.mpf("1.69"), mp.mpf(5), mp.mpf("0.01"), mp.mpf(100)):
        lhs = f(x) + f(1 / x)
        rhs = 2 * f1 + h * mp.log(x) ** 2 / (4 * lnq)
        gauss.append({"x": fmt(x, 10), "lhs": fmt(lhs), "rhs": fmt(rhs), "residual": fmt(lhs - rhs, 5)})
    return f, f1, f1_closed, remainder_scale, gauss


PROBES = REPO / "computations" / "probes" / "mtower"
LEAN = "folio/quantum-observable-universe/lean/QOU"


def sha12(path: Path) -> str:
    import hashlib
    return hashlib.sha256(path.read_bytes()).hexdigest()[:12]


def grab(path: Path, pattern: str, group_names: tuple[str, ...]) -> dict:
    """Read numbers from a merged probe output (no value is copied into this file)."""
    import re
    text = path.read_text(encoding="utf-8")
    m = re.search(pattern, text, re.M)
    if not m:
        raise SystemExit(f"pattern not found in {path}: {pattern!r}")
    return {k: m.group(k) for k in group_names}


def main() -> int:
    with mp.workdps(max(WORK_DPS, mp.mp.dps)):
        return _main()


def _main() -> int:
    q = load_q_50dps()[0]
    h = q - 1 / q
    f, f1, f1_closed, rem, gauss = slot_function(q)

    def br(m):
        return (q ** m - q ** -m) / h

    # ---- (1) slot function -------------------------------------------------------------------------
    gauss_max = max(abs(mp.mpf(g["residual"])) for g in gauss)
    slot = {"f_of_1": fmt(f1), "f_of_1_closed_form": fmt(f1_closed),
            "closed_form": "f(1) = h (pi^2/(24 ln q) - ln q/24) + O(e^(-pi^2/ln q))  [F18 N1: E(1) = p^(1/48) Weber(tau)]",
            "closed_form_residual": fmt(f1 - f1_closed, 5),
            "remainder_scale_exp_minus_pi2_over_lnq": fmt(rem, 5),
            "gaussian_identity": "f(x) + f(1/x) = 2 f(1) + h ln^2 x/(4 ln q) + O(e^(-pi^2/ln q))  [F18 N3]",
            "gaussian_checks": gauss, "gaussian_max_residual": fmt(gauss_max, 5),
            "source": "docs/audits/2026-12-01-mtower-f18-dilog-routes.md (N1, N3), PR #10607"}

    # ---- (2) production row (form S) as the scalar Markov state of the K0-valued mass ----------------
    prod = json.loads(PRODUCTION.read_text())
    pdata = prod["data"]
    K = int(prod["parameters"]["K"])
    tau = [br(k + 1) / br(2) ** k for k in range(0, K + 1)]          # tau(P_0) = 1
    # Σ_k [k+1] t^k at t = 1/[2] in closed form 1/((1 − qt)(1 − t/q)) (the
    # generating function of the q-integers), not an extrapolated sum.
    markov_total = geometric_bracket_sum(q)
    recompute_dev = mp.mpf(0)
    for nm, pc in pdata["pieces"].items():
        rh = [mp.mpf(v) for v in pc["R_hat_by_k"]]
        m_s = mp.fsum(tau[k] * (f(1 / rh[k - 1]) - f1) for k in range(1, K + 1))
        recompute_dev = max(recompute_dev, abs(m_s - mp.mpf(pc["M_K"])))
    k0 = {"statement": "The scored row's mass is phi_Markov(M(W)), M(W) = Sum_k m_k [V_k] in K0(Rep U_q sl2) (F12k, "
                       "PR #10616), with the Markov (closed-link trace) state phi([V_k]) = tau(P_k) = [k+1]/[2]^k and "
                       "m_k = f(1/R^_k) - f(1) (form S): M_S = Sum_k tau(P_k)(f(1/R^_k) - f(1)).",
          "recomputed_from_R_hat_max_dev": fmt(recompute_dev, 5),
          "markov_total_Sum_k_ge_0_tau": fmt(markov_total, 30), "bracket_2_squared": fmt(br(2) ** 2, 30),
          "note": "recomputed from the witness's 20-digit R^_k, so agreement is to ~1e-18, not 1e-40",
          "lean": "computations/probes/mtower/f12k_k0_states.lean (F12k: multiplicative_state_forced, qdim_bridge)"}

    # cross-check against F10o's independent D-form nucleon masses at K = 20
    f10o = PROBES / "f10o_highk_probe.out.txt"
    g20 = grab(f10o, r"^20 Rn-Rp \S+ rad \S+ Dp (?P<Dp>\S+) Dn (?P<Dn>\S+) De \S+ dnp (?P<dnp>\S+)", ("Dp", "Dn", "dnp"))
    s_tau = mp.fsum(tau[1:])
    D_p = -mp.mpf(pdata["pieces"]["p"]["M_K"])
    D_n = -mp.mpf(pdata["pieces"]["n"]["M_K"])
    xdev = max(abs(D_p - mp.mpf(g20["Dp"])), abs(D_n - mp.mpf(g20["Dn"])))
    k0["cross_check_F10o_K20"] = {"D_p_this": fmt(D_p, 20), "D_p_F10o": g20["Dp"], "D_n_this": fmt(D_n, 20),
                                  "D_n_F10o": g20["Dn"], "max_dev": fmt(xdev, 5), "source": f"{f10o.relative_to(REPO)} "
                                  f"(sha {sha12(f10o)})", "K": K, "Sum_k1_to_K_tau": fmt(s_tau, 20),
                                  "reading": "RECORD ONLY (the equality check production_D_masses_match_F10o_K20, tol 1e-13, is "
                                  "retired 2026-12-05): the F10o reference was computed on the former herm chart (fixed "
                                  "presentations, doubled word W^+ W, per-piece bond reference), where it agreed with production "
                                  "to 4.6e-15. Production has been the centre chart (E_Z conjugation average) with the common "
                                  "strand space bond reference since 2026-12-04 (owner cards), so max_dev is a chart difference, "
                                  "not an error. Backup reproduction: QOU_MTOWER_CHART=herm QOU_MTOWER_BOND_REF=per_piece.",
                                  "same_sign_of_Delta_D": bool((D_n - D_p > 0) and (mp.mpf(g20["dnp"]) > 0))}

    # ---- (3) diagnostic binding routes (UNSCORED) -----------------------------------------------------
    diag = []

    p = PROBES / "f3d_cluster_upper_probe.out.txt"
    u2 = grab(p, r"^\| 2H \| (?P<U>[\d.]+) \| \S+ \| (?P<MeV>[\d.]+) \|", ("U", "MeV"))
    u4 = grab(p, r"^\| 4He \| (?P<U>[\d.]+) \| \S+ \| (?P<MeV>[\d.]+) \|", ("U", "MeV"))
    ud4 = grab(p, r"^\| 4He \| (?P<U>[\d.]+) \| (?P<MeV>[\d.]+) \| [\d.]+ \| [\d.]+ \| (?P<short>[\d.]+) \|", ("U", "MeV", "short"))
    diag.append({"route": "whole-word bound under cluster decomposition", "pr": "#10573",
                 "verdict": "NEGATIVE", "canonical": "docs/audits/2026-11-30-mtower-open-questions.md",
                 "numbers": {"4He AME / upper bound (Q_beta, D)": ud4["short"]},
                 "lean": f"{LEAN}/MassTheory/MTower/WholeWordRatioBound.lean (cluster_binding_le, cluster_binding_le_D, tail_le)",
                 "source": f"{p.relative_to(REPO)} (sha {sha12(p)})"})

    p = PROBES / "f9e_port_colours_report.out.txt"
    pt = grab(p, r"K=3\s+T1 L: 2H =\s+(?P<b2>\S+)\s+3H/2H\s+(?P<r3>\S+)\s+3He/2H\s+(?P<r3he>\S+)\s+4He/2H\s+(?P<r4>\S+)",
              ("b2", "r3", "r3he", "r4"))
    p2 = PROBES / "f9e_pair_ports.out.txt"
    pp = grab(p2, r"^\s+T1: 2H = (?P<b2>\S+)\s+3H/2H (?P<r3>\S+)\s+3He/2H (?P<r3he>\S+)\s+4He/2H (?P<r4>\S+)",
              ("b2", "r3", "r3he", "r4"))
    diag.append({"route": "ports per nucleon and per pair (stretch sign)", "pr": "#10576 (F9c-F9e)",
                 "verdict": "NEGATIVE", "canonical": "computations/probes/mtower/briefs/f9e_port_colours_register.md",
                 "numbers": {"B(2H) per nucleon, per pair (T1, tower)": [pt["b2"], pp["b2"]]},
                 "lean": "computations/probes/mtower/f9d_port_cluster.lean (F9d.port_cluster, F9d.condExp_unique)",
                 "source": f"{p.relative_to(REPO)} (sha {sha12(p)}); {p2.relative_to(REPO)} (sha {sha12(p2)})"})

    p = PROBES / "f18_dilog_routes_probe.out.txt"
    nh = grab(p, r"def chart 1/R\^, lambda = 0\.5: B\(2H\) = (?P<b2>\S+), B\(3H\) = \S+, B\(3He\) = \S+, B\(4He\) = (?P<b4>\S+)\n"
                 r"\s+ratios 3H/2H, 3He/2H, 4He/2H = (?P<r3>\S+), (?P<r3he>\S+), (?P<r4>\S+)", ("b2", "b4", "r3", "r3he", "r4"))
    diag.append({"route": "Nahm multi-slot sum (pentagon / quantum exponential)", "pr": "#10607 (F18)",
                 "verdict": "NEGATIVE", "canonical": "docs/audits/2026-12-01-mtower-f18-dilog-routes.md",
                 "numbers": {"4He/2H (lambda = 1/2)": nh["r4"].rstrip()},
                 "lean": "computations/probes/mtower/f18_overunder_eps.lean (F18.eps3_borromean, F18.eps3_braid_rel)",
                 "source": f"{p.relative_to(REPO)} (sha {sha12(p)})"})

    p = PROBES / "mx0b" / "f15c_glued_modes_probe.out.txt"
    gm = grab(p, r"MAX over the pre-registered grid: B3/B2 = (?P<r3>\S+) at .*?;\s+B4/B2 = (?P<r4>\S+) at", ("r3", "r4"))
    diag.append({"route": "glued modes (PSD glue between nucleon modes)", "pr": "#10620 (F15c)",
                 "verdict": "NEGATIVE", "canonical": "computations/probes/mtower/mx0b/logdet_submodular_result.md",
                 "numbers": {"max 4He/2H over the grid": gm["r4"]},
                 "lean": f"{LEAN}/MassTheory/MTower/LogDetSubmodular.lean (sub_pairwise, group_diminishing)",
                 "source": f"{p.relative_to(REPO)} (sha {sha12(p)})"})

    p = PROBES / "f10j_c_block_probe.out.txt"
    cb = grab(p, r"T1 K = 30 \(t_K = \S+\):\n\s+D: B_D\(2H\) = (?P<b2>\S+) \[[^\]]*\]\s+3H/2H (?P<r3>\S+) \[[^\]]*\]\s+"
                 r"3He/2H (?P<r3he>\S+) \[[^\]]*\]\s+4He/2H (?P<r4>\S+)", ("b2", "r3", "r3he", "r4"))
    r4 = mp.mpf(cb["r4"])
    diag.append({"route": "cable full-twist couplers T1/T2 on the whole nucleus word", "pr": "#10560 (F10j(c))",
                 "verdict": "NEGATIVE" if not (mp.mpf("6.36") <= r4 <= mp.mpf("25.44")) else "PASSES",
                 "canonical": "computations/probes/mtower/briefs/f10j_c_block_register.md",
                 "numbers": {"4He/2H (T1, K = 30)": cb["r4"]},
                 "lean": "none in the library (probe-local f10j_cable.lean, f10j_fusion.lean)",
                 "source": f"{p.relative_to(REPO)} (sha {sha12(p)})"})

    # ---- (4) q-Koide ---------------------------------------------------------------------------------
    Qk = (q ** 2 + 1) ** 2 / (3 * (q ** 4 + 1))
    split = -(q ** 2 - 1) ** 2 / (3 * (q ** 4 + 1))
    d2 = q + 1 / q
    Q_sech = (1 + mp.sech(2 * mp.log(q))) / 3
    Q_fibre = d2 ** 2 / (3 * (d2 ** 2 - 2))
    koide_forms_dev = max(abs(Qk - Q_sech), abs(Qk - Q_fibre))
    koide = {"Q_of_q": "Q(q) = [2]_q^2/(3 [2]_{q^2}) = (q^2+1)^2/(3(q^4+1))", "Q_q0": fmt(Q_k := Qk),
             "Q_minus_two_thirds": fmt(Qk - mp.mpf(2) / 3),
             "closed_forms": "Q(q) = (1 + sech(2 ln q))/3 = d^2/(3(d^2 - 2)) at d = [2]_q (KoideFibreDimension)",
             "closed_forms_max_dev": fmt(koide_forms_dev, 5), "split_formula_residual": fmt(Qk - mp.mpf(2) / 3 - split, 5),
             "relative_shift_vs_two_thirds": fmt((Qk - mp.mpf(2) / 3) / (mp.mpf(2) / 3), 12),
             "untwisted": "X = 1 gives Q = 2/3 exactly (koide_untwisted)",
             "verdict": "DIAGNOSTIC: the twisted (Temperley-Lieb) weights shift Q(q0) below 2/3; the bridge to m_tau stays a premise",
             "lean": f"{LEAN}/StandardModel/KoideQVersion.lean (koide_Q, koide_untwisted, koide_pivotal_split)", "pr": "#10623"}

    # ---- (5) neutron heavier --------------------------------------------------------------------------
    import re
    rows = re.findall(r"^(\d+) Rn-Rp (\S+) rad \S+ Dp \S+ Dn \S+ De \S+ dnp (\S+)", f10o.read_text(), re.M)
    all_pos = all(mp.mpf(r[1]) > 0 and mp.mpf(r[2]) > 0 for r in rows)
    this_dnp = D_n - D_p
    neutron = {"statement": "R^_k(n) > R^_k(p) on every k tested, so D(n) > D(p): the tower makes the neutron heavier",
               "k_tested": [int(r[0]) for r in rows], "all_positive": all_pos,
               "Delta_D_K20_F10o": g20["dnp"], "Delta_D_K20_this_witness": fmt(this_dnp, 20),
               "status": "sign derived on the k tested; all-k only at first order in hbar (premise P_first_order); "
                         "the electron-unit ratio is refuted; nothing adopted",
               "lean": "computations/probes/mtower/f10o_free_neutron.lean (termwise_sign, diff_tail_bound); "
                       "f10o2_first_order.lean (leading_gap_pos)", "pr": "#10610, #10619",
               "source": f"{f10o.relative_to(REPO)} (sha {sha12(f10o)})"}

    side_rows = [
        {"route": "slot constant f(1) (Weber closed form)", "pr": "#10607", "verdict": "DERIVED",
         "numbers": {"f(1)": fmt(f1, 15)}, "canonical": "docs/audits/2026-12-01-mtower-f18-dilog-routes.md",
         "lean": "none (asserted numerically to e^(-pi^2/ln q))"},
        {"route": "orientation identity f(x) + f(1/x) (Gaussian)", "pr": "#10607", "verdict": "DERIVED",
         "numbers": {"max residual": fmt(gauss_max, 3)}, "canonical": "docs/audits/2026-12-01-mtower-f18-dilog-routes.md",
         "lean": "none (asserted numerically to e^(-pi^2/ln q))"},
        {"route": "q-Koide value Q(q0) = (1 + sech(2 ln q))/3 = d^2/(3(d^2 - 2)), d = [2]_q", "pr": "#10623",
         "verdict": "DIAGNOSTIC",
         "numbers": {"shift from 2/3": fmt((Qk - mp.mpf(2) / 3) / (mp.mpf(2) / 3) * 100, 5) + "%"},
         "canonical": "docs/audits/2026-12-01-tau-open-strand-premise-memo.md",
         "lean": f"{LEAN}/StandardModel/KoideQVersion.lean (koide_Q); {LEAN}/StandardModel/KoideFibreDimension.lean "
                 "(koide_from_dimension)"},
        {"route": "neutron heavier than proton (tower)", "pr": "#10610, #10619", "verdict": "DIAGNOSTIC",
         "numbers": {"Delta D (K = 20, tower)": g20["dnp"]},
         "canonical": "computations/probes/mtower/f10o_results.md",
         "lean": "computations/probes/mtower/f10o_free_neutron.lean (termwise_sign) [#10610]; "
                 "computations/probes/mtower/f10o2_first_order.lean (leading_gap_pos) [#10619]"},
    ]

    wb = (WitnessBuilder("mtower-diagnostics", engine="mpmath")
          .set_audit_only("docs/audits/2026-12-01-mtower-wiring-diagnostics.md")
          .set_description("M_tower wiring (F7b): the derived slot function, the scored production row as the Markov "
                           "state of the K0-valued mass, and the DIAGNOSTIC (unscored) binding routes with verdicts and "
                           "Lean citations. No fitting; no scored value is produced here.")
          .add_parameter("work_dps", WORK_DPS)
          .add_parameter("q0", fmt(q, 50))
          .add_data("slot_function", slot)
          .add_data("production_row_k0_state", k0)
          .add_data("diagnostic_routes", diag)
          .add_data("side_rows", side_rows)
          .add_data("q_koide", koide)
          .add_data("neutron_heavier", neutron)
          .add_data("role", "DIAGNOSTIC: nothing here is scored"))
    wb.add_assertion("f1_closed_form_within_stated_remainder", computed=fmt(abs(f1 - f1_closed), 5),
                     expected="0", tolerance=fmt(rem, 5), source="F18 N1 (PR #10607)")
    wb.add_assertion("gaussian_orientation_identity_within_stated_remainder", computed=fmt(gauss_max, 5),
                     expected="0", tolerance=fmt(rem, 5), source="F18 N3 (PR #10607), 5 values of x")
    wb.add_assertion("production_row_is_markov_state_of_k0_mass", computed=fmt(recompute_dev, 5), expected="0",
                     tolerance="1e-15", source="computations/mtower-colour-fidelity.witness.json R^_k (20 digits)")
    wb.add_assertion("markov_state_total_is_bracket2_squared", computed=fmt(abs(markov_total - br(2) ** 2), 5),
                     expected="0", tolerance="1e-60", source="Sum_k>=0 [k+1]/[2]^k = [2]^2")
    # RETIRED 2026-12-05: production_D_masses_match_F10o_K20 (|D_this - D_F10o| <= 1e-13). The F10o reference is the herm
    # chart; production is the centre chart (2026-12-04), so the two differ by design (0.684 at K = 20). Replaced by the
    # chart-robust statement the F10o reference still supports: both charts give D(n) > D(p) at K = 20.
    wb.add_assertion("production_and_F10o_agree_neutron_heavier_at_K20", computed=1 if k0["cross_check_F10o_K20"]["same_sign_of_Delta_D"] else 0,
                     expected=1, tolerance=0, source="F10o f10o_highk_probe.out.txt K = 20 row (herm chart) vs production (centre chart)")
    wb.add_assertion("q_koide_split_exact", computed=fmt(abs(Qk - mp.mpf(2) / 3 - split), 5), expected="0",
                     tolerance="1e-90", source="KoideQVersion.koide_pivotal_split")
    wb.add_assertion("q_koide_closed_forms_agree", computed=fmt(koide_forms_dev, 5), expected="0",
                     tolerance="1e-90", source="Q(q) = (1 + sech(2 ln q))/3 = d^2/(3(d^2-2)), d = [2]_q "
                     "(KoideQVersion, KoideFibreDimension.koide_from_dimension)")
    wb.add_assertion("neutron_heavier_on_every_tested_k", computed=1 if all_pos else 0, expected=1, tolerance=0,
                     source="F10o f10o_highk_probe.out.txt")
    path = wb.save()
    print(f"wrote {path}")
    print(json.dumps({"f1": slot["f_of_1"][:20], "gauss_max": slot["gaussian_max_residual"],
                      "k0_dev": k0["recomputed_from_R_hat_max_dev"], "F10o_dev": k0["cross_check_F10o_K20"]["max_dev"],
                      "koide_rel": koide["relative_shift_vs_two_thirds"], "neutron_all_pos": all_pos}, indent=1))
    for d in diag:
        print(d["route"], "|", d["verdict"][:60], "|", d["numbers"])
    return 0


if __name__ == "__main__":
    sys.exit(main())

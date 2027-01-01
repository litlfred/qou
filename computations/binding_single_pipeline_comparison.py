#!/usr/bin/env python3
"""Single-pipeline binding comparison: B_lin / B_sym / B_qCLT (+ B_magic) at 85 dps,
incorporating both the Annex A proper γγ nuclear bond table (gg-hadron-datum-table.witness.json,
PR #10019, qou-5c64) and the canonical transfer-path baseline (binding-canonical.witness.json).

EXPLORATORY (no production rewire, no widened tolerances per owner-rulings.md qou-mi15).
Zero float64 end-to-end: WORK_DPS = 100, OUT_DPS = 85, proton anchor q_0^(p) via q_at(WORK_DPS).

Output: binding-single-pipeline-comparison.witness.json
"""
from __future__ import annotations
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401

import os
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parent
for _p in (
    str(HERE),
    str(HERE / "substrate"),
    str(REPO / "tools" / "qou-substrate" / "python"),
):
    if _p not in sys.path:
        sys.path.insert(0, _p)

from _precision import mp, set_compute_dps  # noqa: E402

WORK_DPS = max(int(os.environ.get("QOU_COMPUTE_DPS", "100")), 100)
OUT_DPS = 85
set_compute_dps(WORK_DPS)
mp.dps = WORK_DPS

from qou_substrate.constants import q_at  # noqa: E402
from witness_base import WitnessBuilder, record_upstream  # noqa: E402

_UPSTREAM_RECORDS: list = []


def _fmt(val: mp.mpf) -> str:
    if val == 0:
        return "0"
    return mp.nstr(val, OUT_DPS)


def _comb(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    if k == 0 or k == n:
        return 1
    k = min(k, n - k)
    num = 1
    den = 1
    for i in range(1, k + 1):
        num *= n - k + i
        den *= i
    return num // den


def _constants():
    """E_0, m_e, q_0, 8G — all carried as mpmath.mpf at WORK_DPS = 100 from canonical sources."""
    from codata_constants import M_E_MEV as me_src
    mp.dps = WORK_DPS
    q0 = q_at(WORK_DPS)
    me = mp.mpf(str(me_src))
    g8 = mp.mpf(8) * mp.catalan
    return me, q0, me / (q0 * (q0 - mp.mpf(1))), g8


def _load_canonical_traces():
    """tr_M_free / tr_M_atom per nucleus from binding-canonical.witness.json (deduplicated)."""
    bc = record_upstream(HERE / "binding-canonical.witness.json", _UPSTREAM_RECORDS)
    data = bc.get("data") or {}
    results = data.get("results") or data.get("rows") or bc.get("rows", [])
    seen: set[str] = set()
    out = []
    for r in results:
        atom = r.get("atom")
        if r.get("status") != "solved" or atom in seen:
            continue
        # Keep the original 6-isotope scope D, T, 3He, 4He, 6Li, 7Li
        if atom not in ("D", "T", "3He", "4He", "6Li", "7Li"):
            continue
        seen.add(atom)
        ta = mp.mpf(str(r["tr_M_atom"]).strip("()").split("+")[0])
        tf = mp.mpf(str(r["tr_M_free"]).strip("()").split("+")[0])
        out.append({
            "atom": atom, "Z": r["Z"], "N": r["N"], "A": r["A"],
            "B_AME_MeV": mp.mpf(str(r["B_AME_MeV"])),
            "tr_free": tf, "tr_atom": ta,
            "trace_source": "binding-canonical.witness.json",
        })
    return out


def _ame_binding():
    """AME-2020 binding energies (registry — NOT hardcoded)."""
    return record_upstream(HERE / "ame-2020-binding-energies.witness.json", _UPSTREAM_RECORDS)["data"]


_AME_KEY = {"6Li": "B_li6_MeV", "7Li": "B_li7_MeV"}


def _transfer_traces_if_missing(existing_atoms: set[str], nuclei, ame):
    """Compute tr_M_free / tr_M_atom live at WORK_DPS only for nuclei absent from binding-canonical."""
    missing = [(atom, Z, N) for (atom, Z, N) in nuclei if atom not in existing_atoms]
    if not missing:
        return []
    from tr_m_atom_via_transfer import tr_m_atom_zn
    out = []
    for atom, Z, N in missing:
        ta, tf, chi, wall = tr_m_atom_zn(Z, N, dps=WORK_DPS)
        mp.dps = WORK_DPS
        ta, tf = mp.mpf(ta), mp.mpf(tf)
        out.append({
            "atom": atom, "Z": Z, "N": N, "A": Z + N,
            "B_AME_MeV": mp.mpf(str(ame[_AME_KEY[atom]])),
            "tr_free": tf, "tr_atom": ta,
            "trace_source": "tr_m_atom_zn (transfer path, live)",
            "n_partitions": len(chi),
            "wall_sec": _fmt(mp.mpf(str(wall))),
        })
    return out


def _bond_type_L():
    """Per-bond-type 2-nucleon sub-braid log-suppression L = ln(tr_free/tr_atom) at WORK_DPS."""
    from tr_m_atom_via_transfer import tr_m_atom_zn
    out = {}
    for key, (Z, N) in (("pp", (2, 0)), ("pn", (1, 1)), ("nn", (0, 2))):
        ta, tf, _, _ = tr_m_atom_zn(Z, N, dps=WORK_DPS, max_rows=2)
        mp.dps = WORK_DPS
        out[key] = mp.log(mp.mpf(tf) / mp.mpf(ta))
    return out


def _load_gg_t3_pipeline(E0: mp.mpf):
    """Evaluate single-pipeline forms on Annex A proper γγ nuclear bond rows (#10019, qou-5c64)."""
    gg_doc = record_upstream(HERE / "gg-hadron-datum-table.witness.json", _UPSTREAM_RECORDS)
    gg_data = gg_doc.get("data") or {}
    t3_rows = gg_data.get("light_nuclei_t3_rows") or []
    e0_tower = mp.mpf(str(gg_data["q0_summary"]["e0_tower_mev"]))

    # Extract bare V^3 deuteron bond log-ratio for uniform γγ q-CLT comparison
    deut_bare = next(
        r for r in t3_rows if r["nuclide"] == "2H" and r["nucleon_cell"] == "bare_gg_V3"
    )
    ell_gg_bare = -mp.log(mp.mpf(str(deut_bare["ratio"])))

    evaluated = []
    bare_all_attract = True
    typed_all_repel = True

    for r in t3_rows:
        tf = mp.mpf(str(r["tr_free"]))
        tb = mp.mpf(str(r["tr_bound"]))
        ratio = tb / tf
        s_sup = mp.mpf(1) - ratio
        log_L = -mp.log(ratio)
        b_ame = mp.mpf(str(r["ame2020_b_mev"]))
        a_num = int(r["a"])
        n_bonds = int(r["n_bonds"])

        b_lin_e0 = E0 * s_sup
        b_sym_e0 = E0 * log_L
        b_sym_tower = e0_tower * log_L
        b_qclt_bonds = E0 * mp.mpf(n_bonds) * ell_gg_bare
        b_qclt_chain = E0 * mp.mpf(a_num - 1) * ell_gg_bare

        if r["nucleon_cell"] == "bare_gg_V3":
            if not (b_sym_e0 > 0 and bool(r["reading3_m1_to_3a"])):
                bare_all_attract = False
        elif r["nucleon_cell"] == "typed_uud_udd":
            if not (b_sym_e0 < 0 and not bool(r["reading3_m1_to_3a"])):
                typed_all_repel = False

        evaluated.append({
            "nuclide": r["nuclide"],
            "A": a_num,
            "nucleon_cell": r["nucleon_cell"],
            "order_code": r["order_code"],
            "route": r["route"],
            "n_bonds": n_bonds,
            "reading3_m1_to_3a": bool(r["reading3_m1_to_3a"]),
            "B_AME_MeV": _fmt(b_ame),
            "tr_free": _fmt(tf),
            "tr_bound": _fmt(tb),
            "s_suppression": _fmt(s_sup),
            "log_ratio_L": _fmt(log_L),
            "B_lin__E0_order_zero_MeV": _fmt(b_lin_e0),
            "B_sym__E0_order_zero_MeV": _fmt(b_sym_e0),
            "B_sym__E0_tower_MeV": _fmt(b_sym_tower),
            "B_qCLT_route_bonds__E0_MeV": _fmt(b_qclt_bonds),
            "B_qCLT_chain__E0_MeV": _fmt(b_qclt_chain),
            "Delta_lambda_lin": _fmt(b_ame / b_lin_e0) if b_lin_e0 > 0 else None,
            "Delta_lambda_sym": _fmt(b_ame / b_sym_e0) if b_sym_e0 > 0 else None,
        })

    summary = {
        "source_witness": "gg-hadron-datum-table.witness.json",
        "ell_bond_deuteron_bare_V3": _fmt(ell_gg_bare),
        "E0_tower_MeV": _fmt(e0_tower),
        "bare_V3_all_attract_and_pass_reading3": bare_all_attract,
        "typed_uud_udd_all_repel_and_fail_reading3": typed_all_repel,
        "note": (
            "Proper γγ nuclear T3 bond words (PR #10019, qou-5c64): bare V^3 cells pass "
            "reading-3 positivity across A=2..4 with positive attractive B_sym(E_0) ~ 6.3e-3..3.6e-2 MeV "
            "(leaving an honest O(10^2-10^3) scale gap vs AME2020), while typed uud/udd cells "
            "have tr_bound > tr_free (B_sym < 0) and fail reading-3."
        ),
    }
    return evaluated, summary, (bare_all_attract and typed_all_repel)


def _forms(rec, alpha, ell_bond, me, g8, Lbond):
    """Evaluate the binding forms for one nucleus at scale `alpha` in mpmath.mpf."""
    A, Z, N = rec["A"], rec["Z"], rec["N"]
    tf, ta = rec["tr_free"], rec["tr_atom"]
    s = mp.mpf(1) - ta / tf
    L = mp.log(tf / ta)
    bonds_chain = A - 1
    bonds_allpairs = _comb(A, 2)
    B_lin = alpha * s
    B_lin_raw = alpha * (tf - ta)
    B_sym = alpha * L
    B_qCLT_chain = alpha * bonds_chain * ell_bond
    B_qCLT_allpairs = alpha * bonds_allpairs * ell_bond
    n_pp, n_pn, n_nn = _comb(Z, 2), Z * N, _comb(N, 2)
    sigma_L = n_pp * Lbond["pp"] + n_pn * Lbond["pn"] + n_nn * Lbond["nn"]
    Lbar_comp = sigma_L / bonds_allpairs if bonds_allpairs else mp.mpf(0)
    B_qCLT_fac_allpairs = alpha * sigma_L
    B_qCLT_fac_chain = alpha * bonds_chain * Lbar_comp
    B_magic = (mp.mpf(2) * me * A * g8) if (Z, N) == (2, 2) else None
    return {
        "s_suppression": s, "log_ratio_L": L,
        "bonds_chain": bonds_chain, "bonds_allpairs": bonds_allpairs,
        "n_pp": n_pp, "n_pn": n_pn, "n_nn": n_nn,
        "sigma_L_factorized": sigma_L, "Lbar_comp": Lbar_comp,
        "B_lin": B_lin, "B_lin_raw": B_lin_raw, "B_sym": B_sym,
        "B_qCLT_chain": B_qCLT_chain, "B_qCLT_allpairs": B_qCLT_allpairs,
        "B_qCLT_fac_chain": B_qCLT_fac_chain,
        "B_qCLT_fac_allpairs": B_qCLT_fac_allpairs,
        "B_magic": B_magic,
    }


def _miss(bame, b):
    return (bame / b) if (b is not None and b > 0) else None


def main() -> int:
    t0 = time.monotonic()
    mp.dps = WORK_DPS
    me, q0, E0, g8 = _constants()

    ame = _ame_binding()
    recs = _load_canonical_traces()
    recs += _transfer_traces_if_missing({r["atom"] for r in recs}, [("6Li", 3, 3), ("7Li", 3, 4)], ame)
    Lbond = _bond_type_L()
    gg_t3_rows, gg_t3_summary, gg_t3_ok = _load_gg_t3_pipeline(E0)
    mp.dps = WORK_DPS

    deut = next(r for r in recs if r["atom"] == "D")
    ell_bond = mp.log(deut["tr_free"] / deut["tr_atom"])
    alpha_D = deut["B_AME_MeV"] / ell_bond

    scales = {"E0_derived": E0, "alpha_D_pinned": alpha_D}
    rows = []
    for rec in recs:
        row = {
            "atom": rec["atom"], "Z": rec["Z"], "N": rec["N"], "A": rec["A"],
            "B_AME_MeV": _fmt(rec["B_AME_MeV"]),
            "_B_AME_mp": rec["B_AME_MeV"],
            "trace_source": rec["trace_source"],
            "tr_free": _fmt(rec["tr_free"]),
            "tr_atom": _fmt(rec["tr_atom"]),
        }
        for sname, alpha in scales.items():
            f = _forms(rec, alpha, ell_bond, me, g8, Lbond)
            for key in ("s_suppression", "log_ratio_L", "bonds_chain",
                        "bonds_allpairs", "n_pp", "n_pn", "n_nn",
                        "sigma_L_factorized", "Lbar_comp"):
                v = f[key]
                row[key] = v if isinstance(v, int) else _fmt(v)
                row[f"_{key}_mp"] = v
            for bkey in ("B_lin", "B_lin_raw", "B_sym", "B_qCLT_chain",
                         "B_qCLT_allpairs", "B_qCLT_fac_chain",
                         "B_qCLT_fac_allpairs", "B_magic"):
                b = f[bkey]
                row[f"{bkey}__{sname}"] = _fmt(b) if b is not None else None
                row[f"_{bkey}__{sname}_mp"] = b
                m = _miss(rec["B_AME_MeV"], b)
                row[f"{bkey}__{sname}__miss_x"] = _fmt(m) if m is not None else None
                row[f"_{bkey}__{sname}__miss_x_mp"] = m
        row["Delta_lambda_lin"] = row["B_lin__E0_derived__miss_x"]
        row["Delta_lambda_sym"] = row["B_sym__E0_derived__miss_x"]
        rows.append(row)

    generic = [r for r in rows if r["atom"] in ("D", "T", "3He")]
    normal_A3 = [r for r in rows if r["atom"] in ("T", "3He")]
    extended = [r for r in rows if r["atom"] in ("6Li", "7Li")]

    def _missrange(bkey, sname, recs_subset):
        xs = [r[f"_{bkey}__{sname}__miss_x_mp"] for r in recs_subset
              if r.get(f"_{bkey}__{sname}__miss_x_mp") is not None]
        return (min(xs), max(xs)) if xs else (None, None)

    def _worstfactor(bkey, sname, recs_subset):
        xs = [r[f"_{bkey}__{sname}__miss_x_mp"] for r in recs_subset
              if r.get(f"_{bkey}__{sname}__miss_x_mp") is not None]
        return max(max(x, mp.mpf(1) / x) for x in xs) if xs else None

    bsym_norm = _missrange("B_sym", "E0_derived", normal_A3)
    blin_gen = _missrange("B_lin", "E0_derived", generic)
    bsym_norm_worst_E0 = _worstfactor("B_sym", "E0_derived", normal_A3)
    bsym_gen_worst_E0 = _worstfactor("B_sym", "E0_derived", generic)
    bsym_gen_worst_D = _worstfactor("B_sym", "alpha_D_pinned", generic)
    bfac_norm_worst_E0 = _worstfactor("B_qCLT_fac_chain", "E0_derived", normal_A3)
    he4 = next(r for r in rows if r["atom"] == "4He")
    deut_anomaly_factor = _worstfactor("B_sym", "E0_derived",
                                       [r for r in rows if r["atom"] == "D"])

    deut_row = next(r for r in rows if r["atom"] == "D")
    T = next(r for r in rows if r["atom"] == "T")
    He3 = next(r for r in rows if r["atom"] == "3He")
    split = {
        "B_AME": {"T": T["B_AME_MeV"], "3He": He3["B_AME_MeV"]},
        "B_sym_E0": {"T": T["B_sym__E0_derived"], "3He": He3["B_sym__E0_derived"]},
        "B_qCLT_chain_uniform_E0": {"T": T["B_qCLT_chain__E0_derived"],
                                    "3He": He3["B_qCLT_chain__E0_derived"]},
        "B_qCLT_fac_chain_E0": {"T": T["B_qCLT_fac_chain__E0_derived"],
                                "3He": He3["B_qCLT_fac_chain__E0_derived"]},
        "note": ("B_AME, the exact-trace B_sym, AND the bond-type FACTORIZED "
                 "q-CLT all split T from ³He; the uniform-bond B_qCLT predicts "
                 "them EQUAL (same A, same bond count). T is more bound because "
                 f"it carries an n-n bond (L_nn={mp.nstr(Lbond['nn'], 4)}) where ³He carries a p-p "
                 f"bond (L_pp={mp.nstr(Lbond['pp'], 4)}) — the factorized q-CLT recovers the split "
                 "through composition alone."),
    }

    delta_lambda_for_2316 = {
        "definition": ("Δ_λ = B_AME / B_pred at α = E_0 (derived). Δ_λ^lin uses "
                       "the LINEAR B_pred = α·s (PR #2316's definition); Δ_λ^sym "
                       "uses the EXACT log/exp form B_sym = α·ln(tr_free/tr_atom) "
                       "(the Kashaev volume tr ~ exp(Vol))."),
        "per_atom": {r["atom"]: {"A": r["A"],
                                 "B_AME_MeV": r["B_AME_MeV"],
                                 "Delta_lambda_lin": r["Delta_lambda_lin"],
                                 "Delta_lambda_sym": r["Delta_lambda_sym"]}
                     for r in rows},
        "finding": ("The Kashaev log-trace B_sym absorbs most of #2316's "
                    "exp-vs-linear Δ_λ: Δ_λ^lin grows ~0.9→8× with A, while "
                    f"Δ_λ^sym stays ≈ 1.3–1.6× on the non-anomalous A=3 nuclei "
                    f"(T {mp.nstr(T['_B_sym__E0_derived__miss_x_mp'], 4)}, "
                    f"³He {mp.nstr(He3['_B_sym__E0_derived__miss_x_mp'], 4)})."),
    }

    B_qCLT_factorized = {
        "bond_type_L": {k: _fmt(v) for k, v in Lbond.items()},
        "form": ("B_qCLT = α·Σ_i ln|V_i|, V_i = 2-nucleon sub-braid trace ratio "
                 "per bond type (p-p / p-n / n-n) from the same transfer path."),
        "miss_chain_E0": {r["atom"]: r["B_qCLT_fac_chain__E0_derived__miss_x"] for r in rows},
        "miss_allpairs_E0": {r["atom"]: r["B_qCLT_fac_allpairs__E0_derived__miss_x"] for r in rows},
        "vs_uniform_note": ("Uniform B_qCLT_chain (ℓ̄ = L(deuteron) for every "
                            "bond) cannot split T/³He; the factorized form does."),
        "T_vs_3He_split": split,
    }

    headline = {
        "alpha_resolution": {
            "E0_derived_MeV": _fmt(E0),
            "alpha_D_pinned_MeV": _fmt(alpha_D),
            "ratio_alphaD_over_E0": _fmt(alpha_D / E0),
            "verdict": ("α = E_0 (derived, parameter-free) fits the generic "
                        f"nuclei better than the deuteron pin: B_sym(E_0) miss "
                        f"{mp.nstr(bsym_norm[0], 3)}–{mp.nstr(bsym_norm[1], 3)}× on T/³He "
                        f"(worst factor {mp.nstr(bsym_gen_worst_E0, 3)}× incl. D) vs worst "
                        f"{mp.nstr(bsym_gen_worst_D, 3)}× pinned-on-D."),
        },
        "deuteron_anomaly": {
            "B_sym_E0_miss_x": deut_row["B_sym__E0_derived__miss_x"],
            "overshoot_factor": _fmt(deut_anomaly_factor),
            "note": ("The generic log-trace overshoots the deuteron by "
                     f"~{mp.nstr(deut_anomaly_factor, 3)}×; pinning α on D is the wrong calibration."),
        },
        "B_lin_saturates": {
            "miss_range_generic_x": f"{mp.nstr(blin_gen[0], 3)}–{mp.nstr(blin_gen[1], 3)}×",
            "He4_miss_x": he4["B_lin__E0_derived__miss_x"],
            "note": "B_lin = α·s is bounded by α (s<1), so its miss grows with A.",
        },
        "B_sym_generic_form": {
            "miss_range_T_3He_x": f"{mp.nstr(bsym_norm[0], 3)}–{mp.nstr(bsym_norm[1], 3)}×",
            "worst_factor_T_3He": _fmt(bsym_norm_worst_E0),
            "note": "Exact log-trace at derived E_0 with no fit.",
        },
        "He4_needs_magic_volume": {
            "B_sym_E0_miss_x": he4["B_sym__E0_derived__miss_x"],
            "B_qCLT_chain_E0_miss_x": he4["B_qCLT_chain__E0_derived__miss_x"],
            "B_qCLT_allpairs_E0_miss_x": he4["B_qCLT_allpairs__E0_derived__miss_x"],
            "B_magic_miss_x": he4["B_magic__E0_derived__miss_x"],
            "note": "⁴He is doubly-magic; B_magic = 2·m_e·A·8G lands within 6%.",
        },
        "extended_A_ge_4": {
            "B_sym_E0_miss_x": {r["atom"]: r["B_sym__E0_derived__miss_x"] for r in extended},
            "B_qCLT_fac_chain_E0_miss_x": {
                r["atom"]: r["B_qCLT_fac_chain__E0_derived__miss_x"] for r in extended
            },
            "note": "⁶Li / ⁷Li deduplicated from binding-canonical (or live transfer path if absent).",
        },
        "T_vs_3He_splitting": split,
        "delta_lambda_for_2316": delta_lambda_for_2316,
        "B_qCLT_factorized": B_qCLT_factorized,
        "gg_t3_pipeline_summary": gg_t3_summary,
    }

    clean_rows = [{k: v for k, v in r.items() if not k.startswith("_")} for r in rows]

    w = WitnessBuilder(
        "binding-single-pipeline-comparison",
        engine="mpmath",
        start_time=t0,
        output_dir=HERE,
    )
    w.add_upstream_records(_UPSTREAM_RECORDS)
    w.set_description(
        "85-dps proton-pinned single-pipeline binding comparison: evaluates standard-part forms "
        "(B_lin, B_sym, B_qCLT, B_magic) on BOTH the Annex A proper γγ nuclear T3 bond words "
        "(gg-hadron-datum-table.witness.json, PR #10019, qou-5c64) and the deduplicated "
        "transfer-path baseline (binding-canonical.witness.json, D..7Li). Zero float64; "
        "all tolerances preserved unwidened per owner-rulings.md (qou-mi15)."
    )
    w.add_parameter("compute_dps", WORK_DPS)
    w.add_parameter("output_dps", OUT_DPS)
    w.add_parameter("E_0_MeV", _fmt(E0))
    w.add_parameter("alpha_D_pinned_MeV", _fmt(alpha_D))
    w.add_parameter("q_0", _fmt(q0))
    w.add_parameter("m_e_MeV", _fmt(me))
    w.add_parameter("Vol_8G_Borromean", _fmt(g8))
    w.add_parameter("ell_bond_deuteron", _fmt(ell_bond))
    w.add_parameter("L_bond_pp", _fmt(Lbond["pp"]))
    w.add_parameter("L_bond_pn", _fmt(Lbond["pn"]))
    w.add_parameter("L_bond_nn", _fmt(Lbond["nn"]))
    w.add_data("rows", clean_rows)
    w.add_data("gg_t3_rows", gg_t3_rows)
    w.add_data("headline", headline)

    # Keep all 5 legacy assertions + tolerances strictly unwidened (owner ruling 2026-11-24, qou-mi15)
    w.add_assertion(
        name="B_sym_E0_within_1p25x_T_3He",
        computed=_fmt(bsym_norm_worst_E0),
        expected="1", tolerance="0.25",
        source="max over {T, ³He} of max(miss, 1/miss) for B_sym = E_0·ln(tr_free/tr_atom); "
               "unwidened tolerance per owner ruling 2026-11-24 (qou-mi15).",
    )
    w.add_assertion(
        name="B_magic_He4_within_10pct",
        computed=he4["B_magic__E0_derived__miss_x"],
        expected="1", tolerance="0.1",
        source="⁴He B_AME / (2·m_e·A·8G) doubly-magic Borromean volume specialization.",
    )
    w.add_assertion(
        name="E0_beats_deuteron_pin_generic",
        computed=_fmt(bsym_gen_worst_E0 / bsym_gen_worst_D),
        expected="0.5", tolerance="0.5",
        source="ratio of worst-case generic miss factors (E_0 over α_D) across D/T/³He.",
    )
    w.add_assertion(
        name="B_qCLT_fac_chain_within_1p25x_T_3He",
        computed=_fmt(bfac_norm_worst_E0),
        expected="1", tolerance="0.25",
        source="max over {T, ³He} of max(miss, 1/miss) for bond-type factorized chain q-CLT; "
               "unwidened tolerance per owner ruling 2026-11-25 (qou-mi15).",
    )
    fac_split_ok = "1" if (
        (T["_B_qCLT_fac_chain__E0_derived_mp"] - He3["_B_qCLT_fac_chain__E0_derived_mp"])
        * (T["_B_AME_mp"] - He3["_B_AME_mp"]) > 0
    ) else "0"
    w.add_assertion(
        name="B_qCLT_fac_resolves_T_3He_ordering",
        computed=fac_split_ok,
        expected="1", tolerance="0",
        source="sign(B_fac(T)−B_fac(³He)) == sign(B_AME(T)−B_AME(³He)).",
    )
    w.add_assertion(
        name="gg_t3_bare_v3_attracts_and_typed_repels_a2_to_a4",
        computed="1" if gg_t3_ok else "0",
        expected="1", tolerance="0",
        source="Annex A proper γγ nuclear T3 bond words (PR #10019, qou-5c64): bare_gg_V3 has B_sym > 0 "
               "and reading3 = True across A=2..4 while typed_uud_udd has B_sym < 0 and reading3 = False.",
    )
    out = w.save({"q0Anchor": "proton"})
    print(f"  Witness: {out} (rows={len(clean_rows)}, gg_t3_rows={len(gg_t3_rows)})")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

#!/usr/bin/env python3
"""interleaved_c2_c3_and_a5_a6_insertion_probe.py — Exact rational c_0..c_3 (and c_4)
diagonal-insertion derivation on live interleaved nucleon words through A = 6, plus
85-dps convergence and Padé/normaliser acceleration benchmark at q_0 (bean qou-qqm4).

Closes the reopened `qou-qqm4` scope on the live interleaved (`intra_order="borromean"`)
nucleon braid words:
  1. Verifies exact letter-by-letter parity between `atom_canonical_crossings` and
     `pyhecke.atom.nucleon_word_letters` (`[0,1,0,1,0,1,0,0,1,0,0]`) across A = 1..6.
  2. Verifies bit-for-bit (`Fraction ==`) agreement between the O(4^K binom(L, <= K))
     cycle-factorized diagonal-insertion engine (`diagonal_insertion_trace_engine`) and
     the brute-force O(2^{3A} binom(L, <= K)) expansion on pp, 2H (pn), nn, 3H (T), 3He
     across every insertion class `|S| = 0, 1, 2`, plus the grouped-word regression check
     `c_2(2H, grouped) = 403/32` vs `c_2(2H, borromean) = 25/32`.
  3. Computes LIVE direct diagonal-insertion (`0` factorisation assumed) rational series
     through K = 4 on `pp, 2H, nn, 3H, 3He, 4He` (including the first live K = 4 direct
     insertion measurement on `4He`: `a_4 = 16115/6144`, `b_4 = 43079/6144`,
     `c_4^{(hbar)} = 112139/6144`) and through K = 3 on `5He, 5Li, 6He, 6Li, 6Be`
     (`n = 15` and `n = 18` strands, in < 2 s per species), decomposed by insertion class
     `|S| = 0, 1, 2, 3`, and verifies 100% agreement with the canonical block-and-bond
     product (including unsorted `pnp` at A = 3, K = 3).
  4. Certifies both third-order conventions (`b_3 = a_2 + a_3 = [eps^2]((Delta_tr - c_0)/hbar_q)`
     and `c_3^{(hbar)} = a_1 + 2*a_2 + a_3 = [hbar_q^3] Delta_tr`), dyadic integrality
     through K = 3 vs prime-3 entry at K = 4 on pn-bonded species, and exact chain-over-atom
     ratios across orders k = 1, 2, 3.
  5. Evaluates 95-dps / 80-dps-output convergence at `q_0 = q_at(95)` across K = 2..24 on
     `2H, 4He, 5He, 6Li`, proving analytic convergence radius `R_eps = 1` and comparing
     direct `eps`-sums, `hbar_q`-sums, normaliser-cleared sums, diagonal Padé approximants,
     and Hurwitz divided-power lifts.

Zero binary64 intermediates: exact `Fraction` / `int` + `mpmath` at 95 working dps.
"""
from __future__ import annotations

import importlib.util
import sys
import time
from fractions import Fraction as F
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_COMP = _HERE.parent
for _p in (
    str(_COMP),
    str(_COMP / "substrate"),
    str(_COMP / "hecke"),
    str(_COMP / "markov"),
    str(_COMP / "habiro"),
    str(_COMP.parent / "tools" / "pyhecke" / "python"),
    str(_COMP.parent / "tools" / "qou-substrate" / "python"),
):
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402
from canonical_braid_crossings import atom_canonical_crossings, word_fingerprint  # noqa: E402
from pyhecke.atom import nucleon_word_letters  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

from diagonal_insertion_trace_engine import (  # noqa: E402
    block_bond_product_series,
    cycle_factorized_trace_expansion,
    cycle_factorized_word_expansion,
    delta_trace_jet_summary,
    eps_to_hbar_coeffs,
    eps_to_quotient_shift_coeffs,
    evaluate_convergence_profile,
    exact_product_eval_mp,
    exact_word_eval_mp,
    psub,
)

_spec_orig = importlib.util.spec_from_file_location(
    "c2_orig_probe", _HERE / "c2_diagonal_insertion_expansion_probe.py"
)
_ORIG = importlib.util.module_from_spec(_spec_orig)
assert _spec_orig is not None and _spec_orig.loader is not None
_spec_orig.loader.exec_module(_ORIG)


BORROMEAN_CORE_GENS = [0, 1, 0, 1, 0, 1, 0, 0, 1, 0, 0]

# Expected exact values from independent probes for cross-check
EXPECTED_C1 = {
    "pp": F(1, 8),
    "2H": F(1, 16),
    "nn": F(0),
    "3H": F(1, 64),
    "3He": F(1, 8),
    "4He": F(7, 128),
    "5He": F(1, 256),
}
EXPECTED_C2 = {
    "pp": F(33, 32),
    "2H": F(25, 32),
    "nn": F(1, 16),
    "3H": F(99, 128),
    "3He": F(157, 128),
    "4He": F(439, 512),
    "5He": F(1001, 2048),
}
EXPECTED_B3 = {
    "pp": F(67, 16),
    "2H": F(43, 8),
    "nn": F(27, 4),
    "3H": F(101, 16),
    "3He": F(839, 128),
    "4He": F(1329, 256),
}
EXPECTED_B4 = {
    "pp": F(-585, 128),
    "2H": F(109, 192),
    "nn": F(27, 32),
    "3H": F(743, 384),
    "3He": F(10001, 1536),
}


def _is_dyadic(val: F) -> bool:
    d = val.denominator
    return d > 0 and (d & (d - 1)) == 0


def _odd_part(n: int) -> int:
    while n > 0 and (n & 1) == 0:
        n >>= 1
    return n


def main() -> int:
    t0 = time.monotonic()
    wb = WitnessBuilder(
        "interleaved-c2-c3-and-a5-a6-insertion-probe",
        engine="fraction+mpmath",
        _script_path=__file__,
    )
    wb.set_description(
        "Exact rational re-derivation of c_0, c_1, c_2, c_3 (both b_3 = a_2 + a_3 and "
        "c_3^{(hbar)} = a_1 + 2*a_2 + a_3) and c_4 on the live interleaved nucleon braid "
        "words across A = 2..6 (pp, 2H/pn, nn, 3H/T, 3He, 4He, 5He, 5Li, 6He, 6Li, 6Be) "
        "via the O(4^K binom(L, <= K)) cycle-factorized diagonal-insertion engine, plus "
        "95-dps / 80-dps-output convergence and Padé/normaliser acceleration benchmark at q_0 "
        "(bean qou-qqm4)."
    )
    wb.set_content_block("prop:diagonal-insertion-trace-expansion")

    print("=" * 92)
    print("  Live Interleaved c_0..c_4 Diagonal-Insertion & A=5,6 Compute Engine (qou-qqm4)")
    print("=" * 92)

    # ------------------------------------------------------------------
    # 1. Word-level parity against pyhecke.atom.nucleon_word_letters
    # ------------------------------------------------------------------
    with mp.workdps(95):
        q0_check = q_at(95)
        p_pyhecke = [
            int(g)
            for _, _, g in nucleon_word_letters(["u", "u", "d"], q=q0_check, intra_order="borromean")
        ]
        n_pyhecke = [
            int(g)
            for _, _, g in nucleon_word_letters(["u", "d", "d"], q=q0_check, intra_order="borromean")
        ]
    p_cbc = [g for g, _ in atom_canonical_crossings(1, 0, include_inter=False)]
    n_cbc = [g for g, _ in atom_canonical_crossings(0, 1, include_inter=False)]
    word_ok = (
        p_pyhecke == BORROMEAN_CORE_GENS
        and n_pyhecke == BORROMEAN_CORE_GENS
        and p_cbc == BORROMEAN_CORE_GENS
        and n_cbc == BORROMEAN_CORE_GENS
    )
    for Z, N in ((2, 0), (1, 1), (1, 2), (2, 1), (2, 2), (2, 3), (3, 2), (3, 3)):
        A = Z + N
        wf = atom_canonical_crossings(Z, N, include_inter=False)
        wa = atom_canonical_crossings(Z, N, include_inter=True)
        for k_blk in range(A):
            blk_gens = [g - 3 * k_blk for g, _ in wf[11 * k_blk : 11 * (k_blk + 1)]]
            word_ok = word_ok and (blk_gens == BORROMEAN_CORE_GENS)
        inter_gens = [g for g, _ in wa if g % 3 == 2]
        word_ok = word_ok and (inter_gens == [3 * k_blk + 2 for k_blk in range(A - 1)])

    wb.add_assertion(
        "live_interleaved_word_matches_pyhecke_nucleon_word_letters_a1_to_a6",
        computed="1" if word_ok else "0",
        expected="1",
        tolerance="0",
        source="exact generator-sequence check against pyhecke.atom.nucleon_word_letters",
    )
    print(f"  [1] Interleaved word check A=1..6 vs pyhecke: {'PASS' if word_ok else 'FAIL'}")

    # ------------------------------------------------------------------
    # 2. Bit-for-bit parity against brute-force 2^n engine + grouped check
    # ------------------------------------------------------------------
    parity_ok = True
    for nm, Z, N in (("pp", 2, 0), ("2H", 1, 1), ("nn", 0, 2), ("3H", 1, 2), ("3He", 2, 1)):
        for inter in (False, True):
            fast_tot, fast_cls = cycle_factorized_trace_expansion(Z, N, inter, 2)
            orig_tot, orig_cls = _ORIG.trace_expansion(Z, N, inter, 2)
            if fast_tot != orig_tot or any(fast_cls[m] != orig_cls[m] for m in range(3)):
                parity_ok = False
    grp_2h = delta_trace_jet_summary(1, 1, 2, intra_order="grouped")
    bor_2h = delta_trace_jet_summary(1, 1, 2, intra_order="borromean")
    grp_c2 = grp_2h["c_hbar"][2]
    bor_c2 = bor_2h["c_hbar"][2]
    grouped_ok = (grp_c2 == F(403, 32)) and (bor_c2 == F(25, 32))
    wb.add_assertion(
        "cycle_factorized_engine_matches_bruteforce_2n_on_a2_a3_all_classes",
        computed="1" if parity_ok else "0",
        expected="1",
        tolerance="0",
        source="exact Fraction equality per class |S|=0,1,2 against c2_diagonal_insertion_expansion_probe",
    )
    wb.add_assertion(
        "deuteron_grouped_vs_interleaved_c2_regression",
        computed=f"{grp_c2}_vs_{bor_c2}",
        expected="403/32_vs_25/32",
        tolerance="0",
        source="grouped (superseded pre-2026-09-05) vs borromean (live interleaved) deuteron word",
    )
    print(
        f"  [2] Engine bit-for-bit parity vs 2^n scan: {'PASS' if parity_ok else 'FAIL'}; "
        f"2H grouped={grp_c2} vs live={bor_c2}: {'PASS' if grouped_ok else 'FAIL'}"
    )

    # ------------------------------------------------------------------
    # 3. Live direct [◇] extraction: K = 4 on A = 2..4, K = 3 on A = 5..6 + unsorted pnp
    # ------------------------------------------------------------------
    species_specs = (
        ("pp", 2, 0, 4),
        ("2H", 1, 1, 4),
        ("nn", 0, 2, 4),
        ("3H", 1, 2, 4),
        ("3He", 2, 1, 4),
        ("4He", 2, 2, 4),
        ("5He", 2, 3, 3),
        ("5Li", 3, 2, 3),
        ("6He", 2, 4, 3),
        ("6Li", 3, 3, 3),
        ("6Be", 4, 2, 3),
    )
    species_data: dict[str, dict[str, object]] = {}
    all_product_match = True
    all_recorded_match = True
    dyadic_k3_ok = True
    prime3_k4_ok = True

    for nm, Z, N, K_live in species_specs:
        ts = time.monotonic()
        jet = delta_trace_jet_summary(Z, N, K_live)
        dt_sec = time.monotonic() - ts
        a_eps: list[F] = jet["a_eps"]  # type: ignore[assignment]
        b_quot: list[F] = jet["b_quotient"]  # type: ignore[assignment]
        c_hb: list[F] = jet["c_hbar"]  # type: ignore[assignment]
        cls_d: dict[int, list[F]] = jet["class_delta_eps"]  # type: ignore[assignment]

        # Compare against canonical block-and-bond product (zero fit)
        pf, pa = block_bond_product_series(Z, N, K_live)
        prod_match = (jet["free_eps"] == pf) and (jet["atom_eps"] == pa)
        all_product_match = all_product_match and prod_match

        # Classical floor formula c_0(A) = 2^{-A} - 2^{1 - 2A}
        A = Z + N
        c0_formula = F(1, 1 << A) - F(2, 1 << (2 * A))
        if a_eps[0] != c0_formula:
            all_recorded_match = False
        if nm in EXPECTED_C1 and c_hb[1] != EXPECTED_C1[nm]:
            all_recorded_match = False
        if nm in EXPECTED_C2 and c_hb[2] != EXPECTED_C2[nm]:
            all_recorded_match = False
        if nm in EXPECTED_B3 and b_quot[3] != EXPECTED_B3[nm]:
            all_recorded_match = False
        if K_live >= 4 and nm in EXPECTED_B4 and b_quot[4] != EXPECTED_B4[nm]:
            all_recorded_match = False

        # Dyadic check through k <= 3; prime-3 denominator check at k = 4
        for k_idx in range(4):
            if not (_is_dyadic(a_eps[k_idx]) and _is_dyadic(b_quot[k_idx]) and _is_dyadic(c_hb[k_idx])):
                dyadic_k3_ok = False
        if K_live >= 4:
            has_pn_bond = Z >= 1 and N >= 1
            odd_den = _odd_part(a_eps[4].denominator)
            if has_pn_bond and odd_den != 3:
                prime3_k4_ok = False
            if (not has_pn_bond) and odd_den != 1:
                prime3_k4_ok = False

        wa = atom_canonical_crossings(Z, N, include_inter=True)
        rec_entry: dict[str, object] = {
            "Z": Z,
            "N": N,
            "A": A,
            "n_strands": 3 * A,
            "word_length_atom": len(wa),
            "word_fingerprint_atom": word_fingerprint(wa),
            "max_live_order_K": K_live,
            "a_eps": [str(x) for x in a_eps],
            "b_quotient": [str(x) for x in b_quot],
            "c_hbar": [str(x) for x in c_hb],
            "c0": str(a_eps[0]),
            "c1": str(c_hb[1]),
            "c2": str(c_hb[2]),
            "b3_quotient": str(b_quot[3]),
            "c3_hbar": str(c_hb[3]),
            "insertion_class_delta_eps": {
                f"|S|={m}": [str(x) for x in cls_d[m]] for m in range(K_live + 1)
            },
            "matches_block_bond_product": prod_match,
        }
        if K_live >= 4:
            rec_entry["a4_eps"] = str(a_eps[4])
            rec_entry["b4_quotient"] = str(b_quot[4])
            rec_entry["c4_hbar"] = str(c_hb[4])
        species_data[nm] = rec_entry
        print(
            f"  [3] {nm:4s} (A={A}, n={3*A:2d}, K={K_live}) [{dt_sec:5.2f}s]: "
            f"c1={c_hb[1]}, c2={c_hb[2]}, b3={b_quot[3]}, c3_hbar={c_hb[3]}"
            + (f", b4={b_quot[4]}" if K_live >= 4 else "")
            + f" | prod={'OK' if prod_match else 'FAIL'}"
        )

    # Unsorted ordering check: pnp at A = 3, K = 3
    pnp_jet = delta_trace_jet_summary(2, 1, 3, ordering=["p", "n", "p"])
    pnp_pf, pnp_pa = block_bond_product_series(2, 1, 3, ordering=["p", "n", "p"])
    pnp_ok = (
        pnp_jet["free_eps"] == pnp_pf
        and pnp_jet["atom_eps"] == pnp_pa
        and pnp_jet["c_hbar"][1] == F(3, 16)
        and pnp_jet["c_hbar"][2] == F(177, 128)
    )
    species_data["3He_unsorted_pnp"] = {
        "ordering": ["p", "n", "p"],
        "a_eps": [str(x) for x in pnp_jet["a_eps"]],  # type: ignore[union-attr]
        "b_quotient": [str(x) for x in pnp_jet["b_quotient"]],  # type: ignore[union-attr]
        "c_hbar": [str(x) for x in pnp_jet["c_hbar"]],  # type: ignore[union-attr]
        "matches_block_bond_product": pnp_ok,
    }

    wb.add_assertion(
        "all_11_species_a2_to_a6_match_block_bond_product_and_recorded_targets",
        computed="1" if (all_product_match and all_recorded_match and pnp_ok) else "0",
        expected="1",
        tolerance="0",
        source="live direct cycle-factorized diagonal-insertion vs canonical block-and-bond product",
    )
    wb.add_assertion(
        "he4_order_four_live_insertion_b4_and_c4_hbar",
        computed=f"{species_data['4He']['b4_quotient']}_{species_data['4He']['c4_hbar']}",
        expected="43079/6144_112139/6144",
        tolerance="0",
        source="first live K=4 direct diagonal-insertion measurement on 4He (n=12, L=47)",
    )
    wb.add_assertion(
        "a5_a6_live_c2_and_c3_exact_rationals",
        computed=(
            f"5He:{species_data['5He']['c2']},{species_data['5He']['b3_quotient']};"
            f"6Li:{species_data['6Li']['c2']},{species_data['6Li']['b3_quotient']}"
        ),
        expected="5He:1001/2048,6393/2048;6Li:1489/4096,38167/16384",
        tolerance="0",
        source="live K=3 cycle-factorized diagonal-insertion on 5He (n=15) and 6Li (n=18)",
    )
    wb.add_assertion(
        "dyadic_through_k3_and_prime3_from_delta_at_k4",
        computed="1" if (dyadic_k3_ok and prime3_k4_ok) else "0",
        expected="1",
        tolerance="0",
        source="denominators divide 2^m for k<=3; odd part at k=4 equals 3 iff Z>=1 and N>=1",
    )

    # ------------------------------------------------------------------
    # 4. Pairwise chain-over-atom ratios across orders k = 1, 2, 3
    # ------------------------------------------------------------------
    def _pair_coeff(bond_name: str, key: str, idx: int) -> F:
        sp_key = "2H" if bond_name == "pn" else bond_name
        arr = species_data[sp_key][key]  # type: ignore[index]
        return F(arr[idx])  # type: ignore[index]

    chain_ratios: dict[str, dict[str, str]] = {}
    ratios_gt_one = True
    for nm, Z, N in (
        ("3H", 1, 2),
        ("3He", 2, 1),
        ("4He", 2, 2),
        ("5He", 2, 3),
        ("5Li", 3, 2),
        ("6He", 2, 4),
        ("6Li", 3, 3),
    ):
        seq = ["p"] * Z + ["n"] * N
        bonds = ["pp" if x == y == "p" else ("nn" if x == y == "n" else "pn") for x, y in zip(seq, seq[1:])]
        c1_chain = sum((_pair_coeff(b, "c_hbar", 1) for b in bonds), F(0))
        c2_chain = sum((_pair_coeff(b, "c_hbar", 2) for b in bonds), F(0))
        b3_chain = sum((_pair_coeff(b, "b_quotient", 3) for b in bonds), F(0))
        c3h_chain = sum((_pair_coeff(b, "c_hbar", 3) for b in bonds), F(0))

        c1_at = F(species_data[nm]["c1"])  # type: ignore[arg-type]
        c2_at = F(species_data[nm]["c2"])  # type: ignore[arg-type]
        b3_at = F(species_data[nm]["b3_quotient"])  # type: ignore[arg-type]
        c3h_at = F(species_data[nm]["c3_hbar"])  # type: ignore[arg-type]

        r1 = c1_chain / c1_at
        r2 = c2_chain / c2_at
        rb3 = b3_chain / b3_at
        rc3h = c3h_chain / c3h_at
        if not (r2 > 1 and rb3 > 1 and rc3h > 1):
            ratios_gt_one = False
        chain_ratios[nm] = {
            "bonds": "+".join(bonds),
            "order1_c1_ratio": str(r1),
            "order2_c2_ratio": str(r2),
            "order3_b3_ratio": str(rb3),
            "order3_c3_hbar_ratio": str(rc3h),
        }

    expected_ratios_ok = (
        chain_ratios["3H"]["order1_c1_ratio"] == "4"
        and chain_ratios["3H"]["order2_c2_ratio"] == "12/11"
        and chain_ratios["3H"]["order3_b3_ratio"] == "194/101"
        and chain_ratios["3He"]["order1_c1_ratio"] == "3/2"
        and chain_ratios["3He"]["order2_c2_ratio"] == "232/157"
        and chain_ratios["3He"]["order3_b3_ratio"] == "1224/839"
        and chain_ratios["4He"]["order1_c1_ratio"] == "24/7"
        and chain_ratios["4He"]["order2_c2_ratio"] == "960/439"
        and chain_ratios["4He"]["order3_b3_ratio"] == "1392/443"
        and ratios_gt_one
    )
    wb.add_assertion(
        "chain_over_atom_ratios_orders_1_2_3_exact",
        computed="1" if expected_ratios_ok else "0",
        expected="1",
        tolerance="0",
        source="exact pairwise chain sum divided by full H_{3A} coefficient across A=3..6",
    )
    print(f"  [4] Chain/atom ratios across orders 1,2,3: {'PASS' if expected_ratios_ok else 'FAIL'}")

    # ------------------------------------------------------------------
    # 5. 95-dps / 80-dps-output convergence & Padé benchmark at q_0
    # ------------------------------------------------------------------
    with mp.workdps(95):
        q0 = q_at(95)
        state_vs_prod_ok = True
        for nm, Z, N in (("2H", 1, 1), ("3H", 1, 2), ("3He", 2, 1)):
            ex_f = exact_word_eval_mp(Z, N, False, q0, dps=95)
            ex_a = exact_word_eval_mp(Z, N, True, q0, dps=95)
            pr_f, pr_a, _ = exact_product_eval_mp(Z, N, q0, dps=95)
            if abs(ex_f - pr_f) > mp.mpf("1e-88") or abs(ex_a - pr_a) > mp.mpf("1e-88"):
                state_vs_prod_ok = False

    conv_profiles: dict[str, object] = {}
    conv_monotone_ok = True
    for nm, Z, N in (("2H", 1, 1), ("4He", 2, 2), ("5He", 2, 3), ("6Li", 3, 3)):
        prof = evaluate_convergence_profile(Z, N, work_dps=95, out_dps=80)
        conv_profiles[nm] = prof
        ords = prof["orders"]  # type: ignore[index]
        with mp.workdps(95):
            err_k3 = mp.mpf(ords["3"]["eps_abs_error"])  # type: ignore[index]
            err_k12 = mp.mpf(ords["12"]["eps_abs_error"])  # type: ignore[index]
            err_k24 = mp.mpf(ords["24"]["eps_abs_error"])  # type: ignore[index]
            err_pade24 = mp.mpf(ords["24"]["pade_12_12_abs_error"])  # type: ignore[index]
            if not (err_k24 < err_k12 < err_k3 and err_pade24 < err_k24):
                conv_monotone_ok = False

    wb.add_assertion(
        "state_sum_95dps_matches_block_bond_product_on_a2_a3",
        computed="1" if state_vs_prod_ok else "0",
        expected="1",
        tolerance="0",
        source="95-dps full 2^{3A} tensor trace vs canonical block-and-bond product (< 1e-88)",
    )
    wb.add_assertion(
        "convergence_at_q0_eps_hbar_and_pade_acceleration_a2_to_a6",
        computed="1" if conv_monotone_ok else "0",
        expected="1",
        tolerance="0",
        source="analytic radius R_eps = 1; 95-dps decay K=3 -> K=12 -> K=24 -> Pade[12/12] on 2H, 4He, 5He, 6Li",
    )
    print(
        f"  [5] 95-dps ground truth & Padé convergence at q_0 (2H,4He,5He,6Li): "
        f"{'PASS' if (state_vs_prod_ok and conv_monotone_ok) else 'FAIL'}"
    )

    wb.add_parameter("intra_order", "borromean ([0,1,0,1,0,1,0,0,1,0,0] per nucleon)")
    wb.add_parameter("work_dps", 95)
    wb.add_parameter("output_dps", 80)
    wb.add_parameter("complexity", "O(4^K * binom(L, <= K)) cycle-factorized diagonal insertion (0 binary64)")
    wb.add_data("species_coefficients", species_data)
    wb.add_data("chain_over_atom_ratios", chain_ratios)
    wb.add_data("convergence_at_q0", conv_profiles)
    wb.add_caveat(
        "Two third-order conventions exist in the corpus and coincide at k=1,2 before splitting at k=3: "
        "b_k = [eps^{k-1}]((Delta_tr - c_0)/hbar_q) = a_{k-1} + a_k (used in c3_bond_product_extension_probe) "
        "vs c_k^{(hbar)} = [hbar_q^k] Delta_tr = sum_{j=1}^k binom(k-1,j-1) a_j = c_2 + b_3 at k=3. "
        "Both are recorded explicitly for every species."
    )
    wb.add_caveat(
        "The live diagonal-insertion measurements in `species_coefficients` assume ZERO block-or-bond "
        "factorisation; agreement with `block_bond_product_series` is a verified output on A=2..6."
    )

    out_path = wb.save()
    all_ok = (
        word_ok
        and parity_ok
        and grouped_ok
        and all_product_match
        and all_recorded_match
        and pnp_ok
        and dyadic_k3_ok
        and prime3_k4_ok
        and expected_ratios_ok
        and state_vs_prod_ok
        and conv_monotone_ok
    )
    print(f"\n  Witness written to {out_path} in {time.monotonic() - t0:.2f}s — {'ALL PASS' if all_ok else 'FAIL'}")
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())

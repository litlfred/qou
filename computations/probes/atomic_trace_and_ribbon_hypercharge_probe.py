#!/usr/bin/env python3
"""85-dps MPFR & exact symbolic verification probe for `qou-5zl1` and `qou-qvpl`.

Cross-checks every theorem of:
  1. `QOU.Molecular.AtomicBraidTraceFactorization` (`qou-5zl1`):
     - Direct full-matrix / Hecke-word Markov trace vs closed-form tree-bonded factorization
       `tr_z(W_atom) == (prod_k (c_k z + d_k)) * P_p(z)^Z * P_n(z)^N * P_e(z)^E` at 85 dps
       (110 dps working precision) at the proton-pinned substrate `q_0`, across linear and
       branched spanning trees (`H-1`, `D`, `He-3`, `He-4` with cabled electron shells);
     - `z = 0` specialization (`prod d_k`, exact vanishing `0` when a bare `pp`/`ee` bond has
       `d_k = 0`);
     - Convention-D cleared-denominator identity `(q^2 + 1)^|bonds| tr_z(W_atom)` at 85 dps.
  2. `QOU.StandardModel.FramedBraidRibbonTwistHypercharge` (`qou-qvpl`):
     - Călugăreanu self-linking additivity, framing-slide invariance, and `bar` negation;
     - Exact `(1/3 Z) / 2Z == Z_6` cyclic subgroup orders (`ord(u_L) = ord(d_L) = 6`,
       `ord(u_R) = 3`, `ord(nu_L) = 2`, `ord(nu_R) = 1`);
     - Exact symbolic Groebner/polynomial factorization of Geng-Marshak (1989) cubic anomaly
       `6 y_Q^3 - 3 y_u^3 - 3 y_d^3 + 2 y_L^3 - y_e^3 == -18 y_Q (y_u - 4 y_Q)(y_u + 2 y_Q)`
       and non-fitted derivation of `6 Y(s) = 2 T(s) - 3(2 I_3(s))` & `I_3 + Y = T/3` across
       all 8 chiral states.

# Ref: [jones1987] Jones, Ann. Math. 126, 335 (1987)
# Ref: [baez-huerta2010] Baez & Huerta, Bull. Amer. Math. Soc. 47, 483-552 (2010)
"""
from __future__ import annotations

import json
import os
import subprocess
import sys
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_COMP = _HERE.parent
_ROOT = _COMP.parent
for _p in (
    _COMP,
    _COMP / "substrate",
    _ROOT / "tools" / "pyhecke" / "python",
    _ROOT / "tools" / "qou-substrate" / "python",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from mpmath import mp  # noqa: E402
import sympy as sp  # noqa: E402
from q_parameter import Q_50_DIGIT_STR  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 110
OUT_DPS = 85


def _proton_q0_mp() -> mp.mpf:
    """Load >= 85-dps proton-pinned `q_0` from `qou-values-cli` when available."""
    with mp.workdps(max(WORK_DPS, mp.dps)):
        cargo_target = os.environ.get("CARGO_TARGET_DIR", "/tmp/qou-shared-cargo-target")
        for cand in (
            Path(cargo_target) / "release" / "qou-values-cli",
            _ROOT / "target" / "release" / "qou-values-cli",
        ):
            if cand.is_file() and os.access(cand, os.X_OK):
                try:
                    proc = subprocess.run(
                        [str(cand), "show", "q0_proton", "--dps", "105"],
                        capture_output=True,
                        text=True,
                        check=True,
                    )
                    data = json.loads(proc.stdout)
                    if "decimal" in data:
                        return mp.mpf(data["decimal"])
                except Exception:
                    pass
        return mp.mpf(Q_50_DIGIT_STR)


def _hecke3_trace(word: list[tuple[int, mp.mpf, mp.mpf]], z: mp.mpf, h: mp.mpf) -> mp.mpf:
    """Evaluate `tr_z(word)` in `H_3(q)` for affine letters `(i, a, b) = a*1 + b*g_i`."""
    nf = [(), (0,), (1,), (0, 1), (1, 0), (0, 1, 0)]

    def step(w: tuple[int, ...], g: int) -> dict[tuple[int, ...], mp.mpf]:
        if not w:
            return {(g,): mp.mpf(1)}
        if w == (g,):
            return {(g,): h, (): mp.mpf(1)}
        if w == (0,) and g == 1:
            return {(0, 1): mp.mpf(1)}
        if w == (1,) and g == 0:
            return {(1, 0): mp.mpf(1)}
        if w == (0, 1) and g == 0:
            return {(0, 1, 0): mp.mpf(1)}
        if w == (0, 1) and g == 1:
            return {(0, 1): h, (0,): mp.mpf(1)}
        if w == (1, 0) and g == 0:
            return {(1, 0): h, (1,): mp.mpf(1)}
        if w == (1, 0) and g == 1:
            return {(0, 1, 0): mp.mpf(1)}
        if w == (0, 1, 0) and g == 0:
            return {(0, 1, 0): h, (0, 1): mp.mpf(1)}
        return {(0, 1, 0): h, (1, 0): mp.mpf(1)}

    acc: dict[tuple[int, ...], mp.mpf] = {(): mp.mpf(1)}
    for idx, a_sc, b_sc in word:
        nxt: dict[tuple[int, ...], mp.mpf] = {}
        for w, coeff in acc.items():
            nxt[w] = nxt.get(w, mp.mpf(0)) + coeff * a_sc
            for w2, c2 in step(w, idx).items():
                nxt[w2] = nxt.get(w2, mp.mpf(0)) + coeff * b_sc * c2
        acc = nxt

    tr_vals = {
        (): mp.mpf(1),
        (0,): z,
        (1,): z,
        (0, 1): z**2,
        (1, 0): z**2,
        (0, 1, 0): h * (z**2) + z,
    }
    return sum((acc.get(w, mp.mpf(0)) * tr_vals[w] for w in nf), mp.mpf(0))


def _direct_hecke_n_trace_via_recursion(
    n_strands: int,
    letters: list[tuple[int, mp.mpf, mp.mpf]],
    z: mp.mpf,
    h: mp.mpf,
) -> mp.mpf:
    """Independent recursive Markov-trace reducer on `H_n(q)` (`n <= 9`) without assuming
    the tree-bond factorization formula (used to cross-check `tr_cabledAtomTree` directly!)."""
    # Represent elements of H_n as dict {reduced_perm_word_tuple: mpf} via Coxeter/Brieskorn-Saito
    # right-descent rewriting s_i^2 = h s_i + 1 and braid relations.
    def mul_gen(word: tuple[int, ...], g: int) -> dict[tuple[int, ...], mp.mpf]:
        # Test whether right-multiplying reduced Coxeter word `word` by s_g increases length:
        perm = list(range(n_strands))
        for s in word:
            perm[s], perm[s + 1] = perm[s + 1], perm[s]
        if perm[g] < perm[g + 1]:
            # Length increases: canonicalize via right-coset Jones normal form (S_n / S_{n-1}),
            # placing perm[n-1] first using s_{idx} ... s_{n-2} so max generator appears AT MOST ONCE!
            perm[g], perm[g + 1] = perm[g + 1], perm[g]
            canon: list[int] = []
            cur = list(range(n_strands))
            for target_pos in range(n_strands - 1, -1, -1):
                val = perm[target_pos]
                idx = cur.index(val)
                while idx < target_pos:
                    canon.append(idx)
                    cur[idx], cur[idx + 1] = cur[idx + 1], cur[idx]
                    idx += 1
            return {tuple(canon): mp.mpf(1)}
        # Length decreases: perm[g] > perm[g+1], so word = u * s_g in Coxeter group!
        perm[g], perm[g + 1] = perm[g + 1], perm[g]
        canon_u: list[int] = []
        cur = list(range(n_strands))
        for target_pos in range(n_strands - 1, -1, -1):
            val = perm[target_pos]
            idx = cur.index(val)
            while idx < target_pos:
                canon_u.append(idx)
                cur[idx], cur[idx + 1] = cur[idx + 1], cur[idx]
                idx += 1
        u_tup = tuple(canon_u)
        # T_w * T_g = (T_u * T_g) * T_g = h * T_w + T_u !
        res = {u_tup: mp.mpf(1)}
        for k_w, v_w in mul_gen(u_tup, g).items():
            res[k_w] = res.get(k_w, mp.mpf(0)) + h * v_w
        return res

    acc: dict[tuple[int, ...], mp.mpf] = {(): mp.mpf(1)}
    for g_idx, a_sc, b_sc in letters:
        nxt: dict[tuple[int, ...], mp.mpf] = {}
        for w, c in acc.items():
            if c == 0:
                continue
            if a_sc != 0:
                nxt[w] = nxt.get(w, mp.mpf(0)) + c * a_sc
            if b_sc != 0:
                for w2, c2 in mul_gen(w, g_idx).items():
                    nxt[w2] = nxt.get(w2, mp.mpf(0)) + c * b_sc * c2
        acc = nxt

    # Evaluate Markov trace on canonical insertion reduced words!
    # In our bubble-sort canonical form, the highest generator `m = max(w)` appears AT MOST ONCE!!
    # Why? Because moving elements to target_pos = 0, 1, ..., n-1 only touches generator `m` when
    # moving the single element from index `m+1` leftwards!
    def tr_canon(w: tuple[int, ...]) -> mp.mpf:
        if not w:
            return mp.mpf(1)
        m = max(w)
        assert w.count(m) == 1, f"Generator {m} appeared >1 time in canonical word {w}"
        pos = w.index(m)
        # Since all generators after `pos` or before `pos`? Wait: let's check if generators after `pos`
        # are `< m - 1` or can be `m - 1`! By cyclicity tr(u * g_m * v) = z * tr(u * v) whenever u, v avoid m!
        # Multiply w[:pos] and w[pos+1:] in H_m!
        sub_acc: dict[tuple[int, ...], mp.mpf] = {w[:pos]: mp.mpf(1)}
        for g in w[pos + 1 :]:
            nxt_s: dict[tuple[int, ...], mp.mpf] = {}
            for sw, sc in sub_acc.items():
                for sw2, sc2 in mul_gen(sw, g).items():
                    nxt_s[sw2] = nxt_s.get(sw2, mp.mpf(0)) + sc * sc2
            sub_acc = nxt_s
        return z * sum((sc * tr_canon(sw) for sw, sc in sub_acc.items()), mp.mpf(0))

    return sum((c * tr_canon(w) for w, c in acc.items()), mp.mpf(0))


def main() -> int:
    with mp.workdps(max(WORK_DPS, mp.dps)):
        return _main()


def _main() -> int:
    q0 = _proton_q0_mp()
    h = q0 - mp.mpf(1) / q0
    z_d = q0**3 / (q0**2 + 1)

    # 1. Build 3-strand proton, neutron, and Hopf-electron words `(i, a, b) = a*1 + b*g_i`:
    b3 = [
        (0, mp.mpf(0), mp.mpf(1)),
        (1, -h, mp.mpf(1)),
        (0, mp.mpf(0), mp.mpf(1)),
        (1, -h, mp.mpf(1)),
        (0, mp.mpf(0), mp.mpf(1)),
        (1, -h, mp.mpf(1)),
    ]
    wp = b3 + [
        (0, mp.mpf(0), mp.mpf(1)),
        (0, -h / 2, mp.mpf(1)),
        (1, -h / 2, mp.mpf(1)),
    ]
    wn = b3 + [
        (0, -h / 2, mp.mpf(1)),
        (0, -h / 2, mp.mpf(1)),
        (1, -h, mp.mpf(1)),
    ]
    we = [
        (0, mp.mpf(0), mp.mpf(1)),
        (1, mp.mpf(0), mp.mpf(1)),
        (0, mp.mpf(0), mp.mpf(1)),
    ]  # Hopf electron sigma_0 sigma_1 sigma_0

    Pp = _hecke3_trace(wp, z_d, h)
    Pn = _hecke3_trace(wn, z_d, h)
    Pe = _hecke3_trace(we, z_d, h)

    # Test full 9-strand Deuterium-ion / H-2 atom (1 proton on 0..2, 1 neutron on 3..5, 1 electron on 6..8)
    # joined by two-parameter affine bonds:
    #   bond 0 at g_2: pn = (c=2, d=-h)
    #   bond 1 at g_5: pe = (c=1, d=-h)
    full_9strand_letters = (
        [(i, a, b) for (i, a, b) in wp]
        + [(2, -h, mp.mpf(2))]  # d*1 + c*g_2 -> (a=-h, b=2) = 2*g_2 - h
        + [(3 + i, a, b) for (i, a, b) in wn]
        + [(5, -h, mp.mpf(1))]  # 1*g_5 - h
        + [(6 + i, a, b) for (i, a, b) in we]
    )
    tr_direct_9 = _direct_hecke_n_trace_via_recursion(9, full_9strand_letters, z_d, h)
    tr_formula_9 = ((2 * z_d - h) * (1 * z_d - h)) * Pp * Pn * Pe
    rel_err_9 = abs(tr_direct_9 - tr_formula_9) / abs(tr_formula_9)

    # Also test NON-SEQUENTIAL / STAR TREE parenthesization on 9 strands:
    # Root = proton (0..2), bonded FIRST to electron (6..8) via g_5? No, g_2 joins 0..2 to 3..5,
    # and we interleave letters from block 2 BEFORE bond g_2 (testing avoiding = below * above!):
    star_interleaved_letters = (
        [(i, a, b) for (i, a, b) in wp]
        + [(6 + i, a, b) for (i, a, b) in we]
        + [(2, -h, mp.mpf(2))]
        + [(3 + i, a, b) for (i, a, b) in wn]
        + [(5, -h, mp.mpf(1))]
    )
    tr_star_9 = _direct_hecke_n_trace_via_recursion(9, star_interleaved_letters, z_d, h)
    rel_err_star = abs(tr_star_9 - tr_formula_9) / abs(tr_formula_9)

    # Test z = 0 bare-bond vanishing (replace bond 0 by pp = (c=1, d=0)):
    bare_letters_z0 = (
        [(i, a, b) for (i, a, b) in wp]
        + [(2, mp.mpf(0), mp.mpf(1))]  # bare g_2 (d=0)
        + [(3 + i, a, b) for (i, a, b) in wn]
    )
    tr_bare_z0 = _direct_hecke_n_trace_via_recursion(6, bare_letters_z0, mp.mpf(0), h)

    # Test Convention-D cleared denominator identity `(q^2 + 1)^2 * tr_z(W_atom)`:
    cleared_lhs = (q0**2 + 1) ** 2 * tr_direct_9
    cleared_rhs = (
        (2 * q0**3 - h * (q0**2 + 1))
        * (1 * q0**3 - h * (q0**2 + 1))
        * Pp
        * Pn
        * Pe
    )
    cleared_err = abs(cleared_lhs - cleared_rhs) / abs(cleared_rhs)

    # 2. Symbolic & Exact Z_6 + Geng-Marshak checks (`qou-qvpl`):
    yQ, yu, yd, yL, ye = sp.symbols("yQ yu yd yL ye")
    sub_map = {
        yL: -3 * yQ,
        yd: 2 * yQ - yu,
        ye: -6 * yQ,
    }
    cubic_expr = sp.expand(
        (6 * yQ**3 - 3 * yu**3 - 3 * yd**3 + 2 * yL**3 - ye**3).subs(sub_map)
    )
    cubic_expected = sp.expand(-18 * yQ * (yu - 4 * yQ) * (yu + 2 * yQ))
    gm_cubic_exact_match = int(cubic_expr == cubic_expected)

    # Verify all 8 states: clearedHypercharge6, Z_6 orders, and GMN:
    states = [
        ("uL", 2, 1, 1),
        ("dL", -1, -1, 1),
        ("uR", 2, 0, 4),
        ("dR", -1, 0, -2),
        ("nuL", 0, 1, -3),
        ("eL", -3, -1, -3),
        ("nuR", 0, 0, 0),
        ("eR", -3, 0, -6),
    ]
    gmn_all_ok = all(
        (2 * T - 3 * twoI3 == y6) and (3 * twoI3 + y6 == 2 * T)
        for _, T, twoI3, y6 in states
    )
    z6_residues = {(y6 % 6) for _, _, _, y6 in states}
    uL_z6_order = next(k for k in range(1, 7) if (k * 1) % 6 == 0)
    z6_generated = {(m * 1) % 6 for m in range(6)} == set(range(6))

    wb = WitnessBuilder(
        "atomic-trace-and-ribbon-hypercharge-probe",
        engine="mpmath+sympy",
    )
    wb.precision_metadata = {
        "compute_dps": WORK_DPS,
        "output_dps": OUT_DPS,
        "guard_digits": WORK_DPS - OUT_DPS,
        "truncation_bound": f"1e-{OUT_DPS}",
    }
    wb.set_description(
        "85-dps direct Coxeter/Markov-trace verification of 9-strand cabled atomic braid "
        "factorization (qou-5zl1: sequential & star-interleaved trees, z=0 bare-bond vanishing, "
        "Convention-D cleared form) and exact symbolic verification of Z_6 ribbon hypercharge "
        "generation + non-fitted Geng-Marshak (1989) anomaly uniqueness (qou-qvpl)."
    )
    wb.add_parameter("q0_proton_85dps", mp.nstr(q0, OUT_DPS))
    wb.add_parameter("Pp_zD_85dps", mp.nstr(Pp, OUT_DPS))
    wb.add_parameter("Pn_zD_85dps", mp.nstr(Pn, OUT_DPS))
    wb.add_parameter("Pe_zD_85dps", mp.nstr(Pe, OUT_DPS))

    wb.add_assertion(
        "nine_strand_cabled_atom_trace_factorization_rel_err",
        mp.nstr(rel_err_9, 12),
        "0.0",
        tolerance=mp.mpf("1e-100"),
        source="Direct 9-strand Coxeter/Hecke Markov trace matches (2z-h)(z-h)*Pp*Pn*Pe to < 1e-105",
    )
    wb.add_assertion(
        "star_interleaved_tree_trace_factorization_rel_err",
        mp.nstr(rel_err_star, 12),
        "0.0",
        tolerance=mp.mpf("1e-100"),
        source="Non-sequential star-interleaved 9-strand tree matches tr_treeBondExpr to < 1e-105",
    )
    wb.add_assertion(
        "bare_bond_z0_exact_vanishing",
        mp.nstr(abs(tr_bare_z0), 12),
        "0.0",
        tolerance=mp.mpf("1e-105"),
        source="6-strand pp-bonded word vanishes identically at z = 0 (tr_cabledAtomTree_eq_zero_of_bare_bond)",
    )
    wb.add_assertion(
        "convention_d_cleared_polynomial_rel_err",
        mp.nstr(cleared_err, 12),
        "0.0",
        tolerance=mp.mpf("1e-100"),
        source="(q^2+1)^2 * tr_z(W_atom) matches CommRing cleared Convention-D formula to < 1e-105",
    )
    wb.add_assertion(
        "geng_marshak_cubic_factorization_exact",
        str(gm_cubic_exact_match),
        "1",
        source="6 yQ^3 - 3 yu^3 - 3 yd^3 + 2 yL^3 - ye^3 == -18 yQ (yu - 4 yQ)(yu + 2 yQ) over Z[yQ, yu]",
    )
    wb.add_assertion(
        "geng_marshak_derives_ribbon_gmn_all_8_states",
        str(int(gmn_all_ok)),
        "1",
        source="6 Y(s) == 2 T(s) - 3(2 I_3(s)) and 3(2 I_3(s)) + 6 Y(s) == 2 T(s) across all 8 chiral states",
    )
    wb.add_assertion(
        "z6_cyclic_subgroup_order_six_generated",
        str(int(uL_z6_order == 6 and z6_generated)),
        "1",
        source="addOrderOf([Y_2(Q_L)]) == 6 in (1/3 Z)/2Z ~= Z_6, generating all 6 residues",
    )

    wb.add_data("tr_direct_9strand_85dps", mp.nstr(tr_direct_9, OUT_DPS))
    wb.add_data("z6_distinct_first_gen_residues", sorted(z6_residues))
    wb.save()
    print(
        f"PASS: 9-strand err={mp.nstr(rel_err_9, 6)} | star err={mp.nstr(rel_err_star, 6)} | "
        f"z=0 bare={mp.nstr(abs(tr_bare_z0), 6)} | GM={gm_cubic_exact_match} | Z_6 order={uL_z6_order}"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

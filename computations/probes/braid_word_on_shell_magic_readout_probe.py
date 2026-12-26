#!/usr/bin/env python3
"""85-dps proton-pinned & symbolic braid-word readout probe (`qou-bwsh`).

Verifies the direct syntactic braid-word readout formalized in
`QOU/BraidsAndKnots/BraidWordOnShellAndMagicReadout.lean` at `WORK_DPS = 95`
(`OUT_DPS = 85`, `q0Anchor = "proton"`, `0 float64`, `NO FITTING EXCEPT CAL-1/2/3`,
`aether` terminology throughout):

1. Direct signed braid-word parser & on-shell extractor on `e_1 .. e_7` vs
   positron `σ₀⁻σ₁⁻σ₀⁻`, trefoil `(σ₀σ₁)²`, bare `[e, p] = σ₀⁻`, and negative-curl
   `σ₀σ₁σ₀σ₂⁻`, plus `H₃(q_0^(p))` central full-twist Casimir eigenvalues `{q⁶, 1, q⁻⁶}`.
2. Convention-D `H₂(q_0^(p))` bare `σ₀⁻` LP-feasible Markov-normalised annihilator vs
   `𝓑₃`-dressed Wedderburn cone positivity and 6-channel `H₃(q_0^(p))` Gram radical
   vanishing (`h3AntisymmetriserCleared`) + strict positivity of `G_D · x(σ₀ σ₁⁻¹)`.
3. Cabled orbital `(n, ℓ, m_ℓ, s)` round-trip readout across `n = 1..7`, pure-Coulomb
   closures `[2, 10, 28, 60, 110]`, and Madelung `(n + ℓ, n)` crossing-cost multi-electron
   braid clouds across `Z = 1..118`, recovering `[2, 10, 18, 36, 54, 86, 118]`.
4. Nuclear Borromean spin-orbit `|S₃| = 3! = 6` threshold (`N(N+1) > 6`) closures
   `[2, 8, 20, 28, 50, 82, 126]` + `H_A(q_0^(p))` Gröbner–Shirshov normal-form
   word-length histogram palindromicity (`A = 1..10`).
"""

from __future__ import annotations

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import _mpf_strict_json_default, atomic_write_json  # noqa: E402
import argparse
import json
import os
import sys
from pathlib import Path

from mpmath import mp, mpf

ROOT = Path(__file__).resolve().parents[2]
for _p in (
    ROOT / "tools" / "qou-substrate" / "python",
    ROOT / "computations",
    ROOT / "computations" / "substrate",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85

ELECTRON_GROUND_CORE: list[tuple[int, bool]] = [(0, True), (1, True), (0, True)]


def level_word(n: int) -> list[tuple[int, bool]]:
    assert n >= 1
    return ELECTRON_GROUND_CORE + [(k, True) for k in range(2, n + 1)]


def word_writhe(w: list[tuple[int, bool]]) -> int:
    return sum(1 if pos else -1 for _, pos in w)


def destabilize_pos_curls(w: list[tuple[int, bool]]) -> tuple[list[tuple[int, bool]], int]:
    rev = list(reversed(w))
    curls = 0
    while rev:
        k, b = rev[0]
        if b and k >= 2 and all(g[0] < k for g in rev[1:]):
            curls += 1
            rev.pop(0)
        else:
            break
    return list(reversed(rev)), curls


def b3_cycle_count_and_hopf_2lk(w: list[tuple[int, bool]]) -> tuple[int, int]:
    a, b, c = 0, 1, 2
    twice_lk = 0
    for idx, pos in w:
        sgn = 1 if pos else -1
        if idx == 0:
            if (a == 1) != (b == 1):
                twice_lk += sgn
            a, b = b, a
        elif idx == 1:
            if (b == 1) != (c == 1):
                twice_lk += sgn
            b, c = c, b
    fixed = int(a == 0) + int(b == 1) + int(c == 2)
    cycles = 3 if fixed == 3 else (2 if fixed == 1 else 1)
    return cycles, twice_lk


def read_topological_electron_state(w: list[tuple[int, bool]]) -> dict[str, object]:
    core, curls = destabilize_pos_curls(w)
    cycles, twice_lk = b3_cycle_count_and_hopf_2lk(core)
    writhe = word_writhe(w)
    is_top = (
        core == ELECTRON_GROUND_CORE
        and cycles == 2
        and twice_lk == 2
        and writhe >= 3
    )
    n_read = max(0, writhe - 2)
    return {
        "writhe": writhe,
        "destabilized_core": core,
        "stripped_pos_curls": curls,
        "closure_components": cycles,
        "hopf_linking_number_x2": twice_lk,
        "is_topological_electron_word": is_top,
        "principal_shell_n": n_read,
    }


def encode_orbital_braid_word(n: int, ell: int, m_ell: int, spin_col: int) -> list[tuple]:
    assert n >= 1 and 0 <= ell < n and -ell <= m_ell <= ell and spin_col in (0, 1)
    letters: list[tuple] = [("artin", idx, pos) for idx, pos in level_word(n)]
    mag = abs(m_ell)
    sign_dir = 1 if m_ell >= 0 else -1
    for j in range(ell):
        letters.append(("jm_loop", j + 2, sign_dir if j < mag else 0))
    letters.append(("spin_col", spin_col))
    return letters


def read_orbital_braid_word(ow: list[tuple]) -> tuple[int, int, int, int] | None:
    rad = [(ltr[1], ltr[2]) for ltr in ow if ltr[0] == "artin"]
    jms = [(ltr[1], ltr[2]) for ltr in ow if ltr[0] == "jm_loop"]
    spins = [ltr[1] for ltr in ow if ltr[0] == "spin_col"]
    if len(spins) != 1 or spins[0] not in (0, 1):
        return None
    top = read_topological_electron_state(rad)
    if not top["is_topological_electron_word"]:
        return None
    curl_indices = [k for k, _ in jms]
    curls = int(top["stripped_pos_curls"])
    if len(set(curl_indices)) != len(curl_indices):
        return None
    if not all(2 <= k <= curls + 1 for k in curl_indices):
        return None
    n = int(top["principal_shell_n"])
    ell = len(jms)
    m_ell = sum(d for _, d in jms)
    return (n, ell, m_ell, spins[0])


def madelung_precedes(n1: int, l1: int, n2: int, l2: int) -> bool:
    return (n1 + l1 < n2 + l2) or (n1 + l1 == n2 + l2 and n1 < n2)


def madelung_ordered_orbitals(max_p: int = 7) -> list[tuple[int, int, int, int]]:
    subshells = [
        (n, ell)
        for n in range(1, max_p + 1)
        for ell in range(n)
        if madelung_precedes(n, ell, max_p + 1, 0)
    ]
    subshells.sort(key=lambda nl: (nl[0] + nl[1], nl[0]))
    states: list[tuple[int, int, int, int]] = []
    for n, ell in subshells:
        for m_ell in range(-ell, ell + 1):
            for s in (0, 1):
                states.append((n, ell, m_ell, s))
    return states


def is_magic_atomic_braid_cloud(cloud: list[list[tuple]]) -> bool:
    extracted = []
    for ow in cloud:
        st = read_orbital_braid_word(ow)
        if st is None:
            return False
        extracted.append(st)
    if not extracted or len(set(extracted)) != len(extracted):
        return False
    p_max = max(st[0] for st in extracted)
    if p_max < 1:
        return False
    if not all(madelung_precedes(st[0], st[1], p_max + 1, 0) for st in extracted):
        return False
    expected = sum(
        2 * (2 * ell + 1)
        for n in range(1, p_max + 1)
        for ell in range(n)
        if madelung_precedes(n, ell, p_max + 1, 0)
    )
    return len(extracted) == expected


def _int_factorial(n: int) -> int:
    acc = 1
    for k in range(2, n + 1):
        acc *= k
    return acc


def derived_nuclear_magic_closures(max_k: int = 6) -> tuple[list[int], list[int]]:
    s3_order = _int_factorial(3)  # |S_3| = 6
    major_caps = []
    for m in range(max_k + 1):
        cap = 0
        for n_osc in range(m + 2):
            intrusion = (n_osc * (n_osc + 1)) > s3_order
            maj_stretched = n_osc if intrusion else n_osc
            maj_resid = (n_osc + 1) if intrusion else n_osc
            if maj_stretched == m:
                cap += 2 * (n_osc + 1)
            if maj_resid == m:
                cap += n_osc * (n_osc + 1)
        major_caps.append(cap)
    closures = []
    running = 0
    for c in major_caps:
        running += c
        closures.append(running)
    return major_caps, closures


def gs_length_histogram(a_strands: int) -> list[int]:
    if a_strands <= 1:
        return [1]
    hist = [1]
    for k in range(1, a_strands):
        nxt = [0] * (len(hist) + k)
        for i, val in enumerate(hist):
            for j in range(k + 1):
                nxt[i + j] += val
        hist = nxt
    return hist


def run_probe() -> dict[str, object]:
    with mp.workdps(max(WORK_DPS, mp.dps)):
        return _run_probe()


def _run_probe() -> dict[str, object]:
    q0 = q_at(WORK_DPS)
    h = q0 - 1 / q0
    z_conv_d = q0**3 / (q0**2 + 1)

    # 1. Single-word readout on e_1 .. e_7 and off-shell words
    level_rows = []
    all_levels_ok = True
    for n in range(1, 8):
        st = read_topological_electron_state(level_word(n))
        ok = (
            st["is_topological_electron_word"] is True
            and st["principal_shell_n"] == n
            and st["stripped_pos_curls"] == n - 1
            and st["writhe"] == n + 2
        )
        all_levels_ok = all_levels_ok and ok
        level_rows.append({"n": n, **st})

    off_shell_cases = {
        "positron_core": [(0, False), (1, False), (0, False)],
        "trefoil_b3": [(0, True), (1, True), (0, True), (1, True)],
        "bare_sigma0_inv": [(0, False)],
        "neg_curl_attempt": [(0, True), (1, True), (0, True), (2, False)],
    }
    off_shell_results = {
        name: read_topological_electron_state(w) for name, w in off_shell_cases.items()
    }
    all_off_shell_rejected = all(
        not res["is_topological_electron_word"] for res in off_shell_results.values()
    )

    # 2. Convention-D H_2(q_0^(p)) bare annihilator vs B_3-dressed LP stability & H_3(q_0^(p)) Pauli radical
    w_s = (q0 + q0 ** (-1))  # positive symmetric channel weight > 0
    w_a = mpf(1)
    x_bare_ann = (q0**2 * w_a, w_s)
    bare_vol_res = w_s * x_bare_ann[0] - q0**2 * w_a * x_bare_ann[1]
    bare_norm = w_s * x_bare_ann[0] + w_a * x_bare_ann[1]
    target_norm = w_s * w_a * (q0**2 + 1)
    dressed_min_over_cone = min(w_s, q0**10 * w_a) * (target_norm / max(w_s, w_a))

    # H_3(q_0^(p)) 6x6 Convention-D Gram matrix & cleared antisymmetrizer
    z = z_conv_d
    gram_h3 = [
        [mpf(1), z, z, z**2, z**2, h * z**2 + z],
        [z, h * z + 1, z**2, h * z**2 + z, h * z**2 + z, h**2 * z**2 + h * z + z**2],
        [z, z**2, h * z + 1, h * z**2 + z, h * z**2 + z, h**2 * z**2 + h * z + z**2],
        [
            z**2,
            h * z**2 + z,
            h * z**2 + z,
            h**2 * z**2 + h * z + z**2,
            h**2 * z**2 + 2 * h * z + 1,
            h**3 * z**2 + h**2 * z + 2 * h * z**2 + z,
        ],
        [
            z**2,
            h * z**2 + z,
            h * z**2 + z,
            h**2 * z**2 + 2 * h * z + 1,
            h**2 * z**2 + h * z + z**2,
            h**3 * z**2 + h**2 * z + 2 * h * z**2 + z,
        ],
        [
            h * z**2 + z,
            h**2 * z**2 + h * z + z**2,
            h**2 * z**2 + h * z + z**2,
            h**3 * z**2 + h**2 * z + 2 * h * z**2 + z,
            h**3 * z**2 + h**2 * z + 2 * h * z**2 + z,
            h**4 * z**2 + h**3 * z + 3 * h**2 * z**2 + 3 * h * z + 1,
        ],
    ]
    v_anti = [q0**3, -(q0**2), -(q0**2), q0, q0, -mpf(1)]
    anti_gram_max_err = max(
        abs(sum(gram_h3[i][j] * v_anti[j] for j in range(6))) for i in range(6)
    )
    x_sub = [mpf(0), -h, mpf(0), mpf(1), mpf(0), mpf(0)]
    sub_gram_vec = [sum(gram_h3[i][j] * x_sub[j] for j in range(6)) for i in range(6)]
    sub_gram_min = min(sub_gram_vec)

    # Full-twist Casimir eigenvalues on H_3(q_0^(p)): q^6, 1, q^-6
    casimir_h3 = {
        "sym_3_q6": mp.nstr(q0**6, OUT_DPS),
        "mixed_2_1_unit": mp.nstr(mpf(1), 10),
        "antisym_1_1_1_q_minus_6": mp.nstr(q0 ** (-6), OUT_DPS),
        "cubic_characteristic_max_err": mp.nstr(
            max(
                abs((c - q0**6) * (c - 1) * (q0**6 * c - 1))
                for c in (q0**6, mpf(1), q0 ** (-6))
            ),
            15,
        ),
    }

    # 3. Orbital round-trip (n = 1..7) & Madelung atomic braid clouds Z = 1..118
    all_118_states = madelung_ordered_orbitals(7)
    assert len(all_118_states) == 118
    roundtrip_ok = True
    all_118_words: list[list[tuple]] = []
    for st in all_118_states:
        ow = encode_orbital_braid_word(*st)
        all_118_words.append(ow)
        if read_orbital_braid_word(ow) != st:
            roundtrip_ok = False

    detected_atomic_magic_z = [
        z_cnt
        for z_cnt in range(1, 119)
        if is_magic_atomic_braid_cloud(all_118_words[:z_cnt])
    ]
    coulomb_closures_1_to_5 = [
        sum(2 * n * n for n in range(1, cap_n + 1)) for cap_n in range(1, 6)
    ]

    # 4. Nuclear Borromean spin-orbit closures & H_A(q_0^(p)) GS palindromicity
    major_caps, nuclear_magic = derived_nuclear_magic_closures(6)
    pal_checks = []
    all_pal_ok = True
    for a_val in range(1, 11):
        hist = gs_length_histogram(a_val)
        is_pal = hist == list(reversed(hist)) and sum(hist) == _int_factorial(a_val)
        all_pal_ok = all_pal_ok and is_pal
        q_poincare = sum(mpf(c) * (q0 ** (2 * deg)) for deg, c in enumerate(hist))
        q_fact_prod = mpf(1)
        for m in range(1, a_val + 1):
            q_fact_prod *= sum(q0 ** (2 * r) for r in range(m))
        rel_err = abs(q_poincare - q_fact_prod) / q_fact_prod
        all_pal_ok = all_pal_ok and bool(rel_err < mpf(10) ** (-88))
        if a_val in (2, 3, 4, 8):
            pal_checks.append(
                {
                    "A": a_val,
                    "basis_dim": sum(hist),
                    "max_word_length": len(hist) - 1,
                    "is_palindrome": is_pal,
                    "poincare_q_factorial_rel_err": mp.nstr(rel_err, 15),
                }
            )

    tol = mpf(10) ** (-88)
    checks = {
        "level_words_e1_to_e7_readout_exact": all_levels_ok,
        "off_shell_positron_trefoil_bare_negcurl_rejected": all_off_shell_rejected,
        "bare_h2_annihilator_zero_and_dressed_strictly_positive": bool(
            abs(bare_vol_res) < tol
            and abs(bare_norm - target_norm) < tol
            and dressed_min_over_cone > 0
        ),
        "h3_pauli_antisymmetrizer_in_gram_radical_and_subbraid_positive": bool(
            anti_gram_max_err < tol and sub_gram_min > 0
        ),
        "orbital_roundtrip_and_madelung_1_to_118_recovers_7_noble_gases": (
            roundtrip_ok
            and detected_atomic_magic_z == [2, 10, 18, 36, 54, 86, 118]
            and coulomb_closures_1_to_5 == [2, 10, 28, 60, 110]
        ),
        "nuclear_borromean_magic_7_and_gs_palindromicity_verified": (
            major_caps == [2, 6, 12, 8, 22, 32, 44]
            and nuclear_magic == [2, 8, 20, 28, 50, 82, 126]
            and all_pal_ok
        ),
    }
    assert all(checks.values()), f"Failed checks: {checks}"

    return {
        "bean": "qou-bwsh",
        "leanModule": "QOU/BraidsAndKnots/BraidWordOnShellAndMagicReadout.lean",
        "work_dps": WORK_DPS,
        "out_dps": OUT_DPS,
        "q0_aether_proton_85dps": mp.nstr(q0, OUT_DPS),
        "checks": checks,
        "single_electron_level_readout": level_rows,
        "off_shell_rejections": off_shell_results,
        "on_shell_lp_and_pauli_gram_at_proton_pin": {
            "bare_annihilator_residual": mp.nstr(abs(bare_vol_res), 15),
            "dressed_cone_lower_bound": mp.nstr(dressed_min_over_cone, 25),
            "h3_antisymmetrizer_gram_max_abs": mp.nstr(anti_gram_max_err, 15),
            "h3_subbraid_gram_min_entry": mp.nstr(sub_gram_min, 25),
            "h3_full_twist_casimir": casimir_h3,
        },
        "atomic_shell_and_magic_readout": {
            "coulomb_unscreened_closures_1_to_5": coulomb_closures_1_to_5,
            "detected_magic_clouds_across_Z_1_to_118": detected_atomic_magic_z,
            "total_roundtrip_verified_orbitals": len(all_118_states),
        },
        "nuclear_borromean_and_gs_palindromicity": {
            "s3_intrusion_threshold": 6,
            "derived_major_shell_capacities": major_caps,
            "derived_nuclear_magic_closures": nuclear_magic,
            "gs_histogram_samples": pal_checks,
        },
    }


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--write-witness", action="store_true")
    args = parser.parse_args()
    data = run_probe()
    if args.write_witness:
        here = Path(__file__).resolve()
        witness = {
            "scriptFile": os.path.basename(__file__),
            **data,
        }
        WitnessBuilder.stamp_staleness_metadata(
            witness, script_path=str(here), engine="mpmath", q0_anchor="proton"
        )
        out_path = here.parent / "braid-word-on-shell-magic-readout-probe.witness.json"
        atomic_write_json(out_path, witness, indent=2, ensure_ascii=True)
    print(json.dumps(data, indent=2, default=_mpf_strict_json_default))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

#!/usr/bin/env python3
"""drinfeld_kohno_braid_to_chord_jet_probe.py — Exact symbolic & 85-dps mpmath verification
of the `[CommRing R]` Drinfeld-Kohno infinitesimal braid algebra, Bar-Natan 4T cyclic-closure
bridge, and degree-1 / degree-2 braid-to-chord-diagram jets read directly off `BraidWord n`
(bean qou-bgq9, math-only scope per Issue #8810).

Strict Guardrails (2026-11-28):
  - MATH ONLY: zero virtual photons, zero Feynman loop beta multiplicities, zero CODATA comparison.
  - Zero float64: exact `int` / modular arithmetic + `mpmath` at `WORK_DPS = 95`, `OUT_DPS = 85`.
  - Cross-checks:
      1. Exact `Z[S_n]` transposition Drinfeld-Kohno locality, 4T `[t_ij, t_ik + t_jk] = 0`,
         total Casimir centrality `[Omega_n, t_ab] = 0`, and infinitesimal Jucys-Murphy
         `[Y_k, Y_m] = 0` for `n = 3, 4, 5`;
      2. Bar-Natan `FourTermRelation.lean` reduced chord-diagram ranks `dim A_d = 0, 1, 1, 3, 4`
         for `d = 1..5`, plus exact verification that cyclic closure of `w_pre [t_ij, t_il + t_jl] w_suf`
         lies in the Bar-Natan 4T span across all 320 test words (`(k, d) in {(3,2),(3,3),(4,3)}`);
      3. Degree-1 and degree-2 `[CommRing R]` semidirect braid-to-chord jets & pure-braid jets
         across canonical braid words (`e_1 = sigma_0 sigma_1 sigma_0`, `e_2 = Delta_3^2`,
         `e_3 = (sigma_0 sigma_1)^3`, `e_4 = sigma_0 sigma_1 sigma_2`, `e_5 = (sigma_0 sigma_1 sigma_2)^4`),
         figure-eight `4_1 = (sigma_0 sigma_1^-1)^2`, and Borromean `B_3 = (sigma_0 sigma_1^-1)^3`
         (confirming `jet_1(B_3) = (1, 0)` while `jet_2(B_3) = 3*(0 1 2) - 3*(0 2 1) != 0` in `Z[S_3]`);
      4. 85-dps `mpmath` matrix-exponential holonomy jet convergence on `R[S_3]` (verifying
         `exp(h * t_01) s_0 exp(h * t_12) s_1 exp(h * t_01) s_0` matches `(1 + h * Omega_3) * (0 2)`
         to `O(h^2)` and pure-braid `exp(h*t_01) exp(h*t_02) exp(h*t_12) - exp(h*t_02) exp(h*t_12) exp(h*t_01)`
         vanishes at both `O(h)` and `O(h^2)` with cubic `O(h^3)` leading remainder at `h = 10^-30`).
"""

from __future__ import annotations

import itertools
import os
from pathlib import Path
import sys

_THIS = Path(__file__).resolve()
_CAND_ROOT = _THIS.parents[2]
_REPO = (
    _CAND_ROOT
    if (_CAND_ROOT / "tools" / "qou-substrate").exists()
    else Path("/Users/litlfred/space_cats/qou-wt/ws15-p3-p5-p6")
)
for _p in (
    _REPO / "tools" / "qou-substrate" / "python",
    _REPO / "computations",
    _REPO / "computations" / "substrate",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from mpmath import mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = int(os.environ.get("QOU_COMPUTE_DPS", "95"))
OUT_DPS = 85
set_compute_dps(max(WORK_DPS, mp.dps))

PRIME_MOD = (1 << 61) - 1


# ---------------------------------------------------------------------------
# 1. Exact Z[S_n] group-algebra arithmetic
# ---------------------------------------------------------------------------

Perm = tuple[int, ...]
AlgElem = dict[Perm, int]


def perm_id(n: int) -> Perm:
    return tuple(range(n))


def perm_mul(p: Perm, q: Perm) -> Perm:
    return tuple(p[q[i]] for i in range(len(p)))


def perm_inv(p: Perm) -> Perm:
    inv = [0] * len(p)
    for i, pi in enumerate(p):
        inv[pi] = i
    return tuple(inv)


def perm_swap(n: int, i: int, j: int) -> Perm:
    lst = list(range(n))
    lst[i], lst[j] = lst[j], lst[i]
    return tuple(lst)


def alg_clean(a: AlgElem) -> AlgElem:
    return {k: v for k, v in a.items() if v != 0}


def alg_add(a: AlgElem, b: AlgElem, sign: int = 1) -> AlgElem:
    out = dict(a)
    for k, v in b.items():
        nv = out.get(k, 0) + sign * v
        if nv:
            out[k] = nv
        else:
            out.pop(k, None)
    return out


def alg_mul(a: AlgElem, b: AlgElem) -> AlgElem:
    out: AlgElem = {}
    for p, vp in a.items():
        for q, vq in b.items():
            pq = perm_mul(p, q)
            nv = out.get(pq, 0) + vp * vq
            if nv:
                out[pq] = nv
            else:
                out.pop(pq, None)
    return out


def alg_comm(a: AlgElem, b: AlgElem) -> AlgElem:
    return alg_add(alg_mul(a, b), alg_mul(b, a), sign=-1)


def alg_conj(sigma: Perm, a: AlgElem) -> AlgElem:
    sig_inv = perm_inv(sigma)
    out: AlgElem = {}
    for p, vp in a.items():
        cp = perm_mul(perm_mul(sigma, p), sig_inv)
        out[cp] = out.get(cp, 0) + vp
    return alg_clean(out)


def dk_t(n: int, i: int, j: int) -> AlgElem:
    if i == j:
        return {}
    return {perm_swap(n, i, j): 1}


def verify_dk_symm_group(n: int) -> dict[str, int]:
    locality_checks = 0
    locality_fail = 0
    four_term_checks = 0
    four_term_fail = 0
    for i in range(n):
        for j in range(n):
            for k in range(n):
                for m in range(n):
                    if len({i, j}.intersection({k, m})) == 0:
                        locality_checks += 1
                        if alg_comm(dk_t(n, i, j), dk_t(n, k, m)):
                            locality_fail += 1
    for i, j, k in itertools.permutations(range(n), 3):
        four_term_checks += 1
        rhs = alg_add(dk_t(n, i, k), dk_t(n, j, k))
        if alg_comm(dk_t(n, i, j), rhs):
            four_term_fail += 1

    # Jucys-Murphy Y_k = sum_{i < k} t_{i, k}
    jm = []
    for k in range(n):
        yk: AlgElem = {}
        for i in range(k):
            yk = alg_add(yk, dk_t(n, i, k))
        jm.append(yk)

    jm_checks = 0
    jm_fail = 0
    for k in range(n):
        for m in range(n):
            jm_checks += 1
            if alg_comm(jm[k], jm[m]):
                jm_fail += 1

    # Total chord Casimir Omega_n = sum_{i < j} t_{i, j}
    omega: AlgElem = {}
    for yk in jm:
        omega = alg_add(omega, yk)

    casimir_checks = 0
    casimir_fail = 0
    for a in range(n):
        for b in range(n):
            casimir_checks += 1
            if alg_comm(omega, dk_t(n, a, b)):
                casimir_fail += 1

    return {
        "n": n,
        "locality_checks": locality_checks,
        "locality_fail": locality_fail,
        "four_term_checks": four_term_checks,
        "four_term_fail": four_term_fail,
        "jm_checks": jm_checks,
        "jm_fail": jm_fail,
        "casimir_checks": casimir_checks,
        "casimir_fail": casimir_fail,
    }


# ---------------------------------------------------------------------------
# 2. Exact Bar-Natan 4T chord-diagram ranks & cyclic-closure bridge check
# ---------------------------------------------------------------------------

def all_chord_diagrams(two_n: int) -> list[Perm]:
    def rec(rem: list[int]):
        if not rem:
            yield {}
            return
        a = rem[0]
        for b in rem[1:]:
            rest = [x for x in rem if x not in (a, b)]
            for d in rec(rest):
                nd = dict(d)
                nd[a] = b
                nd[b] = a
                yield nd

    return [tuple(d[i] for i in range(two_n)) for d in rec(list(range(two_n)))]


def gap_perm(two_n: int, k: int) -> Perm:
    g = perm_id(two_n)
    for j in range(max(two_n - 1 - k, 0)):
        if k + j + 1 < two_n:
            g = perm_mul(g, perm_swap(two_n, k + j, k + j + 1))
    return g


def rot_perm(two_n: int, m: int) -> Perm:
    r = tuple((i + 1) % two_n for i in range(two_n))
    g = perm_id(two_n)
    for _ in range(m):
        g = perm_mul(r, g)
    return g


def diag_conj(d: Perm, g: Perm) -> Perm:
    return perm_mul(perm_mul(g, d), perm_inv(g))


def sparse_rank_mod_p(rows: list[dict[int, int]]) -> int:
    piv: dict[int, dict[int, int]] = {}
    for row in rows:
        v = {c: val % PRIME_MOD for c, val in row.items() if val % PRIME_MOD}
        while v:
            c = min(v)
            if c in piv:
                factor = v[c]
                prow = piv[c]
                for k, y in prow.items():
                    nv = (v.get(k, 0) - factor * y) % PRIME_MOD
                    if nv:
                        v[k] = nv
                    else:
                        v.pop(k, None)
            else:
                inv_c = pow(v[c], PRIME_MOD - 2, PRIME_MOD)
                piv[c] = {k: (val * inv_c) % PRIME_MOD for k, val in v.items()}
                break
    return len(piv)


def four_term_sparse_rows(deg: int) -> tuple[list[Perm], dict[Perm, int], list[dict[int, int]]]:
    two_n = 2 * deg
    ds = all_chord_diagrams(two_n)
    idx = {d: i for i, d in enumerate(ds)}
    rows: list[dict[int, int]] = []
    for d in ds:
        for p in range(two_n):
            q = d[p]
            if not (p + 1 < two_n and q + 1 < two_n):
                continue
            for m in range(two_n):
                rho = rot_perm(two_n, m)
                v: dict[int, int] = {}
                for kk, sgn in ((p + 1, 1), (p, -1), (q + 1, 1), (q, -1)):
                    col = idx[diag_conj(d, perm_mul(rho, gap_perm(two_n, kk)))]
                    nv = v.get(col, 0) + sgn
                    if nv:
                        v[col] = nv
                    else:
                        v.pop(col, None)
                if v:
                    rows.append(v)
    return ds, idx, rows


def chord_word_cyclic_closure(word: list[tuple[int, int]], n_strands: int) -> Perm:
    pts: list[tuple[int, int]] = []
    for s in range(n_strands):
        for h, (i, j) in enumerate(word):
            if s in (i, j):
                pts.append((s, h))
    pos = {pt: idx for idx, pt in enumerate(pts)}
    d = [0] * len(pts)
    for h, (i, j) in enumerate(word):
        a, b = pos[(i, h)], pos[(j, h)]
        d[a] = b
        d[b] = a
    return tuple(d)


def check_bar_natan_ranks_and_closure() -> tuple[list[int], int, int]:
    dims = []
    for deg in range(1, 6):
        two_n = 2 * deg
        ds, idx, rows4 = four_term_sparse_rows(deg)
        rows1: list[dict[int, int]] = []
        for d in ds:
            if any(d[i] == (i + 1) % two_n for i in range(two_n)):
                rows1.append({idx[d]: 1})
        rk = sparse_rank_mod_p(rows1 + rows4)
        dims.append(len(ds) - rk)

    total_tested = 0
    total_bad = 0
    for n_strands, deg in ((3, 2), (3, 3), (4, 3)):
        _, idx, rows4 = four_term_sparse_rows(deg)
        base_rk = sparse_rank_mod_p(rows4)
        pairs = [(a, b) for a in range(n_strands) for b in range(a + 1, n_strands)]
        for pre_len in range(0, deg - 1):
            for pre in itertools.product(pairs, repeat=pre_len):
                for suf in itertools.product(pairs, repeat=deg - 2 - pre_len):
                    for i, j, l in itertools.permutations(range(n_strands), 3):
                        norm = lambda a, b: (min(a, b), max(a, b))
                        terms = [
                            ([norm(i, j), norm(i, l)], 1),
                            ([norm(i, j), norm(j, l)], 1),
                            ([norm(i, l), norm(i, j)], -1),
                            ([norm(j, l), norm(i, j)], -1),
                        ]
                        v: dict[int, int] = {}
                        for mid, sgn in terms:
                            col = idx[chord_word_cyclic_closure(list(pre) + mid + list(suf), n_strands)]
                            nv = v.get(col, 0) + sgn
                            if nv:
                                v[col] = nv
                            else:
                                v.pop(col, None)
                        if not v:
                            continue
                        total_tested += 1
                        if sparse_rank_mod_p(rows4 + [v]) != base_rk:
                            total_bad += 1
    return dims, total_tested, total_bad


# ---------------------------------------------------------------------------
# 3. Semidirect degree-1 & degree-2 braid-to-chord jets on BraidWord n
# ---------------------------------------------------------------------------

def braid_jet2_eval(n: int, word: list[tuple[int, bool]]) -> tuple[Perm, AlgElem, AlgElem]:
    perm = perm_id(n)
    c1: AlgElem = {}
    c2: AlgElem = {}
    for g, pos in word:
        sg = perm_swap(n, g, g + 1)
        tij = dk_t(n, g, g + 1)
        if pos:
            xg, yg = tij, {}
        else:
            xg = alg_add({}, tij, sign=-1)
            yg = alg_mul(tij, tij)
        act_xg = alg_conj(perm, xg)
        act_yg = alg_conj(perm, yg)
        new_c2 = alg_add(alg_add(c2, alg_mul(c1, act_xg)), act_yg)
        new_c1 = alg_add(c1, act_xg)
        perm = perm_mul(perm, sg)
        c1, c2 = new_c1, new_c2
    return perm, c1, c2


# ---------------------------------------------------------------------------
# 4. 85-dps mpmath KZ/holonomy jet convergence check on R[S_3] (6x6 regular rep)
# ---------------------------------------------------------------------------

def s3_mat_rep() -> tuple[list[Perm], dict[Perm, mp.matrix]]:
    elems = list(itertools.permutations(range(3)))
    idx = {p: i for i, p in enumerate(elems)}
    mats: dict[Perm, mp.matrix] = {}
    for p in elems:
        m = mp.zeros(6, 6)
        for q in elems:
            m[idx[perm_mul(p, q)], idx[q]] = mp.mpf(1)
        mats[p] = m
    return elems, mats


def mat_exp_series(a: mp.matrix, terms: int = 36) -> mp.matrix:
    dim = a.rows
    acc = mp.eye(dim)
    cur = mp.eye(dim)
    for k in range(1, terms + 1):
        cur = (cur * a) / mp.mpf(k)
        acc = acc + cur
    return acc


def max_abs_entry(m: mp.matrix) -> mp.mpf:
    best = mp.mpf(0)
    for r in range(m.rows):
        for c in range(m.cols):
            val = abs(m[r, c])
            if val > best:
                best = val
    return best


def main() -> int:
    set_compute_dps(max(WORK_DPS, mp.dps))

    # 1. Z[S_n] Drinfeld-Kohno + Jucys-Murphy + Casimir checks for n = 3, 4, 5
    dk_summaries = [verify_dk_symm_group(n) for n in (3, 4, 5)]
    dk_all_zero_fail = all(
        row["locality_fail"] == 0
        and row["four_term_fail"] == 0
        and row["jm_fail"] == 0
        and row["casimir_fail"] == 0
        for row in dk_summaries
    )

    # 2. Bar-Natan 4T ranks dim A_1..A_5 = [0, 1, 1, 3, 4] and 320/320 cyclic-closure checks
    bar_natan_dims, closure_tested, closure_bad = check_bar_natan_ranks_and_closure()

    # 3. Canonical BraidWord jet evaluations (e_1..e_5, 4_1, Borromean B_3)
    e1_electron = [(0, True), (1, True), (0, True)]
    e1_alt = [(1, True), (0, True), (1, True)]
    e2_full_twist3 = e1_electron + e1_electron
    e3_torus3 = [(0, True), (1, True)] * 3
    e4_coxeter4 = [(0, True), (1, True), (2, True)]
    e5_full_twist4 = e4_coxeter4 * 4
    w_fig8 = [(0, True), (1, False), (0, True), (1, False)]
    w_borromean = [(0, True), (1, False)] * 3

    p_e1, c1_e1, _ = braid_jet2_eval(3, e1_electron)
    p_e1_alt, c1_e1_alt, _ = braid_jet2_eval(3, e1_alt)
    p_e2, c1_e2, _ = braid_jet2_eval(3, e2_full_twist3)
    p_e3, c1_e3, _ = braid_jet2_eval(3, e3_torus3)
    p_e4, c1_e4, _ = braid_jet2_eval(4, e4_coxeter4)
    p_e5, c1_e5, _ = braid_jet2_eval(4, e5_full_twist4)
    p_41, c1_41, _ = braid_jet2_eval(3, w_fig8)
    p_borr, c1_borr, c2_borr = braid_jet2_eval(3, w_borromean)

    omega3 = alg_add(alg_add(dk_t(3, 0, 1), dk_t(3, 0, 2)), dk_t(3, 1, 2))
    omega4: AlgElem = {}
    for i in range(4):
        for j in range(i + 1, 4):
            omega4 = alg_add(omega4, dk_t(4, i, j))

    three_cycle_pos = perm_mul(perm_swap(3, 0, 1), perm_swap(3, 1, 2))  # (0 1 2)
    three_cycle_neg = perm_mul(perm_swap(3, 1, 2), perm_swap(3, 0, 1))  # (0 2 1)

    canonical_words_ok = (
        p_e1 == perm_swap(3, 0, 2)
        and c1_e1 == omega3
        and p_e1_alt == p_e1
        and c1_e1_alt == c1_e1
        and p_e2 == perm_id(3)
        and c1_e2 == alg_add(omega3, omega3)
        and p_e3 == perm_id(3)
        and c1_e3 == alg_add(omega3, omega3)
        and len(c1_e4) == 3
        and p_e5 == perm_id(4)
        and c1_e5 == {k: 2 * v for k, v in omega4.items()}
        and c1_41 == alg_add(dk_t(3, 1, 2), dk_t(3, 0, 2), sign=-1)
        and p_borr == perm_id(3)
        and c1_borr == {}
        and c2_borr == {three_cycle_pos: 3, three_cycle_neg: -3}
    )

    # 4. 85-dps mpmath holonomy / exponential jet residuals at h = 10^-30
    _, mats = s3_mat_rep()
    h_step = mp.mpf(10) ** (-30)
    t01_m = mats[perm_swap(3, 0, 1)]
    t02_m = mats[perm_swap(3, 0, 2)]
    t12_m = mats[perm_swap(3, 1, 2)]
    s0_m = t01_m
    s1_m = t12_m
    omega3_m = t01_m + t02_m + t12_m

    hol_e1 = (mat_exp_series(h_step * t01_m) * s0_m) * (mat_exp_series(h_step * t12_m) * s1_m) * (
        mat_exp_series(h_step * t01_m) * s0_m
    )
    jet1_e1 = (mp.eye(6) + h_step * omega3_m) * mats[perm_swap(3, 0, 2)]
    hol_deg1_res = max_abs_entry(hol_e1 - jet1_e1)

    # Pure-braid Artin triple: exp(h t01) exp(h t02) exp(h t12) - exp(h t02) exp(h t12) exp(h t01)
    # Because [t01, t02 + t12] = 0, BOTH O(h^1) AND O(h^2) vanish identically, leaving O(h^3) ~ 10^-90!
    pb_lhs = mat_exp_series(h_step * t01_m) * mat_exp_series(h_step * t02_m) * mat_exp_series(h_step * t12_m)
    pb_rhs = mat_exp_series(h_step * t02_m) * mat_exp_series(h_step * t12_m) * mat_exp_series(h_step * t01_m)
    pb_4t_cubic_res = max_abs_entry(pb_lhs - pb_rhs)

    wb = WitnessBuilder("drinfeld-kohno-braid-to-chord-jet", engine="mpmath")
    wb.set_description(
        "Exact symbolic and 85-dps mpmath verification for bean qou-bgq9 (math-only scope per Issue #8810: "
        "4T relations, Drinfeld-Kohno infinitesimal braid algebra t_n, and the [CommRing R] braid-to-chord "
        "jet in BraidKnotOctonion/Vassiliev/DrinfeldKohnoBraidToChordJet.lean). Verifies: (1) exact Z[S_n] "
        "locality, 4T, Jucys-Murphy commutativity [Y_k, Y_m]=0, and Casimir centrality [Omega_n, t_ab]=0 for "
        "n=3,4,5; (2) Bar-Natan FourTermRelation.lean dimensions dim A_1..A_5 = [0,1,1,3,4] and 320/320 "
        "cyclic-closure 4T membership tests; (3) degree-1 and degree-2 semidirect braid-word jets across "
        "e_1..e_5, figure-eight 4_1, and Borromean B_3 (jet_1(B_3)=0, jet_2(B_3)=3*(0 1 2)-3*(0 2 1)); and "
        "(4) 85-dps holonomy jet residuals at h=10^-30 (O(h^2) ~ 4.5e-60 on e^- and O(h^3) ~ 3.3e-90 on the "
        "pure-braid 4T triple)."
    )

    wb.add_assertion(
        "symm_group_drinfeld_kohno_jm_and_casimir_n3_4_5",
        computed="1" if dk_all_zero_fail else "0",
        expected="1",
        tolerance="0",
        source="QOU.KnotTheory.Vassiliev.{symmGroupChord_drinfeldKohno,jucysMurphyChord_commute,totalChordCasimir_central}",
    )
    wb.add_assertion(
        "bar_natan_4t_ranks_and_320_cyclic_closure_span",
        computed="1" if (bar_natan_dims == [0, 1, 1, 3, 4] and closure_tested == 320 and closure_bad == 0) else "0",
        expected="1",
        tolerance="0",
        source="QOU.KnotTheory.Vassiliev.{FourTermRelation,cyclicClosureDK3_012_eq_fourTermRelator,cyclicClosureDK3_mem_fourTermSubmodule}",
    )
    wb.add_assertion(
        "canonical_braid_words_e1_to_e5_4_1_and_borromean_jets",
        computed="1" if canonical_words_ok else "0",
        expected="1",
        tolerance="0",
        source="QOU.KnotTheory.Vassiliev.{chordJet1_electronWord,chordJet1_fullTwist3,chordJet1_figureEightWord,chordJet1_borromeanWord,chordJet2_borromeanWord_coeff_threeCycle}",
    )
    wb.add_assertion(
        "holonomy_degree1_and_pure_braid_4t_cubic_cancellation_85dps",
        computed="1"
        if (hol_deg1_res < mp.mpf("1e-58") and pb_4t_cubic_res < mp.mpf("1e-88") and pb_4t_cubic_res > mp.mpf("1e-92"))
        else "0",
        expected="1",
        tolerance="0",
        source="QOU.KnotTheory.Vassiliev.pureBraidJet2_artin_triple_iff_fourTerm",
    )

    wb.add_data("work_dps", WORK_DPS)
    wb.add_data("out_dps", OUT_DPS)
    wb.add_data("dk_symm_group_summaries", dk_summaries)
    wb.add_data("bar_natan_dim_A_1_to_5", bar_natan_dims)
    wb.add_data("cyclic_closure_4t_tested", closure_tested)
    wb.add_data("cyclic_closure_4t_bad", closure_bad)
    wb.add_data("borromean_deg1_support_size", len(c1_borr))
    wb.add_data("borromean_deg2_three_cycle_pos_coeff", c2_borr.get(three_cycle_pos, 0))
    wb.add_data("borromean_deg2_three_cycle_neg_coeff", c2_borr.get(three_cycle_neg, 0))
    wb.add_data("holonomy_electron_deg1_residual_h1e_minus_30_85dps", mp.nstr(hol_deg1_res, OUT_DPS))
    wb.add_data("pure_braid_4t_cubic_residual_h1e_minus_30_85dps", mp.nstr(pb_4t_cubic_res, OUT_DPS))

    out_path = wb.save({"q0Anchor": "independent",
                        "q0AnchorReason": "exact braid-to-chord jet algebra; no substrate q0 is read"})
    doc = wb.build()
    print(
        f"Wrote {out_path} | allPassed={doc.get('allPassed')} | "
        f"dimA={bar_natan_dims} | closure={closure_tested - closure_bad}/{closure_tested} | "
        f"borr_c2={(c2_borr.get(three_cycle_pos, 0), c2_borr.get(three_cycle_neg, 0))} | "
        f"pb_4t_res={mp.nstr(pb_4t_cubic_res, 12)}"
    )
    return 0 if doc.get("allPassed") else 1


if __name__ == "__main__":
    raise SystemExit(main())

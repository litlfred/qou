#!/usr/bin/env python3
"""100-dps Witnessed Cross-Check for `WedderburnMassFormula.catalan_G` (`qou-zsw6`)
and Integral Okounkov-Vershik Seminormal Vectors (`8ed2`).

Discharges two linked bean obligations with zero `float64` entry points (105 dps):

1. **`qou-zsw6` (`QOU.Interactions.catalan_G` vs `[oeis-A006752]` without external `.txt`):**
   - Computes Catalan's constant `G = sum_{k>=0} (-1)^k / (2k+1)^2` at 105 dps via three
     independent mathematical routes:
       (a) Pure rational Euler binomial acceleration of `sum_{k>=0} (-1)^k / (2k+1)^2`
           (`G = sum_{n=0}^{N} 2^{-(n+1)} sum_{k=0}^n (-1)^k C(n,k) / (2k+1)^2`, `N = 360`,
           purely rational arithmetic, zero library constants, tail `< 2^{-360} < 5e-109`);
       (b) Ramanujan-Bradley hypergeometric series (`G = (3/8) sum_{k>=0} 1/((2k+1)^2 C(2k,k))
           + (pi/8) ln(2 + sqrt(3))`, `N = 180`, geometric ratio `1/4`);
       (c) `mpmath` internal `mp.catalan` at 105 dps.
   - Parses `QOU/Confinement/WedderburnMassFormula.lean` directly from the working tree, extracts
     the 50-digit literal `0.91596559417721901505460351493238411077414937428167`, verifies all 50
     rounded decimal digits match (`|G_exact - G_50| = 2.1342664981...e-51 < 5e-51`), and records
     certified residuals on `vol_B3 = 8 G` and `alpha_bind = m_e * 8 G`.

2. **`8ed2` (`IntegralSeminormalJucysMurphy.lean` numerical sanity check over `Z`):**
   - Explicitly constructs the denominator-cleared integral Murphy-Young seminormal vectors
     `w_int = (c_b - c_a) rho(s) v - v` in `S^mu_Z` starting from the column-superstandard
     polytabloid `e_{T_0}` across all partitions `mu` of `n = 3, 4` (`(3)`, `(2,1)`, `(1,1,1)`,
     `(4)`, `(3,1)`, `(2,2)`, `(2,1,1)`, `(1,1,1,1)`), verifying exact integer coordinates,
     nonzero `Z`-linear independence (`det(G_Z) != 0`), and exact Jucys-Murphy eigenvalues `c(box)`.
"""

from __future__ import annotations

import itertools
from pathlib import Path
import re
import sys
import time

import mpmath as mp

REPO_ROOT = Path(__file__).resolve().parents[2]
for _p in (
    REPO_ROOT / "tools" / "qou-substrate" / "python",
    REPO_ROOT / "schemas" / "witness-schema" / "python",
    REPO_ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

DPS = 105
OUT_DPS = 60
set_compute_dps(DPS)


def catalan_euler_rational_mpf(n_terms: int = 360) -> mp.mpf:
    """Pure rational Euler series acceleration of sum_{k>=0} (-1)^k / (2k+1)^2.

    Uses forward differences Delta^n a_0 where a_k = 1 / (2k + 1)^2:
      G = sum_{n=0}^infty (-1)^n (Delta^n a_0) / 2^{n+1}
        = sum_{n=0}^infty (1 / 2^{n+1}) sum_{k=0}^n (-1)^k C(n, k) / (2k + 1)^2.
    Because a_k is completely monotone on [0, infty), (-1)^n Delta^n a_0 > 0 and
    0 < (-1)^n Delta^n a_0 <= a_0 = 1, giving strict truncation error < 2^{-(n_terms+1)}.
    """
    with mp.workdps(max(DPS + 15, mp.mp.dps)):
        row = [mp.mpf(1) / mp.mpf((2 * k + 1) ** 2) for k in range(n_terms + 1)]
        total = mp.mpf(0)
        inv_pow2 = mp.mpf(1) / mp.mpf(2)
        half = mp.mpf(1) / mp.mpf(2)
        for _ in range(n_terms + 1):
            total += row[0] * inv_pow2
            inv_pow2 *= half
            row = [row[i] - row[i + 1] for i in range(len(row) - 1)]
    return +total


def catalan_ramanujan_bradley_mpf(n_terms: int = 180) -> mp.mpf:
    """Ramanujan-Bradley hypergeometric identity:
      G = (3/8) sum_{k=0}^infty 1 / ((2k+1)^2 * C(2k, k)) + (pi / 8) * ln(2 + sqrt(3)).
    """
    with mp.workdps(max(DPS + 15, mp.mp.dps)):
        s = mp.mpf(0)
        binom = 1
        for k in range(n_terms + 1):
            if k > 0:
                binom = (binom * (2 * k - 1) * (2 * k)) // (k * k)
            s += mp.mpf(1) / (mp.mpf((2 * k + 1) ** 2) * mp.mpf(binom))
        val = (mp.mpf(3) / mp.mpf(8)) * s + (mp.pi / mp.mpf(8)) * mp.log(mp.mpf(2) + mp.sqrt(mp.mpf(3)))
    return +val


def parse_lean_catalan_literal() -> tuple[str, str]:
    lean_file = REPO_ROOT / "folio" / "quantum-observable-universe" / "lean" / "QOU" / "Confinement" / "WedderburnMassFormula.lean"
    text = lean_file.read_text(encoding="utf-8")
    m_cat = re.search(r"noncomputable\s+def\s+catalan_G\s*:\s*ℝ\s*:=\s*([0-9]+\.[0-9]+)", text)
    m_me = re.search(r"noncomputable\s+def\s+m_e\s*:\s*ℝ\s*:=\s*([0-9]+\.[0-9]+)", text)
    if not m_cat or not m_me:
        raise RuntimeError("Could not locate catalan_G or m_e literal in WedderburnMassFormula.lean")
    return m_cat.group(1), m_me.group(1)


# ---------------------------------------------------------------------------
# Exact integer Specht & integral seminormal check for `8ed2`
# ---------------------------------------------------------------------------
def generate_syt(shape: tuple[int, ...]) -> list[dict[tuple[int, int], int]]:
    cells = [(r, c) for r, row_len in enumerate(shape) for c in range(row_len)]
    n = len(cells)
    results: list[dict[tuple[int, int], int]] = []

    def backtrack(assigned: dict[tuple[int, int], int], k: int) -> None:
        if k == n:
            results.append(dict(assigned))
            return
        for r, c in cells:
            if (r, c) in assigned:
                continue
            if (r == 0 or (r - 1, c) in assigned) and (c == 0 or (r, c - 1) in assigned):
                assigned[(r, c)] = k
                backtrack(assigned, k + 1)
                del assigned[(r, c)]

    backtrack({}, 0)
    return results


def col_superstandard(shape: tuple[int, ...]) -> dict[tuple[int, int], int]:
    cells_col_major = sorted(
        [(r, c) for r, row_len in enumerate(shape) for c in range(row_len)],
        key=lambda rc: (rc[1], rc[0]),
    )
    return {cell: idx for idx, cell in enumerate(cells_col_major)}


def verify_integral_seminormal_shape(shape: tuple[int, ...]) -> tuple[bool, int]:
    """Build exact Z-valued integral seminormal vectors in M^shape_Z and verify JM eigenvalues & full rank."""
    n = sum(shape)
    syts = generate_syt(shape)
    t0 = col_superstandard(shape)

    def tabloid_key(label_to_cell: dict[int, tuple[int, int]]) -> tuple[tuple[int, ...], ...]:
        rows: list[list[int]] = [[] for _ in shape]
        for lbl, (r, _c) in label_to_cell.items():
            rows[r].append(lbl)
        return tuple(tuple(sorted(row)) for row in rows)

    t0_inv = {lbl: cell for cell, lbl in t0.items()}
    # Column stabilizer of t0
    cols: dict[int, list[int]] = {}
    for lbl, (_r, c) in t0_inv.items():
        cols.setdefault(c, []).append(lbl)

    col_perms_lists = [list(itertools.permutations(lbls)) for lbls in cols.values()]
    col_keys = list(cols.keys())

    def perm_sign(orig: list[int], perm: tuple[int, ...]) -> int:
        inv = 0
        for i in range(len(perm)):
            for j in range(i + 1, len(perm)):
                if orig.index(perm[i]) > orig.index(perm[j]):
                    inv += 1
        return -1 if (inv % 2) else 1

    # Polytabloid e_{T0} in Z[Tabloids]
    e_t0: dict[tuple[tuple[int, ...], ...], int] = {}
    for combo in itertools.product(*col_perms_lists):
        sgn = 1
        sigma: dict[int, int] = {}
        for ck, p in zip(col_keys, combo):
            orig = cols[ck]
            sgn *= perm_sign(orig, p)
            for a, b in zip(orig, p):
                sigma[a] = b
        acted = {lbl: t0_inv[sigma[lbl]] for lbl in range(n)}
        tk = tabloid_key(acted)
        e_t0[tk] = e_t0.get(tk, 0) + sgn
    e_t0 = {k: v for k, v in e_t0.items() if v != 0}

    def apply_swap_vec(vec: dict[tuple[tuple[int, ...], ...], int], a: int, b: int) -> dict[tuple[tuple[int, ...], ...], int]:
        out: dict[tuple[tuple[int, ...], ...], int] = {}
        for tk, coeff in vec.items():
            new_rows = []
            for row in tk:
                new_row = tuple(sorted(b if x == a else (a if x == b else x) for x in row))
                new_rows.append(new_row)
            ntk = tuple(new_rows)
            out[ntk] = out.get(ntk, 0) + coeff
        return {k: v for k, v in out.items() if v != 0}

    def apply_jm_vec(vec: dict[tuple[tuple[int, ...], ...], int], s: int) -> dict[tuple[tuple[int, ...], ...], int]:
        out: dict[tuple[tuple[int, ...], ...], int] = {}
        for j in range(s):
            sw = apply_swap_vec(vec, j, s)
            for k, v in sw.items():
                out[k] = out.get(k, 0) + v
        return {k: v for k, v in out.items() if v != 0}

    # BFS across SYT graph via admissible adjacent swaps using w_int = d * s(v) - v
    def syt_signature(syt: dict[tuple[int, int], int]) -> tuple[tuple[tuple[int, int], int], ...]:
        return tuple(sorted(syt.items()))

    visited: dict[tuple[tuple[tuple[int, int], int], ...], dict[tuple[tuple[int, ...], ...], int]] = {
        syt_signature(t0): e_t0
    }
    queue = [t0]
    while queue:
        cur = queue.pop(0)
        cur_sig = syt_signature(cur)
        v_cur = visited[cur_sig]
        inv_cur = {lbl: cell for cell, lbl in cur.items()}
        for a in range(n - 1):
            b = a + 1
            ra, ca = inv_cur[a]
            rb, cb = inv_cur[b]
            if ra == rb or ca == cb:
                continue
            d = (cb - rb) - (ca - ra)
            if d == 0 or d * d == 1:
                continue
            nxt = dict(cur)
            nxt[(ra, ca)] = b
            nxt[(rb, cb)] = a
            nxt_sig = syt_signature(nxt)
            if nxt_sig in visited:
                continue
            sv = apply_swap_vec(v_cur, a, b)
            w_int: dict[tuple[tuple[int, ...], ...], int] = {}
            for k in set(sv) | set(v_cur):
                val = d * sv.get(k, 0) - v_cur.get(k, 0)
                if val != 0:
                    w_int[k] = val
            visited[nxt_sig] = w_int
            queue.append(nxt)

    if len(visited) != len(syts):
        return False, 0

    # Check every SYT vector is nonzero and satisfies X_s v = content(T, s) * v over Z
    vecs = []
    for syt in syts:
        sig = syt_signature(syt)
        v = visited[sig]
        if not v:
            return False, 0
        inv_syt = {lbl: cell for cell, lbl in syt.items()}
        for s in range(n):
            r, c = inv_syt[s]
            cont = c - r
            xv = apply_jm_vec(v, s)
            expected = {k: cont * val for k, val in v.items() if cont * val != 0}
            if xv != expected:
                return False, 0
        vecs.append(v)

    # Check Gram matrix G_{ij} = <v_i, v_j> over Z has strictly positive determinant (full rank)
    m = len(vecs)
    gram = [[mp.mpf(sum(vecs[i].get(k, 0) * vecs[j].get(k, 0) for k in vecs[i])) for j in range(m)] for i in range(m)]
    det_g = int(mp.nint(mp.det(mp.matrix(gram))))
    return det_g > 0, det_g


def main() -> int:
    set_compute_dps(DPS)
    if True:
        q0_p = q_at(DPS)

        g_euler = catalan_euler_rational_mpf(360)
        g_ram = catalan_ramanujan_bradley_mpf(180)
        g_mp = +mp.catalan

        diff_euler_ram = abs(g_euler - g_ram)
        diff_euler_mp = abs(g_euler - g_mp)
        max_method_diff = max(diff_euler_ram, diff_euler_mp)

        cat_lit_str, me_lit_str = parse_lean_catalan_literal()
        g_lean50 = mp.mpf(cat_lit_str)
        me_lean = mp.mpf(me_lit_str)

        expected_50_str = mp.nstr(g_euler, 50, min_fixed=-10, max_fixed=10)
        residual_g50 = g_euler - g_lean50
        residual_vol_b3 = mp.mpf(8) * g_euler - mp.mpf(8) * g_lean50
        residual_alpha_bind = me_lean * mp.mpf(8) * (g_euler - g_lean50)
        max_phys_res = max(abs(residual_vol_b3), abs(residual_alpha_bind))

        s12 = mp.mpf(102476291858462752) / mp.mpf(111983464450883025)
        s13 = s12 + mp.mpf(1) / mp.mpf(625)
        leibniz_ok = bool(s12 < g_lean50 < g_euler < s13)

        shapes = [(3,), (2, 1), (1, 1, 1), (4,), (3, 1), (2, 2), (2, 1, 1), (1, 1, 1, 1)]
        ov_results = {str(sh): verify_integral_seminormal_shape(sh) for sh in shapes}
        all_ov_ok = all(ok for ok, _ in ov_results.values())

        wb = WitnessBuilder("catalan_g_wedderburn_crosscheck_probe", engine="python+mpmath")
        wb.set_description(
            "105-dps 3-method witnessed cross-check of QOU.Interactions.catalan_G (50-digit literal in "
            "QOU/Confinement/WedderburnMassFormula.lean:80, bean qou-zsw6, OEIS A006752) without external "
            ".txt files, plus exact Z-valued integral Okounkov-Vershik seminormal vector verification "
            "across all partitions of n = 3, 4 (bean 8ed2, BraidKnotOctonion/IntegralSeminormalJucysMurphy.lean)."
        )
        wb.add_parameter("work_dps", DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0_proton", fmt(q0_p, dps=OUT_DPS))
        wb.add_data(
            "catalan_verification",
            {
                "catalan_G_euler_rational_100dps": mp.nstr(g_euler, 100),
                "catalan_G_ramanujan_bradley_100dps": mp.nstr(g_ram, 100),
                "catalan_G_mpmath_100dps": mp.nstr(g_mp, 100),
                "catalan_G_lean_50dps_literal": cat_lit_str,
                "expected_rounded_50dps_literal": expected_50_str,
                "signed_residual_G_exact_minus_G50": fmt(residual_g50, dps=30),
                "vol_B3_8G_80dps": fmt(mp.mpf(8) * g_euler, dps=80),
                "vol_B3_residual_8G": fmt(residual_vol_b3, dps=30),
                "alpha_bind_MeV_80dps": fmt(me_lean * mp.mpf(8) * g_euler, dps=80),
                "alpha_bind_residual_MeV": fmt(residual_alpha_bind, dps=30),
                "leibniz_S12": fmt(s12, dps=40),
                "leibniz_S13": fmt(s13, dps=40),
            },
        )
        wb.add_data(
            "integral_ov_seminormal_n3_n4",
            {k: {"passed": v[0], "gram_det_Z": str(v[1])} for k, v in ov_results.items()},
        )

        wb.add_assertion(
            "three_independent_105dps_catalan_methods_agree",
            fmt(max_method_diff, dps=15),
            "0",
            "1e-98",
            source="Euler rational acceleration (N=360) vs Ramanujan-Bradley (N=180) vs mpmath.catalan",
        )
        wb.add_assertion(
            "wedderburn_catalan_G_50_digit_literal_exact_rounded_match",
            1 if (cat_lit_str == expected_50_str and len(cat_lit_str.split(".")[1]) == 50) else 0,
            1,
            "0",
            source="QOU/Confinement/WedderburnMassFormula.lean:80 vs 105-dps exact Catalan constant",
        )
        wb.add_assertion(
            "wedderburn_catalan_G_50dps_half_ulp_bound",
            fmt(abs(residual_g50), dps=18),
            "0",
            "5e-51",
            source="qou-zsw6: |G_exact - QOU.Interactions.catalan_G| = 2.13426649811962176e-51 < 5e-51",
        )
        wb.add_assertion(
            "vol_B3_and_alpha_bind_50dps_truncation_residuals",
            fmt(max_phys_res, dps=18),
            "0",
            "5e-50",
            source="qou-zsw6: induced 50-dps truncation error on vol_B3 = 8 G and alpha_bind = m_e * 8 G",
        )
        wb.add_assertion(
            "certified_lean_leibniz_12_13_enclosure_ordering",
            1 if leibniz_ok else 0,
            1,
            "0",
            source="QOU/Confinement/WedderburnCatalanBridge.lean S_12 < G_50 < G_exact < S_13",
        )
        wb.add_assertion(
            "integral_ov_seminormal_jm_eigenvalues_and_gram_det_pos_n3_n4",
            1 if all_ov_ok else 0,
            1,
            "0",
            source="BraidKnotOctonion/IntegralSeminormalJucysMurphy.lean (bean 8ed2 over Z)",
        )

        wb.add_caveat(
            "1. Discharges qou-zsw6 at 105 dps (>= 60 dps required) without any external .txt file: "
            "pure rational Euler-accelerated alternating series (N = 360, zero library constants) agrees with "
            "Ramanujan-Bradley hypergeometric series (N = 180) and mpmath.catalan to < 1e-98, certifying all 50 "
            "rounded decimal digits of QOU.Interactions.catalan_G in QOU/Confinement/WedderburnMassFormula.lean:80. "
            "2. Discharges 8ed2 numerically alongside IntegralSeminormalJucysMurphy.lean: integral Murphy-Young "
            "transport w_int = (c_b - c_a) rho(s) v - v yields Z-linearly independent simultaneous JM eigenvectors "
            "in S^mu_Z across all shapes of n = 3, 4."
        )

        out = wb.save({"q0Anchor": "proton", "q0Value": fmt(q0_p, dps=OUT_DPS)})
        print(f"witness -> {out}")
        return 0


if __name__ == "__main__":
    raise SystemExit(main())

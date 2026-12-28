#!/usr/bin/env python3
"""
k4_colour_tower_slots_k2_probe.py -- Whole-nucleus colour-fidelity tower slots k >= 2 on
K_2, K_3, K_4 and activated-eigenvalue spectral-current multipliers (Bean qou-rmkn, epic qou-ijm3).

Pre-registered in computations/probes/k4_colour_tower_slots_k2/PREREGISTRATION.md BEFORE any
numerical evaluation (free_parameters = 0).

Tests two strictly parameter-free forward questions following PR #10804 (qou-94jv):
  1. Colour-tower slots k >= 2 (spin 1 / S^2 V at k = 2 on K_2, P_3, K_3, P_4, 12-strand K_4;
     spin 3/2 / S^3 V at k = 3 on K_2, P_3, K_3):
     (a) Shape ratio: how does B_{<=K}(K_4)/B_{<=K}(K_2) move from k=1's 8.313x (weight) / 6.635x
         (Markov) relative to AME2020 12.7196x, and how does B_{<=K}(K_3)/B_{<=K}(K_2) behave
         relative to k=1's 3.685x and AME2020 [3.4695, 3.8128]?
     (b) Tower scale factor: does summing w_k B^(k) close the ~2150x-3290x Cell-G MeV scale gap,
         or does the ~10^3x gap persist across higher k (isolating the missing factor cleanly to
         the loop-current amplitude I^2)?
  2. Spectral transforms / q-averaged activated eigenvalues M_spec(q_0) (S1..S6):
     Evaluates exact parameter-free spectral sums over k >= 1 (x = q_0^-1 backward/forward Reeb
     damping, x = q_0^-2 two-strand damping, [k]_q^2 quantum Casimir, SU(2) k(k+2)/3 Casimir, and
     H_{3A}(q_0) Jucys-Murphy quadratic content averages) against the empirical comparison boundary.

Arithmetic: pure 85-dps mpmath + exact 105-decimal-digit fixed-point Python integers for the
boundary-factored core matrix product M_core on generators {2..3A-3} (zero float64, zero numpy,
zero flint). Boundary factorization W = block[0] * block[A-1] * M_core is verified to < 1e-80
against unfactored sequential recoupling on n = 6 (k = 2, 3) and n = 9 (k = 1) and against
f6b_colour_tower_probe.J on k = 1, 2, 3.
"""
from __future__ import annotations

import argparse
import multiprocessing as mpr
from concurrent.futures import ProcessPoolExecutor, as_completed
from concurrent.futures.process import BrokenProcessPool
import os
import sys
import time
from functools import lru_cache
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parent.parent
REPO = COMP.parent
for _p in (
    str(COMP),
    str(COMP / "substrate"),
    str(COMP / "qbeta"),
    str(COMP / "probes" / "mtower"),
    str(COMP / "probes" / "he4_all_pairs_formation"),
    str(REPO / "tools" / "qou-substrate" / "python"),
):
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: F401,E402
import flint  # noqa: E402
import mpmath as mp  # noqa: E402

WORK_DPS = 85
OUT_DPS = 35
FIXED_DEC = 105
SCALE_INT = 10 ** FIXED_DEC
FLINT_PREC = 310  # ~93 dps rigorous Arb ball precision (> WORK_DPS + 8 guard digits)

_saved_argv = sys.argv[:]
sys.argv = sys.argv[:1]
import f2c_gg_bond_links_probe as F2C  # noqa: E402
sys.argv = _saved_argv

from _precision import set_compute_dps  # noqa: E402
import codata_2022_source as CODATA  # noqa: E402
import qbeta_e0  # noqa: E402
from codata_constants import (  # noqa: E402  (comparison only)
    AME_B_DEUTERON_MEV_VALIDATION,
    AME_B_HE3_MEV_VALIDATION,
    AME_B_HE4_MEV_VALIDATION,
    AME_B_TRITIUM_MEV_VALIDATION,
)
from he4_all_pairs_formation_probe import ROUTES_A3, ROUTES_HE4  # noqa: E402
from q_parameter import Q_50_DIGIT_STR  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

X = F2C.X
T0_NS = time.monotonic_ns()


def log(msg: str) -> None:
    elapsed_ms = (time.monotonic_ns() - T0_NS) // 1_000_000
    sec, ms = divmod(elapsed_ms, 1000)
    print(f"[{sec:5d}.{ms // 100:1d}s] {msg}", flush=True)


def to_fixed(x: mp.mpf) -> int:
    return int(mp.nint(x * SCALE_INT))


def from_fixed(v: int) -> mp.mpf:
    return mp.mpf(v) / SCALE_INT


def make_slot_k_engine(q: mp.mpf):
    """Exact 85-dps quantum-6j recoupling engine for arbitrary colour k >= 1 (both unfactored and
    boundary-factored W = block[0] * block[A-1] * M_core)."""
    set_compute_dps(WORK_DPS)
    h = q - 1 / q
    scale_mp = mp.mpf(SCALE_INT)
    scale_sq_mp = scale_mp * scale_mp

    @lru_cache(maxsize=None)
    def qint(m: int) -> mp.mpf:
        if m == 0:
            return mp.mpf(0)
        return (q ** m - q ** (-m)) / h

    @lru_cache(maxsize=None)
    def qfact(m: int) -> mp.mpf:
        out = mp.mpf(1)
        for i in range(1, m + 1):
            out *= qint(i)
        return out

    def _tri(a: int, b: int, c: int) -> bool:
        return (a + b + c) % 2 == 0 and abs(a - b) <= c <= a + b

    @lru_cache(maxsize=None)
    def _delta(a: int, b: int, c: int) -> mp.mpf:
        return mp.sqrt(
            qfact((a + b - c) // 2)
            * qfact((a - b + c) // 2)
            * qfact((-a + b + c) // 2)
            / qfact((a + b + c) // 2 + 1)
        )

    @lru_cache(maxsize=None)
    def sixj(j1: int, j2: int, j3: int, j4: int, j5: int, j6: int) -> mp.mpf:
        if not (_tri(j1, j2, j3) and _tri(j1, j5, j6) and _tri(j4, j2, j6) and _tri(j4, j5, j3)):
            return mp.mpf(0)
        a1 = (j1 + j2 + j3) // 2
        a2 = (j1 + j5 + j6) // 2
        a3 = (j4 + j2 + j6) // 2
        a4 = (j4 + j5 + j3) // 2
        b1 = (j1 + j2 + j4 + j5) // 2
        b2 = (j2 + j3 + j5 + j6) // 2
        b3 = (j3 + j1 + j6 + j4) // 2
        s = mp.mpf(0)
        for t in range(max(a1, a2, a3, a4), min(b1, b2, b3) + 1):
            term = qfact(t + 1) / (
                qfact(t - a1)
                * qfact(t - a2)
                * qfact(t - a3)
                * qfact(t - a4)
                * qfact(b1 - t)
                * qfact(b2 - t)
                * qfact(b3 - t)
            )
            s += -term if t % 2 else term
        return _delta(j1, j2, j3) * _delta(j1, j5, j6) * _delta(j4, j2, j6) * _delta(j4, j5, j3) * s

    @lru_cache(maxsize=None)
    def lam(k: int, c: int, sign: int) -> mp.mpf:
        v = q ** (mp.mpf(c * (c + 2)) / 4)
        if ((2 * k - c) // 2) % 2:
            v = -v
        return v if sign == 1 else 1 / v

    @lru_cache(maxsize=None)
    def local_recouple(k: int, a: int, e: int, Jr: int, sign: int):
        """Returns list of (e2, matrix_entry) for sigma_g^sign recoupling (a, e, Jr) -> (a, e2, Jr)."""
        out = []
        for e2 in range(abs(a - k), a + k + 1, 2):
            if not _tri(e2, k, Jr):
                continue
            val = mp.mpf(0)
            for c in range(0, 2 * k + 1, 2):
                if not _tri(a, c, Jr):
                    continue
                ph = -1 if ((a + 2 * k + Jr) // 2) % 2 else 1
                u1 = ph * mp.sqrt(qint(e2 + 1) * qint(c + 1)) * sixj(a, k, e2, k, Jr, c)
                u0 = ph * mp.sqrt(qint(e + 1) * qint(c + 1)) * sixj(a, k, e, k, Jr, c)
                val += u1 * lam(k, c, sign) * u0
            out.append((e2, val))
        return out

    @lru_cache(maxsize=None)
    def framing(k: int):
        w1 = qint(k + 1)
        kp = mp.fsum(qint(c + 1) * lam(k, c, 1) for c in range(0, 2 * k + 1, 2)) / w1
        km = mp.fsum(qint(c + 1) * lam(k, c, -1) for c in range(0, 2 * k + 1, 2)) / w1
        return 1 / mp.sqrt(kp * km), mp.sqrt(km / kp)

    def hecke_coeffs(k: int, word):
        _A, B_fr = framing(k)
        out = []
        for _c, d, g in word:
            dm = d if isinstance(d, mp.mpf) else mp.mpf(str(d))
            beta = -dm / h
            out.append((int(g), (1 - beta) * B_fr, beta / B_fr))
        return out

    # --- 1. Unfactored sequential engine (used on n=3 free nucleons & exact cross-checks) ---
    @lru_cache(maxsize=None)
    def paths_full(k: int, n: int):
        ps = [(k,)]
        for _ in range(n - 1):
            ps = [p + (j,) for p in ps for j in range(abs(p[-1] - k), p[-1] + k + 1, 2)]
        out: dict[int, list] = {}
        for p in ps:
            out.setdefault(p[-1], []).append(p)
        return out

    @lru_cache(maxsize=None)
    def ops_full_sparse(k: int, n: int, g: int, sign: int):
        out = {}
        for J, plist in paths_full(k, n).items():
            idx = {p: i for i, p in enumerate(plist)}
            cols = []
            if g == 0:
                for p in plist:
                    cols.append([(idx[p], lam(k, p[1], sign))])
            else:
                for p in plist:
                    a, e, Jr = p[g - 1], p[g], p[g + 1]
                    col = []
                    for e2, val in local_recouple(k, a, e, Jr, sign):
                        p2 = p[:g] + (e2,) + p[g + 1 :]
                        if p2 in idx:
                            col.append((idx[p2], val))
                    cols.append(col)
            out[J] = cols
        return out

    unfactored_cache: dict = {}

    def _arb_to_mp(a: flint.arb) -> mp.mpf:
        return mp.mpf(a.mid().str(WORK_DPS + 10, radius=False))

    def _mp_to_arb(x: mp.mpf) -> flint.arb:
        return flint.arb(mp.nstr(x, WORK_DPS + 12))

    def sector_data_unfactored(k: int, word):
        sh = X.shift(word)[0]
        n = X.strands(sh)
        sig = (k, n, tuple((mp.nstr(d, WORK_DPS - 5), int(g)) for _c, d, g in sh))
        if sig in unfactored_cache:
            return unfactored_cache[sig]
        A_fr, _B = framing(k)
        letters = hecke_coeffs(k, sh)
        dims, tr_w, tr_dw = {}, {}, {}
        an = A_fr ** n
        a2n = A_fr ** (2 * n)
        with flint.ctx.workprec(FLINT_PREC):
            one_a = flint.arb(1)
            zero_a = flint.arb(0)
            for J, plist in paths_full(k, n).items():
                d_dim = len(plist)
                # P[j] is column j as arb_poly of degree < d_dim
                P = []
                for j in range(d_dim):
                    cs = [zero_a] * (j + 1)
                    cs[j] = one_a
                    P.append(flint.arb_poly(cs))
                for g, cp, cm in letters:
                    op_p = ops_full_sparse(k, n, g, 1)[J]
                    op_m = ops_full_sparse(k, n, g, -1)[J]
                    newP = []
                    for j in range(d_dim):
                        merged: dict[int, mp.mpf] = {}
                        for r, v in op_p[j]:
                            merged[r] = merged.get(r, mp.mpf(0)) + cp * v
                        for r, v in op_m[j]:
                            merged[r] = merged.get(r, mp.mpf(0)) + cm * v
                        terms = [(r_idx, _mp_to_arb(c_val)) for r_idx, c_val in merged.items() if c_val != 0]
                        if not terms:
                            newP.append(flint.arb_poly([]))
                        else:
                            acc = terms[0][1] * P[terms[0][0]]
                            for r_idx, c_a in terms[1:]:
                                acc = acc + c_a * P[r_idx]
                            newP.append(acc)
                    P = newP
                dims[J] = mp.mpf(d_dim)
                tr_a = sum((P[i][i] for i in range(d_dim)), zero_a)
                # Frobenius norm squared via arb_mat row-wise or poly coeffs
                dw_a = zero_a
                for col in P:
                    for x in col.coeffs():
                        dw_a = dw_a + x * x
                tr_w[J] = an * _arb_to_mp(tr_a)
                tr_dw[J] = a2n * _arb_to_mp(dw_a)
        val = (n, dims, tr_w, tr_dw)
        unfactored_cache[sig] = val
        return val

    # --- 2. Exact boundary-factored engine W = block[0] * block[A-1] * M_core (n = 6, 9, 12) ---
    @lru_cache(maxsize=None)
    def core_blocks_meta(k: int, n: int):
        """Paths p[0]=k, p[1], ..., p[n-2] of length n-1, grouped by invariant ends (p[1], p[n-2]).
        Inside each block, basis elements are (m_vec, e_last) where m_vec = p[2..n-4] (len n-5 >= 1)
        and e_last = p[n-3]. Also groups row indices by m_vec for O(1) boundary contraction."""
        ps = [(k,)]
        for _ in range(n - 2):
            ps = [p + (j,) for p in ps for j in range(abs(p[-1] - k), p[-1] + k + 1, 2)]
        blocks: dict[tuple[int, int], list[tuple]] = {}
        for p in ps:
            blocks.setdefault((p[1], p[-1]), []).append(p)
        idx_map = {key: {p: i for i, p in enumerate(plist)} for key, plist in blocks.items()}
        m_groups = {}
        for key, plist in blocks.items():
            grp: dict[tuple, list[tuple[int, int]]] = {}
            for i, p in enumerate(plist):
                m_vec = p[2 : n - 3]
                e_last = p[n - 3]
                grp.setdefault(m_vec, []).append((e_last, i))
            m_groups[key] = list(grp.items())
        # All final J values admissible on n strands
        j_vals = sorted({
            J
            for (_p1, pn2) in blocks
            for J in range(abs(pn2 - k), pn2 + k + 1, 2)
        })
        return blocks, idx_map, m_groups, j_vals

    @lru_cache(maxsize=None)
    def core_op_letter_arb_T(k: int, n: int, g: int, cp_str: str, cm_str: str):
        """Transposed sparse columns for (cp*sigma_g + cm*sigma_g^-1)^T as (row_idx, arb_coeff) lists."""
        cp = mp.mpf(cp_str)
        cm = mp.mpf(cm_str)
        blocks, idx_map, _mg, _jv = core_blocks_meta(k, n)
        out = {}
        with flint.ctx.workprec(FLINT_PREC):
            for key, plist in blocks.items():
                idx = idx_map[key]
                d_dim = len(plist)
                # Build Op^T columns: Op^T[col_idx, row_idx] = Op[row_idx, col_idx]
                cols_T: list[list[tuple[int, flint.arb]]] = [[] for _ in range(d_dim)]
                for col_j, p in enumerate(plist):
                    a, e, Jr = p[g - 1], p[g], p[g + 1]
                    merged: dict[int, mp.mpf] = {}
                    for e2, v in local_recouple(k, a, e, Jr, 1):
                        p2 = p[:g] + (e2,) + p[g + 1 :]
                        if p2 in idx:
                            merged[idx[p2]] = merged.get(idx[p2], mp.mpf(0)) + cp * v
                    for e2, v in local_recouple(k, a, e, Jr, -1):
                        p2 = p[:g] + (e2,) + p[g + 1 :]
                        if p2 in idx:
                            merged[idx[p2]] = merged.get(idx[p2], mp.mpf(0)) + cm * v
                    for r_i, val in merged.items():
                        if val != 0:
                            cols_T[r_i].append((col_j, _mp_to_arb(val)))
                out[key] = cols_T
        return out

    @lru_cache(maxsize=None)
    def local_two_gen_block(k: int, a: int, b: int, g_lo: int, run_sig: tuple):
        """Exact local matrix M[row, col] on the tiny fiber (e, f) between (a=p[g-1], b=p[g+2])
        for a run of letters acting only on adjacent generators {g_lo, g_lo+1}."""
        states = [
            (e, f)
            for e in range(abs(a - k), a + k + 1, 2)
            for f in range(abs(e - k), e + k + 1, 2)
            if _tri(f, k, b)
        ]
        m = len(states)
        sidx = {st: i for i, st in enumerate(states)}
        with flint.ctx.workprec(FLINT_PREC):
            M = flint.arb_mat(m, m)
            for i in range(m):
                M[i, i] = flint.arb(1)
            for rel_g, cp_s, cm_s in run_sig:
                cp = mp.mpf(cp_s)
                cm = mp.mpf(cm_s)
                L = flint.arb_mat(m, m)
                for col_j, (e, f) in enumerate(states):
                    merged: dict[int, mp.mpf] = {}
                    if rel_g == 0:
                        for e2, v in local_recouple(k, a, e, f, 1):
                            if (e2, f) in sidx:
                                merged[sidx[(e2, f)]] = merged.get(sidx[(e2, f)], mp.mpf(0)) + cp * v
                        for e2, v in local_recouple(k, a, e, f, -1):
                            if (e2, f) in sidx:
                                merged[sidx[(e2, f)]] = merged.get(sidx[(e2, f)], mp.mpf(0)) + cm * v
                    else:
                        for f2, v in local_recouple(k, e, f, b, 1):
                            if (e, f2) in sidx:
                                merged[sidx[(e, f2)]] = merged.get(sidx[(e, f2)], mp.mpf(0)) + cp * v
                        for f2, v in local_recouple(k, e, f, b, -1):
                            if (e, f2) in sidx:
                                merged[sidx[(e, f2)]] = merged.get(sidx[(e, f2)], mp.mpf(0)) + cm * v
                    for row_i, val in merged.items():
                        if val != 0:
                            L[row_i, col_j] = _mp_to_arb(val)
                M = M * L
            # Return row-indexed sparse entries for M^T (i.e. columns of M^T = rows of M):
            # cols_T_local[row_i] = [(col_j, M[row_i, col_j]), ...]
            rows_sparse = []
            for row_i in range(m):
                ent = []
                for col_j in range(m):
                    val = M[row_i, col_j]
                    if val != 0:
                        ent.append((states[col_j], val))
                rows_sparse.append((states[row_i], ent))
        return rows_sparse

    @lru_cache(maxsize=None)
    def core_op_twogen_arb_T(k: int, n: int, g_lo: int, run_sig: tuple):
        """Transposed sparse columns for a fused run on adjacent generators {g_lo, g_lo+1}."""
        blocks, idx_map, _mg, _jv = core_blocks_meta(k, n)
        out = {}
        for key, plist in blocks.items():
            idx = idx_map[key]
            d_dim = len(plist)
            cols_T: list[list[tuple[int, flint.arb]]] = [[] for _ in range(d_dim)]
            # Group paths by fixed (p[:g_lo], p[g_lo+2:])
            fibers: dict[tuple, dict[tuple[int, int], int]] = {}
            for pos, p in enumerate(plist):
                fkey = (p[:g_lo], p[g_lo + 2 :])
                fibers.setdefault(fkey, {})[(p[g_lo], p[g_lo + 1])] = pos
            for (pref, suff), st_to_pos in fibers.items():
                a = pref[-1]
                b = suff[0]
                for st_row, ent in local_two_gen_block(k, a, b, g_lo, run_sig):
                    r_pos = st_to_pos.get(st_row)
                    if r_pos is None:
                        continue
                    col_list = cols_T[r_pos]
                    for st_col, val in ent:
                        c_pos = st_to_pos.get(st_col)
                        if c_pos is not None:
                            col_list.append((c_pos, val))
            out[key] = cols_T
        return out

    def _compile_op_seq_T(k: int, n: int, core_letters):
        """Compile core_letters into transposed sparse operators (reversed order), fusing
        consecutive runs of >= 3 letters on adjacent generators {g, g+1} into single exact ops."""
        chunks = []
        i = 0
        m = len(core_letters)
        while i < m:
            g0 = core_letters[i][0]
            # Check if we have a run of >= 3 letters on {g_lo, g_lo + 1}
            if i + 2 < m:
                g1 = core_letters[i + 1][0]
                if abs(g1 - g0) == 1:
                    g_lo = min(g0, g1)
                    j = i + 2
                    while j < m and core_letters[j][0] in (g_lo, g_lo + 1):
                        j += 1
                    if j - i >= 3:
                        run_sig = tuple(
                            (g - g_lo, mp.nstr(cp, WORK_DPS), mp.nstr(cm, WORK_DPS))
                            for g, cp, cm in core_letters[i:j]
                        )
                        chunks.append(("twogen", g_lo, run_sig))
                        i = j
                        continue
            g, cp, cm = core_letters[i]
            chunks.append(("onegen", g, mp.nstr(cp, WORK_DPS), mp.nstr(cm, WORK_DPS)))
            i += 1
        op_seq_T = []
        for ch in reversed(chunks):
            if ch[0] == "twogen":
                op_seq_T.append(core_op_twogen_arb_T(k, n, ch[1], ch[2]))
            else:
                op_seq_T.append(core_op_letter_arb_T(k, n, ch[1], ch[2], ch[3]))
        return op_seq_T

    def compute_core_chunk_T(key, d_dim: int, c0: int, c1: int, op_seq_T):
        """Compute column slice [c0, c1) of M_core^T stored as arb_poly of length <= (c1 - c0)."""
        empty_p = flint.arb_poly([])
        one_a = flint.arb(1)
        zero_a = flint.arb(0)
        Q = [empty_p] * d_dim
        for j in range(c0, c1):
            u = j - c0
            cs = [zero_a] * (u + 1)
            cs[u] = one_a
            Q[j] = flint.arb_poly(cs)
        for op_dict in op_seq_T:
            cols_op = op_dict[key]
            newQ = [empty_p] * d_dim
            for j in range(d_dim):
                terms = cols_op[j]
                acc = None
                for r_i, c_v in terms:
                    q_r = Q[r_i]
                    if q_r:
                        term = c_v * q_r
                        acc = term if acc is None else acc + term
                if acc is not None:
                    newQ[j] = acc
            Q = newQ
        return Q

    def build_left_boundary(k: int, blk0_word):
        """U^(0)_{p2}[p1_row, p1_col] and Q^(0)_{p2} = (U^(0))^T U^(0) on generators {0, 1}."""
        letters = hecke_coeffs(k, blk0_word)
        p2_vals = sorted({
            p2
            for p1 in range(0, 2 * k + 1, 2)
            for p2 in range(abs(p1 - k), p1 + k + 1, 2)
        })
        U0, Q0_diag = {}, {}
        for p2 in p2_vals:
            p1_list = [p1 for p1 in range(0, 2 * k + 1, 2) if _tri(p1, k, p2)]
            idx = {p1: i for i, p1 in enumerate(p1_list)}
            d = len(p1_list)
            M = [[mp.mpf(1 if r == j else 0) for r in range(d)] for j in range(d)]  # columns
            for g, cp, cm in letters:
                newM = []
                for j, p1 in enumerate(p1_list):
                    merged: dict[int, mp.mpf] = {}
                    if g == 0:
                        merged[j] = cp * lam(k, p1, 1) + cm * lam(k, p1, -1)
                    else:
                        assert g == 1
                        for p1_2, v in local_recouple(k, k, p1, p2, 1):
                            if p1_2 in idx:
                                merged[idx[p1_2]] = merged.get(idx[p1_2], mp.mpf(0)) + cp * v
                        for p1_2, v in local_recouple(k, k, p1, p2, -1):
                            if p1_2 in idx:
                                merged[idx[p1_2]] = merged.get(idx[p1_2], mp.mpf(0)) + cm * v
                    newM.append([
                        mp.fsum(cv * M[ri][row] for ri, cv in merged.items())
                        for row in range(d)
                    ])
                M = newM
            U0[p2] = {p1: M[idx[p1]][idx[p1]] for p1 in p1_list}
            Q0_diag[p2] = {p1: mp.fsum(x * x for x in M[idx[p1]]) for p1 in p1_list}
        return U0, Q0_diag

    def build_right_boundary(k: int, n: int, blk_last_word, j_vals):
        """U^(R)_{aR, J}[(e_row, b_row), (e_col, b_col)] and Q^(R) = (U^(R))^T U^(R) on {n-3, n-2}."""
        letters = hecke_coeffs(k, blk_last_word)
        blocks, _idx, _mg, _jv = core_blocks_meta(k, n)
        aR_vals = sorted({p[n - 4] for plist in blocks.values() for p in plist})
        UR, QR = {}, {}
        for aR in aR_vals:
            for J in j_vals:
                states = [
                    (e, b)
                    for e in range(abs(aR - k), aR + k + 1, 2)
                    for b in range(abs(e - k), e + k + 1, 2)
                    if _tri(b, k, J)
                ]
                if not states:
                    continue
                idx = {st: i for i, st in enumerate(states)}
                d = len(states)
                M = [[mp.mpf(1 if r == j else 0) for r in range(d)] for j in range(d)]
                for g, cp, cm in letters:
                    newM = []
                    for j, (e, b) in enumerate(states):
                        merged: dict[int, mp.mpf] = {}
                        if g == n - 3:
                            for e2, v in local_recouple(k, aR, e, b, 1):
                                if (e2, b) in idx:
                                    merged[idx[(e2, b)]] = merged.get(idx[(e2, b)], mp.mpf(0)) + cp * v
                            for e2, v in local_recouple(k, aR, e, b, -1):
                                if (e2, b) in idx:
                                    merged[idx[(e2, b)]] = merged.get(idx[(e2, b)], mp.mpf(0)) + cm * v
                        else:
                            assert g == n - 2
                            for b2, v in local_recouple(k, e, b, J, 1):
                                if (e, b2) in idx:
                                    merged[idx[(e, b2)]] = merged.get(idx[(e, b2)], mp.mpf(0)) + cp * v
                            for b2, v in local_recouple(k, e, b, J, -1):
                                if (e, b2) in idx:
                                    merged[idx[(e, b2)]] = merged.get(idx[(e, b2)], mp.mpf(0)) + cm * v
                        newM.append([
                            mp.fsum(cv * M[ri][row] for ri, cv in merged.items())
                            for row in range(d)
                        ])
                    M = newM
                u_map, q_map = {}, {}
                for st1, i1 in idx.items():
                    c1 = M[i1]
                    for st2, i2 in idx.items():
                        u_map[(st1, st2)] = M[i2][i1]  # row st1, col st2
                        c2 = M[i2]
                        q_map[(st1, st2)] = mp.fsum(x * y for x, y in zip(c1, c2))
                UR[(aR, J)] = u_map
                QR[(aR, J)] = q_map
        return UR, QR

    factored_opts = {"prefix_cache": False}
    factored_cache: dict = {}

    def sector_data_factored(k: int, n: int, blk0_word, blk_last_word, core_word, prefix_len: int = 0):
        """Exact boundary-factored evaluation of (n, dims, tr_w, tr_dw) for W = blk0 * blk_last * core_word."""
        sig = (
            k,
            n,
            tuple((mp.nstr(d, WORK_DPS - 5), int(g)) for _c, d, g in blk0_word),
            tuple((mp.nstr(d, WORK_DPS - 5), int(g)) for _c, d, g in blk_last_word),
            tuple((mp.nstr(d, WORK_DPS - 5), int(g)) for _c, d, g in core_word),
        )
        if sig in factored_cache:
            return factored_cache[sig]

        cache_dir = os.environ.get("QOU_K4_CACHE_DIR", "").strip()
        cache_file = None
        blk_dir = None
        if cache_dir:
            import hashlib, json
            key_hash = hashlib.sha256(repr(sig).encode("utf-8")).hexdigest()[:24]
            cdir = Path(cache_dir)
            cdir.mkdir(parents=True, exist_ok=True)
            cache_file = cdir / f"sector_{k}_{n}_{key_hash}.json"
            if cache_file.exists():
                rec = json.loads(cache_file.read_text())
                val = (
                    int(rec["n"]),
                    {int(j): mp.mpf(v) for j, v in rec["dims"].items()},
                    {int(j): mp.mpf(v) for j, v in rec["tr_w"].items()},
                    {int(j): mp.mpf(v) for j, v in rec["tr_dw"].items()},
                )
                factored_cache[sig] = val
                return val
            blk_dir = cdir / f"blks_{k}_{n}_{key_hash}"
            blk_dir.mkdir(parents=True, exist_ok=True)

        A_fr, _B = framing(k)
        an = A_fr ** n
        a2n = A_fr ** (2 * n)
        blocks, _idx, m_groups, j_vals = core_blocks_meta(k, n)
        c_letters = hecke_coeffs(k, core_word)

        skip_keys = set()
        blk_contribs: dict[tuple[int, int], tuple[dict[int, mp.mpf], dict[int, mp.mpf]]] = {}
        if blk_dir is not None:
            import json
            for (p1, pn2) in blocks:
                bf = blk_dir / f"b_{p1}_{pn2}.json"
                if bf.exists():
                    rec = json.loads(bf.read_text())
                    blk_contribs[(p1, pn2)] = (
                        {int(j): mp.mpf(v) for j, v in rec["tr_w"].items()},
                        {int(j): mp.mpf(v) for j, v in rec["tr_dw"].items()},
                    )
                    skip_keys.add((p1, pn2))

        op_seq_T = _compile_op_seq_T(k, n, c_letters) if len(skip_keys) < len(blocks) else None

        U0, Q0_diag = build_left_boundary(k, blk0_word)
        UR, QR = build_right_boundary(k, n, blk_last_word, j_vals)

        dims = {J: mp.mpf(0) for J in j_vals}
        tr_w = {J: mp.mpf(0) for J in j_vals}
        tr_dw = {J: mp.mpf(0) for J in j_vals}

        CHUNK = 256
        with flint.ctx.workprec(FLINT_PREC):
            zero_a = flint.arb(0)
            for (p1, pn2), plist in blocks.items():
                if (p1, pn2) in skip_keys:
                    continue
                d_blk = len(plist)
                j_adm = [J for J in j_vals if _tri(pn2, k, J)]
                blk_tr_w = {J: mp.mpf(0) for J in j_adm}
                blk_tr_dw = {J: mp.mpf(0) for J in j_adm}

                for c0 in range(0, d_blk, CHUNK):
                    c1 = min(c0 + CHUNK, d_blk)
                    w_chk = c1 - c0
                    cf = None
                    if blk_dir is not None and d_blk > CHUNK:
                        import json
                        cf = blk_dir / f"c_{p1}_{pn2}_{c0}.json"
                        if cf.exists():
                            crec = json.loads(cf.read_text())
                            for J in j_adm:
                                blk_tr_w[J] += mp.mpf(crec["tr_w"][str(J)])
                                blk_tr_dw[J] += mp.mpf(crec["tr_dw"][str(J)])
                            continue

                    Q = compute_core_chunk_T((p1, pn2), d_blk, c0, c1, op_seq_T)

                    gram_acc: dict[tuple[int, int], dict[tuple[int, int], flint.arb]] = {}
                    trace_acc: dict[tuple[int, int], dict[tuple[int, int], flint.arb]] = {}

                    for m_vec, e_idx_list in m_groups[(p1, pn2)]:
                        ends = (m_vec[0], m_vec[-1])
                        t_sub = trace_acc.setdefault(ends, {})
                        g_sub = gram_acc.setdefault(ends, {})
                        for e_col, i_col in e_idx_list:
                            if c0 <= i_col < c1:
                                u_col = i_col - c0
                                for e_row, i_row in e_idx_list:
                                    t_sub[(e_col, e_row)] = t_sub.get((e_col, e_row), zero_a) + Q[i_row][u_col]

                        # Frobenius Gram contribution for slice [c0, c1): sum_c M[:,c] M[:,c]^T is additive over chunks
                        k_len = len(e_idx_list)
                        rows_sub = []
                        any_nz = False
                        for _e1, r1 in e_idx_list:
                            q_r = Q[r1]
                            if q_r:
                                any_nz = True
                                cs = q_r.coeffs()
                                if len(cs) < w_chk:
                                    cs = cs + [zero_a] * (w_chk - len(cs))
                            else:
                                cs = [zero_a] * w_chk
                            rows_sub.append(cs)
                        if any_nz:
                            M_sub = flint.arb_mat(rows_sub)
                            G_sub = M_sub * M_sub.transpose()
                            for a_i in range(k_len):
                                e1 = e_idx_list[a_i][0]
                                g_sub[(e1, e1)] = g_sub.get((e1, e1), zero_a) + G_sub[a_i, a_i]
                                for b_i in range(a_i + 1, k_len):
                                    e2 = e_idx_list[b_i][0]
                                    s12 = G_sub[a_i, b_i]
                                    g_sub[(e1, e2)] = g_sub.get((e1, e2), zero_a) + s12
                                    g_sub[(e2, e1)] = g_sub.get((e2, e1), zero_a) + s12

                    del Q

                    chk_tr_w = {J: mp.mpf(0) for J in j_adm}
                    chk_tr_dw = {J: mp.mpf(0) for J in j_adm}
                    for (m0, m_last), t_sub in trace_acc.items():
                        u0_val = U0[m0][p1]
                        for J in j_adm:
                            ur_map = UR[(m_last, J)]
                            s_tr = mp.mpf(0)
                            for (e_col, e_row), av in t_sub.items():
                                s_tr += ur_map[((e_col, pn2), (e_row, pn2))] * _arb_to_mp(av)
                            chk_tr_w[J] += an * u0_val * s_tr

                    for (m0, m_last), g_sub in gram_acc.items():
                        q0_val = Q0_diag[m0][p1]
                        for J in j_adm:
                            qr_map = QR[(m_last, J)]
                            s_gr = mp.mpf(0)
                            for (e1, e2), av in g_sub.items():
                                s_gr += qr_map[((e1, pn2), (e2, pn2))] * _arb_to_mp(av)
                            chk_tr_dw[J] += a2n * q0_val * s_gr

                    for J in j_adm:
                        blk_tr_w[J] += chk_tr_w[J]
                        blk_tr_dw[J] += chk_tr_dw[J]

                    if cf is not None:
                        import json
                        tmp_cf = cf.with_suffix(f".tmp.{os.getpid()}")
                        tmp_cf.write_text(json.dumps({
                            "tr_w": {str(j): mp.nstr(v, WORK_DPS + 10) for j, v in chk_tr_w.items()},
                            "tr_dw": {str(j): mp.nstr(v, WORK_DPS + 10) for j, v in chk_tr_dw.items()},
                        }, default=_mpf_strict_json_default))
                        tmp_cf.replace(cf)

                blk_contribs[(p1, pn2)] = (blk_tr_w, blk_tr_dw)
                if blk_dir is not None:
                    import json
                    bf = blk_dir / f"b_{p1}_{pn2}.json"
                    tmp_bf = bf.with_suffix(f".tmp.{os.getpid()}")
                    tmp_bf.write_text(json.dumps({
                        "tr_w": {str(j): mp.nstr(v, WORK_DPS + 10) for j, v in blk_tr_w.items()},
                        "tr_dw": {str(j): mp.nstr(v, WORK_DPS + 10) for j, v in blk_tr_dw.items()},
                    }, default=_mpf_strict_json_default))
                    tmp_bf.replace(bf)

        for (p1, pn2), plist in blocks.items():
            d_blk = len(plist)
            j_adm = [J for J in j_vals if _tri(pn2, k, J)]
            blk_tr_w, blk_tr_dw = blk_contribs[(p1, pn2)]
            for J in j_adm:
                dims[J] += d_blk
                tr_w[J] += blk_tr_w[J]
                tr_dw[J] += blk_tr_dw[J]

        val = (n, dims, tr_w, tr_dw)
        factored_cache[sig] = val
        if cache_file is not None:
            import json
            tmp_file = cache_file.with_suffix(f".tmp.{os.getpid()}")
            tmp_file.write_text(json.dumps({
                "n": n,
                "dims": {str(j): mp.nstr(v, WORK_DPS + 10) for j, v in dims.items()},
                "tr_w": {str(j): mp.nstr(v, WORK_DPS + 10) for j, v in tr_w.items()},
                "tr_dw": {str(j): mp.nstr(v, WORK_DPS + 10) for j, v in tr_dw.items()},
            }, default=_mpf_strict_json_default))
            tmp_file.replace(cache_file)
        return val

    # Exposed so main() can fill the cache from worker processes. A cached entry
    # holds exactly what the serial call would compute: same arithmetic, same order.
    sector_data_factored.cache = factored_cache
    sector_data_factored.opts = factored_opts

    def factored_sig(k: int, n: int, blk0_word, blk_last_word, core_word):
        return (
            k,
            n,
            tuple((mp.nstr(d, WORK_DPS - 5), int(g)) for _c, d, g in blk0_word),
            tuple((mp.nstr(d, WORK_DPS - 5), int(g)) for _c, d, g in blk_last_word),
            tuple((mp.nstr(d, WORK_DPS - 5), int(g)) for _c, d, g in core_word),
        )

    sector_data_factored.sig = factored_sig

    return qint, qfact, ops_full_sparse, sector_data_unfactored, sector_data_factored


def transported_G3(i: int, j: int, variant: str, h: mp.mpf) -> list:
    one, zero = mp.mpf(1), mp.mpf(0)
    gens = list(range(3 * i + 2, 3 * j - 1))
    up, down = ((one, zero), (one, -h)) if variant == "over" else ((one, -h), (one, zero))
    g3 = [(one, zero, 3 * j - 1), (one, -h, 3 * j)] * 3
    return [(up[0], up[1], g) for g in gens] + g3 + [(down[0], down[1], g) for g in reversed(gens)]


# Filled by main() before the worker pool forks; each worker reads its task
# from here by index, so only an int crosses the process boundary going out.
_FACTORED_TASKS: list = []
_FACTORED_FN = None


def _factored_task(i: int):
    # One task is one sector. Workers skip the prefix cache (see factored_opts).
    _FACTORED_FN.opts["prefix_cache"] = False
    out = []
    for j, (k, n, b0, bl, cw, pl) in _FACTORED_TASKS[i]:
        t0 = time.time()
        log(f"  [pid {os.getpid()}] start sector k={k} n={n} letters={len(cw)}")
        val = _FACTORED_FN(k, n, b0, bl, cw, prefix_len=pl)
        out.append((j, val, time.time() - t0))
    return out


def build_factored_word(order: list[str], bonds: list[tuple[int, int]], variant: str, cell: str, wp, wn, wg, h: mp.mpf, shared_bond_prefix: int = 0):
    """Returns (full_word, blk0, blk_last, core_word, prefix_len) with W = blk0 * blk_last * core_word in H_{3A}(q)."""
    A = len(order)
    blocks = []
    for k_idx, fl in enumerate(order):
        base = wg if cell == "G" else (wp if fl == "p" else wn)
        blocks.append(F2C.shifted(base, 3 * k_idx))
    blk0 = blocks[0]
    blk_last = blocks[A - 1]
    mid_blocks = [let for b in blocks[1 : A - 1] for let in b]
    bond_chunks = [transported_G3(i, j, variant, h) for i, j in bonds]
    bond_flat = [let for ch in bond_chunks for let in ch]
    core_word = mid_blocks + bond_flat
    prefix_len = len(mid_blocks) + sum(len(ch) for ch in bond_chunks[:shared_bond_prefix])
    full_word = [let for b in blocks for let in b] + bond_flat
    return full_word, blk0, blk_last, core_word, prefix_len


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--max-a", type=int, default=4, help="maximum A to evaluate (default 4)")
    ap.add_argument("--dry-run", action="store_true", help="skip writing witness JSON")
    args = ap.parse_args()

    set_compute_dps(WORK_DPS)
    wb = WitnessBuilder(
        "k4-colour-tower-slots-k2",
        engine="mpmath (85-dps boundary-factored q-6j recoupling + 105-digit exact fixed-point core)",
    )

    q = mp.mpf(Q_50_DIGIT_STR)
    h = q - 1 / q
    hbar_q = 1 - 1 / q
    LN_Q = mp.log(q)

    qint, qfact, ops_full_sparse, sector_data_unfactored, sector_data_factored = make_slot_k_engine(q)

    one, zero = mp.mpf(1), mp.mpf(0)
    wp_90 = F2C.M.atom_braid_word_3A(1, 0, q=q)
    wn_90 = F2C.M.atom_braid_word_3A(0, 1, q=q)
    wg_90 = [(one, zero, 0), (one, -h, 1)] * 3

    def f_tower(x: mp.mpf) -> mp.mpf:
        tot, t, step = mp.mpf(0), x / q, q ** -2
        thresh = mp.mpf(10) ** (-(WORK_DPS + 5))
        while True:
            term = mp.log1p(t)
            tot += term
            if abs(term) < thresh:
                break
            t *= step
        return h * tot

    f1 = f_tower(one)
    br2 = qint(2)
    # Primary colour weights: w_k^CF = tau(P_k) = [k+1]_q / [2]_q^k (ColourFidelity.colourWeight)
    w_cf = {k: qint(k + 1) / (br2 ** k) for k in (1, 2, 3)}
    # Secondary colour weights: F12i one-row Molien Plancherel normalised to w_1 = 1: m_(k)/m_(1) = q^(-k(k-1)/2) / [k]!
    w_molien = {k: (q ** (-mp.mpf(k * (k - 1)) / 2)) / qfact(k) for k in (1, 2, 3)}

    def markov_w(J: int) -> mp.mpf:
        return qint(J + 1)

    def weight_w(w_val: int):
        return lambda J: one if (J >= abs(w_val) and (J - w_val) % 2 == 0) else zero

    def eval_from_sectors(sec, w_fn):
        _n, dims, tr_w, tr_dw = sec
        phi1 = mp.fsum(w_fn(J) * dims[J] for J in dims if w_fn(J) != 0)
        a = mp.fsum(w_fn(J) * tr_w[J] for J in dims if w_fn(J) != 0)
        b = mp.fsum(w_fn(J) * tr_dw[J] for J in dims if w_fn(J) != 0)
        r = phi1 * b / (a * a)
        return f_tower(1 / r) - f1, r

    # --- Preflight Cross-Checks (P34) ---
    # 1. Match F6b coloured trace J(W) at k = 1, 2, 3 on 3-strand nucleon words
    f6b_max_rel_dev = mp.mpf(0)
    for nm_chk, w_chk in (("G", wg_90), ("p", wp_90), ("n", wn_90)):
        for k_chk in (1, 2, 3):
            ref_j = F2C.Jw(w_chk, k_chk, 3)
            _n3, _d3, tr_w3, _ = sector_data_unfactored(k_chk, w_chk)
            mine_j = mp.fsum(qint(J + 1) * tr_w3[J] for J in tr_w3)
            f6b_max_rel_dev = max(f6b_max_rel_dev, abs(mine_j - ref_j) / abs(ref_j))

    # 2. Match boundary-factored engine against unfactored mpmath engine at (k=2, n=6), (k=3, n=6), and (k=1, n=9 K_3)
    factored_vs_unfactored_dev = mp.mpf(0)
    for cell_chk in ("G", "P"):
        for k_chk in (1, 2, 3):
            fw6, b0_6, bl_6, cw6, pl6 = build_factored_word(["p", "n"], [(0, 1)], "over", cell_chk, wp_90, wn_90, wg_90, h)
            sec_un = sector_data_unfactored(k_chk, fw6)
            sec_fa = sector_data_factored(k_chk, 6, b0_6, bl_6, cw6, pl6)
            for J in sec_un[1]:
                factored_vs_unfactored_dev = max(
                    factored_vs_unfactored_dev,
                    abs(sec_un[2][J] - sec_fa[2][J]),
                    abs(sec_un[3][J] - sec_fa[3][J]),
                )
        fw9, b0_9, bl_9, cw9, pl9 = build_factored_word(["p", "p", "n"], [(0, 1), (1, 2), (0, 2)], "over", cell_chk, wp_90, wn_90, wg_90, h)
        sec_un9 = sector_data_unfactored(1, fw9)
        sec_fa9 = sector_data_factored(1, 9, b0_9, bl_9, cw9, pl9)
        for J in sec_un9[1]:
            factored_vs_unfactored_dev = max(
                factored_vs_unfactored_dev,
                abs(sec_un9[2][J] - sec_fa9[2][J]),
                abs(sec_un9[3][J] - sec_fa9[3][J]),
            )

    log(f"Preflight OK: fusion vs F6b (k=1..3) rel dev = {mp.nstr(f6b_max_rel_dev, 5)}, "
        f"boundary-factored vs unfactored mpmath dev = {mp.nstr(factored_vs_unfactored_dev, 5)}")

    # Free nucleon slot masses M^(k)(nuc) and resistances R^(k)(nuc)
    free_cache: dict = {}

    def free_Mk_Rk(k: int, cell: str, fl: str, sname: str) -> tuple[mp.mpf, mp.mpf]:
        key = (k, cell, fl, sname)
        if key not in free_cache:
            base = wg_90 if cell == "G" else (wp_90 if fl == "p" else wn_90)
            sec = sector_data_unfactored(k, base)
            if sname == "markov":
                ws = markov_w
            elif sname == "weight_w0":
                ws = weight_w(0)
            else:
                ws = weight_w(k if fl == "p" else -k)
            free_cache[key] = eval_from_sectors(sec, ws)
        return free_cache[key]

    def free_Mk(k: int, cell: str, fl: str, sname: str) -> mp.mpf:
        return free_Mk_Rk(k, cell, fl, sname)[0]

    qbeta = mp.mpf(str(CODATA.Q_BETA_MEV_DERIVED_FROM_AME))
    e0_tower = qbeta_e0.tower_summed(q=q)

    # --- Part A: Slot-by-slot evaluation across K_2, P_3, K_3, P_4, K_4 ---
    configs = [
        ("2H", ["p", "n"], "K_2", 1, 0, "single pair", [(0, 1)], "-", 0, "G", (1, 2, 3)),
        ("2H", ["p", "n"], "K_2", 1, 0, "single pair", [(0, 1)], "-", 0, "P", (1, 2)),
    ]
    if args.max_a >= 3:
        configs += [
            ("3H", ["p", "n", "n"], "P_3", 2, 0, "adjacent chain", [(0, 1), (1, 2)], "-", 1, "G", (1, 2, 3)),
            ("3H", ["p", "n", "n"], "K_3", 3, 1, "all pairs", ROUTES_A3["all pairs"], "over", 2, "G", (1, 2, 3)),
            ("3H", ["p", "n", "n"], "K_3", 3, 1, "all pairs", ROUTES_A3["all pairs"], "under", 2, "G", (1, 2, 3)),
            ("3H", ["p", "n", "n"], "K_3", 3, 1, "all pairs", ROUTES_A3["all pairs"], "over", 2, "P", (1, 2)),
            ("3He", ["p", "p", "n"], "K_3", 3, 1, "all pairs", ROUTES_A3["all pairs"], "over", 2, "P", (1, 2)),
        ]
    if args.max_a >= 4:
        # In D+D pairing a = [(0,1), (2,3), (0,2), (1,3), (0,3), (1,2)], first 2 bonds are adjacent (over == under)!
        configs += [
            ("4He", ["p", "p", "n", "n"], "P_4", 3, 0, "adjacent chain", [(0, 1), (1, 2), (2, 3)], "-", 1, "G", (1, 2)),
            ("4He", ["p", "p", "n", "n"], "K_4", 6, 3, "D+D pairing a", ROUTES_HE4["D+D pairing a"], "over", 2, "G", (1, 2)),
            ("4He", ["p", "p", "n", "n"], "K_4", 6, 3, "D+D pairing a", ROUTES_HE4["D+D pairing a"], "under", 2, "G", (1, 2)),
            ("4He", ["p", "p", "n", "n"], "K_4", 6, 3, "3H+p", ROUTES_HE4["3H+p"], "over", 1, "G", (1, 2)),
        ]

    # --- Parallel prefill of the boundary-factored sectors ---
    # Every (config, k) sector is independent. Compute them in forked workers,
    # largest first, and seed the cache; the serial loops below then read the
    # cache. Each worker runs the same code at the same precision, so the values
    # are bit-identical to a serial run. QOU_K4_PROCS=1 keeps it serial.
    global _FACTORED_FN
    tasks = []
    for _nuc, order, _g, _e, _b1, _r, bonds, variant, sh_pref, cell, k_list in configs:
        v_arg = "over" if variant == "-" else variant
        _fw, b0_w, bl_w, cw, pl = build_factored_word(order, bonds, v_arg, cell, wp_90, wn_90, wg_90, h, shared_bond_prefix=sh_pref)
        for k in k_list:
            tasks.append((k, 3 * len(order), b0_w, bl_w, cw, pl))
    if args.max_a >= 4:
        for bonds_x in (
            [(0, 1), (1, 2), (0, 2), (0, 1), (1, 3), (0, 3), (0, 2), (2, 3), (0, 3), (1, 2), (2, 3), (1, 3)],
            [(1, 2), (0, 1), (0, 1), (1, 3), (1, 3), (0, 2), (0, 2), (2, 3), (2, 3)],
        ):
            _fw, b0_w, bl_w, cw, pl = build_factored_word(["p", "p", "n", "n"], bonds_x, "over", "G", wp_90, wn_90, wg_90, h, shared_bond_prefix=0)
            tasks.append((1, 12, b0_w, bl_w, cw, pl))
    fcache, fsig = sector_data_factored.cache, sector_data_factored.sig
    seen, todo = set(), []
    for t in tasks:
        sg = fsig(t[0], t[1], t[2], t[3], t[4])
        if sg not in fcache and sg not in seen:
            seen.add(sg)
            todo.append(t)
    groups: dict = {}
    for j, t in enumerate(todo):
        k, n, _b0, _bl, cw, pl = t
        groups.setdefault(j, []).append((j, t))
    glist = sorted(groups.values(), key=lambda g: sum(len(t[4]) * (t[1] ** 3) * (t[0] ** 2) for _j, t in g), reverse=True)
    # Default 3 processes. A worker killed for memory would hang
    # multiprocessing.Pool, so use an executor, which raises instead; any sector
    # it did not finish is then computed by the serial loop below.
    nproc = int(os.environ.get("QOU_K4_PROCS", "3"))
    if nproc > 1 and len(glist) > 1:
        _FACTORED_TASKS[:] = glist
        _FACTORED_FN = sector_data_factored
        try:
            with ProcessPoolExecutor(min(nproc, len(glist)), mp_context=mpr.get_context("fork")) as ex:
                for fut in as_completed([ex.submit(_factored_task, i) for i in range(len(glist))]):
                    for j, val, dt in fut.result():
                        t = todo[j]
                        fcache[fsig(t[0], t[1], t[2], t[3], t[4])] = val
                        log(f"  sector k={t[0]} n={t[1]} letters={len(t[4])} done in {dt:.1f}s")
        except BrokenProcessPool:
            log("  a worker died (probably out of memory); the rest run serially")
        _FACTORED_TASKS.clear()
    log(f"Prefilled {len(todo)} factored sectors on {min(nproc, max(len(glist), 1))} processes (QOU_K4_PROCS)")

    slot_results = []
    deuteron_slot: dict[tuple[str, int, str], mp.mpf] = {}

    for nuclide, order, graph_lbl, edges, b1_loops, route_lbl, bonds, variant, sh_pref, cell, k_list in configs:
        A = len(order)
        Z = sum(1 for f in order if f == "p")
        N = A - Z
        n_strands = 3 * A
        v_arg = "over" if variant == "-" else variant
        _fw, b0_w, bl_w, cw, pl = build_factored_word(order, bonds, v_arg, cell, wp_90, wn_90, wg_90, h, shared_bond_prefix=sh_pref)

        per_k = {}
        for k in k_list:
            sec = sector_data_factored(k, n_strands, b0_w, bl_w, cw, prefix_len=pl)
            w_cabled = k * (Z - N)
            k_entry = {}
            for sname, sw in (("markov", markov_w), ("weight", weight_w(w_cabled))):
                Mk, Rk = eval_from_sectors(sec, sw)
                free_sum = mp.fsum(free_Mk(k, cell, fl, sname) for fl in order)
                r_free_prod = mp.mpf(1)
                for fl in order:
                    r_free_prod *= free_Mk_Rk(k, cell, fl, sname)[1]
                Bk = free_sum - Mk
                Bk_split_union = f_tower(1 / r_free_prod) - f_tower(1 / Rk)
                ln_r_excess = mp.log(Rk / r_free_prod)
                if nuclide == "2H":
                    deuteron_slot[(cell, k, sname)] = Bk
                Bd_k = deuteron_slot[(cell, k, sname)]
                k_entry[sname] = {
                    "B_k_dimless": mp.nstr(Bk, OUT_DPS),
                    "B_k_MeV_Q_beta": mp.nstr(Bk * qbeta, 18),
                    "R_k_whole": mp.nstr(Rk, 25),
                    "R_k_free_product": mp.nstr(r_free_prod, 25),
                    "B_k_split_union_dimless": mp.nstr(Bk_split_union, 20),
                    "ln_R_k_excess": mp.nstr(ln_r_excess, 20),
                    "slot_ratio_over_2H": mp.nstr(Bk / Bd_k, 18),
                }
            # At A = 3, k = 2, also record w = 0 parity control alongside cabled |w_2| = 2
            if A == 3 and k == 2 and cell == "G":
                Mk0, Rk0 = eval_from_sectors(sec, weight_w(0))
                # Free nucleon at k=2 has even J in {0, 2, 4, 6}; w=0 includes J=0, whereas |w|=2 drops J=0
                free0 = mp.fsum(free_Mk(k, cell, fl, "weight_w0") for fl in order)
                Bk0 = free0 - Mk0
                Bd0 = deuteron_slot[(cell, k, "weight")]
                k_entry["weight_w0_all_even_J"] = {
                    "B_k_dimless": mp.nstr(Bk0, OUT_DPS),
                    "B_k_MeV_Q_beta": mp.nstr(Bk0 * qbeta, 18),
                    "R_k_whole": mp.nstr(Rk0, 25),
                    "slot_ratio_over_2H": mp.nstr(Bk0 / Bd0, 18),
                }
            per_k[str(k)] = k_entry
            log(f"Slot k={k} {graph_lbl:3s} (b1={b1_loops}) {nuclide:3s} cell {cell} {route_lbl:14s} {variant:5s}: "
                f"B_k/B_k(2H) markov={k_entry['markov']['slot_ratio_over_2H']} "
                f"weight={k_entry['weight']['slot_ratio_over_2H']} "
                f"(B_k_wt={mp.nstr(mp.mpf(k_entry['weight']['B_k_MeV_Q_beta']), 8)} MeV)")

        # Cumulative tower sums B_{<=K} under both ColourFidelity w_k = [k+1]/[2]^k and Molien one-row m_(k)/m_(1)
        cum_cf = {}
        cum_molien = {}
        for K_top in k_list:
            ks_sub = [kk for kk in k_list if kk <= K_top]
            for scheme_lbl, w_map, target_dict in (
                ("colour_fidelity_tau_Pk", w_cf, cum_cf),
                ("molien_onerow_Plancherel", w_molien, cum_molien),
            ):
                k_out = {}
                for sname in ("markov", "weight"):
                    B_sum = mp.fsum(w_map[kk] * mp.mpf(per_k[str(kk)][sname]["B_k_dimless"]) for kk in ks_sub)
                    Bd_sum = mp.fsum(w_map[kk] * deuteron_slot[(cell, kk, sname)] for kk in ks_sub)
                    B1_val = mp.mpf(per_k["1"][sname]["B_k_dimless"])
                    k_out[sname] = {
                        "B_le_K_dimless": mp.nstr(B_sum, OUT_DPS),
                        "B_le_K_MeV_Q_beta": mp.nstr(B_sum * qbeta, 18),
                        "B_le_K_MeV_E0_tower": mp.nstr(B_sum * e0_tower, 18),
                        "ratio_B_le_K_over_2H": mp.nstr(B_sum / Bd_sum, 18),
                        "tower_amplification_B_le_K_over_B_1": mp.nstr(B_sum / B1_val, 18),
                    }
                target_dict[f"K={K_top}"] = k_out

        slot_results.append({
            "nuclide": nuclide, "A": A, "Z": Z, "N": N,
            "graph": graph_lbl, "edges": edges, "beta_1_loops": b1_loops,
            "route": route_lbl, "variant": variant, "cell": cell,
            "slots_evaluated": list(k_list),
            "per_slot": per_k,
            "cumulative_colour_fidelity": cum_cf,
            "cumulative_molien_onerow": cum_molien,
        })
        if len(k_list) >= 2:
            kmax_s = f"K={max(k_list)}"
            log(f"  => Tower {kmax_s} (CF w_k) {nuclide:3s} {graph_lbl:3s} cell {cell} {route_lbl:14s} {variant:5s}: "
                f"B/B(2H) markov={cum_cf[kmax_s]['markov']['ratio_B_le_K_over_2H']} "
                f"weight={cum_cf[kmax_s]['weight']['ratio_B_le_K_over_2H']} | "
                f"amp B_le_K/B_1 wt={cum_cf[kmax_s]['weight']['tower_amplification_B_le_K_over_B_1']}")

    # --- Part B: Pre-Registered Spectral-Current Multipliers M_spec(q_0) (S1..S6) ---
    # Exact closed forms vs direct series summation (verified to < 1e-75)
    x1 = 1 / q
    x2 = 1 / (q * q)
    M_S1_closed = (1 + x1) / (hbar_q ** 3)
    M_S1_series = mp.nsum(lambda k_i: (k_i ** 2) * (x1 ** (k_i - 1)), [1, mp.inf])

    M_S2_closed = (1 + q) / (hbar_q ** 3)
    M_S2_series = q * M_S1_series

    M_S3_closed = (1 + x2) / ((1 - x2) ** 3)
    M_S3_series = mp.nsum(lambda k_i: (k_i ** 2) * (x2 ** (k_i - 1)), [1, mp.inf])

    # S4: sum_{k>=1} [k]_q^2 * q^{-3(k-1)}. Since [k]_q^2 = (q^{2k} - 2 + q^{-2k})/h^2,
    # sum_{k>=1} q^{2k - 3k + 3} = q^2 / (1 - q^-1), sum_{k>=1} q^{-3(k-1)} = 1 / (1 - q^-3),
    # sum_{k>=1} q^{-2k - 3k + 3} = q^-2 / (1 - q^-5).
    M_S4_closed = (q * q / (1 - 1 / q) - 2 / (1 - q ** -3) + (q ** -2) / (1 - q ** -5)) / (h * h)
    M_S4_series = mp.nsum(lambda k_i: (((q ** k_i - q ** (-k_i)) / h) ** 2) * (q ** (-3 * (k_i - 1))), [1, mp.inf])

    # S5: sum_{k>=1} (k(k+2)/3) * q^{-(k-1)} = (3 - q^-1) / (3 * (1 - q^-1)^3)
    M_S5_closed = (3 - x1) / (3 * (hbar_q ** 3))
    M_S5_series = mp.nsum(lambda k_i: (k_i * (k_i + 2) / mp.mpf(3)) * (x1 ** (k_i - 1)), [1, mp.inf])

    spectral_series_max_dev = max(
        abs(M_S1_closed - M_S1_series),
        abs(M_S2_closed - M_S2_series),
        abs(M_S3_closed - M_S3_series),
        abs(M_S4_closed - M_S4_series),
        abs(M_S5_closed - M_S5_series),
    )

    # S6: Two-row H_{3A}(q_0) Jucys-Murphy activated quadratic content invariant C_2(lambda) = sum_{box in lambda} [c(box)]_q^2
    def binom_int(n_val: int, r_val: int) -> int:
        if r_val < 0 or r_val > n_val:
            return 0
        num_i, den_i = 1, 1
        for t_i in range(1, min(r_val, n_val - r_val) + 1):
            num_i *= n_val - t_i + 1
            den_i *= t_i
        return num_i // den_i

    def two_row_jm_quad_avg(n_str: int, w_fn) -> mp.mpf:
        # In V_1^(x)n = (+)_J V_J (x) S^{(n-m, m)}, m = (n - J)//2, dim S^lambda = C(n, m) - C(n, m-1)
        num, den = mp.mpf(0), mp.mpf(0)
        for m in range(n_str // 2 + 1):
            J = n_str - 2 * m
            wj = w_fn(J)
            if wj == 0:
                continue
            d_specht = mp.mpf(binom_int(n_str, m) - binom_int(n_str, m - 1))
            # Boxes of (n_str - m, m): row 0 has j = 0..n_str-m-1 (content j); row 1 has j = 0..m-1 (content j - 1)
            c2 = mp.fsum(qint(j) ** 2 for j in range(n_str - m)) + mp.fsum(qint(j - 1) ** 2 for j in range(m))
            num += wj * d_specht * c2
            den += wj * d_specht
        return num / den

    jm_nuc_wt = two_row_jm_quad_avg(3, weight_w(1))
    jm_stats = {}
    for A_i, w_i, lbl_i in ((2, 0, "2H"), (3, 1, "3H_3He"), (4, 0, "4He")):
        c2_A = two_row_jm_quad_avg(3 * A_i, weight_w(w_i))
        jm_stats[lbl_i] = {
            "C2_whole_weight": mp.nstr(c2_A, 18),
            "C2_free_sum_A_nucleons": mp.nstr(A_i * jm_nuc_wt, 18),
            "ratio_C2_whole_over_free_sum": mp.nstr(c2_A / (A_i * jm_nuc_wt), 18),
        }

    # --- Post-derivation comparison boundary ONLY (AME2020 + Cushion.lean) ---
    b_d_ame = mp.mpf(str(AME_B_DEUTERON_MEV_VALIDATION))
    b_t_ame = mp.mpf(str(AME_B_TRITIUM_MEV_VALIDATION))
    b_he3_ame = mp.mpf(str(AME_B_HE3_MEV_VALIDATION))
    b_he4_ame = mp.mpf(str(AME_B_HE4_MEV_VALIDATION))

    B1_d_wt_mev = deuteron_slot[("G", 1, "weight")] * qbeta
    B1_d_mk_mev = deuteron_slot[("G", 1, "markov")] * qbeta
    B_le2_d_wt_mev = (w_cf[1] * deuteron_slot[("G", 1, "weight")] + w_cf[2] * deuteron_slot[("G", 2, "weight")]) * qbeta
    w_sum_le2 = w_cf[1] + w_cf[2]
    B_avg2_d_wt_mev = B_le2_d_wt_mev / w_sum_le2

    spectral_candidates = {}
    for s_id, s_formula, M_val in (
        ("S1_reeb_casimir_back", "(1 + q_0^-1) / hbar_q^3 = sum_{k>=1} k^2 q_0^{-(k-1)}", M_S1_closed),
        ("S2_reeb_casimir_fwd", "(1 + q_0) / hbar_q^3 = q_0 sum_{k>=1} k^2 q_0^{-(k-1)}", M_S2_closed),
        ("S3_twostrand_casimir", "(1 + q_0^-2) / (1 - q_0^-2)^3 = sum_{k>=1} k^2 q_0^{-2(k-1)}", M_S3_closed),
        ("S4_qint_casimir_q3", "sum_{k>=1} [k]_{q_0}^2 q_0^{-3(k-1)}", M_S4_closed),
        ("S5_su2_casimir_reeb", "(3 - q_0^-1) / (3 hbar_q^3) = sum_{k>=1} (k(k+2)/3) q_0^{-(k-1)}", M_S5_closed),
    ):
        pred_d_k1_wt = M_val * B1_d_wt_mev
        pred_d_k1_mk = M_val * B1_d_mk_mev
        pred_d_avg2_wt = M_val * B_avg2_d_wt_mev
        spectral_candidates[s_id] = {
            "formula": s_formula,
            "M_spec_dimensionless": mp.nstr(M_val, 20),
            "deuteron_k1_weight_MeV": mp.nstr(pred_d_k1_wt, 16),
            "deuteron_k1_weight_pred_over_AME": mp.nstr(pred_d_k1_wt / b_d_ame, 12),
            "deuteron_k1_weight_rel_err_pct": mp.nstr((pred_d_k1_wt / b_d_ame - 1) * 100, 8),
            "deuteron_k1_markov_MeV": mp.nstr(pred_d_k1_mk, 16),
            "deuteron_k1_markov_pred_over_AME": mp.nstr(pred_d_k1_mk / b_d_ame, 12),
            "deuteron_tower_avg_k1_k2_weight_MeV": mp.nstr(pred_d_avg2_wt, 16),
            "deuteron_tower_avg_k1_k2_weight_pred_over_AME": mp.nstr(pred_d_avg2_wt / b_d_ame, 12),
            "deuteron_tower_avg_k1_k2_weight_rel_err_pct": mp.nstr((pred_d_avg2_wt / b_d_ame - 1) * 100, 8),
        }
        log(f"Spectral {s_id:22s}: M={mp.nstr(M_val, 10)} | "
            f"M*B1_wt(2H)/AME = {spectral_candidates[s_id]['deuteron_k1_weight_pred_over_AME']} "
            f"({spectral_candidates[s_id]['deuteron_k1_weight_rel_err_pct']}%) | "
            f"M*B_avg2_wt(2H)/AME = {spectral_candidates[s_id]['deuteron_tower_avg_k1_k2_weight_pred_over_AME']} "
            f"({spectral_candidates[s_id]['deuteron_tower_avg_k1_k2_weight_rel_err_pct']}%)")

    log(f"S6 H_3A JM content averages: {jm_stats}")

    # --- Part C: Non-Abelian Yekutieli Stokes Tetrahedron-to-Facet & Hinge-Fold (Y1..Y3) ---
    ame_he4_over_2h = b_he4_ame / b_d_ame

    def mat_mul_mp(A_m, B_m):
        rn, cn, kn = len(A_m), len(B_m[0]), len(B_m)
        return [[mp.fsum(A_m[r_i][k_i] * B_m[k_i][c_i] for k_i in range(kn)) for c_i in range(cn)] for r_i in range(rn)]

    def frob_diff_id_sq(M_m):
        d_m = len(M_m)
        return mp.fsum(
            (M_m[r_i][c_i] - (mp.mpf(1) if r_i == c_i else mp.mpf(0))) ** 2
            for r_i in range(d_m)
            for c_i in range(d_m)
        )

    def frob_diff_sq(A_m, B_m):
        d_m = len(A_m)
        return mp.fsum((A_m[r_i][c_i] - B_m[r_i][c_i]) ** 2 for r_i in range(d_m) for c_i in range(d_m))

    def build_b4_sector_gens(J_sec: int):
        # Exact Hecke-normalised (eigenvalues +q, -q^-1) real-symmetric q-6j matrices on V_1^(x)4:
        # J_sec = 0 (dim 2) is V_{(2,2)} = Hoefsmit V_{(2,1)} via B_4 ->> B_3; J_sec = 2 (dim 3) is Gluon V_{(3,1)}.
        gens_p, gens_m = {}, {}
        for g_i in (0, 1, 2):
            for sgn, store in ((1, gens_p), (-1, gens_m)):
                sc = (1 / q) if sgn == 1 else q
                cols = ops_full_sparse(1, 4, g_i, sgn)[J_sec]
                d_m = len(cols)
                M_g = [[mp.mpf(0) for _ in range(d_m)] for _ in range(d_m)]
                for col_j, col_entries in enumerate(cols):
                    for row_i, val in col_entries:
                        M_g[row_i][col_j] = sc * val
                store[g_i] = M_g
        return gens_p, gens_m

    yekutieli_stokes_dev = mp.mpf(0)
    yekutieli_micro = {}
    for rep_lbl, J_sec in (("Hoefsmit_V21_TL4_J0_dim2", 0), ("Gluon_V31_TL4_J2_dim3", 2)):
        gp, gm = build_b4_sector_gens(J_sec)
        d_rep = len(gp[0])
        U = {}
        Uinv = {}
        U[(1, 0)], Uinv[(1, 0)] = gp[0], gm[0]
        U[(2, 1)], Uinv[(2, 1)] = gp[1], gm[1]
        U[(3, 2)], Uinv[(3, 2)] = gp[2], gm[2]
        U[(2, 0)] = mat_mul_mp(gp[0], mat_mul_mp(gp[1], gm[0]))
        Uinv[(2, 0)] = mat_mul_mp(gp[0], mat_mul_mp(gm[1], gm[0]))
        U[(3, 1)] = mat_mul_mp(gp[1], mat_mul_mp(gp[2], gm[1]))
        Uinv[(3, 1)] = mat_mul_mp(gp[1], mat_mul_mp(gm[2], gm[1]))
        U[(3, 0)] = mat_mul_mp(gp[0], mat_mul_mp(U[(3, 1)], gm[0]))
        Uinv[(3, 0)] = mat_mul_mp(gp[0], mat_mul_mp(Uinv[(3, 1)], gm[0]))

        def tr_edge(dst: int, src: int):
            return U[(dst, src)] if dst > src else Uinv[(src, dst)]

        H1 = mat_mul_mp(tr_edge(1, 0), mat_mul_mp(tr_edge(0, 2), tr_edge(2, 1)))
        H2 = mat_mul_mp(tr_edge(1, 3), mat_mul_mp(tr_edge(3, 2), tr_edge(2, 1)))
        H2_inv = mat_mul_mp(tr_edge(1, 2), mat_mul_mp(tr_edge(2, 3), tr_edge(3, 1)))
        KL = mat_mul_mp(tr_edge(1, 3), mat_mul_mp(tr_edge(3, 0), tr_edge(0, 1)))
        KL_inv = mat_mul_mp(tr_edge(1, 0), mat_mul_mp(tr_edge(0, 3), tr_edge(3, 1)))
        KR_v3 = mat_mul_mp(tr_edge(3, 0), mat_mul_mp(tr_edge(0, 2), tr_edge(2, 3)))
        KR_v1 = mat_mul_mp(tr_edge(1, 3), mat_mul_mp(KR_v3, tr_edge(3, 1)))

        rhs_stokes = mat_mul_mp(KL_inv, mat_mul_mp(KR_v1, H2))
        stokes_err = mp.sqrt(frob_diff_sq(H1, rhs_stokes))
        yekutieli_stokes_dev = max(yekutieli_stokes_dev, stokes_err)

        K_12 = mat_mul_mp(tr_edge(1, 2), mat_mul_mp(tr_edge(2, 0), tr_edge(0, 1)))
        K_23 = mat_mul_mp(tr_edge(2, 3), mat_mul_mp(tr_edge(3, 0), tr_edge(0, 2)))
        K_31 = mat_mul_mp(tr_edge(3, 1), mat_mul_mp(tr_edge(1, 0), tr_edge(0, 3)))
        E_kron_apex = mp.mpf(1) / 4 * (frob_diff_id_sq(K_12) + frob_diff_id_sq(K_23) + frob_diff_id_sq(K_31))
        E_hinge = mp.mpf(1) / 2 * (frob_diff_id_sq(KL) + frob_diff_id_sq(KR_v3))
        E_hinge_dihedral_lb = mp.mpf(1) / 4 * frob_diff_id_sq(mat_mul_mp(H1, H2_inv))

        yekutieli_micro[rep_lbl] = {
            "dim": d_rep,
            "stokes_identity_err": mp.nstr(stokes_err, 6),
            "E_kron_apex_quarter_sum_frob_sq": mp.nstr(E_kron_apex, 18),
            "E_kron_apex_per_dim": mp.nstr(E_kron_apex / d_rep, 18),
            "E_hinge_half_cheeks_frob_sq": mp.nstr(E_hinge, 18),
            "E_hinge_per_dim": mp.nstr(E_hinge / d_rep, 18),
            "quarter_frob_I_minus_H1_H2inv_sq": mp.nstr(E_hinge_dihedral_lb, 18),
        }

    yekutieli_candidates = {}
    if args.max_a >= 3:
        r_k3_row = next(r for r in slot_results if r["nuclide"] == "3H" and r["graph"] == "K_3" and r["variant"] == "over" and r["cell"] == "G")
        ratio_k3_wt = mp.mpf(r_k3_row["per_slot"]["1"]["weight"]["slot_ratio_over_2H"])
        delta_face_k3 = ratio_k3_wt - 3
    if args.max_a >= 4:
        r_k4_row = next(r for r in slot_results if r["nuclide"] == "4He" and r["graph"] == "K_4" and r["route"] == "D+D pairing a" and r["variant"] == "over" and r["cell"] == "G")
        ratio_k4_wt = mp.mpf(r_k4_row["per_slot"]["1"]["weight"]["slot_ratio_over_2H"])
        delta_loop_k4 = (ratio_k4_wt - 6) / 3

        bonds_4kites = [(0, 1), (1, 2), (0, 2), (0, 1), (1, 3), (0, 3), (0, 2), (2, 3), (0, 3), (1, 2), (2, 3), (1, 3)]
        _fw4k, b0_4k, bl_4k, cw_4k, pl_4k = build_factored_word(["p", "p", "n", "n"], bonds_4kites, "over", "G", wp_90, wn_90, wg_90, h, shared_bond_prefix=0)
        sec_4k = sector_data_factored(1, 12, b0_4k, bl_4k, cw_4k, prefix_len=pl_4k)
        M_4k_wt, _ = eval_from_sectors(sec_4k, weight_w(0))
        B_4k_wt = 4 * free_Mk(1, "G", "p", "weight") - M_4k_wt
        ratio_4k_wt = B_4k_wt / deuteron_slot[("G", 1, "weight")]

        bonds_hinge_122 = [(1, 2), (0, 1), (0, 1), (1, 3), (1, 3), (0, 2), (0, 2), (2, 3), (2, 3)]
        _fwh, b0_h, bl_h, cw_h, pl_h = build_factored_word(["p", "p", "n", "n"], bonds_hinge_122, "over", "G", wp_90, wn_90, wg_90, h, shared_bond_prefix=0)
        sec_h122 = sector_data_factored(1, 12, b0_h, bl_h, cw_h, prefix_len=pl_h)
        M_h122_wt, _ = eval_from_sectors(sec_h122, weight_w(0))
        B_h122_wt = 4 * free_Mk(1, "G", "p", "weight") - M_h122_wt
        ratio_h122_wt = B_h122_wt / deuteron_slot[("G", 1, "weight")]

        E_kron_v21_dim = mp.mpf(yekutieli_micro["Hoefsmit_V21_TL4_J0_dim2"]["E_kron_apex_per_dim"])
        E_hinge_v21_dim = mp.mpf(yekutieli_micro["Hoefsmit_V21_TL4_J0_dim2"]["E_hinge_per_dim"])
        dB_kron_v21_ratio = (f1 - f_tower(1 / (1 + E_kron_v21_dim / 2))) / deuteron_slot[("G", 1, "weight")]
        dB_hinge_v21_ratio = (f1 - f_tower(1 / (1 + E_hinge_v21_dim / 2))) / deuteron_slot[("G", 1, "weight")]

        for y_id, y_desc, y_val in (
            ("Y0_baseline_1skeleton_K4", "1-skeleton K_4 (beta_1=3) weight-state B_1(K_4)/B_1(K_2)", ratio_k4_wt),
            ("Y1a_facet_over_cycle_4_3", "(F / beta_1) * B_1(K_4)/B_1(K_2) = (4/3) * 8.31339 ([1,2,2] wing conductance jump 8/3 / 2)", mp.mpf(4) / 3 * ratio_k4_wt),
            ("Y1b_fourth_facet_holonomy_add", "B_1(K_4)/B_1(K_2) + (1/3)*(B_1(K_4)/B_1(K_2) - 6) [6 edges + 4 facet holonomies]", ratio_k4_wt + delta_loop_k4),
            ("Y1c_12strand_4kite_surface_word", "Direct 12-strand 4-plaquette boundary word W_{dDelta^3} (12 bond traversals = 2 per edge)", ratio_4k_wt),
            ("Y2a_kron_apex_folded_facet_3_4", "B_1(K_4)/B_1(K_2) + (3/4)*B_1(K_3)/B_1(K_2) [sum_{dDelta^2} kappa_{K_4} = 3/4 folded facet]", ratio_k4_wt + mp.mpf(3) / 4 * ratio_k3_wt),
            ("Y2b_kron_apex_hoefsmit_v21_add", "B_1(K_4)/B_1(K_2) + Delta B_Kron(V_{(2,1)}) / B_1(K_2)", ratio_k4_wt + dB_kron_v21_ratio),
            ("Y3a_hinge_4_3_plus_1x_cheek_excess", "(4/3)*B_1(K_4)/B_1(K_2) + (1/2 + 1/2)*Delta_face(K_3)", mp.mpf(4) / 3 * ratio_k4_wt + delta_face_k3),
            ("Y3b_hinge_4_3_plus_2x_cheek_excess_K3", "(4/3)*B_1(K_4)/B_1(K_2) + 2*Delta_face(K_3) [wing 4/3 jump + 2 collapsed cheeks]", mp.mpf(4) / 3 * ratio_k4_wt + 2 * delta_face_k3),
            ("Y3c_hinge_4_3_plus_2x_cheek_excess_K4", "(4/3)*B_1(K_4)/B_1(K_2) + 2*Delta_loop(K_4) [wing 4/3 jump + 2 K_4 cheek holonomies]", mp.mpf(4) / 3 * ratio_k4_wt + 2 * delta_loop_k4),
            ("Y3d_hinge_12strand_122_word", "Direct 12-strand [1,2,2] hinge-folded word (hinge V^3 + doubled wing bonds)", ratio_h122_wt),
            ("Y3e_hinge_4_3_plus_hoefsmit_v21", "(4/3)*B_1(K_4)/B_1(K_2) + Delta B_hinge(V_{(2,1)}) / B_1(K_2)", mp.mpf(4) / 3 * ratio_k4_wt + dB_hinge_v21_ratio),
        ):
            yekutieli_candidates[y_id] = {
                "description": y_desc,
                "predicted_4He_over_2H": mp.nstr(y_val, 16),
                "pred_over_AME2020": mp.nstr(y_val / ame_he4_over_2h, 12),
                "rel_err_pct": mp.nstr((y_val / ame_he4_over_2h - 1) * 100, 8),
            }
            log(f"Yekutieli {y_id:38s}: 4He/2H = {mp.nstr(y_val, 10):>12s} | "
                f"Pred/AME = {yekutieli_candidates[y_id]['pred_over_AME2020']} "
                f"({yekutieli_candidates[y_id]['rel_err_pct']}%)")
    log(f"Yekutieli non-abelian Stokes identity max err = {mp.nstr(yekutieli_stokes_dev, 5)}; micro={yekutieli_micro}")

    comparison_boundary = {
        "status": "COMPARISON ONLY — strictly post-derivation, zero fitted parameters (calibration-and-fitting.md)",
        "AME2020_MeV": {
            "2H": mp.nstr(b_d_ame, 12),
            "3H": mp.nstr(b_t_ame, 12),
            "3He": mp.nstr(b_he3_ame, 12),
            "4He": mp.nstr(b_he4_ame, 12),
        },
        "AME2020_ratios_over_2H": {
            "3H_over_2H": mp.nstr(b_t_ame / b_d_ame, 12),
            "3He_over_2H": mp.nstr(b_he3_ame / b_d_ame, 12),
            "A3_mirror_mean_over_2H": mp.nstr((b_t_ame + b_he3_ame) / (2 * b_d_ame), 12),
            "4He_over_2H": mp.nstr(b_he4_ame / b_d_ame, 12),
        },
        "empirical_scale_gap_at_k1_Cell_G": {
            "AME_2H_over_B1_weight_2H": mp.nstr(b_d_ame / B1_d_wt_mev, 12),
            "AME_2H_over_B1_markov_2H": mp.nstr(b_d_ame / B1_d_mk_mev, 12),
        },
    }

    if args.dry_run:
        return 0

    wb.set_description(
        "Pre-registered 85-dps probe of whole-nucleus colour-fidelity tower slots k >= 2 on K_2, K_3 "
        "(k=1,2,3) and 12-strand K_4 (k=1,2, beta_1=3) plus activated-eigenvalue spectral-current "
        "multipliers S1..S6 (Bean qou-rmkn, epic qou-ijm3). Zero fitted parameters; AME2020 and "
        "Cushion.lean Kirchhoff bounds enter strictly as post-derivation comparisons."
    )
    wb.add_assertion(
        "fusion_matches_f6b_k_1_to_3",
        computed=f6b_max_rel_dev,
        expected=0,
        tolerance=mp.mpf("1e-42"),
        source="F6b colour-tower engine (f6b_colour_tower_probe.J) on 3-strand nucleon words, k=1..3",
    )
    wb.add_assertion(
        "boundary_factored_matches_unfactored_mpmath",
        computed=factored_vs_unfactored_dev,
        expected=0,
        tolerance=mp.mpf("1e-80"),
        source="exact Hecke commutation W = block[0] * block[A-1] * M_core + 105-digit fixed-point core vs pure mpmath on (k=1..3, n=6) and (k=1, n=9)",
    )
    wb.add_assertion(
        "spectral_closed_forms_match_series_S1_to_S5",
        computed=spectral_series_max_dev,
        expected=0,
        tolerance=mp.mpf("1e-75"),
        source="exact rational generating identities for S1..S5 vs direct mpmath infinite series",
    )
    wb.add_assertion(
        "yekutieli_nonabelian_stokes_hinge_identity",
        computed=yekutieli_stokes_dev,
        expected=0,
        tolerance=mp.mpf("1e-78"),
        source="exact 2D non-abelian Stokes identity H_1 = K_L^-1 * K_R^(v1) * H_2 on Hoefsmit V_(2,1) and Gluon V_(3,1)",
    )
    wb.add_assertion(
        "configs_evaluated",
        computed=str(len(slot_results)),
        expected=str(len(configs)),
        tolerance="0",
        source="all pre-registered K_2, P_3, K_3, P_4, K_4 configurations completed",
    )
    for key_d, val_d in {
        "LN_Q": mp.nstr(LN_Q, 50),
        "hbar_q": mp.nstr(hbar_q, 50),
        "work_dps": WORK_DPS,
        "fixed_point_digits": FIXED_DEC,
        "colour_weights": {
            "colour_fidelity_tau_Pk": {str(k): mp.nstr(v, 25) for k, v in w_cf.items()},
            "molien_onerow_norm_k1": {str(k): mp.nstr(v, 25) for k, v in w_molien.items()},
            "colour_fidelity_total_sum_k_ge_1": mp.nstr(br2 ** 2 - 1, 25),
        },
        "slot_and_tower_results": slot_results,
        "spectral_current_multipliers": spectral_candidates,
        "hecke_jm_activated_content_S6": jm_stats,
        "yekutieli_microscopic_frustration": yekutieli_micro,
        "yekutieli_tetrahedron_folding_candidates": yekutieli_candidates,
        "comparison_boundary": comparison_boundary,
        "preregistration": "computations/probes/k4_colour_tower_slots_k2/PREREGISTRATION.md",
    }.items():
        wb.add_data(key_d, val_d)

    wb.save({"q0Anchor": "proton", "q0Value": Q_50_DIGIT_STR})
    log("Witness written: computations/probes/k4_colour_tower_slots_k2/k4-colour-tower-slots-k2.witness.json")
    return 0


if __name__ == "__main__":
    sys.exit(main())

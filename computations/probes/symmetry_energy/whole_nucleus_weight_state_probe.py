#!/usr/bin/env python3
"""
whole_nucleus_weight_state_probe.py -- does a T dependence survive outside cluster
decomposition, and does non-abelian SU_q(2) loop rerouting on K_3 / K_4 overcome the
classical Kirchhoff concavity ceiling D(4) <= 3 D(2)?

Whole-nucleus gamma-gamma words at A <= 4 (up to 12 strands for 4He), fundamental slot k = 1.
Tracks Front F7 (PR #10804) and Child Bean D (qou-94jv, parent epic qou-ijm3).

WHAT IS COMPUTED (no fitted constant)
-------------------------------------
1. Chain topology P_A (beta_1 = 0, A - 1 adjacent bonds):
   W_A = nucleus_word(order, cell) from f2c_gg_bond_links_probe: nucleons at strands 3j..3j+2,
   bond V^3 = (sigma_s sigma_{s+1}^-1)^3 on strands 3j-1..3j+1 (3A strands), all isobars Z = 0..A
   for A in {2, 3, 4}.
2. Complete-graph topology K_A (binom(A, 2) all-pairs bonds, beta_1(K_2) = 0, beta_1(K_3) = 1
   skein loop, beta_1(K_4) = 3 independent skein loops on 12-strand 4He):
   Reuses the pre-registered strand-transported gamma-gamma bond builder of
   he4_gg_all_pairs_probe.py / he4_all_pairs_formation_probe.py: non-adjacent pair (i, j) uses
   T_{ij} V_{3j-1}^3 T_{ij}^-1 (variants over / under), across all 4 pre-registered K_4 formation
   routes (D+D pairing a, D+D pairing b, 3H+p, 3He+n) for 4He (Z=2, N=2) and K_3 all-pairs for
   3H (Z=1, N=2) and 3He (Z=2, N=1).

At slot k = 1, V_1^{(x)n} = (+)_J V_J (x) M_J (doubled spin J = n - 2m), and the coloured trace is
Sum_J w_J tr_{M_J}(.):

  Markov state       w_J = [J+1]_q                  (production; control)
  weight-space state w_J = 1 if J >= |w| and J = w (mod 2), else 0, with w = Z - N

The weight-space state is the trace over the T_z = w/2 weight space: each V_J holds weight w
once when J >= |w| and J = w mod 2 (IsospinWeightMultiplicity.sum_twoRowDim).

NAMED CHOICE (owner card): strand weight u = +1, d = -1, so a proton (uud) has w = +1, a
neutron (udd) w = -1, and the nucleus w = #u - #d = Z - N.

  R^_1(W) = phi(1) J(W^dag W) / J(W)^2   (the production normalisation, state phi)
  M_1(W)  = tau(P_1) [f(1/R^_1) - f(1)]  (slot-1 term of the scored form S)
  B_1     = Sum_i M_1(nucleon_i) - M_1(W_A)

ARITHMETIC & EXACTNESS
----------------------
Pure 90-dps mpmath quantum 6j recoupling on the multiplicity spaces M_J (max dim 297 at n = 12),
with LN_Q = mp.log(q) (zero float64). Because every slot-1 recoupling matrix rho(sigma_g^{+-1}) on
M_J is real symmetric at real q and X.dag(W) = reversed(W), rho(W^dag) = rho(W)^T holds as an
exact matrix identity, so tr_{M_J}(rho(W^dag W)) = ||rho(W)|_{M_J}||_F^2; both this identity and
the Schur-Weyl equivalence with two-row Hecke characters chi^{(n-m,m)} (pyhecke_native) are
verified to < 1e-80 as witness assertions.

AME2020 values and Cushion.lean Kirchhoff ceilings (one-port D(3)/D(2) <= 2, D(4)/D(2) <= 3;
two-port D_B(3)/D_B(2) <= 3/2, D_B(4)/D_B(2) <= 2) enter strictly as post-derivation comparisons.
"""
from __future__ import annotations

import argparse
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

WORK_DPS = 90
ARB_DPS = WORK_DPS + 35
_saved_argv = sys.argv[:]
sys.argv = sys.argv[:1]
import f2c_gg_bond_links_probe as F2C  # noqa: E402
sys.argv = _saved_argv
from _precision import set_compute_dps  # noqa: E402
set_compute_dps(WORK_DPS)
import codata_2022_source as CODATA  # noqa: E402
from codata_constants import (  # noqa: E402  (comparison only)
    AME_B_DEUTERON_MEV_VALIDATION,
    AME_B_HE3_MEV_VALIDATION,
    AME_B_HE4_MEV_VALIDATION,
    AME_B_TRITIUM_MEV_VALIDATION,
)
from he4_all_pairs_formation_probe import ROUTES_A3, ROUTES_HE4  # noqa: E402
from q_parameter import Q_50_DIGIT_STR  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

X = F2C.X
ISOBARS = {2: (0, 1, 2), 3: (0, 1, 2, 3), 4: (0, 1, 2, 3, 4)}
T0 = time.time()


def log(msg: str) -> None:
    print(f"[{time.time() - T0:7.1f}s] {msg}", flush=True)


def make_slot1_engine(q: mp.mpf):
    """90-dps quantum-6j recoupling engine at fundamental slot k = 1.

    Uses certified python-flint arb ball arithmetic at ARB_DPS = 125 with
    rigorous enclosure checks (rad < 10^-(WORK_DPS + 5)) and automatic
    pure-mpmath fallback, preserving 90-dps exactness while accelerating
    n = 12 (max dim 297) recoupling by >10x.
    """
    set_compute_dps(WORK_DPS)
    flint.ctx.dps = ARB_DPS
    h = q - 1 / q

    @lru_cache(maxsize=None)
    def qint(m: int) -> mp.mpf:
        return (q ** m - q ** (-m)) / h

    @lru_cache(maxsize=None)
    def qfact(m: int) -> mp.mpf:
        out = mp.mpf(1)
        for i in range(1, m + 1):
            out *= qint(i)
        return out

    def _tri(a: int, b: int, c: int) -> bool:
        return (a + b + c) % 2 == 0 and abs(a - b) <= c <= a + b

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

    def lam1(c: int, sign: int) -> mp.mpf:
        v = q ** (mp.mpf(c * (c + 2)) / 4)
        if ((2 - c) // 2) % 2:
            v = -v
        return v if sign == 1 else 1 / v

    @lru_cache(maxsize=None)
    def paths1(n: int):
        ps = [(1,)]
        for _ in range(n - 1):
            ps = [p + (j,) for p in ps for j in range(abs(p[-1] - 1), p[-1] + 2, 2)]
        out: dict[int, list] = {}
        for p in ps:
            out.setdefault(p[-1], []).append(p)
        return out

    @lru_cache(maxsize=None)
    def ops1_sparse(n: int, g: int, sign: int):
        """2-sparse column representation of rho(sigma_g^sign) on each M_J."""
        with mp.workdps(ARB_DPS):
            qh = mp.mpf(mp.nstr(q, WORK_DPS + 10)) if mp.mp.dps > WORK_DPS else q
            # Evaluate 6j recoupling coefficients at full ARB_DPS so arb balls have ~125 digits.
            hh = qh - 1 / qh

            @lru_cache(maxsize=None)
            def _qi(m: int) -> mp.mpf:
                return (qh ** m - qh ** (-m)) / hh

            @lru_cache(maxsize=None)
            def _qf(m: int) -> mp.mpf:
                acc = mp.mpf(1)
                for ii in range(1, m + 1):
                    acc *= _qi(ii)
                return acc

            def _dl(a: int, b: int, c: int) -> mp.mpf:
                return mp.sqrt(
                    _qf((a + b - c) // 2)
                    * _qf((a - b + c) // 2)
                    * _qf((-a + b + c) // 2)
                    / _qf((a + b + c) // 2 + 1)
                )

            @lru_cache(maxsize=None)
            def _sj(j1: int, j2: int, j3: int, j4: int, j5: int, j6: int) -> mp.mpf:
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
                    term = _qf(t + 1) / (
                        _qf(t - a1) * _qf(t - a2) * _qf(t - a3) * _qf(t - a4)
                        * _qf(b1 - t) * _qf(b2 - t) * _qf(b3 - t)
                    )
                    s += -term if t % 2 else term
                return _dl(j1, j2, j3) * _dl(j1, j5, j6) * _dl(j4, j2, j6) * _dl(j4, j5, j3) * s

            def _lm(c: int, sgn: int) -> mp.mpf:
                v = qh ** (mp.mpf(c * (c + 2)) / 4)
                if ((2 - c) // 2) % 2:
                    v = -v
                return v if sgn == 1 else 1 / v

            out = {}
            for J, plist in paths1(n).items():
                idx = {p: i for i, p in enumerate(plist)}
                cols = []
                if g == 0:
                    for i, p in enumerate(plist):
                        cols.append([(i, _lm(p[1], sign))])
                else:
                    for i, p in enumerate(plist):
                        a, e, Jr = p[g - 1], p[g], p[g + 1]
                        col = []
                        for e2 in range(abs(a - 1), a + 2, 2):
                            if not _tri(e2, 1, Jr):
                                continue
                            p2 = p[:g] + (e2,) + p[g + 1 :]
                            if p2 not in idx:
                                continue
                            val = mp.mpf(0)
                            for c in (0, 2):
                                if not _tri(a, c, Jr):
                                    continue
                                ph = -1 if ((a + 2 + Jr) // 2) % 2 else 1
                                u1 = ph * mp.sqrt(_qi(e2 + 1) * _qi(c + 1)) * _sj(a, 1, e2, 1, Jr, c)
                                u0 = ph * mp.sqrt(_qi(e + 1) * _qi(c + 1)) * _sj(a, 1, e, 1, Jr, c)
                                val += u1 * _lm(c, sign) * u0
                            col.append((idx[p2], val))
                        cols.append(col)
                out[J] = cols
            return out

    def _to_arb(val: mp.mpf) -> flint.arb:
        with mp.workdps(ARB_DPS):
            return flint.arb(mp.nstr(val, ARB_DPS + 5))

    def _arb_to_mpf(val: flint.arb) -> mp.mpf:
        return mp.mpf(val.str(WORK_DPS + 12, radius=False))

    @lru_cache(maxsize=None)
    def ops1_sparse_arb(n: int, g: int, sign: int):
        flint.ctx.dps = ARB_DPS
        raw = ops1_sparse(n, g, sign)
        return {
            J: [[(r, _to_arb(v)) for r, v in col] for col in cols]
            for J, cols in raw.items()
        }

    with mp.workdps(ARB_DPS):
        _qh = mp.mpf(mp.nstr(q, WORK_DPS + 10))
        _hh = _qh - 1 / _qh
        _qi = lambda m: (_qh ** m - _qh ** (-m)) / _hh
        _lm = lambda c, sgn: (lambda v: v if sgn == 1 else 1 / v)(
            (-1 if ((2 - c) // 2) % 2 else 1) * (_qh ** (mp.mpf(c * (c + 2)) / 4))
        )
        kp_hi = (_qi(3) * _lm(2, 1) + _qi(1) * _lm(0, 1)) / _qi(2)
        km_hi = (_qi(3) * _lm(2, -1) + _qi(1) * _lm(0, -1)) / _qi(2)
        A_fr_arb = _to_arb(1 / mp.sqrt(kp_hi * km_hi))
        B_fr_arb = _to_arb(mp.sqrt(km_hi / kp_hi))
        h_arb = _to_arb(_hh)

    kp = (qint(3) * lam1(2, 1) + qint(1) * lam1(0, 1)) / qint(2)
    km = (qint(3) * lam1(2, -1) + qint(1) * lam1(0, -1)) / qint(2)
    A_fr = 1 / mp.sqrt(kp * km)
    B_fr = mp.sqrt(km / kp)

    def _step_mats_mp(init_mats, sub_letters, n: int):
        mats = {}
        for J, plist in paths1(n).items():
            d_dim = len(plist)
            if init_mats is None:
                P = [[mp.mpf(1 if r == j else 0) for r in range(d_dim)] for j in range(d_dim)]
            else:
                P = [col[:] for col in init_mats[J]]
            for g, cp, cm in sub_letters:
                op_p = ops1_sparse(n, g, 1)[J]
                op_m = ops1_sparse(n, g, -1)[J]
                newP = []
                for j in range(d_dim):
                    merged: dict[int, mp.mpf] = {}
                    for r, v in op_p[j]:
                        merged[r] = merged.get(r, mp.mpf(0)) + cp * v
                    for r, v in op_m[j]:
                        merged[r] = merged.get(r, mp.mpf(0)) + cm * v
                    items = list(merged.items())
                    if len(items) == 1:
                        r0, c0 = items[0]
                        pr0 = P[r0]
                        newP.append([c0 * x for x in pr0])
                    else:
                        (r0, c0), (r1, c1) = items[0], items[1]
                        pr0, pr1 = P[r0], P[r1]
                        newP.append([c0 * x + c1 * y for x, y in zip(pr0, pr1)])
                P = newP
            mats[J] = P
        return mats

    # Certified arb_mat caches: chunks of 6 letters + whole subwords (shared across cells/routes)
    chunk_cache_arb: dict = {}
    subword_cache_arb: dict = {}

    def _arb_sparse_step(n: int, sub_letters_arb):
        """Build {J: arb_mat} for a short letter sequence via 2-sparse arb column updates."""
        flint.ctx.dps = ARB_DPS
        mats = {}
        arb_zero = flint.arb(0)
        arb_one = flint.arb(1)
        for J, plist in paths1(n).items():
            d_dim = len(plist)
            # Column-major list of arb lists: P[j][r] = M[r, j]
            P = [[arb_one if r == j else arb_zero for r in range(d_dim)] for j in range(d_dim)]
            for g, cp, cm in sub_letters_arb:
                op_p = ops1_sparse_arb(n, g, 1)[J]
                op_m = ops1_sparse_arb(n, g, -1)[J]
                newP = []
                for j in range(d_dim):
                    merged: dict[int, flint.arb] = {}
                    for r, v in op_p[j]:
                        merged[r] = merged.get(r, arb_zero) + cp * v
                    for r, v in op_m[j]:
                        merged[r] = merged.get(r, arb_zero) + cm * v
                    items = list(merged.items())
                    if len(items) == 1:
                        r0, c0 = items[0]
                        pr0 = P[r0]
                        newP.append([c0 * x for x in pr0])
                    else:
                        (r0, c0), (r1, c1) = items[0], items[1]
                        pr0, pr1 = P[r0], P[r1]
                        newP.append([c0 * x + c1 * y for x, y in zip(pr0, pr1)])
                P = newP
            # Pack into flint.arb_mat (M[r, j] = P[j][r])
            flat = [P[j][r] for r in range(d_dim) for j in range(d_dim)]
            mats[J] = flint.arb_mat(d_dim, d_dim, flat)
        return mats

    def _mul_arb_dicts(A: dict, B: dict) -> dict:
        flint.ctx.dps = ARB_DPS
        return {J: A[J] * B[J] for J in A}

    def _chunk_arb_mats(n: int, chunk_sig, chunk_letters_arb):
        key = (n, chunk_sig)
        if key not in chunk_cache_arb:
            chunk_cache_arb[key] = _arb_sparse_step(n, chunk_letters_arb)
        return chunk_cache_arb[key]

    def _seq_arb_mats(n: int, sigs, letters_arb):
        """Product of letters_arb[0..m-1] using cached 6-letter blocks and prefix memoization."""
        key = (n, sigs)
        if key in subword_cache_arb:
            return subword_cache_arb[key]
        m = len(letters_arb)
        if m <= 6:
            res = _chunk_arb_mats(n, sigs, letters_arb)
            subword_cache_arb[key] = res
            return res
        # Split into 6-letter chunks; memoize every prefix for chain & K_4 route reuse
        CHUNK = 6
        acc = None
        acc_len = 0
        # Find longest already-cached prefix aligned on CHUNK boundaries
        for cut in range(m - (m % CHUNK or CHUNK), 0, -CHUNK):
            pk = (n, sigs[:cut])
            if pk in subword_cache_arb:
                acc = subword_cache_arb[pk]
                acc_len = cut
                break
        pos = acc_len
        while pos < m:
            nxt = min(pos + CHUNK, m)
            blk = _chunk_arb_mats(n, sigs[pos:nxt], letters_arb[pos:nxt])
            acc = blk if acc is None else _mul_arb_dicts(acc, blk)
            pos = nxt
            subword_cache_arb[(n, sigs[:pos])] = acc
        return acc

    def _word_arb_mats(shifted_word, n: int, split_at: int = 0, tail_lens=None):
        flint.ctx.dps = ARB_DPS
        sigs = tuple((mp.nstr(d if isinstance(d, mp.mpf) else mp.mpf(str(d)), WORK_DPS - 5), int(g))
                     for _c, d, g in shifted_word)
        letters_arb = []
        for _c, d, g in shifted_word:
            dm = d if isinstance(d, mp.mpf) else mp.mpf(str(d))
            dm_arb = _to_arb(dm)
            beta = -dm_arb / h_arb
            letters_arb.append((int(g), (flint.arb(1) - beta) * B_fr_arb, beta / B_fr_arb))
        if 0 < split_at < len(letters_arb):
            left = _seq_arb_mats(n, sigs[:split_at], letters_arb[:split_at])
            tail_sigs = sigs[split_at:]
            tail_lets = letters_arb[split_at:]
            tkey = (n, tail_sigs)
            if tkey in subword_cache_arb:
                right = subword_cache_arb[tkey]
            elif tail_lens and sum(tail_lens) == len(tail_lets):
                right = None
                pos = 0
                for bl in tail_lens:
                    blk = _seq_arb_mats(n, tail_sigs[pos:pos + bl], tail_lets[pos:pos + bl])
                    right = blk if right is None else _mul_arb_dicts(right, blk)
                    pos += bl
                    subword_cache_arb[(n, tail_sigs[:pos])] = right
            else:
                right = _seq_arb_mats(n, tail_sigs, tail_lets)
            return _mul_arb_dicts(left, right)
        return _seq_arb_mats(n, sigs, letters_arb)

    def word_mats(shifted_word, n: int, split_at: int = 0):
        arb_mats = _word_arb_mats(shifted_word, n, split_at=split_at)
        rad_tol = 10.0 ** (-(WORK_DPS + 5))
        # Verify all diagonal & matrix entries meet certified radius bound; else fallback to mpmath
        ok = True
        for M in arb_mats.values():
            for x in M.entries():
                if float(x.rad()) > rad_tol:
                    ok = False
                    break
            if not ok:
                break
        if ok:
            out = {}
            for J, M in arb_mats.items():
                d_dim = M.nrows()
                out[J] = [[_arb_to_mpf(M[r, j]) for r in range(d_dim)] for j in range(d_dim)]
            return out
        letters = []
        for _c, d, g in shifted_word:
            dm = d if isinstance(d, mp.mpf) else mp.mpf(str(d))
            beta = -dm / h
            letters.append((int(g), (1 - beta) * B_fr, beta / B_fr))
        return _step_mats_mp(None, letters, n)

    word_sector_cache: dict = {}

    def sector_data(word, split_at: int = 0, tail_lens=None):
        """Returns (n, {J: dim_J}, {J: A^n tr_{M_J}(W)}, {J: A^{2n} tr_{M_J}(W^dag W)}), cached per word."""
        sh, sh_off = X.shift(word)
        n = X.strands(sh)
        sig = (n, tuple((mp.nstr(d, WORK_DPS - 5), int(g)) for _c, d, g in sh))
        if sig in word_sector_cache:
            return word_sector_cache[sig]
        flint.ctx.dps = ARB_DPS
        arb_mats = _word_arb_mats(sh, n, split_at=split_at if sh_off == 0 else 0, tail_lens=tail_lens if sh_off == 0 else None)
        an_arb = A_fr_arb ** n
        a2n_arb = A_fr_arb ** (2 * n)
        rad_tol = 10.0 ** (-(WORK_DPS + 5))
        dims = {}
        tr_w = {}
        tr_dw = {}
        certified = True
        for J, M in arb_mats.items():
            d_dim = M.nrows()
            dims[J] = mp.mpf(d_dim)
            tw = an_arb * sum((M[i, i] for i in range(d_dim)), flint.arb(0))
            tdw = a2n_arb * sum((x * x for x in M.entries()), flint.arb(0))
            if float(tw.rad()) > rad_tol * max(1.0, abs(float(tw.mid()))) or float(tdw.rad()) > rad_tol * max(1.0, abs(float(tdw.mid()))):
                certified = False
                break
            tr_w[J] = _arb_to_mpf(tw)
            tr_dw[J] = _arb_to_mpf(tdw)
        if not certified:
            mats = word_mats(sh, n, split_at=split_at if sh_off == 0 else 0)
            an = A_fr ** n
            a2n = A_fr ** (2 * n)
            dims = {J: mp.mpf(len(P)) for J, P in mats.items()}
            tr_w = {J: an * mp.fsum(P[i][i] for i in range(len(P))) for J, P in mats.items()}
            tr_dw = {J: a2n * mp.fsum(x * x for col in P for x in col) for J, P in mats.items()}
        val = (n, dims, tr_w, tr_dw)
        word_sector_cache[sig] = val
        return val

    return qint, paths1, word_mats, sector_data, A_fr


def transported_G3(i: int, j: int, variant: str, h: mp.mpf) -> list:
    """Strand-transported gamma-gamma bond T_{ij} V_{3j-1}^3 T_{ij}^-1 (he4_gg_all_pairs_probe)."""
    one, zero = mp.mpf(1), mp.mpf(0)
    gens = list(range(3 * i + 2, 3 * j - 1))
    up, down = ((one, zero), (one, -h)) if variant == "over" else ((one, -h), (one, zero))
    g3 = [(one, zero, 3 * j - 1), (one, -h, 3 * j)] * 3
    return [(up[0], up[1], g) for g in gens] + g3 + [(down[0], down[1], g) for g in reversed(gens)]


def build_90dps_nucleons(q: mp.mpf, h: mp.mpf):
    """Construct WP, WN, WG and chain nucleus_word directly at WORK_DPS = 90 (zero 50-dps F2C truncation)."""
    set_compute_dps(WORK_DPS)
    one, zero = mp.mpf(1), mp.mpf(0)
    wp = F2C.M.atom_braid_word_3A(1, 0, q=q)
    wn = F2C.M.atom_braid_word_3A(0, 1, q=q)
    wg = [(one, zero, 0), (one, -h, 1)] * 3

    def base_word(cell: str, fl: str) -> list:
        return wg if cell == "G" else (wp if fl == "p" else wn)

    def bond_90(s: int) -> list:
        return [(one, zero, s), (one, -h, s + 1)] * 3

    def chain_word_90(order: list[str], cell: str) -> list:
        w = []
        for j, fl in enumerate(order):
            if j > 0:
                w += bond_90(3 * j - 1)
            w += F2C.shifted(base_word(cell, fl), 3 * j)
        return w

    def k_complete_word_90(
        order: list[str],
        bonds: list[tuple[int, int]],
        variant: str,
        cell: str,
        appended: bool = True,
    ) -> tuple[list, int]:
        A = len(order)
        blocks = [F2C.shifted(base_word(cell, fl), 3 * k) for k, fl in enumerate(order)]
        free_len = sum(len(blk) for blk in blocks)
        if appended:
            w = [let for blk in blocks for let in blk]
            for i, j in bonds:
                w += transported_G3(i, j, variant, h)
            return w, free_len
        after: dict[int, list] = {k: [] for k in range(A)}
        j_max = 0
        for i, j in bonds:
            j_max = max(j_max, j)
            after[j_max] += transported_G3(i, j, variant, h)
        w = []
        for k in range(A):
            w += blocks[k] + after[k]
        return w, 0

    return base_word, chain_word_90, k_complete_word_90


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--max-a", type=int, default=4, help="maximum A to evaluate (default 4)")
    ap.add_argument("--dry-run", action="store_true", help="skip writing witness JSON")
    args = ap.parse_args()

    set_compute_dps(WORK_DPS)
    wb = WitnessBuilder("whole-nucleus-weight-state", engine="mpmath (90-dps quantum-6j slot-1 recoupling)")
    q = mp.mpf(Q_50_DIGIT_STR)
    h = q - 1 / q
    LN_Q = mp.log(q)

    qint, paths1, word_mats, sector_data, A_fr = make_slot1_engine(q)
    base_word_90, chain_word_90, k_complete_word_90 = build_90dps_nucleons(q, h)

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

    tau1 = mp.mpf(1)
    f1 = f_tower(mp.mpf(1))

    def markov_w(J: int) -> mp.mpf:
        return qint(J + 1)

    def weight_w(w: int):
        return lambda J: mp.mpf(1) if (J >= abs(w) and (J - w) % 2 == 0) else mp.mpf(0)

    def eval_M1(word, w_fn, split_at: int = 0, tail_lens=None):
        _n, dims, tr_w, tr_dw = sector_data(word, split_at=split_at, tail_lens=tail_lens)
        one = mp.fsum(w_fn(J) * dims[J] for J in dims if w_fn(J) != 0)
        a = mp.fsum(w_fn(J) * tr_w[J] for J in dims if w_fn(J) != 0)
        b = mp.fsum(w_fn(J) * tr_dw[J] for J in dims if w_fn(J) != 0)
        r = one * b / (a * a)
        return tau1 * (f_tower(1 / r) - f1), r

    # --- Algebraic preflight cross-checks (P34) ---
    import pyhecke_native as pn

    q_str_hi = mp.nstr(q, WORK_DPS + 5)
    schur_weyl_max_dev = mp.mpf(0)
    for cell_chk in ("G", "P"):
        sh_chk = X.shift(chain_word_90(["p", "n"], cell_chk))[0]
        _n6, _d6, tr_w6, _ = sector_data(sh_chk)
        scale = mp.mpf(1)
        signed, shifts = [], []
        for _c, d, g in sh_chk:
            dm = d if isinstance(d, mp.mpf) else mp.mpf(str(d))
            beta = -dm / h
            u = (1 - beta) * (q ** -2)
            v = beta * (q ** 2)
            tot = u + v
            scale *= tot
            signed.append((0, int(g) + 1))
            shifts.append(mp.nstr(v * h / tot, WORK_DPS + 5))
        raw_chi = {tuple(lam): mp.mpf(s) for lam, s in pn.chi_lambda_all_partitions_mpfr(6, signed, q_str_hi, WORK_DPS, shifts)}
        for J in paths1(6):
            m = (6 - J) // 2
            part = (6 - m,) if m == 0 else (6 - m, m)
            schur_weyl_max_dev = max(schur_weyl_max_dev, abs(tr_w6[J] - scale * raw_chi[part]))

    frob_max_dev = mp.mpf(0)
    for var_chk in ("over", "under"):
        wk3, wk3_sp = k_complete_word_90(["p", "p", "n"], [(0, 1), (1, 2), (0, 2)], var_chk, "P", appended=True)
        _n9, _d9, _tw9, tr_dw9 = sector_data(wk3, split_at=wk3_sp)
        sh_full = X.shift(X.dag(wk3) + wk3)[0]
        mats_full = word_mats(sh_full, 9)
        a2n9 = A_fr ** 18
        for J, P in mats_full.items():
            tr_explicit = a2n9 * mp.fsum(P[i][i] for i in range(len(P)))
            frob_max_dev = max(frob_max_dev, abs(tr_dw9[J] - tr_explicit))

    log(f"Preflight OK: Schur-Weyl 6j vs Hecke dev = {mp.nstr(schur_weyl_max_dev, 5)}, "
        f"K3 loop Frobenius vs explicit W^dag W dev = {mp.nstr(frob_max_dev, 5)}")

    qbeta = mp.mpf(str(CODATA.Q_BETA_MEV_DERIVED_FROM_AME))
    free_cache: dict = {}

    def free_M1(cell: str, fl: str, sname: str) -> mp.mpf:
        key = (cell, fl, sname)
        if key not in free_cache:
            base = base_word_90(cell, fl)
            ws = markov_w if sname == "markov" else weight_w(1 if fl == "p" else -1)
            free_cache[key] = eval_M1(base, ws)[0]
        return free_cache[key]

    # --- Part 1: Chain topology P_A (beta_1 = 0, F7 isobar sweep Z = 0..A) ---
    isobars_run = {A: zs for A, zs in ISOBARS.items() if A <= args.max_a}
    rows = []
    for A, zs in isobars_run.items():
        for Z in zs:
            N = A - Z
            w = Z - N
            order = ["p"] * Z + ["n"] * N
            for cell in ("G", "P"):
                W = chain_word_90(order, cell)
                out = {}
                for sname, sw in (("markov", markov_w), ("weight", weight_w(w))):
                    Mb, Rb = eval_M1(W, sw)
                    free = mp.fsum(free_M1(cell, fl, sname) for fl in order)
                    B = free - Mb
                    out[sname] = {
                        "B1_dimensionless": mp.nstr(B, 25),
                        "B1_MeV_Q_beta(n)": mp.nstr(B * qbeta, 16),
                        "R1_whole": mp.nstr(Rb, 25),
                    }
                rows.append({
                    "A": A, "Z": Z, "N": N, "w": w,
                    "T": mp.nstr(mp.mpf(abs(w)) / 2, 3),
                    "cell": cell, "order": "".join(order),
                    **out,
                })
                log(f"Chain P_{A} Z={Z} N={N} w={w:+d} cell {cell}: "
                    f"B1 markov {mp.nstr(mp.mpf(out['markov']['B1_MeV_Q_beta(n)']), 8):>14}   "
                    f"B1 weight {mp.nstr(mp.mpf(out['weight']['B1_MeV_Q_beta(n)']), 8):>14} MeV")

    sym = {}
    for cell in ("G", "P"):
        for A in isobars_run:
            rs = [r for r in rows if r["A"] == A and r["cell"] == cell]
            bmin = max(rs, key=lambda r: -int(abs(r["w"])))
            b0 = mp.mpf(bmin["weight"]["B1_MeV_Q_beta(n)"])
            sym[f"{cell}{A}"] = {
                f"Z={r['Z']}": mp.nstr(mp.mpf(r["weight"]["B1_MeV_Q_beta(n)"]) - b0, 12)
                for r in rs
            }
    log(f"Chain weight-state B1(T) - B1(T_min) [MeV, Q_beta(n)]: {sym}")

    # --- Part 2: Complete-graph topology K_A (beta_1 = 0, 1, 3 skein loops; Child Bean D qou-94jv) ---
    # Check J(K_2) == J(P_2) by trace cyclicity, and K_3 interleaved == appended in H_9(q).
    k2_trace_cyclicity_dev = mp.mpf(0)
    k3_arrangement_dev = mp.mpf(0)
    deuteron_ref: dict[tuple[str, str], mp.mpf] = {}
    deuteron_p2_ref: dict[tuple[str, str], mp.mpf] = {}
    k_complete_rows = []

    for cell in ("G", "P"):
        order_d = ["p", "n"]
        wk2, wk2_sp = k_complete_word_90(order_d, [(0, 1)], "over", cell, appended=True)
        wp2 = chain_word_90(order_d, cell)
        _, _, tr_wk2, _ = sector_data(wk2, split_at=wk2_sp)
        _, _, tr_wp2, _ = sector_data(wp2)
        for J in tr_wk2:
            k2_trace_cyclicity_dev = max(k2_trace_cyclicity_dev, abs(tr_wk2[J] - tr_wp2[J]))
        out_d = {}
        for sname, sw in (("markov", markov_w), ("weight", weight_w(0))):
            Mb_k2, Rb_k2 = eval_M1(wk2, sw, split_at=wk2_sp)
            Mb_p2, _ = eval_M1(wp2, sw)
            free = mp.fsum(free_M1(cell, fl, sname) for fl in order_d)
            B_d = free - Mb_k2
            deuteron_ref[(cell, sname)] = B_d
            deuteron_p2_ref[(cell, sname)] = free - Mb_p2
            out_d[sname] = {
                "B1_dimensionless": mp.nstr(B_d, 25),
                "B1_MeV_Q_beta(n)": mp.nstr(B_d * qbeta, 16),
                "R1_whole": mp.nstr(Rb_k2, 25),
                "ratio_B_over_B2H": "1",
                "loop_excess_B_minus_edges_B2H_dimless": "0",
            }
        k_complete_rows.append({
            "nuclide": "2H", "A": 2, "Z": 1, "N": 1, "w": 0,
            "graph": "K_2", "edges": 1, "beta_1_loops": 0,
            "route": "single pair", "variant": "-", "cell": cell,
            "letters": len(wk2), **out_d,
        })

    if args.max_a >= 3:
        for var_chk in ("over", "under"):
            wk3_int, _ = k_complete_word_90(["p", "p", "n"], [(0, 1), (1, 2), (0, 2)], var_chk, "P", appended=False)
            wk3_app, wk3_sp = k_complete_word_90(["p", "p", "n"], [(0, 1), (1, 2), (0, 2)], var_chk, "P", appended=True)
            m_int, _ = eval_M1(wk3_int, markov_w)
            m_app, _ = eval_M1(wk3_app, markov_w, split_at=wk3_sp)
            k3_arrangement_dev = max(k3_arrangement_dev, abs(m_int - m_app))
        log(f"Part 2 algebra OK: K2 vs P2 single-trace cyclicity dev = {mp.nstr(k2_trace_cyclicity_dev, 5)}, "
            f"K3 interleaved vs appended dev = {mp.nstr(k3_arrangement_dev, 5)}")

        for nuclide, Z, N in (("3H", 1, 2), ("3He", 2, 1)):
            w = Z - N
            order = ["p"] * Z + ["n"] * N
            for graph_lbl, edges_cnt, b1_loops, route_lbl, bonds, variants in (
                ("P_3_free_first", 2, 0, "adjacent chain", [(0, 1), (1, 2)], ("-",)),
                ("K_3", 3, 1, "all pairs", ROUTES_A3["all pairs"], ("over", "under")),
            ):
                for cell in ("G", "P"):
                    for variant in variants:
                        v_arg = "over" if variant == "-" else variant
                        wk3, wk3_sp = k_complete_word_90(order, bonds, v_arg, cell, appended=True)
                        out_k3 = {}
                        for sname, sw in (("markov", markov_w), ("weight", weight_w(w))):
                            Mb, Rb = eval_M1(wk3, sw, split_at=wk3_sp)
                            free = mp.fsum(free_M1(cell, fl, sname) for fl in order)
                            B = free - Mb
                            Bd = deuteron_ref[(cell, sname)]
                            ratio = B / Bd
                            loop_ex = B - edges_cnt * Bd
                            out_k3[sname] = {
                                "B1_dimensionless": mp.nstr(B, 25),
                                "B1_MeV_Q_beta(n)": mp.nstr(B * qbeta, 16),
                                "R1_whole": mp.nstr(Rb, 25),
                                "ratio_B_over_B2H": mp.nstr(ratio, 16),
                                "loop_excess_B_minus_edges_B2H_dimless": mp.nstr(loop_ex, 16),
                            }
                        k_complete_rows.append({
                            "nuclide": nuclide, "A": 3, "Z": Z, "N": N, "w": w,
                            "graph": graph_lbl, "edges": edges_cnt, "beta_1_loops": b1_loops,
                            "route": route_lbl, "variant": variant, "cell": cell,
                            "letters": len(wk3), **out_k3,
                        })
                        log(f"{graph_lbl:14s} (beta_1={b1_loops}) {nuclide:3s} cell {cell} {variant:5s}: "
                            f"B/B(2H) markov={out_k3['markov']['ratio_B_over_B2H']} "
                            f"weight={out_k3['weight']['ratio_B_over_B2H']} "
                            f"(B_wt={mp.nstr(mp.mpf(out_k3['weight']['B1_MeV_Q_beta(n)']), 8)} MeV)")

    if args.max_a >= 4:
        order_he4 = ["p", "p", "n", "n"]
        he4_specs = [("P_4_free_first", 3, 0, "adjacent chain", [(0, 1), (1, 2), (2, 3)], ("-",))] + [
            ("K_4", 6, 3, rname, rbonds, ("over", "under")) for rname, rbonds in ROUTES_HE4.items()
        ]
        for cell in ("G", "P"):
            for graph_lbl, edges_cnt, b1_loops, route_name, bonds, variants in he4_specs:
                for variant in variants:
                    v_arg = "over" if variant == "-" else variant
                    wk4, wk4_sp = k_complete_word_90(order_he4, bonds, v_arg, cell, appended=True)
                    bond_lens = tuple(6 + 2 * max(0, 3 * (j - i) - 3) for i, j in bonds)
                    out_k4 = {}
                    for sname, sw in (("markov", markov_w), ("weight", weight_w(0))):
                        Mb, Rb = eval_M1(wk4, sw, split_at=wk4_sp, tail_lens=bond_lens)
                        free = mp.fsum(free_M1(cell, fl, sname) for fl in order_he4)
                        B = free - Mb
                        Bd = deuteron_ref[(cell, sname)]
                        ratio = B / Bd
                        loop_ex = B - edges_cnt * Bd
                        out_k4[sname] = {
                            "B1_dimensionless": mp.nstr(B, 25),
                            "B1_MeV_Q_beta(n)": mp.nstr(B * qbeta, 16),
                            "R1_whole": mp.nstr(Rb, 25),
                            "ratio_B_over_B2H": mp.nstr(ratio, 16),
                            "loop_excess_B_minus_edges_B2H_dimless": mp.nstr(loop_ex, 16),
                        }
                    k_complete_rows.append({
                        "nuclide": "4He", "A": 4, "Z": 2, "N": 2, "w": 0,
                        "graph": graph_lbl, "edges": edges_cnt, "beta_1_loops": b1_loops,
                        "route": route_name, "variant": variant, "cell": cell,
                        "letters": len(wk4), **out_k4,
                    })
                    log(f"{graph_lbl:14s} (beta_1={b1_loops}) 4He cell {cell} {route_name:14s} {variant:5s}: "
                        f"B/B(2H) markov={out_k4['markov']['ratio_B_over_B2H']} "
                        f"weight={out_k4['weight']['ratio_B_over_B2H']} "
                        f"(B_wt={mp.nstr(mp.mpf(out_k4['weight']['B1_MeV_Q_beta(n)']), 8)} MeV)")

    # Chain P_A (F2C interleaved convention) ratios vs P_2 deuteron
    chain_ratios = {}
    for nuclide, A, Z in (("2H", 2, 1), ("3H", 3, 1), ("3He", 3, 2), ("4He", 4, 2)):
        if A > args.max_a:
            continue
        chain_ratios[nuclide] = {}
        for cell in ("G", "P"):
            r_row = next(r for r in rows if r["A"] == A and r["Z"] == Z and r["cell"] == cell)
            chain_ratios[nuclide][cell] = {
                sname: mp.nstr(mp.mpf(r_row[sname]["B1_dimensionless"]) / deuteron_p2_ref[(cell, sname)], 16)
                for sname in ("markov", "weight")
            }

    # Post-derivation comparison boundary ONLY (AME2020 + Cushion.lean Kirchhoff ceilings)
    b_d_ame = mp.mpf(str(AME_B_DEUTERON_MEV_VALIDATION))
    b_t_ame = mp.mpf(str(AME_B_TRITIUM_MEV_VALIDATION))
    b_he3_ame = mp.mpf(str(AME_B_HE3_MEV_VALIDATION))
    b_he4_ame = mp.mpf(str(AME_B_HE4_MEV_VALIDATION))
    comparison_boundary = {
        "status": "COMPARISON ONLY — never fed back into any computation (calibration-and-fitting.md)",
        "AME2020_MeV": {
            "2H": mp.nstr(b_d_ame, 12),
            "3H": mp.nstr(b_t_ame, 12),
            "3He": mp.nstr(b_he3_ame, 12),
            "4He": mp.nstr(b_he4_ame, 12),
        },
        "AME2020_ratios_over_2H": {
            "3H_over_2H": mp.nstr(b_t_ame / b_d_ame, 12),
            "3He_over_2H": mp.nstr(b_he3_ame / b_d_ame, 12),
            "4He_over_2H": mp.nstr(b_he4_ame / b_d_ame, 12),
        },
        "Cushion_lean_Kirchhoff_concavity_ceilings": {
            "lean_module": "QOU/MassTheory/MTower/Cushion.lean",
            "theorems": ["cushion_oneport_nogo", "cushion_twoport_nogo"],
            "oneport_D3_over_D2_max": "2",
            "oneport_D4_over_D2_max": "3",
            "twoport_DB3_over_DB2_max": "1.5",
            "twoport_DB4_over_DB2_max": "2",
            "pairwise_edge_count_K3_over_K2": "3",
            "pairwise_edge_count_K4_over_K2": "6",
        },
    }
    log(f"Chain P_A ratios B(A)/B(2H): {chain_ratios}")
    log(f"AME2020 comparison ratios: 3H/2H={comparison_boundary['AME2020_ratios_over_2H']['3H_over_2H']}, "
        f"3He/2H={comparison_boundary['AME2020_ratios_over_2H']['3He_over_2H']}, "
        f"4He/2H={comparison_boundary['AME2020_ratios_over_2H']['4He_over_2H']} "
        f"(vs Kirchhoff Cushion.lean D(4)/D(2) <= 3)")

    if args.dry_run:
        return 0

    wb.set_description(
        "Whole-nucleus gamma-gamma words at A <= 4 (up to 12 strands), fundamental slot k = 1: "
        "Markov state vs T_z weight-space state (named choice u = +1, d = -1) on BOTH chain P_A "
        "(beta_1 = 0, F7 isobar sweep) AND complete graph K_A (beta_1(K_3) = 1, beta_1(K_4) = 3 "
        "independent skein loops, Child Bean D qou-94jv). Diagnostic only; AME2020 and Cushion.lean "
        "Kirchhoff bounds are comparison only."
    )
    wb.add_assertion(
        "rows_computed",
        computed=str(len(rows)),
        expected=str(2 * sum(len(z) for z in isobars_run.values())),
        tolerance="0",
        source="all Z = 0..A isobars across cells G and P",
    )
    wb.add_assertion(
        "schur_weyl_6j_vs_pyhecke_native_A2",
        computed=schur_weyl_max_dev,
        expected=0,
        tolerance=mp.mpf("1e-80"),
        source="quantum Schur-Weyl duality V_1^(x)6 = (+)_J V_J (x) S^{(6-m,m)}",
    )
    wb.add_assertion(
        "frobenius_norm_vs_explicit_dag_mul_K3_loop",
        computed=frob_max_dev,
        expected=0,
        tolerance=mp.mpf("1e-80"),
        source="exact real-symmetric recoupling transpose identity rho(W^dag) = rho(W)^T on K_3 over/under",
    )
    wb.add_assertion(
        "k2_vs_p2_single_trace_cyclicity",
        computed=k2_trace_cyclicity_dev,
        expected=0,
        tolerance=mp.mpf("1e-80"),
        source="trace cyclicity + far-generator commutativity tr_{M_J}(block0*bond2*block1) = tr_{M_J}(block0*block1*bond2) in H_6(q)",
    )
    wb.add_assertion(
        "k3_interleaved_equals_appended_hecke_element",
        computed=k3_arrangement_dev,
        expected=0,
        tolerance=mp.mpf("1e-80"),
        source="far-generator commutativity [transported_G3(i,j), block[m]] = 0 for m > j in H_9(q)",
    )
    for k, v in {
        "LN_Q": mp.nstr(LN_Q, 50),
        "work_dps": WORK_DPS,
        "rows": rows,
        "weight_state_B1_minus_Tmin_MeV": sym,
        "chain_P_A_ratios_over_2H": chain_ratios,
        "k_complete_rows": k_complete_rows,
        "comparison_boundary": comparison_boundary,
        "unit": "Q_beta(n) (scored unit)",
        "named_choice": "strand weight u = +1, d = -1 at the fundamental slot (owner card option 1)",
        "scope": "slot k = 1 only; whole-nucleus words (chain P_A and complete graph K_A, no cluster decomposition); A <= 4",
    }.items():
        wb.add_data(k, v)
    wb.save({"q0Anchor": "proton", "q0Value": Q_50_DIGIT_STR})
    log("Witness written: computations/probes/symmetry_energy/whole-nucleus-weight-state.witness.json")
    return 0


if __name__ == "__main__":
    sys.exit(main())

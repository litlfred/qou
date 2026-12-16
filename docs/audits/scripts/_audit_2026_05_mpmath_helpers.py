#!/usr/bin/env python3
# polynomial_q_not_applicable: shared 85-dps mpmath helpers for 2026-05 audit producers.
"""Shared 85-dps mpmath helpers for docs/audits/2026-05-* producers (bean qou-irzg).

All arithmetic runs at WORK_DPS = 95 (set_compute_dps(85), guard = 10) and
serializes derived mpmath quantities at OUT_DPS = 85 via qou_substrate.precision.fmt.
Experimental validation constants (CODATA 2022, AME2020) are read through
qou_substrate.constants, codata_2022_source, and qou_substrate.particles.Nuclide.
Zero float64 enters any computation or serialized witness field.
"""
from __future__ import annotations

from decimal import Decimal
from pathlib import Path
import sys
from typing import Iterable, Sequence

REPO_ROOT = next(
    p for p in Path(__file__).resolve().parents
    if (p / "computations").is_dir() and (p / "tools" / "qou-substrate" / "python").is_dir()
)
for _p in (
    REPO_ROOT / "tools" / "qou-substrate" / "python",
    REPO_ROOT / "computations",
    REPO_ROOT / "computations" / "substrate",
):
    _ps = str(_p)
    if _ps not in sys.path:
        sys.path.insert(0, _ps)

import _path_bridge  # noqa: F401,E402
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import codata_2022_source as CS  # noqa: E402
import qou_substrate.constants as C  # noqa: E402
from qou_substrate.particles import Nuclide  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from _phi_q_util import phi_q  # noqa: E402
from crt_markov import _build_crossings  # noqa: E402
from hoefsmit_mpmath import BlockCacheMP, _arb_to_mpf_checked, _mpf_to_arb  # noqa: E402
from murnaghan_nakayama import atomic_braid_word, dim_specht, partitions_of  # noqa: E402
from schur_weyl_mpmath import (  # noqa: E402
    length_le_2_partitions_of,
    markov_trace_mpmath,
    q_factorial_mp,
    schur_weyl_weight_mp,
)

WORK_DPS = 95
OUT_DPS = 85
AUDITS_DIR = REPO_ROOT / "docs" / "audits"


def init_85dps() -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    """Initialize 85-dps output / 95-dps working precision and return (q0, qi0, z_D)."""
    set_compute_dps(WORK_DPS)
    q0 = C.q_at(WORK_DPS)
    qi0 = mp.mpf(1) / q0
    z_d = (q0 ** 3) / (q0 ** 2 + mp.mpf(1))
    return q0, qi0, z_d


def fmt85(val: mp.mpf) -> str:
    """Format a computed mp.mpf at 85 significant digits (or 'inf' if infinite)."""
    if mp.isinf(val):
        return "inf"
    return fmt(val, dps=OUT_DPS)


def q_int_95(k: int, q0: mp.mpf) -> mp.mpf:
    """Balanced quantum integer [k]_q at working precision."""
    if k == 0:
        return mp.mpf(0)
    if k == 1:
        return mp.mpf(1)
    qi = mp.mpf(1) / q0
    return (q0 ** k - qi ** k) / (q0 - qi)


def q_fact_95(n: int, q0: mp.mpf) -> mp.mpf:
    """Quantum factorial [n]_q! at working precision."""
    out = mp.mpf(1)
    for k in range(2, n + 1):
        out *= q_int_95(k, q0)
    return out


def q_hook_product_95(lam: Sequence[int], q0: mp.mpf) -> mp.mpf:
    """Hook product H_q(lambda) = prod_{x in lambda} [h_x]_q at working precision."""
    rows = len(lam)
    hp = mp.mpf(1)
    for i in range(rows):
        for j in range(lam[i]):
            arm = lam[i] - j - 1
            leg = sum(1 for r in range(i + 1, rows) if lam[r] > j)
            hp *= q_int_95(arm + leg + 1, q0)
    return hp


def q_dim_95(lam: Sequence[int], q0: mp.mpf) -> mp.mpf:
    """Quantum Weyl dimension dim_q(lambda) = [n]_q! / H_q(lambda)."""
    if not lam:
        return mp.mpf(1)
    return q_fact_95(sum(lam), q0) / q_hook_product_95(lam, q0)


def phi_q_95(z_val: mp.mpf, q0: mp.mpf, qi0: mp.mpf) -> mp.mpf:
    """Compact quantum dilogarithm Phi_q(|z|) = prod_{k>=1} (1 - q^{-k}|z|)^{-1} at 95 dps."""
    z_abs = mp.fabs(z_val)
    if z_abs >= q0:
        return mp.mpf("inf")
    return phi_q(z_abs, qi0, max_k=4000, eps=mp.mpf("1e-102"))


def u_mev_decimal() -> Decimal:
    """Exact CODATA-2022 atomic mass unit energy equivalent in MeV as a Decimal."""
    frac = CS.source_fraction(CS.U_MEV)
    if frac is None:
        raise RuntimeError("CS.U_MEV missing source_fraction registration")
    return Decimal(frac.numerator) / Decimal(frac.denominator)


def ame_ba_mev_str(Z: int, N: int) -> str:
    """Exact quoted AME2020 binding energy per nucleon B/A (MeV) as a short decimal string."""
    kev_str = Nuclide(Z, N).ame2020("binding_energy_per_A_keV")
    if kev_str is None:
        raise KeyError(f"Missing AME2020 binding_energy_per_A_keV for Z={Z}, N={N}")
    val = (Decimal(kev_str) / Decimal(1000)).normalize()
    return format(val, "f")


def ame_ba_mev_mp(Z: int, N: int) -> mp.mpf:
    """AME2020 binding energy per nucleon B/A (MeV) parsed at current (>=95) mp.dps."""
    return mp.mpf(ame_ba_mev_str(Z, N))


def ame_atomic_mass_mev_str(Z: int, N: int) -> str:
    """Exact single-source AME2020 neutral atomic mass (MeV) as an exact terminating decimal string."""
    micro_u_str = Nuclide(Z, N).ame2020("atomic_mass_micro_u")
    if micro_u_str is None:
        raise KeyError(f"Missing AME2020 atomic_mass_micro_u for Z={Z}, N={N}")
    val = (Decimal(micro_u_str) * Decimal("1e-6") * u_mev_decimal()).normalize()
    return format(val, "f")


def ame_atomic_mass_mev_mp(Z: int, N: int) -> mp.mpf:
    """AME2020 neutral atomic mass (MeV) parsed at current (>=95) mp.dps."""
    return mp.mpf(ame_atomic_mass_mev_str(Z, N))


def m_e_mev_mp() -> mp.mpf:
    """CODATA-2022 electron mass (MeV) parsed at current (>=95) mp.dps."""
    return mp.mpf(C.M_E_MEV_STR)


def mass_ratio_mu_e_mp() -> mp.mpf:
    """CODATA-2022 m_mu / m_e ratio parsed at current (>=95) mp.dps."""
    return mp.mpf(C.MASS_RATIO_MU_E_STR)


def q_neutron_mev_mp() -> mp.mpf:
    """Neutron beta-decay Q_beta (MeV) parsed at current (>=95) mp.dps."""
    return mp.mpf(C.Q_NEUTRON_MEV_STR)


def pearson_r_mp(xs: Sequence[mp.mpf], ys: Sequence[mp.mpf]) -> mp.mpf:
    """Exact Pearson correlation coefficient in arbitrary-precision mpmath."""
    n = len(xs)
    if n < 2 or len(ys) != n:
        return mp.mpf(0)
    n_mp = mp.mpf(n)
    mx = mp.fsum(xs) / n_mp
    my = mp.fsum(ys) / n_mp
    dx = [x - mx for x in xs]
    dy = [y - my for y in ys]
    sxx = mp.fsum(a * a for a in dx)
    syy = mp.fsum(b * b for b in dy)
    if sxx == 0 or syy == 0:
        return mp.mpf(0)
    sxy = mp.fsum(a * b for a, b in zip(dx, dy))
    return sxy / mp.sqrt(sxx * syy)


def ols_fit_mp(xs: Sequence[mp.mpf], ys: Sequence[mp.mpf]) -> dict[str, mp.mpf]:
    """Ordinary least-squares fit y = slope * x + intercept in 95-dps mpmath."""
    n = len(xs)
    if n < 2 or len(ys) != n:
        raise ValueError("ols_fit_mp requires at least 2 paired observations")
    n_mp = mp.mpf(n)
    mx = mp.fsum(xs) / n_mp
    my = mp.fsum(ys) / n_mp
    dx = [x - mx for x in xs]
    dy = [y - my for y in ys]
    sxx = mp.fsum(a * a for a in dx)
    syy = mp.fsum(b * b for b in dy)
    sxy = mp.fsum(a * b for a, b in zip(dx, dy))
    slope = sxy / sxx
    intercept = my - slope * mx
    preds = [slope * x + intercept for x in xs]
    resids = [y - p for y, p in zip(ys, preds)]
    r_val = sxy / mp.sqrt(sxx * syy) if (sxx > 0 and syy > 0) else mp.mpf(0)
    resid_mean = mp.fsum(resids) / n_mp
    resid_var = mp.fsum((r - resid_mean) ** 2 for r in resids) / n_mp
    resid_std = mp.sqrt(resid_var)
    max_abs = max((mp.fabs(r) for r in resids), default=mp.mpf(0))
    return {
        "slope": slope,
        "intercept": intercept,
        "R": r_val,
        "R_sq": r_val * r_val,
        "residual_std": resid_std,
        "max_abs_resid": max_abs,
    }


def per_braid_mass_mp(Z: int, N: int, q0: mp.mpf, qi0: mp.mpf, z_d: mp.mpf) -> dict[str, mp.mpf]:
    """Per-braid mass tower (level 0 descended + level 1 singletons + level 2 pairs) in 95-dps mpmath."""
    desc = mp.fabs(markov_trace_mpmath(Z, N, q_val=q0, precision=OUT_DPS, include_inter=True)[0])
    tr_p = mp.fabs(markov_trace_mpmath(1, 0, q_val=q0, precision=OUT_DPS, include_inter=False)[0]) if Z > 0 else mp.mpf(0)
    tr_n = mp.fabs(markov_trace_mpmath(0, 1, q_val=q0, precision=OUT_DPS, include_inter=False)[0]) if N > 0 else mp.mpf(0)
    tr_pp = mp.fabs(markov_trace_mpmath(2, 0, q_val=q0, precision=OUT_DPS, include_inter=True)[0]) if Z >= 2 else mp.mpf(0)
    tr_nn = mp.fabs(markov_trace_mpmath(0, 2, q_val=q0, precision=OUT_DPS, include_inter=True)[0]) if N >= 2 else mp.mpf(0)
    tr_pn = mp.fabs(markov_trace_mpmath(1, 1, q_val=q0, precision=OUT_DPS, include_inter=True)[0]) if (Z >= 1 and N >= 1) else mp.mpf(0)

    single = mp.mpf(0)
    if Z > 0 and tr_p > 0:
        single += mp.mpf(Z) * phi_q_95(tr_p, q0, qi0)
    if N > 0 and tr_n > 0:
        single += mp.mpf(N) * phi_q_95(tr_n, q0, qi0)

    n_pp = Z * (Z - 1) // 2
    n_nn = N * (N - 1) // 2
    n_pn = Z * N
    cross = mp.mpf(0)
    if n_pp > 0 and tr_pp > 0:
        cross += mp.mpf(n_pp) * phi_q_95(tr_pp, q0, qi0)
    if n_nn > 0 and tr_nn > 0:
        cross += mp.mpf(n_nn) * phi_q_95(tr_nn, q0, qi0)
    if n_pn > 0 and tr_pn > 0:
        cross += mp.mpf(n_pn) * phi_q_95(tr_pn, q0, qi0)
    cross *= z_d * z_d

    return {
        "descended": desc,
        "single_tower": single,
        "cross_tower": cross,
        "total": desc + single + cross,
    }


def triple_stratum_term6_mp(
    Z: int,
    N: int,
    q0: mp.mpf,
    qi0: mp.mpf,
    z_d: mp.mpf,
    sub_cache: dict[tuple[int, int, bool], mp.mpf],
) -> dict:
    """Compute GS level-3 triple-stratum Term 6 quantities in 95-dps mpmath."""
    def _sub(zs: int, ns: int, inter: bool) -> mp.mpf:
        key = (zs, ns, inter)
        if key not in sub_cache:
            v, _, _ = markov_trace_mpmath(zs, ns, q_val=q0, precision=OUT_DPS, include_inter=inter)
            sub_cache[key] = mp.fabs(v)
        return sub_cache[key]

    A = Z + N
    tr_p3 = _sub(1, 0, False) if Z > 0 else mp.mpf(0)
    tr_n3 = _sub(0, 1, False) if N > 0 else mp.mpf(0)
    tr_pp6 = _sub(2, 0, True) if Z >= 2 else mp.mpf(0)
    tr_nn6 = _sub(0, 2, True) if N >= 2 else mp.mpf(0)
    tr_pn6 = _sub(1, 1, True) if (Z >= 1 and N >= 1) else mp.mpf(0)

    tr_ppp9 = _sub(3, 0, True) if Z >= 3 else mp.mpf(0)
    tr_nnn9 = _sub(0, 3, True) if N >= 3 else mp.mpf(0)
    tr_ppn9 = _sub(2, 1, True) if (Z >= 2 and N >= 1) else mp.mpf(0)
    tr_pnn9 = _sub(1, 2, True) if (Z >= 1 and N >= 2) else mp.mpf(0)

    n_ppp = Z * (Z - 1) * (Z - 2) // 6 if Z >= 3 else 0
    n_nnn = N * (N - 1) * (N - 2) // 6 if N >= 3 else 0
    n_ppn = (Z * (Z - 1) // 2) * N if (Z >= 2 and N >= 1) else 0
    n_pnn = Z * (N * (N - 1) // 2) if (Z >= 1 and N >= 2) else 0

    triple_sum = mp.mpf(0)
    contributors = []
    for label, count, tr_val in (
        ("ppp", n_ppp, tr_ppp9),
        ("nnn", n_nnn, tr_nnn9),
        ("ppn", n_ppn, tr_ppn9),
        ("pnn", n_pnn, tr_pnn9),
    ):
        if count > 0 and tr_val > 0:
            phi_val = phi_q_95(tr_val, q0, qi0)
            c_val = mp.mpf(count) * phi_val
            triple_sum += c_val
            contributors.append({
                "type": label,
                "count": int(count),
                "trace_abs": fmt85(tr_val),
                "phi_q": fmt85(phi_val),
                "contribution": fmt85(c_val),
            })
    z3 = z_d ** 3
    term6_val = triple_sum * z3
    return {
        "Z": Z,
        "N": N,
        "A": A,
        "z3_factor": z3,
        "tr_p3": tr_p3,
        "tr_n3": tr_n3,
        "tr_pp6": tr_pp6,
        "tr_nn6": tr_nn6,
        "tr_pn6": tr_pn6,
        "tr_ppp9": tr_ppp9,
        "tr_nnn9": tr_nnn9,
        "tr_ppn9": tr_ppn9,
        "tr_pnn9": tr_pnn9,
        "n_triples": {"ppp": n_ppp, "nnn": n_nnn, "ppn": n_ppn, "pnn": n_pnn},
        "term6_mp": term6_val,
        "contributors": contributors,
    }


def h3_per_generator_channels_95(
    Z: int, N: int, q0: mp.mpf, qi0: mp.mpf, z_d: mp.mpf, *, include_inter: bool = True
) -> dict[str, mp.mpf]:
    """Pure 95-dps mpmath H_3 std-only and H_3 three-channel per-generator evaluations."""
    h_q = q0 - qi0
    nf3 = q_int_95(1, q0) * q_int_95(2, q0) * q_int_95(3, q0)
    w_sym_raw = mp.mpf(1) / nf3
    w_std_raw = (q_int_95(2, q0) ** 2) / nf3
    w_alt_raw = mp.mpf(1) / nf3
    wt = w_sym_raw + w_std_raw + w_alt_raw
    w_sym = w_sym_raw / wt
    w_std = w_std_raw / wt
    w_alt = w_alt_raw / wt

    crossings, n_strands = _build_crossings(Z, N, include_inter, 1, 1, 1, q0, qi0, h_q)
    A = Z + N
    std_prod = mp.mpf(1)
    v_full_list: list[mp.mpf] = []
    for gen in range(n_strands - 1):
        if not include_inter and (gen % 3 == 2) and gen < 3 * A - 1:
            continue
        a = mp.mpf(0)
        b = mp.mpf(1)
        sp_ch = mp.mpf(1)
        ap_ch = mp.mpf(1)
        for c_val, d_val in crossings[gen]:
            a_new = a * c_val * h_q + a * d_val + b * c_val
            b_new = a * c_val + b * d_val
            a, b = a_new, b_new
            sp_ch *= c_val * q0 + d_val
            ap_ch *= -c_val * qi0 + d_val
        vs_ch = z_d * a + b
        std_prod *= vs_ch
        v_full_list.append(w_sym * sp_ch + w_std * vs_ch + w_alt * ap_ch)

    desc_three = mp.mpf(1)
    for v_f in v_full_list:
        desc_three *= v_f
    desc_three_abs = mp.fabs(desc_three)

    single = mp.mpf(0)
    for v_f in v_full_list:
        p_val = phi_q_95(mp.fabs(v_f), q0, qi0)
        if mp.isinf(p_val):
            single = mp.mpf("inf")
            break
        single += p_val

    cross = mp.mpf(0)
    for idx in range(len(v_full_list) - 1):
        p_val = phi_q_95(mp.fabs(v_full_list[idx] * v_full_list[idx + 1]), q0, qi0)
        if mp.isinf(p_val):
            cross = mp.mpf("inf")
            break
        cross += p_val
    if not mp.isinf(cross):
        cross *= z_d * z_d

    total = mp.mpf("inf") if (mp.isinf(single) or mp.isinf(cross)) else (desc_three_abs + single + cross)
    return {
        "std_only_abs": mp.fabs(std_prod),
        "three_channel_desc_abs": desc_three_abs,
        "single": single,
        "cross": cross,
        "total": total,
    }


def all_partitions_tuple(n: int) -> list[tuple[int, ...]]:
    """All integer partitions of n in reverse-lexicographic order."""
    out: list[tuple[int, ...]] = []

    def _gen(rem: int, cap: int, prefix: list[int]) -> None:
        if rem == 0:
            out.append(tuple(prefix))
            return
        for k in range(min(cap, rem), 0, -1):
            _gen(rem - k, k, prefix + [k])

    _gen(n, n, [])
    return out


def eval_sympy_rational_at_mp(expr, q_sym, q_mp: mp.mpf) -> mp.mpf:
    """Evaluate a rational expression in q_sym with integer coefficients at 95-dps q_mp."""
    import sympy as sp

    cancelled = sp.cancel(expr)
    numer, denom = sp.fraction(cancelled)

    def _poly_eval(p_expr) -> mp.mpf:
        poly = sp.Poly(p_expr, q_sym)
        acc = mp.mpf(0)
        for (deg,), coeff in poly.terms():
            acc += mp.mpf(int(coeff)) * (q_mp ** int(deg))
        return acc

    return _poly_eval(numer) / _poly_eval(denom)


def syt_tuples_and_contents(shape: Sequence[int]) -> tuple[list[tuple[int, ...]], list[int]]:
    """Generate all SYT of `shape` as cell-index tuples for entries 1..n, plus cell contents."""
    cells = [(r, c) for r, rl in enumerate(shape) for c in range(rl)]
    n = len(cells)
    if n == 0:
        return [()], []
    contents = [c - r for r, c in cells]
    c_idx = {(r, c): idx for idx, (r, c) in enumerate(cells)}
    k_rows = len(shape)
    out: list[tuple[int, ...]] = []
    cur = [0] * n
    rc_arr = [0] * k_rows

    def _rec(entry_idx: int) -> None:
        if entry_idx == n:
            out.append(tuple(cur))
            return
        for r in range(k_rows):
            rc = rc_arr[r]
            if rc < shape[r] and (r == 0 or rc < rc_arr[r - 1]):
                cur[entry_idx] = c_idx[(r, rc)]
                rc_arr[r] = rc + 1
                _rec(entry_idx + 1)
                rc_arr[r] = rc

    _rec(0)
    return out, contents


def collapse_same_generator_crossings_95(
    raw_crossings: Iterable[tuple[mp.mpf, mp.mpf, int]],
    h_q: mp.mpf,
) -> list[tuple[mp.mpf, mp.mpf, int]]:
    """Collapse consecutive Hecke factors (c*sigma_g + d*I) on identical generator g via sigma_g^2 = h_q*sigma_g + I."""
    reduced: list[tuple[mp.mpf, mp.mpf, int]] = []
    for c_val, d_val, g_idx in raw_crossings:
        if reduced and reduced[-1][2] == g_idx:
            a_prev, b_prev, _ = reduced[-1]
            a_new = a_prev * c_val * h_q + a_prev * d_val + b_prev * c_val
            b_new = a_prev * c_val + b_prev * d_val
            reduced[-1] = (a_new, b_new, g_idx)
        else:
            reduced.append((c_val, d_val, g_idx))
    return reduced


def build_reduced_atomic_crossings_95(
    Z: int,
    N: int,
    h_q: mp.mpf,
    *,
    include_inter: bool = True,
) -> list[tuple[mp.mpf, mp.mpf, int]]:
    """Build exact 95-dps per-crossing (c, d, g) atomic Hecke word reduced per generator."""
    one = mp.mpf(1)
    zero = mp.mpf(0)
    neg_h = -h_q
    half_neg_h = -h_q / mp.mpf(2)

    raw: list[tuple[mp.mpf, mp.mpf, int]] = []
    ntypes = ["p"] * Z + ["n"] * N
    for k, nt in enumerate(ntypes):
        if nt == "p":
            g0_seq = [(one, zero)] * 3 + [(one, zero), (one, half_neg_h)] + [(one, zero)] * 2
        else:
            g0_seq = [(one, zero)] * 3 + [(one, neg_h), (one, half_neg_h)] + [(one, zero)] * 2
        g1_seq = [(one, neg_h)] * 3 + [(one, half_neg_h)]
        for c_v, d_v in g0_seq:
            raw.append((c_v, d_v, 3 * k))
        for c_v, d_v in g1_seq:
            raw.append((c_v, d_v, 3 * k + 1))

    if include_inter:
        for k in range(Z + N - 1):
            pair = (ntypes[k], ntypes[k + 1])
            if pair == ("p", "p"):
                raw.append((one, zero, 3 * k + 2))
            elif pair == ("n", "n"):
                raw.append((one, neg_h, 3 * k + 2))
            else:
                raw.append((one, half_neg_h, 3 * k + 2))

    return collapse_same_generator_crossings_95(raw, h_q)


def build_signed_braid_crossings_95(
    Z: int,
    N: int,
    h_q: mp.mpf,
    *,
    include_inter: bool = True,
) -> tuple[list[tuple[mp.mpf, mp.mpf, int]], int]:
    """Convert signed atomic braid word (sigma_g^{+1} vs sigma_g^{-1} = sigma_g - h_q*I) to reduced 95-dps crossings."""
    one = mp.mpf(1)
    zero = mp.mpf(0)
    neg_h = -h_q
    word = atomic_braid_word(Z, N, include_inter=include_inter)
    raw = [(one, zero if sign > 0 else neg_h, int(g_idx)) for g_idx, sign in word]
    return collapse_same_generator_crossings_95(raw, h_q), len(word)


def hoefsmit_trace_sparse_arb_95(
    shape: Sequence[int],
    crossings: Sequence[tuple[mp.mpf, mp.mpf, int]],
    q0: mp.mpf,
    qi0: mp.mpf,
    block_cache: BlockCacheMP,
    *,
    target_dps: int = WORK_DPS,
) -> mp.mpf:
    """Certified 95-dps q-Hecke character tr_lambda(prod (c_k*sigma_{g_k} + d_k*I)) via symmetric meet-in-the-middle flint.arb."""
    if not shape:
        return mp.mpf(1)
    if len(shape) == 1:
        prod = mp.mpf(1)
        for c_mp, d_mp, _g in crossings:
            prod *= c_mp * q0 + d_mp
        return prod
    if all(p == 1 for p in shape):
        prod = mp.mpf(1)
        for c_mp, d_mp, _g in crossings:
            prod *= -c_mp * qi0 + d_mp
        return prod

    syt_tuples, contents = syt_tuples_and_contents(shape)
    dim = len(syt_tuples)
    if dim == 0:
        return mp.mpf(0)
    syt_to_idx = {t: i for i, t in enumerate(syt_tuples)}

    old_dps = flint.ctx.dps
    guard = max(target_dps + 35, 130)
    try:
        for _attempt in range(3):
            flint.ctx.dps = guard
            arb_rho: dict[int, tuple] = {}

            def _get_arb_rho(rho: int):
                res = arb_rho.get(rho)
                if res is None:
                    a_m, ap_m, b_m = block_cache.get(rho)
                    res = (_mpf_to_arb(a_m), _mpf_to_arb(ap_m), _mpf_to_arb(b_m))
                    arb_rho[rho] = res
                return res

            steps = []
            gen_struct: dict[int, tuple] = {}
            for c_mp, d_mp, g in crossings:
                c_arb = _mpf_to_arb(c_mp)
                d_arb = _mpf_to_arb(d_mp)
                st = gen_struct.get(g)
                if st is None:
                    k = g + 1
                    diag_a = [None] * dim
                    part_j = [-1] * dim
                    off_b = [None] * dim
                    for i in range(dim):
                        if diag_a[i] is not None:
                            continue
                        t = syt_tuples[i]
                        ci_k, ci_k1 = t[k - 1], t[k]
                        a_arb, ap_arb, b_arb = _get_arb_rho(contents[ci_k1] - contents[ci_k])
                        t_swapped = t[:k - 1] + (ci_k1, ci_k) + t[k + 1:]
                        j = syt_to_idx.get(t_swapped)
                        if j is None or j == i:
                            diag_a[i] = a_arb
                        else:
                            diag_a[i] = a_arb
                            diag_a[j] = ap_arb
                            part_j[i] = j
                            part_j[j] = i
                            off_b[i] = b_arb
                            off_b[j] = b_arb
                    st = (diag_a, part_j, off_b)
                    gen_struct[g] = st
                diag_a, part_j, off_b = st
                d_vec = [c_arb * diag_a[i] + d_arb for i in range(dim)]
                o_vec = [c_arb * off_b[i] if part_j[i] != -1 else None for i in range(dim)]
                steps.append((d_vec, part_j, o_vec))

            mid = len(steps) // 2
            left_steps = steps[:mid]
            right_steps_rev = list(reversed(steps[mid:]))

            tr_arb = flint.arb(0)
            one_arb = flint.arb(1)
            for start in range(dim):
                vl = {start: one_arb}
                for d_vec, part_j, o_vec in left_steps:
                    nvl = {}
                    for idx, val in vl.items():
                        dv = val * d_vec[idx]
                        nvl[idx] = nvl[idx] + dv if idx in nvl else dv
                        pj = part_j[idx]
                        if pj != -1:
                            ov = val * o_vec[idx]
                            nvl[pj] = nvl[pj] + ov if pj in nvl else ov
                    vl = nvl

                vr = {start: one_arb}
                for d_vec, part_j, o_vec in right_steps_rev:
                    nvr = {}
                    for idx, val in vr.items():
                        dv = val * d_vec[idx]
                        nvr[idx] = nvr[idx] + dv if idx in nvr else dv
                        pj = part_j[idx]
                        if pj != -1:
                            ov = val * o_vec[idx]
                            nvr[pj] = nvr[pj] + ov if pj in nvr else ov
                    vr = nvr

                if len(vl) <= len(vr):
                    for k_idx, vlk in vl.items():
                        vrk = vr.get(k_idx)
                        if vrk is not None:
                            tr_arb = tr_arb + vlk * vrk
                else:
                    for k_idx, vrk in vr.items():
                        vlk = vl.get(k_idx)
                        if vlk is not None:
                            tr_arb = tr_arb + vlk * vrk

            tol_arb = flint.arb(10) ** (-(target_dps + 5))
            res = _arb_to_mpf_checked(tr_arb, target_dps, tol_arb)
            if res is not None:
                return res
            guard *= 2
        raise RuntimeError(f"Certified flint.arb trace radius exceeded tolerance for shape={shape}")
    finally:
        flint.ctx.dps = old_dps


def markov_trace_q_hecke_atomic_95(
    Z: int,
    N: int,
    q0: mp.mpf,
    qi0: mp.mpf,
    block_cache: BlockCacheMP,
    *,
    include_inter: bool = True,
    dim_cap: int | None = None,
    weight_kind: str = "schur_weyl",
) -> tuple[mp.mpf, list[dict]]:
    """tr_M(W_atomic) via length-<=2 weights ('schur_weyl' or 'plancherel') and 95-dps Hoefsmit characters."""
    h_q = q0 - qi0
    crossings = build_reduced_atomic_crossings_95(Z, N, h_q, include_inter=include_inter)
    n_strands = 3 * (Z + N)
    nfac = q_fact_95(n_strands, q0) if weight_kind == "plancherel" else mp.mpf(1)
    total = mp.mpf(0)
    parts_used: list[dict] = []
    for lam in length_le_2_partitions_of(n_strands):
        d_classical = int(dim_specht(lam))
        if dim_cap is not None and d_classical > dim_cap:
            continue
        if weight_kind == "plancherel":
            dq = q_dim_95(lam, q0)
            w_mp = (dq * dq) / nfac
        else:
            w_mp = schur_weyl_weight_mp(lam, q0)
        if w_mp == 0:
            continue
        chi_mp = hoefsmit_trace_sparse_arb_95(lam, crossings, q0, qi0, block_cache)
        if chi_mp == 0:
            continue
        contrib = w_mp * chi_mp / mp.mpf(d_classical)
        total += contrib
        parts_used.append({
            "partition": list(lam),
            "w_lambda_q": fmt85(w_mp),
            "chi_q": fmt85(chi_mp),
            "dim_lambda": d_classical,
            "contribution": fmt85(contrib),
        })
    return total, parts_used


def markov_trace_full_plancherel_q_hecke_95(
    Z: int,
    N: int,
    q0: mp.mpf,
    qi0: mp.mpf,
    block_cache: BlockCacheMP,
    *,
    include_inter: bool = True,
    dim_cap: int | None = 10000,
) -> tuple[mp.mpf, list[dict], list[dict]]:
    """Full Plancherel Markov sum over ALL partitions of 3A with 95-dps Hoefsmit characters."""
    h_q = q0 - qi0
    crossings = build_reduced_atomic_crossings_95(Z, N, h_q, include_inter=include_inter)
    n_strands = 3 * (Z + N)
    nfac = q_factorial_mp(n_strands, q0)
    total = mp.mpf(0)
    used: list[dict] = []
    skipped: list[dict] = []
    for lam in partitions_of(n_strands):
        d_classical = int(dim_specht(lam))
        if dim_cap is not None and d_classical > dim_cap:
            skipped.append({"partition": list(lam), "dim": d_classical})
            continue
        dq = q_dim_95(lam, q0)
        w_mp = (dq * dq) / nfac
        if w_mp == 0:
            continue
        chi_mp = hoefsmit_trace_sparse_arb_95(lam, crossings, q0, qi0, block_cache)
        if chi_mp == 0:
            continue
        contrib = w_mp * chi_mp / mp.mpf(d_classical)
        total += contrib
        used.append({
            "partition": list(lam),
            "dim_classical": d_classical,
            "weight_plancherel": fmt85(w_mp),
            "chi_q": fmt85(chi_mp),
            "contribution": fmt85(contrib),
        })
    return total, used, skipped


def per_braid_mass_hybrid_95(
    Z: int,
    N: int,
    q0: mp.mpf,
    qi0: mp.mpf,
    z_d: mp.mpf,
    block_cache: BlockCacheMP,
    sub_q1_cache: dict[tuple[int, int, bool], mp.mpf],
    pair_qh_cache: dict[tuple[int, int], mp.mpf],
    desc_qh_cache: dict[tuple[int, int], mp.mpf],
) -> dict[str, mp.mpf]:
    """95-dps hybrid per-braid tower: q-Hecke descended + q=1 MN singletons + q-Hecke pairs."""
    def _sub_q1(zs: int, ns: int, inter: bool) -> mp.mpf:
        key = (zs, ns, inter)
        if key not in sub_q1_cache:
            v, _, _ = markov_trace_mpmath(zs, ns, q_val=q0, precision=OUT_DPS, include_inter=inter)
            sub_q1_cache[key] = mp.fabs(v)
        return sub_q1_cache[key]

    def _pair_qh(zs: int, ns: int) -> mp.mpf:
        key = (zs, ns)
        if key not in pair_qh_cache:
            v, _ = markov_trace_q_hecke_atomic_95(
                zs, ns, q0, qi0, block_cache, include_inter=True, dim_cap=5000
            )
            pair_qh_cache[key] = mp.fabs(v)
        return pair_qh_cache[key]

    dkey = (Z, N)
    if dkey not in desc_qh_cache:
        dv, _ = markov_trace_q_hecke_atomic_95(
            Z, N, q0, qi0, block_cache, include_inter=True, dim_cap=5000
        )
        desc_qh_cache[dkey] = mp.fabs(dv)
    desc = desc_qh_cache[dkey]

    tr_p = _sub_q1(1, 0, False) if Z > 0 else mp.mpf(0)
    tr_n = _sub_q1(0, 1, False) if N > 0 else mp.mpf(0)
    single = mp.mpf(0)
    if Z > 0 and tr_p > 0:
        single += mp.mpf(Z) * phi_q_95(tr_p, q0, qi0)
    if N > 0 and tr_n > 0:
        single += mp.mpf(N) * phi_q_95(tr_n, q0, qi0)

    n_pp = Z * (Z - 1) // 2
    n_nn = N * (N - 1) // 2
    n_pn = Z * N

    cross_qh = mp.mpf(0)
    if n_pp > 0:
        cross_qh += mp.mpf(n_pp) * phi_q_95(_pair_qh(2, 0), q0, qi0)
    if n_nn > 0:
        cross_qh += mp.mpf(n_nn) * phi_q_95(_pair_qh(0, 2), q0, qi0)
    if n_pn > 0:
        cross_qh += mp.mpf(n_pn) * phi_q_95(_pair_qh(1, 1), q0, qi0)
    cross_qh *= z_d * z_d

    cross_q1 = mp.mpf(0)
    if n_pp > 0:
        cross_q1 += mp.mpf(n_pp) * phi_q_95(_sub_q1(2, 0, True), q0, qi0)
    if n_nn > 0:
        cross_q1 += mp.mpf(n_nn) * phi_q_95(_sub_q1(0, 2, True), q0, qi0)
    if n_pn > 0:
        cross_q1 += mp.mpf(n_pn) * phi_q_95(_sub_q1(1, 1, True), q0, qi0)
    cross_q1 *= z_d * z_d

    return {
        "desc_q_hecke": desc,
        "single": single,
        "cross": cross_qh,
        "cross_q1_mn": cross_q1,
        "total": desc + single + cross_qh,
        "total_q1_mn": desc + single + cross_q1,
    }

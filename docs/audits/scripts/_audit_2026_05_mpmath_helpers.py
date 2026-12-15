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
import mpmath as mp  # noqa: E402
import codata_2022_source as CS  # noqa: E402
import qou_substrate.constants as C  # noqa: E402
from qou_substrate.particles import Nuclide  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from _phi_q_util import phi_q  # noqa: E402
from crt_markov import _build_crossings  # noqa: E402
from schur_weyl_mpmath import markov_trace_mpmath  # noqa: E402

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

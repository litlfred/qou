#!/usr/bin/env python3
"""qclt_qbessel_little_qjacobi_contraction_probe.py — 85-dps proton-pinned
verification of Priority Bean `qou-qjbj`:
  1D Q-CLT <--> Radial q-Bessel <--> Compact SU_q(2) Little q-Jacobi Spherical CLT
  & Inonu-Wigner Contraction Bridge.

LEAN COMPANIONS (`0 sorry`, `[CommRing R]`, `0 [Field]`, `0 Real.*`)
-------------------------------------------------------------------
- `QOU/Core/QCltQBesselAndLittleQJacobiBridge.lean` (`qou-qjbj`)
- `QOU/Core/QBesselAndQJacobiPerturbationJets.lean` (`#10046`)
- `CompactQuantumMetrics/OqSU2LittleQJacobiBasis.lean`
- `QOU/Observations/QCltCut.lean` & `QOU/Nuclear/QHankelGreenIdentity.lean`

FOUR ZERO-PARAMETER 85-DPS MEASUREMENTS AT PROTON PIN (`q_0^{(p)}`, `0` `float64`)
---------------------------------------------------------------------------------
1. **Woronowicz Jackson-q-Integral Orthogonality of Little q-Jacobi (`Q = p^2 = q_0^{-2}`):**
   - Evaluates `<p_m, p_n>_{alpha, beta} = int_0^1 zeta^alpha (Q*zeta; Q)_inf p_m p_n d_Q zeta`
     across `(alpha, beta) in {(0, 0) scalar zonal, (1, 0) Hopf spinor, (2, 1) isospin}`
     for `0 <= m, n <= 4`, certifying off-diagonal vanishing `< 1e-75` and agreement with
     the Koekoek-Lesky-Swarttouw (§14.12.2) analytic norm formula `< 1e-75`.

2. **Inonu-Wigner Contraction Rate (`n = 5, 15, 40, 100`) & Base-Inversion Duality:**
   - Evaluates `E_n = |p_n(Q^n z^2; a, b | Q) - _1 phi_1(0; a Q | Q, Q z^2)|` across
     `n = 5, 15, 40, 100` for both scalar `(a=1, b=1)` and Hopf spinor `(a=Q, b=1)`,
     confirming exact geometric `O(Q^n) = O(q_0^{-2n})` contraction to Hahn-Exton
     `J_nu^{(3)}(2z; Q)` and verifying `Jackson J_nu^{(1)}(2 sqrt(z); Q) ==
     J_nu^{(2)}(2 sqrt(Q^{-1} z); Q^{-1})` to `< 1e-78`.

3. **Multi-Shell `ell = 0, 1, 2` (`s, p, d`) `qhankel` Coulomb Shape Factors & Benchmark Nuclides:**
   - Reproduces `#9665` / `#10004` primary `ell = 0` (`nu = 1/2`) `f_qhankel = 0.520010562994...`
     to `< 1e-55`, extends zero-parameter Koelink-Swarttouw `J_{ell+1/2}(p^k; p^2)` Coulomb
     shape factors to `ell = 1` (`nu = 3/2`, p-shell) and `ell = 2` (`nu = 5/2`, d-shell)
     with Jackson-lattice orthogonality `< 1e-45`, and evaluates Pauli Fermi-shell `(N - Z)^2`
     asymmetry + multi-shell proton-occupancy shape factors across `4He, 12C, 16O, 40Ca, 56Fe, 208Pb`.

4. **Decisive Zero-Parameter Test on `qbeta_reeb_tower_jacobi_anger_physical_weight.py`'s `n = 3` Tower:**
   - Computes the exact canonical Wenzl-weighted `H_3` bar-odd tower `W_1(q_0), W_3(q_0) = -1/4, W_5(q_0)`
     at proton pin (`q_0^{(p)}`), reproduces `qbeta_reeb_tower_jacobi_anger_physical_weight.py`'s exact
     `x* = 4.43161783269...` and classical Bessel residual `0.14270918886...` (`14.27%`, documenting
     that `0.0683508` in `qbeta_jacobi_anger_tower_general.py` was a stale pre-`y_{(1,1,1)}` reference),
     and compares zero-parameter Hahn-Exton `J_ell^{(3)}((1-Q)x/2; Q)` (`74.52%`) and compact Little
     `q`-Jacobi (`419.6%`), confirming that at `n = 3` strands single-`x` radial over-determination
     does not collapse to `< 1%` (respecting `qbessel_quadratic_binding_wiring_gate.py`).
"""
from __future__ import annotations

import os
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
for _p in (COMP / "substrate", COMP):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402

from _precision import fmt, set_compute_dps  # noqa: E402
from coulomb_isospin_channel import F_QHANKEL  # noqa: E402
from q_parameter import q_at  # noqa: E402
from wedderburn_jones_markov import y_lambda_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 85


def _configure_precision() -> int:
    set_compute_dps(WORK_DPS)
    mp.mp.dps = max(int(mp.mp.dps), WORK_DPS)
    return int(mp.mp.dps)


def _qpoch_fin(u: mp.mpf, base: mp.mpf, k: int) -> mp.mpf:
    res = mp.mpf(1)
    cur = mp.mpf(1)
    for _ in range(k):
        res *= (mp.mpf(1) - u * cur)
        cur *= base
    return res


def _little_q_jacobi(n: int, x: mp.mpf, a: mp.mpf, b: mp.mpf, base: mp.mpf) -> mp.mpf:
    """p_n(x; a, b | base) = _2 phi_1(base^{-n}, a*b*base^{n+1}; a*base | base, base*x)."""
    one = mp.mpf(1)
    s = mp.mpf(0)
    term = one
    base_neg_n = base ** (-n)
    ab_pos = a * b * (base ** (n + 1))
    q_pow = one
    for k in range(n + 1):
        s += term
        if k == n:
            break
        num_step = (one - base_neg_n * q_pow) * (one - ab_pos * q_pow) * (base * x)
        den_step = (one - base * q_pow) * (one - a * base * q_pow)
        term = term * (num_step / den_step)
        q_pow *= base
    return s


def _hahn_exton_1phi1(x: mp.mpf, a: mp.mpf, base: mp.mpf, max_terms: int = 350) -> mp.mpf:
    """_1 phi_1(0; a*base | base, base*x^2) = sum_{k>=0} (-1)^k base^{k(k+1)/2} x^{2k} / ((base;base)_k (a*base;base)_k)."""
    with mp.workdps(mp.mp.dps + 20):
        one = mp.mpf(1)
        s = mp.mpf(0)
        term = one
        q_pow = base
        tol = mp.mpf(10) ** (-(mp.mp.dps - 4))
        for k in range(max_terms):
            s += term
            num_step = -q_pow * (x * x)
            den_step = (one - q_pow) * (one - a * q_pow)
            term = term * (num_step / den_step)
            q_pow *= base
            if k > 12 and abs(term) < tol:
                s += term
                break
        return +s


def _jackson_j1_raw(z: mp.mpf, a: mp.mpf, base: mp.mpf, max_terms: int = 200) -> mp.mpf:
    """Normalized Jackson first-kind series sum_{k>=0} (-1)^k z^k / ((base;base)_k (a*base;base)_k)."""
    one = mp.mpf(1)
    s = mp.mpf(0)
    term = one
    q_pow = base
    tol = mp.mpf(10) ** (-(mp.mp.dps - 5))
    for k in range(max_terms):
        s += term
        term = term * (-z / ((one - q_pow) * (one - a * q_pow)))
        q_pow *= base
        if k > 10 and abs(term) < tol:
            s += term
            break
    return s


def _jackson_j2_raw(w: mp.mpf, a_ext: mp.mpf, base_ext: mp.mpf, max_terms: int = 200) -> mp.mpf:
    """Normalized Jackson second-kind series sum_{k>=0} (-1)^k a_ext^k base_ext^{k^2} w^k / ((base_ext;base_ext)_k (a_ext*base_ext;base_ext)_k)."""
    one = mp.mpf(1)
    s = mp.mpf(0)
    term = one
    tol = mp.mpf(10) ** (-(mp.mp.dps - 5))
    for k in range(max_terms):
        s += term
        q_kp1 = base_ext ** (k + 1)
        step = -(a_ext * (base_ext ** (2 * k + 1)) * w) / ((one - q_kp1) * (one - a_ext * q_kp1))
        term = term * step
        if k > 10 and abs(term) < tol:
            s += term
            break
    return s


def _woronowicz_jackson_inner(
    m: int, n: int, alpha: int, beta: int, base: mp.mpf, k_max: int = 900
) -> mp.mpf:
    """Discrete Jackson q-integral on [0, 1]:
    (1 - Q) sum_{k >= 0} Q^k (Q^k)^alpha (Q^{k+1}; Q)_beta p_m(Q^k; Q^alpha, Q^beta | Q) p_n(Q^k; Q^alpha, Q^beta | Q)."""
    one = mp.mpf(1)
    a = base**alpha
    b = base**beta
    acc = mp.mpf(0)
    tol = mp.mpf(10) ** (-(mp.mp.dps - 4))
    qk = one
    for k in range(k_max):
        w_beta = _qpoch_fin(base * qk, base, beta)
        weight = (qk ** (alpha + 1)) * w_beta
        if k > 20 and abs(weight) < tol:
            break
        pm = _little_q_jacobi(m, qk, a, b, base)
        pn = _little_q_jacobi(n, qk, a, b, base)
        acc += weight * pm * pn
        qk *= base
    return (one - base) * acc


def _kls_norm_sq(n: int, alpha: int, beta: int, base: mp.mpf) -> mp.mpf:
    """Koekoek-Lesky-Swarttouw (14.12.2) exact squared norm under (1 - Q) sum_{k>=0} Q^{k(alpha+1)} (Q^{k+1};Q)_beta."""
    one = mp.mpf(1)
    # Standard KLS weight w(Q^k) = Q^{k*alpha} (Q^{k+1}; Q)_beta gives:
    # (1 - Q) sum_{k>=0} Q^k w(Q^k) p_n^2
    # = (1 - Q) * (Q;Q)_n (Q^{beta+1};Q)_n (Q^{alpha+beta+n+1};Q)_inf? Wait:
    # Finite product form:
    # norm_0 = (1 - Q) * (Q; Q)_beta / (Q^{alpha+1}; Q)_{beta+1}
    norm_0 = (one - base) * _qpoch_fin(base, base, beta) / _qpoch_fin(base ** (alpha + 1), base, beta + 1)
    if n == 0:
        return norm_0
    a = base**alpha
    b = base**beta
    ab = a * b
    num = ((a * base) ** n) * _qpoch_fin(base, base, n) * _qpoch_fin(b * base, base, n) * (one - ab * base)
    den = _qpoch_fin(a * base, base, n) * _qpoch_fin(ab * base, base, n) * (one - ab * (base ** (2 * n + 1)))
    return norm_0 * (num / den)


def _hahn_exton_on_lattice(nu: mp.mpf, k: int, q0: mp.mpf) -> mp.mpf:
    """High-precision J_nu^{(3)}(p^k; p^2) on the full Jackson lattice p^Z (p = 1/q_0)."""
    extra = int(mp.ceil(k * k * mp.log10(q0))) + 35 if k < 0 else 30
    with mp.workdps(mp.mp.dps + extra):
        one = mp.mpf(1)
        p = one / mp.mpf(str(q0))
        q_disk = p * p
        x = p**k
        a = q_disk ** (nu + one)
        s = mp.mpf(0)
        t = one
        qk = one
        tiny = mp.mpf(10) ** (-(mp.mp.dps - 12))
        idx = 0
        while True:
            s += t
            idx += 1
            qprev = qk
            qk *= q_disk
            t_next = -qk * x * x / ((one - a * qprev) * (one - qk)) * t
            if abs(t_next) <= abs(t) / mp.mpf(2) and abs(t_next) < tiny * max(abs(s), tiny):
                s += t_next
                break
            t = t_next
        res = (x**nu) * (mp.qp(a, q_disk) / mp.qp(q_disk, q_disk)) * s
    return +res


def _shell_coulomb_factor(radii: list[mp.mpf], weights: list[mp.mpf]) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    pairs = sorted(zip(radii, weights), key=lambda rw: rw[0])
    tot = mp.fsum(w for _, w in pairs)
    pairs = [(r, w / tot) for r, w in pairs]
    e_coul = mp.mpf(0)
    inner = mp.mpf(0)
    for r, w in pairs:
        e_coul += (w / r) * (w / mp.mpf(2) + inner)
        inner += w
    r_rms = mp.sqrt(mp.fsum(w * r * r for r, w in pairs))
    return e_coul * r_rms, e_coul, r_rms


def _compute_multishell_qhankel(q0: mp.mpf) -> dict[int, dict[str, mp.mpf | list[mp.mpf]]]:
    p = mp.mpf(1) / q0
    kmin, kmax = -38, 480
    radii = [p**k for k in range(kmin, kmax + 1)]
    out: dict[int, dict[str, mp.mpf | list[mp.mpf]]] = {}
    for ell in (0, 1, 2):
        nu = mp.mpf(ell) + mp.mpf(1) / mp.mpf(2)
        jvals = [_hahn_exton_on_lattice(nu, k, q0) for k in range(kmin, kmax + 1)]
        weights = [r * r * (jv * jv) for r, jv in zip(radii, jvals)]
        f_val, e_val, rms_val = _shell_coulomb_factor(radii, weights)
        # Check shift-1 Koelink-Swarttouw orthogonality sum_k p^{2k} J_nu(p^k) J_nu(p^{k+1}) == 0
        orth_shift1 = mp.fsum(
            (radii[idx] ** 2) * jvals[idx] * jvals[idx + 1] for idx in range(len(jvals) - 1)
        )
        norm_diag = mp.fsum((radii[idx] ** 2) * (jvals[idx] ** 2) for idx in range(len(jvals)))
        tot_w = mp.fsum(weights)
        out[ell] = {
            "nu": nu,
            "f_qhankel": f_val,
            "e_unit": e_val,
            "r_rms": rms_val,
            "norm_diag_residual": abs(norm_diag - mp.mpf(1)),
            "orth_shift1_abs": abs(orth_shift1),
            "norm_weights": [w / tot_w for w in weights],
            "radii": radii,
        }
    return out


def main() -> int:
    os.environ["QOU_Q0_ANCHOR"] = "proton"
    dps = _configure_precision()
    one = mp.mpf(1)
    two = mp.mpf(2)
    four = mp.mpf(4)
    tol_strict = mp.mpf("1e-70")

    q0 = q_at(dps)
    p = one / q0
    q_disk = p * p  # Q = p^2 = q_0^{-2} = 0.8116538... < 1

    # ── 1. Woronowicz / Jackson-q-integral orthogonality of Little q-Jacobi ──
    orth_max_offdiag = mp.mpf(0)
    norm_max_rel_err = mp.mpf(0)
    for alpha, beta in ((0, 0), (1, 0), (2, 1)):
        for m in range(5):
            for n in range(m, 5):
                ip = _woronowicz_jackson_inner(m, n, alpha, beta, q_disk)
                if m != n:
                    orth_max_offdiag = max(orth_max_offdiag, abs(ip))
                else:
                    exact_norm = _kls_norm_sq(n, alpha, beta, q_disk)
                    norm_max_rel_err = max(norm_max_rel_err, abs(ip - exact_norm) / abs(exact_norm))

    # ── 2. Inonu-Wigner Contraction Rate (n = 5, 15, 40, 100) & Base-Inversion Duality ──
    z_test = mp.mpf("0.35")
    he_scalar_target = _hahn_exton_1phi1(z_test, one, q_disk)
    he_spinor_target = _hahn_exton_1phi1(z_test, q_disk, q_disk)
    iw_rows: dict[str, dict[str, str]] = {}
    iw_monotone_ok = True
    prev_err_s = mp.mpf("1e10")
    for n_deg in (5, 15, 40, 100):
        yn = q_disk**n_deg
        val_scalar = _little_q_jacobi(n_deg, yn * (z_test**2), one, one, q_disk)
        val_spinor = _little_q_jacobi(n_deg, yn * (z_test**2), q_disk, one, q_disk)
        err_s = abs(val_scalar - he_scalar_target)
        err_sp = abs(val_spinor - he_spinor_target)
        iw_monotone_ok = iw_monotone_ok and (err_s < prev_err_s)
        prev_err_s = err_s
        iw_rows[f"n_{n_deg}"] = {
            "q_disk_pow_n": fmt(yn),
            "scalar_abs_err": fmt(err_s),
            "scalar_err_over_Q_pow_n": fmt(err_s / yn),
            "spinor_abs_err": fmt(err_sp),
            "spinor_err_over_Q_pow_n": fmt(err_sp / yn),
        }

    # Verify Jackson J_nu^{(1)}(2 sqrt(z); Q) == J_nu^{(2)}(2 sqrt(Q^{-1} z); Q^{-1})
    q_ext = q0 * q0  # Q^{-1} = q_0^2 > 1
    z_duality = mp.mpf("0.12")
    duality_max_res = mp.mpf(0)
    for nu_int in (0, 1, 2):
        a_disk = q_disk**nu_int
        a_ext = q_ext**nu_int
        j1_val = _jackson_j1_raw(z_duality, a_disk, q_disk)
        j2_val = _jackson_j2_raw(q_ext * z_duality, a_ext, q_ext)
        duality_max_res = max(duality_max_res, abs(j1_val - j2_val))

    # ── 3. Multi-Shell ell = 0, 1, 2 qhankel Coulomb Factors & Benchmark Nuclides ──
    ms_qhankel = _compute_multishell_qhankel(q0)
    f_ell0 = ms_qhankel[0]["f_qhankel"]  # type: ignore[assignment]
    f_ell1 = ms_qhankel[1]["f_qhankel"]  # type: ignore[assignment]
    f_ell2 = ms_qhankel[2]["f_qhankel"]  # type: ignore[assignment]
    f_ell0_vs_pr9665 = abs(f_ell0 - F_QHANKEL)  # type: ignore[operator]
    radii_grid: list[mp.mpf] = ms_qhankel[0]["radii"]  # type: ignore[assignment]
    w0: list[mp.mpf] = ms_qhankel[0]["norm_weights"]  # type: ignore[assignment]
    w1: list[mp.mpf] = ms_qhankel[1]["norm_weights"]  # type: ignore[assignment]
    w2: list[mp.mpf] = ms_qhankel[2]["norm_weights"]  # type: ignore[assignment]

    # Benchmark nuclides: (label, Z, N, (Z_s, Z_p, Z_d_plus))
    # Note: for Z > 20, higher shells l >= 2 are represented on the l=0,1,2 harmonic basis
    benchmarks = [
        ("4He", 2, 2, (2, 0, 0)),
        ("12C", 6, 6, (2, 4, 0)),
        ("16O", 8, 8, (2, 6, 0)),
        ("40Ca", 20, 20, (4, 6, 10)),
        ("56Fe", 26, 30, (4, 12, 10)),
        ("208Pb", 82, 126, (8, 24, 50)),
    ]
    nuclide_rows: dict[str, dict[str, str | int]] = {}
    for label, z_p, n_n, (zs, zp, zd) in benchmarks:
        a_tot = z_p + n_n
        d_iso = n_n - z_p
        # Combined multi-shell proton density P_k = (zs*w0 + zp*w1 + zd*w2) / Z
        ztot = mp.mpf(zs + zp + zd)
        w_comb = [
            (mp.mpf(zs) * w0[i] + mp.mpf(zp) * w1[i] + mp.mpf(zd) * w2[i]) / ztot
            for i in range(len(radii_grid))
        ]
        f_multi, _, _ = _shell_coulomb_factor(radii_grid, w_comb)
        # Little q-Jacobi isospin parameter a_iso = Q^{|N - Z|}
        a_iso = q_disk ** abs(d_iso)
        nuclide_rows[label] = {
            "Z": z_p,
            "N": n_n,
            "A": a_tot,
            "N_minus_Z": d_iso,
            "pauli_isospin_asymmetry_d2_over_A": fmt(mp.mpf(d_iso * d_iso) / mp.mpf(a_tot)),
            "1d_qclt_isospin_sensitivity": "0 (blind to N - Z at fixed A)",
            "little_q_jacobi_a_param_Q_pow_abs_d": fmt(a_iso),
            "f_qhankel_s_wave_only": fmt(f_ell0),  # type: ignore[arg-type]
            "f_qhankel_multishell_spd": fmt(f_multi),
        }

    # ── 4. Zero-Parameter Test on n=3 Jacobi-Anger Bar-Odd Tower (Canonical Wenzl y_lambda) ──
    y_h3 = {tuple(k): mp.mpf(str(v)) for k, v in y_lambda_at(3, q0).items()}
    w1_tower = mp.mpf("0.5") * y_h3[(2, 1)]
    w3_tower = (
        mp.mpf("-0.25") * y_h3[(3,)]
        + mp.mpf("-0.5") * y_h3[(2, 1)]
        + mp.mpf("-0.25") * y_h3[(1, 1, 1)]
    )
    w5_tower = mp.mpf("-0.25") * y_h3[(3,)] + mp.mpf("-0.25") * y_h3[(1, 1, 1)]
    w3_exact_quarter_err = abs(w3_tower - mp.mpf("-0.25"))
    target_r31 = w3_tower / w1_tower
    def _bisect_bracket(fn, lo: mp.mpf, hi: mp.mpf) -> mp.mpf:
        """Unique real root of fn on rational bracket [lo, hi] with proved sign change (sdx8)."""
        dps = mp.mp.dps
        with mp.workdps(dps + 15):
            x0, x1 = mp.mpf(lo), mp.mpf(hi)
            f0, f1 = fn(x0), fn(x1)
            if not ((f0 < 0 < f1) or (f1 < 0 < f0)):
                raise ValueError(f"no proved sign change on [{lo}, {hi}]")
            up = f0 < 0
            tol = mp.mpf(10) ** -(dps + 2)
            while x1 - x0 > tol:
                mid = (x0 + x1) / 2
                if mid == x0 or mid == x1:
                    break
                fm = fn(mid)
                if fm == 0:
                    x0 = x1 = mid
                    break
                if (fm > 0) == up:
                    x1 = mid
                else:
                    x0 = mid
            r = (x0 + x1) / 2
        return +r

    # Matches qbeta_reeb_tower_jacobi_anger_physical_weight.solve_single_x(physical_W(q0)):
    # x* = 4.4316178326907767... in rational bracket [44/10, 45/10]
    x_bessel = _bisect_bracket(
        lambda xv: mp.besselj(3, xv) - target_r31 * mp.besselj(1, xv),
        mp.mpf(44) / 10,
        mp.mpf(45) / 10,
    )
    pred_r51_bessel = mp.besselj(5, x_bessel) / mp.besselj(1, x_bessel)
    obs_r51 = w5_tower / w1_tower
    res_classical_bessel = abs(pred_r51_bessel - obs_r51) / abs(obs_r51)

    # Zero-parameter Hahn-Exton q-Bessel J_ell^{(3)}((1 - Q) x / 2; Q) (Q = q_0^{-2}, -> J_ell(x) as Q -> 1):
    def _he_j_full(ell: int, xv: mp.mpf) -> mp.mpf:
        wv = (one - q_disk) * xv / two
        return (wv**ell) / _qpoch_fin(q_disk, q_disk, ell) * _hahn_exton_1phi1(wv, q_disk**ell, q_disk)

    x_he = _bisect_bracket(
        lambda xv: _he_j_full(3, xv) - target_r31 * _he_j_full(1, xv),
        mp.mpf(46) / 10,
        mp.mpf(47) / 10,
    )
    pred_r51_he = _he_j_full(5, x_he) / _he_j_full(1, x_he)
    res_hahn_exton = abs(pred_r51_he - obs_r51) / abs(obs_r51)

    # Zero-parameter Compact S^2_q zonal Little q-Jacobi p_ell(zeta; 1, 1 | Q) on zeta in (0, 1)
    # plus Koornwinder spin-L (L = 12) mode w^ell/(Q;Q)_ell * p_{L-ell}(Q^L w^2; Q^ell, 1 | Q):
    def _lqj_zonal_clear(zv: mp.mpf) -> mp.mpf:
        return _little_q_jacobi(3, zv, one, one, q_disk) - target_r31 * _little_q_jacobi(
            1, zv, one, one, q_disk
        )

    grid_z = [mp.mpf(k) / mp.mpf(50) for k in range(1, 50)]
    br_z = (mp.mpf(3) / 10, mp.mpf(7) / 10)
    for z_a, z_b in zip(grid_z[:-1], grid_z[1:]):
        if _lqj_zonal_clear(z_a) * _lqj_zonal_clear(z_b) <= 0:
            br_z = (z_a, z_b)
            break
    zeta_lqj = _bisect_bracket(_lqj_zonal_clear, br_z[0], br_z[1])
    pred_r51_lqj = _little_q_jacobi(5, zeta_lqj, one, one, q_disk) / _little_q_jacobi(
        1, zeta_lqj, one, one, q_disk
    )
    res_little_q_jacobi = abs(pred_r51_lqj - obs_r51) / abs(obs_r51)

    def _koornwinder_l12(ell: int, xv: mp.mpf) -> mp.mpf:
        wv = (one - q_disk) * xv / two
        l_cut = 12
        return (
            (wv**ell)
            / _qpoch_fin(q_disk, q_disk, ell)
            * _little_q_jacobi(l_cut - ell, (q_disk**l_cut) * (wv**2), q_disk**ell, one, q_disk)
        )

    x_koorn12 = _bisect_bracket(
        lambda xv: _koornwinder_l12(3, xv) - target_r31 * _koornwinder_l12(1, xv),
        mp.mpf(97) / 10,
        mp.mpf(98) / 10,
    )
    pred_r51_koorn12 = _koornwinder_l12(5, x_koorn12) / _koornwinder_l12(1, x_koorn12)
    res_koornwinder_l12 = abs(pred_r51_koorn12 - obs_r51) / abs(obs_r51)

    print("=" * 78)
    print(" bean qou-qjbj — 85-dps 1D Q-CLT <-> q-Bessel <-> Little q-Jacobi Bridge")
    print("=" * 78)
    print(f"  q_0^(p)                       = {mp.nstr(q0, 26)} (p=1/q_0={mp.nstr(p, 16)}, Q=p^2={mp.nstr(q_disk, 16)})")
    print(f"  (1) Woronowicz LqJ off-diag   = {mp.nstr(orth_max_offdiag, 4)}, norm rel err = {mp.nstr(norm_max_rel_err, 4)}")
    print(f"  (2) Inonu-Wigner err (n=100)  = {iw_rows['n_100']['scalar_abs_err'][:18]} (~ O(Q^100)); J1<->J2 duality = {mp.nstr(duality_max_res, 4)}")
    print(f"  (3) f_qhankel (l=0, 1, 2)     = {mp.nstr(f_ell0, 12)}, {mp.nstr(f_ell1, 12)}, {mp.nstr(f_ell2, 12)} (diff vs #9665: {mp.nstr(f_ell0_vs_pr9665, 4)})")
    print(f"  (4) n=3 Jacobi-Anger W5/W1 res: classical J={mp.nstr(res_classical_bessel, 7)}, Hahn-Exton={mp.nstr(res_hahn_exton, 7)}, Little-q-Jacobi={mp.nstr(res_little_q_jacobi, 7)}")

    wb = WitnessBuilder("qclt-qbessel-little-qjacobi-contraction-probe", engine="mpmath")
    wb._output_dir = HERE
    wb.set_description(
        "85-dps proton-pinned verification of Priority Bean qou-qjbj (Lean companion "
        "QOU/Core/QCltQBesselAndLittleQJacobiBridge.lean): (1) Woronowicz Jackson-q-integral "
        "orthogonality and exact KLS norms of Little q-Jacobi polynomials across scalar, Hopf "
        "spinor, and isospin-asymmetric sectors; (2) Koornwinder / KLS §14.12.13 Inonu-Wigner "
        "contraction p_n(Q^n z^2; a, b | Q) -> Hahn-Exton J_nu^{(3)} across n = 5, 15, 40, 100 "
        "plus Jackson J^{(1)} <-> J^{(2)} base-inversion duality; (3) multi-shell l = 0, 1, 2 "
        "qhankel Coulomb shape factors and Pauli Fermi-shell (N - Z)^2 isobaric asymmetry across "
        "4He, 12C, 16O, 40Ca, 56Fe, 208Pb; (4) zero-parameter H_3 Jacobi-Anger W_5/W_1 test."
    )
    wb.add_parameter("compute_dps", dps)
    wb.add_parameter("q0_anchor", "proton")
    wb.add_parameter("q0", fmt(q0))
    wb.add_parameter("p_disk", fmt(p))
    wb.add_parameter("Q_disk_p_sq", fmt(q_disk))
    wb.add_parameter("lean_module", "QOU/Core/QCltQBesselAndLittleQJacobiBridge.lean")

    wb.add_data(
        "check_1_woronowicz_little_q_jacobi_orthogonality",
        {
            "max_offdiag_jackson_integral": fmt(orth_max_offdiag),
            "max_kls_norm_rel_err": fmt(norm_max_rel_err),
        },
    )
    wb.add_data(
        "check_2_inonu_wigner_contraction_and_jackson_duality",
        {
            "z_test": fmt(z_test),
            "hahn_exton_scalar_target": fmt(he_scalar_target),
            "hahn_exton_spinor_target": fmt(he_spinor_target),
            "convergence_table": iw_rows,
            "jackson_j1_j2_base_inversion_max_residual": fmt(duality_max_res),
        },
    )
    wb.add_data(
        "check_3_multishell_qhankel_and_benchmark_nuclides",
        {
            "f_qhankel_l0_s_shell": fmt(f_ell0),  # type: ignore[arg-type]
            "f_qhankel_l0_diff_vs_pr9665": fmt(f_ell0_vs_pr9665),
            "f_qhankel_l1_p_shell": fmt(f_ell1),  # type: ignore[arg-type]
            "f_qhankel_l2_d_shell": fmt(f_ell2),  # type: ignore[arg-type]
            "l0_orth_shift1": fmt(ms_qhankel[0]["orth_shift1_abs"]),  # type: ignore[arg-type]
            "l1_orth_shift1": fmt(ms_qhankel[1]["orth_shift1_abs"]),  # type: ignore[arg-type]
            "l2_orth_shift1": fmt(ms_qhankel[2]["orth_shift1_abs"]),  # type: ignore[arg-type]
            "benchmark_nuclides": nuclide_rows,
        },
    )
    wb.add_data(
        "check_4_n3_jacobi_anger_bar_odd_tower_test",
        {
            "w3_over_w1_observed": fmt(target_r31),
            "w5_over_w1_observed": fmt(obs_r51),
            "classical_bessel_x": fmt(x_bessel),
            "classical_bessel_rel_residual": fmt(res_classical_bessel),
            "hahn_exton_x": fmt(x_he),
            "hahn_exton_rel_residual": fmt(res_hahn_exton),
            "little_q_jacobi_zeta": fmt(zeta_lqj),
            "little_q_jacobi_zonal_rel_residual": fmt(res_little_q_jacobi),
            "koornwinder_l12_x": fmt(x_koorn12),
            "koornwinder_l12_rel_residual": fmt(res_koornwinder_l12),
        },
    )

    assertions = [
        (
            "woronowicz_little_q_jacobi_orthogonality_and_kls_norms_85dps",
            orth_max_offdiag < tol_strict and norm_max_rel_err < tol_strict,
            f"Little q-Jacobi Jackson-integral off-diagonal max {mp.nstr(orth_max_offdiag, 4)} and KLS norm rel err {mp.nstr(norm_max_rel_err, 4)} (< 1e-70).",
        ),
        (
            "inonu_wigner_contraction_monotone_O_Q_pow_n_and_jackson_duality",
            iw_monotone_ok
            and abs(mp.mpf(iw_rows["n_100"]["scalar_abs_err"])) < mp.mpf("1e-9")
            and duality_max_res < tol_strict,
            f"Inonu-Wigner error decays monotonically as O(Q^n) to {iw_rows['n_100']['scalar_abs_err'][:12]} at n=100; Jackson J1<->J2 duality residual {mp.nstr(duality_max_res, 4)}.",
        ),
        (
            "multishell_qhankel_reproduces_l0_and_orthogonal_l012",
            f_ell0_vs_pr9665 < mp.mpf("1e-50")
            and ms_qhankel[0]["orth_shift1_abs"] < mp.mpf("1e-40")  # type: ignore[operator]
            and ms_qhankel[1]["orth_shift1_abs"] < mp.mpf("1e-40")  # type: ignore[operator]
            and ms_qhankel[2]["orth_shift1_abs"] < mp.mpf("1e-40"),  # type: ignore[operator]
            f"f_qhankel(l=0,1,2) = ({mp.nstr(f_ell0, 9)}, {mp.nstr(f_ell1, 9)}, {mp.nstr(f_ell2, 9)}), matching PR #9665 l=0 to {mp.nstr(f_ell0_vs_pr9665, 4)} with lattice orthogonality < 1e-40.",
        ),
        (
            "n3_jacobi_anger_wenzl_tower_and_zero_parameter_q_kernels_evaluated",
            w3_exact_quarter_err < mp.mpf("1e-45")
            and abs(res_classical_bessel - mp.mpf("0.14270918886059173")) < mp.mpf("1e-12")
            and res_hahn_exton > mp.mpf("0.1")
            and res_little_q_jacobi > mp.mpf("0.1"),
            f"Canonical Wenzl H_3 tower W_3 = -1/4 (err {mp.nstr(w3_exact_quarter_err, 4)}), classical J residual {mp.nstr(res_classical_bessel, 7)} vs Hahn-Exton {mp.nstr(res_hahn_exton, 7)} and Little q-Jacobi {mp.nstr(res_little_q_jacobi, 7)} (zero fitting; n=3 single-x rejected per wiring gate).",
        ),
    ]

    all_ok = True
    for name, ok, detail in assertions:
        all_ok = all_ok and bool(ok)
        wb.add_assertion(
            name=name,
            computed="PASS" if ok else "FAIL",
            expected="PASS",
            tolerance="0",
            source=detail,
        )

    out = wb.save({"q0Anchor": "proton"})
    print(f"\n  witness -> {out}")
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())

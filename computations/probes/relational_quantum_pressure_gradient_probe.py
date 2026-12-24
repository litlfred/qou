#!/usr/bin/env python3
"""85-dps zero-fit probe for the relational quantum-pressure gradient and Burau q-spiroid dichotomy.

Evaluates at 85 decimal digits (`set_compute_dps(85)`, `output_dps = 50`, canonical proton anchor
`q0Anchor = "proton"`, zero empirical fitting, zero float64 literals) every algebraic identity and
ordered-ring discriminant regime formalized in
`QOU/FluidDynamics/RelationalQuantumPressureGradient.lean` (`prop:relational-quantum-pressure-gradient`,
building on `prop:discrete-quantum-pressure` and `rem:madelung-fluid`):

1. **Multiplicative state-weight ratio 1-cocycle, osmotic velocity 1-cochain, & relational pressure**:
   - Verifies `r_a(A, A) = 1`, `r_a(A, B) r_a(B, A) = 1`, `r_a(A, B) r_a(B, C) = r_a(A, C)`,
     scale invariance `r_{c a}(A, B) = r_a(A, B)`, subsystem factorization on `V x W`, and
     `Q_A(a) = -sum_B kappa_{AB} (r_a(A, B) - 1)` to `< 10^{-80}`.
   - Verifies the first-order logarithmic amplitude-ratio (osmotic velocity) 1-cochain
     `Phi_B - Phi_A = log_q(a_B / a_A)` (`q^{Phi_B - Phi_A} = r_a(A, B)`) and confirms it is
     distinct from the second-order discrete quantum-pressure gradient `(nabla_rel Q)_{AB} = Q_B - Q_A`.

2. **Discrete quantum-pressure gradient 1-cochain, closed-walk zero circulation, & Bohm balance**:
   - Verifies `dQ(A, A) = 0`, `dQ(B, A) = -dQ(A, B)`, `dQ(A, B) + dQ(B, C) = dQ(A, C)`,
     amplitude scale invariance `dQ_{c a} = dQ_a`, open-walk telescoping, closed-walk zero
     circulation `sum_{k=0}^{m-1} dQ(v_k, v_{k+1}) = 0`, and stationary Bohm force balance
     `-dQ(A, B) = U_B - U_A` (exact cancellation of global eigenvalue `E`) to `< 10^{-80}`.

3. **Cartesian product subsystem decoupling & 1-vertex harmonic star-mesh invariance**:
   - On `G box H` (`4 x 3` vertices) with product amplitude `a x u`, verifies
     `dQ_{G box H}((A, A'), (B, A')) = dQ_G(A, B)` and `dQ_{G box H}((A, A'), (A, B')) = dQ_H(A', B')`
     (zero cross-subsystem quantum-pressure gradient) to `< 10^{-80}`.
   - At a harmonic vertex `v` (`(lap a)_v = 0`), verifies one-vertex Kron / star-mesh elimination
     leaves `dQ` strictly invariant across all surviving vertex pairs to `< 10^{-80}`.

4. **Symmetric-graph reciprocity & zero net monopole source**:
   - Verifies `sum_A b_A (lap a)_A = sum_A a_A (lap b)_A`,
     `sum_A a_A b_A (Q_A(b) - Q_A(a)) = 0`, and `sum_A a_A Q_A(a) = 0` alongside strictly positive
     quadratic Fisher / Dirichlet energy `2 sum_A a_A^2 Q_A(a) = sum_{A,B} kappa_{AB} (a_A - a_B)^2 > 0`.

5. **Reduced Burau chiral transfer matrix `V(t, t^{-1})` & elliptic q-spiroid vs Arnold cat map**:
   - Uses quadratic Burau skein parameter `t` satisfying `(B_i + t I_2)(B_i - I_2) = 0` on the
     two-dimensional `(2, 1)` two-row irreducible summand of `H_3` (`t = q` under asymmetric Hecke
     `(T_i - q)(T_i + 1) = 0`; `t = q_{1/2}^2` under symmetric Hecke `(T_i - q_{1/2})(T_i + q_{1/2}^{-1}) = 0`).
   - Verifies `(B_i(t) + t I_2)(B_i(t) - I_2) = 0`, `B_2(t) B_2^{-1}(t^{-1}) = I_2`, Artin braid
     relation `B_1 B_2 B_1 = B_2 B_1 B_2`, explicit chiral step `V(t, t^{-1}) = [[1 - t, -t^{-1}], [1, -t^{-1}]]`,
     `det V = 1`, Cayley-Hamilton `V^2 - tr(V) V + I_2 = 0`, `V(1, 1)^3 = I_2`,
     `tr V(t, t^{-1}) = 1 - (t + t^{-1})`, and `tr V(t, t^{-1}) - tr V(1, 1) = 2 - (t + t^{-1}) = -t (1 - t^{-1})^2`.
   - Verifies `tr(V(t, t^{-1}))^2 - 4 = (t + t^{-1} + 1)(t + t^{-1} - 3) < 0` (elliptic q-spiroid
     bounded rotation) at both `t = q_0` and `t = q_0^2`, versus the Alexander / Stern-Brocot sign
     flip `V(-1, -1) = [[2, 1], [1, 1]]` (Arnold cat map) and
     `tr(V(-t, -t^{-1}))^2 - 4 = (t + t^{-1} + 3)(t + t^{-1} - 1) > 0` (hyperbolic Anosov saddle).

Lean companion: `folio/quantum-observable-universe/lean/QOU/FluidDynamics/RelationalQuantumPressureGradient.lean`.
"""
from __future__ import annotations

import sys
import time
from pathlib import Path

_ROOT = Path(__file__).resolve().parents[2]
for _p in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
    "computations/probes",
):
    sys.path.insert(0, str(_ROOT / _p))

from mpmath import acos, acosh, log, mpf, nstr, pi, sqrt  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

COMPUTE_DPS = 85
OUTPUT_DPS = 50


def fmt_mp(x: mpf, dps: int = OUTPUT_DPS) -> str:
    """Format an `mpf` to `dps` significant digits with zero float64 conversion."""
    return nstr(x, dps)


def mat2_mul(
    m1: tuple[tuple[mpf, mpf], tuple[mpf, mpf]],
    m2: tuple[tuple[mpf, mpf], tuple[mpf, mpf]],
) -> tuple[tuple[mpf, mpf], tuple[mpf, mpf]]:
    """Exact 2x2 matrix multiplication over `mpf`."""
    return (
        (
            m1[0][0] * m2[0][0] + m1[0][1] * m2[1][0],
            m1[0][0] * m2[0][1] + m1[0][1] * m2[1][1],
        ),
        (
            m1[1][0] * m2[0][0] + m1[1][1] * m2[1][0],
            m1[1][0] * m2[0][1] + m1[1][1] * m2[1][1],
        ),
    )


def mat2_frob_diff(
    m1: tuple[tuple[mpf, mpf], tuple[mpf, mpf]],
    m2: tuple[tuple[mpf, mpf], tuple[mpf, mpf]],
) -> mpf:
    """Frobenius norm `||m1 - m2||_F` over `mpf`."""
    s = mpf(0)
    for i in range(2):
        for j in range(2):
            d = m1[i][j] - m2[i][j]
            s += d * d
    return sqrt(s)


def lap_vec(kappa: list[list[mpf]], amp: list[mpf]) -> list[mpf]:
    """Graph Laplacian `(lap a)_A = sum_B kappa_{AB} (a_B - a_A)`."""
    n = len(amp)
    out: list[mpf] = []
    for i in range(n):
        acc = mpf(0)
        for j in range(n):
            acc += kappa[i][j] * (amp[j] - amp[i])
        out.append(acc)
    return out


def qp_vec(kappa: list[list[mpf]], amp: list[mpf]) -> list[mpf]:
    """Discrete quantum pressure `Q_A(a) = -(lap a)_A / a_A`."""
    lv = lap_vec(kappa, amp)
    return [-lv[i] / amp[i] for i in range(len(amp))]


def main() -> int:
    t0 = time.monotonic()
    set_compute_dps(COMPUTE_DPS)

    zero = mpf(0)
    one = mpf(1)
    two = mpf(2)
    three = mpf(3)
    four = mpf(4)

    q0 = q_at(COMPUTE_DPS)
    qi0 = one / q0
    q0_50_str = nstr(q0, 50)
    q2 = q0 + qi0
    hbar_q = one - qi0

    wb = WitnessBuilder(
        "relational-quantum-pressure-gradient-probe",
        engine="mpmath",
    ).set_description(
        "85-dps zero-fit verification of QOU/FluidDynamics/RelationalQuantumPressureGradient.lean "
        "(prop:relational-quantum-pressure-gradient): multiplicative state-weight ratio 1-cocycle, "
        "osmotic velocity 1-cochain Phi_B - Phi_A = log_q(a_B/a_A), exact 1-coboundary discrete "
        "quantum-pressure gradient and closed-walk zero circulation, stationary Bohm force balance, "
        "Cartesian-product subsystem decoupling, harmonic star-mesh invariance, symmetric-graph "
        "reciprocity and zero monopole source, and the reduced Burau chiral transfer matrix V(t, t^-1) "
        "elliptic q-spiroid vs hyperbolic Arnold cat-map dichotomy."
    )
    wb.add_parameter("compute_dps", COMPUTE_DPS)
    wb.add_parameter("output_dps", OUTPUT_DPS)
    wb.add_parameter("q0_anchor", "proton")
    wb.add_parameter("zero_fitting", True)

    # ── 1. Multiplicative state-weight ratio 1-cocycle & osmotic 1-cochain ─
    kappa_g: list[list[mpf]] = [
        [zero, one, q0, qi0],
        [one, zero, two, q0 + one],
        [q0, two, zero, q2],
        [qi0, q0 + one, q2, zero],
    ]
    amp_a: list[mpf] = [one, q0, q0 * q0 + qi0, q0 ** 3 + two]
    amp_b: list[mpf] = [q0 + one, two * q0 + qi0, q0 ** 2 + three, three * q0 + one]
    scale_c = q0 ** 2 + three
    amp_ca = [scale_c * x for x in amp_a]
    phi_a: list[mpf] = [log(x) / log(q0) for x in amp_a]

    def weight_ratio(amp: list[mpf], i: int, j: int) -> mpf:
        return amp[j] / amp[i]

    def osmotic_cochain(phi: list[mpf], i: int, j: int) -> mpf:
        return phi[j] - phi[i]

    max_wr_self_err = zero
    max_wr_inv_err = zero
    max_wr_cocycle_err = zero
    max_wr_smul_err = zero
    max_osmotic_exp_err = zero
    for i in range(4):
        max_wr_self_err = max(max_wr_self_err, abs(weight_ratio(amp_a, i, i) - one))
        for j in range(4):
            max_wr_inv_err = max(
                max_wr_inv_err,
                abs(weight_ratio(amp_a, i, j) * weight_ratio(amp_a, j, i) - one),
            )
            max_wr_smul_err = max(
                max_wr_smul_err,
                abs(weight_ratio(amp_ca, i, j) - weight_ratio(amp_a, i, j)),
            )
            max_osmotic_exp_err = max(
                max_osmotic_exp_err,
                abs((q0 ** osmotic_cochain(phi_a, i, j)) - weight_ratio(amp_a, i, j)),
            )
            for k in range(4):
                max_wr_cocycle_err = max(
                    max_wr_cocycle_err,
                    abs(
                        weight_ratio(amp_a, i, j) * weight_ratio(amp_a, j, k)
                        - weight_ratio(amp_a, i, k)
                    ),
                )

    qp_a = qp_vec(kappa_g, amp_a)
    max_qp_wr_err = zero
    for i in range(4):
        rhs = -sum(
            (kappa_g[i][j] * (weight_ratio(amp_a, i, j) - one) for j in range(4)),
            zero,
        )
        max_qp_wr_err = max(max_qp_wr_err, abs(qp_a[i] - rhs))

    # Confirm osmotic velocity 1-cochain and quantum-pressure gradient are distinct on edge (0, 1):
    osmotic_edge_01 = osmotic_cochain(phi_a, 0, 1)
    qpgrad_edge_01 = qp_a[1] - qp_a[0]
    cochains_distinct_gap = abs(osmotic_edge_01 - qpgrad_edge_01)

    wb.add_assertion(
        name="weightRatio_self_inv_cocycle_smul_max_residual",
        computed=fmt_mp(max(max_wr_self_err, max_wr_inv_err, max_wr_cocycle_err, max_wr_smul_err)),
        expected="0",
        tolerance="1e-80",
        source="RelationalQuantumPressureGradient.weightRatio_cocycle",
    )
    wb.add_assertion(
        name="weightRatio_eq_exp_osmoticCochain_max_residual",
        computed=fmt_mp(max_osmotic_exp_err),
        expected="0",
        tolerance="1e-80",
        source="RelationalQuantumPressureGradient.weightRatio_eq_exp_osmoticCochain",
    )
    wb.add_assertion(
        name="qp_eq_neg_sum_weightRatio_max_residual",
        computed=fmt_mp(max_qp_wr_err),
        expected="0",
        tolerance="1e-80",
        source="RelationalQuantumPressureGradient.qp_eq_neg_sum_weightRatio",
    )

    # ── 2. Gradient 1-cochain, closed-walk zero circulation, & Bohm balance ─
    qp_ca = qp_vec(kappa_g, amp_ca)

    def qp_grad(qpv: list[mpf], i: int, j: int) -> mpf:
        return qpv[j] - qpv[i]

    max_grad_cochain_err = zero
    max_grad_smul_err = zero
    for i in range(4):
        max_grad_cochain_err = max(max_grad_cochain_err, abs(qp_grad(qp_a, i, i)))
        for j in range(4):
            max_grad_cochain_err = max(
                max_grad_cochain_err,
                abs(qp_grad(qp_a, j, i) + qp_grad(qp_a, i, j)),
            )
            max_grad_smul_err = max(
                max_grad_smul_err,
                abs(qp_grad(qp_ca, i, j) - qp_grad(qp_a, i, j)),
            )
            for k in range(4):
                max_grad_cochain_err = max(
                    max_grad_cochain_err,
                    abs(qp_grad(qp_a, i, j) + qp_grad(qp_a, j, k) - qp_grad(qp_a, i, k)),
                )

    open_walk = [0, 2, 1, 3]
    open_walk_sum = sum(
        (qp_grad(qp_a, open_walk[idx], open_walk[idx + 1]) for idx in range(len(open_walk) - 1)),
        zero,
    )
    open_walk_err = abs(open_walk_sum - (qp_a[open_walk[-1]] - qp_a[open_walk[0]]))

    closed_walk = [0, 1, 2, 3, 1, 0]
    closed_walk_sum = sum(
        (
            qp_grad(qp_a, closed_walk[idx], closed_walk[idx + 1])
            for idx in range(len(closed_walk) - 1)
        ),
        zero,
    )

    eig_e = q0 ** 5 + mpf(7)
    lap_a = lap_vec(kappa_g, amp_a)
    pot_u = [eig_e + lap_a[i] / amp_a[i] for i in range(4)]
    max_stat_balance_err = zero
    for i in range(4):
        for j in range(4):
            max_stat_balance_err = max(
                max_stat_balance_err,
                abs(-qp_grad(qp_a, i, j) - (pot_u[j] - pot_u[i])),
            )

    wb.add_assertion(
        name="qpGrad_coboundary_and_smul_max_residual",
        computed=fmt_mp(max(max_grad_cochain_err, max_grad_smul_err, open_walk_err)),
        expected="0",
        tolerance="1e-80",
        source="RelationalQuantumPressureGradient.qpGrad_cocycle",
    )
    wb.add_assertion(
        name="qpGrad_closed_walk_circulation_zero",
        computed=fmt_mp(closed_walk_sum),
        expected="0",
        tolerance="1e-80",
        source="RelationalQuantumPressureGradient.qpGrad_closed_walk_sum_zero",
    )
    wb.add_assertion(
        name="qpGrad_stationary_force_balance_max_residual",
        computed=fmt_mp(max_stat_balance_err),
        expected="0",
        tolerance="1e-80",
        source="RelationalQuantumPressureGradient.qpGrad_stationary_force_balance",
    )

    # ── 3. Subsystem decoupling on G box H (4 x 3) & harmonic star-mesh ────
    mu_h: list[list[mpf]] = [
        [zero, q0 + one, qi0],
        [q0 + one, zero, two * q0],
        [qi0, two * q0, zero],
    ]
    amp_u: list[mpf] = [one, q0 + one, q0 ** 2 + two]
    qp_u = qp_vec(mu_h, amp_u)

    kappa_box: list[list[mpf]] = [[zero for _ in range(12)] for _ in range(12)]
    amp_prod: list[mpf] = [zero for _ in range(12)]
    for i in range(4):
        for r in range(3):
            idx1 = 3 * i + r
            amp_prod[idx1] = amp_a[i] * amp_u[r]
            for j in range(4):
                for s in range(3):
                    idx2 = 3 * j + s
                    w = (kappa_g[i][j] if r == s else zero) + (mu_h[r][s] if i == j else zero)
                    kappa_box[idx1][idx2] = w

    qp_prod = qp_vec(kappa_box, amp_prod)
    max_box_wr_err = zero
    max_box_grad_err = zero
    for i in range(4):
        for j in range(4):
            for r in range(3):
                p1 = 3 * i + r
                p2 = 3 * j + r
                max_box_wr_err = max(
                    max_box_wr_err,
                    abs((amp_prod[p2] / amp_prod[p1]) - weight_ratio(amp_a, i, j)),
                )
                max_box_grad_err = max(
                    max_box_grad_err,
                    abs((qp_prod[p2] - qp_prod[p1]) - (qp_a[j] - qp_a[i])),
                )
    for i in range(4):
        for r in range(3):
            for s in range(3):
                p1 = 3 * i + r
                p2 = 3 * i + s
                max_box_wr_err = max(
                    max_box_wr_err,
                    abs((amp_prod[p2] / amp_prod[p1]) - weight_ratio(amp_u, r, s)),
                )
                max_box_grad_err = max(
                    max_box_grad_err,
                    abs((qp_prod[p2] - qp_prod[p1]) - (qp_u[s] - qp_u[r])),
                )

    deg_v3 = sum((kappa_g[3][j] for j in range(3)), zero)
    amp_harm = [
        amp_a[0],
        amp_a[1],
        amp_a[2],
        sum((kappa_g[3][j] * amp_a[j] for j in range(3)), zero) / deg_v3,
    ]
    qp_harm_full = qp_vec(kappa_g, amp_harm)
    kappa_star: list[list[mpf]] = [
        [
            kappa_g[i][j] + kappa_g[i][3] * kappa_g[3][j] / deg_v3
            for j in range(3)
        ]
        for i in range(3)
    ]
    qp_harm_red = qp_vec(kappa_star, amp_harm[:3])
    max_starmesh_grad_err = zero
    for i in range(3):
        for j in range(3):
            max_starmesh_grad_err = max(
                max_starmesh_grad_err,
                abs((qp_harm_red[j] - qp_harm_red[i]) - (qp_harm_full[j] - qp_harm_full[i])),
            )

    wb.add_assertion(
        name="boxProd_weightRatio_and_qpGrad_decoupling_max_residual",
        computed=fmt_mp(max(max_box_wr_err, max_box_grad_err)),
        expected="0",
        tolerance="1e-80",
        source="RelationalQuantumPressureGradient.qpGrad_boxProd_left",
    )
    wb.add_assertion(
        name="qpGrad_starMesh_invariance_max_residual",
        computed=fmt_mp(max_starmesh_grad_err),
        expected="0",
        tolerance="1e-80",
        source="RelationalQuantumPressureGradient.qpGrad_starMesh",
    )

    # ── 4. Symmetric-graph reciprocity & zero net monopole source ──────────
    lap_b = lap_vec(kappa_g, amp_b)
    qp_b = qp_vec(kappa_g, amp_b)
    green_lhs = sum((amp_b[i] * lap_a[i] for i in range(4)), zero)
    green_rhs = sum((amp_a[i] * lap_b[i] for i in range(4)), zero)
    qp_recip_sum = sum((amp_a[i] * amp_b[i] * (qp_b[i] - qp_a[i]) for i in range(4)), zero)
    monopole_sum = sum((amp_a[i] * qp_a[i] for i in range(4)), zero)
    dirichlet_lhs = two * sum(((amp_a[i] ** 2) * qp_a[i] for i in range(4)), zero)
    dirichlet_rhs = sum(
        (
            kappa_g[i][j] * ((amp_a[i] - amp_a[j]) ** 2)
            for i in range(4)
            for j in range(4)
        ),
        zero,
    )

    wb.add_assertion(
        name="symmetric_laplacian_and_qp_reciprocity_residual",
        computed=fmt_mp(max(abs(green_lhs - green_rhs), abs(qp_recip_sum))),
        expected="0",
        tolerance="1e-80",
        source="RelationalQuantumPressureGradient.sum_mul_qp_diff_eq_zero",
    )
    wb.add_assertion(
        name="zero_net_monopole_source_sum_amp_mul_qp",
        computed=fmt_mp(monopole_sum),
        expected="0",
        tolerance="1e-80",
        source="RelationalQuantumPressureGradient.sum_amp_mul_qp_eq_zero",
    )
    wb.add_assertion(
        name="dirichlet_quadratic_identity_and_strict_positivity",
        computed=fmt_mp(abs(dirichlet_lhs - dirichlet_rhs) + (zero if dirichlet_lhs > zero else one)),
        expected="0",
        tolerance="1e-80",
        source="DiscreteQuantumPressure.two_mul_sum_sq_qp",
    )

    # ── 5. Reduced Burau chiral step V(t, t^-1) & q-spiroid dichotomy ──────
    # t = q_0 (asymmetric Hecke (T_i - q)(T_i + 1) = 0), plus cross-check at t = q_0^2
    # (symmetric Hecke (T_i - q_{1/2})(T_i + q_{1/2}^-1) = 0 with q_{1/2} = q_0):
    ident2 = ((one, zero), (zero, one))
    zero2 = ((zero, zero), (zero, zero))
    t_val = q0
    ti_val = qi0
    b1_t = ((-t_val, one), (zero, one))
    b2_t = ((one, zero), (t_val, -t_val))
    b2_inv_t = ((one, zero), (one, -ti_val))
    v_t = mat2_mul(b1_t, b2_inv_t)
    v_t_explicit = ((one - t_val, -ti_val), (one, -ti_val))

    b1_quad = mat2_mul(
        ((b1_t[0][0] + t_val, b1_t[0][1]), (b1_t[1][0], b1_t[1][1] + t_val)),
        ((b1_t[0][0] - one, b1_t[0][1]), (b1_t[1][0], b1_t[1][1] - one)),
    )
    b2_quad = mat2_mul(
        ((b2_t[0][0] + t_val, b2_t[0][1]), (b2_t[1][0], b2_t[1][1] + t_val)),
        ((b2_t[0][0] - one, b2_t[0][1]), (b2_t[1][0], b2_t[1][1] - one)),
    )
    quad_skein_err = max(mat2_frob_diff(b1_quad, zero2), mat2_frob_diff(b2_quad, zero2))

    b2_inv_err = mat2_frob_diff(mat2_mul(b2_t, b2_inv_t), ident2)
    braid_lhs = mat2_mul(mat2_mul(b1_t, b2_t), b1_t)
    braid_rhs = mat2_mul(mat2_mul(b2_t, b1_t), b2_t)
    braid_err = mat2_frob_diff(braid_lhs, braid_rhs)
    v_explicit_err = mat2_frob_diff(v_t, v_t_explicit)

    det_v_t = v_t[0][0] * v_t[1][1] - v_t[0][1] * v_t[1][0]
    tr_v_t = v_t[0][0] + v_t[1][1]
    q0_boundary_qp = one - q2
    q0_bulk_qp = two - q2
    q0_bulk_hbar = -q0 * (hbar_q ** 2)

    v_one = ((zero, -one), (one, -one))
    tr_v_one = v_one[0][0] + v_one[1][1]
    v_one_cubed = mat2_mul(mat2_mul(v_one, v_one), v_one)
    v_one_cubed_err = mat2_frob_diff(v_one_cubed, ident2)

    v_t_sq = mat2_mul(v_t, v_t)
    cayley_ham = (
        (v_t_sq[0][0] - tr_v_t * v_t[0][0] + one, v_t_sq[0][1] - tr_v_t * v_t[0][1]),
        (v_t_sq[1][0] - tr_v_t * v_t[1][0], v_t_sq[1][1] - tr_v_t * v_t[1][1] + one),
    )
    cayley_ham_err = mat2_frob_diff(cayley_ham, zero2)

    disc_elliptic = (tr_v_t ** 2) - four
    disc_elliptic_factored = (q2 + one) * (q2 - three)
    theta_q0 = acos(tr_v_t / two)
    theta_classical = two * pi / three

    # Cross-check at t_sym = q_0^2 (symmetric Hecke with q_{1/2} = q_0):
    t_sym_sum = (q0 ** 2) + (qi0 ** 2)
    disc_elliptic_tsym = ((one - t_sym_sum) ** 2) - four

    # Alexander / Stern-Brocot sign flip (t, ti) -> (-t, -ti):
    v_neg_one = ((one - (-one), -(-one)), (one, -(-one)))
    arnold_cat = ((two, one), (one, one))
    arnold_cat_err = mat2_frob_diff(v_neg_one, arnold_cat)

    v_neg_t = ((one + t_val, ti_val), (one, ti_val))
    tr_v_neg_t = v_neg_t[0][0] + v_neg_t[1][1]
    disc_hyperbolic = (tr_v_neg_t ** 2) - four
    disc_hyperbolic_factored = (q2 + three) * (q2 - one)
    lyapunov_cat_q0 = acosh(tr_v_neg_t / two)

    wb.add_assertion(
        name="burau_quadratic_skein_inverse_braid_det_cayley_hamilton_residual",
        computed=fmt_mp(
            max(
                quad_skein_err,
                b2_inv_err,
                braid_err,
                v_explicit_err,
                abs(det_v_t - one),
                v_one_cubed_err,
                cayley_ham_err,
            )
        ),
        expected="0",
        tolerance="1e-80",
        source="RelationalQuantumPressureGradient.cayley_hamilton_chiralBurauStep",
    )
    wb.add_assertion(
        name="trace_chiralBurauStep_matches_boundary_and_bulk_qp",
        computed=fmt_mp(
            max(
                abs(tr_v_t - q0_boundary_qp),
                abs((tr_v_t - tr_v_one) - q0_bulk_qp),
                abs(q0_bulk_qp - q0_bulk_hbar),
            )
        ),
        expected="0",
        tolerance="1e-80",
        source="RelationalQuantumPressureGradient.trace_shift_eq_bulk_qp",
    )
    wb.add_assertion(
        name="discriminant_factorizations_and_arnold_cat_map_residual",
        computed=fmt_mp(
            max(
                abs(disc_elliptic - disc_elliptic_factored),
                arnold_cat_err,
                abs(disc_hyperbolic - disc_hyperbolic_factored),
            )
        ),
        expected="0",
        tolerance="1e-80",
        source="RelationalQuantumPressureGradient.discriminant_chiralBurauStep",
    )
    wb.add_assertion(
        name="elliptic_spiroid_neg_both_conventions_and_hyperbolic_cat_pos",
        computed=(
            "1"
            if (
                two <= q2 < three
                and two <= t_sym_sum < three
                and disc_elliptic < zero
                and disc_elliptic_tsym < zero
                and disc_hyperbolic > zero
            )
            else "0"
        ),
        expected="1",
        tolerance="0",
        source="RelationalQuantumPressureGradient.elliptic_spiroid_discriminant_neg",
    )

    wb.add_data(
        "substrate_quantum_pressure_invariants",
        {
            "q0_proton": fmt_mp(q0),
            "qi0_proton": fmt_mp(qi0),
            "q2_balanced": fmt_mp(q2),
            "hbar_q": fmt_mp(hbar_q),
            "boundary_qp_Q0": fmt_mp(q0_boundary_qp),
            "bulk_qp_Qbulk": fmt_mp(q0_bulk_qp),
        },
    )
    wb.add_data(
        "relational_gradient_and_reciprocity_checks",
        {
            "osmotic_cochain_edge_01": fmt_mp(osmotic_edge_01),
            "qp_gradient_edge_01": fmt_mp(qpgrad_edge_01),
            "osmotic_vs_qpgrad_edge_01_gap": fmt_mp(cochains_distinct_gap),
            "open_walk_endpoint_diff": fmt_mp(open_walk_sum),
            "closed_walk_circulation": fmt_mp(closed_walk_sum),
            "green_laplacian_pairing": fmt_mp(green_lhs),
            "qp_reciprocity_sum": fmt_mp(qp_recip_sum),
            "net_monopole_source_sum": fmt_mp(monopole_sum),
            "dirichlet_quadratic_energy": fmt_mp(dirichlet_lhs),
        },
    )
    wb.add_data(
        "burau_spiroid_vs_arnold_cat_dichotomy",
        {
            "trace_V_t_eq_q0": fmt_mp(tr_v_t),
            "det_V_t_eq_q0": fmt_mp(det_v_t),
            "discriminant_elliptic_t_eq_q0": fmt_mp(disc_elliptic),
            "discriminant_elliptic_t_eq_q0_sq": fmt_mp(disc_elliptic_tsym),
            "spiroid_rotation_angle_rad": fmt_mp(theta_q0),
            "classical_period3_angle_rad": fmt_mp(theta_classical),
            "spiroid_angle_shift_rad": fmt_mp(theta_q0 - theta_classical),
            "trace_V_neg_q0": fmt_mp(tr_v_neg_t),
            "discriminant_hyperbolic_neg_q0": fmt_mp(disc_hyperbolic),
            "anosov_lyapunov_exponent_neg_q0": fmt_mp(lyapunov_cat_q0),
        },
    )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
    elapsed_str = nstr(mpf(str(time.monotonic() - t0)), 4)
    print(
        f"tr V(t=q0) = {fmt_mp(tr_v_t, 14)} (= Q0), "
        f"tr V(t=q0) - tr V(1) = {fmt_mp(tr_v_t - tr_v_one, 14)} (= Q_bulk), "
        f"disc(t=q0) = {fmt_mp(disc_elliptic, 14)} < 0, "
        f"disc(t=q0^2) = {fmt_mp(disc_elliptic_tsym, 14)} < 0, "
        f"disc(-q0) = +{fmt_mp(disc_hyperbolic, 14)} > 0",
        flush=True,
    )
    print(f"Saved witness -> {out_path} (elapsed {elapsed_str}s)", flush=True)
    return 0


if __name__ == "__main__":
    sys.exit(main())

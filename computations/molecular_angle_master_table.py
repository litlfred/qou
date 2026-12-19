#!/usr/bin/env python3
# polynomial_q_not_applicable: braid-word weights + VSEPR geometry, not a
# Jones-polynomial evaluation.
"""
MASTER molecular bond-angle table — everything from one rule, no fit.

Consolidates prop:symmetric-block-domain-weight and its extensions. ONE rule:
on the symmetric Wedderburn block the assembly projector selects, a domain that
is a length-ℓ braid word has weight q^ℓ (single σ→q, double σ²→q², lone
e⁻=σ₀σ₁σ₀→q³). The only per-molecule inputs are (i) the AX_nE_m domain counts
and (ii) the hybridisation BASE = active-set membership of the self-dual
s-channel, set by central-atom size (sp³/sp²/sp for 2nd-row by steric number;
pure-p for 3rd-row). No angle is fitted.

ARITHMETIC (owner, 2026-12-10: "no float64"; 2026-12-11: "why search, not exact?").
mpmath only: no numpy/scipy, no optimiser, and NO ROOT-FINDING (no findroot, no
polyroots). Domains are unit vectors p_i on S² with weights w_i; the energy is
E = Σ_{i<j} w_i w_j / |p_i − p_j|. Each nontrivial angle is an ALGEBRAIC NUMBER
over ℚ(q): the unique real root of an explicit cubic, written in closed form by
the real Cardano formula (square and cube roots only, no trigonometry). Each
cubic's discriminant is checked to have the one-real-root sign at the pin. The
closed forms are then ASSERTED against the analytic gradient conditions (dE = 0
to < 1e-90), evaluated at WORK_DPS = 100, and serialized at 80 significant
digits after a 100-vs-120-dps stability check. q is the proton pin q_at(dps)
(manifest group physical_proton). Write Q = q⁴.

  CH₄  (T_d, four weight-q domains): cos ∠HCH = −1/3. Exact.
  NH₃  (C_3v; lone pair q³ on the axis, three q-bonds at polar angle θ from it,
       c = cos θ): E(θ) = √3 q²/sin θ + 3 q⁴/√(2 − 2c). dE/dθ = 0, squared and
       reduced by (1 + c)³, gives
           3Q(1 + c)³ − 8c² = 0                     (one real root; −1 < c < 0)
       and cos ∠HNH = (3c² − 1)/2.
  C₂H₄ (planar C_2v; C=C weight q² opposite, two C–H weight q, ψ = ∠HCH):
       with t = ψ/4, E = q³/cos t + q²/(2 sin 2t), and dE/dt = 0 ⇔
       4q sin³t = cos 2t = 1 − 2 sin²t. So s = sin(ψ/4) is the real root of
           4q s³ + 2s² − 1 = 0                      (one real root; 0 < s < 1)
       and ψ = 4 arcsin s.
  H₂O  (C_2v; bonds (±sin a, 0, cos a), lone pairs (0, ±sin b, −cos b)):
       E(a, b) = q²/(2 sin a) + q⁶/(2 sin b) + 4 q⁴/√(2 + 2 cos a cos b),
       ∂E/∂a = −q² cos a/(2 sin² a) + 4 q⁴ sin a cos b/(2 + 2 cos a cos b)^{3/2},
       ∂E/∂b = −q⁶ cos b/(2 sin² b) + 4 q⁴ cos a sin b/(2 + 2 cos a cos b)^{3/2}.
       Eliminating y = cos b between the squared equations (resultant) leaves
       a degree-6 factor, even in x = cos a, that carries the physical root
       (the degree-12 cofactor does not vanish there). So X = cos² a =
       cos²(∠HOH/2) is the real root of
           48Q²X³ + (−136Q² + 40Q − 1)X² + (123Q² + 12Q)X − 36Q² = 0
       and cos ∠HOH = 2X − 1. Divided by q⁴, E is invariant under
       (a, q²) ↔ (b, q⁻²), so Y = cos² b is the real root of the same cubic with
       Q → 1/Q (the lone-pair angle, needed for the Hessian check).
  CO₂ (sp, 180°) and H₂S (pure-p, 90°) are set by the hybridisation base, not by
  a minimisation. They are exact by the rule.
  Cross-check (2026-12-11, outside this file): each closed form equals an
  independent gradient solve to ≤ 2.2e-109 at the pin and at q = 13/10 and 21/20.

GLOBAL-MINIMUM CHECK (criteria fixed in this docstring and committed BEFORE the
first run of this version; 2026-12-11):
  (A) PROVED-AT-80-DPS LOCAL CHECK on the FULL, UNREDUCED problem (S²)^N. Build
      the analytic Riemannian gradient and Hessian of E at the symmetric point
      (2N × 2N, tangent bases), at WORK_DPS. PASS iff
        • |Riemannian gradient|_∞ < 1e-80 (the symmetric point is a critical
          point of the full problem, not only of the reduced one);
        • exactly 3 eigenvalues satisfy |λ| < 1e-60, and the 3 infinitesimal
          rotation fields lie in the kernel (|H·r_k|_∞ < 1e-60);
        • every other eigenvalue is > 1e-6 (positive definite modulo SO(3)).
      The analytic Hessian is validated against a second difference along a
      deterministic geodesic (h = 1e-25): agreement < 1e-40.
  (B) EXPLORATORY COARSE SEARCH (labelled exploratory: a sampled search is
      not a proof of global minimality). 96 deterministic Halton starts on
      (S²)^N per molecule, Riemannian gradient descent (Barzilai–Borwein step,
      backtracking) in mpmath at 30 dps until |grad| < 1e-12 or 4000 steps.
      PASS iff no start ends below E* − 1e-20 and at least one start reaches E*
      (|E − E*| < 1e-10). Distinct end energies are recorded with counts.
  (C) GLOBAL-MINIMUM CERTIFICATE (proof; added 2026-12-11, bean qou-0wma). A
      certificate at p₀ is μ ≥ 0 and v with Σ v_i p₀_i = 0 and, for all i ≠ j,
      w_i w_j / |p₀_i − p₀_j|³ = μ v_i v_j. For every collision-free p of unit
      vectors (in any dimension) the identity
        Σ_{i≠j} w_i w_j/d_ij − Σ_{i≠j} w_i w_j/e_ij
          = Σ_{i≠j} w_i w_j (d−e)²(d+2e)/(2 d e³) + μ |Σ v_i p_i|²
      (d = |p_i − p_j|, e = |p₀_i − p₀_j|) shows p₀ is the global minimum, unique
      up to isometry (Lean: weighted-repulsion-global-minimum.lean,
      QOU.Molecular.pairEnergy_global_min, pairEnergy_eq_imp_dist_eq). The v are
      closed forms: CH₄ (1,1,1,1); NH₃ (lone, bonds) = (−3c, 1, 1, 1); H₂O
      (bonds, lones) = (cos b, cos b, cos a, cos a); C₂H₄ (C=C, C–H, C–H) =
      (2 cos(ψ/2), 1, 1). For NH₃, H₂O and C₂H₄ the proportionality is the
      stationarity equation itself (squared, it is the cubic above). PASS iff all
      v_i > 0, |Σ v_i p₀_i|_∞ < 1e-90 and every ratio w_i w_j/(e³ v_i v_j) equals
      μ to relative 1e-90. With (C), part (B) is a redundant exploratory check.
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import sys
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_QOU_ROOT = next((_a for _a in Path(__file__).resolve().parents
                      if (_a / "tools" / "qou-substrate" / "python").is_dir()), _HERE.parents[1])
for _p in (str(_HERE),
           str(_QOU_ROOT / "tools" / "pyhecke" / "python"),
           str(_QOU_ROOT / "tools" / "qou-substrate" / "python")):
    if _p not in sys.path:
        sys.path.insert(0, _p)
import _path_bridge  # noqa: F401,E402
import mpmath as mp  # noqa: E402
from mpmath import mpf  # noqa: E402
from _precision import fmt  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 100       # working precision for every published value
CHECK_DPS = 120      # second precision for the stability check
SERIAL_DIGITS = 80   # significant digits written to the witness
SEARCH_DPS = 30      # exploratory coarse search only (mpmath, never float)

EQUATIONS = {
    "energy": "E = sum_{i<j} w_i w_j / |p_i - p_j|, p_i unit vectors, w = q^l (bond q, double q^2, lone q^3)",
    "CH4": "T_d: cos(HCH) = -1/3, HCH = arccos(-1/3)",
    "Q": "Q = q^4; every cubic below has exactly one real root at the pin (discriminant checked) and is solved by the real Cardano formula (sqrt and cbrt only); no root-finding",
    "NH3": "C_3v, lone pair on axis, c = cos(bond polar angle from lone pair): 3Q(1+c)^3 - 8c^2 = 0, -1<c<0; cos(HNH) = (3c^2-1)/2. From dE/dtheta = 0 for E = sqrt(3) q^2/sin(theta) + 3q^4/sqrt(2-2c)",
    "C2H4": "planar C_2v, psi = HCH, t = psi/4, s = sin t: 4q s^3 + 2s^2 - 1 = 0, 0<s<1; HCH = 4 arcsin(s). From dE/dt = 0 for E = q^3/cos t + q^2/(2 sin 2t): 4q s^3 = cos 2t = 1 - 2s^2",
    "H2O": "C_2v, bonds (+-sin a,0,cos a), lones (0,+-sin b,-cos b), E = q^2/(2 sin a) + q^6/(2 sin b) + 4q^4/sqrt(2+2 cos a cos b). X = cos^2(HOH/2) = cos^2 a: 48Q^2 X^3 + (-136Q^2+40Q-1) X^2 + (123Q^2+12Q) X - 36Q^2 = 0, 0<X<1; cos(HOH) = 2X - 1. From the resultant in y = cos b of the squared equations dE/da = dE/db = 0: the physical root lies in the degree-6 factor, even in x = cos a (the degree-12 cofactor is nonzero there). Y = cos^2 b: the same cubic with Q -> 1/Q (E/q^4 is invariant under (a, q^2) <-> (b, q^-2))",
    "CO2": "sp base: 180 (exact by the rule)",
    "H2S": "pure-p base: 90 (exact by the rule)",
}


def _deg(x):
    return x * 180 / mp.pi


# ── closed-form stationary points (Cardano; no root-finding) ─────────────────
def _rcbrt(x):
    """Real cube root."""
    return mp.cbrt(x) if x >= 0 else -mp.cbrt(-x)


def cardano_real_root(a, b, c, d):
    """The real root of a x³ + b x² + c x + d when it is the ONLY real root.

    Depressed cubic t³ + p t + r (x = t − b/3a); D = (r/2)² + (p/3)³ > 0 is
    exactly the one-real-root case (cubic discriminant −108 a⁴ D < 0). The
    larger-modulus Cardano term is taken first and the other as −p/(3u), so
    there is no cancellation. Returns (root, D); raises if D ≤ 0.
    """
    p = (3 * a * c - b ** 2) / (3 * a ** 2)
    r = (2 * b ** 3 - 9 * a * b * c + 27 * a ** 2 * d) / (27 * a ** 3)
    D = (r / 2) ** 2 + (p / 3) ** 3
    if not D > 0:
        raise ValueError(f"cubic does not have exactly one real root (D = {D})")
    h, sq = -r / 2, mp.sqrt(D)
    u = _rcbrt(h + sq) if h >= 0 else _rcbrt(h - sq)
    return u - p / (3 * u) - b / (3 * a), D


def _h2o_cubic(Q):
    return (48 * Q ** 2, -136 * Q ** 2 + 40 * Q - 1, 123 * Q ** 2 + 12 * Q, -36 * Q ** 2)


def nh3_c(q):
    """c = cos(bond polar angle from the lone-pair axis): real root of 3Q(1+c)³ − 8c²."""
    Q = q ** 4
    return cardano_real_root(3 * Q, 9 * Q - 8, 9 * Q, 3 * Q)


def c2h4_s(q):
    """s = sin(∠HCH/4): real root of 4q s³ + 2s² − 1."""
    return cardano_real_root(4 * q, mpf(2), mpf(0), mpf(-1))


def h2o_X(q):
    """X = cos²(∠HOH/2): real root of 48Q²X³ + (−136Q²+40Q−1)X² + (123Q²+12Q)X − 36Q²."""
    return cardano_real_root(*_h2o_cubic(q ** 4))


def h2o_Y(q):
    """Y = cos²(b), b the lone-pair half-angle: the H₂O cubic with Q → 1/Q."""
    return cardano_real_root(*_h2o_cubic(1 / q ** 4))


def hydride_angle_deg(q, n_bond, n_lone):
    """Bond–bond angle (degrees) of AX_nE_m at lone/bond weight ratio q².

    The closed forms above, for callers that weight bond 1 and lone q² (an
    overall factor q times the table's bond q, lone q³: same stationary
    point). AX₄E₀: arccos(−1/3); AX₃E₁: the NH₃ cubic; AX₂E₂: the H₂O
    cubic. Other domain counts are not covered and raise.
    """
    if (n_bond, n_lone) == (4, 0):
        return _deg(mp.acos(mpf(-1) / 3))
    if (n_bond, n_lone) == (3, 1):
        c, _ = nh3_c(q)
        if not -1 < c < 0:
            raise ValueError("closed-form NH3 root left (-1, 0)")
        return _deg(mp.acos((3 * c ** 2 - 1) / 2))
    if (n_bond, n_lone) == (2, 2):
        X, _ = h2o_X(q)
        if not 0 < X < 1:
            raise ValueError("closed-form H2O root left (0, 1)")
        return _deg(mp.acos(2 * X - 1))
    raise ValueError(f"no closed form for AX{n_bond}E{n_lone}")


def trigonal_angle_deg(rho):
    """Planar AX₃ with weights (w₀, w, w), rho = w₀/w > 0: the angle between
    the two equal domains (degrees). s = sin(angle/4) is the real root of
    4ρ s³ + 2s² − 1 (the C₂H₄ cubic with q → ρ); ρ = 1 gives s = 1/2, 120°."""
    s, _ = c2h4_s(rho)
    if not 0 < s < 1:
        raise ValueError("closed-form trigonal root left (0, 1)")
    return _deg(4 * mp.asin(s))


# analytic gradient conditions (used only to ASSERT the closed forms)
def nh3_grad(q, theta):
    c, s = mp.cos(theta), mp.sin(theta)
    return -mp.sqrt(3) * q ** 2 * c / s ** 2 - 3 * q ** 4 * s / (2 - 2 * c) ** (mpf(3) / 2)


def h2o_grad(q, a, b):
    r = (2 + 2 * mp.cos(a) * mp.cos(b)) ** (mpf(3) / 2)
    return (-q ** 2 * mp.cos(a) / (2 * mp.sin(a) ** 2) + 4 * q ** 4 * mp.sin(a) * mp.cos(b) / r,
            -q ** 6 * mp.cos(b) / (2 * mp.sin(b) ** 2) + 4 * q ** 4 * mp.cos(a) * mp.sin(b) / r)


def c2h4_grad(q, psi):
    return (-q ** 2 * mp.cos(psi / 2) / (4 * mp.sin(psi / 2) ** 2)
            + q ** 3 * mp.sin(psi / 4) / (4 * mp.cos(psi / 4) ** 2))


def solve_all(dps):
    """All angles (degrees) + configurations + gradient residuals at `dps`."""
    with mp.workdps(dps):
        q = q_at(dps)
        c, D_nh3 = nh3_c(q)
        sC, D_c2h4 = c2h4_s(q)
        X, D_h2o = h2o_X(q)
        Y, D_h2o_lone = h2o_Y(q)
        if not (-1 < c < 0 and 0 < sC < 1 and 0 < X < 1 and 0 < Y < 1):
            raise ValueError("a closed-form root left its physical interval")
        theta = mp.acos(c)
        a, b = mp.acos(mp.sqrt(X)), mp.acos(mp.sqrt(Y))
        psi = 4 * mp.asin(sC)
        ga, gb = h2o_grad(q, a, b)
        ang = {
            "CH4": _deg(mp.acos(mpf(-1) / 3)),
            "NH3": _deg(mp.acos((3 * c ** 2 - 1) / 2)),
            "H2O": _deg(mp.acos(2 * X - 1)),
            "C2H4": _deg(psi),
            "CO2": mpf(180),
            "H2S": mpf(90),
        }
        aux = {
            "q": q, "nh3_c": c, "c2h4_s": sC, "h2o_X": X, "h2o_Y": Y,
            "h2o_a": a, "h2o_b": b, "c2h4_psi": psi,
            "disc": {"NH3": D_nh3, "C2H4": D_c2h4, "H2O": D_h2o, "H2O_lone_pair": D_h2o_lone},
            "grad_NH3": abs(nh3_grad(q, theta)),
            "grad_H2O": max(abs(ga), abs(gb)),
            "grad_C2H4": abs(c2h4_grad(q, psi)),
        }
        configs = _configs(q, c, a, b, psi)
    return ang, aux, configs


def _configs(q, c, a, b, psi):
    s = mp.sqrt(1 - c ** 2)
    r3 = mp.sqrt(3)
    tet = [mp.matrix([x, y, z]) / r3 for x, y, z in ((1, 1, 1), (1, -1, -1), (-1, 1, -1), (-1, -1, 1))]
    nh3 = [mp.matrix([0, 0, 1])] + [mp.matrix([s * mp.cos(2 * mp.pi * k / 3), s * mp.sin(2 * mp.pi * k / 3), c])
                                    for k in range(3)]
    h2o = [mp.matrix([mp.sin(a), 0, mp.cos(a)]), mp.matrix([-mp.sin(a), 0, mp.cos(a)]),
           mp.matrix([0, mp.sin(b), -mp.cos(b)]), mp.matrix([0, -mp.sin(b), -mp.cos(b)])]
    h = mp.pi - psi / 2
    c2h4 = [mp.matrix([1, 0, 0]), mp.matrix([mp.cos(h), mp.sin(h), 0]), mp.matrix([mp.cos(h), -mp.sin(h), 0])]
    return {
        "CH4": (tet, [q] * 4),
        "NH3": (nh3, [q ** 3, q, q, q]),
        "H2O": (h2o, [q, q, q ** 3, q ** 3]),
        "C2H4": (c2h4, [q ** 2, q, q]),
    }


# ── full unreduced problem on (S²)^N: analytic gradient and Hessian ──────────
def _dot(u, v):
    return u[0] * v[0] + u[1] * v[1] + u[2] * v[2]


def _cross(u, v):
    return mp.matrix([u[1] * v[2] - u[2] * v[1], u[2] * v[0] - u[0] * v[2], u[0] * v[1] - u[1] * v[0]])


def _norm(u):
    return mp.sqrt(_dot(u, u))


def energy(P, w):
    return mp.fsum(w[i] * w[j] / _norm(P[i] - P[j])
                   for i in range(len(P)) for j in range(i + 1, len(P)))


def _tangent_basis(p):
    # deterministic: cross with the coordinate axis least aligned with p
    k = min(range(3), key=lambda i: abs(p[i]))
    e = mp.matrix([1 if i == k else 0 for i in range(3)])
    t1 = _cross(p, e)
    t1 = t1 / _norm(t1)
    return t1, _cross(p, t1)


def _euclid_grad(P, w):
    N = len(P)
    g = [mp.matrix([0, 0, 0]) for _ in range(N)]
    for i in range(N):
        for j in range(N):
            if i != j:
                d = P[i] - P[j]
                g[i] += -w[i] * w[j] * d / _norm(d) ** 3
    return g


def riemannian_grad(P, w):
    g = _euclid_grad(P, w)
    out = []
    for i, p in enumerate(P):
        t1, t2 = _tangent_basis(p)
        out += [_dot(t1, g[i]), _dot(t2, g[i])]
    return out


def riemannian_hessian(P, w):
    """Hess_R = Bᵀ H_E B − diag(p_i·g_i) on the product of spheres."""
    N = len(P)
    g = _euclid_grad(P, w)
    HE = [[mp.zeros(3, 3) for _ in range(N)] for _ in range(N)]
    for i in range(N):
        for j in range(N):
            if i == j:
                continue
            d = P[i] - P[j]
            r = _norm(d)
            K = w[i] * w[j] * (3 * d * d.T - r ** 2 * mp.eye(3)) / r ** 5
            HE[i][i] += K
            HE[i][j] -= K
    B = [_tangent_basis(p) for p in P]
    H = mp.zeros(2 * N, 2 * N)
    for i in range(N):
        for j in range(N):
            for a_ in range(2):
                for b_ in range(2):
                    v = _dot(B[i][a_], HE[i][j] * B[j][b_])
                    if i == j and a_ == b_:
                        v -= _dot(P[i], g[i])
                    H[2 * i + a_, 2 * j + b_] = v
    return H, B


def _rotation_fields(P, B):
    fields = []
    for axis in ((1, 0, 0), (0, 1, 0), (0, 0, 1)):
        om = mp.matrix(axis)
        v = []
        for i, p in enumerate(P):
            u = _cross(om, p)
            v += [_dot(B[i][0], u), _dot(B[i][1], u)]
        fields.append(mp.matrix(v))
    return fields


def _geodesic(P, B, v, t):
    out = []
    for i, p in enumerate(P):
        u = v[2 * i] * B[i][0] + v[2 * i + 1] * B[i][1]
        n = _norm(u)
        out.append(p if n == 0 else mp.cos(t * n) * p + mp.sin(t * n) * u / n)
    return out


def local_check(P, w):
    grad = riemannian_grad(P, w)
    H, B = riemannian_hessian(P, w)
    evm = mp.eigsy(H, eigvals_only=True)
    ev = sorted(evm[k] for k in range(evm.rows))
    zero_tol, pos_tol = mpf("1e-60"), mpf("1e-6")
    near0 = [e for e in ev if abs(e) < zero_tol]
    others = [e for e in ev if abs(e) >= zero_tol]
    rot_res = max(max(abs((H * r)[k]) for k in range(H.rows)) for r in _rotation_fields(P, B))
    # validate the analytic Hessian along a deterministic geodesic
    v = mp.matrix([mpf(k + 1) / (2 * len(P)) * (-1) ** k for k in range(2 * len(P))])
    h = mpf("1e-25")
    E0 = energy(P, w)
    fd2 = (energy(_geodesic(P, B, v, h), w) - 2 * E0 + energy(_geodesic(P, B, v, -h), w)) / h ** 2
    vHv = (v.T * H * v)[0, 0]
    gmax = max(abs(x) for x in grad)
    ok = (gmax < mpf("1e-80") and len(near0) == 3 and rot_res < zero_tol
          and all(e > pos_tol for e in others) and abs(fd2 - vHv) < mpf("1e-40"))
    return {
        "passed": bool(ok),
        "energy": E0,
        "riemannian_grad_max_abs": gmax,
        "hessian_dim": 2 * len(P),
        "eigenvalues": ev,
        "n_zero_modes": len(near0),
        "rotation_kernel_residual": rot_res,
        "min_nonzero_eigenvalue": min(others),
        "hessian_vs_geodesic_second_difference": abs(fd2 - vHv),
    }


# ── global-minimum certificate (proof; bean qou-0wma) ───────────────────────
def certificate_weights(aux):
    """Closed-form v with Σ v_i p₀_i = 0, in the point order of _configs."""
    c, a, b, psi = aux["nh3_c"], aux["h2o_a"], aux["h2o_b"], aux["c2h4_psi"]
    return {
        "CH4": [mpf(1)] * 4,
        "NH3": [-3 * c, mpf(1), mpf(1), mpf(1)],
        "H2O": [mp.cos(b), mp.cos(b), mp.cos(a), mp.cos(a)],
        "C2H4": [2 * mp.cos(psi / 2), mpf(1), mpf(1)],
    }


def global_certificate(P, w, v):
    """Check the rank-one certificate w_i w_j/|p_i − p_j|³ = μ v_i v_j, Σ v_i p_i = 0."""
    n = len(P)
    balance = max(abs(sum(v[i] * P[i][k] for i in range(n))) for k in range(3))
    ratios = [w[i] * w[j] / (_norm(P[i] - P[j]) ** 3 * v[i] * v[j])
              for i in range(n) for j in range(i + 1, n)]
    mu = ratios[0]
    spread = max(abs(r - mu) for r in ratios) / mu
    tol = mpf("1e-90")
    ok = all(x > 0 for x in v) and mu > 0 and balance < tol and spread < tol
    return {"passed": bool(ok), "v": v, "mu": mu,
            "balance_max_abs": balance, "ratio_relative_spread": spread}


# ── exploratory coarse search (mpmath, 30 dps) ──────────────────────────────
def _halton(n, base):
    f, r = mpf(1), mpf(0)
    while n > 0:
        f /= base
        r += f * (n % base)
        n //= base
    return r


def _start(s, N):
    P = []
    for i in range(N):
        k = 1 + s * N + i
        z = 2 * _halton(k, 2) - 1
        ph = 2 * mp.pi * _halton(k, 3)
        rr = mp.sqrt(1 - z ** 2)
        P.append(mp.matrix([rr * mp.cos(ph), rr * mp.sin(ph), z]))
    return P


def _descend(P, w, max_steps=4000, gtol=mpf("1e-12")):
    N = len(P)

    def tgrad(P):
        g = _euclid_grad(P, w)
        return [g[i] - _dot(P[i], g[i]) * P[i] for i in range(N)]

    def retract(P, G, t):
        return [(P[i] - t * G[i]) / _norm(P[i] - t * G[i]) for i in range(N)]

    E, G, t = energy(P, w), tgrad(P), mpf("0.1")
    for _ in range(max_steps):
        gn = mp.sqrt(mp.fsum(_dot(x, x) for x in G))
        if gn < gtol:
            break
        while True:
            Pn = retract(P, G, t)
            En = energy(Pn, w)
            if En <= E - t * gn ** 2 / 4 or t < mpf("1e-25"):
                break
            t /= 2
        Gn = tgrad(Pn)
        sv = mp.fsum(_dot(Pn[i] - P[i], Pn[i] - P[i]) for i in range(N))
        yv = mp.fsum(_dot(Pn[i] - P[i], Gn[i] - G[i]) for i in range(N))
        P, E, G = Pn, En, Gn
        t = sv / yv if yv > 0 else mpf("0.1")
        t = min(max(t, mpf("1e-6")), mpf(2))
    return E


def coarse_search(w, E_star, n_starts=96):
    with mp.workdps(SEARCH_DPS):
        w = [+x for x in w]
        Es = +E_star
        ends = [_descend(_start(s, len(w)), w) for s in range(n_starts)]
        levels = {}
        for E in ends:
            key = mp.nstr(E, 12)
            levels[key] = levels.get(key, 0) + 1
        lowest = min(ends)
        ok = lowest >= Es - mpf("1e-20") and any(abs(E - Es) < mpf("1e-10") for E in ends)
        return {
            "label": "EXPLORATORY (sampled search, not a proof)",
            "dps": SEARCH_DPS,
            "n_starts": n_starts,
            "starts": "deterministic Halton (bases 2,3) on (S^2)^N",
            "method": "Riemannian gradient descent, Barzilai-Borwein step + backtracking, stop |grad|<1e-12 or 4000 steps",
            "end_energy_levels": dict(sorted(levels.items())),
            "lowest_end_energy": mp.nstr(lowest, 25),
            "symmetric_energy": mp.nstr(Es, 25),
            "lowest_minus_symmetric": mp.nstr(lowest - Es, 5),
            "passed": bool(ok),
        }


def _s(x):
    return fmt(x, dps=SERIAL_DIGITS)


def main() -> None:
    w = WitnessBuilder("molecular-angle-master-table", engine="python")
    ang, aux, configs = solve_all(WORK_DPS)
    ang_hi, _, _ = solve_all(CHECK_DPS)
    with mp.workdps(WORK_DPS):
        stab = max(abs(ang[m] - ang_hi[m]) for m in ang)
        q = aux["q"]

        rows = [
            ("CH4",  "C(2)", "AX4E0", "4× σ(ℓ1,q)", "—", "{s,p}", "sp³ 109.47°", "109.5"),
            ("NH3",  "N(2)", "AX3E1", "3× σ(ℓ1,q)", "1× e⁻(ℓ3,q³)", "{s,p}", "sp³ 109.47°", "107.0"),
            ("H2O",  "O(2)", "AX2E2", "2× σ(ℓ1,q)", "2× e⁻(ℓ3,q³)", "{s,p}", "sp³ 109.47°",
             _NI.entry("ANGLE_H2O_HOH_DEG_TEXTBOOK")["value"]),
            ("C2H4", "C(2)", "AX3", "1× σ²(ℓ2,q²)+2× σ(ℓ1,q)", "—", "{s,p}", "sp² 120°",
             _NI.entry("ANGLE_C2H4_HCH_DEG_TEXTBOOK")["value"]),
            ("CO2",  "C(2)", "AX2", "2× σ²(ℓ2,q²)", "—", "{s,p}", "sp 180°", "180.0"),
            ("H2S",  "S(3)", "AX2E2", "2× σ(ℓ1,q)", "2× e⁻(ℓ3,q³)", "{p}", "pure-p 90°", "92.1"),
        ]
        print("=" * 100)
        print("MASTER molecular bond-angle table — one rule (weight = q^ℓ), no fit, mpmath")
        print(f"  q = {mp.nstr(q, 30)} (proton pin), WORK_DPS = {WORK_DPS}")
        print("=" * 100)
        tbl, misses = {}, {}
        for mol, atom, axe, bonds, lones, act, base, obs in rows:
            pred = ang[mol]
            miss = pred - mpf(obs)
            misses[mol] = miss
            tbl[mol] = {"atom": atom, "AXE": axe, "bonds": bonds, "lones": lones,
                        "active_set": act, "base": base, "predicted_deg": _s(pred),
                        "observed_deg": obs, "miss_deg": _s(miss),
                        "angle": "H–C–H" if mol == "C2H4" else "X–A–X",
                        "equation": EQUATIONS[mol]}
            print(f"  {mol:>5} {axe:>6}  pred {mp.nstr(pred, 25):>28}°  obs {obs:>6}°  "
                  f"miss {mp.nstr(miss, 6)}°")
        second = ["CH4", "NH3", "H2O", "C2H4", "CO2"]
        mm = max(abs(misses[m]) for m in second)

        print("\nGlobal-minimum check (A): full (S²)^N Hessian at WORK_DPS")
        local = {}
        for mol, (P, wt) in configs.items():
            r = local_check(P, wt)
            local[mol] = r
            print(f"  {mol:>5}: grad {mp.nstr(r['riemannian_grad_max_abs'], 3)}  zero modes {r['n_zero_modes']}  "
                  f"min λ≠0 {mp.nstr(r['min_nonzero_eigenvalue'], 10)}  rot-kernel {mp.nstr(r['rotation_kernel_residual'], 3)}  "
                  f"FD {mp.nstr(r['hessian_vs_geodesic_second_difference'], 3)}  -> {'PASS' if r['passed'] else 'FAIL'}")
    print("\nGlobal-minimum certificate (C): proof, WORK_DPS")
    certs = {}
    with mp.workdps(WORK_DPS):
        vs = certificate_weights(aux)
        for mol, (P, wt) in configs.items():
            r = global_certificate(P, wt, vs[mol])
            certs[mol] = r
            print(f"  {mol:>5}: v {[mp.nstr(x, 12) for x in r['v']]}  mu {mp.nstr(r['mu'], 20)}  "
                  f"balance {mp.nstr(r['balance_max_abs'], 3)}  spread {mp.nstr(r['ratio_relative_spread'], 3)}  "
                  f"-> {'PASS' if r['passed'] else 'FAIL'}")
    print("\nGlobal-minimum check (B): EXPLORATORY coarse search, 30 dps")
    search = {}
    for mol, (P, wt) in configs.items():
        r = coarse_search(wt, local[mol]["energy"])
        search[mol] = r
        print(f"  {mol:>5}: levels {r['end_energy_levels']}  lowest−E* {r['lowest_minus_symmetric']}  "
              f"-> {'PASS' if r['passed'] else 'FAIL'}", flush=True)

    with mp.workdps(WORK_DPS):
        w.set_description(
            "Master molecular bond-angle table. One rule: symmetric-block domain "
            "weight = q^ℓ (single σ→q, double σ²→q², lone e⁻→q³). Per-molecule "
            "inputs: AX_nE_m domain counts + hybridisation base. Angles are roots of "
            "closed-form roots of explicit cubics over Q(q) (real Cardano; stated "
            "in data.equations), evaluated with mpmath at 100 dps and serialized at 80 significant digits; no "
            "float64, no random optimiser. The symmetric points are checked as local "
            "minima of the full unreduced problem by an 80-dps Hessian (positive "
            "definite modulo rotations) and, exploratorily, by a deterministic coarse "
            "search. Global minimality is proved by a rank-one Gram certificate (part C). No angle fitted."
        )
        w.set_content_block("prop:symmetric-block-domain-weight")
        w.add_parameter("q", _s(q))
        w.add_parameter("q_pin", "proton: qou_substrate.constants.q_at(dps)")
        w.add_parameter("work_dps", WORK_DPS)
        w.add_parameter("check_dps", CHECK_DPS)
        w.add_parameter("serialized_significant_digits", SERIAL_DIGITS)
        w.add_data("equations", EQUATIONS)
        w.add_data("table", tbl)
        w.add_data("second_row_max_abs_miss_deg", _s(mm))
        w.add_data("reduced_solution", {
            "method": "real Cardano closed form of each cubic (sqrt and cbrt only); no root-finding",
            "NH3_c": _s(aux["nh3_c"]),
            "C2H4_s_sin_psi_over_4": _s(aux["c2h4_s"]),
            "H2O_X_cos2_half_HOH": _s(aux["h2o_X"]),
            "H2O_Y_cos2_b": _s(aux["h2o_Y"]),
            "H2O_lone_lone_deg": _s(_deg(2 * aux["h2o_b"])),
            "C2H4_psi_rad": _s(aux["c2h4_psi"]),
            "cardano_D_positive_one_real_root": {k: mp.nstr(v, 20) for k, v in aux["disc"].items()},
            "gradient_residual_NH3": mp.nstr(aux["grad_NH3"], 5),
            "gradient_residual_H2O": mp.nstr(aux["grad_H2O"], 5),
            "gradient_residual_C2H4": mp.nstr(aux["grad_C2H4"], 5),
            "max_abs_angle_diff_100_vs_120_dps": mp.nstr(stab, 5),
        })
        w.add_data("global_minimum_check", {
            "A_local_full_problem_hessian": {
                m: {"passed": r["passed"], "energy": _s(r["energy"]),
                    "riemannian_grad_max_abs": mp.nstr(r["riemannian_grad_max_abs"], 5),
                    "hessian_dim": r["hessian_dim"], "n_zero_modes": r["n_zero_modes"],
                    "rotation_kernel_residual": mp.nstr(r["rotation_kernel_residual"], 5),
                    "min_nonzero_eigenvalue": mp.nstr(r["min_nonzero_eigenvalue"], 20),
                    "eigenvalues": [mp.nstr(e, 20) for e in r["eigenvalues"]],
                    "hessian_vs_geodesic_second_difference": mp.nstr(r["hessian_vs_geodesic_second_difference"], 5)}
                for m, r in local.items()},
            "B_coarse_search_EXPLORATORY": search,
            "C_global_certificate_PROOF": {
                m: {"passed": r["passed"], "v": [_s(x) for x in r["v"]], "mu": _s(r["mu"]),
                    "balance_max_abs": mp.nstr(r["balance_max_abs"], 5),
                    "ratio_relative_spread": mp.nstr(r["ratio_relative_spread"], 5)}
                for m, r in certs.items()},
            "C_method": ("Rank-one Gram certificate: mu >= 0, v with sum v_i p_i = 0 and "
                         "w_i w_j / |p_i - p_j|^3 = mu v_i v_j (i != j). The identity "
                         "2E(p) - 2E(p0) = sum_{i!=j} w_i w_j (d-e)^2 (d+2e)/(2 d e^3) + mu |sum v_i p_i|^2 "
                         "proves p0 is the global minimum over all collision-free unit-vector "
                         "configurations, unique up to isometry. Lean: "
                         "folio/quantum-observable-universe/molecular-construction/weighted-repulsion-global-minimum.lean "
                         "(QOU.Molecular.pairEnergy_global_min, QOU.Molecular.pairEnergy_eq_imp_dist_eq)."),
            "statement": ("Each symmetric stationary point is the GLOBAL minimum of the full "
                          "energy on (S^2)^N (indeed on any sphere), unique up to isometry: PROVED "
                          "by the rank-one Gram certificate (part C, Lean theorem + 100-dps check of "
                          "the closed-form certificate). Part A (80-dps Hessian, strict local minimum "
                          "mod rotations) and part B (exploratory coarse search) are consistent "
                          "cross-checks."),
        })
        w.add_assertion(
            "all second-row angles (sp/sp²/sp³, single+double bonds) within 1°",
            computed=bool(mm < 1), expected=True,
            source="one q^ℓ rule + domain counts + hybridisation base, no fit",
        )
        w.add_assertion(
            "angles stable between 100 and 120 dps to 1e-85 deg",
            computed=bool(stab < mpf("1e-85")), expected=True,
            source="solve_all(100) vs solve_all(120)",
        )
        w.add_assertion(
            "each cubic has exactly one real root at the pin (Cardano D > 0)",
            computed=all(v > 0 for v in aux["disc"].values()), expected=True,
            source="cardano_real_root: D = (r/2)^2 + (p/3)^3 of the depressed cubic",
        )
        w.add_assertion(
            "closed forms satisfy the analytic gradient conditions dE = 0 to 1e-90",
            computed=bool(max(aux["grad_NH3"], aux["grad_H2O"], aux["grad_C2H4"]) < mpf("1e-90")),
            expected=True,
            source="nh3_grad, h2o_grad (both partials), c2h4_grad at the Cardano roots",
        )
        w.add_assertion(
            "(A) every symmetric point is a strict local minimum mod rotations of the full problem (80-dps Hessian)",
            computed=all(r["passed"] for r in local.values()), expected=True,
            source="analytic Riemannian Hessian on (S^2)^N, mp.eigsy",
        )
        w.add_assertion(
            "(C) every symmetric point carries a rank-one global-minimum certificate (proof of global minimality)",
            computed=all(r["passed"] for r in certs.values()), expected=True,
            source="global_certificate: v_i > 0, |sum v_i p_i| < 1e-90, w_i w_j/(e^3 v_i v_j) = mu to 1e-90; "
                   "Lean QOU.Molecular.pairEnergy_global_min",
        )
        w.add_assertion(
            "(B, EXPLORATORY) coarse search finds no configuration below the symmetric point",
            computed=all(r["passed"] for r in search.values()), expected=True,
            source="96 Halton starts per molecule, 30-dps mpmath descent",
        )
    # The builder's default block records the library's 70/60 settings; this
    # producer computes at WORK_DPS and writes SERIAL_DIGITS, so say so.
    w.save(extra={"precisionMetadata": {
        "compute_dps": WORK_DPS,
        "output_dps": SERIAL_DIGITS,
        "guard_digits": WORK_DPS - SERIAL_DIGITS,
        "truncation_bound": f"1e-{SERIAL_DIGITS}",
    }})
    print("\nDone. Witness saved (molecular-angle-master-table).")


if __name__ == "__main__":
    main()

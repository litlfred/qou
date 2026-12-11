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

ARITHMETIC (owner, 2026-12-10: "no float64"). mpmath only, no numpy/scipy, no
random search. Domains are unit vectors p_i on S² with weights w_i; the energy
is E = Σ_{i<j} w_i w_j / |p_i − p_j|. Each molecule's symmetric stationary point
is the root of a CLOSED-FORM stationarity equation (analytic derivative, no
finite differences), solved by mpmath.findroot / polyroots at WORK_DPS = 100
and serialized at 80 significant digits after a 100-vs-120-dps stability check.
q is the proton pin q_at(dps) (manifest group physical_proton).

  CH₄  (T_d, four weight-q domains): cos θ = −1/3, θ = arccos(−1/3). Exact.
  NH₃  (C_3v; lone pair q³ on the axis, three q-bonds at polar angle θ from it,
       c = cos θ): E(θ) = √3 q²/sin θ + 3 q⁴/√(2 − 2c);
       dE/dθ = 0 ⇔ the CUBIC  3 q⁴ (1 + c)³ = 8 c²  with −1 < c < 0
       (squaring is undone by the sign condition c < 0; the gradient root is
       solved too and must agree);  cos(H–N–H) = (3c² − 1)/2.
  H₂O  (C_2v; bonds (±sin a, 0, cos a), lone pairs (0, ±sin b, −cos b)):
       E(a, b) = q²/(2 sin a) + q⁶/(2 sin b) + 4 q⁴/√(2 + 2 cos a cos b);
       ∂E/∂a = −q² cos a/(2 sin² a) + 4 q⁴ sin a cos b/(2 + 2 cos a cos b)^{3/2} = 0,
       ∂E/∂b = −q⁶ cos b/(2 sin² b) + 4 q⁴ cos a sin b/(2 + 2 cos a cos b)^{3/2} = 0;
       H–O–H = 2a.
  C₂H₄ (planar C_2v; C=C weight q² opposite, two C–H weight q, ψ = H–C–H):
       E(ψ) = q²/(2 sin(ψ/2)) + q³/cos(ψ/4);
       dE/dψ = 0 ⇔ −q² cos(ψ/2)/(4 sin²(ψ/2)) + q³ sin(ψ/4)/(4 cos²(ψ/4)) = 0.
  CO₂ (sp, 180°) and H₂S (pure-p, 90°) are set by the hybridisation base, not by
  a minimisation; they are exact by the rule.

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
    "NH3": "C_3v, lone pair on axis, c = cos(bond polar angle from lone pair): 3 q^4 (1+c)^3 = 8 c^2, -1<c<0; cos(HNH) = (3c^2-1)/2",
    "H2O": "C_2v, bonds (+-sin a,0,cos a), lones (0,+-sin b,-cos b): E = q^2/(2 sin a) + q^6/(2 sin b) + 4 q^4/sqrt(2+2 cos a cos b); dE/da = dE/db = 0; HOH = 2a",
    "C2H4": "planar C_2v, psi = HCH: E = q^2/(2 sin(psi/2)) + q^3/cos(psi/4); dE/dpsi = 0",
    "CO2": "sp base: 180 (exact by the rule)",
    "H2S": "pure-p base: 90 (exact by the rule)",
}


def _deg(x):
    return x * 180 / mp.pi


# ── closed-form stationary points ───────────────────────────────────────────
def nh3_cubic_c(q):
    """Unique root of 3q⁴(1+c)³ − 8c² in (−1, 0)."""
    q4 = q ** 4
    roots = mp.polyroots([3 * q4, 9 * q4 - 8, 9 * q4, 3 * q4],
                         maxsteps=500, extraprec=4 * mp.mp.prec)
    tiny = mpf(10) ** (-(mp.mp.dps - 10))
    cs = [r.real for r in roots if abs(mp.im(r)) < tiny and -1 < r.real < 0]
    if len(cs) != 1:
        raise RuntimeError(f"NH3 cubic: expected one root in (-1,0), got {roots}")
    return mp.findroot(lambda c: 3 * q4 * (1 + c) ** 3 - 8 * c ** 2, cs[0])


def nh3_gradient_theta(q):
    """Root of dE/dθ with θ the polar angle from the lone pair."""
    def g(t):
        c, s = mp.cos(t), mp.sin(t)
        return -mp.sqrt(3) * q ** 2 * c / s ** 2 - 3 * q ** 4 * s / (2 - 2 * c) ** (mpf(3) / 2)
    return mp.findroot(g, mpf("1.94"))


def h2o_ab(q):
    def F(a, b):
        r = (2 + 2 * mp.cos(a) * mp.cos(b)) ** (mpf(3) / 2)
        return [-q ** 2 * mp.cos(a) / (2 * mp.sin(a) ** 2) + 4 * q ** 4 * mp.sin(a) * mp.cos(b) / r,
                -q ** 6 * mp.cos(b) / (2 * mp.sin(b) ** 2) + 4 * q ** 4 * mp.cos(a) * mp.sin(b) / r]
    a, b = mp.findroot(F, (mpf("0.91"), mpf("1.0")))
    return a, b, max(abs(v) for v in F(a, b))


def c2h4_psi(q):
    def g(psi):
        return (-q ** 2 * mp.cos(psi / 2) / (4 * mp.sin(psi / 2) ** 2)
                + q ** 3 * mp.sin(psi / 4) / (4 * mp.cos(psi / 4) ** 2))
    psi = mp.findroot(g, mpf("2.05"))
    return psi, abs(g(psi))


def solve_all(dps):
    """All angles (degrees) + configurations + reduced residuals at `dps`."""
    with mp.workdps(dps):
        q = q_at(dps)
        c = nh3_cubic_c(q)
        th = nh3_gradient_theta(q)
        a, b, res_h2o = h2o_ab(q)
        psi, res_c2h4 = c2h4_psi(q)
        res_nh3 = abs(3 * q ** 4 * (1 + c) ** 3 - 8 * c ** 2)
        ang = {
            "CH4": _deg(mp.acos(mpf(-1) / 3)),
            "NH3": _deg(mp.acos((3 * c ** 2 - 1) / 2)),
            "H2O": _deg(2 * a),
            "C2H4": _deg(psi),
            "CO2": mpf(180),
            "H2S": mpf(90),
        }
        aux = {
            "q": q, "nh3_c": c, "nh3_theta_grad": th, "nh3_c_minus_cos_theta_grad": abs(c - mp.cos(th)),
            "h2o_a": a, "h2o_b": b, "c2h4_psi": psi,
            "residual_NH3_cubic": res_nh3, "residual_H2O_grad": res_h2o,
            "residual_C2H4_grad": res_c2h4,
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
            "closed-form stationarity equations (stated in data.equations), solved "
            "with mpmath at 100 dps and serialized at 80 significant digits; no "
            "float64, no random optimiser. The symmetric points are checked as local "
            "minima of the full unreduced problem by an 80-dps Hessian (positive "
            "definite modulo rotations) and, exploratorily, by a deterministic coarse "
            "search. No angle fitted."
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
            "NH3_c_cubic_root": _s(aux["nh3_c"]),
            "NH3_cos_theta_from_gradient_root": _s(mp.cos(aux["nh3_theta_grad"])),
            "NH3_cubic_vs_gradient_abs_diff": mp.nstr(aux["nh3_c_minus_cos_theta_grad"], 5),
            "H2O_a_rad": _s(aux["h2o_a"]), "H2O_b_rad": _s(aux["h2o_b"]),
            "H2O_lone_lone_deg": _s(_deg(2 * aux["h2o_b"])),
            "C2H4_psi_rad": _s(aux["c2h4_psi"]),
            "residual_NH3_cubic": mp.nstr(aux["residual_NH3_cubic"], 5),
            "residual_H2O_grad": mp.nstr(aux["residual_H2O_grad"], 5),
            "residual_C2H4_grad": mp.nstr(aux["residual_C2H4_grad"], 5),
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
            "statement": ("Each symmetric stationary point is a critical point of the full "
                          "unreduced energy on (S^2)^N with Hessian positive definite modulo the "
                          "3 rotations (80-dps, part A): a strict local minimum up to rotation. "
                          "Global minimality is supported, not proved, by the exploratory "
                          "deterministic coarse search (part B)."),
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
            "NH3 cubic root equals the dE/dtheta root to 1e-85",
            computed=bool(aux["nh3_c_minus_cos_theta_grad"] < mpf("1e-85")), expected=True,
            source="polyroots + findroot on 3q^4(1+c)^3=8c^2 vs findroot on dE/dtheta",
        )
        w.add_assertion(
            "(A) every symmetric point is a strict local minimum mod rotations of the full problem (80-dps Hessian)",
            computed=all(r["passed"] for r in local.values()), expected=True,
            source="analytic Riemannian Hessian on (S^2)^N, mp.eigsy",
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

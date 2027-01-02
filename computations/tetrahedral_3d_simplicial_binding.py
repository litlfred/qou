#!/usr/bin/env python3
# polynomial_q_not_applicable: Archimedean nuclear binding & rest-mass evaluator at proton-pinned q_0.
"""Production 3D q-tetrahedral and equatorial-belt simplicial nuclear binding evaluator.

Evaluates the zero-fit three-dimensional face-centered cubic (`Lambda_FCC`) q-tetrahedral
electrical-Stokes + Turaev-Viro hinge + Borromean equatorial-belt simplicial binding
functional across the nuclide chart (`A >= 2`, `Z = 0..118`) strictly in arbitrary-precision
`mpmath` arithmetic (`>= 85 dps`, zero `float64`, zero fitted parameters beyond the three
physical calibration inputs `(m_e, m_p/m_e <-> q_0, m_pi)`).

Mathematical & Lean backing:
  - `QOU.Nuclear.ThreeDimTetrahedralVsOneDimChainSaturation`:
    `alphaTetrahedron_simplicial_counts`, `fccUnitCubeHinge_combinatorics`,
    `threeDimTetrahedralCluster_saturation`,
    `shermanMorrisonSpectralCushion_and_qtet_enclosures`,
    `beltFolding_magic_closures_and_alpha_kink`.
  - `QOU.MassTheory.MTower.SpectralLoopCurrentBridge`:
    activated (`k >= 1`) holonomy loop-current cubic spectral-pole multiplier
    `q_0 * M_1(q_0^{-1}) = (1 + q_0) / hbar_q^3` (`hbar_q = 1 - q_0^{-1}`).
  - `QOU.Nuclear.CoulombShellShapeFactor`:
    dilation-invariant Jackson-lattice `0s` Hahn-Exton q-Hankel electrostatic shape factor `f_s(q_0)`.
  - `ToricConicOpt.FusionResonance` (`nTait`):
    3-quark-strand vertex port-sharing capacity `cap(v) = min(1, 3 / deg(v))`.
"""
from __future__ import annotations

from collections import Counter
from fractions import Fraction
from functools import lru_cache
import mpmath as mp


# ── Exact radicals (2026-12-04, milestone qou-sdx0) ──────────────────────
# A radical id names the real number r^(1/k) (k = 1: r itself), r = p/q ∈ Q_{>0} in lowest
# terms; ids are interned small ints so exact counting stays cheap.  Integer
# combinations of radicals are evaluated with Arb balls (python-flint) whose
# radius is a proof, then rounded once to the working precision.
# Port budget of a vertex cap, min(1, CAP_PORTS/deg) (Conditional "per-nucleon
# port budget", owner card 2026-12-04).  Probes vary it by rebinding this name.
CAP_PORTS = 3

_RADICAL_IDS: dict = {}
_RADICALS: list = []
_RADICAL_BALLS: dict = {}
_RADICAL_MPF: dict = {}


def radical_id(k: int, p: int, q: int) -> int:
    """Interned id of (p/q)^(1/k)."""
    from math import gcd
    g = gcd(p, q)
    key = (k, p // g, q // g)
    rid = _RADICAL_IDS.get(key)
    if rid is None:
        rid = len(_RADICALS)
        _RADICALS.append(key)
        _RADICAL_IDS[key] = rid
    return rid


def _radical_ball(rid: int, prec: int):
    from flint import arb, fmpq
    hit = _RADICAL_BALLS.get((rid, prec))
    if hit is None:
        k, p, q = _RADICALS[rid]
        x = arb(fmpq(p, q))
        hit = x if k == 1 else x.sqrt() if k == 2 else x.root(k)
        _RADICAL_BALLS[(rid, prec)] = hit
    return hit


def radical_sum_ball(counts, prec: int):
    """Σ n_id · radical(id) as an Arb ball at ``prec`` bits (exact integer counts)."""
    from flint import arb
    acc = arb(0)
    for rid, n in counts.items():
        if n:
            acc += n * _radical_ball(rid, prec)
    return acc


def radical_sum(counts) -> mp.mpf:
    """Σ n_id · radical(id), certified to the working precision."""
    from flint import arb, ctx
    from qou_substrate.exact import _certified, ball_to_mpf

    items = [(rid, n) for rid, n in counts.items() if n]
    if not items:
        return mp.mpf(0)

    def build():
        acc = arb(0)
        prec = ctx.prec
        for rid, n in items:
            acc += n * _radical_ball(rid, prec)
        return acc

    return ball_to_mpf(_certified(build, mp.mp.dps), mp.mp.dps)


def radical_mpf(rid: int) -> mp.mpf:
    """The radical as an mpf, certified to the working precision (cached)."""
    key = (rid, mp.mp.dps)
    v = _RADICAL_MPF.get(key)
    if v is None:
        v = radical_sum({rid: 1})
        _RADICAL_MPF[key] = v
    return v


def _hahn_exton_raw(
    nu: mp.mpf, x: mp.mpf, q_sq: mp.mpf, prefactor: mp.mpf | None = None
) -> mp.mpf:
    """Evaluate J_nu(x; Q) via the exact Hahn-Exton q-Bessel series in active workdps.

    `prefactor`, when given, is (Q^{nu+1}; Q)_inf / (Q; Q)_inf, which does not depend on x;
    see `_qp_ratio`. When None it is computed here (the reference path)."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    a = q_sq ** (nu + one)
    s = mp.mpf(0)
    t = one
    qk = one
    tiny = mp.mpf(10) ** (-(mp.mp.dps - 10))
    while True:
        s += t
        qprev = qk
        qk *= q_sq
        t_next = -qk * x * x / ((one - a * qprev) * (one - qk)) * t
        if abs(t_next) <= abs(t) / two and abs(t_next) < tiny * max(abs(s), tiny):
            s += t_next
            break
        t = t_next
    if prefactor is None:
        prefactor = mp.qp(a, q_sq) / mp.qp(q_sq, q_sq)
    return (x**nu) * prefactor * s


_QP_RATIO_CACHE: dict[tuple[str, str], tuple[int, mp.mpf]] = {}


def _qp_ratio(nu: mp.mpf, step_str: str) -> mp.mpf:
    """(Q^{nu+1}; Q)_inf / (Q; Q)_inf at Q = (1/step)^2, cached per (nu, step).

    It is the same number for every lattice point k, so it is computed once at the highest
    working precision requested so far and rounded to the active precision on reuse.
    Rounding a more precise value only removes error, so the result agrees with a fresh
    evaluation to the active precision."""
    key = (mp.nstr(nu, 30), step_str)
    hit = _QP_RATIO_CACHE.get(key)
    if hit is None or hit[0] < mp.mp.dps:
        p = mp.mpf(1) / mp.mpf(step_str)
        q_sq = p * p
        val = mp.qp(q_sq ** (nu + 1), q_sq) / mp.qp(q_sq, q_sq)
        hit = (mp.mp.dps, val)
        _QP_RATIO_CACHE[key] = hit
    return +hit[1]


def hahn_exton_on_lattice(nu: mp.mpf, k: int, step_str: str) -> mp.mpf:
    """Evaluate J_nu(p^k; p^2) at p = 1/step with dynamic guard precision for k < 0."""
    one = mp.mpf(1)
    extra = int(mp.ceil(mp.mpf(k * k) * mp.log10(mp.mpf(step_str)))) + 20 if k < 0 else 20
    with mp.workdps(mp.mp.dps + extra):
        p = one / mp.mpf(step_str)
        return +_hahn_exton_raw(
            mp.mpf(nu), p**k, p * p, prefactor=_qp_ratio(mp.mpf(nu), step_str)
        )


def concentric_shell_shape_factor(radii: list[mp.mpf], weights: list[mp.mpf]) -> mp.mpf:
    """Return dilation-invariant electrostatic shape factor f = E * r_rms (`CoulombShellShapeFactor`)."""
    two = mp.mpf(2)
    pairs = sorted(zip(radii, weights))
    tot = mp.fsum(w for _, w in pairs)
    norm_pairs = [(r, w / tot) for r, w in pairs]
    e_sum = mp.mpf(0)
    inner = mp.mpf(0)
    for r, w in norm_pairs:
        e_sum += (w / r) * (w / two + inner)
        inner += w
    rms = mp.sqrt(mp.fsum(w * r * r for r, w in norm_pairs))
    return e_sum * rms


def _k2_slot1_balls(qf: Fraction) -> dict:
    """Arb enclosures of the slot-1 K_2 invariants at the rational point q = qf
    (caller sets ``ctx.prec``).  The same formulas as the historical mpmath
    body; every operation is ball arithmetic, the only infinite object (the
    log-tower f(x) = h·Σ_{k≥0} log1p(x·q^{-1-2k})) is summed until its terms
    are below 2^-(prec+16) and the rest is added as a ball [0, R] with the
    proved bound R = t_K/(1 − q^{-2}) (log1p(t) ≤ t, geometric decay)."""
    from flint import arb, ctx, fmpq

    q_w = arb(fmpq(qf.numerator, qf.denominator))
    zero, one, two, four = arb(0), arb(1), arb(2), arb(4)
    h = q_w - one / q_w

    @lru_cache(maxsize=None)
    def qint(m: int):
        return (q_w**m - q_w ** (-m)) / h

    @lru_cache(maxsize=None)
    def qfact(m: int):
        out = one
        for idx in range(1, m + 1):
            out *= qint(idx)
        return out

    def _tri(a: int, b: int, c: int) -> bool:
        return (a + b + c) % 2 == 0 and abs(a - b) <= c <= a + b

    def _delta(a: int, b: int, c: int):
        return (
            qfact((a + b - c) // 2)
            * qfact((a - b + c) // 2)
            * qfact((-a + b + c) // 2)
            / qfact((a + b + c) // 2 + 1)
        ).sqrt()

    @lru_cache(maxsize=None)
    def sixj(j1, j2, j3, j4, j5, j6):
        if not (_tri(j1, j2, j3) and _tri(j1, j5, j6) and _tri(j4, j2, j6) and _tri(j4, j5, j3)):
            return zero
        a1, a2 = (j1 + j2 + j3) // 2, (j1 + j5 + j6) // 2
        a3, a4 = (j4 + j2 + j6) // 2, (j4 + j5 + j3) // 2
        b1, b2, b3 = (j1 + j2 + j4 + j5) // 2, (j2 + j3 + j5 + j6) // 2, (j3 + j1 + j6 + j4) // 2
        s_ = zero
        for t in range(max(a1, a2, a3, a4), min(b1, b2, b3) + 1):
            term = qfact(t + 1) / (
                qfact(t - a1) * qfact(t - a2) * qfact(t - a3) * qfact(t - a4)
                * qfact(b1 - t) * qfact(b2 - t) * qfact(b3 - t)
            )
            s_ += -term if t % 2 else term
        return _delta(j1, j2, j3) * _delta(j1, j5, j6) * _delta(j4, j2, j6) * _delta(j4, j5, j3) * s_

    def lam1(c: int, sign: int):
        v = q_w ** arb(fmpq(c * (c + 2), 4))
        if ((2 - c) // 2) % 2:
            v = -v
        return v if sign == 1 else one / v

    @lru_cache(maxsize=None)
    def paths1(n: int):
        ps = [(1,)]
        for _ in range(n - 1):
            ps = [p + (j,) for p in ps for j in range(abs(p[-1] - 1), p[-1] + 2, 2)]
        out: dict = {}
        for p in ps:
            out.setdefault(p[-1], []).append(p)
        return out

    @lru_cache(maxsize=None)
    def op_mat(n: int, g: int, sign: int, j_tot: int):
        plist = paths1(n)[j_tot]
        d = len(plist)
        idx = {p: i for i, p in enumerate(plist)}
        mat = [[zero for _ in range(d)] for _ in range(d)]
        if g == 0:
            for i, p in enumerate(plist):
                mat[i][i] = lam1(p[1], sign)
        else:
            for i, p in enumerate(plist):
                a, e, jr = p[g - 1], p[g], p[g + 1]
                for e2 in range(abs(a - 1), a + 2, 2):
                    if not _tri(e2, 1, jr):
                        continue
                    p2 = p[:g] + (e2,) + p[g + 1:]
                    if p2 not in idx:
                        continue
                    val = zero
                    for c in (0, 2):
                        if not _tri(a, c, jr):
                            continue
                        ph = -one if ((a + 2 + jr) // 2) % 2 else one
                        u1 = ph * (qint(e2 + 1) * qint(c + 1)).sqrt() * sixj(a, 1, e2, 1, jr, c)
                        u0 = ph * (qint(e + 1) * qint(c + 1)).sqrt() * sixj(a, 1, e, 1, jr, c)
                        val += u1 * lam1(c, sign) * u0
                    mat[idx[p2]][i] = val
        return mat

    kp = (qint(3) * lam1(2, 1) + qint(1) * lam1(0, 1)) / qint(2)
    km = (qint(3) * lam1(2, -1) + qint(1) * lam1(0, -1)) / qint(2)
    a_fr = one / (kp * km).sqrt()
    b_fr = (km / kp).sqrt()
    step = q_w ** (-2)
    floor = arb(2) ** (-(ctx.prec + 16))

    def f_tower(x):
        tot, t = zero, x / q_w
        while not (t < floor):
            tot += t.log1p()
            t *= step
        # proved tail: Σ_{k≥K} log1p(t_k) ∈ [0, t_K/(1 − q^{-2})]
        tail = t / (one - step)
        return h * (tot + arb(0).union(tail))

    f1 = f_tower(one)

    def eval_word_m1(n: int, gens_signs, w_fn):
        an, a2n = a_fr**n, a_fr ** (2 * n)
        one_sum = tr_w_sum = tr_dw_sum = zero
        for j_tot, plist in paths1(n).items():
            wj = w_fn(j_tot)
            if wj.is_zero():
                continue
            d = len(plist)
            cur = [[one if r == c else zero for c in range(d)] for r in range(d)]
            for g, sgn in gens_signs:
                scale = b_fr if sgn == 1 else (one / b_fr)
                m_op = op_mat(n, g, 1 if sgn == 1 else -1, j_tot)
                nxt = [[zero for _ in range(d)] for _ in range(d)]
                for r in range(d):
                    for k in range(d):
                        if m_op[r][k].is_zero():  # structural zero only (exact)
                            continue
                        v_rk = scale * m_op[r][k]
                        for c in range(d):
                            nxt[r][c] += v_rk * cur[k][c]
                cur = nxt
            one_sum += wj * d
            tr_w_sum += wj * an * sum((cur[i][i] for i in range(d)), zero)
            tr_dw_sum += wj * a2n * sum((cur[r][c] * cur[r][c] for r in range(d) for c in range(d)), zero)
        r_val = one_sum * tr_dw_sum / (tr_w_sum * tr_w_sum)
        return f_tower(one / r_val) - f1

    w_nuc = [(0, 1), (1, -1)] * 3
    w_k2_appended = [(0, 1), (1, -1)] * 3 + [(3, 1), (4, -1)] * 3 + [(2, 1), (3, -1)] * 3
    w_p2_chain = [(0, 1), (1, -1)] * 3 + [(2, 1), (3, -1)] * 3 + [(3, 1), (4, -1)] * 3

    markov_fn = lambda j: qint(j + 1)
    weight_w0 = lambda j: one if (j >= 0 and j % 2 == 0) else zero
    weight_w1 = lambda j: one if (j >= 1 and (j - 1) % 2 == 0) else zero
    weight_w2 = lambda j: one if (j >= 2 and (j - 2) % 2 == 0) else zero

    m1_nuc_markov = eval_word_m1(3, w_nuc, markov_fn)
    m1_nuc_weight = eval_word_m1(3, w_nuc, weight_w1)
    b1_k2_markov = two * m1_nuc_markov - eval_word_m1(6, w_k2_appended, markov_fn)
    b1_p2_weight_pn = two * m1_nuc_weight - eval_word_m1(6, w_p2_chain, weight_w0)
    b1_p2_weight_like = two * m1_nuc_weight - eval_word_m1(6, w_p2_chain, weight_w2)
    return {
        "b1_k2_markov": b1_k2_markov,
        "b1_p2_weight_pn": b1_p2_weight_pn,
        "b1_p2_weight_like": b1_p2_weight_like,
        "w_like_over_pn": b1_p2_weight_like / b1_p2_weight_pn,
    }


def _rel_ok(b, dps: int) -> bool:
    """Ball certifies ``dps`` digits (relative, or absolute near zero)."""
    from flint import arb
    if not b.is_finite():
        return False
    tol = arb(10) ** (-(dps + 5))
    if b.contains(0):
        return bool(b.rad() <= tol.lower())
    return bool(b.rad() <= (abs(b) * tol).lower())


def compute_k2_slot1_invariants(q: mp.mpf, work_dps: int = 95) -> dict[str, mp.mpf]:
    """Exact quantum-6j recoupling slot-1 K_2 invariants on 6-strand V^3 nucleons.

    EXACT (2026-12-04, milestone qou-sdx0): q is read as the rational it is,
    the invariants are algebraic in q^{1/4} (6j symbols, square roots of
    q-integers) except the log-tower, which is a series with a proved tail;
    everything is one Arb computation whose radius is a proof (see
    `_k2_slot1_balls`).  Returned mpfs carry max(mp.dps, work_dps) digits."""
    from flint import ctx
    from qou_substrate.exact import _bits, ball_to_mpf, to_fraction

    dps = max(mp.mp.dps, work_dps)
    qf = to_fraction(q)
    prec = _bits(dps) + 64
    for _ in range(6):
        with ctx.workprec(prec):
            balls = _k2_slot1_balls(qf)
            ok = all(_rel_ok(b, dps) for b in balls.values())
        if ok:
            return {k: ball_to_mpf(b, dps) for k, b in balls.items()}
        prec *= 2
    raise ArithmeticError("slot-1 invariants: could not certify the requested digits")


def _form_b_alpha_ball(qf: Fraction):
    """Certified Form-B root at the rational q = qf (caller sets ctx.prec)."""
    from flint import arb, fmpq
    from qou_substrate.exact import certified_poly_root
    qb = arb(fmpq(qf.numerator, qf.denominator))
    h = qb - 1 / qb
    q9 = (qb**9 - qb ** (-9)) / h
    q10 = (qb**10 - qb ** (-10)) / h
    pi = arb.pi()
    t_term = qb * q9 * q10 + 2 / (3 * pi)
    h_term = ((qb**2 - qb ** (-2)) / h) / (8 * pi)
    a0 = (-t_term + (t_term * t_term + 4 * h_term).sqrt()) / (2 * h_term)
    coeffs = [arb(-1), t_term, h_term, -h_term * h * h]
    return certified_poly_root(coeffs, a0.mid(), abs(a0).upper() * arb(2) ** -20)


def solve_form_b_alpha(q: mp.mpf) -> mp.mpf:
    """QOU Form-B Bring-Schwinger cubic for alpha_EM(q), as a certified cut.

        −H·h²·a³ + H·a² + T·a − 1 = 0,   T = q[9][10] + 2/(3π),  H = [2]·... /(8π)

    T and H lie in Q(q) + Q(q)/π, so the root is algebraic over Q(q, 1/π).  The
    quadratic root (h² term dropped) seeds an isolating interval; interval
    Newton on Arb balls proves the simple root in it (was: 50 mpmath Newton
    steps).  q is read as the rational it is; result at the active mp.dps."""
    from flint import arb, ctx, fmpq
    from qou_substrate.exact import _certified, ball_to_mpf, certified_poly_root, to_fraction

    qf = to_fraction(q)
    return ball_to_mpf(_certified(lambda: _form_b_alpha_ball(qf), mp.mp.dps), mp.mp.dps)


def _form_c_alpha_ball(qf):
    """Certified Form-C root at the rational q = qf (caller sets ctx.prec)."""
    from flint import acb, arb, fmpq
    from qou_substrate.exact import certified_poly_root
    qb = arb(fmpq(qf.numerator, qf.denominator))
    h = qb - 1 / qb
    q9 = (qb**9 - qb ** (-9)) / h
    q10 = (qb**10 - qb ** (-10)) / h
    pi = arb.pi()
    t_term = qb * q9 * q10 + 2 / (3 * pi)
    h_term = ((qb**2 - qb ** (-2)) / h) / (8 * pi)
    c2 = h_term * (arb(3).zeta() - acb(qb ** (-2)).polylog(3).real) / (8 * pi)
    a0 = (-t_term + (t_term * t_term + 4 * h_term).sqrt()) / (2 * h_term)
    coeffs = [arb(-1), t_term, h_term, c2 - h_term * h * h]
    return certified_poly_root(coeffs, a0.mid(), abs(a0).upper() * arb(2) ** -20)


def solve_form_c_alpha(q: mp.mpf) -> mp.mpf:
    """QOU Form-C (canonical, conditional on the two-loop Bloch-B_3 slot) cubic for
    alpha_EM(q), as a certified cut.

        (c_2 - H*h^2)*a^3 + H*a^2 + T*a - 1 = 0,  c_2 = H*(zeta(3) - Li_3(q^-2))/(8*pi)

    Form B is the c_2 = 0 case (`solve_form_b_alpha`).  Production uses Form C
    (owner card tap 2026-12-27, "Move them all to Form C")."""
    from qou_substrate.exact import _certified, ball_to_mpf, to_fraction

    qf = to_fraction(q)
    return ball_to_mpf(_certified(lambda: _form_c_alpha_ball(qf), mp.mp.dps), mp.mp.dps)


def build_fcc_shell_ordering(max_a: int = 430, layers: bool = False) -> list[tuple[int, int, int]]:
    """Deterministic FCC `{x + y + z even}` shell ordering around the tetrahedral hole `(1/2, 1/2, 1/2)`.

    Production (owner card 2026-12-04, "Switch, as a Conditional row"): the RADIAL ordering
    (Euclidean shells about the hole, closures 4, 16, 28, 44, 68, 80, ...), with shell
    structure supplied once by the folded-Yukawa shell term (`nuclear_shell_term.py`). The
    layer fold put shell structure into the placement, so adding the shell term on top of it
    counted the shell twice (docs/audits/2026-12-04-finite-surface-and-coulomb-shape.md, D13-D14).

    `layers=True` (owner, 2026-12-04 morning, "change production to fold by layers"; superseded
    the same day): sites are grouped into tetrahedral LAYERS, the taxicab shells |2x-1| + |2y-1| + |2z-1| = 3, 5,
    7, ... about the hole. Their cumulative sizes are 4, 16, 40, 80, 140, 224, the
    oscillator closures (Cook's FCC model). Within a layer, partial layers fill compactly:
    nearest the hole first, then most contacts (F1; owner card 2026-12-04, "Switch to F1").
    The layer fold is kept for comparison.
    Audit: docs/audits/2026-12-04-tetra-fold-magic-shell.md.
    """
    cands: list[tuple[int, int, int, int]] = []
    rad = 9
    for x in range(-rad, rad + 2):
        for y in range(-rad, rad + 2):
            for z in range(-rad, rad + 2):
                if (x + y + z) % 2 == 0:
                    if layers:
                        d2_4 = abs(2 * x - 1) + abs(2 * y - 1) + abs(2 * z - 1)
                    else:
                        d2_4 = (2 * x - 1) ** 2 + (2 * y - 1) ** 2 + (2 * z - 1) ** 2
                    cands.append((d2_4, x, y, z))
    shells: dict[int, list[tuple[int, int, int]]] = {}
    for d2_4, x, y, z in cands:
        shells.setdefault(d2_4, []).append((x, y, z))

    ordered: list[tuple[int, int, int]] = []
    placed: set[tuple[int, int, int]] = set()

    def nn_to_core(pt: tuple[int, int, int]) -> int:
        px, py, pz = pt
        return sum(
            1
            for qx, qy, qz in placed
            if (px - qx) ** 2 + (py - qy) ** 2 + (pz - qz) ** 2 == 2
        )

    for d2_4 in sorted(shells.keys()):
        rem = shells[d2_4][:]
        while rem and len(ordered) < max_a:
            if layers:
                # compact partial layers: nearest the hole first, then most contacts (F1)
                rem.sort(
                    key=lambda pt: (
                        (2 * pt[0] - 1) ** 2 + (2 * pt[1] - 1) ** 2 + (2 * pt[2] - 1) ** 2,
                        -nn_to_core(pt),
                        pt,
                    )
                )
            else:
                rem.sort(
                    key=lambda pt: (
                        -nn_to_core(pt),
                        abs(pt[0]) + abs(pt[1]) + abs(pt[2]),
                        pt,
                    )
                )
            best = rem.pop(0)
            ordered.append(best)
            placed.add(best)
        if len(ordered) >= max_a:
            break
    return ordered


def build_fcc_shell_layers(max_a: int = 430) -> list[tuple[tuple[int, int, int], int]]:
    """Layer-tracking companion of `build_fcc_shell_ordering(layers=True)` (bean qou-8d6i).

    Returns `[(site, layer_index)]` in the same order as `build_fcc_shell_ordering(max_a, layers=True)`,
    where the layer index n >= 1 is the tetrahedral layer, taxicab key |2x-1| + |2y-1| + |2z-1| = 2n + 1.
    Cumulative layer sizes are 4, 16, 40, 80, 140 (QOU.Nuclear.FoldLevelLadder.three_mul_foldClosure).
    Production placement is unchanged: this only reports the layer that `layers=True` discards. The
    continuous index L(A) for the spacing families is `fold_level_spacing.fold_L`.
    """
    sites = build_fcc_shell_ordering(max_a, layers=True)
    return [(pt, (abs(2 * pt[0] - 1) + abs(2 * pt[1] - 1) + abs(2 * pt[2] - 1) - 1) // 2) for pt in sites]


def precompute_complex_for_a(
    a_val: int,
    fcc_pts: list[tuple[int, int, int]],
    inv_d_cache: dict[int, tuple],  # d² → (certified 1/dist mpf, radical id)
) -> dict:
    """Build edges, 2-facets, unit-cube q-tetrahedra, 2-vertex hinges, and 3-strand port caps."""
    one, two, three, four = mp.mpf(1), mp.mpf(2), mp.mpf(3), mp.mpf(4)
    pts = fcc_pts[:a_val]
    edges: list[tuple[int, int]] = []
    adj = [set() for _ in range(a_val)]
    deg = [0] * a_val
    for i in range(a_val):
        xi, yi, zi = pts[i]
        for j in range(i + 1, a_val):
            xj, yj, zj = pts[j]
            if (xi - xj) ** 2 + (yi - yj) ** 2 + (zi - zj) ** 2 == 2:
                edges.append((i, j))
                adj[i].add(j)
                adj[j].add(i)
                deg[i] += 1
                deg[j] += 1

    triangles: list[tuple[int, int, int]] = []
    for i, j in edges:
        for k in sorted(adj[i].intersection(adj[j])):
            if k > j:
                triangles.append((i, j, k))

    tetrahedra: list[tuple[int, int, int, int]] = []
    for i, j, k in triangles:
        for m in sorted(adj[i].intersection(adj[j]).intersection(adj[k])):
            if m > k:
                tetrahedra.append((i, j, k, m))

    cap_v = [min(one, three / mp.mpf(max(1, deg[i]))) for i in range(a_val)]
    # EXACT (2026-12-04, qou-sdx0): a cap is the k-th root of the rational
    # Π cap_q, cap_q = min(1, CAP_PORTS/deg), an algebraic number named by an
    # interned radical id.  Every sum below is an INTEGER combination of a few
    # hundred such radicals: evaluate() counts ids exactly and turns the
    # combination into a certified Arb ball once.  The mpf in each tuple is
    # that radical's certified value, kept for the probes that read it.
    cap_q = [min(Fraction(1), Fraction(CAP_PORTS, max(1, deg[i]))) for i in range(a_val)]
    # cap_q[i] = CAP_PORTS/eff[i] exactly, with the integer eff = max(CAP_PORTS, deg)
    eff = [max(CAP_PORTS, deg[i]) for i in range(a_val)]
    memo: dict[tuple, int] = {}

    def _key(k: int, idxs: tuple) -> int:
        mk = (k, *sorted(eff[ix] for ix in idxs))
        rid = memo.get(mk)
        if rid is None:
            den = 1
            for e in mk[1:]:
                den *= e
            rid = memo[mk] = radical_id(k, CAP_PORTS ** len(idxs), den)
        return rid

    edge_keys = [_key(2, (u, v)) for u, v in edges]
    tri_keys = [_key(3, (i, j, k)) for i, j, k in triangles]
    tet_keys = [_key(4, (i, j, k, m)) for i, j, k, m in tetrahedra]
    edge_caps = [(u, v, radical_mpf(ky)) for (u, v), ky in zip(edges, edge_keys)]
    tri_caps = [(i, j, k, radical_mpf(ky)) for (i, j, k), ky in zip(triangles, tri_keys)]
    tet_caps = [(i, j, k, m, radical_mpf(ky)) for (i, j, k, m), ky in zip(tetrahedra, tet_keys)]

    edge_tets: dict[tuple[int, int], list[tuple[int, int, int, int]]] = {
        e: [] for e in edges
    }
    for tet in tetrahedra:
        i0, i1, i2, i3 = tet
        for u, v in ((i0, i1), (i0, i2), (i0, i3), (i1, i2), (i1, i3), (i2, i3)):
            edge_tets[(u, v)].append(tet)

    hinge_caps: list[
        tuple[int, int, tuple[int, int, int, int], tuple[int, int, int, int], mp.mpf]
    ] = []
    hinge_keys: list[tuple] = []
    for (u, v), tlist in edge_tets.items():
        if len(tlist) >= 2:
            hk = _key(2, (u, v))
            ch = radical_mpf(hk)
            for idx1 in range(len(tlist)):
                for idx2 in range(idx1 + 1, len(tlist)):
                    hinge_caps.append((u, v, tlist[idx1], tlist[idx2], ch))
                    hinge_keys.append(hk)

    inv_dist_rows: list[list[mp.mpf]] = []
    inv_d2_rows: list[list[int]] = []  # exact: 1/dist = √(2/d²), radical ids
    for i in range(a_val):
        xi, yi, zi = pts[i]
        row: list[mp.mpf] = []
        dkey_row: list[int] = []
        for j in range(i + 1, a_val):
            xj, yj, zj = pts[j]
            d2 = (xi - xj) ** 2 + (yi - yj) ** 2 + (zi - zj) ** 2
            hit = inv_d_cache.get(d2)
            if hit is None:
                rid = radical_id(2, 2, d2)
                hit = inv_d_cache[d2] = (radical_mpf(rid), rid)
            row.append(hit[0])
            dkey_row.append(hit[1])
        inv_dist_rows.append(row)
        inv_d2_rows.append(dkey_row)

    p_pref = [
        idx
        for idx, (x, y, z) in enumerate(pts)
        if (x % 2, y % 2, z % 2) in ((0, 0, 0), (1, 1, 0))
    ]
    n_pref = [
        idx
        for idx, (x, y, z) in enumerate(pts)
        if (x % 2, y % 2, z % 2) not in ((0, 0, 0), (1, 1, 0))
    ]
    p_order = p_pref + n_pref
    max_z = min(a_val, 120)
    coul_by_z_exact: list[Counter] = [Counter()]
    for k in range(max_z):
        ik = p_order[k]
        step = Counter(
            inv_d2_rows[p_order[m]][ik - p_order[m] - 1]
            if p_order[m] < ik
            else inv_d2_rows[ik][p_order[m] - ik - 1]
            for m in range(k)
        )
        coul_by_z_exact.append(coul_by_z_exact[-1] + step)
    coul_by_z = [radical_sum(c) for c in coul_by_z_exact]
    sum_all_ce_exact = Counter(edge_keys)
    sum_all_ce = radical_sum(sum_all_ce_exact)

    return {
        "A": a_val,
        "E": len(edges),
        "F": len(triangles),
        "T": len(tetrahedra),
        "H": len(hinge_caps),
        "beta1": len(edges) + 1 - a_val,
        "edge_caps": edge_caps,
        "sum_all_ce": sum_all_ce,
        "tri_caps": tri_caps,
        "tet_caps": tet_caps,
        "hinge_caps": hinge_caps,
        "inv_dist_rows": inv_dist_rows,
        "inv_d2_rows": inv_d2_rows,
        "coul_by_z": coul_by_z,
        "coul_by_z_exact": coul_by_z_exact,
        "sum_all_ce_exact": sum_all_ce_exact,
        "edge_keys": edge_keys,
        "tri_keys": tri_keys,
        "tet_keys": tet_keys,
        "hinge_keys": hinge_keys,
        "p_pref": p_pref,
        "n_pref": n_pref,
    }


def equatorial_belt_len(n_osc: int) -> int:
    return 2 * (n_osc + 1)


def interior_layer_cap(n_osc: int) -> int:
    return n_osc * (n_osc + 1)


def borromean_belt_active(n_osc: int) -> bool:
    """B_3 Borromean spin-orbit / belt-extrusion threshold N(N + 1) > |S_3| = 6."""
    return n_osc * (n_osc + 1) > 6


def belt_major_shell_cap(m_shell: int) -> int:
    """Derived major-shell capacity `[2, 6, 12, 8, 22, 32, 44, 58, ...]` (0 hardcoded magic numbers)."""
    total = 0
    for n_osc in range(m_shell + 2):
        sh_belt = n_osc
        sh_int = (n_osc + 1) if borromean_belt_active(n_osc) else n_osc
        if sh_belt == m_shell:
            total += equatorial_belt_len(n_osc)
        if sh_int == m_shell:
            total += interior_layer_cap(n_osc)
    return total


def belt_magic_closure(k_shell: int) -> int:
    """Cumulative magic closures `[2, 8, 20, 28, 50, 82, 126, 184, ...]`."""
    return sum(belt_major_shell_cap(m_idx) for m_idx in range(k_shell + 1))


def belt_roof_bonuses(
    x_count: int, w_hinge: mp.mpf, q_two: mp.mpf
) -> tuple[mp.mpf, mp.mpf]:
    """Return `(port_occlusion_bonus, sharp_hoop_bonus)` at nucleon count `x_count`."""
    if x_count < 28:
        return mp.mpf(0), mp.mpf(0)
    k_closed = 0
    while belt_magic_closure(k_closed + 1) <= x_count:
        k_closed += 1
    if k_closed < 3:
        return mp.mpf(0), mp.mpf(0)
    v_val = x_count - belt_magic_closure(k_closed)
    m_k = equatorial_belt_len(k_closed)
    occ = mp.mpf(max(0, m_k - v_val)) * q_two * w_hinge
    sharp = (mp.mpf(m_k) * w_hinge) if v_val == 0 else mp.mpf(0)
    return occ, sharp


class TetrahedralSimplicialEvaluator:
    """Cached zero-fit 3D FCC q-tetrahedral + equatorial-belt binding evaluator."""

    def __init__(
        self,
        q: mp.mpf,
        m_e_mev: mp.mpf,
        m_p_mev: mp.mpf,
        max_a: int = 430,
    ) -> None:
        one, two = mp.mpf(1), mp.mpf(2)
        self.q0 = +q
        self.m_e_mev = +m_e_mev
        self.m_p_mev = +m_p_mev

        h0 = self.q0 - one / self.q0
        hbar_q0 = one - one / self.q0
        qn = lambda n: (self.q0**n - self.q0 ** (-n)) / h0

        self.hbar_q0 = hbar_q0
        self.q_m1_lin = (one + self.q0) / (hbar_q0**3)
        self.rho_q1 = mp.sqrt(qn(2) * qn(3) / qn(4))
        self.eta_tv = (qn(2) ** 2) / ((qn(3) ** 2) * qn(4))

        slot1 = compute_k2_slot1_invariants(self.q0, work_dps=max(mp.mp.dps, 85))
        self.b1_k2_markov = slot1["b1_k2_markov"]
        self.w_like_ratio = slot1["w_like_over_pn"]
        self.b_pair_mev = self.m_e_mev * self.q_m1_lin * self.b1_k2_markov

        self.alpha_em = solve_form_c_alpha(self.q0)
        # EXACT (2026-12-04, qou-sdx0): the q-Hankel 0s shape factor as a certified
        # cut over the whole lattice k ∈ Z (qhankel_shape_exact: Σw = 1 and
        # Σw·r² = 1 + p are identities, the rest has proved tails).  The old
        # window k ∈ [−70, 70) dropped p^{3k} mass at k ≥ 70: 1.3e-8 relative.
        from qhankel_shape_exact import qhankel_shape_factor_cached
        from qou_substrate.exact import to_fraction
        self.f_s_hankel = qhankel_shape_factor_cached(
            Fraction(1, 2), to_fraction(self.q0), max(mp.mp.dps, 85))

        tau_e = (self.q0**3) * (self.q0**4 + one) / ((self.q0**2 + one) ** 2)
        c_der = one / (-mp.log(tau_e))
        d_beta = mp.log(self.q0**2 + self.q0 ** (-2))
        d_cas_h2 = (self.q0**4 + self.q0 ** (-4)) - (self.q0**2 + self.q0 ** (-2))
        mp_over_me = self.m_p_mev / self.m_e_mev
        self.rad_beta = mp.sqrt(self.q0 / two) / mp.sqrt((c_der * d_beta) / mp_over_me)
        self.rad_cas = mp.sqrt(self.q0 / two) / mp.sqrt((c_der * d_cas_h2) / mp_over_me)
        self.e_coul_beta_mev = self.f_s_hankel * self.alpha_em * self.m_p_mev / self.rad_beta
        self.e_coul_cas_mev = self.f_s_hankel * self.alpha_em * self.m_p_mev / self.rad_cas

        self.w_hinge = self.b_pair_mev * (self.rho_q1**2) * self.eta_tv
        self.q_two = self.q0 + one / self.q0
        self._init_balls()
        self._belt_cache: dict[int, tuple[mp.mpf, mp.mpf]] = {}

        self._fcc_pts = build_fcc_shell_ordering(max_a)
        self._inv_d_cache: dict[int, tuple] = {}
        self._comp_cache: dict[int, dict] = {}
        self._zn_cache: dict[tuple[int, int], dict[str, mp.mpf | int]] = {}

    def _init_balls(self) -> None:
        """EXACT (2026-12-04, milestone qou-sdx0): every evaluator constant as an
        Arb ball from exact inputs — q₀ and the masses read as the rationals they
        are; slot-1 invariants, Form-B α and the q-Hankel f as certified cuts.
        evaluate() assembles each output in ball arithmetic and rounds once, so
        its mpf outputs are certified to the working precision."""
        from flint import arb, ctx, fmpq
        from qou_substrate.exact import _bits, to_fraction

        def fq(x):
            f = to_fraction(x)
            return arb(fmpq(f.numerator, f.denominator))

        self._dps = max(mp.mp.dps, 85)
        self._prec = _bits(self._dps) + 96
        with ctx.workprec(self._prec):
            q = fq(self.q0)
            me, mpp = fq(self.m_e_mev), fq(self.m_p_mev)
            h0 = q - 1 / q
            hbar = 1 - 1 / q

            def qn(n):
                return (q**n - q ** (-n)) / h0

            slot = _k2_slot1_balls(to_fraction(self.q0))
            alpha = _form_c_alpha_ball(to_fraction(self.q0))
            from qhankel_shape_exact import qhankel_shape_factor_ball
            f_s = qhankel_shape_factor_ball(Fraction(1, 2), to_fraction(self.q0), self._prec)
            rho = (qn(2) * qn(3) / qn(4)).sqrt()
            eta = qn(2) ** 2 / (qn(3) ** 2 * qn(4))
            b_pair = me * ((1 + q) / hbar**3) * slot["b1_k2_markov"]
            b_like = b_pair * slot["w_like_over_pn"]
            tau_e = q**3 * (q**4 + 1) / (q**2 + 1) ** 2
            c_der = 1 / (-tau_e.log())
            d_beta = (q**2 + q ** (-2)).log()
            d_cas = (q**4 + q ** (-4)) - (q**2 + q ** (-2))
            mp_me = mpp / me
            rad_beta = (q / 2).sqrt() / ((c_der * d_beta) / mp_me).sqrt()
            rad_cas = (q / 2).sqrt() / ((c_der * d_cas) / mp_me).sqrt()
            w_hinge = b_pair * rho**2 * eta
            self._B = {
                "b_like": b_like,
                "b_pn_minus_like": b_pair - b_like,
                "w_face": b_pair * rho,
                "w_tet": b_pair * rho**2,
                "w_hinge": w_hinge,
                "e_coul_cas": f_s * alpha * mpp / rad_cas,
                "e_coul_beta": f_s * alpha * mpp / rad_beta,
                "q_two": q + 1 / q,
            }

    def _belt_ball(self, x_count: int):
        """Ball version of belt_roof_bonuses (integer shell counts × exact balls)."""
        from flint import arb
        if x_count < 28:
            return arb(0), arb(0)
        k_closed = 0
        while belt_magic_closure(k_closed + 1) <= x_count:
            k_closed += 1
        if k_closed < 3:
            return arb(0), arb(0)
        v_val = x_count - belt_magic_closure(k_closed)
        m_k = equatorial_belt_len(k_closed)
        occ = max(0, m_k - v_val) * self._B["q_two"] * self._B["w_hinge"]
        sharp = (m_k * self._B["w_hinge"]) if v_val == 0 else arb(0)
        return occ, sharp

    def _belt_for(self, x_count: int) -> tuple[mp.mpf, mp.mpf]:
        res = self._belt_cache.get(x_count)
        if res is None:
            res = belt_roof_bonuses(x_count, self.w_hinge, self.q_two)
            self._belt_cache[x_count] = res
        return res

    def complex_for_a(self, a_val: int) -> dict:
        comp = self._comp_cache.get(a_val)
        if comp is None:
            if a_val > len(self._fcc_pts):
                self._fcc_pts = build_fcc_shell_ordering(a_val + 16)
            comp = precompute_complex_for_a(a_val, self._fcc_pts, self._inv_d_cache)
            self._comp_cache[a_val] = comp
        return comp

    def strong_contact_budget_pieces(
        self, z_val: int, n_val: int, bond_share=None
    ) -> dict[str, mp.mpf]:
        """Per-piece breakdown (E, F, T, H, S) of `strong_contact_budget_mev`.

        Same mirror placement (the better-bound of the two fillings of `p_pref`), contact-dependent bond budget
        (`s = 1/2` on uncapped edges), and three-strand-capped cells (`F`, `T`, `H`) as production
        `strong_contact_budget_mev`.  Returns `{"E", "F", "T", "H", "S"}` with
        `S = E + (F + T + H)` bit-for-bit identical to `strong_contact_budget_mev`.
        """
        a_val = z_val + n_val
        if a_val < 2:
            z0 = mp.mpf(0)
            return {"E": z0, "F": z0, "T": z0, "H": z0, "S": z0}
        s = mp.mpf(1) / 2 if bond_share is None else mp.mpf(bond_share)
        comp = self.complex_for_a(a_val)
        # Mirror rule (owner card 2027-01-01 20:19Z): of the two placements, Z or N nucleons on the
        # p_pref sites, the nucleus takes the one that binds more. Every strong count below depends
        # only on like/unlike structure, so the two candidates of a nuclide are those of its mirror
        # and both get the same strong part (QOU/Nuclear/StrongPlacementMirror.lean). Before that
        # date min(Z, N) was placed there, which binds less for some pairs
        # (computations/probes/mirror_better_side).
        kinds = {z_val, n_val}
        return max(
            (self._strong_pieces_at(comp, k, s) for k in sorted(kinds)), key=lambda d: d["S"]
        )

    def _strong_pieces_at(self, comp: dict, z_lab: int, s: mp.mpf) -> dict[str, mp.mpf]:
        """Pieces of the strong part with `z_lab` nucleons of one species filling `p_pref` first."""
        pp, npf = comp["p_pref"], comp["n_pref"]
        is_p = [False] * (len(pp) + len(npf))
        for idx in (pp[:z_lab] if z_lab <= len(pp) else pp + npf[: z_lab - len(pp)]):
            is_p[idx] = True
        b_like = self.b_pair_mev * self.w_like_ratio
        w_face = self.b_pair_mev * self.rho_q1
        w_tet = self.b_pair_mev * self.rho_q1 ** 2
        e_uncapped = mp.fsum(
            self.b_pair_mev if is_p[u] != is_p[v] else b_like
            for u, v, _c in comp["edge_caps"]
        )
        e_part = s * e_uncapped
        f_part = w_face * mp.fsum(
            c for i, j, k, c in comp["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2)
        )
        t_part = w_tet * mp.fsum(
            c for i, j, k, m, c in comp["tet_caps"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2
        )
        h_part = self.w_hinge * mp.fsum(
            c for _u, _v, t1, t2, c in comp["hinge_caps"]
            if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2
        )
        cells = f_part + t_part + h_part
        return {"E": e_part, "F": f_part, "T": t_part, "H": h_part, "S": e_part + cells}

    def strong_contact_budget_mev(self, z_val: int, n_val: int, bond_share=None) -> mp.mpf:
        """Strong part with the contact-dependent bond budget (reading R-b, bean qou-h1e0).

        CONDITIONAL on `QOU.Nuclear.BondShareIsContactCount` (conj:bond-share-is-contact-count;
        class, no instance): each bond keeps the bulk share s = 1/2 of its pair weight at EVERY
        contact (edges are NOT port-capped), while the face, tetrahedron and hinge cells keep the
        production three-strand cap. Reading, not derived. Same placement, weights and counting
        as `evaluate`; the production capped rule stays available as `evaluate()["b_strong_MeV"]`.
        mpmath only (no float arithmetic)."""
        return self.strong_contact_budget_pieces(z_val, n_val, bond_share=bond_share)["S"]

    def evaluate(self, z_val: int, n_val: int) -> dict[str, mp.mpf | int]:
        """Evaluate 3D q-tetrahedral + equatorial-belt binding for nuclide (Z, N)."""
        a_val = z_val + n_val
        if a_val < 2:
            z0 = mp.mpf(0)
            return {
                "E": 0,
                "F": 0,
                "T": 0,
                "H": 0,
                "beta1": 0,
                "b_strong_MeV": z0,
                "coul_cas_MeV": z0,
                "coul_beta_MeV": z0,
                "b_pred_cas_MeV": z0,
                "b_pred_beta_MeV": z0,
                "b_pred_belt_occ_MeV": z0,
                "b_pred_belt_sharp_MeV": z0,
            }
        key = (z_val, n_val)
        cached = self._zn_cache.get(key)
        if cached is not None:
            return cached

        comp = self.complex_for_a(a_val)
        p_pref = comp["p_pref"]
        n_pref = comp["n_pref"]
        is_p = [False] * a_val
        if z_val <= len(p_pref):
            for idx in p_pref[:z_val]:
                is_p[idx] = True
        else:
            for idx in p_pref:
                is_p[idx] = True
            for idx in n_pref[: (z_val - len(p_pref))]:
                is_p[idx] = True

        # Exact: each sum is an integer combination of radicals (see
        # precompute_complex_for_a): count the ids, then assemble every output in
        # Arb ball arithmetic from the exact constants (_init_balls), round once.
        from flint import ctx
        from qou_substrate.exact import ball_to_mpf

        ek, tk, qk, hk = comp["edge_keys"], comp["tri_keys"], comp["tet_keys"], comp["hinge_keys"]
        pn_cnt = Counter(
            ek[n] for n, (u, v, _ce) in enumerate(comp["edge_caps"]) if is_p[u] != is_p[v]
        )
        f_cnt = Counter(
            tk[n]
            for n, (i, j, k, _cf) in enumerate(comp["tri_caps"])
            if (is_p[i] + is_p[j] + is_p[k]) in (1, 2)
        )
        t_cnt = Counter(
            qk[n]
            for n, (i, j, k, m, _ct) in enumerate(comp["tet_caps"])
            if (is_p[i] + is_p[j] + is_p[k] + is_p[m]) == 2
        )
        h_cnt = Counter(
            hk[n]
            for n, (_u, _v, t1, t2, _ch) in enumerate(comp["hinge_caps"])
            if (is_p[t1[0]] + is_p[t1[1]] + is_p[t1[2]] + is_p[t1[3]]) == 2
            and (is_p[t2[0]] + is_p[t2[1]] + is_p[t2[2]] + is_p[t2[3]]) == 2
        )
        coul_exact = comp["coul_by_z_exact"]
        ball_cache = comp.setdefault("_ball_cache", {})
        c_cnt = None
        if z_val < len(coul_exact):
            c_key = ("coul", z_val)
            if c_key not in ball_cache:
                with ctx.workprec(self._prec):
                    ball_cache[c_key] = radical_sum_ball(coul_exact[z_val], self._prec)
        else:
            c_key = None
            p_indices = [idx for idx in range(a_val) if is_p[idx]]
            d2_rows = comp["inv_d2_rows"]
            c_cnt = Counter()
            for ii in range(len(p_indices)):
                i = p_indices[ii]
                ri = d2_rows[i]
                c_cnt.update(ri[p_indices[jj] - i - 1] for jj in range(ii + 1, len(p_indices)))

        B, P = self._B, self._prec
        with ctx.workprec(P):
            if "all_ce" not in ball_cache:
                ball_cache["all_ce"] = radical_sum_ball(comp["sum_all_ce_exact"], P)
            e_sum = (B["b_like"] * ball_cache["all_ce"]
                     + B["b_pn_minus_like"] * radical_sum_ball(pn_cnt, P))
            f_sum = B["w_face"] * radical_sum_ball(f_cnt, P)
            t_sum = B["w_tet"] * radical_sum_ball(t_cnt, P)
            h_sum = B["w_hinge"] * radical_sum_ball(h_cnt, P)
            coul_geom = ball_cache[c_key] if c_key is not None else radical_sum_ball(c_cnt, P)
            b_strong = e_sum + f_sum + t_sum + h_sum
            coul_cas = B["e_coul_cas"] * coul_geom
            coul_beta = B["e_coul_beta"] * coul_geom
            occ_z, sharp_z = self._belt_ball(z_val)
            occ_n, sharp_n = self._belt_ball(n_val)
            b_beta = b_strong - coul_beta
            balls = {
                "b_strong_MeV": b_strong,
                "coul_cas_MeV": coul_cas,
                "coul_beta_MeV": coul_beta,
                "b_pred_cas_MeV": b_strong - coul_cas,
                "b_pred_beta_MeV": b_beta,
                "b_pred_belt_occ_MeV": b_beta + occ_z + occ_n,
                "b_pred_belt_sharp_MeV": b_beta + sharp_z + sharp_n,
            }
        for name, b in balls.items():
            if not _rel_ok(b, mp.mp.dps):
                raise ArithmeticError(f"{name} not certified at {mp.mp.dps} digits: {b}")
        out: dict[str, mp.mpf | int] = {
            "E": comp["E"],
            "F": comp["F"],
            "T": comp["T"],
            "H": comp["H"],
            "beta1": comp["beta1"],
            **{name: ball_to_mpf(b, mp.mp.dps) for name, b in balls.items()},
        }
        self._zn_cache[key] = out
        return out

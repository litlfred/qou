#!/usr/bin/env python3
"""
Term 6 of the six-term mass formula via Markov-peel symbolic `tr_M(q)`.

`thm:six-term-mass-formula-complete` defines

    Term 6  =  Σ_{ζ ≠ 0, root of unity}  PP_ζ[tr_M(T_w)] (q₀)

i.e. the sum of all principal-part contributions of the meromorphic
function `tr_M(T_w, q)` at non-zero roots of unity, evaluated at
q₀.  This module computes Term 6 by **partial-fraction split** on
the u-plane lift `tr_M(u²)`, separating

    tr_M(u²) = entire(u) + PP_0(u) + PP_roots(u)

at u = u₀ = √q₀.  The Term 6 value is `PP_roots(u₀)`.

Why u-plane, why partial-fraction split:

  1. **u-plane** removes the q-plane branch ambiguity at q = ±1.
     Markov traces of atomic braids carry (q^{1/2} + q^{-1/2})
     factors, so they are single-valued in u (where u² = q) but
     only sheet-valued in q.  A naive q-plane residue at q = -1
     returns 3 + I (proton; sheet-dependent) instead of the real
     Mittag-Leffler residue.

  2. **PP split** isolates the "Term 6" part from two confounders:
       - The polynomial part `entire(u)` — has no poles.
       - The principal part `PP_0` at u = 0 — physical pole at
         q = 0 from the (q^{n}, q^{-n}) Hecke generators, but
         **not** part of the Term 6 root-of-unity sum.

     The split is computed in O(deg(N) + deg(D)) sympy ops via
     polynomial long division and one power-series inversion of
     the non-zero-pole denominator factor.  No per-pole residue
     extraction is needed (the prior `sp.residue` path scaled
     polynomially in atom size and timed out at deuteron).

Performance vs. the previous per-pole `sp.residue` path, then with
the LaurentQ-coefficient Markov-peel fast path:

  | atom    | sp.residue | partial-fraction split | + LaurentQ fast peel |
  |---------|-----------:|-----------------------:|---------------------:|
  | proton  |       30 s |                 0.42 s |                0.1 s |
  | neutron |       30 s |                 0.31 s |                0.1 s |
  | deuteron|    > 30min |                  8.1 s |                0.6 s |
  | tritium |    > 30min |                 12.0 s |                3.7 s |
  | helium-3|    > 30min |                  5.6 s |                2.1 s |
  | helium-4|    > 30min |                 50.5 s |               17.0 s |

That's a ~100× speedup at A = 1, unlocks A ≥ 2 entirely, and a
further 3-8× from routing the symbolic Markov peel through
`hecke_laurent_fast.tr_M_atomic_fast` (LaurentQ coefficients
instead of generic sympy `Expr`).

Witness:  term6-residues-at-roots.witness.json
Reference: thm:six-term-mass-formula-complete (Term 6),
           prop:full-pole-structure-mass-trace (pole structure)

Usage:
    python computations/term6_residues_at_roots.py
    python computations/term6_residues_at_roots.py \
        --atoms proton,neutron,deuteron,tritium,helium-3,helium-4
"""
from __future__ import annotations

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import argparse
def _gcd(a: int, b: int) -> int:
    a, b = abs(a), abs(b)
    while b:
        a, b = b, a % b
    return a


def _lcm(a: int, b: int) -> int:
    return 0 if a == 0 or b == 0 else abs(a * b) // _gcd(a, b)
import sys
import time
from functools import reduce
from pathlib import Path

import sympy as sp
import mpmath

try:
    import flint as _flint
except ImportError:
    _flint = None

# Power-series inversion via sp.series can blow Python's default
# recursion ceiling on the larger u-plane rationals; the bump matches
# the kahler_lift fix in this same series.
sys.setrecursionlimit(20000)

HERE = Path(__file__).parent
sys.path.insert(0, str(HERE))

from hecke_laurent_fast import tr_M_atomic_fast as tr_M_atomic  # noqa: E402
from hecke_symbolic import q as q_sym                     # noqa: E402
from q_parameter import Q_MP as Q0                           # noqa: E402
from witness_base import WitnessBuilder                   # noqa: E402


ATOMS_DEFAULT = [
    ("proton",   1, 0),
    ("neutron",  0, 1),
    ("deuteron", 1, 1),
    ("tritium",  1, 2),
    ("helium-3", 2, 1),
    ("helium-4", 2, 2),
    ("lithium-5", 3, 2),
    ("lithium-6", 3, 3),
]


u_sym = sp.Symbol("u")


def lift_q_to_u(tr_sym, q, u):
    """Replace q^(k/2) with u^k everywhere in `tr_sym`.

    Avoids `sp.powdenest(force=True)` which is the wall here:
    powdenest scans every Pow node in the (10 000+-op) Markov-trace
    expression and rewrites the half-integer-q-power patterns, taking
    72 s on tritium and ~290 s on ⁴He.  Direct replacement of q^(k/2)
    via two `Expr.replace` calls runs in <1 s on the same inputs.

    Steps:
      1. `tr.replace(sqrt(q), u)` — catches the `q^(1/2)` Pow nodes
         that come from the (q^{1/2} + q^{-1/2}) Markov-trace
         denominators directly.
      2. `tr.replace(<any Pow with base q>, ...)` — lifts the
         remaining integer powers `q^k → u^(2k)` and any leftover
         half-integer powers `q^(p/2) → u^p`.
      3. Final `subs(q, u**2)` — covers any bare-q occurrences (rare
         after step 2 but cheap).

    The branch implicitly chosen is `√q = u` on the principal sheet
    of u₀ = +√q₀, matching `compute_atom`.
    """
    out = tr_sym.replace(sp.sqrt(q), u)

    def is_q_pow(node):
        return isinstance(node, sp.Pow) and node.base == q

    def transform(node):
        e = node.exp
        if e.is_Rational:
            if e.q == 1:           # q^k       → u^(2k)
                return u ** (2 * e.p)
            if e.q == 2:           # q^(p/2)   → u^p
                return u ** e.p
        return node

    out = out.replace(is_q_pow, transform)
    out = out.subs(q, u**2)
    return out


def power_series_invert(D_poly, u, k):
    """Return polynomial `I` of degree < k with `D · I ≡ 1 (mod u^k)`.

    Pure linear-recurrence inversion: given D = d_0 + d_1 u + ...,
    solve `D · I = 1` coefficient-by-coefficient up to degree k-1.
    O(k · deg(D)) ops vs `sp.series`'s general-purpose recursive
    Taylor expansion which scales worse.  On tritium (k = 61):
    direct invert = 0.20 s vs sp.series = 21.0 s (105× speedup).
    Output has been spot-checked to agree with `sp.series` exactly.

    `D_poly` must be `sp.Poly` and have non-zero constant term.
    """
    d_coeffs = D_poly.all_coeffs()[::-1]  # ascending [d_0, d_1, ...]
    d_0 = d_coeffs[0]
    if d_0 == 0:
        raise ValueError("D(0) = 0; cannot invert mod u^k")
    I = [sp.Rational(0)] * k
    I[0] = sp.Rational(1) / d_0
    deg_D = len(d_coeffs)
    for n in range(1, k):
        s = sp.Rational(0)
        # I[n] determined by D · I = 1 ⇒ Σ_{j=0..n} d_j · I_{n-j} = 0
        upper = min(n + 1, deg_D)
        for j in range(1, upper):
            s += d_coeffs[j] * I[n - j]
        I[n] = -s / d_0
    return sum(c * u**i for i, c in enumerate(I) if c != 0)


OUT_DIGITS = 50


def _eval_exact(expr, u, u0_exact) -> str:
    """Evaluate a rational function with rational coefficients at the exact
    algebraic point u0 = sqrt(q0) to OUT_DIGITS significant digits.

    sympy's evalf works adaptively from the exact expression, so the digits
    returned are correct to the precision asked for; no float64 is involved.
    The coefficients are rational and u0 is real, so the value is real."""
    val = sp.N(sp.sympify(expr).subs(u, u0_exact), OUT_DIGITS)
    re_, im_ = val.as_real_imag()
    if im_ != 0:
        raise ValueError(f"non-real value at real u0: {val}")
    return sp.Float(re_, OUT_DIGITS).__str__()


def _is_cyclotomic_product(poly, u) -> bool:
    """True when every irreducible factor of `poly` over Q is a cyclotomic
    polynomial Phi_n(u) (a constant factor allowed), i.e. every root of
    `poly` is a root of unity."""
    _, factors = sp.factor_list(poly.as_expr(), u)
    for f, _mult in factors:
        fp = sp.Poly(f, u)
        lc = fp.LC()
        if not sp.polys.polytools.Poly(fp.as_expr() / lc, u).is_cyclotomic:
            return False
    return True


def split_polar_at_u0(tr_u_expr, u, u0_sp) -> dict:
    """Partial-fraction split of `tr_u_expr` at u = u0_sp.

    Decomposes the rational function `tr_u(u) = N(u)/D(u)` as

        tr_u(u) = entire(u) + A(u)/u^k + B(u)/Dprime(u)

    where:
      - `entire(u) = quot(u)` is the polynomial part of long-division
        N // D (zero unless deg(N) ≥ deg(D));
      - `D(u) = u^k · Dprime(u)` with `Dprime(0) ≠ 0` (factor out the
        u = 0 multiplicity);
      - `A(u)` of degree < k is the principal part at u = 0
        (negative-power Laurent coefficients), computed as
        `R(u) · Dprime(u)^{-1}` MOD u^k via `sp.series` (one power-
        series inversion);
      - `B(u)` of degree < deg(Dprime) is the principal part at the
        non-zero poles, computed as `(R(u) − A(u)·Dprime(u)) / u^k`
        as an exact polynomial division.

    Returns a dict with the four numeric values at u = u0:
      - `entire`      : quot(u0)
      - `pp_at_zero`  : A(u0) / u0^k
      - `pp_at_roots` : B(u0) / Dprime(u0)        ← **Term 6**
      - `pole_order_at_zero`: k

    Failure modes raise — caller wraps with try/except for the
    per-atom main loop.
    """
    num, den = sp.fraction(tr_u_expr)
    num_p = sp.Poly(num, u)
    den_p = sp.Poly(den, u)
    # Reduce N/D to lowest terms: `sp.together` does not cancel common
    # factors, and an unreduced D reports spurious poles (e.g. a shared
    # (u^4 + 1)^2 at the deuteron).  The split itself is unique either way;
    # the pole order and Dprime recorded below are those of the function.
    g = sp.gcd(num_p, den_p)
    if g.degree() > 0:
        num_p, r1 = sp.div(num_p, g, u)
        den_p, r2 = sp.div(den_p, g, u)
        assert r1.is_zero and r2.is_zero

    # 1) Polynomial division: separate the entire (polynomial) part
    quot, rem = sp.div(num_p, den_p, u)

    # 2) Factor u^k out of the denominator.  Read the multiplicity
    #    directly from the trailing-zero count of the dense coefficient
    #    list rather than the previous subs(u, 0) + cancel loop, which
    #    re-substituted and re-cancelled the whole symbolic expression
    #    each step (per Gemini review on PR #536).
    coeffs_desc = den_p.all_coeffs()  # highest power first
    k = 0
    while k < len(coeffs_desc) and coeffs_desc[-1 - k].equals(0):
        k += 1
    if k > 0:
        Dprime_coeffs_desc = coeffs_desc[:-k]
    else:
        Dprime_coeffs_desc = coeffs_desc
    Dprime = sp.Poly(Dprime_coeffs_desc, u)
    # Cross-check against the closed-form D(u) for canonical pppnnn
    # atomic braids (PR #539): D(u) = 2^(2A+1) · u^(18Z+21N+1) · (1+u²)^(3A−1).
    # The auto-detected k must match the closed-form 18Z + 21N + 1.
    # (Caller-side check; passed in via expected_k_pole when known.)

    if k == 0:
        # No u = 0 pole; the proper rational is entirely Term 6.
        return {
            "entire": _eval_exact(quot.as_expr(), u, u0_sp),
            "pp_at_zero": "0",
            "pp_at_roots": _eval_exact(rem.as_expr() / den_p.as_expr(), u, u0_sp),
            "pole_order_at_zero": 0,
            "denom_factor_no_zero": str(sp.factor(Dprime.as_expr())),
            "checks": {
                "decomposition_exact": (quot * den_p + rem - num_p).is_zero,
                "principal_part_at_roots_is_proper": rem.degree() < den_p.degree(),
                "nonzero_poles_are_roots_of_unity": _is_cyclotomic_product(den_p, u),
                "no_pole_at_q_eq_1": not (den_p.eval(1) == 0 or den_p.eval(-1) == 0),
            },
        }

    # 3) Power-series inversion: A(u) = R(u) · Dprime(u)^{-1} MOD u^k.
    #    Direct linear-recurrence inversion (see `power_series_invert`)
    #    is ~100× faster than `sp.series(R/Dprime, u, 0, k)` on the
    #    larger atoms (tritium k = 61: 0.20 s vs 21 s).
    rem_expr = rem.as_expr()
    I_poly = power_series_invert(Dprime, u, k)
    A_full = sp.expand(rem_expr * I_poly)
    # Truncate the product to degree < k (everything ≥ k is the
    # higher-order Taylor of R/Dprime, which is the regular part at
    # u = 0 and not part of the principal A(u)).
    A_p = sp.Poly(A_full, u)
    A_coeffs = A_p.all_coeffs()[::-1]  # ascending
    A_series = sum(A_coeffs[i] * u**i for i in range(min(k, len(A_coeffs))))

    # 4) B(u) = (R(u) − A(u)·Dprime(u)) / u^k as exact polynomial.
    #    `(diff) / u^k` is an exact polynomial division (the construction
    #    of A guarantees u^k | diff); use sp.div on Poly objects rather
    #    than sp.cancel — same result but skips the GCD step that walls
    #    on big inputs.
    diff = sp.expand(rem_expr - A_series * Dprime.as_expr())
    B_p, B_rem = sp.div(sp.Poly(diff, u), sp.Poly(u**k, u), u)
    if not B_rem.is_zero:
        raise ValueError("u^k does not divide diff exactly — check A_series")
    B = B_p.as_expr()

    # Exact checks that follow from the definition of Term 6 as the sum of
    # principal parts at the non-zero poles, all at roots of unity zeta_l,
    # l >= 2 (def:six-term-mass-expression):
    #   N = quot*D + rem and rem = A*Dprime + u^k*B as polynomials over Q;
    #   deg A < k and deg B < deg Dprime (both parts proper);
    #   Dprime(0) != 0, and every root of Dprime is a root of unity;
    #   no pole at q = 1 (u = +-1), the l = 1 term the sum excludes.
    A_poly = sp.Poly(A_series, u) if A_series != 0 else sp.Poly(0, u)
    checks = {
        "decomposition_exact": (quot * den_p + rem - num_p).is_zero
        and (A_poly * Dprime + sp.Poly(u**k, u) * B_p - rem).is_zero,
        "principal_part_at_zero_is_proper": A_poly.is_zero or A_poly.degree() < k,
        "principal_part_at_roots_is_proper": B_p.is_zero or B_p.degree() < Dprime.degree(),
        "dprime_nonzero_at_zero": Dprime.eval(0) != 0,
        "nonzero_poles_are_roots_of_unity": _is_cyclotomic_product(Dprime, u),
        "no_pole_at_q_eq_1": not (Dprime.eval(1) == 0 or Dprime.eval(-1) == 0),
    }
    return {
        "entire": _eval_exact(quot.as_expr(), u, u0_sp),
        "pp_at_zero": _eval_exact(A_series / u**k, u, u0_sp),
        "pp_at_roots": _eval_exact(B / Dprime.as_expr(), u, u0_sp),
        "checks": checks,
        "pole_order_at_zero": k,
        "denom_factor_no_zero": str(sp.factor(Dprime.as_expr())),
    }


def _gen_tl_link_states(n: int, r: int) -> list[tuple[int, ...]]:
    """Non-crossing Temperley-Lieb link states on n points with r cups and n-2r defects."""
    out: list[tuple[int, ...]] = []

    def rec(i: int, rem_cups: int, stack: list[int], cur: list[int]) -> None:
        rem_pts = n - i
        if rem_cups < 0 or len(stack) > rem_pts or len(stack) + 2 * rem_cups > rem_pts:
            return
        if i == n:
            if rem_cups == 0 and not stack:
                out.append(tuple(cur))
            return
        if not stack:
            cur[i] = -1
            rec(i + 1, rem_cups, stack, cur)
        if rem_cups > 0:
            stack.append(i)
            rec(i + 1, rem_cups - 1, stack, cur)
            stack.pop()
        if stack:
            j = stack.pop()
            cur[j] = i
            cur[i] = j
            rec(i + 1, rem_cups, stack, cur)
            stack.append(j)

    rec(0, r, [], [-1] * n)
    return out


def _build_tl_e_actions(states: list[tuple[int, ...]], n: int):
    idx = {s: i for i, s in enumerate(states)}
    actions = []
    for g in range(n - 1):
        act = [None] * len(states)
        for si, st in enumerate(states):
            a, b = st[g], st[g + 1]
            if a == g + 1:
                act[si] = (si, True)
            elif a == -1 and b == -1:
                act[si] = None
            else:
                nst = list(st)
                nst[g] = g + 1
                nst[g + 1] = g
                if a == -1:
                    nst[b] = -1
                elif b == -1:
                    nst[a] = -1
                else:
                    nst[a] = b
                    nst[b] = a
                act[si] = (idx[tuple(nst)], False)
        actions.append(act)
    return actions


def _tr_m_atomic_tl_flint(Z: int, N: int):
    """Exact Convention-D Markov trace tr_M(u^2) in Q(u) via Temperley-Lieb cell modules.

    Under Convention D (z = q^3/(q^2+1)), q - z = 1/[2]_q so the Markov trace on
    H_{3A}(q) factors identically through TL_{3A}([2]_q) via T_i = q - E_i with
    tr_M(x) = [2]_q^{-n} * sum_{r=0}^{n//2} [n - 2r + 1]_q * Tr_{W_{n,r}}(x).
    Returns coprime integer-primitive (num_f, den_f) as flint.fmpq_poly in u.
    """
    from mass_at_3A_proper import atom_braid_word_3A
    from markov_peel import crossing_from_cd
    from hecke_core import h as _h_num
    from laurent_q import LaurentQ

    flint = _flint
    n = 3 * (Z + N)
    word = atom_braid_word_3A(Z, N, include_inter=True)

    crossings = []
    total_q_shift = 0
    for c, d, gen in word:
        sym_factor = crossing_from_cd(gen, c, d, h_num=_h_num)
        a_lq = LaurentQ.zero()
        b_lq = LaurentQ.zero()
        for w, coef in sym_factor.terms.items():
            lq = LaurentQ.from_sympy(coef, q_sym)
            if w == ():
                b_lq = b_lq + lq
            elif w == (gen,):
                a_lq = a_lq + lq
            else:
                raise ValueError(f"unexpected word in crossing factor: {w}")
        alpha_map = dict(b_lq.coefs)
        for e, v in a_lq.coefs.items():
            alpha_map[e + 1] = alpha_map.get(e + 1, 0) + v
        beta_map = {e: -v for e, v in a_lq.coefs.items()}
        all_e = [e for e, v in alpha_map.items() if v] + [e for e, v in beta_map.items() if v]
        sh = max(0, -min(all_e)) if all_e else 0
        total_q_shift += sh

        def _to_fp(mp_d):
            nz = {e + sh: v for e, v in mp_d.items() if v}
            if not nz:
                return flint.fmpq_poly([])
            mx = max(nz)
            cs = [flint.fmpq(0)] * (mx + 1)
            for e, v in nz.items():
                if hasattr(v, "p"):
                    cs[e] = flint.fmpq(int(v.p), int(v.q))
                else:
                    cs[e] = flint.fmpq(int(v), 1)
            return flint.fmpq_poly(cs)

        crossings.append((_to_fp(alpha_map), _to_fp(beta_map), gen))

    q_poly = flint.fmpq_poly([0, 1])
    q2_p1 = flint.fmpq_poly([1, 0, 1])
    total_q_shift += len(crossings)
    rev_c = [(q_poly * a, q_poly * b, q2_p1 * b, g) for a, b, g in reversed(crossings)]

    total_num_q = flint.fmpq_poly([])
    for r in range(n // 2 + 1):
        states = _gen_tl_link_states(n, r)
        dim = len(states)
        actions = _build_tl_e_actions(states, n)
        tr_r = flint.fmpq_poly([])
        for col in range(dim):
            vec = {col: flint.fmpq_poly([1])}
            for qa, qb, q2p1_b, g in rev_c:
                act_g = actions[g]
                nvec = {}
                for si, val in vec.items():
                    c_self = val * qa
                    a_info = act_g[si]
                    if a_info is not None:
                        dst, is_loop = a_info
                        if is_loop:
                            c_self = c_self + val * q2p1_b
                        else:
                            nv = nvec.get(dst)
                            t = val * qb
                            nvec[dst] = t if nv is None else (nv + t)
                    if c_self:
                        nv = nvec.get(si)
                        nvec[si] = c_self if nv is None else (nv + c_self)
                vec = {k: v for k, v in nvec.items() if v}
            if col in vec:
                tr_r += vec[col]
        m = n - 2 * r + 1
        w_coeffs = [0] * (2 * r + 2 * m - 1)
        for j in range(m):
            w_coeffs[2 * r + 2 * j] = 1
        total_num_q += flint.fmpq_poly(w_coeffs) * tr_r

    q_cs = total_num_q.coeffs()
    u_cs = [flint.fmpq(0)] * (2 * len(q_cs) - 1 if q_cs else 0)
    for i, c in enumerate(q_cs):
        u_cs[2 * i] = c
    num_u = flint.fmpq_poly(u_cs)
    u4_p1 = flint.fmpq_poly([1, 0, 0, 0, 1])
    den_u = flint.fmpq_poly([0] * (2 * total_q_shift) + [1]) * (u4_p1 ** n)
    g = num_u.gcd(den_u)
    num_u = num_u // g
    den_u = den_u // g

    # Clear denominators and content to canonical coprime Z[u] with LC(den_u) > 0
    all_c = num_u.coeffs() + den_u.coeffs()
    lcm_d = reduce(_lcm, (int(c.q) for c in all_c), 1)
    num_u = num_u * lcm_d
    den_u = den_u * lcm_d
    int_c = [abs(int(c.p)) for c in num_u.coeffs() + den_u.coeffs() if int(c.p) != 0]
    gcd_n = reduce(_gcd, int_c, 0) or 1
    num_u = num_u / gcd_n
    den_u = den_u / gcd_n
    if den_u.coeffs() and int(den_u.coeffs()[-1].p) < 0:
        num_u = -num_u
        den_u = -den_u
    return num_u, den_u


def _fmpq_poly_to_sympy(pf, u):
    return sum(
        sp.Rational(int(c.p), int(c.q)) * u**i
        for i, c in enumerate(pf.coeffs())
        if int(c.p) != 0
    )


def _split_polar_flint(num_f, den_f, u, q0_str: str) -> dict:
    """Exact Q(u) partial-fraction split in flint.fmpq_poly + 100-dps evaluation."""
    flint = _flint
    quot_f, rem_f = divmod(num_f, den_f)
    den_coeffs = den_f.coeffs()
    k = 0
    while k < len(den_coeffs) and den_coeffs[k] == 0:
        k += 1
    dprime_f = flint.fmpq_poly(den_coeffs[k:])
    dprime_expr = _fmpq_poly_to_sympy(dprime_f, u)
    dprime_sp = sp.Poly(dprime_expr, u)

    def _eval_poly(pf, u0_mp):
        cs = pf.coeffs()
        if not cs:
            return mpmath.mpf(0)
        acc = mpmath.mpf(0)
        for c in reversed(cs):
            acc = acc * u0_mp + mpmath.mpf(int(c.p)) / mpmath.mpf(int(c.q))
        return acc

    def _fmt_sp(val_mp) -> str:
        if val_mp == 0:
            return sp.Float(0, OUT_DIGITS).__str__()
        return sp.Float(mpmath.nstr(val_mp, OUT_DIGITS + 25), OUT_DIGITS).__str__()

    if k == 0:
        with mpmath.workdps(max(100, OUT_DIGITS + 40)):
            u0_mp = mpmath.sqrt(mpmath.mpf(q0_str))
            ent_s = _fmt_sp(_eval_poly(quot_f, u0_mp))
            ppr_s = _fmt_sp(_eval_poly(rem_f, u0_mp) / _eval_poly(den_f, u0_mp))
        return {
            "entire": ent_s,
            "pp_at_zero": "0",
            "pp_at_roots": ppr_s,
            "pole_order_at_zero": 0,
            "denom_factor_no_zero": str(sp.factor(dprime_expr)),
            "checks": {
                "decomposition_exact": (quot_f * den_f + rem_f == num_f),
                "principal_part_at_roots_is_proper": rem_f.degree() < den_f.degree(),
                "nonzero_poles_are_roots_of_unity": _is_cyclotomic_product(dprime_sp, u),
                "no_pole_at_q_eq_1": not (dprime_f(1) == 0 or dprime_f(-1) == 0),
            },
        }

    # Linear-recurrence inversion Dprime^{-1} mod u^k in flint.fmpq
    dc = dprime_f.coeffs()
    d0 = dc[0]
    if d0 == 0:
        raise ValueError("Dprime(0) = 0; cannot invert mod u^k")
    inv = [flint.fmpq(0)] * k
    inv[0] = flint.fmpq(1) / d0
    deg_d = len(dc)
    for idx_n in range(1, k):
        s = flint.fmpq(0)
        for j in range(1, min(idx_n + 1, deg_d)):
            if dc[j]:
                s += dc[j] * inv[idx_n - j]
        inv[idx_n] = -s / d0
    inv_f = flint.fmpq_poly(inv)
    A_f = flint.fmpq_poly((rem_f * inv_f).coeffs()[:k])
    diff_f = rem_f - A_f * dprime_f
    diff_c = diff_f.coeffs()
    if any(c != 0 for c in diff_c[:k]):
        raise ValueError("u^k does not divide diff exactly — check A_f")
    B_f = flint.fmpq_poly(diff_c[k:])
    uk_f = flint.fmpq_poly([0] * k + [1])

    checks = {
        "decomposition_exact": (quot_f * den_f + rem_f == num_f)
        and (A_f * dprime_f + uk_f * B_f == rem_f),
        "principal_part_at_zero_is_proper": (A_f == 0) or (A_f.degree() < k),
        "principal_part_at_roots_is_proper": (B_f == 0) or (B_f.degree() < dprime_f.degree()),
        "dprime_nonzero_at_zero": (dprime_f(0) != 0),
        "nonzero_poles_are_roots_of_unity": _is_cyclotomic_product(dprime_sp, u),
        "no_pole_at_q_eq_1": not (dprime_f(1) == 0 or dprime_f(-1) == 0),
    }

    with mpmath.workdps(max(100, OUT_DIGITS + 40)):
        u0_mp = mpmath.sqrt(mpmath.mpf(q0_str))
        ent_s = _fmt_sp(_eval_poly(quot_f, u0_mp))
        pp0_s = _fmt_sp(_eval_poly(A_f, u0_mp) / (u0_mp ** k))
        ppr_s = _fmt_sp(_eval_poly(B_f, u0_mp) / _eval_poly(dprime_f, u0_mp))

    return {
        "entire": ent_s,
        "pp_at_zero": pp0_s,
        "pp_at_roots": ppr_s,
        "checks": checks,
        "pole_order_at_zero": k,
        "denom_factor_no_zero": str(sp.factor(dprime_expr)),
    }


def compute_atom(Z: int, N: int) -> dict:
    """Run Term 6 for atom (Z, N) via the partial-fraction split."""
    A = Z + N

    if _flint is not None:
        t0 = time.time()
        num_f, den_f = _tr_m_atomic_tl_flint(Z, N)
        t_peel = time.time() - t0

        t0 = time.time()
        tr_u = _fmpq_poly_to_sympy(num_f, u_sym) / _fmpq_poly_to_sympy(den_f, u_sym)
        t_subs = time.time() - t0

        t0 = time.time()
        split = _split_polar_flint(num_f, den_f, u_sym, str(Q0))
        t_split = time.time() - t0
    else:
        t0 = time.time()
        tr_sym = tr_M_atomic(Z, N)
        t_peel = time.time() - t0

        t0 = time.time()
        tr_u = sp.together(lift_q_to_u(tr_sym, q_sym, u_sym))
        t_subs = time.time() - t0

        u0_sp = sp.sqrt(sp.Rational(str(Q0)))

        t0 = time.time()
        split = split_polar_at_u0(tr_u, u_sym, u0_sp)
        t_split = time.time() - t0

    pp_roots = split["pp_at_roots"]

    # Cross-check the auto-detected pole order against the closed-form
    # prediction for canonical pppnnn atomic braids (PR #539, merged
    # 2026-05-04).  D(u) = 2^(2A+1) · u^(18Z+21N+1) · (1+u²)^(3A−1).
    closed_form_pred = None
    closed_form_match = None
    if Z >= 1 and N >= 1:
        try:
            from d_u_closed_form_proof import closed_form_d_u
            cf = closed_form_d_u(Z, N, include_inter=True)
            closed_form_pred = cf["u_shift"]
            closed_form_match = (split["pole_order_at_zero"] == closed_form_pred)
        except (ImportError, ValueError, NotImplementedError):
            pass

    return {
        "Z": Z, "N": N, "A": A,
        "tr_M_u_symbolic_ops": int(sp.count_ops(tr_u)),
        "denom_pole_order_at_zero": split["pole_order_at_zero"],
        "denom_factor_no_zero": split["denom_factor_no_zero"],
        "closed_form_pole_order": closed_form_pred,
        "closed_form_match": closed_form_match,
        "elapsed_peel_sec":  round(t_peel,  3),
        "elapsed_subs_sec":  round(t_subs,  3),
        "elapsed_split_sec": round(t_split, 3),
        # Values at u0 as OUT_DIGITS-digit decimal strings, evaluated from
        # the exact split (no float64).  Real, because the coefficients are
        # rational and u0 is real.
        "entire_at_u0":      split["entire"],
        "pp_at_zero_at_u0":  split["pp_at_zero"],
        "pp_at_roots_at_u0": pp_roots,
        "term6_at_q0":       pp_roots,  # alias for downstream consumers
        "term6_at_q0_real":  pp_roots,
        "term6_at_q0_imag":  "0",
        "checks":            split["checks"],
    }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--atoms", type=str,
        default="proton,neutron,deuteron,tritium,helium-3,helium-4",
        help=(
            "Comma-separated atom labels to run.  Default: full A ≤ 4 "
            "spectrum (the partial-fraction split scales well; deuteron "
            "is ~8 s, helium-4 a few minutes)."
        ),
    )
    args = parser.parse_args()
    selected = set(args.atoms.split(","))

    print(
        "Term 6 — partial-fraction polar split on u-plane lift "
        "tr_M(u²); Term 6 = PP_at_roots(u₀)",
        flush=True,
    )
    print("=" * 72, flush=True)

    rows = []
    for label, Z, N in ATOMS_DEFAULT:
        if label not in selected:
            continue
        print(f"\n=== {label} (Z={Z}, N={N}, A={Z + N}) ===", flush=True)
        try:
            row = compute_atom(Z, N)
            row["atom"] = label
            print(
                f"  peel={row['elapsed_peel_sec']:.2f}s  "
                f"subs={row['elapsed_subs_sec']:.2f}s  "
                f"split={row['elapsed_split_sec']:.2f}s  "
                f"ops={row['tr_M_u_symbolic_ops']}  "
                f"k₀={row['denom_pole_order_at_zero']}",
                flush=True,
            )
            print(f"  Dprime (non-zero-pole denom) = "
                  f"{row['denom_factor_no_zero']}", flush=True)
            print(f"  entire(u₀)         = {row['entire_at_u0']}",
                  flush=True)
            print(f"  PP_0(u₀)           = {row['pp_at_zero_at_u0']}",
                  flush=True)
            print(f"  PP_roots(u₀) [T6]  = {row['pp_at_roots_at_u0']}",
                  flush=True)
            # Drop fluctuating per-row timings before adding to the
            # witness payload — they cause the witness-pipeline drift
            # detection to flag every regeneration as a substantive
            # change.  Console print above retains them for the run
            # log.
            row_for_witness = {
                k: v for k, v in row.items()
                if not k.startswith("elapsed_")
            }
            rows.append(row_for_witness)
        except Exception as exc:  # noqa: BLE001
            print(f"  FAILED: {type(exc).__name__}: {exc}", flush=True)
            rows.append({
                "atom": label, "Z": Z, "N": N, "A": Z + N,
                "error": f"{type(exc).__name__}: {exc}",
            })

    w = WitnessBuilder("term6-residues-at-roots", engine="sympy")
    w.set_description(
        "Term 6 of thm:six-term-mass-formula-complete via partial-"
        "fraction polar split on the u-plane lift tr_M(u²): "
        "tr_M(u²) = entire(u) + A(u)/u^k + B(u)/Dprime(u), with "
        "Term 6 = B(u₀)/Dprime(u₀) the principal-part contribution at "
        "non-zero poles only.  This split avoids per-pole residue "
        "extraction; sp.div + one sp.series-based power-series inversion "
        "deliver the answer in seconds where sp.residue scaled "
        "polynomially in atom size and timed out at deuteron.  "
        "Evaluation enabled by the Markov-axiom recursive ascent "
        "(#508 / PR #516) returning tr_M as a symbolic rational function "
        "in q^{1/2}."
    )
    w.set_content_block("thm:six-term-mass-formula-complete")
    w.add_parameter("q0", str(Q0))
    w.add_parameter("method", "partial_fraction_split_u_plane")
    w.add_parameter("output_digits", OUT_DIGITS)
    w.add_data("results", rows)
    for r in rows:
        w.add_assertion(f"{r['atom']}:computed", "error" not in r, True)
        for name, ok in (r.get("checks") or {}).items():
            w.add_assertion(f"{r['atom']}:{name}", bool(ok), True)
    # The closed-form pole order 18Z + 21N + 1 (d_u_closed_form_proof.py,
    # PR #539) is a claim of a different block; it is recorded per row as
    # data (`closed_form_match`), not asserted here.  On the reduced
    # fraction it matches helium-3 only (deuteron 46 vs 40, tritium 66 vs
    # 61, helium-4 78 vs 79), tracked on work item qou-vfy1.
    out_path = w.save()
    print(f"\n  → wrote {out_path}", flush=True)
    return 0


if __name__ == "__main__":
    sys.exit(main())

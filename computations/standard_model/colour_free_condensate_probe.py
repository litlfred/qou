#!/usr/bin/env python3
# polynomial_q_not_applicable: a statement about the group SO(10) and a polynomial with rational coefficients.
"""The colour-free projector as a strict local minimum of an SO(10)-invariant potential (rem:colour-free-condensate-potential).

A four-form phi on R^10 has 210 components. With hat(phi) = sum_{a<b<c<d} phi_abcd g_a g_b g_c g_d on the sixteen strand
sets with an odd number of strands, M = (1 - hat(phi))/4, |phi|^2 = sum_{a<b<c<d} phi_abcd^2, and
Q_ab = sum_{c,d,e} phi_acde phi_bcde with its trace part removed,

    V = tr (M^2 - M)^2 - kappa (|Q|^2 - (1152/5) |phi|^2).

At phi_0 (value 1 on the three products of two colour planes) M is the projector P onto the colour-free sets. The probe
computes the Hessian of both parts at phi_0 with integers only, their joint eigenvalues with multiplicity, and the
range of kappa for which the Hessian is positive on everything transverse to the SO(10) orbit. It also gives the bound on kappa below which V is bounded below.

Usage: python3 computations/standard_model/colour_free_condensate_probe.py
"""
from __future__ import annotations

from fractions import Fraction
from itertools import combinations, permutations, product
from pathlib import Path

import numpy as np  # float64-ok: exact int64/object integer tensor arithmetic only; no floating-point arrays
import sys as _sys
_sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "tools" / "qou-substrate" / "python"))
from qou_substrate.witness import WitnessBuilder  # noqa: E402

W_DIR = Path(__file__).resolve().parent
FORMS = list(combinations(range(10), 4))
INDEX = {c: i for i, c in enumerate(FORMS)}
STATES = [s for s in product((0, 1), repeat=5) if sum(s) % 2 == 1]


def parity(p) -> int:
    return (-1) ** sum(p[i] > p[j] for i in range(len(p)) for j in range(i + 1, len(p)))


def gamma(a: int, state, re: int, im: int):
    """Apply the a-th generator of the Clifford algebra to a basis state with a Gaussian-integer coefficient."""
    i, second = divmod(a, 2)
    sign = -1 if sum(state[:i]) % 2 else 1
    flipped = state[:i] + (1 - state[i],) + state[i + 1:]
    if second:  # [[0, -i], [i, 0]]
        re, im = (-im, re) if state[i] == 0 else (im, -re)
    return flipped, sign * re, sign * im


def four_products():
    """Real and imaginary parts of the 210 products of four generators on the sixteen states."""
    at = {s: k for k, s in enumerate(STATES)}
    real, imag = (np.zeros((210, 16, 16), dtype=np.int64) for _ in range(2))
    for n, form in enumerate(FORMS):
        for s in STATES:
            t, re, im = s, 1, 0
            for a in reversed(form):
                t, re, im = gamma(a, t, re, im)
            real[n, at[t], at[s]], imag[n, at[t], at[s]] = re, im
    return real, imag


def tensors():
    basis = np.zeros((210,) + (10,) * 4, dtype=np.int64)
    for n, form in enumerate(FORMS):
        for p in permutations(range(4)):
            basis[(n,) + tuple(form[k] for k in p)] = parity(p)
    return basis


def rank_mod(rows, prime=2147483629) -> int:
    """Rank over a prime field: a lower bound for the rank over the rationals."""
    m, rank = [[int(x) % prime for x in r] for r in rows], 0
    for col in range(len(m[0])):
        pivot = next((i for i in range(rank, len(m)) if m[i][col]), None)
        if pivot is None:
            continue
        m[rank], m[pivot] = m[pivot], m[rank]
        inv = pow(m[rank][col], -1, prime)
        for i in range(rank + 1, len(m)):
            if m[i][col]:
                f = m[i][col] * inv % prime
                m[i] = [(x - f * y) % prime for x, y in zip(m[i], m[rank])]
        rank += 1
    return rank


def joint_multiplicities(a, b, spec_a, spec_b):
    """Joint eigenvalues of commuting symmetric integer matrices, from exact traces of their spectral polynomials."""
    one = np.eye(len(a), dtype=object)
    a, b = a.astype(object), b.astype(object)

    def parts(m, spec):
        full = one
        for x in spec:
            full = full.dot(m - x * one)
        assert not full.any(), "a listed spectrum is incomplete"
        out = {}
        for x in spec:
            p, scale = one, 1
            for y in spec:
                if y != x:
                    p, scale = p.dot(m - y * one), scale * (x - y)
            out[x] = (p, scale)
        return out

    pa, pb = parts(a, spec_a), parts(b, spec_b)
    table = {}
    for x, (p, sp) in pa.items():
        for y, (q, sq) in pb.items():
            count = Fraction(int((p * q.T).sum()), sp * sq)
            assert count.denominator == 1
            if count:
                table[(x, y)] = int(count)
    return table


def main() -> int:
    real, imag = four_products()
    one = np.eye(16, dtype=np.int64)
    phi0 = np.zeros(210, dtype=np.int64)
    for i, j in combinations(range(3), 2):
        phi0[INDEX[(2 * i, 2 * i + 1, 2 * j, 2 * j + 1)]] = 1
    four_p = one - np.tensordot(phi0, real, 1)
    is_projector = (
        np.array_equal(four_p, np.diag([4 if len(set(s[:3])) == 1 else 0 for s in STATES]))
        and not np.tensordot(phi0, imag, 1).any()
    )
    # d(M^2 - M) = -(P G + G P - G)/4, so 128 Hess = Re <4P G + G 4P - 4G, same>
    lin = [np.array([(four_p @ g + g @ four_p - 4 * g).ravel() for g in part]) for part in (real, imag)]
    h1 = lin[0] @ lin[0].T + lin[1] @ lin[1].T
    # |Q|^2 with the trace part removed, and the compensating multiple of |phi|^2; 100 Hess
    basis = tensors()
    eq = basis.reshape(210, 10, 1000)
    w = np.tensordot(phi0, eq, 1)
    q0 = w @ w.T
    t0 = 10 * q0 - np.trace(q0) * np.eye(10, dtype=np.int64)
    first = np.einsum("iac,bc->iab", eq, w)
    first = first + first.transpose(0, 2, 1)
    first_t = 10 * first - np.einsum("iaa->i", first)[:, None, None] * np.eye(10, dtype=np.int64)
    grad = 2 * np.einsum("ab,iab->i", t0, first)
    lam = Fraction(int(grad @ phi0), 2 * 3 * 10)
    critical = all(Fraction(int(x), 10) == 2 * lam * int(y) for x, y in zip(grad, phi0))
    left = np.einsum("ab,iac->ibc", t0, eq).reshape(210, -1)
    h2 = 2 * np.einsum("iab,jab->ij", first_t, first_t) + 40 * (left @ eq.reshape(210, -1).T)
    h2 = h2 - int(200 * lam) * np.eye(210, dtype=np.int64)
    # both quartic parts at a single product e1^e2^e3^e4: tr (hat phi / 4)^4 and |Q|^2 decide where V is bounded below
    assert not imag[0].any()
    square = real[0] @ real[0]
    quartic = Fraction(int(np.trace(square @ square)), 256)
    q1 = eq[0] @ eq[0].T
    q1_norm = Fraction(int((q1 * q1).sum())) - Fraction(int(np.trace(q1)) ** 2, 10)
    kappa_bounded = quartic / q1_norm
    # tangent space of the orbit
    tensor0, orbit = np.tensordot(phi0, basis, 1), []
    for a, b in combinations(range(10), 2):
        rot = np.zeros((10, 10), dtype=np.int64)
        rot[a, b], rot[b, a] = 1, -1
        moved = sum(np.moveaxis(np.tensordot(rot, tensor0, (1, k)), 0, k) for k in range(4))
        orbit.append([int(moved[c]) for c in FORMS])
    orbit_dim = rank_mod(orbit)
    tangent = np.array(orbit).T
    table = joint_multiplicities(
        h1, h2, (0, 128, 256), (-115200, -86400, -57600, -28800, 0, 57600, 92160))
    hess = {(Fraction(x, 128), Fraction(y, 100)): n for (x, y), n in table.items()}
    kappa_max = min(x / y for x, y in hess if y > 0)
    transverse = sum(n for (x, y), n in hess.items() if (x, y) != (0, 0))
    strict = all(y < 0 for x, y in hess if x == 0 and y != 0) and transverse + orbit_dim == 210

    wb = WitnessBuilder("colour-free-condensate", engine="python", output_dir=W_DIR)
    checks = {
        "M_at_phi0_is_the_colour_free_projector": is_projector,
        "phi0_is_critical_for_the_second_part": critical,
        "hessians_commute": np.array_equal(h1 @ h2, h2 @ h1),
        "orbit_directions_are_flat": not (h1 @ tangent).any() and not (h2 @ tangent).any(),
        "all_other_directions_rise_for_small_kappa": strict,
    }
    for name, ok in checks.items():
        wb.add_assertion(name=name, computed=str(bool(ok)), expected="True", tolerance="0", source="exact integers")
    wb.set_description(
        "Hessian of an SO(10)-invariant quartic on the 210 at the projector onto colour-free strand sets, in integers.")
    wb.set_content_block("rem:colour-free-condensate-potential")
    wb.add_caveat("A strict local minimum up to SO(10). That it is the absolute minimum is not shown.")
    wb.add_data("dim_field", 210)
    wb.add_data("dim_orbit", orbit_dim)
    wb.add_data("dim_stabiliser", 45 - orbit_dim)
    wb.add_data("coefficient_of_phi_squared", str(lam))
    wb.add_data("flat_directions_beyond_the_orbit_at_kappa_zero", hess[(Fraction(0), Fraction(-576))])
    wb.add_data("kappa_max", str(kappa_max))
    wb.add_data("kappa_bounded_below", str(kappa_bounded))
    wb.add_data("hessian_table", [
        {"first_part": str(x), "second_part": str(y), "multiplicity": n} for (x, y), n in sorted(hess.items())])
    path = wb.save({"q0Anchor": "independent", "q0AnchorReason": "exact integer-arithmetic colour-free condensate enumeration; never reads q0", "arithmetic": "integers"})
    print(checks, orbit_dim, lam, kappa_max, kappa_bounded, {f"{x},{y}": n for (x, y), n in sorted(hess.items())}, path)
    return 0 if all(checks.values()) else 1


if __name__ == "__main__":
    raise SystemExit(main())

#!/usr/bin/env python3
"""Convention-D Markov trace of the v9 nucleus element (bean qou-m7py).

WHAT THIS REPLACES
------------------
`tools/hecke-engine/src/bin/v9.rs` records `tr_markov_f64` as
``Σ_w c_w · z^len(w)`` with ``z = 1/(√q + 1/√q)``. That is wrong twice:
the z is convention C (excised 2026-08-15), and the Markov trace is not
``z^len`` -- ``tr(σ₀σ₁σ₀) = h·z² + z``, not ``z³``.

THE OBJECT
----------
The v9 nucleus element for (Z, N) is the ordered crossing product

    E = Π_{k=1}^{A-1} Π_{i=0}^{k-1} X(type_i, type_k)(σ_i)

with types p…p n…n and, in v9's current (fixed) normalisation,
``X_pp = σ``, ``X_nn = σ − h = σ⁻¹``, ``2·X_pn = 2σ − h`` (doubled to stay
integral; ``pn`` counts these), ``h = q − q⁻¹``, ``σ² = hσ + 1``.

E is built exactly in the T_w (permutation) basis of H_A(q), coefficients in
ℤ[q^{±1/2}] with z formal, and its Ocneanu trace is taken by the recursion
``tr(x T_{A-1} y) = z·tr(xy)``. Only then is ``z = z_D = q³/(q²+1)``
substituted, and the result is evaluated at the proton pin, divided by
``2^pn`` (the same normalisation as v9's `*_f64` fields).

No stripping: this is the full product. v9 strips words mid-construction
whenever an element exceeds its word threshold (10B, 10Be, 12B and every
A > 12 certificate), and a stripped object is not a product, so its "trace"
is not defined by this probe. A = 12 exceeded this container's memory in
the T_w basis and is not computed.

Independent check, done when this probe was written (2026-10-11): for 4H,
5He, 5Li, 8Be and 8Li the element built here equals v9's own per-word dump
(`V9_DUMP_ELEM`) mapped to the T_w basis, coefficient for coefficient.
"""
from __future__ import annotations

import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parent.parent))
import _path_bridge as _bridge  # noqa: E402, F401
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)
del _sys, _Path, _bridge

import random
import time
from collections import defaultdict
from functools import lru_cache

import mpmath as mp

from witness_base import WitnessBuilder  # noqa: E402
from qou_substrate.constants import Q_50_DIGIT_STR, Q_MP  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
import flint  # noqa: E402

set_compute_dps(70)

# Coefficients in H_A(q) elements have z_power == 0 and even t_power = 2*k (q = t^2).
# Represent shifted elements as (q_shift, {perm: flint.fmpz_poly}) where true coeff is
# poly(q) * q^(-q_shift) = poly(t^2) * t^(-2*q_shift).
_F1 = flint.fmpz_poly([1])
_FQ = flint.fmpz_poly([0, 1])           # q
_FQ2_M1 = flint.fmpz_poly([-1, 0, 1])   # q^2 - 1 = q * h
_F1_MQ2 = flint.fmpz_poly([1, 0, -1])   # 1 - q^2 = -q * h
ONE = {(0, 0): 1}


def _mul_s_poly(elem, i):
    """Return (q * elem) · T_{s_i} in flint.fmpz_poly (adds +1 to q_shift)."""
    out = {}
    for w, c in elem.items():
        l = list(w)
        wi, wi1 = l[i], l[i + 1]
        l[i], l[i + 1] = wi1, wi
        ws = tuple(l)
        cq = c * _FQ
        prev = out.get(ws)
        out[ws] = cq if prev is None else (prev + cq)
        if wi > wi1:                    # q * T_w T_s = q * T_ws + (q^2 - 1) * T_w
            ch = c * _FQ2_M1
            prev_w = out.get(w)
            out[w] = ch if prev_w is None else (prev_w + ch)
    return {w: c for w, c in out.items() if c}


def word_to_elem(word, n):
    e = {tuple(range(n)): _F1}
    shift = 0
    for g in word:
        e = _mul_s_poly(e, g)
        shift += 1
    return (shift, e)


@lru_cache(maxsize=None)
def _tr_perm_poly(w):
    """Return (q_shift, {z_power: flint.fmpz_poly}) for tr(T_w)."""
    n = len(w)
    if n == 0:
        return (0, {0: _F1})
    if w[-1] == n - 1:
        return _tr_perm_poly(w[:-1])
    j = w.index(n - 1)
    x = w[:j] + w[j + 1:]                      # w = x · s_{n-2} … s_j, x ∈ S_{n-1}
    e = {x: _F1}
    e_shift = 0
    for i in range(n - 3, j - 1, -1):
        e = _mul_s_poly(e, i)
        e_shift += 1
    # Accumulate with common q_shift
    parts = []
    max_sh = 0
    for u, c in e.items():
        u_sh, u_map = _tr_perm_poly(u)
        tot_sh = e_shift + u_sh
        if tot_sh > max_sh:
            max_sh = tot_sh
        parts.append((tot_sh, c, u_map))
    acc = {}
    for tot_sh, c, u_map in parts:
        pad = max_sh - tot_sh
        c_pad = c if pad == 0 else (c * flint.fmpz_poly([0] * pad + [1]))
        for zp, up in u_map.items():
            nz = zp + 1
            prod = c_pad * up
            prev = acc.get(nz)
            acc[nz] = prod if prev is None else (prev + prod)
    acc = {zp: p for zp, p in acc.items() if p}
    return (max_sh, acc)


def trace(elem_shifted):
    e_shift, elem = elem_shifted
    # Accumulate {(z_power, t_power): int}
    acc = defaultdict(int)
    for w, c in elem.items():
        w_sh, w_map = _tr_perm_poly(w)
        tot_sh = e_shift + w_sh
        for zp, wp in w_map.items():
            prod = c * wp
            coeffs = prod.coeffs()
            for deg, val in enumerate(coeffs):
                iv = int(val)
                if iv:
                    acc[(zp, 2 * (deg - tot_sh))] += iv
    return {k: v for k, v in acc.items() if v}


def nucleus_element(z, n):
    a = z + n
    types = ["p"] * z + ["n"] * n
    e = {tuple(range(a)): _F1}
    shift = 0
    pn = 0
    for k in range(1, a):
        tk = types[k]
        for i in range(k):
            ti = types[i]
            s = _mul_s_poly(e, i)       # equals q * (e · T_{s_i})
            shift += 1
            if ti == tk == "p":
                e = s
            elif ti == tk == "n":
                # q * (e · (T_s - h)) = s + (1 - q^2) * e
                for w, cc in e.items():
                    term = cc * _F1_MQ2
                    prev = s.get(w)
                    s[w] = term if prev is None else (prev + term)
                e = {w: cc for w, cc in s.items() if cc}
            else:
                # q * (e · (2 T_s - h)) = 2 * s + (1 - q^2) * e
                pn += 1
                new = {w: 2 * cc for w, cc in s.items()}
                for w, cc in e.items():
                    term = cc * _F1_MQ2
                    prev = new.get(w)
                    new[w] = term if prev is None else (prev + term)
                e = {w: cc for w, cc in new.items() if cc}
    return (shift, e), pn


def evaluate(tr, zv, tv):
    return mp.fsum(v * zv ** zp * tv ** tp for (zp, tp), v in tr.items())


NUCLEI = [(_lab, *_nuclide(_lab).zn) for _lab in ("4H", "5He", "5Li", "8Be", "8Li", "10B", "10Be")]


def main() -> int:
    q0 = Q_MP
    t0 = mp.sqrt(q0)
    z_d = q0 ** 3 / (q0 ** 2 + 1)
    z_c = 1 / (t0 + 1 / t0)

    # Trace sanity: the gram.rs TR_M[5] identity, cyclicity, Markov property.
    s010 = trace(word_to_elem((0, 1, 0), 3))
    rng = random.Random(20261011)
    cyc_fail = mar_fail = 0
    for _ in range(200):
        a = tuple(rng.randrange(4) for _ in range(rng.randrange(7)))
        b = tuple(rng.randrange(4) for _ in range(rng.randrange(7)))
        if trace(word_to_elem(a + b, 5)) != trace(word_to_elem(b + a, 5)):
            cyc_fail += 1
        x = tuple(g for g in a if g < 3)
        lhs = trace(word_to_elem(x + (3,), 5))
        rhs = {(zp + 1, tp): v for (zp, tp), v in trace(word_to_elem(x, 5)).items()}
        if lhs != rhs:
            mar_fail += 1

    rows = []
    for name, z, n in NUCLEI:
        t_start = time.time()
        e, pn = nucleus_element(z, n)
        tr = trace(e)
        den = mp.mpf(2) ** pn
        rows.append({
            "nucleus": name, "Z": z, "N": n, "pn_count": pn,
            "n_permutations": len(e[1]),
            "tr_markov_D": mp.nstr(evaluate(tr, z_d, t0) / den, 40),
            "tr_markov_C_correct_trace": mp.nstr(evaluate(tr, z_c, t0) / den, 40),
            "trace_zh_exact": [[zp, tp, str(v)] for (zp, tp), v in sorted(tr.items())],
            "seconds": f"{time.time() - t_start:.2f}",
        })
        print(f"  {name:5s} pn={pn:3d} perms={len(e[1]):6d} "
              f"tr_D={rows[-1]['tr_markov_D'][:22]}  ({rows[-1]['seconds']}s)", flush=True)

    w = WitnessBuilder("v9-markov-trace-convention-d", engine="python-exact")
    w.set_description(
        "Exact Ocneanu/Markov trace of the v9 nucleus crossing product at "
        "convention D, z = q^3/(q^2+1), proton pin, divided by 2^pn. Replaces "
        "v9's tr_markov_f64, which weights words by z^len with convention-C z "
        "and is not a Markov trace. Full product only (no stripping)."
    )
    w.set_audit_only("beans/defs/qou-m7py (2026-10-11 entry)")
    w.add_parameter("q0", Q_50_DIGIT_STR)
    w.add_parameter("z_convention", "D: q^3/(q^2+1)")
    w.add_data("rows", rows)
    w.add_data("not_computed", {
        "12B": "T_w-basis product exceeded container memory at A = 12",
        "A>12 certificates": "v9 strips mid-construction; the stored object is not a product",
    })
    w.add_assertion(name="tr_s0s1s0_is_hz2_plus_z", computed=sorted(s010.items()),
                    expected=sorted({(1, 0): 1, (2, 2): 1, (2, -2): -1}.items()),
                    source="gram.rs TR_M[5] = h z^2 + z")
    w.add_assertion(name="trace_cyclic_on_200_random_pairs", computed=cyc_fail, expected=0,
                    source="tr(ab) = tr(ba)")
    w.add_assertion(name="markov_property_on_200_random_words", computed=mar_fail, expected=0,
                    source="tr(x T_{n-1}) = z tr(x)")
    w.save()
    return 0 if (cyc_fail == 0 and mar_fail == 0) else 1


if __name__ == "__main__":
    raise SystemExit(main())

#!/usr/bin/env python3
"""
Intermediate knot detection during atom NF construction.

Builds atoms nucleon-by-nucleon, detecting which knot pattern
the intermediate NF most closely matches at each step. Uses
cosine similarity against reference knot NFs, plus Frobenius
norm and LP dual shadow prices.

Key finding: Z=N nuclei show trefoil/hopf alternation at each
pn pair addition. Double-magic nuclei (¹⁶O) converge to unknot.

Usage:
    python3 intermediate_knot_detection.py
"""
def _save_silent_witness(_wb, extra=None):
    """Write a descriptive/exploratory witness without a vacuous allPassed claim (qou-srvu)."""
    import json as _json
    from qou_substrate.witness import (
        _check_raw_float64,
        _witness_builder_json_default,
        atomic_write_json,
    )
    _out_path = _wb._output_dir / f"{_wb.name}.witness.json"
    _payload = _wb.build()
    if extra:
        _payload.update(extra)
    if _out_path.exists():
        try:
            _existing = _json.loads(_out_path.read_text(encoding="utf-8"))
            for _k, _v in _existing.items():
                if _k.startswith("q0") and _k not in _payload:
                    _payload[_k] = _v
        except Exception:
            pass
    if not _payload.get("assertions"):
        _payload.pop("allPassed", None)
        _payload.pop("assertions", None)
    _check_raw_float64(_payload, _out_path.name)
    return atomic_write_json(_out_path, _payload, default=_witness_builder_json_default)

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import sys
import numpy as np  # float64-ok: 53-bit numpy diagnostic kernel (recorded via f64_repr_strings)
from qou_substrate.precision import f64_repr_strings
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from hecke_core import (
    hm, check_frobenius, G, z, h, q0, qi, NF_NAMES,
    W_SYM, W_STD, W_ALT,
)
from q_parameter import Q, Q_INV, HA, Q_50_DIGIT_STR
from witness_base import WitnessBuilder
from fractions import Fraction

from mpmath import iv

# Certified arithmetic (bean qou-j2lh): every NF here is built in interval
# arithmetic (mpmath iv, IV_DPS digits) around the pin's exact decimal q
# (Q_50_DIGIT_STR), with the H_3 structure constants of pyhecke.gram
# (`_hm_mp`). Exact rationals were tried first: their size explodes over the
# ~10³ multiplications of ⁴⁰Ca. The knot label is the argmax of the cosine
# similarity, and it is CERTIFIED: the interval of (best − runner-up) in
# signed squared cosine must exclude 0, else the run stops. The margin's lower
# bound is recorded. Frobenius / Gram diagnostics below are float64 views of
# the NF (display only).
IV_DPS = 400
iv.dps = IV_DPS
_Q_FR = Fraction(Q_50_DIGIT_STR)
Q_IV = iv.mpf(_Q_FR.numerator) / _Q_FR.denominator
h_val = Q_IV - 1 / Q_IV
_ZERO, _ONE = iv.mpf(0), iv.mpf(1)

_HM_TABLES = {
    0: [(0, [(1, 'c'), (0, 'd')]), (1, [(1, 'ch'), (0, 'c'), (1, 'd')]),
        (2, [(3, 'c'), (2, 'd')]), (3, [(3, 'ch'), (2, 'c'), (3, 'd')]),
        (4, [(5, 'c'), (4, 'd')]), (5, [(5, 'ch'), (4, 'c'), (5, 'd')])],
    1: [(0, [(2, 'c'), (0, 'd')]), (1, [(4, 'c'), (1, 'd')]),
        (2, [(2, 'ch'), (0, 'c'), (2, 'd')]), (3, [(5, 'c'), (3, 'd')]),
        (4, [(4, 'ch'), (1, 'c'), (4, 'd')]), (5, [(5, 'ch'), (3, 'c'), (5, 'd')])],
}


def hm(nf, c, d, gen):
    """NF × (c·σ_gen + d·1) in interval arithmetic (pyhecke.gram tables)."""
    c, d = iv.mpf(c), iv.mpf(d)
    co = {'c': c, 'd': d, 'ch': c * h_val}
    out = [_ZERO] * 6
    for src, tgts in _HM_TABLES[gen]:
        for tgt, key in tgts:
            out[tgt] += nf[src] * co[key]
    return out
# 6th weight is the Ocneanu value on the longest element:
# tr(T_{s1s2s1}) = z*tr(T_{s1}^2) = z(h z + 1) = h z^2 + z, from the
# defining Markov property tr(x T_n y) = z tr(xy) plus T^2 = h T + 1.
# z^3 (the z^len(w) guess) is NOT a trace: it is non-cyclic, so the
# Gram tr(b_i b_j) comes out asymmetric. Bean qou-isu5.
tr_basis = np.array([1, z, z, z**2, z**2, HA * z**2 + z])


def ref_knot_nf(name):
    nf = [_ONE] + [_ZERO] * 5
    if name == 'unknot':
        pass
    elif name == 'trefoil':
        for _ in range(3):
            nf = hm(nf, 1, 0, 0)
    elif name == 'inv_trefoil':
        for _ in range(3):
            nf = hm(nf, 1, -h_val, 0)
    elif name == 'figure_eight':
        nf = hm(nf, 1, 0, 0)
        nf = hm(nf, 1, -h_val, 1)
        nf = hm(nf, 1, -h_val, 0)
        nf = hm(nf, 1, 0, 1)
    elif name == 'B3':
        for _ in range(3):
            nf = hm(nf, 1, 0, 0)
            nf = hm(nf, 1, -h_val, 1)
    elif name == 'hopf':
        nf = hm(nf, 1, 0, 0)
        nf = hm(nf, 1, 0, 0)
    return nf


REFS = {n: ref_knot_nf(n) for n in
        ['unknot', 'trefoil', 'inv_trefoil', 'figure_eight', 'B3', 'hopf']}


def _dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def _signed_cos2(a, b):
    """Interval for sign(a·b)·cos²(a, b); the sign of a·b must be certified."""
    ab, aa, bb = _dot(a, b), _dot(a, a), _dot(b, b)
    if not (aa.a > 0 and bb.a > 0):
        raise ValueError("zero (or uncertified) NF norm")
    c2 = ab * ab / (aa * bb)
    if ab.a > 0:
        return c2
    if ab.b < 0:
        return -c2
    raise ValueError("sign of the inner product is not certified")


def best_knot_match(nf_test):
    """Certified argmax of the cosine similarity over REFS. Returns (name,
    cos as float for display, lower bound of the signed-cos² margin to the
    runner-up). Stops if the intervals do not separate the winner."""
    scored = sorted(((_signed_cos2(nf_test, ref), name)
                     for name, ref in REFS.items()),
                    key=lambda t: t[0].mid, reverse=True)
    (top, best), (second, _) = scored[0], scored[1]
    margin = top - second
    if not margin.a > 0:
        raise ValueError(f"best knot match not certified: margin {margin}")
    t = float(top.mid)  # float64-ok: 53-bit cosine diagnostic from certified interval midpoint
    cos = (abs(t) ** 0.5) * (1 if t >= 0 else -1)
    return best, cos, margin.a


def detect_intermediates(Z, N):
    A = Z + N
    ordering = []
    pc, nc = 0, 0
    for k in range(A):
        if (k % 2 == 0 and pc < Z) or nc >= N:
            ordering.append('p')
            pc += 1
        else:
            ordering.append('n')
            nc += 1

    nf = [_ONE] + [_ZERO] * 5
    steps = []

    for k in range(A):
        nuc = ordering[k]
        if nuc == 'p':
            for _ in range(3):
                nf = hm(nf, 1, 0, 0)
                nf = hm(nf, 1, -h_val, 1)
            nf = hm(nf, 1, 0, 0)
            nf = hm(nf, 1, -h_val / 2, 0)
            nf = hm(nf, 1, -h_val / 2, 1)
            nf = hm(nf, 1, 0, 0)
            nf = hm(nf, 1, 0, 0)
        else:
            for _ in range(3):
                nf = hm(nf, 1, 0, 0)
                nf = hm(nf, 1, -h_val, 1)
            nf = hm(nf, 1, -h_val / 2, 0)
            nf = hm(nf, 1, -h_val / 2, 0)
            nf = hm(nf, 1, -h_val, 1)
            nf = hm(nf, 1, 0, 0)
            nf = hm(nf, 1, 0, 0)

        for prev in range(k):
            ti, tj = ordering[prev], ordering[k]
            if ti == 'p' and tj == 'p':
                nf = hm(nf, 1, 0, 0)
            elif ti == 'n' and tj == 'n':
                nf = hm(nf, 1, -h_val, 0)
            else:
                nf = hm(nf, 1, -h_val / 2, 0)

        Z_k = sum(1 for x in ordering[:k + 1] if x == 'p')
        N_k = k + 1 - Z_k
        knot_match, cos_sim, margin = best_knot_match(nf)
        x = np.array([float(v.mid) for v in nf])  # float64-ok: 53-bit numpy diagnostic kernel
        Gx = G @ x
        frob = float(x @ Gx)  # float64-ok: 53-bit numpy diagnostic scalar
        min_gx = float(min(Gx))  # float64-ok: 53-bit numpy diagnostic scalar
        tight_idx = int(np.argmin(Gx))
        tr_m = float(x @ tr_basis)  # float64-ok: 53-bit numpy diagnostic scalar
        stable = all(float(g) >= -1e-10 for g in Gx)  # float64-ok: 53-bit numpy diagnostic check

        steps.append({
            'A': k + 1, 'Z': Z_k, 'N': N_k, 'nuc': nuc,
            'knot': knot_match, 'cos_sim': round(cos_sim, 4),
            'match_margin_signed_cos2': f"{float(margin):.6e}",  # float64-ok: frozen witness diagnostic format
            'frob': round(frob, 4), 'min_Gx': round(min_gx, 4),
            'tight': NF_NAMES[tight_idx], 'tr_M': round(tr_m, 6),
            'stable': stable,
        })

    # Electrons
    for _ in range(Z):
        nf = hm(nf, 1, -h_val, 1)

    knot_f, cos_f, margin_f = best_knot_match(nf)
    x = np.array([float(v.mid) for v in nf])  # float64-ok: 53-bit numpy diagnostic kernel
    Gx = G @ x
    steps.append({
        'A': A, 'Z': Z, 'N': N, 'nuc': 'e⁻',
        'knot': knot_f, 'cos_sim': round(cos_f, 4),
        'match_margin_signed_cos2': f"{float(margin_f):.6e}",  # float64-ok: frozen witness diagnostic format
        'frob': round(float(x @ Gx), 4),  # float64-ok: 53-bit numpy diagnostic scalar
        'min_Gx': round(float(min(Gx)), 4),  # float64-ok: 53-bit numpy diagnostic scalar
        'tight': NF_NAMES[int(np.argmin(Gx))],
        'tr_M': round(float(x @ tr_basis), 6),  # float64-ok: 53-bit numpy diagnostic scalar
        'stable': all(float(g) >= -1e-10 for g in Gx),  # float64-ok: 53-bit numpy diagnostic check
    })

    return steps


ATOMS = [
    ("²H", 1, 1), ("³H", 1, 2), ("⁴He", 2, 2),
    ("⁶Li", 3, 3), ("¹²C", 6, 6), ("¹⁶O", 8, 8),
    ("⁴⁰Ca", 20, 20),
]

all_results = {}
for name, Z, N in ATOMS:
    steps = detect_intermediates(Z, N)
    all_results[name] = steps

    print(f"=== {name} (Z={Z}, N={N}) ===")
    print(f"{'Step':>4} {'(Z,N)':>7} {'Knot':>15} {'cos':>6} {'||G||':>8} {'min_Gx':>7} {'tight':>5}")
    print("-" * 60)
    for s in steps:
        marker = " ★" if s['cos_sim'] > 0.8 else ""
        print(
            f"{s['A']:>4} ({s['Z']},{s['N']})"
            f"{s['knot']:>15} {s['cos_sim']:>6.3f}"
            f"{s['frob']:>8.1f} {s['min_Gx']:>7.3f} {s['tight']:>5}{marker}"
        )
    print()

# Witness
from _precision import set_compute_dps
set_compute_dps(70)
w = WitnessBuilder("intermediate-knot-detection", engine="python")
w.set_description(
    "Intermediate knot detection during atom NF construction. "
    "At each step (nucleon addition), the NF is compared against "
    "reference knot signatures via cosine similarity. LP dual shadow "
    "prices (tightest Frobenius constraint) tracked per step. "
    "Finding: Z=N nuclei show trefoil/hopf alternation; "
    "double-magic nuclei converge to unknot."
)
w.set_content_block("prop:confined-knot-binding")
w.add_parameter("q", Q_50_DIGIT_STR)
w.add_parameter("reference_knots", list(REFS.keys()))

for name, Z, N in ATOMS:
    steps = all_results[name]
    # float64 by construction (numpy kernel): record at the 53 bits computed
    w.add_data(name, f64_repr_strings(steps))
    final = steps[-1]
    # DEMOTED, and NOT converted to a per-atom cos_sim threshold (bean
    # qou-3e5m). My own triage proposed lifting `cos_sim > 0.7` out of this
    # guard and asserting it. Measured, that is wrong: only 2 of the 7 atoms
    # clear 0.7 (³H 0.9987, ⁴He 0.965) while ²H 0.0121, ⁶Li 0.1006, ¹²C 0.6666,
    # ¹⁶O 0.6033 and ⁴⁰Ca 0.3667 do not, and those are correct outcomes -- not
    # every atom matches a reference knot. A per-atom assertion would fail on
    # working behaviour.
    #
    # What is left is the knot's IDENTITY, and asserting a label against itself
    # decides nothing: the guard already establishes that detection happened,
    # and no second route predicts WHICH knot without hard-coding the observed
    # answer, which would be a fit. So the identity is recorded as data.
    if final['cos_sim'] > 0.7:
        # `cos_sim` is deliberately NOT repeated as a field here: it is already
        # in this atom's `steps` payload above, and copying it back in as a
        # Python float added two raw-float64 fields to the witness (the ratchet
        # caught it, 350 -> 352). The formatted value in `source` carries the
        # number for a reader without re-introducing the type.
        w.add_data(f"knot_detected({name})", {
            "knot": final['knot'],
            "source": f"cosine_similarity={final['cos_sim']:.3f} > 0.7",
        })

_save_silent_witness(w)

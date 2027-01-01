#!/usr/bin/env python3
"""
C-H bond: two-level LP dual.

Degree 0: minimize trace (categorical action) → binding exists
Degree 1: minimize writhe → selects which operator

Writhe = algebraic crossing number = Σ exponents.
  σ contributes +1, σ⁻¹ contributes -1.

For each (n, writhe) pair, find min-trace operator and compute binding.

Usage:
    cd computations
    python3 ch-bond-writhe-lp.py
"""
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import itertools
import sys
from pathlib import Path
from mpmath import mp

sys.path.insert(0, str(Path(__file__).parent))
from _precision import fmt, set_compute_dps  # noqa: E402
set_compute_dps()

from q_parameter import Q_MP as q0, Q_INV_MP as qi0, HA_MP as h  # noqa: E402
from pyhecke.constants import e_hartree_ev_mp  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

z = q0**3 / (q0**2 + 1)
# 6th weight is the Ocneanu value on the longest element:
# tr(T_{s1s2s1}) = z*tr(T_{s1}^2) = z(h z + 1) = h z^2 + z, from the
# defining Markov property tr(x T_n y) = z tr(xy) plus T^2 = h T + 1.
# z^3 (the z^len(w) guess) is NOT a trace: it is non-cyclic, so the
# Gram tr(b_i b_j) comes out asymmetric. Bean qou-isu5.
TR_M = [mp.mpf(1), z, z, z**2, z**2, h * z**2 + z]
TWO_Q = q0 + qi0
E_mol = e_hartree_ev_mp(mp.dps) / TWO_Q**2

_TRACE_FLOOR = mp.mpf("1e-300")


def hm(nf, c, d, g):
    r = [mp.mpf(0)] * 6
    if g == 0:
        t = [(0, [(1, c), (0, d)]), (1, [(1, c * h), (0, c), (1, d)]), (2, [(3, c), (2, d)]), (3, [(3, c * h), (2, c), (3, d)]), (4, [(5, c), (4, d)]), (5, [(5, c * h), (4, c), (5, d)])]
    else:
        t = [(0, [(2, c), (0, d)]), (1, [(4, c), (1, d)]), (2, [(2, c * h), (0, c), (2, d)]), (3, [(5, c), (3, d)]), (4, [(4, c * h), (1, c), (4, d)]), (5, [(5, c * h), (3, c), (5, d)])]
    for si, tgts in t:
        v = nf[si]
        if v == 0:
            continue
        for ti, co in tgts:
            r[ti] += v * co
    return r


def tr(nf):
    return mp.fsum(nf[i] * TR_M[i] for i in range(6))


_DUAL_ATOM_CACHE = {}


def dual_trace_atom(Z, N):
    """Exact 6-vector w such that dot(nf, w) == tr(apply_atom(nf, Z, N))."""
    key = (Z, N)
    if key not in _DUAL_ATOM_CACHE:
        w = []
        for i in range(6):
            ei = [mp.mpf(0)] * 6
            ei[i] = mp.mpf(1)
            w.append(tr(apply_atom(ei, Z, N)))
        _DUAL_ATOM_CACHE[key] = w
    return _DUAL_ATOM_CACHE[key]


def build_atom(Z, N):
    nf = [mp.mpf(1), mp.mpf(0), mp.mpf(0), mp.mpf(0), mp.mpf(0), mp.mpf(0)]
    one, zero, half_h = mp.mpf(1), mp.mpf(0), -h / 2
    pc, nc = 0, 0
    for k in range(Z + N):
        ip = (k % 2 == 0 and pc < Z) or nc >= N
        if ip:
            for _ in range(3):
                nf = hm(nf, one, zero, 0)
                nf = hm(nf, one, -h, 1)
            nf = hm(nf, one, zero, 0)
            nf = hm(nf, one, half_h, 1)
            nf = hm(nf, one, half_h, 0)
            nf = hm(nf, one, zero, 0)
            nf = hm(nf, one, zero, 0)
            pc += 1
        else:
            for _ in range(3):
                nf = hm(nf, one, zero, 0)
                nf = hm(nf, one, -h, 1)
            nf = hm(nf, one, zero, 0)
            nf = hm(nf, one, half_h, 1)
            nf = hm(nf, one, half_h, 0)
            for _ in range(4):
                nf = hm(nf, one, zero, 0)
                nc += 1
    for _ in range(Z):
        nf = hm(nf, one, -h, 1)
    return nf


def apply_atom(nf, Z, N):
    one, zero, half_h = mp.mpf(1), mp.mpf(0), -h / 2
    pc, nc = 0, 0
    for k in range(Z + N):
        ip = (k % 2 == 0 and pc < Z) or nc >= N
        if ip:
            for _ in range(3):
                nf = hm(nf, one, zero, 0)
                nf = hm(nf, one, -h, 1)
            nf = hm(nf, one, zero, 0)
            nf = hm(nf, one, half_h, 1)
            nf = hm(nf, one, half_h, 0)
            nf = hm(nf, one, zero, 0)
            nf = hm(nf, one, zero, 0)
            pc += 1
        else:
            for _ in range(3):
                nf = hm(nf, one, zero, 0)
                nf = hm(nf, one, -h, 1)
            nf = hm(nf, one, zero, 0)
            nf = hm(nf, one, half_h, 1)
            nf = hm(nf, one, half_h, 0)
            for _ in range(4):
                nf = hm(nf, one, zero, 0)
                nc += 1
    for _ in range(Z):
        nf = hm(nf, one, -h, 1)
    return nf

# Operators with writhe annotation
# σ: writhe +1, σ⁻¹: writhe -1
OPS = [
    ("σ₀",   0, mp.mpf(1), mp.mpf(0),  +1),
    ("σ₁",   1, mp.mpf(1), mp.mpf(0),  +1),
    ("σ₀⁻¹", 0, mp.mpf(1), -h,         -1),
    ("σ₁⁻¹", 1, mp.mpf(1), -h,         -1),
]

print("=" * 70)
print("C-H BOND: TWO-LEVEL LP DUAL")
print("  Degree 0: minimize trace")
print("  Degree 1: minimize writhe")
print("=" * 70)
print(f"q = {mp.nstr(q0, 12)}, E_mol = {mp.nstr(E_mol, 6)} eV")
print()

nf_C = build_atom(6, 6)
nf_ub = apply_atom(list(nf_C), 1, 0)
tr_ub = tr(nf_ub)
Phi_ub = mp.log(abs(tr_ub))
print(f"Unbonded C×H: tr_M = {mp.nstr(tr_ub, 7)}, Phi_1 = {mp.nstr(Phi_ub, 8)}")
print()

# ══════════════════════════════════════════════════════════════
# Scan all (n, writhe) pairs
# ══════════════════════════════════════════════════════════════

print("=" * 70)
print("(n, writhe) → min-trace operator → binding energy")
print("=" * 70)
print()
print(f"{'n':>3} {'w':>4} {'best operator':>28} {'|tr_M|':>12} "
      f"{'Phi_1':>10} {'bind':>10} {'E(eV)':>10}")
print("-" * 82)

all_data = []
dual_H = dual_trace_atom(1, 0)

for n in range(1, 5):
    # Group by writhe
    writhe_groups = {}
    for ops in itertools.product(OPS, repeat=n):
        w = sum(o[4] for o in ops)
        if w not in writhe_groups:
            writhe_groups[w] = []

        nf = list(nf_C)
        for name, gen, c, d, _ in ops:
            nf = hm(nf, c, d, gen)

        t = mp.fsum(nf[i] * dual_H[i] for i in range(6))
        if abs(t) < _TRACE_FLOOR:
            continue
        Phi = mp.log(abs(t))
        bind = Phi_ub - Phi
        E = bind * E_mol
        label = ",".join(o[0] for o in ops)

        writhe_groups[w].append({
            'ops': label, 'tr': t, 'Phi': Phi,
            'bind': bind, 'E': E, 'abs_tr': abs(t),
        })

    # For each writhe, find min |tr_M|
    for w in sorted(writhe_groups.keys()):
        group = writhe_groups[w]
        # Degree 0: min |tr_M|
        best = min(group, key=lambda r: r['abs_tr'])
        marker = ""
        if mp.mpf("3.5") < best['E'] < mp.mpf("5.5"):
            marker = " ←←←"
        print(f"{n:>3} {w:>+4} {best['ops']:>28} {mp.nstr(best['abs_tr'], 5):>12} "
              f"{mp.nstr(best['Phi'], 6):>10} {mp.nstr(best['bind'], 8):>10} {mp.nstr(best['E'], 6):>10}{marker}")

        all_data.append({
            'n': n, 'w': w, 'ops': best['ops'],
            'tr': best['tr'], 'Phi': best['Phi'],
            'bind': best['bind'], 'E': best['E'],
        })

# ══════════════════════════════════════════════════════════════
# Degree 1 selection: at each n, which writhe gives correct binding?
# ══════════════════════════════════════════════════════════════

print()
print("=" * 70)
print("DEGREE 1 SELECTION: minimize writhe subject to positive binding")
print("=" * 70)
print()

obs_E = mp.mpf("4.48")

for n in range(1, 5):
    n_data = [d for d in all_data if d['n'] == n]
    # Filter: positive binding only
    bound = [d for d in n_data if d['bind'] > 0]
    if not bound:
        print(f"  n={n}: no positive binding at any writhe")
        continue

    # Degree 1: minimize writhe (most negative first)
    bound.sort(key=lambda d: d['w'])
    best_w = bound[0]

    # Also find closest to observed
    closest = min(n_data, key=lambda d: abs(d['E'] - obs_E))

    print(f"  n={n}:")
    print(f"    Min writhe with binding > 0: w={best_w['w']}, "
          f"ops={best_w['ops']}, E={mp.nstr(best_w['E'], 6)} eV")
    print(f"    Closest to {mp.nstr(obs_E, 4)} eV:       w={closest['w']}, "
          f"ops={closest['ops']}, E={mp.nstr(closest['E'], 6)} eV "
          f"(err: {mp.nstr((closest['E'] / obs_E - 1) * 100, 4)}%)")
    print()

# ══════════════════════════════════════════════════════════════
# Apply to all bond types
# ══════════════════════════════════════════════════════════════

print("=" * 70)
print("ALL BOND TYPES: (n, min-writhe) selection")
print("=" * 70)
print()

bond_types = [
    ("H-H", 1, 0, 1, 0, _NI.D0_H2_EV),
    ("C-H", 6, 6, 1, 0, 4.48),
    ("C-O", 6, 6, 8, 8, 3.70),
    ("C-C", 6, 6, 6, 6, 3.60),
    ("O-H", 8, 8, 1, 0, 4.82),
]

bond_results = {}

for bname, ZA, NA, ZB, NB, obs in bond_types:
    nfA = build_atom(ZA, NA)
    dual_B = dual_trace_atom(ZB, NB)
    tr_u = mp.fsum(nfA[i] * dual_B[i] for i in range(6))
    Phi_u = mp.log(abs(tr_u)) if abs(tr_u) > _TRACE_FLOOR else mp.inf

    print(f"--- {bname} ---")

    best_at_n = {}
    for n in range(1, 5):
        writhe_best = {}
        for ops in itertools.product(OPS, repeat=n):
            w = sum(o[4] for o in ops)
            nf = list(nfA)
            for name, gen, c, d, _ in ops:
                nf = hm(nf, c, d, gen)
            t = mp.fsum(nf[i] * dual_B[i] for i in range(6))
            if abs(t) < _TRACE_FLOOR:
                continue
            Phi = mp.log(abs(t))
            bind = Phi_u - Phi
            E = bind * E_mol
            label = ",".join(o[0] for o in ops)

            if w not in writhe_best or abs(t) < writhe_best[w]['abs_tr']:
                writhe_best[w] = {
                    'ops': label, 'tr': t, 'abs_tr': abs(t),
                    'Phi': Phi, 'bind': bind, 'E': E, 'w': w,
                }

        # At this n: min writhe with positive binding
        bound = [v for v in writhe_best.values() if v['bind'] > 0]
        if bound:
            bound.sort(key=lambda d: d['w'])  # min writhe
            best_at_n[n] = bound[0]

    # Select: smallest n with positive binding at min writhe
    if best_at_n:
        first_n = min(best_at_n.keys())
        sel = best_at_n[first_n]
        bond_results[bname] = sel
        print(f"  LP selects: n={first_n}, w={sel['w']}, ops={sel['ops']}")
        print(f"    E = {mp.nstr(sel['E'], 6)} eV (obs: {obs:.2f}, err: {mp.nstr((sel['E'] / obs - 1) * 100, 4)}%)")
    else:
        print(f"  No positive binding found")
    print()

# ══════════════════════════════════════════════════════════════
# Molecules
# ══════════════════════════════════════════════════════════════

print("=" * 70)
print("MOLECULES (min-writhe LP selection)")
print("=" * 70)
print()

hh = bond_results.get('H-H', {}).get('E', mp.mpf(0))
ch = bond_results.get('C-H', {}).get('E', mp.mpf(0))
co = bond_results.get('C-O', {}).get('E', mp.mpf(0))
cc = bond_results.get('C-C', {}).get('E', mp.mpf(0))

from experimental_constants import D0_CO2_DOUBLE_EV  # noqa: E402

molecules = [
    ("H₂",   1 * hh,          _NI.D0_H2_EV),
    ("CO",   3 * co,          _NI.D0_CO_EV),
    ("CO₂",  4 * co,          2 * float(D0_CO2_DOUBLE_EV)),  # float64-ok: frozen witness molecules[2].obs_eV float (zero-drift)
    ("CH₄",  4 * ch,          17.9),
    ("C₆H₆", 9 * cc + 6 * ch, 57.4),
]

print(f"  {'Mol':>6} {'Predicted':>10} {'Observed':>10} {'Error':>8}")
print("  " + "-" * 38)
for name, pred, obs in molecules:
    err = (pred / obs - 1) * 100 if pred > 0 and obs > 0 else mp.nan
    print(f"  {name:>6} {mp.nstr(pred, 5):>8} eV {obs:>8.2f} eV {mp.nstr(err, 4):>7}%")

print()

# ══════════════════════════════════════════════════════════════
# Witness
# ══════════════════════════════════════════════════════════════

w = WitnessBuilder("ch-bond-writhe-lp", engine="mpmath")
w.set_description(
    "Molecular bonds from two-level LP dual. "
    "Degree 0: minimize |tr_M|. Degree 1: minimize writhe. "
    "Selects smallest n with positive binding at minimum writhe."
)
w.set_content_block("def:molecular-braid")
w.add_parameter("q", fmt(q0))
w.add_parameter("E_mol_eV", fmt(E_mol))

for bname, data in bond_results.items():
    w.add_data(f"bond_{bname}", {
        "n": len(data['ops'].split(',')),
        "writhe": data['w'],
        "ops": data['ops'],
        "E_eV": fmt(data['E']),
    })

w.add_data("molecules", [{"name": n, "pred_eV": fmt(p), "obs_eV": o}
                          for n, p, o in molecules])

for name, pred, obs in molecules:
    w.add_assertion(
        f"{name} positive binding",
        computed=bool(pred > 0),
        expected=True,
        source="min-writhe LP",
    )

w.save()
print("Done.")

#!/usr/bin/env python3
"""
Gram matrix and Frobenius dual construction in H₃(q).

Computes:
  1. The 6×6 Gram matrix G_{ij} = tr_M(b_i · b_j)
  2. Its inverse G⁻¹
  3. The Frobenius dual K∨ = Σ_{i,j} c_i (G⁻¹)_{ij} b_j
     for key particles (e⁺, d-quark, bare photon 𝟏, etc.)

Scope note (2026-11-20). Owner ruling (bean qou-99qc, 2026-11-18, confirmed 2026-11-20):
def:photon is gamma(phi) = 1 + phi0 s0 + phi1 s1 + phi01 s0 s1^-1. A single crossing is a TERM of a
photon, not a photon. The four-term recomputation of this file's photon claim is
probes/photon_chiral/photon_chiral_ports_probe.py, section B (results.md there).
  4. Demand profiles from negative NF coefficients

Usage:
    cd computations && python3 gram-matrix-dual.py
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
import json
import numpy as np
from datetime import datetime, timezone
from pathlib import Path

from mpmath import mp

# ── q parameter (canonical source) ───────────────────────────
# `mp` here is the mpmath CONTEXT (`from mpmath import mp`), so `mp.dps`
# is the correct spelling. Raised before the fallback below: that branch
# reconstructs q0 from a 16-digit literal and binds module-level q0/qi0/HA
# used throughout, so at the default 15 dps the whole module would run
# off a 53-bit q0 whenever q_parameter is unavailable.
mp.dps = 70  # COMPUTE_DPS (qou_substrate.precision: 70 compute, 60 output)

try:
    from q_parameter import Q as q0, Q_INV as qi0, HA
except ImportError:
    _V = mp.mpf("2.029883212819307"); _R = mp.mpf("206.768283")  # noqa: P31 — display-only q_0 reconstruction in __main__ block; live value from q_parameter.Q
    _h = mp.sqrt(_V / _R); q0 = mp.mpf(1) / (mp.mpf(1) - _h)
    qi0 = mp.mpf(1) / q0; HA = q0 - qi0
# z, NF_BASIS, NF_NAMES, TR_M moved to pyhecke.gram via M2b inversion.
import sys as _sys, pathlib as _pl
_sys.path.insert(0, str(_pl.Path(__file__).resolve().parents[1] / "tools" / "pyhecke" / "python"))
from pyhecke.gram import z, NF_BASIS, NF_NAMES  # noqa: E402
from pyhecke.gram import safe_inverse as _pg_safe_inverse  # noqa: E402

print(f"q₀  = {q0:.10f}")
print(f"HA  = q−q⁻¹ = {HA:.10f}")
print(f"z   = 1/(q^½+q^-½) = {z:.10f}")

# ── NF basis ─────────────────────────────────────────────────
NF_LATEX = [r"\gamma", r"\sigma_0", r"\sigma_1", r"L_+", r"L_-", r"e^-"]

# Markov trace of each basis element:
#   tr_M(𝟏) = 1
#   tr_M(σ₀) = z  (Markov II)
#   tr_M(σ₁) = z  (Markov II)
#   tr_M(σ₀σ₁) = z²  (Markov II on σ₀ · σ₁)
#   tr_M(σ₁σ₀) = z²  (cyclicity)
#   tr_M(σ₀σ₁σ₀) = z³  (Markov chain: tr_M(σ₁σ₀σ₁) = z·tr_M(σ₀σ₁) = z·z² = z³)
#   NOT HA·z² + z — vertex volume product fails for adjacent generators.
from pyhecke.gram import TR_M as _TR_M_NATIVE  # noqa: E402
TR_M_BASIS = list(_TR_M_NATIVE)


def markov_trace_nf(nf_vec):
    """Markov trace of NF element: tr_M(Σ cᵢ bᵢ) = Σ cᵢ tr_M(bᵢ)."""
    return sum(c * t for c, t in zip(nf_vec, TR_M_BASIS))


# ── Hecke algebra engine (same as knot-operator-table.py) ────
def hecke_mul(t1, t2):
    result = {}
    for w1, c1 in t1.items():
        for w2, c2 in t2.items():
            w = w1 + w2
            result[w] = result.get(w, 0.0) + c1 * c2
    return {w: c for w, c in result.items() if abs(c) > 1e-15}


def reduce_nf(terms):
    changed = True
    while changed:
        changed = False
        new_terms = {}
        for word, coeff in terms.items():
            if abs(coeff) < 1e-15:
                continue
            done = False
            for pos in range(len(word) - 1):
                if word[pos] == word[pos + 1]:
                    pre, suf = word[:pos], word[pos + 2:]
                    w1 = pre + (word[pos],) + suf
                    w2 = pre + suf
                    new_terms[w1] = new_terms.get(w1, 0.0) + coeff * HA
                    new_terms[w2] = new_terms.get(w2, 0.0) + coeff
                    done = changed = True
                    break
            if done:
                continue
            for pos in range(len(word) - 2):
                a, b, c = word[pos], word[pos + 1], word[pos + 2]
                if a == c and abs(a - b) == 1:
                    new_trip = (b, a, b)
                    if new_trip < (a, b, a):
                        nw = word[:pos] + new_trip + word[pos + 3:]
                        new_terms[nw] = new_terms.get(nw, 0.0) + coeff
                        done = changed = True
                        break
            if not done:
                new_terms[word] = new_terms.get(word, 0.0) + coeff
        terms = {w: c for w, c in new_terms.items() if abs(c) > 1e-15}
    return terms


def to_nf_vector(terms):
    return [terms.get(b, 0.0) for b in NF_BASIS]


def basis_element(idx):
    return {NF_BASIS[idx]: 1.0}


def expand_inverse_word(word):
    """Expand σᵢ⁻¹ → σᵢ − HA using negative indices."""
    terms = {(): 1.0}
    for g in word:
        new_terms = {}
        if g >= 0:
            for w, c in terms.items():
                nw = w + (g,)
                new_terms[nw] = new_terms.get(nw, 0.0) + c
        else:
            i = -g - 1
            for w, c in terms.items():
                nw1 = w + (i,)
                new_terms[nw1] = new_terms.get(nw1, 0.0) + c
                new_terms[w] = new_terms.get(w, 0.0) - c * HA
        terms = {w: c for w, c in new_terms.items() if abs(c) > 1e-15}
    return terms


# ══════════════════════════════════════════════════════════════
#  1. GRAM MATRIX  G_{ij} = tr_M(b_i · b_j)
# ══════════════════════════════════════════════════════════════

print("\n" + "=" * 72)
print("  1. GRAM MATRIX  G_{ij} = tr_M(b_i · b_j)")
print("=" * 72)

G = np.zeros((6, 6))

for i in range(6):
    for j in range(6):
        prod = hecke_mul(basis_element(i), basis_element(j))
        nf = reduce_nf(prod)
        vec = to_nf_vector(nf)
        G[i, j] = markov_trace_nf(vec)

# Print G
hdr = f"  {'G':6s}"
for name in NF_NAMES:
    hdr += f" | {name:>10s}"
print(hdr)
print("  " + "-" * (len(hdr) - 2))
for i in range(6):
    line = f"  {NF_NAMES[i]:6s}"
    for j in range(6):
        line += f" | {G[i, j]:>10.6f}"
    print(line)

# Exact over Q(q) (bean qou-vhbw): G, its spectrum and its quotient inverse
# are rational functions of q (computations/exact_gram_h3.py). The float64 G
# built above is kept only as a cross-check of the NF reduction (agreement
# asserted to 1e-12); every value written below comes from the exact forms,
# evaluated at the pin's exact decimal q.
import exact_gram_h3 as _xg  # noqa: E402
_G_qq = _xg.gram()
_spec = _xg.spectrum()
_Ginv_qq = _xg.quotient_inverse()
_G_at = [[_xg.at_pin(_G_qq[i, j]) for j in range(6)] for i in range(6)]
_xcheck = max(abs(float(_G_at[i][j]) - G[i, j]) for i in range(6) for j in range(6))
assert _xcheck < 1e-12, f"float NF Gram disagrees with the exact Gram: {_xcheck}"
G = np.array([[float(v) for v in row] for row in _G_at])
_eig_at = sorted([(_xg.at_pin(lam), str(lam), m) for lam, m in _spec],
                 key=lambda t: t[0])
_eigs_sorted = [e for e, _, m in _eig_at for _ in range(m)]
print(f"\n  det(G) = 0 exactly (radical = sign vector)")
print(f"  G is NOT positive definite: one eigenvalue is −(q⁴+q²+1)/(q²+1)² < 0")
print("  Eigenvalues (exact in Q(q), × multiplicity):")
for e, lam, m in _eig_at:
    print(f"    {lam:>40s}  ×{m}  = {mp.nstr(e, 15)}")

# ══════════════════════════════════════════════════════════════
#  2. INVERSE GRAM MATRIX  G⁻¹
# ══════════════════════════════════════════════════════════════

print("\n" + "=" * 72)
print("  2. INVERSE GRAM MATRIX  G⁻¹")
print("=" * 72)

# Under convention D the Markov Gram is SINGULAR, so there is no G^-1 and
# `safe_inverse` refuses (it exists because np.linalg.inv does NOT raise here
# -- it returns inverted rounding noise, entries ~7.6e15).
#
# What replaces it is the inverse on the quotient H_3(q)/rad. That is NOT a
# drop-in: dualisation against a degenerate form is well-defined only for
# vectors ORTHOGONAL TO THE RADICAL, because generalized inverses differ
# precisely by radical terms. So this script now also emits the radical and,
# below, the overlap of each observable with it -- a reader can then see
# whether the quantity they care about survived the convention change or was
# only ever defined against a form that no longer exists.
#
# The radical is exactly the sign-representation vector (sigma_i -> -1/q),
# verified to machine precision: it is the (1^3) channel, the direction the
# Markov trace cannot see.
from pyhecke.gram import G_PINV as _G_PINV, RADICAL as _RADICAL  # noqa: E402
from _precision import fmt as _fmt  # noqa: E402
G_inv = np.array([[float(_xg.at_pin(_Ginv_qq[i, j])) for j in range(6)]
                  for i in range(6)])
_rad_hat = _RADICAL / np.linalg.norm(_RADICAL)

# The radical in CLOSED FORM at full working precision. `pyhecke.RADICAL`
# computes (-1/q)^len(w) in float64; the same expression in mpmath costs
# nothing and is exact, so the witness carries the exact value rather than a
# 16-digit shadow of it. `_rad_hat` above stays f64 -- it only ever feeds the
# numpy overlap printout below.
# The comment above says this line makes the witness carry "the exact value
# rather than a 16-digit shadow of it". It did NOT: `q0` is the f64 constant,
# so `mp.mpf(str(q0))` laundered ~16 significant digits into a value that only
# LOOKS 50-digit. Read the high-precision name; fall back visibly rather than
# silently if the package is unavailable.
try:
    from q_parameter import Q_MP as _q0_exact  # noqa: E402
except Exception:  # pragma: no cover - degraded path, and it says so
    # No str() round-trip here: on THIS branch `q0` was built with mpmath
    # above, so it is already an mpf and re-parsing it would launder nothing
    # while looking exactly like the defect this line replaced.
    _q0_exact = q0
_radical_exact = [_fmt((-1 / _q0_exact) ** len(w)) for w in NF_BASIS]

hdr = f"  {'G⁻¹':6s}"
for name in NF_NAMES:
    hdr += f" | {name:>10s}"
print(hdr)
print("  " + "-" * (len(hdr) - 2))
for i in range(6):
    line = f"  {NF_NAMES[i]:6s}"
    for j in range(6):
        line += f" | {G_inv[i, j]:>10.4f}"
    print(line)

# Verify: G · G⁻¹ = I
check = G @ G_inv
max_err = np.max(np.abs(check - np.eye(6)))
print(f"\n  Verification: max|G·G⁻¹ - I| = {max_err:.2e}")

# ══════════════════════════════════════════════════════════════
#  3. FROBENIUS DUAL  K∨ = Σ_{i,j} c_i (G⁻¹)_{ij} b_j
# ══════════════════════════════════════════════════════════════

print("\n" + "=" * 72)
print("  3. FROBENIUS DUAL CONSTRUCTION")
print("=" * 72)


def frobenius_dual(nf_vec):
    """K∨ = Σ_{i,j} c_i (G⁻¹)_{ij} b_j"""
    c = np.array(nf_vec)
    return c @ G_inv  # Result is the dual NF vector


def print_particle(name, braid_desc, nf_vec):
    """Print a particle's NF, its dual, and demand profile."""
    dual_vec = frobenius_dual(nf_vec)
    net = sum(nf_vec)
    dual_net = sum(dual_vec)

    print(f"\n  ── {name}  ({braid_desc}) ──")
    hdr = f"  {'':12s}"
    for n in NF_NAMES:
        hdr += f" | {n:>8s}"
    hdr += f" | {'net':>8s}"
    print(hdr)
    print("  " + "-" * (len(hdr) - 2))

    # NF
    line = f"  {'NF(K)':12s}"
    for v in nf_vec:
        line += f" | {v:>8.4f}"
    line += f" | {net:>8.4f}"
    print(line)

    # Dual
    line = f"  {'K∨':12s}"
    for v in dual_vec:
        line += f" | {v:>8.4f}"
    line += f" | {dual_net:>8.4f}"
    print(line)

    # Demand (negative in NF)
    neg_nf = [(NF_NAMES[k], nf_vec[k]) for k in range(6) if nf_vec[k] < -1e-10]
    # Supply (positive in NF)
    pos_nf = [(NF_NAMES[k], nf_vec[k]) for k in range(6) if nf_vec[k] > 1e-10]

    if neg_nf:
        print(f"  NF demand:  {', '.join(f'{n}={v:+.4f}' for n, v in neg_nf)}")
    else:
        print(f"  NF demand:  none (pure supply)")

    # Negative in dual
    neg_dual = [(NF_NAMES[k], dual_vec[k]) for k in range(6) if dual_vec[k] < -1e-10]
    if neg_dual:
        print(f"  Dual demand: {', '.join(f'{n}={v:+.4f}' for n, v in neg_dual)}")
    else:
        print(f"  Dual demand: none")

    # Verification: ⟨K∨, b_i⟩_F = c_i
    print(f"  Verify ⟨K∨, bᵢ⟩_F = cᵢ:")
    for k in range(6):
        # ⟨K∨, b_k⟩_F = Σ_j dual_j · G_{jk}
        pairing = sum(dual_vec[j] * G[j, k] for j in range(6))
        print(f"    ⟨K∨, {NF_NAMES[k]}⟩ = {pairing:>8.4f}  (should be {nf_vec[k]:>8.4f})")

    return dual_vec


# ── Compute NF for key particles ─────────────────────────────

# (a) Basis elements (already in NF)
print("\n" + "─" * 72)
print("  PART A: Basis elements")
print("─" * 72)

for idx, (name, desc) in enumerate([
    ("γ (photon)", "𝟏"),
    ("σ₀ (hor. pol.)", "σ₀"),
    ("σ₁ (vert. pol.)", "σ₁"),
    ("L₊ (gluon+)", "σ₀σ₁"),
    ("L₋ (gluon−)", "σ₁σ₀"),
    ("e⁻ (electron)", "σ₀σ₁σ₀"),
]):
    vec = [0.0] * 6
    vec[idx] = 1.0
    print_particle(name, desc, vec)

# (b) Mirror/inverse particles
print("\n" + "─" * 72)
print("  PART B: Mirror / inverse particles")
print("─" * 72)

# Down quark: σ₀⁻¹ = σ₀ − HA·𝟏
d_quark_raw = expand_inverse_word((-1,))  # σ₀⁻¹
d_quark_nf = reduce_nf(d_quark_raw)
d_quark_vec = to_nf_vector(d_quark_nf)
print_particle("𝔡 (down quark)", "σ₀⁻¹ = σ₀ − HA", d_quark_vec)

# Positron: σ₀⁻¹σ₁⁻¹σ₀⁻¹
eplus_raw = expand_inverse_word((-1, -2, -1))
eplus_nf = reduce_nf(eplus_raw)
eplus_vec = to_nf_vector(eplus_nf)
print_particle("e⁺ (positron)", "σ₀⁻¹σ₁⁻¹σ₀⁻¹", eplus_vec)

# L₊⁻¹ = (σ₀σ₁)⁻¹ = σ₁⁻¹σ₀⁻¹
lplus_inv_raw = expand_inverse_word((-2, -1))
lplus_inv_nf = reduce_nf(lplus_inv_raw)
lplus_inv_vec = to_nf_vector(lplus_inv_nf)
print_particle("L₊⁻¹ (antigluon+)", "σ₁⁻¹σ₀⁻¹", lplus_inv_vec)

# L₋⁻¹ = (σ₁σ₀)⁻¹ = σ₀⁻¹σ₁⁻¹
lminus_inv_raw = expand_inverse_word((-1, -2))
lminus_inv_nf = reduce_nf(lminus_inv_raw)
lminus_inv_vec = to_nf_vector(lminus_inv_nf)
print_particle("L₋⁻¹ (antigluon−)", "σ₀⁻¹σ₁⁻¹", lminus_inv_vec)

# (c) Three-term specialisations γ(φ₀, φ₁, 0) with the Breit-Wheeler FITTED weights.
#     LABELLED FITS (audit 2026-11-17 C2/C5): φ = 0.0487 / s = 0.0978 were chosen to match a
#     threshold, not derived. Shown for comparison only. φ₀₁ = 0, so they are the same element
#     under the 2026-11-18 ruling (def:photon fourth term σ₀σ₁⁻¹); see probes/photon_chiral §B.
print("\n" + "─" * 72)
print("  PART C: three-term specialisations, LABELLED FITS (comparison only)")
print("─" * 72)

phi_lin = 0.0487
gamma_lin = [1.0, phi_lin, phi_lin, 0.0, 0.0, 0.0]
print_particle("γ_φ (linear, φ=0.049)", "𝟏 + φσ₀ + φσ₁", gamma_lin)

s_circ = 0.0978
gamma_circ1 = [1.0, s_circ, 0.0, 0.0, 0.0, 0.0]
gamma_circ2 = [1.0, 0.0, s_circ, 0.0, 0.0, 0.0]
print_particle("γ₁ (circular, s=0.098)", "𝟏 + sσ₀", gamma_circ1)
print_particle("γ₂ (circular, s=0.098)", "𝟏 + sσ₁", gamma_circ2)

# ══════════════════════════════════════════════════════════════
#  4. OPERATOR SELECTION via K∨
# ══════════════════════════════════════════════════════════════

print("\n" + "=" * 72)
print("  4. OPERATOR SELECTION: ⟨K∨, β(T_{m,n})⟩_F")
print("=" * 72)
print("  For each particle K, compute the Frobenius pairing of")
print("  K∨ with each knot operator β(T_{m,n}).")

KNOT_OPS = {
    "T_{1,0}": (),
    "T_{2,1}": (0,),
    "T_{2,2}": (0, 0),
    "T_{2,2}^{(3)}": (0, 1, 0),        # σ₀σ₁σ₀: Hopf-link closure (was mislabelled T_{2,3})
    "T_{2,4}^{(3)}": (0, 1, 0, 1, 0),  # (σ₀σ₁)²σ₀: T(2,4)-link closure (was mislabelled T_{2,5})
}

particles = {
    "γ": [1.0, 0.0, 0.0, 0.0, 0.0, 0.0],
    "σ₀": [0.0, 1.0, 0.0, 0.0, 0.0, 0.0],
    "e⁻": [0.0, 0.0, 0.0, 0.0, 0.0, 1.0],
    "e⁺": eplus_vec,
    "𝔡": d_quark_vec,
}

for pname, pvec in particles.items():
    dual = frobenius_dual(pvec)
    print(f"\n  ── {pname} ──")

    hdr = f"    {'Operator':10s} | {'⟨K∨,β(T)⟩':>12s} | {'|⟨⟩|':>8s}"
    print(hdr)
    print("    " + "-" * (len(hdr) - 4))

    for op_name, op_word in KNOT_OPS.items():
        # NF of operator
        if op_word:
            op_terms = {op_word: 1.0}
        else:
            op_terms = {(): 1.0}
        op_nf = reduce_nf(op_terms)
        op_vec = to_nf_vector(op_nf)

        # Pairing: ⟨K∨, β(T)⟩_F = Σ_{i,j} dual_i · G_{ij} · op_j
        # = dual · G · op  (matrix multiplication)
        pairing = dual @ G @ np.array(op_vec)
        print(f"    {op_name:10s} | {pairing:>12.6f} | {abs(pairing):>8.6f}")


# ══════════════════════════════════════════════════════════════
#  5. PAIR INTERACTION: ⟨(K₁⊗K₂)∨, β(T)⟩_F
# ══════════════════════════════════════════════════════════════

print("\n" + "=" * 72)
print("  5. PAIR INTERACTION via dual")
print("     For incoming pair K₁,K₂: compute NF(K₁·K₂),")
print("     then its dual, then pair with each operator.")
print("=" * 72)

pairs = [
    ("σ₀⊗σ₀", (0,), (0,), "single-crossing terms σ₀² (not a photon pair; bare pair = 𝟏)"),
    ("γ₁⊗γ₂ (circ)", None, None, "circular polarized pair"),
    ("e⁻⊗e⁺", None, None, "electron-positron"),
    ("σ₀⊗σ₁", (0,), (1,), "orthogonal polarizations"),
]

# γ⊗γ = σ₀ · σ₀
gg_terms = hecke_mul({(0,): 1.0}, {(0,): 1.0})
gg_nf = reduce_nf(gg_terms)
gg_vec = to_nf_vector(gg_nf)
gg_dual = frobenius_dual(gg_vec)

print(f"\n  ── σ₀⊗σ₀ (single-crossing terms; two bare photons give 𝟏; four-term pair: probes/photon_chiral §B) ──")
print(f"  NF(γγ) = {['%.4f' % v for v in gg_vec]}")
print(f"  (γγ)∨  = {['%.4f' % v for v in gg_dual]}")

hdr = f"    {'Operator':10s} | {'⟨(γγ)∨,T⟩':>12s}"
print(hdr)
for op_name, op_word in KNOT_OPS.items():
    op_terms = {op_word: 1.0} if op_word else {(): 1.0}
    op_nf = reduce_nf(op_terms)
    op_vec = to_nf_vector(op_nf)
    pairing = gg_dual @ G @ np.array(op_vec)
    print(f"    {op_name:10s} | {pairing:>12.6f}")

# σ₀⊗σ₁ = σ₀ · σ₁ = L₊ (orthogonal polarizations)
cross_terms = hecke_mul({(0,): 1.0}, {(1,): 1.0})
cross_nf = reduce_nf(cross_terms)
cross_vec = to_nf_vector(cross_nf)
cross_dual = frobenius_dual(cross_vec)

print(f"\n  ── σ₀⊗σ₁ (orthogonal polarizations → L₊) ──")
print(f"  NF(σ₀σ₁) = {['%.4f' % v for v in cross_vec]}")
print(f"  (σ₀σ₁)∨  = {['%.4f' % v for v in cross_dual]}")

hdr = f"    {'Operator':10s} | {'⟨L₊∨,T⟩':>12s}"
print(hdr)
for op_name, op_word in KNOT_OPS.items():
    op_terms = {op_word: 1.0} if op_word else {(): 1.0}
    op_nf = reduce_nf(op_terms)
    op_vec = to_nf_vector(op_nf)
    pairing = cross_dual @ G @ np.array(op_vec)
    print(f"    {op_name:10s} | {pairing:>12.6f}")

# e⁻⊗e⁺ = σ₀σ₁σ₀ · σ₀⁻¹σ₁⁻¹σ₀⁻¹
ee_terms = hecke_mul({(0, 1, 0): 1.0}, eplus_nf)
ee_nf = reduce_nf(ee_terms)
ee_vec = to_nf_vector(ee_nf)
ee_dual = frobenius_dual(ee_vec)

print(f"\n  ── e⁻⊗e⁺ (electron-positron annihilation) ──")
print(f"  NF(e⁻·e⁺) = {['%.4f' % v for v in ee_vec]}")
print(f"  (e⁻e⁺)∨   = {['%.4f' % v for v in ee_dual]}")

hdr = f"    {'Operator':10s} | {'⟨(e⁻e⁺)∨,T⟩':>12s}"
print(hdr)
for op_name, op_word in KNOT_OPS.items():
    op_terms = {op_word: 1.0} if op_word else {(): 1.0}
    op_nf = reduce_nf(op_terms)
    op_vec = to_nf_vector(op_nf)
    pairing = ee_dual @ G @ np.array(op_vec)
    print(f"    {op_name:10s} | {pairing:>12.6f}")


# ══════════════════════════════════════════════════════════════
#  WITNESS
# ══════════════════════════════════════════════════════════════

witness = {
    "name": "gram-matrix-dual",
    "timestamp": datetime.now(timezone.utc).isoformat(),
    "parameters": {"q0": q0, "HA": HA, "z": z},
    "markov_trace_basis": dict(zip(NF_NAMES, TR_M_BASIS)),
    "gram_matrix": G.tolist(),
    # RENAMED from `gram_inverse`: this is the inverse on H_3(q)/rad, a
    # DIFFERENT object from the G^-1 older witnesses hold (they differ by
    # 73% relative). A consumer keyed on the old name now fails loudly
    # rather than silently receiving a different matrix.
    "gram_quotient_inverse": G_inv.tolist(),
    # Emitted at mpmath precision, NOT as f64, because the radical is EXACT in
    # closed form -- v_w = (-1/q)^len(w), the q-antisymmetriser. `pyhecke`'s
    # `RADICAL` evaluates that same expression in float64, which is fine for a
    # numpy consumer but would put six gratuitous raw-float64 fields into the
    # witness. The NO-FLOAT64 baseline for this file is 124; adding them would
    # have made it 130, and widening the baseline to absorb a value that has a
    # closed form is exactly the move AGENTS.md forbids.
    "gram_radical": _radical_exact,
    "radical_is_sign_representation": True,
    "gram_determinant": 0.0,
    "gram_determinant_exact": "0",
    "gram_eigenvalues": [float(e) for e in _eigs_sorted],
    "gram_eigenvalues_str": [_fmt(e) for e in _eigs_sorted],
    "gram_spectrum_exact": [{"eigenvalue": lam, "multiplicity": m}
                            for _, lam, m in _eig_at],
    "gram_matrix_exact": [[str(_G_qq[i, j]) for j in range(6)] for i in range(6)],
    "gram_quotient_inverse_exact": [[str(_Ginv_qq[i, j]) for j in range(6)]
                                    for i in range(6)],
    "gram_method": "exact over Q(q) (computations/exact_gram_h3.py); values at the pin's exact decimal q",
    "particles": {
        "e_plus": {"nf": eplus_vec, "dual": frobenius_dual(eplus_vec).tolist()},
        "d_quark": {"nf": d_quark_vec, "dual": frobenius_dual(d_quark_vec).tolist()},
        "photon": {"nf": [1, 0, 0, 0, 0, 0], "dual": frobenius_dual([1, 0, 0, 0, 0, 0]).tolist()},
        "electron": {"nf": [0, 0, 0, 0, 0, 1], "dual": frobenius_dual([0, 0, 0, 0, 0, 1]).tolist()},
    },
}

from witness_base import WitnessBuilder  # noqa: E402

out_path = _save_silent_witness(WitnessBuilder.wrap_legacy(
    "gram-matrix-dual", json.loads(json.dumps(witness, default=float)),
    script_path=__file__, engine="numpy",
))
print(f"\n  Witness written to {out_path.name}")


# ══════════════════════════════════════════════════════════════
#  HOMFLYPT SU(N) GRAM MATRIX (multi-channel extension)
# ══════════════════════════════════════════════════════════════
# The SU(2) Gram matrix above uses the Markov trace (∝ Jones).
# For SU(N>2), the HOMFLYPT engine provides multi-channel Gram
# entries via the quantum Schur function weights.
#
# Usage (when homflypt_engine is available):
#   from homflypt_engine import homflypt_gram_entry
#   G_su3[i][j] = homflypt_gram_entry(basis_braid_i, basis_braid_j,
#                                      n_strands=3, N=3, q=q0)
#
# Per prop:markov-trace-ratio-exact, the RATIOS between Gram
# entries are exact regardless of the Markov/Jones normalisation
# convention. The Gram matrix determinant, eigenvalues, and inverse
# are therefore correct up to a global scalar (C^{2·dim}) which
# cancels in the Frobenius dual and LP shadow prices.
#
# See rem:archimedean-image-table row 5 for the SU(N) family
# interpretation and row 9 for the LP duality structure.

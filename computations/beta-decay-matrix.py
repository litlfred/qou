#!/usr/bin/env python3
"""
Beta decay as a matrix-valued polynomial in q.

The three crossing transfer matrices T_pp, T_nn, T_mix are 2×2 with
entries in Z[q^±½].  Beta decay is the difference:
  Δ_β^{nn→mix} = T_mix - T_nn    (partner is neutron)
  Δ_β^{mix→pp} = T_pp - T_mix    (partner is proton)

This script computes all matrices symbolically (in q) and numerically
(at the proton pin q₀), then works the tritium example.

Readout (owner ruling 2026-12-11, prop:skein-polynomial-transfer-matrix,
Lean QOU.Interactions.CorrectedReadout.readout): the traced volume of a
chain M is its SECOND ROW, V̂ = z·M₂₁ + M₂₂, the Markov trace of
M₂₁·σ + M₂₂.  z = q³/(q²+1) is convention D (closed_form_tau_M.markov_z).
Single crossing: V̂(pp) = z, V̂(nn) = z − h = 1/(q(q²+1)), V̂(mix) = z − h/2.

Output: computations/beta-decay-matrix.witness.json
"""

from decimal import Decimal as _Dec
import mpmath as _mp_fmt
def _df(x):
    return _Dec(_mp_fmt.nstr(_mp_fmt.mpf(x), 18))


import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import sys
from datetime import datetime, timezone
from pathlib import Path
from mpmath import mp

sys.path.insert(0, str(Path(__file__).parent))
from _precision import set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402 — proton pin, mpf
from closed_form_tau_M import markov_z  # noqa: E402 — canonical convention-D z

# ── Parameters (mpmath end to end; float appears only in display) ──

set_compute_dps(70)
Q = q_at(70)
Q_INV = 1 / Q
HA = Q - Q_INV
Q_HALF = mp.sqrt(Q)
Q_INV_HALF = 1 / Q_HALF
S = Q_HALF - Q_INV_HALF
Z = markov_z(Q)  # Markov parameter z = q³/(q²+1), convention D

print(f"q = {mp.nstr(Q, 30)}")
print(f"q⁻¹ = {Q_INV:.10f}")
print(f"q½ = {Q_HALF:.10f}")
print(f"q - q⁻¹ = {HA:.10f}  (Hecke coefficient)")
print(f"q½ - q⁻½ = {S:.10f}  (Skein amplitude)")
print(f"z = q³/(q²+1) = {Z:.10f}  (Markov parameter, convention D)")
print()


# ── Transfer matrices ────────────────────────────────────────────

def transfer_matrix(c, d, q=Q, ha=HA):
    """Build the 2×2 transfer matrix from crossing coefficients (c, d).

    T(c,d) = ( c·(q-q⁻¹) + d,  c )
             (      c,         d )
    """
    return [
        [c * ha + d, c],
        [c,          d],
    ]


def mat_str(M, name=""):
    """Pretty-print a 2×2 matrix."""
    lines = []
    if name:
        lines.append(f"{name}:")
    lines.append(f"  ( {M[0][0]:+.10f}  {M[0][1]:+.10f} )")
    lines.append(f"  ( {M[1][0]:+.10f}  {M[1][1]:+.10f} )")
    return "\n".join(lines)


def mat_mul(A, B):
    """Multiply two 2×2 matrices."""
    return [
        [A[0][0]*B[0][0] + A[0][1]*B[1][0], A[0][0]*B[0][1] + A[0][1]*B[1][1]],
        [A[1][0]*B[0][0] + A[1][1]*B[1][0], A[1][0]*B[0][1] + A[1][1]*B[1][1]],
    ]


def mat_sub(A, B):
    """Subtract two 2×2 matrices."""
    return [
        [A[0][0]-B[0][0], A[0][1]-B[0][1]],
        [A[1][0]-B[1][0], A[1][1]-B[1][1]],
    ]


def mat_det(M):
    """Determinant of 2×2 matrix."""
    return M[0][0]*M[1][1] - M[0][1]*M[1][0]


def traced_volume(M):
    """V̂ = z · M₂₁ + M₂₂  (second-row readout, CorrectedReadout.readout)."""
    return Z * M[1][0] + M[1][1]


# ── Crossing coefficients ────────────────────────────────────────

c_pp, d_pp = mp.mpf(1), mp.mpf(0)
c_nn, d_nn = mp.mpf(1), -HA
c_mix, d_mix = mp.mpf(1), -HA / 2

print("═══ Crossing coefficients (c, d) ═══")
print(f"  pp:    c = {c_pp:.10f},  d = {d_pp:.10f}")
print(f"  nn:    c = {c_nn:.10f},  d = {d_nn:.10f}")
print(f"  mixed: c = {c_mix:.10f},  d = {d_mix:.10f}")
print()


# ── The three transfer matrices ──────────────────────────────────

T_pp = transfer_matrix(c_pp, d_pp)
T_nn = transfer_matrix(c_nn, d_nn)
T_mix = transfer_matrix(c_mix, d_mix)

print("═══ Transfer matrices at q₀ ═══")
print(mat_str(T_pp, "T_pp"))
print()
print(mat_str(T_nn, "T_nn"))
print()
print(mat_str(T_mix, "T_mix"))
print()

print(f"  det(T_pp)  = {mat_det(T_pp):+.10f}  (= -cd = 0)")
print(f"  det(T_nn)  = {mat_det(T_nn):+.10f}  (= -c²·ha - cd)")
print(f"  det(T_mix) = {mat_det(T_mix):+.10f}")
print()


# ── The two elementary beta decay matrices ───────────────────────

Delta_nn_mix = mat_sub(T_mix, T_nn)
Delta_mix_pp = mat_sub(T_pp, T_mix)

print("═══ Elementary β⁻ decay matrices ═══")
print()
print("Δ_β^{nn→mix}(q) = T_mix - T_nn  [partner is neutron]")
print(mat_str(Delta_nn_mix, "Δ_β^{nn→mix}"))
print()
print("Δ_β^{mix→pp}(q) = T_pp - T_mix  [partner is proton]")
print(mat_str(Delta_mix_pp, "Δ_β^{mix→pp}"))
print()

# Symbolic form
print("Symbolic entries of Δ_β^{nn→mix}:")
print(f"  (1,1): (q-q⁻¹) - ½(q-q⁻¹) - [(q-q⁻¹) - (q-q⁻¹)]")
print(f"       = 0")
print(f"       = {Delta_nn_mix[0][0]:+.10f}")
print(f"  (1,2): 1 - 1 = 0 = {Delta_nn_mix[0][1]:+.10f}")
print(f"  (2,1): 1 - 1 = 0 = {Delta_nn_mix[1][0]:+.10f}")
print(f"  (2,2): -½(q-q⁻¹) - (-(q-q⁻¹)) = ½(q-q⁻¹) = {Delta_nn_mix[1][1]:+.10f}")
print()
print("Symbolic entries of Δ_β^{mix→pp}:")
print(f"  (1,1): (q-q⁻¹) - [(q-q⁻¹) - ½(q-q⁻¹)]")
print(f"       = ½(q-q⁻¹)")
print(f"       = {Delta_mix_pp[0][0]:+.10f}")
print(f"  (1,2): 1 - 1 = 0 = {Delta_mix_pp[0][1]:+.10f}")
print(f"  (2,1): 1 - 1 = 0 = {Delta_mix_pp[1][0]:+.10f}")
print(f"  (2,2): 0 - (-½(q-q⁻¹)) = ½(q-q⁻¹) = {Delta_mix_pp[1][1]:+.10f}")
print()

# KEY OBSERVATION
print("═══ KEY OBSERVATION ═══")
print(f"  Δ_β^{{nn→mix}} = Δ_β^{{mix→pp}}  ?  ", end="")
same = all(abs(Delta_nn_mix[i][j] - Delta_mix_pp[i][j]) < 1e-15
           for i in range(2) for j in range(2))
print(f"{'YES!' if same else 'NO'}")
if same:
    print(f"  Both elementary decay matrices are IDENTICAL!")
    print(f"  There is only ONE β decay matrix:")
    print(f"")
    print(f"  Δ_β(q) = ½(q-q⁻¹) · I")
    print(f"")
    print(f"         = (HA/2) · I  where HA = q - q⁻¹")
    print(f"")
    print(f"  where s = q½ - q⁻½ and I is the 2×2 identity.")
print()


# ── Tritium worked example ───────────────────────────────────────

print("═══ TRITIUM: ³H(p,n,n) → ³He(p,p,n) ═══")
print()
print("Nucleon layout: [0:p, 1:n→p, 2:n]")
print("Converting nucleon: position 1 (first neutron)")
print()

# Generator σ_0: crossings with nucleon 1 and nucleon 2
# Parent: (0,1)=pn=mixed, (0,2)=pn=mixed
# Daughter: (0,1)=pp, (0,2)=pn=mixed
print("Generator σ_0 (2 crossings):")
print("  Parent:   crossing(0,1)=pn [mixed] × crossing(0,2)=pn [mixed]")
print("  Daughter: crossing(0,1)=pp × crossing(0,2)=pn [mixed]")
print()

# Parent σ_0: start (a,b)=(0,1), multiply by T_mix twice
M0_par = mat_mul(T_mix, T_mix)
V0_par = traced_volume(M0_par)
print(f"  M₀^par = T_mix · T_mix")
print(mat_str(M0_par, "  M₀^par"))
print(f"  V̂₀^par = z·M₂₁ + M₂₂ = {V0_par:+.10f}")
print()

# Daughter σ_0: T_pp × T_mix (crossing (0,1) changes to pp)
M0_dau = mat_mul(T_pp, T_mix)
V0_dau = traced_volume(M0_dau)
print(f"  M₀^dau = T_pp · T_mix")
print(mat_str(M0_dau, "  M₀^dau"))
print(f"  V̂₀^dau = z·M₂₁ + M₂₂ = {V0_dau:+.10f}")
print()

# The difference at σ_0
DM0 = mat_sub(M0_dau, M0_par)
print(f"  ΔM₀ = M₀^dau - M₀^par = Δ_β · T_mix  (left factor changed)")
print(mat_str(DM0, "  ΔM₀"))
DV0 = V0_dau - V0_par
print(f"  ΔV̂₀ = {DV0:+.10f}")
print()

# Generator σ_1: 1 crossing with nucleon 2
# Parent: (1,2)=nn
# Daughter: (1,2)=pn=mixed
print("Generator σ_1 (1 crossing):")
print("  Parent:   crossing(1,2)=nn")
print("  Daughter: crossing(1,2)=pn [mixed]")
print()

M1_par = T_nn
V1_par = traced_volume(M1_par)
print(f"  M₁^par = T_nn")
print(mat_str(M1_par, "  M₁^par"))
print(f"  V̂₁^par = {V1_par:+.10f}")
print()

M1_dau = T_mix
V1_dau = traced_volume(M1_dau)
print(f"  M₁^dau = T_mix")
print(mat_str(M1_dau, "  M₁^dau"))
print(f"  V̂₁^dau = {V1_dau:+.10f}")
print()

DV1 = V1_dau - V1_par
print(f"  ΔV̂₁ = {DV1:+.10f}")
print()

# Readout is independent of the order of the two σ₀ crossings:
# the second rows of T_pp·T_mix and T_mix·T_pp are both (h/2, 1).
V0_dau_rev = traced_volume(mat_mul(T_mix, T_pp))
order_free = abs(V0_dau_rev - V0_dau) < 1e-14
print(f"  V̂₀^dau order-free (T_mix·T_pp gives the same) : {order_free}")

# Closed forms (second row, convention D):
#   V̂₀^par = 1 + h²/4,  V̂₀^dau = 1 + z·h/2,  V̂₁^par = z − h,  V̂₁^dau = z − h/2
#   P_par = (q²+1)/(4q³) = P_n,  P_dau = (q⁴+1)(q⁴+q²+2)/(4q(q²+1)²) = P_p
closed = {
    "V0_par": 1 + HA**2 / 4, "V0_dau": 1 + Z * HA / 2,
    "V1_par": Z - HA, "V1_dau": Z - HA / 2,
    "P_par": (Q**2 + 1) / (4 * Q**3),
    "P_dau": (Q**4 + 1) * (Q**4 + Q**2 + 2) / (4 * Q * (Q**2 + 1)**2),
}
closed_ok = all(abs(closed[k] - v) < 1e-12 for k, v in (
    ("V0_par", V0_par), ("V0_dau", V0_dau), ("V1_par", V1_par),
    ("V1_dau", V1_dau), ("P_par", V0_par * V1_par), ("P_dau", V0_dau * V1_dau)))
print(f"  closed forms match (P_par = P_n, P_dau = P_p)   : {closed_ok}")
print()

# The Skein polynomial ratio
print("═══ RESULTS ═══")
print()
P_par = V0_par * V1_par
P_dau = V0_dau * V1_dau
print(f"P_³H(q)  = V̂₀^par · V̂₁^par = {V0_par:.10f} × {V1_par:.10f} = {P_par:.10f}")
print(f"P_³He(q) = V̂₀^dau · V̂₁^dau = {V0_dau:.10f} × {V1_dau:.10f} = {P_dau:.10f}")
print()
ratio = P_dau / P_par
print(f"P_³He / P_³H = {ratio:.10f}")
print(f"ln(P_³He / P_³H) = {_df(mp.log(abs(ratio))):+.10f}")
print()

# Q_q from the polynomial ratio
HBAR_Q2 = (1 - Q_INV)**2
Q_q = mp.log(abs(P_dau / P_par)) / HBAR_Q2
print(f"ℏ_q² = {HBAR_Q2:.10f}")
print(f"𝒬_q = ln|P_dau/P_par| / ℏ_q² = {_df(Q_q):+.6f}  (Hecke units)")
print(f"𝒬_q^exp = 0.01861 MeV")
print()

# Per-generator contribution
print("Per-generator log-ratio:")
lr0 = mp.log(abs(V0_dau / V0_par))
lr1 = mp.log(abs(V1_dau / V1_par))
print(f"  σ_0: ln(V̂₀^dau/V̂₀^par) = {_df(lr0):+.10f}")
print(f"  σ_1: ln(V̂₁^dau/V̂₁^par) = {_df(lr1):+.10f}")
print(f"  sum: {_df(lr0 + lr1):+.10f}")
print()

# ── Write witness ────────────────────────────────────────────────

witness = {
    "computation": "beta-decay-matrix",
    "description": "Beta decay as matrix-valued polynomial in q",
    "timestamp": datetime.now(timezone.utc).isoformat(),
    "parameters": {
        "q": Q,
        "q0Anchor": "proton",
        "hecke_coeff": HA,
        "skein_amplitude": S,
        "markov_z": Z,
        "markov_z_convention": "D: z = q^3/(q^2+1)",
        "readout": "second row: Vhat = z*M21 + M22 (CorrectedReadout.readout)",
        "hbar_q2": HBAR_Q2,
    },
    "crossing_coefficients": {
        "pp": {"c": c_pp, "d": d_pp},
        "nn": {"c": c_nn, "d": d_nn},
        "mixed": {"c": c_mix, "d": d_mix},
    },
    "transfer_matrices": {
        "T_pp": T_pp,
        "T_nn": T_nn,
        "T_mix": T_mix,
    },
    "decay_matrices": {
        "Delta_nn_mix": Delta_nn_mix,
        "Delta_mix_pp": Delta_mix_pp,
        "identical": same,
    },
    "tritium": {
        "parent": "3H (p,n,n)",
        "daughter": "3He (p,p,n)",
        "sigma_0": {
            "crossings": 2,
            "parent_type": "mix × mix",
            "daughter_type": "pp × mix",
            "V_par": V0_par,
            "V_dau": V0_dau,
            "log_ratio": lr0,
        },
        "sigma_1": {
            "crossings": 1,
            "parent_type": "nn",
            "daughter_type": "mix",
            "V_par": V1_par,
            "V_dau": V1_dau,
            "log_ratio": lr1,
        },
        "P_par": P_par,
        "P_dau": P_dau,
        "ratio": ratio,
        "ln_ratio": mp.log(abs(ratio)),
        "Q_q_hecke_units": Q_q,
        "sigma_0_readout_order_free": order_free,
        "closed_forms_match": closed_ok,
        "closed_forms": {
            "V0_par": "1 + h^2/4", "V0_dau": "1 + z h/2",
            "V1_par": "z - h = 1/(q(q^2+1))", "V1_dau": "z - h/2",
            "P_par": "(q^2+1)/(4q^3)  (= P_n)",
            "P_dau": "(q^4+1)(q^4+q^2+2)/(4q(q^2+1)^2)  (= P_p)",
        },
    },
}

out_path = Path(__file__).parent / "beta-decay-matrix.witness.json"
# Provenance stamp (bean qou-4un2): this producer writes its
# witness directly, so nothing else records which script made
# it -- and a re-run of an unstamped producer DELETES the
# scriptFile a downstream pass had added. resolve and stamp the q0 anchor.
import os as _os  # noqa: E402 -- provenance stamp
from qou_substrate.witness import WitnessBuilder as _WB
witness.setdefault("scriptFile", _os.path.basename(__file__))
_WB.stamp_staleness_metadata(
    witness, script_path=__file__, engine=None, q0_anchor=None)
from qou_substrate.witness import atomic_write_json as _atomic_write_json
_atomic_write_json(
    out_path,
    witness,
    indent=2,
    ensure_ascii=True,
    default=str,
)
print(f"Witness: {out_path}")

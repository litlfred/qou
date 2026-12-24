# Pre-registration: which channel of the lepton photon response is the charge

Written 2026-12-03 before `lepton_charge_channel_probe.py` was written or run. Follow-up to
PR #10951 (`LeptonPhotonResponse.lean`, FINDINGS §9) on the owner's question: what does
physics say about which channel is the charge, how is that represented in the current
math, and can the graph centre decide it.

## Standard physics (stated, not used as a number anywhere)

For a spin-1/2 particle the electromagnetic vertex at momentum transfer `k` is
`γ^μ F1(k²) + (i σ^{μν} k_ν / 2m) F2(k²)`. The **charge** is the coupling to the
conserved Noether current of `U(1)_EM`; the Ward identity fixes `F1(0) = Q`. The Pauli
term `F2` does not contribute to the charge, only to the magnetic moment:
`g = 2(F1(0) + F2(0))/F1(0)`, `a = F2(0)/F1(0)`. At tree level `F2 = 0`, so `a` vanishes
in the classical limit. The charge is characterised structurally: it is conserved, i.e.
it commutes with the dynamics, and it is a Cartan generator.

## How the corpus represents these (from PR #10957 and the content blocks)

- Charge is the Cartan element `Q = Σ_i (T3_i + B/2)` on strands
  (`coulomb-charge.md`, dictionary row "charge").
- By quantum Schur–Weyl duality (dictionary §2), every `U_q(sl2)` Cartan element commutes
  with the Hecke action, so the charge is invisible to every Tower observable except as a
  reweighting of the Hecke blocks.
- The convention-D trace is the normalised quantum trace,
  `tr(X) = Σ_λ y_λ χ_λ(X)`, `y_λ = dim_q W_λ / [2]^3` (dictionary §7).
- The photon is `γ = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹`; the electron is `e = σ₀σ₁σ₀`.

## Construction (fixed now)

The derivation offered for "charge channel": an operator that is conserved must commute
with the whole Hecke action; the elements of `H₃(q)` that do so are the **centre**. A
Cartan insertion, by Schur–Weyl, acts on each block as a scalar, i.e. as a central element.
So the charge-like part of a photon channel `X` is its projection onto the centre,
`E_Z(X) = Σ_λ (χ_λ(X)/d_λ) e_λ` (`d_λ` = block dimension; canonical, no trace weight
used). The remainder `X − E_Z(X)` is the Pauli-like part. For each channel
`X ∈ {σ₀, σ₁, V = σ₀σ₁⁻¹}`:

    F1_X = tr(e · E_Z(X)),   F2_X = tr(e · (X − E_Z(X))),   a_X = F2_X / F1_X.

Computed exactly in `ℚ(q)` with explicit block matrices of `H₃(q)` and the convention-D
weights. No channel is selected; all three are reported.

## Predictions

1. `tr(eσ₀) = tr(eσ₁)` and `tr(eV) = tr(e·σ₁σ₀⁻¹)` for any trace (conjugation by `e = Δ`
   swaps `σ₀ ↔ σ₁`). The electron cannot separate the two single-letter channels.
2. `F2_X` lives only in the `[2,1]` block (one-dimensional blocks have no non-central
   part). Exact by construction.
3. `F2_X ≠ 0` for the single-letter channels and for `V` (signs not predicted).
4. Classical limit: `a_X(q = 1)` is **not** 0 for at least one channel. If so, the
   centre split does not reproduce "F2 = 0 at tree level", and the reading
   "central = F1, non-central = F2" fails that check. (I do not know the sign of this
   outcome; it is the main test.)
5. The central projection of no photon channel is an affine function of the Cartan
   charge insertion `Z_Q` (block values `tr_{W_λ}(K Q)/dim_q W_λ`, with `Q = J_z`).
   Expected: not affine, i.e. the photon channels are not the charge operator.

No measured value enters. A value at the proton `q₀` may be printed for orientation only
and is not compared with `a_e` anywhere in a conclusion. Every number is recorded whichever
way it goes; no second construction is tried in this probe.

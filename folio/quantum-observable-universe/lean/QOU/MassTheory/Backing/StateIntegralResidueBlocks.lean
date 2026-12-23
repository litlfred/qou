import QOU.BraidsAndKnots.StateIntegralResidueHolomorphicBlocks

/-!
# `thm:state-integral-residue-holomorphic-blocks` — the three ring identities in one statement

Bundles the results of `QOU.BraidsAndKnots.StateIntegralResidueHolomorphicBlocks`:
the pole splitting and punctured-product identity at `X = q⁻ᵐ` (item 1), the two-tetrahedron
square and the Garoufalidis–Kashaev framing twist (item 2), and the `SL₂(R[[q]])` invariance,
functoriality and figure-eight shear of the block pairing (item 3).

-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/state-integral-residue-holomorphic-blocks.md
-/

namespace QOU.MassTheory.Backing.StateIntegralResidueBlocks

open QOU.BraidsAndKnots.StateIntegralResidueHolomorphicBlocks _root_.QPochhammerMachinery

variable {R : Type*} [CommRing R]

/-- **`thm:state-integral-residue-holomorphic-blocks`.** For a unit `q = u` of a commutative ring:
1. `(X;q)_{M+1} = (1 - X qᵐ) ∏_{j≠m} (1 - X qʲ)` and
   `q^{m(m+1)/2} ∏_{j≠m} (1 - q^{j-m}) = (-1)ᵐ (q;q)_m (q;q)_{M-m}` for `m ≤ M`;
2. the squared residue pair is `(q^{m(m+1)}, (q;q)_m²)`, and twisting `q^{m(m+1)}` by
   `(-1)ᵐ q^{-m(m+1)/2}` gives `(-1)ᵐ q^{m(m+1)/2}`;
3. the pairing `B₀B̃₀ + B₁B̃₁` over `R[[q]]` is invariant under `B ↦ BS`, `B̃ ↦ S⁻¹B̃` for
   `S ∈ SL₂(R[[q]])`, both actions compose across two walls, and the shear `!![1,3;0,1]` sends
   `(B₀, B₁) ↦ (B₀, 3B₀ + B₁)` with the pairing unchanged. -/
theorem state_integral_residue_holomorphic_blocks (u : Rˣ) :
    (∀ (X : R) (m M : ℕ), m ≤ M →
      qPochhammerFinite X (u : R) (M + 1) =
          (1 - X * (u : R) ^ m) * ∏ j ∈ (Finset.range (M + 1)).erase m, (1 - X * (u : R) ^ j) ∧
        (u : R) ^ (m * (m + 1) / 2) *
            ∏ j ∈ (Finset.range (M + 1)).erase m, (1 - ((u⁻¹ : Rˣ) : R) ^ m * (u : R) ^ j) =
          (-1 : R) ^ m * qPochhammerDiag (u : R) m * qPochhammerDiag (u : R) (M - m)) ∧
    (∀ m : ℕ,
      ((-1 : R) ^ m * (u : R) ^ (m * (m + 1) / 2)) ^ 2 = (u : R) ^ (m * (m + 1)) ∧
      (qPochhammerDiag (u : R) m) ^ 2 = hahnExtonBlockDenom (u : R) m ∧
      (u : R) ^ (m * (m + 1)) * ((-1 : R) ^ m * ((u⁻¹ : Rˣ) : R) ^ (m * (m + 1) / 2)) =
        (-1 : R) ^ m * (u : R) ^ (m * (m + 1) / 2)) ∧
    (∀ (B Bt : Fin 2 → QSeries R) (S S₁ S₂ : Matrix.SpecialLinearGroup (Fin 2) (QSeries R)),
      holomorphicBlockPairing (stokesRotateLeft B S) (stokesRotateRight S Bt) =
          holomorphicBlockPairing B Bt ∧
        stokesRotateLeft (stokesRotateLeft B S₁) S₂ = stokesRotateLeft B (S₁ * S₂) ∧
        stokesRotateRight (S₁ * S₂) Bt = stokesRotateRight S₂ (stokesRotateRight S₁ Bt) ∧
        stokesRotateLeft B stokesShear41_q0 0 = B 0 ∧
        stokesRotateLeft B stokesShear41_q0 1 = 3 * B 0 + B 1 ∧
        holomorphicBlockPairing (stokesRotateLeft B stokesShear41_q0)
            (stokesRotateRight stokesShear41_q0 Bt) = holomorphicBlockPairing B Bt) := by
  refine ⟨fun X m M hm => ⟨qPochhammerFinite_factor_pole X (u : R) hm,
      truncated_qPochhammer_pole_residue u hm⟩, fun m => ?_, fun B Bt S S₁ S₂ => ?_⟩
  · obtain ⟨h1, h2⟩ := two_tetrahedra_residue_sq_eq_hahnExton_block (u : R) m
    exact ⟨h1, h2, hahnExton_twist_eq_gk_g0_numer u m⟩
  · obtain ⟨j0, j1, jinv⟩ := stokesShear41_q0_jump_and_invariance B Bt
    exact ⟨holomorphicBlockPairing_naStokes_invariant B Bt S, stokesRotateLeft_comp B S₁ S₂,
      stokesRotateRight_comp S₁ S₂ Bt, j0, j1, jinv⟩

end QOU.MassTheory.Backing.StateIntegralResidueBlocks

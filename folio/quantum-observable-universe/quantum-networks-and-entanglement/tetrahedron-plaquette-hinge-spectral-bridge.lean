/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.TetrahedronPlaquetteAndSpectralBindingBridge

/-!
# Content-Block Formalisation: `thm:tetrahedron-plaquette-hinge-spectral-bridge`

Packages the three parts of `thm:tetrahedron-plaquette-hinge-spectral-bridge` from
`QOU.Nuclear.TetrahedronPlaquetteAndSpectralBindingBridge` and
`QOU.MassTheory.MTower.SpectralLoopCurrentBridge` (`0 sorry`, `0` `ℝ`/`ℂ` imports).
-/

set_option autoImplicit false

namespace QOU.QuantumNetworks

open Matrix
open QOU.Nuclear.TetrahedronPlaquetteAndSpectralBinding
open QOU.MassTheory.MTower.SpectralLoopCurrent

/-- **Simplicial facet–cycle dichotomy, non-abelian Stokes hinge folding, and spectral
loop-current scaling (`thm:tetrahedron-plaquette-hinge-spectral-bridge`).** -/
theorem tetrahedron_plaquette_hinge_spectral_bridge.{u} :
    ((simplexVertices 2 = 2 ∧ simplexEdges 2 = 1 ∧ simplexTriangles 2 = 0 ∧ cycleRank1 2 = 0) ∧
     (simplexVertices 3 = 3 ∧ simplexEdges 3 = 3 ∧ simplexTriangles 3 = 1 ∧ cycleRank1 3 = 1) ∧
     (simplexVertices 4 = 4 ∧ simplexEdges 4 = 6 ∧ simplexTriangles 4 = 4 ∧ cycleRank1 4 = 3) ∧
     simplexVertices 4 + simplexTriangles 4 = simplexEdges 4 + 2) ∧
    (∀ {K : Type u} [Field K] [CharZero K] {c : K}, c ≠ 0 →
      ((simplexTriangles 3 : K) / (cycleRank1 3 : K) = 1 ∧
       (simplexTriangles 4 : K) / (cycleRank1 4 : K) = 4 / 3) ∧
      ((c * c) / (3 * c) = c / 3 ∧
       parallelFrustrationWeight c (c / 3) = (1 / 4 : K) * c ∧
       3 * parallelFrustrationWeight (1 : K) ((1 : K) / 3) = 3 / 4 ∧
       parallelFrustrationWeight c c = (1 / 2 : K) * c ∧
       k4EdgeConductance c = 2 * c ∧
       hingeFold122WingConductance c = (8 / 3 : K) * c ∧
       hingeFold122WingConductance c / k4EdgeConductance c =
         (simplexTriangles 4 : K) / (cycleRank1 4 : K))) ∧
    (∀ {R : Type u} [CommRing R] {n : ℕ}
       (U10 U01 U20 U02 U30 U03 U21 U12 U31 U13 U32 U23 : Matrix (Fin n) (Fin n) R),
      U10 * U01 = 1 → U01 * U10 = 1 → U20 * U02 = 1 → U02 * U20 = 1 →
      U30 * U03 = 1 → U03 * U30 = 1 → U21 * U12 = 1 → U12 * U21 = 1 →
      U31 * U13 = 1 → U13 * U31 = 1 → U32 * U23 = 1 → U23 * U32 = 1 →
      (U13 * U32 * U21) * (U12 * U23 * U31) = 1 ∧
      (U13 * U30 * U01) * (U10 * U03 * U31) = 1 ∧
      (U10 * U02 * U21) =
        (U10 * U03 * U31) * (U13 * (U30 * U02 * U23) * U31) * (U13 * U32 * U21) ∧
      (U10 * U02 * U21) * (U12 * U23 * U31) =
        (U10 * U03 * U31) * (U13 * (U30 * U02 * U23) * U31)) ∧
    (∀ {F : Type u} [Field F] [LinearOrder F] [IsStrictOrderedRing F] {n : ℕ}
       {KL KR_v1 : Matrix (Fin n) (Fin n) F},
      KL * KLᵀ = 1 →
      (1 / 4 : F) * frobSq (1 - KLᵀ * KR_v1) ≤
        (1 / 2 : F) * (frobSq (1 - KL) + frobSq (1 - KR_v1))) ∧
    (∀ {R : Type u} [CommRing R] (x : R) (N : ℕ),
      (1 - x) ^ 3 * casimirGeneratingTrunc x N =
        (1 + x) - x ^ N * (((N : R) + 1) ^ 2 - (2 * (N : R) ^ 2 + 2 * (N : R) - 1) * x +
          (N : R) ^ 2 * x ^ 2)) ∧
    (∀ {F : Type u} [Field F] [LinearOrder F] [IsStrictOrderedRing F] {q : F},
      (110997 / 100000 : F) ≤ q → q ≤ (110998 / 100000 : F) →
      (1954 : F) < spectralMultiplierM1 q⁻¹ ∧
      spectralMultiplierM1 q⁻¹ < (1955 : F) ∧
      (2169 : F) < q * spectralMultiplierM1 q⁻¹ ∧
      q * spectralMultiplierM1 q⁻¹ < (2170 : F) ∧
      (271 : F) < spectralMultiplierM1 ((q ^ 2)⁻¹) ∧
      spectralMultiplierM1 ((q ^ 2)⁻¹) < (272 : F)) := by
  refine ⟨simplex_counts_A2_A3_A4, ?_, ?_, ?_, cubic_casimir_generating_series,
    spectral_pole_enhances_k1_by_inv_hbar_cubed.2.2⟩
  · intro K _ _ c hc
    exact ⟨k3_vs_k4_facet_cycle_dichotomy, kron_and_hinge_fold_identities hc⟩
  · intro R _ n U10 U01 U20 U02 U30 U03 U21 U12 U31 U13 U32 U23
      h10 h01 h20 h02 h30 h03 h21 h12 h31 h13 h32 h23
    exact yekutieli_hinge_stokes_factorization
      U10 U01 U20 U02 U30 U03 U21 U12 U31 U13 U32 U23
      h10 h01 h20 h02 h30 h03 h21 h12 h31 h13 h32 h23
  · intro F _ _ _ n KL KR_v1 hKL
    exact hinge_frob_frustration_lower_bound hKL

end QOU.QuantumNetworks

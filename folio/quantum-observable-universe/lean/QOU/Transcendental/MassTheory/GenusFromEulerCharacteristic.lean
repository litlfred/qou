/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.BringsSurface.BringForms.Representation
import QOU.Transcendental.BringsSurface.SurfaceFunctionField.CardBiholoGenusFour
import QOU.Transcendental.MathlibExt.RiemannSphere.EulerGenus

/-!
# Compact Riemann surfaces of Euler characteristic `-6`

Let `X` be a compact Riemann surface and `k` a non-zero commutative Artinian ring. Singular homology has
coefficients in `k`, and `ℓ(k)` is the length of `k`, which is `1` for a field.

* The Euler characteristic of `X` is `-6 ℓ(k)` exactly when the space of holomorphic differentials of `X`
  has dimension `4`.
* In that case `X` has at most `120` biholomorphic maps to itself. It has `120` exactly when it is Bring's
  curve, and then they form the symmetric group `S₅`.
* Bring's curve has Euler characteristic `-6 ℓ(k)`.

Nothing about `X` is assumed beyond its Euler characteristic. The relation `χ = 2 - 2 g` is
`MathlibExt.RiemannSphere.euler_genus`, and the bound is `RiemannSurfaceField.card_biholo_genus_four`.

Archimedean step: T3 genus_of_euler_char
-/

set_option autoImplicit false

noncomputable section

namespace QOU.Archimedean

open MathlibExt.EulerCharFinite MathlibExt.SingularOpenMayerVietoris
  MathlibExt.MayerVietorisChains MathlibExt.SingularAffine
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
open RiemannSurfaceField

/-- `X` has Euler characteristic `c`, in units of the length of `k`: its singular homology with coefficients
in `k` has finite length, vanishes in large degrees, and the alternating sum of the lengths is `c ℓ(k)`. -/
def HasEulerChar (k : Type) [CommRing k] (X : Type) [TopologicalSpace X] (c : ℤ) : Prop :=
  FinLen (fullCpx k (singular X)) ∧ ∃ M, Bdd (fullCpx k (singular X)) M ∧ ∀ M', M ≤ M' →
    MathlibExt.EulerCharExactSequence.eulerChar (fullCpx k (singular X)) M' =
      MathlibExt.EulerCharExactSequence.len (k := k) k * c

/-- **Euler characteristic `-6`, genus `4` and the biholomorphic maps.** -/
theorem genus_of_euler_char (k : Type) [CommRing k] [IsArtinianRing k] [Nontrivial k]
    (X : CompactRiemannSurface) :
    (HasEulerChar k X.X (-6) ↔ genus X = 4) ∧
    (HasEulerChar k X.X (-6) → Finite (biholo X.X) ∧ Nat.card (biholo X.X) ≤ 120 ∧
      (Nat.card (biholo X.X) = 120 ↔ IsCurve X bringEqs) ∧
      (IsCurve X bringEqs → Nonempty (biholo X.X ≃* Equiv.Perm (Fin 5)))) ∧
    (IsCurve X bringEqs → HasEulerChar k X.X (-6)) := by
  obtain ⟨h1, M, h2, h3⟩ := MathlibExt.RiemannSphere.euler_genus k X
  have hl : MathlibExt.EulerCharExactSequence.len (k := k) k ≠ 0 := by
    have h4 : Module.length k k ≠ 0 := fun h => not_subsingleton k (Module.length_eq_zero_iff.1 h)
    have h5 : Module.length k k ≠ ⊤ := Module.length_ne_top
    exact fun h => (ENat.toNat_eq_zero.1 (Nat.cast_eq_zero.1 h)).elim h4 h5
  have key : HasEulerChar k X.X (-6) ↔ genus X = 4 := by
    refine ⟨fun ⟨_, N, _, hN⟩ => ?_, fun h => ⟨h1, M, h2, fun M' hM' => ?_⟩⟩
    · have := mul_left_cancel₀ hl
        ((h3 _ (le_max_left M N)).symm.trans (hN _ (le_max_right M N)))
      omega
    · rw [h3 M' hM', h]; norm_num
  refine ⟨key, fun h => card_biholo_genus_four X (key.1 h), fun hX => key.2 ?_⟩
  obtain ⟨-, -, -, -, -, -, h, -⟩ := bring_forms_representation X hX
  exact h

end QOU.Archimedean

end

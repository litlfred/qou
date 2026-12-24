import QOU.Transcendental.MathlibExt.FibreEulerTower.EulerMul
import QOU.Transcendental.MathlibExt.SphereEuler

/-!
# The Euler characteristic of a sphere bundle over a base with open induction

`χ(E) = (1 + (-1)ᵈ) · χ(B)` for a bundle with fibre the unit sphere `Sᵈ`: the product formula
`euler_mul_openInduction` with `χ(Sᵈ) = ℓ(k) · (1 + (-1)ᵈ)`
(`MathlibExt.SphereEuler.euler_sphere`), where the length `ℓ(k)` cancels.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.FibreEulerTower

open Set Metric MathlibExt.EulerCharFinite
  MathlibExt.SingularOpenMayerVietoris MathlibExt.MayerVietorisChains MathlibExt.SingularAffine
  MathlibExt.SingularChainsBridge MathlibExt.FibreEulerStep MathlibExt.FibreEulerBase

local notation "χ" => EulerCharExactSequence.eulerChar

variable (k : Type) [CommRing k]

/-- **`χ(E) = (1 + (-1)ᵈ) · χ(B)` for an `Sᵈ`-bundle over a base with open induction.** -/
theorem euler_sphere_bundle [IsArtinianRing k] {E B : Type} [TopologicalSpace E]
    [TopologicalSpace B] (hB : OpenInduction B) (d : ℕ) (p : C(E, B))
    (hloc : ∀ x : B, ∃ U : Set B, IsOpen U ∧ x ∈ U ∧
      ∃ e : p ⁻¹' U ≃ₜ U × sphere (0 : EuclideanSpace ℝ (Fin (d + 1))) 1,
        ∀ z, ((e z).1 : B) = p z) :
    ∃ M, ∀ M', M ≤ M' →
      χ (fullCpx k (singular E)) M' = (1 + (-1) ^ d) * χ (fullCpx k (singular B)) M' := by
  obtain ⟨fS, N, bS, hS⟩ := MathlibExt.SphereEuler.euler_sphere k d
  obtain ⟨-, -, M, -, -, h⟩ := euler_mul_openInduction k hB p fS bS hloc
  refine ⟨M, fun M' hM' => ?_⟩
  have h' := h M' hM'
  rw [hS N le_rfl] at h'
  rcases subsingleton_or_nontrivial k with hk | hk
  · have hz : ∀ (K : ChainComplex (ModuleCat.{0} k) ℕ) (m : ℕ), χ K m = 0 := fun K m => by
      simp [EulerCharExactSequence.eulerChar, EulerCharExactSequence.len,
        Module.length_eq_zero_of_subsingleton_ring]
    rw [hz, hz, mul_zero]
  · have hl : (0 : ℤ) < EulerCharExactSequence.len (k := k) k := by
      have h1 : 0 < Module.length k k := Module.length_pos
      have h2 : Module.length k k ≠ ⊤ := Module.length_ne_top
      unfold EulerCharExactSequence.len
      exact_mod_cast Nat.pos_of_ne_zero fun h0 =>
        (ENat.toNat_eq_zero.1 h0).elim (fun h => h1.ne' h) h2
    exact mul_left_cancel₀ hl.ne' (by rw [h']; ring)

end MathlibExt.FibreEulerTower

end

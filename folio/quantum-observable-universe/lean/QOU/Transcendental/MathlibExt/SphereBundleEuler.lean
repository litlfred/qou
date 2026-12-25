import QOU.Transcendental.MathlibExt.SphereEuler
import QOU.Transcendental.MathlibExt.FibreEulerTriangulated

/-!
# The Euler characteristic of a sphere bundle

Let `p : E → Ω` be a fibre bundle with fibre the unit sphere `Sⁿ` over a linearly triangulated
`Ω ⊆ ℝᵐ`. Over a commutative Artinian ring `k` (for instance a field), `E` and `Ω` have
finite singular homology and `χ(E) = (1 + (-1)ⁿ) · χ(Ω)` (`euler_sphere_bundle`). For `n = 2`
this is the doubling `χ(E) = 2 χ(Ω)` of an `S²`-bundle.

**Why.** The product formula for bundles over triangulated bases
(`MathlibExt.FibreEulerTriangulated.euler_mul_gtri`) with `χ(Sⁿ) = 1 + (-1)ⁿ`
(`MathlibExt.SphereEuler.euler_sphere`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SphereBundleEuler

open Set Metric CentralExtension.Cech MathlibExt.EulerCharFinite
  MathlibExt.SingularOpenMayerVietoris MathlibExt.MayerVietorisChains MathlibExt.SingularAffine
  MathlibExt.SingularChainsBridge

variable (k : Type) [CommRing k] {m : ℕ} {Ω : Set (Fin m → ℝ)} {E : Type} [TopologicalSpace E]

local notation "χ" => EulerCharExactSequence.eulerChar

/-- **`χ(E) = (1 + (-1)ⁿ) · χ(Ω)` for an `Sⁿ`-bundle over a triangulated `Ω`.** -/
theorem euler_sphere_bundle [IsArtinianRing k] (S₀ : PL.GTri Ω) (n : ℕ) (p : C(E, Ω))
    (hloc : ∀ x : Ω, ∃ U : Set Ω, IsOpen U ∧ x ∈ U ∧
      ∃ e : p ⁻¹' U ≃ₜ U × sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1,
        ∀ z, ((e z).1 : Ω) = p z) :
    FinLen (fullCpx k (singular E)) ∧ FinLen (fullCpx k (singular Ω)) ∧ ∃ M,
      Bdd (fullCpx k (singular E)) M ∧ Bdd (fullCpx k (singular Ω)) M ∧ ∀ M', M ≤ M' →
        χ (fullCpx k (singular E)) M' = (1 + (-1) ^ n) * χ (fullCpx k (singular Ω)) M' := by
  obtain ⟨fS, N, bS, hS⟩ := MathlibExt.SphereEuler.euler_sphere k n
  obtain ⟨fE, fB, M, bE, bB, h⟩ :=
    MathlibExt.FibreEulerTriangulated.euler_mul_gtri k S₀ p fS bS hloc
  refine ⟨fE, fB, M, bE, bB, fun M' hM' => ?_⟩
  have h' := h M' hM'
  rw [hS N le_rfl] at h'
  rcases subsingleton_or_nontrivial k with hk | hk
  · -- over the zero ring every Euler characteristic vanishes
    have hz : ∀ (K : ChainComplex (ModuleCat.{0} k) ℕ) (m : ℕ),
        EulerCharExactSequence.eulerChar K m = 0 := fun K m => by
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

end MathlibExt.SphereBundleEuler

end

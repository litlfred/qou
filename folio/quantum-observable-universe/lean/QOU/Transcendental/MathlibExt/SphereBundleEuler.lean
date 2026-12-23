import QOU.Transcendental.MathlibExt.SphereEuler
import QOU.Transcendental.MathlibExt.FibreEulerTriangulated

/-!
# The Euler characteristic of a sphere bundle

Let `p : E → Ω` be a fibre bundle with fibre the unit sphere `Sⁿ` over a linearly triangulated
`Ω ⊆ ℝᵐ`. Over a field `k` (any ring simple as a module over itself), `E` and `Ω` have finite
singular homology and `χ(E) = (1 + (-1)ⁿ) · χ(Ω)` (`euler_sphere_bundle`). For `n = 2` this is
the doubling `χ(E) = 2 χ(Ω)` of an `S²`-bundle.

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
theorem euler_sphere_bundle [IsSimpleModule k k] (S₀ : PL.GTri Ω) (n : ℕ) (p : C(E, Ω))
    (hloc : ∀ x : Ω, ∃ U : Set Ω, IsOpen U ∧ x ∈ U ∧
      ∃ e : p ⁻¹' U ≃ₜ U × sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1,
        ∀ z, ((e z).1 : Ω) = p z) :
    FinLen (fullCpx k (singular E)) ∧ FinLen (fullCpx k (singular Ω)) ∧ ∃ M,
      Bdd (fullCpx k (singular E)) M ∧ Bdd (fullCpx k (singular Ω)) M ∧ ∀ M', M ≤ M' →
        χ (fullCpx k (singular E)) M' = (1 + (-1) ^ n) * χ (fullCpx k (singular Ω)) M' := by
  obtain ⟨fS, N, bS, hS⟩ := MathlibExt.SphereEuler.euler_sphere k n
  obtain ⟨fE, fB, M, bE, bB, h⟩ :=
    MathlibExt.FibreEulerTriangulated.euler_mul_gtri k S₀ p fS bS hloc
  exact ⟨fE, fB, M, bE, bB, fun M' hM' => by rw [h M' hM', hS N le_rfl]⟩

end MathlibExt.SphereBundleEuler

end

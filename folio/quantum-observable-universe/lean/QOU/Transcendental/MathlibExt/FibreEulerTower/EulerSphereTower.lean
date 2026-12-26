import QOU.Transcendental.MathlibExt.FibreEulerTower.EulerSphereBundle
import QOU.Transcendental.MathlibExt.FibreEulerTower.OpenInductionSphere

/-!
# The Euler characteristic of a tower of sphere bundles

For a tower `⋯ → S₂ → S₁ → S₀` of `Sᵈ`-bundles over a base with open induction,
`χ(Sₙ) = (1 + (-1)ᵈ)ⁿ · χ(S₀)`.

**Why.** Each level has open induction, by `MathlibExt.OpenInduction.of_bundle` and because the
sphere has it. So the formula for one bundle applies at each step. A space with open induction has
finite homology: apply the product formula to its identity map, a bundle with fibre a point.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.FibreEulerTower

open Set Metric CentralExtension.Cech CentralExtension.Cech.PL MathlibExt.EulerCharFinite
  MathlibExt.SingularOpenMayerVietoris MathlibExt.MayerVietorisChains MathlibExt.SingularAffine
  MathlibExt.SingularChainsBridge MathlibExt.FibreEulerStep MathlibExt.FibreEulerBase

local notation "χ" => EulerCharExactSequence.eulerChar

variable (k : Type) [CommRing k]

/-- **`χ(Sₙ) = (1 + (-1)ᵈ)ⁿ · χ(S₀)` for a tower of `Sᵈ`-bundles over a base with open
induction.** Every level has open induction and finite singular homology. -/
theorem euler_sphere_tower [IsArtinianRing k] (d : ℕ) (S : ℕ → Type)
    [∀ n, TopologicalSpace (S n)] (h₀ : OpenInduction (S 0)) (p : ∀ n, C(S (n + 1), S n))
    (hloc : ∀ n, ∀ x : S n, ∃ U : Set (S n), IsOpen U ∧ x ∈ U ∧
      ∃ e : p n ⁻¹' U ≃ₜ U × sphere (0 : EuclideanSpace ℝ (Fin (d + 1))) 1,
        ∀ z, ((e z).1 : S n) = p n z) (n : ℕ) :
    OpenInduction (S n) ∧ FinLen (fullCpx k (singular (S n))) ∧ ∃ M,
      Bdd (fullCpx k (singular (S n))) M ∧ ∀ M', M ≤ M' →
        χ (fullCpx k (singular (S n))) M' =
          (1 + (-1) ^ d) ^ n * χ (fullCpx k (singular (S 0))) M' := by
  have hI : ∀ n, OpenInduction (S n) := fun n => by
    induction n with
    | zero => exact h₀
    | succ n ih => exact ih.of_bundle (openInduction_sphere d) (p n) (hloc n)
  have hχ : ∃ M, ∀ M', M ≤ M' → χ (fullCpx k (singular (S n))) M' =
      (1 + (-1) ^ d) ^ n * χ (fullCpx k (singular (S 0))) M' := by
    induction n with
    | zero => exact ⟨0, fun M' _ => by rw [pow_zero, one_mul]⟩
    | succ n ih =>
      obtain ⟨M, h⟩ := ih
      obtain ⟨L, h'⟩ := euler_sphere_bundle k (hI n) d (p n) (hloc n)
      refine ⟨max M L, fun M' hM' => ?_⟩
      rw [h' M' ((le_max_right _ _).trans hM'), h M' ((le_max_left _ _).trans hM'), pow_succ]
      ring
  obtain ⟨M, h⟩ := hχ
  obtain ⟨fP, bP, -⟩ := MathlibExt.SingularPoint.point k
  obtain ⟨-, f, L, -, b, -⟩ := euler_mul_openInduction k (hI n) (ContinuousMap.id (S n)) fP bP
    fun x => ⟨univ, isOpen_univ, mem_univ x, (Homeomorph.prodPUnit _).symm, fun _ => rfl⟩
  exact ⟨hI n, f, max M L, b.mono (le_max_right _ _),
    fun M' hM' => h M' ((le_max_left _ _).trans hM')⟩

end MathlibExt.FibreEulerTower

end

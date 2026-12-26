import QOU.Transcendental.MathlibExt.FibreEulerTower.EulerSphereTower

/-!
# The Euler characteristic of a tower of 2-sphere bundles

For a tower `⋯ → S₂ → S₁ → S₀` of `S²`-bundles over a linearly triangulated space `S₀`, the Euler
characteristic in singular homology doubles at each level: `χ(Sₙ) = 2ⁿ · χ(S₀)`
(`euler_two_sphere_tower`). No level above `S₀` is assumed to be triangulated, and there is no
condition on the monodromy.

**Why.** A linearly triangulated space has open induction (`openInduction_gtri`), so this is
`euler_sphere_tower` for `d = 2`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.FibreEulerTower

open Set Metric CentralExtension.Cech CentralExtension.Cech.PL MathlibExt.EulerCharFinite
  MathlibExt.SingularOpenMayerVietoris MathlibExt.MayerVietorisChains MathlibExt.SingularAffine
  MathlibExt.SingularChainsBridge MathlibExt.FibreEulerStep MathlibExt.FibreEulerBase

local notation "χ" => EulerCharExactSequence.eulerChar

variable (k : Type) [CommRing k]

/-- **The Euler characteristic doubles at each level of a tower of `S²`-bundles** over a
triangulated space. -/
theorem euler_two_sphere_tower [IsArtinianRing k] {m : ℕ} {Ω : Set (Fin m → ℝ)} (S₀ : GTri Ω)
    (S : ℕ → Type) [∀ n, TopologicalSpace (S n)] (e₀ : Ω ≃ₜ S 0) (p : ∀ n, C(S (n + 1), S n))
    (hloc : ∀ n, ∀ x : S n, ∃ U : Set (S n), IsOpen U ∧ x ∈ U ∧
      ∃ e : p n ⁻¹' U ≃ₜ U × sphere (0 : EuclideanSpace ℝ (Fin 3)) 1,
        ∀ z, ((e z).1 : S n) = p n z) (n : ℕ) :
    FinLen (fullCpx k (singular (S n))) ∧ ∃ M, Bdd (fullCpx k (singular (S n))) M ∧
      ∀ M', M ≤ M' → χ (fullCpx k (singular (S n))) M' =
        2 ^ n * χ (fullCpx k (singular Ω)) M' := by
  obtain ⟨-, f, M, b, h⟩ :=
    euler_sphere_tower k 2 S ((openInduction_gtri S₀).of_homeomorph e₀) p hloc n
  refine ⟨f, M, b, fun M' hM' => ?_⟩
  rw [h M' hM', ← eulerChar_eq (chainHomotopyEquiv k e₀.toHomotopyEquiv)]
  norm_num

end MathlibExt.FibreEulerTower

end

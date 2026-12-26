import QOU.Transcendental.MathlibExt.FibreEulerTower
import QOU.Transcendental.MathlibExt.BringSurfaceEuler
import QOU.Transcendental.BraidKnotOctonion.CechGenus4Good

/-!
# The Euler characteristic of a tower of 2-sphere bundles over Bring's surface

For a tower `⋯ → S₂ → S₁ → S₀` of `S²`-bundles over Bring's triangulated surface
`S₀ = CentralExtension.Cech.Bring.bring.Surf`, every level has finite singular homology over a field
`k`, and `χ(Sₙ) = -6 · 2ⁿ` (`bring_tower_euler`). Over a commutative Artinian ring the number is
multiplied by the length of `k`.

**Why.** The Euler characteristic doubles at each level
(`MathlibExt.FibreEulerTower.euler_two_sphere_tower`) and `χ(S₀) = -6`
(`MathlibExt.BringSurfaceEuler.bring_euler`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.BringTowerEuler

open Set Metric CentralExtension.Cech MathlibExt.EulerCharFinite MathlibExt.MayerVietorisChains
  MathlibExt.SingularAffine

variable (k : Type) [CommRing k]

local notation "χ" => EulerCharExactSequence.eulerChar

/-- **`χ(Sₙ) = -6 · 2ⁿ` for a tower of `S²`-bundles over Bring's surface.** -/
theorem bring_tower_euler [IsArtinianRing k] (S : ℕ → Type) [∀ n, TopologicalSpace (S n)]
    (e₀ : Bring.bring.Surf ≃ₜ S 0) (p : ∀ n, C(S (n + 1), S n))
    (hloc : ∀ n, ∀ x : S n, ∃ U : Set (S n), IsOpen U ∧ x ∈ U ∧
      ∃ e : p n ⁻¹' U ≃ₜ U × sphere (0 : EuclideanSpace ℝ (Fin 3)) 1,
        ∀ z, ((e z).1 : S n) = p n z) (n : ℕ) :
    FinLen (fullCpx k (singular (S n))) ∧ ∃ M, Bdd (fullCpx k (singular (S n))) M ∧
      ∀ M', M ≤ M' → χ (fullCpx k (singular (S n))) M' =
        -6 * 2 ^ n * EulerCharExactSequence.len (k := k) k := by
  obtain ⟨f, M, b, h⟩ :=
    MathlibExt.FibreEulerTower.euler_two_sphere_tower k Bring.bring.base S e₀ p hloc n
  obtain ⟨-, L, -, h'⟩ := MathlibExt.BringSurfaceEuler.bring_euler k
  refine ⟨f, max M L, b.mono (le_max_left _ _), fun M' hM' => ?_⟩
  have h1 := h M' ((le_max_left _ _).trans hM')
  have h2 := h' M' ((le_max_right _ _).trans hM')
  exact h1.trans ((congrArg (2 ^ n * ·) h2).trans (by ring))

end MathlibExt.BringTowerEuler

end

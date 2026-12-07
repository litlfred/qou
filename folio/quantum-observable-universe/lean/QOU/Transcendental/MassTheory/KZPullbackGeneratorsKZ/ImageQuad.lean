import QOU.Transcendental.MassTheory.KZPullbackGeneratorsKZ.KzGen3Braid

/-!
# `KZPullbackGeneratorsKZ`, step 4 of 5: `image_quad`

Split from `QOU.Transcendental.MassTheory.KZPullbackGeneratorsKZ` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KZPullbackGeneratorsKZ.lean`.

Archimedean step: T1 image_quad
-/

namespace QOU.Mass.KZPullbackKZ

open QOU.Mass.KohnoAssembly QOU.SchurWeyl QOU.MathlibExt.OcneanuTrace _root_.KZHolonomy
open QOU.MathlibExt.Braid

/-- **Dependent conjecture (`n = 3`, strengthened).** A ring map `φ` sends each Artin generator of
the substrate tower to a conjugate of the KZ monodromy generator at coupling `κ(t)`. -/
class KZPullbackGeneratorsKZ {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
    (T : MarkovTrace R A) (φ : A →+* KZMat3) (ι : Fin 2 → ℕ) (c : ℂ) (t : ℝ) : Prop where
  /-- Each generator's image is conjugate to the KZ monodromy generator. -/
  conj_kz : ∀ j : Fin 2, ∃ u : KZMat3ˣ, φ (T.g (ι j)) = ↑u * kzGen3 c t j * ↑u⁻¹

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable (T : MarkovTrace R A) (φ : A →+* KZMat3) (ι : Fin 2 → ℕ) (c : ℂ) (t : ℝ)

/-- **Derived:** each generator image satisfies the Hecke quadratic with `q = e^t`. -/
theorem image_quad [KZPullbackGeneratorsKZ T φ ι c t] (j : Fin 2) :
    φ (T.g (ι j)) * φ (T.g (ι j)) = (qOf t - (qOf t)⁻¹) • φ (T.g (ι j)) + 1 := by
  obtain ⟨u, hu⟩ := KZPullbackGeneratorsKZ.conj_kz (T := T) (φ := φ) (ι := ι) (c := c) (t := t) j
  rw [hu]
  exact KZPullbackGenerators.quad_of_conj (kzGen3_quad c t j) u

end QOU.Mass.KZPullbackKZ

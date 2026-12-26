import QOU.Transcendental.HyperbolicVolume.Neumann.DensityMulInv
import QOU.Transcendental.HyperbolicVolume.Neumann.DivergenceQuotient

/-!
# The 2-form `tr(β⁻¹dβ ∧ u⁻¹du)` as a vector field

`density_mul_inv` compares the densities of `β`, `u` and `β u⁻¹` by the divergence of this field. The field transforms as a 2-form.

Archimedean step: T3 mixedField_of_comp
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm

/-- The vector field of the 2-form `tr(β⁻¹dβ ∧ u⁻¹du)`. -/
noncomputable def mixedField (β u : (Fin 3 → ℝ) → SL2C) (p : Fin 3 → ℝ) : Fin 3 → ℂ :=
  ![mixed β u 1 2 p, mixed β u 2 0 p, mixed β u 0 1 p]

theorem div_mixedField (β u : (Fin 3 → ℝ) → SL2C) (p : Fin 3 → ℝ) : div (mixedField β u) p = fderiv ℝ (mixed β u 1 2) p (Pi.single 0 1) +
    fderiv ℝ (mixed β u 2 0) p (Pi.single 1 1) + fderiv ℝ (mixed β u 0 1) p (Pi.single 2 1) :=
  Fin.sum_univ_three _

/-- **The field is a 2-form**: it is the pullback of the field of `β'`, `u'` if `β' ∘ φ = γ β` and `u' ∘ φ = δ u`. -/
theorem mixedField_of_comp {β β' u u' : (Fin 3 → ℝ) → SL2C} {φ : (Fin 3 → ℝ) → Fin 3 → ℝ} {L : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ)}
    {p : Fin 3 → ℝ} (γ δ : SL2C) (hφ : HasFDerivAt φ L p) (hβ' : ∀ i j, DifferentiableAt ℝ (fun q => β' q i j) (φ p))
    (hβ : ∀ i j, DifferentiableAt ℝ (fun q => β q i j) p) (h : ∀ᶠ q in 𝓝 p, β' (φ q) = γ * β q)
    (hu' : ∀ i j, DifferentiableAt ℝ (fun q => u' q i j) (φ p)) (hu : ∀ i j, DifferentiableAt ℝ (fun q => u q i j) p)
    (h' : ∀ᶠ q in 𝓝 p, u' (φ q) = δ * u q) (i : Fin 3) :
    (L.det : ℂ) * mixedField β' u' (φ p) i = ∑ j, (L (Pi.single j 1) i : ℂ) * mixedField β u p j := by
  have e := logDeriv_of_comp γ hφ hβ' hβ h
  have e' := logDeriv_of_comp δ hφ hu' hu h'
  let t : Fin 3 → Fin 3 → ℂ := fun m n => tr (logDeriv β' (φ p) m) (logDeriv u' (φ p) n)
  have ht : ∀ i j, tr (logDeriv β p i) (logDeriv u p j) =
      ∑ m, ∑ n, (L (Pi.single i 1) m : ℂ) * (L (Pi.single j 1) n : ℂ) * t m n := fun i j => by
    rw [e i, e' j]
    simp only [t, tr, Fin.sum_univ_three]
    ring
  have hm : ∀ i j, mixed β' u' i j (φ p) = t i j - t j i := fun i j => rfl
  have hm' : ∀ i j, mixed β u i j p = tr (logDeriv β p i) (logDeriv u p j) - tr (logDeriv β p j) (logDeriv u p i) := fun i j => rfl
  rw [det_fin_three_apply, Fin.sum_univ_three]
  simp only [mixedField, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, hm, hm', ht,
    Fin.sum_univ_three]
  push_cast
  fin_cases i <;> simp <;> ring

end QOU.HyperbolicVolume.Neumann

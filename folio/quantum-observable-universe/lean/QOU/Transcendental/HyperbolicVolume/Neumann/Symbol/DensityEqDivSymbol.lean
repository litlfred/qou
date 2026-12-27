import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.ColumnForm
import QOU.Transcendental.HyperbolicVolume.Neumann.DifferentiableLogDeriv

/-!
# The Chern–Simons density is the derivative of `h ∧ dlog f`

Let `f` be a linear form on the second column of a frame `β`. Where `f ≠ 0`, the density of `h ∧ e ∧ f` is the derivative of the 2-form
`h ∧ dlog f`. The form `h` does not depend on the linear form, so two linear forms are easy to compare.

Archimedean step: T3 density_eq_div_symbol
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm

/-- The vector field of the 2-form `a ∧ b`, for two 1-forms `a` and `b`. -/
def wedge {R : Type*} [CommRing R] (a b : Fin 3 → R) : Fin 3 → R :=
  ![a 1 * b 2 - a 2 * b 1, a 2 * b 0 - a 0 * b 2, a 0 * b 1 - a 1 * b 0]

/-- The 1-form `h`, the diagonal entry of `β⁻¹dβ`. -/
noncomputable def diagForm (β : (Fin 3 → ℝ) → SL2C) (p : Fin 3 → ℝ) (k : Fin 3) : ℂ := logDeriv β p k 0

/-- The 1-form `dlog f`, for the value `f` of the linear form `x` on the second column. -/
noncomputable def dlogForm (x : Fin 2 → ℂ) (β : (Fin 3 → ℝ) → SL2C) (p : Fin 3 → ℝ) (k : Fin 3) : ℂ :=
  dColumnForm x β p k / columnForm x β p

/-- The vector field of the 2-form `h ∧ dlog f`. -/
noncomputable def symbolField (x : Fin 2 → ℂ) (β : (Fin 3 → ℝ) → SL2C) (p : Fin 3 → ℝ) : Fin 3 → ℂ :=
  wedge (diagForm β p) (dlogForm x β p)

/-- **The density is the divergence of `symbolField`** where `f ≠ 0`. -/
theorem density_eq_div_symbol {β : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (hβ : ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p) {x : Fin 2 → ℂ}
    (hx : columnForm x β p ≠ 0) : density β p = div (symbolField x β) p := by
  have h1 : ∀ a b, DifferentiableAt ℝ (fun q => β q a b) p := fun a b => (hβ a b).differentiableAt (by norm_num)
  have h2 : ∀ a b, DifferentiableAt ℝ (fderiv ℝ (fun q => β q a b)) p := fun a b =>
    ((hβ a b).fderiv_right (m := 1) (by norm_num)).differentiableAt (by norm_num)
  let D2 : Fin 3 → Fin 3 → Fin 2 → Fin 2 → ℂ := fun k i a b => fderiv ℝ (fderiv ℝ (fun q => β q a b)) p (Pi.single k 1) (Pi.single i 1)
  have hsym : ∀ k i a b, D2 k i a b = D2 i k a b := fun k i a b => (hβ a b).isSymmSndFDerivAt (by simp) _ _
  have h3 : ∀ i a b, HasFDerivAt (fun q => partialDeriv β q i a b) ((fderiv ℝ (fderiv ℝ (fun q => β q a b)) p).flip (Pi.single i 1)) p :=
    fun i a b => ((ContinuousLinearMap.apply ℝ ℂ (Pi.single i (1 : ℝ) : Fin 3 → ℝ)).hasFDerivAt.comp p (h2 a b).hasFDerivAt).congr_fderiv rfl
  have hf : DifferentiableAt ℝ (columnForm x β) p := ((h1 0 1).const_mul (x 0)).add ((h1 1 1).const_mul (x 1))
  have hd : ∀ i, HasFDerivAt (fun q => dColumnForm x β q i) _ p := fun i => ((h3 i 0 1).const_mul (x 0)).add ((h3 i 1 1).const_mul (x 1))
  let E : Fin 3 → Fin 3 → ℂ := fun k i => x 0 * D2 k i 0 1 + x 1 * D2 k i 1 1
  have hE : ∀ k i, E k i = E i k := fun k i => by simp only [E, hsym k i]
  -- the derivatives of the coefficients
  have h4 : ∀ i j k, fderiv ℝ (fun q => diagForm β q i * dlogForm x β q j - diagForm β q j * dlogForm x β q i) p (Pi.single k 1) =
      dLogDeriv β p k i 0 * dlogForm x β p j - dLogDeriv β p k j 0 * dlogForm x β p i +
        logDeriv β p i 0 * (E k j / columnForm x β p - dColumnForm x β p j * dColumnForm x β p k / columnForm x β p ^ 2) -
        logDeriv β p j 0 * (E k i / columnForm x β p - dColumnForm x β p i * dColumnForm x β p k / columnForm x β p ^ 2) := fun i j k => by
    have h5 : ∀ j, HasFDerivAt (fun q => dlogForm x β q j) _ p := fun j =>
      (hd j).mul ((hasFDerivAt_inv' (𝕜 := ℝ) hx).comp p hf.hasFDerivAt)
    have h6 : ∀ i, HasFDerivAt (fun q => diagForm β q i) _ p := fun i => (differentiableAt_logDeriv hβ i 0).hasFDerivAt
    refine (congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℂ => T (Pi.single k 1)) (((h6 i).mul (h5 j)).sub ((h6 j).mul (h5 i))).fderiv).trans ?_
    simp [dLogDeriv, (partial_columnForm h1 x k).1, E, D2, diagForm, dlogForm]
    field_simp
    ring
  have h5 : div (symbolField x β) p = _ + _ + _ := Fin.sum_univ_three _
  have h6 := fun k i => congrFun (maurerCartan hβ k i) 0
  simp only [Pi.sub_apply, br, Matrix.cons_val_zero] at h6
  have e1 := h6 0 1
  have e2 := h6 1 2
  have e3 := h6 2 0
  have h7 := fun k => (partial_columnForm h1 x k).2
  refine Eq.trans ?_ (h5.trans (congrArg₂ (· + ·) (congrArg₂ (· + ·) (h4 1 2 0) (h4 2 0 1)) (h4 0 1 2))).symm
  rw [density_eq_tri]
  have h8 : ∀ k, dlogForm x β p k = -logDeriv β p k 0 + logDeriv β p k 1 * ((x 0 * β p 0 0 + x 1 * β p 1 0) / columnForm x β p) := fun k => by
    rw [dlogForm, h7]; field_simp
  rw [hE 1 0, hE 2 0, hE 2 1]
  simp only [h8, tri]
  generalize (x 0 * β p 0 0 + x 1 * β p 1 0) / columnForm x β p = κ
  linear_combination -(-logDeriv β p 2 0 + logDeriv β p 2 1 * κ) * e1 - (-logDeriv β p 0 0 + logDeriv β p 0 1 * κ) * e2 -
    (-logDeriv β p 1 0 + logDeriv β p 1 1 * κ) * e3

end QOU.HyperbolicVolume.Neumann

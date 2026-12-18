/-
# E₀'s weight and positive crossings (prereg Addendum 3)

Two facts used in `computations/probes/e0_weight/` Addendum 3.

* `jimboR_mul_sub`: in the 2-strand Jimbo representation, `R · (R − h·1) = 1` with `h = q − q⁻¹`.
  So `σ⁻¹ = σ − h` is a polynomial in `σ`. "Built from positive crossings only" therefore picks out
  nothing in the Hecke algebra itself; it is a property of braid **words**, not of elements.
* `smul_one_add_smul_jimboR_eq`: `a·1 + b·R` is a scalar matrix only if `b = 0`. So no
  combination of `1` and `σ` other than a constant is central, and `ℏ_q` is not the scalar of a
  one-sided skein relation the way `h` is for `σ − σ⁻¹ = h`.
* `ne_weight_of_vanish_neg_one`: a function that vanishes at `q = −1` is not the weight
  `w(q) = (q − 1)/q³`, since `w(−1) = 2`. Every increment the probe found with leading coefficient
  1 at `q = 1` has the factor `q + 1` (it is `h` times a trace), so this excludes all of them.

No empirical number enters. The variable `q : Kˣ` is formal over any `[CommRing K]`,
and the operators live in `Module.End K (Fin 4 → K)`.
-/
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Tactic

namespace QOU.QBeta.E0WeightOneSided

variable {K : Type*} [CommRing K]

/-- The 2-strand Jimbo R-operator on `Fin 4 → K` (basis `11, 12, 21, 22`), with `h = q − q⁻¹`. -/
def jimboR (q : Kˣ) : Module.End K (Fin 4 → K) where
  toFun v i :=
    match i with
    | 0 => (q : K) * v 0
    | 1 => v 2
    | 2 => v 1 + ((q : K) - (↑q⁻¹ : K)) * v 2
    | 3 => (q : K) * v 3
  map_add' v w := by
    ext i
    fin_cases i <;> simp <;> ring
  map_smul' c v := by
    ext i
    fin_cases i <;> simp <;> ring

/-- **`σ⁻¹ = σ − h`.** `R · (R − h·1) = 1`, for every `q : Kˣ`. -/
theorem jimboR_mul_sub (q : Kˣ) :
    jimboR q * (jimboR q - ((q : K) - (↑q⁻¹ : K)) • (1 : Module.End K (Fin 4 → K))) = 1 := by
  apply LinearMap.ext
  intro v
  ext i
  fin_cases i <;>
    simp [jimboR, Module.End.mul_apply, LinearMap.sub_apply, LinearMap.smul_apply]
  · linear_combination (v 0) * q.mul_inv
  · linear_combination (v 3) * q.mul_inv

/-- Left inverse relation `(R − h·1) · R = 1`. -/
theorem sub_mul_jimboR (q : Kˣ) :
    (jimboR q - ((q : K) - (↑q⁻¹ : K)) • (1 : Module.End K (Fin 4 → K))) * jimboR q = 1 := by
  apply LinearMap.ext
  intro v
  ext i
  fin_cases i <;>
    simp [jimboR, Module.End.mul_apply, LinearMap.sub_apply, LinearMap.smul_apply]
  · linear_combination (v 0) * q.mul_inv
  · linear_combination (v 3) * q.mul_inv

/-- `jimboR q` packaged as an invertible endomorphism `(Module.End K (Fin 4 → K))ˣ`. -/
def jimboRUnit (q : Kˣ) : (Module.End K (Fin 4 → K))ˣ where
  val := jimboR q
  inv := jimboR q - ((q : K) - (↑q⁻¹ : K)) • (1 : Module.End K (Fin 4 → K))
  val_inv := jimboR_mul_sub q
  inv_val := sub_mul_jimboR q

/-- The inverse crossing is `R − h·1`. -/
theorem jimboR_inv_eq (q : Kˣ) :
    ((jimboRUnit q)⁻¹ : (Module.End K (Fin 4 → K))ˣ).val =
      jimboR q - ((q : K) - (↑q⁻¹ : K)) • (1 : Module.End K (Fin 4 → K)) :=
  rfl

/-- **`a + bσ` is a scalar only if `b = 0`.** Read off the `(1, 2)` component. -/
theorem smul_one_add_smul_jimboR_eq (q : Kˣ) (a b c : K)
    (h : a • (1 : Module.End K (Fin 4 → K)) + b • jimboR q = c • 1) : b = 0 := by
  have hv := congrFun (LinearMap.congr_fun h (fun i => if i = 2 then (1 : K) else 0)) 1
  simpa [jimboR] using hv

/-- E₀'s weight `w = ℏ_q/q² = (q − 1) q⁻³`. -/
def weight (q : Kˣ) : K := ((q : K) - 1) * (↑q⁻¹ : K) ^ 3

theorem weight_neg_one : weight (-1 : Kˣ) = 2 := by
  unfold weight
  have h1 : ((-1 : Kˣ) : K) = -1 := rfl
  have h2 : (↑((-1 : Kˣ)⁻¹) : K) = -1 := by
    symm
    apply Units.eq_inv_of_mul_eq_one_left
    rw [h1]
    ring
  rw [h1, h2]
  ring

/-- **A function vanishing at `q = −1` is not the weight.** -/
theorem ne_weight_of_vanish_neg_one [CharZero K] (f : Kˣ → K) (hf : f (-1 : Kˣ) = 0) :
    f ≠ weight := by
  intro h
  have := congrFun h (-1 : Kˣ)
  rw [hf, weight_neg_one] at this
  norm_num at this

/-- In particular `h · g` is never the weight, for any `g` (here `h = q − q⁻¹`). -/
theorem skein_mul_ne_weight [CharZero K] (g : Kˣ → K) :
    (fun q : Kˣ => ((q : K) - (↑q⁻¹ : K)) * g q) ≠ weight := by
  refine ne_weight_of_vanish_neg_one _ ?_
  have h1 : ((-1 : Kˣ) : K) = -1 := rfl
  have h2 : (↑((-1 : Kˣ)⁻¹) : K) = -1 := by
    symm
    apply Units.eq_inv_of_mul_eq_one_left
    rw [h1]
    ring
  rw [h1, h2, sub_self, zero_mul]

end QOU.QBeta.E0WeightOneSided

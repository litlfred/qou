import QOU.Transcendental.MassTheory.AndersenMistegardBorel.AnalyticOrderAtSinhDiv

/-!
# `AndersenMistegardBorel`, step 9 of 17: `meromorphicOrderAt_borelCore`

Split from `QOU.Transcendental.MassTheory.AndersenMistegardBorel` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AndersenMistegardBorel.lean`.

Archimedean step: T1 meromorphicOrderAt_borelCore
-/

namespace QOU.Mass.AndersenMistegard
open Complex Filter Asymptotics Finset
open scoped Real
section Poles

variable {n : ℕ}

/-- The explicit function of eq. (4) in the variable `w = κ√ζ`, without its constant and
without the factor `κ`: `h(w) = ∏_j sinh(w/p_j) / (w · sinh(w)^{n−2})`. -/
noncomputable def borelCore (p : Fin n → ℕ) (w : ℂ) : ℂ :=
  (∏ j, sinh (w / p j)) / (w * sinh w ^ (n - 2))

/-- The number of `p_j` dividing `m`. -/
def divCount (p : Fin n → ℕ) (m : ℤ) : ℕ := (univ.filter fun j => (p j : ℤ) ∣ m).card

/-- **The order of `h` at `iπm`, `m ≠ 0`, is `#{j : p_j ∣ m} − (n − 2)`.** -/
theorem meromorphicOrderAt_borelCore (p : Fin n → ℕ) (hp : ∀ j, p j ≠ 0) {m : ℤ} (hm : m ≠ 0) :
    meromorphicOrderAt (borelCore p) (polePt m) =
      (((divCount p m : ℤ) - ((n - 2 : ℕ) : ℤ) : ℤ) : WithTop ℤ) := by
  set N : ℂ → ℂ := fun z => ∏ j, sinh (z / p j)
  set D : ℂ → ℂ := fun z => z * sinh z ^ (n - 2)
  have hsinh : AnalyticAt ℂ sinh (polePt m) := analyticAt_sinh
  have hNi := analyticOrderAt_prod univ (fun j z => sinh (z / p j)) (x := polePt m)
    (fun j => analyticAt_sinh_div _ _)
  have hNo : analyticOrderAt N (polePt m) = (divCount p m : ℕ∞) := by
    rw [hNi.2]
    simp_rw [analyticOrderAt_sinh_div (hp _) m]
    rw [Finset.sum_boole]
    rfl
  have hpt : polePt m ≠ 0 := by
    unfold polePt
    exact mul_ne_zero (mul_ne_zero (Int.cast_ne_zero.mpr hm)
      (ofReal_ne_zero.mpr Real.pi_ne_zero)) I_ne_zero
  have hsinh1 : analyticOrderAt sinh (polePt m) = 1 := by
    have := analyticOrderAt_sinh_div (p := 1) one_ne_zero m
    simp only [Nat.cast_one, div_one, one_dvd, if_true] at this
    exact this
  have hDa : AnalyticAt ℂ D (polePt m) := analyticAt_id.mul (hsinh.pow _)
  have hDo : analyticOrderAt D (polePt m) = ((n - 2 : ℕ) : ℕ∞) := by
    have e : D = id * sinh ^ (n - 2) := by funext z; simp [D]
    have hid : analyticOrderAt (id : ℂ → ℂ) (polePt m) = 0 :=
      analyticOrderAt_eq_zero.mpr (Or.inr hpt)
    rw [e, analyticOrderAt_mul analyticAt_id (hsinh.pow _), analyticOrderAt_pow hsinh,
      hsinh1, hid]
    simp
  have hfun : borelCore p = N * D⁻¹ := by
    funext z; simp [borelCore, N, D, div_eq_mul_inv]
  rw [hfun, meromorphicOrderAt_mul hNi.1.meromorphicAt hDa.meromorphicAt.inv,
    meromorphicOrderAt_inv, hNi.1.meromorphicOrderAt_eq, hDa.meromorphicOrderAt_eq, hNo, hDo]
  simp only [ENat.map_coe, WithTop.coe_natCast]
  rw [sub_eq_add_neg, WithTop.coe_add, WithTop.LinearOrderedAddCommGroup.coe_neg]
  norm_cast

end Poles
end QOU.Mass.AndersenMistegard

import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# Extensivity over the levels of a slot: what follows and what is chosen

`R` is any commutative ring; for the slot it is the quadratic extension `k[x]/(x² − δx + 1)`,
`q⁻¹ = δ − q`, because the level weights `w_m = q⁻¹ (q⁻²)^m` are not fixed by the deck involution.

* `level_weight`, `odd_weight`: the weights `w_m` occur in the vacuum algebra. With `x` inverted, the
  elements `(x⁻¹y)^m x⁻¹` of degree `-1` have the weights `w_m`; so do the odd powers of `y`.
* `additive_iff_sum`: additivity on disjoint sets of levels is the same as being the sum of an
  arbitrary function of the single levels.
* `whole_slot_is_level_sum`: every cost of the whole slot without constant term is a level sum of
  exactly one single-level function. Additivity over levels alone does not restrict it.
* `addCost_mul`, `sqCost_defect`, `sqCost_not_additive`: an additive cost `L` and the cost `L + L²`,
  which has the same invariances and the same first-order term and is not additive.
* `identity_not_pairAdditive`: a cost that is one power series in the joint factor and is not additive.
-/

namespace QOU.PreTranscription.T2SlotLevelExtensivity

open PowerSeries Finset

variable {R : Type*} [CommRing R]

/-! ## The levels in the vacuum algebra -/

section Levels
variable {A : Type*} [Ring A] [Algebra R A]

/-- If the torus acts by `x ↦ q x`, `y ↦ q⁻¹ y` and `x` is inverted, then the degree `-1` element
`(x⁻¹ y)^m x⁻¹` has weight `q⁻¹ (q⁻²)^m`. -/
theorem level_weight (q qi : R) (hq : q * qi = 1) (θ : A →ₐ[R] A) (x xi y : A)
    (h1 : x * xi = 1) (h2 : xi * x = 1) (hx : θ x = q • x) (hy : θ y = qi • y) (m : ℕ) :
    θ ((xi * y) ^ m * xi) = (qi * (qi ^ 2) ^ m) • ((xi * y) ^ m * xi) := by
  have e : q • (x * θ xi) = 1 := by
    have := congrArg θ h1
    rwa [map_mul, map_one, hx, smul_mul_assoc] at this
  have hxi : θ xi = qi • xi := by
    calc θ xi = (qi * q) • (xi * x * θ xi) := by rw [h2, mul_comm qi, hq, one_smul, one_mul]
      _ = qi • (xi * (q • (x * θ xi))) := by rw [mul_smul, mul_smul_comm, mul_assoc]
      _ = qi • xi := by rw [e, mul_one]
  have hz : θ (xi * y) = (qi ^ 2) • (xi * y) := by
    rw [map_mul, hxi, hy, smul_mul_smul_comm, pow_two]
  rw [map_mul, map_pow, hz, hxi, smul_pow, smul_mul_smul_comm, mul_comm]

/-- The odd powers of `y` have the same weights, with no inversion. -/
theorem odd_weight (qi : R) (θ : A →ₐ[R] A) (y : A) (hy : θ y = qi • y) (m : ℕ) :
    θ (y ^ (2 * m + 1)) = (qi * (qi ^ 2) ^ m) • y ^ (2 * m + 1) := by
  rw [map_pow, hy, smul_pow, pow_succ, pow_mul, mul_comm]

end Levels

/-! ## Additivity over sets of levels -/

/-- A cost of finite sets of levels is additive on disjoint unions exactly when it is the sum of its
values on single levels. The values on single levels are arbitrary. -/
theorem additive_iff_sum {ι B : Type*} [DecidableEq ι] [AddCommGroup B] (c : Finset ι → B) :
    (∀ s t, Disjoint s t → c (s ∪ t) = c s + c t) ↔ ∃ f : ι → B, ∀ s, c s = ∑ m ∈ s, f m := by
  constructor
  · intro h
    have h0 : c ∅ = 0 := by simpa using h ∅ ∅ (disjoint_empty_left _)
    refine ⟨fun m => c {m}, fun s => ?_⟩
    induction s using Finset.induction_on with
    | empty => simpa using h0
    | insert a s ha ih =>
      rw [sum_insert ha, ← ih, ← h _ _ (disjoint_singleton_left.mpr ha), insert_eq]
  · rintro ⟨f, hf⟩ s t hst
    rw [hf, hf, hf, sum_union hst]

/-- **Every whole-slot cost is a level sum.** Let the levels be `w r^m`, `w` a unit, and let `C` be a
power series in the fugacity. There is exactly one `ℓ` with `ℓ(w X) = C(X) − C(r X)`, and then
`∑_{m<M} ℓ(w r^m X) = C(X) − C(r^M X)` for every `M`. -/
theorem whole_slot_is_level_sum (w wi r : R) (hw : w * wi = 1) (C : R⟦X⟧) :
    ∃! l : R⟦X⟧, rescale w l = C - rescale r C ∧
      ∀ M, ∑ m ∈ range M, rescale (w * r ^ m) l = C - rescale (r ^ M) C := by
  have key : ∀ l : R⟦X⟧, rescale w l = C - rescale r C →
      ∀ M, ∑ m ∈ range M, rescale (w * r ^ m) l = C - rescale (r ^ M) C := by
    intro l hl M
    induction M with
    | zero => ext n; simp
    | succ M ih =>
      rw [sum_range_succ, ih]
      ext n
      have := congrArg (coeff n) hl
      simp only [map_sub, map_add, coeff_rescale] at this ⊢
      have hp : (r ^ (M + 1)) ^ n = (r ^ M) ^ n * r ^ n := by rw [pow_succ, mul_pow]
      rw [hp, mul_pow]
      linear_combination (r ^ M) ^ n * this
  have hl : rescale w (rescale wi (C - rescale r C)) = C - rescale r C := by
    ext n
    rw [coeff_rescale, coeff_rescale, ← mul_assoc, ← mul_pow, hw, one_pow, one_mul]
  refine ⟨_, ⟨hl, key _ hl⟩, ?_⟩
  rintro l ⟨h, -⟩
  ext n
  have := congrArg (coeff n) h
  rw [coeff_rescale] at this
  rw [coeff_rescale, ← this, ← mul_assoc, ← mul_pow, mul_comm wi, hw, one_pow, one_mul]

/-! ## Costs that are one power series in the joint factor -/

/-- The composite `F(p)` for a series `p` without constant term. The coefficient of `X^n` is the finite
sum over `d ≤ n`, since `p^d` starts in degree `d`. -/
noncomputable def comp (p F : R⟦X⟧) : R⟦X⟧ :=
  mk fun n => ∑ d ∈ range (n + 1), coeff d F * coeff n (p ^ d)

theorem coeff_comp (p F : R⟦X⟧) (n : ℕ) :
    coeff n (comp p F) = ∑ d ∈ range (n + 1), coeff d F * coeff n (p ^ d) := coeff_mk _ _

/-- The joint factor of two levels, minus one: `(1 + aX)(1 + bX) − 1`. -/
noncomputable def pairArg (a b : R) : R⟦X⟧ := X * (C (a + b) + C (a * b) * X)

theorem pairArg_eq (a b : R) : pairArg a b = (1 + C a * X) * (1 + C b * X) - 1 := by
  simp only [pairArg, map_add, map_mul]; ring

/-- `F` is additive on the two levels `a`, `b`. -/
def PairAdditive (F : R⟦X⟧) (a b : R) : Prop :=
  comp (pairArg a b) F = rescale a F + rescale b F

/-! ## Two costs with the same axioms, one additive and one not -/

/-- The Euler operator `X d/dX`. -/
noncomputable def euler (f : R⟦X⟧) : R⟦X⟧ := mk fun n => (n : R) * coeff n f

theorem euler_mul (f g : R⟦X⟧) : euler (f * g) = euler f * g + f * euler g := by
  ext n
  rw [euler, coeff_mk, map_add, coeff_mul, coeff_mul, coeff_mul, mul_sum, ← sum_add_distrib]
  refine sum_congr rfl fun p hp => ?_
  rw [euler, euler, coeff_mk, coeff_mk, ← mem_antidiagonal.mp hp, Nat.cast_add]
  ring

theorem euler_level (a : R) : euler (1 + C a * X) = C a * X := by
  ext n
  rw [euler, coeff_mk, map_add, coeff_C_mul, coeff_X, coeff_one]
  rcases n with _ | _ | n <;> simp

/-- The logarithmic derivative `X u' / u` of a joint factor (the number operator). -/
noncomputable def numCost (u : R⟦X⟧ˣ) : R⟦X⟧ :=
  euler (u : R⟦X⟧) * ((u⁻¹ : R⟦X⟧ˣ) : R⟦X⟧)

/-- It is additive on products of joint factors, over every commutative ring. -/
theorem numCost_mul (u v : R⟦X⟧ˣ) : numCost (u * v) = numCost u + numCost v := by
  have hu : (u : R⟦X⟧) * ((u⁻¹ : R⟦X⟧ˣ) : R⟦X⟧) = 1 := u.mul_inv
  have hv : (v : R⟦X⟧) * ((v⁻¹ : R⟦X⟧ˣ) : R⟦X⟧) = 1 := v.mul_inv
  simp only [numCost, mul_inv, Units.val_mul, euler_mul]
  linear_combination (euler (v : R⟦X⟧) * ((v⁻¹ : R⟦X⟧ˣ) : R⟦X⟧)) * hu +
    (euler (u : R⟦X⟧) * ((u⁻¹ : R⟦X⟧ˣ) : R⟦X⟧)) * hv

/-- The additive cost scaled by `h` (in the paper `h = q − q⁻¹`). -/
noncomputable def addCost (h : R) (u : R⟦X⟧ˣ) : R⟦X⟧ := C h * numCost u

/-- The cost `L + L²` of the same joint factor, `L = addCost h`. -/
noncomputable def sqCost (h : R) (u : R⟦X⟧ˣ) : R⟦X⟧ := addCost h u + addCost h u ^ 2

theorem addCost_mul (h : R) (u v : R⟦X⟧ˣ) : addCost h (u * v) = addCost h u + addCost h v := by
  rw [addCost, numCost_mul, mul_add]; rfl

/-- Both costs vanish on the empty slot. -/
theorem cost_one (h : R) : addCost h (1 : R⟦X⟧ˣ) = 0 ∧ sqCost h (1 : R⟦X⟧ˣ) = 0 := by
  have h1 : addCost h (1 : R⟦X⟧ˣ) = 0 := by
    have := addCost_mul h (1 : R⟦X⟧ˣ) 1
    rw [mul_one] at this
    linear_combination -this
  exact ⟨h1, by rw [sqCost, h1]; ring⟩

/-- Both have the same first-order term in the fugacity. -/
theorem sqCost_first_order (h : R) (u : R⟦X⟧ˣ) :
    coeff 1 (sqCost h u) = coeff 1 (addCost h u) := by
  have h0 : coeff 0 (addCost h u) = 0 := by
    rw [addCost, coeff_C_mul, numCost, coeff_mul]; simp [euler]
  rw [sqCost, map_add, pow_two, coeff_mul, Finset.Nat.sum_antidiagonal_succ]
  simp only [coeff_zero_eq_constantCoeff_apply] at h0
  simp [h0]

/-- Any ring endomorphism of the values that fixes the additive cost (the bar involution on the
whole slot) fixes the other one. -/
theorem sqCost_fixed (h : R) (σ : R⟦X⟧ →+* R⟦X⟧) (u : R⟦X⟧ˣ) (hu : σ (addCost h u) = addCost h u) :
    σ (sqCost h u) = sqCost h u := by
  rw [sqCost, map_add, map_pow, hu]

/-- The defect of additivity is `2 L(u) L(v)`. -/
theorem sqCost_defect (h : R) (u v : R⟦X⟧ˣ) :
    sqCost h (u * v) = sqCost h u + sqCost h v + 2 * (addCost h u * addCost h v) := by
  simp only [sqCost, addCost_mul]; ring

/-- `L(1 + aX)·(1 + aX) = h a X`. -/
theorem addCost_level (h a : R) (u : R⟦X⟧ˣ) (hu : (u : R⟦X⟧) = 1 + C a * X) :
    addCost h u * (u : R⟦X⟧) = C h * (C a * X) := by
  have hi : ((u⁻¹ : R⟦X⟧ˣ) : R⟦X⟧) * (u : R⟦X⟧) = 1 := u.inv_mul
  have he : euler (u : R⟦X⟧) = C a * X := by rw [hu, euler_level]
  rw [addCost, numCost, he]
  linear_combination (C h * (C a * X)) * hi

/-- **Independence.** For two levels `a`, `b` with `2h²ab ≠ 0`, `L + L²` is not additive. -/
theorem sqCost_not_additive (h a b : R) (hab : 2 * (h * a) * (h * b) ≠ 0) (u v : R⟦X⟧ˣ)
    (hu : (u : R⟦X⟧) = 1 + C a * X) (hv : (v : R⟦X⟧) = 1 + C b * X) :
    sqCost h (u * v) ≠ sqCost h u + sqCost h v := by
  intro e
  rw [sqCost_defect] at e
  have h0 : 2 * (addCost h u * addCost h v) = 0 := by linear_combination e
  have h2 : (C (2 : R) : R⟦X⟧) = 2 := map_ofNat C 2
  have key : C (2 * (h * a) * (h * b)) * X ^ 2 = (0 : R⟦X⟧) := by
    simp only [map_mul, h2]
    linear_combination ((u : R⟦X⟧) * (v : R⟦X⟧)) * h0
      - 2 * (addCost h v * (v : R⟦X⟧)) * addCost_level h a u hu
      - 2 * (C h * (C a * X)) * addCost_level h b v hv
  apply hab
  have := congrArg (coeff 2) key
  simpa only [coeff_C_mul, coeff_X_pow_self, mul_one, map_zero] using this

/-- The joint factor minus one, `F(t) = t`, is one power series in the joint factor with first
coefficient `1`; it is not additive on two levels with `ab ≠ 0`. -/
theorem identity_not_pairAdditive (a b : R) (hab : a * b ≠ 0) :
    ¬ PairAdditive (X : R⟦X⟧) a b := by
  intro h
  have h2 := congrArg (coeff 2) h
  have e : coeff 2 (pairArg a b) = a * b := by
    rw [pairArg, coeff_succ_X_mul, map_add, coeff_C_mul, coeff_C, coeff_X]
    simp
  rw [coeff_comp, map_add, coeff_rescale, coeff_rescale, sum_eq_single 1, pow_one, e,
    coeff_one_X, coeff_X, if_neg (by norm_num)] at h2
  · exact hab (by linear_combination h2)
  · intro d _ hd
    rw [coeff_X, if_neg hd, zero_mul]
  · intro h1
    exact absurd (mem_range.mpr (by norm_num)) h1

end QOU.PreTranscription.T2SlotLevelExtensivity


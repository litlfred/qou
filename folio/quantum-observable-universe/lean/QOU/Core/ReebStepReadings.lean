import QOU.Core.ReebWeightGrading
import Mathlib.Tactic.Linarith
import QOU.MathlibExt.Antipode
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Core.ReebStepReadings

Two readings of the Reeb step sit in the corpus: the Reeb circle as a loop with steps of
finite order, and the Reeb step as the thermal step. Since 2026-12-28 the loop is read as the shadow of
time (the twist) after transcription and no longer as an electromagnetic circle; the declaration names
keep the word `charge`, which here means the weight. On the grading form of `def:categorical-reeb-derivation`
(`QOU.Core.ReebWeightGrading`) both are a step `φ_u` (multiply weight `n` by `uⁿ`). They differ in
the unit `u` and, in the two definitions, in the grading: half the sum of the left and right torus
weights for the thermal step, the right torus weight alone for a loop step.

This file proves the following about that choice, and names the two readings as `chargeStep`
(`def:reeb-time-loop`) and `thermalStep` (`def:reeb-thermal-circle`). None uses a numerical
value of `q`.

* `step_comm`: any two steps commute, so both readings can live on one algebra.
* `zpow_eq_one_of_step_periodic`: a step that returns a nonzero weight-`n` element to itself
  after `Ω` applications has `(u ^ Ω) ^ n = 1`. Periodicity on an element of nonzero weight forces `u`
  to have finite order there.
* `step_not_periodic_of_one_lt`, `step_not_periodic_of_lt_one`: over an ordered field, a step
  with `1 < u`, or `0 < u < 1`, is never periodic on a nonzero element of nonzero weight.
* `chargeStep_periodic`, `thermalStep_not_periodic`, `thermalStep_chargeStep_comm`: the loop
  step of finite order is periodic, the thermal step `φ_{q⁻²}` (`1 < q`) is not, and they commute.
* `thermalStep_chargeStep_comm_of_preserves`: they also commute when they belong to two gradings and
  the thermal step preserves each weight.

So on a nonzero weight the periodic reading and the `u = q > 1` reading are different steps, even
within one grading. The theorems below take one grading unless they name two.

Ref: [leitner2026] `def:categorical-reeb-derivation`, `rem:reeb-u1-five-roles`.
-/

set_option autoImplicit false

namespace QOU.Core.ReebStepReadings

open QOU.Core.ReebWeightGrading

section Generic

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
variable (𝒜 : ℤ → Submodule R A) [GradedAlgebra 𝒜]

/-- Iterating a step `k` times is the step for `u ^ k`. -/
theorem step_iterate (u : Rˣ) (k : ℕ) (a : A) :
    (⇑(step 𝒜 u))^[k] a = step 𝒜 (u ^ k) a := by
  induction k with
  | zero => simp [step_one_unit]
  | succ k ih => rw [Function.iterate_succ_apply', ih, step_comp, ← pow_succ']

/-- Any two Reeb steps commute. -/
theorem step_comm (u v : Rˣ) (a : A) :
    step 𝒜 u (step 𝒜 v a) = step 𝒜 v (step 𝒜 u a) := by
  rw [step_comp, step_comp, mul_comm]

/-- **Periodicity forces finite order on the charge.** If `Ω` applications of `φ_u` fix a
nonzero element of weight `n`, then `(u ^ Ω) ^ n = 1`. -/
theorem zpow_eq_one_of_step_periodic [NoZeroSMulDivisors R A] (u : Rˣ) {n : ℤ} {a : A}
    (ha : a ∈ 𝒜 n) (ha0 : a ≠ 0) {Ω : ℕ} (hper : (⇑(step 𝒜 u))^[Ω] a = a) :
    ((((u ^ Ω) ^ n : Rˣ)) : R) = 1 := by
  rw [step_iterate, step_apply, stepMap_of_mem 𝒜 _ ha] at hper
  have h : (((((u ^ Ω) ^ n : Rˣ)) : R) - 1) • a = 0 := by
    rw [sub_smul, one_smul, hper, sub_self]
  rcases NoZeroSMulDivisors.eq_zero_or_eq_zero_of_smul_eq_zero h with h | h
  · exact sub_eq_zero.mp h
  · exact absurd h ha0

/-- The **loop step** for a unit `ζ`: the Reeb step at `ζ`. On the time loop
(`def:reeb-time-loop`) `ζ` has finite order. -/
def chargeStep (ζ : Rˣ) : A →ₐ[R] A := step 𝒜 ζ

/-- A loop step of order `Ω` returns every element after `Ω` applications. -/
theorem chargeStep_periodic (ζ : Rˣ) {Ω : ℕ} (hζ : ζ ^ Ω = 1) (a : A) :
    (⇑(chargeStep 𝒜 ζ))^[Ω] a = a :=
  step_iterate_eq_id 𝒜 ζ hζ a

/-- The **thermal step** for a unit `q`: the Reeb step at `q⁻²`, which on `O_q(SU(2))` is the
modular automorphism of the Haar state (`def:reeb-thermal-circle`). -/
def thermalStep (q : Rˣ) : A →ₐ[R] A := step 𝒜 (q ^ 2)⁻¹

theorem thermalStep_of_mem (q : Rˣ) {n : ℤ} {a : A} (ha : a ∈ 𝒜 n) :
    thermalStep 𝒜 q a = ((((q ^ 2)⁻¹ ^ n : Rˣ)) : R) • a := by
  rw [thermalStep, step_apply, stepMap_of_mem 𝒜 _ ha]

/-- Thermal and loop steps commute. -/
theorem thermalStep_chargeStep_comm (q ζ : Rˣ) (a : A) :
    thermalStep 𝒜 q (chargeStep 𝒜 ζ a) = chargeStep 𝒜 ζ (thermalStep 𝒜 q a) :=
  step_comm 𝒜 _ _ a

/-- The thermal step of one grading commutes with the loop steps of another, if it preserves each
weight. The two gradings of `def:reeb-thermal-circle` and `def:reeb-time-loop` are of this kind,
since the left and right torus actions commute. -/
theorem thermalStep_chargeStep_comm_of_preserves (ℬ : ℤ → Submodule R A) [GradedAlgebra ℬ]
    (q ζ : Rˣ) (h : ∀ (n : ℤ) (a : A), a ∈ ℬ n → thermalStep 𝒜 q a ∈ ℬ n) (a : A) :
    thermalStep 𝒜 q (chargeStep ℬ ζ a) = chargeStep ℬ ζ (thermalStep 𝒜 q a) := by
  induction a using DirectSum.Decomposition.inductionOn ℬ with
  | zero => simp
  | @homogeneous n x =>
    simp only [chargeStep]
    rw [step_apply, stepMap_of_mem ℬ _ x.2, map_smul, step_apply,
      stepMap_of_mem ℬ _ (h n x x.2)]
  | add x y hx hy => rw [map_add, map_add, map_add, map_add, hx, hy]

/-! ### Thermal (Wick) step: weight `−1`, iterates, and the chart coordinate

Used by `QOU.Observations.CoulombReebReturn`.  In the first four theorems `𝒜` is the grading that
defines the thermal step, which on `O_q(SU(2))` is the thermal weight `(ℓ + r)/2`; in the last one
it is the left torus weight `ℓ`.  The thermal step multiplies weight `−1` by
`q²`; a bar image `ā = q² a` of such an element is its thermal step; the thermal step iterated
`j` times is the step at `q^{-2j}` and undoes the step up at `q²`; and the chart coordinate
`Z = y x⁻¹` (left weight `−2`, right weight `0`, so thermal weight `−1`) is moved by `q²` by the step
at `q⁻¹` per unit of left weight, which on right weight `0` is the thermal step. -/

/-- The thermal step multiplies thermal weight `−1` by `q²`. -/
theorem thermalStep_weight_neg_one {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (𝒜 : ℤ → Submodule R A) [GradedAlgebra 𝒜] (qU : Rˣ) {a : A} (ha : a ∈ 𝒜 (-1)) :
    thermalStep 𝒜 qU a = ((qU : R) ^ 2) • a := by
  rw [thermalStep_of_mem 𝒜 qU ha]
  congr 1
  simp [zpow_neg, zpow_one, inv_inv]

/-- **The Wick return is one thermal step of the Reeb return.**  If an element `a` of
thermal weight `−1` has bar image `ā = q² a` (as `α` has, `alpha_bar_eq`), then `ā = σ_q a`. -/
theorem wick_return_eq_thermal {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (𝒜 : ℤ → Submodule R A) [GradedAlgebra 𝒜] (qU : Rˣ) {a abar : A} (ha : a ∈ 𝒜 (-1))
    (hbar : abar = ((qU : R) ^ 2) • a) : abar = thermalStep 𝒜 qU a := by
  rw [thermalStep_weight_neg_one 𝒜 qU ha, hbar]

theorem thermalStep_iterate {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (𝒜 : ℤ → Submodule R A) [GradedAlgebra 𝒜] (qU : Rˣ) (j : ℕ) (a : A) :
    (⇑(thermalStep 𝒜 qU))^[j] a = step 𝒜 ((qU ^ 2)⁻¹ ^ j) a :=
  step_iterate 𝒜 _ j a

theorem thermalStep_up_cancel {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (𝒜 : ℤ → Submodule R A) [GradedAlgebra 𝒜] (qU : Rˣ) (a : A) :
    thermalStep 𝒜 qU (step 𝒜 (qU ^ 2) a) = a := by
  rw [thermalStep, step_comp, inv_mul_cancel,
    step_one_unit]

theorem chart_coordinate_thermal {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (𝒜 : ℤ → Submodule R A) [GradedAlgebra 𝒜] (qU : Rˣ) {y xinv : A}
    (hy : y ∈ 𝒜 (-1)) (hx : xinv ∈ 𝒜 (-1)) :
    step 𝒜 qU⁻¹ (y * xinv) = ((qU : R) ^ 2) • (y * xinv) := by
  have hZ : y * xinv ∈ 𝒜 (-2) := by
    have := SetLike.GradedMul.mul_mem hy hx
    simpa using this
  rw [step_apply, stepMap_of_mem 𝒜 _ hZ]
  congr 1

/-! ### The antipode: weight reversal and the antipode squared

Used by `QOU.Observations.CoulombAntipodeCharge`.  A weight-reversing map sends a unit charge to
weight `−1`, where the thermal step is multiplication by `q²`; a map acting on weight `n` by
`u ^ n`, as the antipode squared of `O_q(SU(2))` does, is the Reeb step `φ_u`. -/

/-- The antipode image of a unit charge has weight `−1`, the thermal step multiplies it by `q²`,
and a bar image `q² · S e` of it is its thermal step. -/
theorem antipode_charge_neg_one (S : A → A) (hS : ∀ (n : ℤ) (a : A), a ∈ 𝒜 n → S a ∈ 𝒜 (-n))
    (qU : Rˣ) {e : A} (he : e ∈ 𝒜 1) :
    S e ∈ 𝒜 (-1) ∧ thermalStep 𝒜 qU (S e) = ((qU : R) ^ 2) • S e ∧
      ∀ ebar : A, ebar = ((qU : R) ^ 2) • S e → ebar = thermalStep 𝒜 qU (S e) := by
  have hSe : S e ∈ 𝒜 (-1) := hS 1 e he
  exact ⟨hSe, thermalStep_weight_neg_one 𝒜 qU hSe,
    fun ebar h => wick_return_eq_thermal 𝒜 qU hSe h⟩

/-- If a linear map acts on each weight `n` by `u ^ n`, it is the Reeb step `φ_u`. -/
theorem antipode_sq_eq_step (S2 : A →ₗ[R] A) (u : Rˣ)
    (hS2 : ∀ (n : ℤ) (a : A), a ∈ 𝒜 n → S2 a = ((u ^ n : Rˣ) : R) • a) (a : A) :
    S2 a = step 𝒜 u a := by
  induction a using DirectSum.Decomposition.inductionOn 𝒜 with
  | zero => simp
  | homogeneous x =>
    rw [hS2 _ _ x.2, step_apply, stepMap_of_mem 𝒜 _ x.2]
  | add x y hx hy => rw [map_add, map_add, hx, hy]

/-- With `u = q⁻²`, the antipode squared is the thermal step. -/
theorem antipode_sq_eq_thermal (S2 : A →ₗ[R] A) (qU : Rˣ)
    (hS2 : ∀ (n : ℤ) (a : A), a ∈ 𝒜 n → S2 a = ((((qU ^ 2)⁻¹) ^ n : Rˣ) : R) • a) (a : A) :
    S2 a = thermalStep 𝒜 qU a :=
  antipode_sq_eq_step 𝒜 S2 _ hS2 a

end Generic

section Ordered

variable {R A : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [Ring A]
  [Algebra R A]
variable (𝒜 : ℤ → Submodule R A) [GradedAlgebra 𝒜]

/-- A unit above one has no nonzero integer power equal to one. -/
theorem zpow_ne_one_of_one_lt {x : Rˣ} (hx : 1 < (x : R)) {k : ℤ} (hk : k ≠ 0) : x ^ k ≠ 1 := by
  have hnat : ∀ m : ℕ, m ≠ 0 → x ^ m ≠ 1 := fun m hm h1 => by
    have h := one_lt_pow₀ hx hm
    rw [← Units.val_pow_eq_pow_val, h1, Units.val_one] at h
    exact lt_irrefl _ h
  intro h1
  rcases Int.eq_nat_or_neg k with ⟨m, rfl | rfl⟩
  · exact hnat m (by exact_mod_cast hk) (by simpa only [zpow_natCast] using h1)
  · refine hnat m (by intro hm; exact hk (by simp [hm])) ?_
    rw [zpow_neg, zpow_natCast, inv_eq_one] at h1
    exact h1

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem val_zpow_eq_one_of_step_periodic [NoZeroSMulDivisors R A] (u : Rˣ) {n : ℤ} {a : A}
    (ha : a ∈ 𝒜 n) (ha0 : a ≠ 0) {Ω : ℕ} (hper : (⇑(step 𝒜 u))^[Ω] a = a) :
    u ^ ((Ω : ℤ) * n) = 1 := by
  have h := zpow_eq_one_of_step_periodic 𝒜 u ha ha0 hper
  rw [zpow_mul, zpow_natCast]
  exact Units.val_eq_one.mp h

/-- **A dilation step is never periodic on a charged sector.** Over a strictly ordered
commutative ring, if `1 < u`, the weight `n` is nonzero and `Ω ≠ 0`, then `Ω` applications of
`φ_u` move every nonzero element of weight `n`. -/
theorem step_not_periodic_of_one_lt [NoZeroSMulDivisors R A] (u : Rˣ) (hu : 1 < (u : R))
    {n : ℤ} (hn : n ≠ 0) {a : A} (ha : a ∈ 𝒜 n) (ha0 : a ≠ 0) {Ω : ℕ} (hΩ : Ω ≠ 0) :
    (⇑(step 𝒜 u))^[Ω] a ≠ a := fun hper =>
  zpow_ne_one_of_one_lt hu (mul_ne_zero (by exact_mod_cast hΩ) hn)
    (val_zpow_eq_one_of_step_periodic 𝒜 u ha ha0 hper)

/-- The inverse of a unit in `(0, 1)` is above one. -/
theorem one_lt_val_inv {u : Rˣ} (hu0 : 0 < (u : R)) (hu : (u : R) < 1) :
    1 < ((u⁻¹ : Rˣ) : R) := by
  have hm : (u : R) * ((u⁻¹ : Rˣ) : R) = 1 := Units.mul_inv u
  have hv0 : 0 < ((u⁻¹ : Rˣ) : R) := by
    by_contra h
    push_neg at h
    have : (u : R) * ((u⁻¹ : Rˣ) : R) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hu0.le h
    linarith
  by_contra h
  push_neg at h
  have : (u : R) * ((u⁻¹ : Rˣ) : R) < 1 := by nlinarith
  linarith

/-- The same for a contracting step, `0 < u < 1`. -/
theorem step_not_periodic_of_lt_one [NoZeroSMulDivisors R A] (u : Rˣ) (hu0 : 0 < (u : R))
    (hu : (u : R) < 1) {n : ℤ} (hn : n ≠ 0) {a : A} (ha : a ∈ 𝒜 n) (ha0 : a ≠ 0) {Ω : ℕ}
    (hΩ : Ω ≠ 0) : (⇑(step 𝒜 u))^[Ω] a ≠ a := fun hper => by
  have h1 := val_zpow_eq_one_of_step_periodic 𝒜 u ha ha0 hper
  have hk : (Ω : ℤ) * n ≠ 0 := mul_ne_zero (by exact_mod_cast hΩ) hn
  apply zpow_ne_one_of_one_lt (one_lt_val_inv hu0 hu) hk
  rw [inv_zpow, h1, inv_one]

/-- **The thermal step is never periodic on a charged sector** when `1 < q`: the thermal
circle and the time loop are different steps. -/
theorem thermalStep_not_periodic [NoZeroSMulDivisors R A] (q : Rˣ) (hq : 1 < (q : R))
    {n : ℤ} (hn : n ≠ 0) {a : A} (ha : a ∈ 𝒜 n) (ha0 : a ≠ 0) {Ω : ℕ} (hΩ : Ω ≠ 0) :
    (⇑(thermalStep 𝒜 q))^[Ω] a ≠ a := by
  have hq2 : 1 < ((q ^ 2 : Rˣ) : R) := by
    rw [Units.val_pow_eq_pow_val]; exact one_lt_pow₀ hq two_ne_zero
  have hq20 : 0 < ((q ^ 2 : Rˣ) : R) := lt_trans zero_lt_one hq2
  have hm : ((q ^ 2 : Rˣ) : R) * (((q ^ 2)⁻¹ : Rˣ) : R) = 1 := Units.mul_inv _
  have hi0 : 0 < (((q ^ 2)⁻¹ : Rˣ) : R) := by
    by_contra h
    push_neg at h
    have : ((q ^ 2 : Rˣ) : R) * (((q ^ 2)⁻¹ : Rˣ) : R) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos hq20.le h
    linarith
  apply step_not_periodic_of_lt_one 𝒜 _ hi0 ?_ hn ha ha0 hΩ
  by_contra h
  push_neg at h
  have : ((q ^ 2 : Rˣ) : R) * 1 < ((q ^ 2 : Rˣ) : R) * (((q ^ 2)⁻¹ : Rˣ) : R) := by nlinarith
  linarith


/-! ### Torus weights from the Cartan action and from Frobenius duality

The Cartan element acts as the Reeb step `φ_q`.  `weight_eq_of_cartan_eigen`: a nonzero
homogeneous element is moved by `φ_q` by `q^{m'}` only at its own weight `m = m'`, so the weight is
read off the Cartan eigenvalue (`q > 1`).  `frobenius_pairing_weights`: an `R`-bilinear pairing
`ε` invariant under `φ_u` (the Frobenius form is a torus invariant) that is a non-zero-divisor on
elements of weights `m` and `n` forces `m + n = 0` when `u > 1`.  So the dual of a weight-`m` element
under the Frobenius pairing has weight `−m`: the negative weight of the antipode image. -/

theorem weight_eq_of_cartan_eigen [NoZeroSMulDivisors R A] (qU : Rˣ) (hq : 1 < (qU : R))
    {m m' : ℤ} {x : A} (hx : x ∈ 𝒜 m) (hx0 : x ≠ 0)
    (hK : step 𝒜 qU x = (((qU ^ m' : Rˣ)) : R) • x) : m = m' := by
  rw [step_apply, stepMap_of_mem 𝒜 _ hx] at hK
  have h : ((((qU ^ m : Rˣ)) : R) - (((qU ^ m' : Rˣ)) : R)) • x = 0 := by
    rw [sub_smul, hK, sub_self]
  rcases eq_zero_or_eq_zero_of_smul_eq_zero h with h | h
  · have hu : qU ^ m = qU ^ m' := Units.ext (sub_eq_zero.mp h)
    by_contra hne
    have hk : m - m' ≠ 0 := sub_ne_zero.mpr hne
    apply zpow_ne_one_of_one_lt hq hk
    rw [zpow_sub, hu, mul_inv_cancel]
  · exact absurd h hx0

theorem frobenius_pairing_weights (ε : A →ₗ[R] A →ₗ[R] R) (u : Rˣ) (hu : 1 < (u : R))
    (hinv : ∀ x y : A, ε (step 𝒜 u x) (step 𝒜 u y) = ε x y)
    {m n : ℤ} {x y : A} (hx : x ∈ 𝒜 m) (hy : y ∈ 𝒜 n)
    (hreg : ∀ r : R, r * ε x y = 0 → r = 0) : m + n = 0 := by
  have h := hinv x y
  rw [step_apply, stepMap_of_mem 𝒜 _ hx, step_apply, stepMap_of_mem 𝒜 _ hy] at h
  simp only [map_smul, LinearMap.smul_apply, smul_eq_mul] at h
  have h2 : ((((u ^ m : Rˣ)) : R) * (((u ^ n : Rˣ)) : R) - 1) * ε x y = 0 := by
    linear_combination h
  have h3 : u ^ (m + n) = 1 := by
    apply Units.ext
    rw [zpow_add, Units.val_mul, Units.val_one]
    exact sub_eq_zero.mp (hreg _ h2)
  by_contra hne
  exact zpow_ne_one_of_one_lt hu hne h3


/-! ### Schur–Weyl: the commutant of the torus preserves weights

The Hecke (braiding) action on tensor powers commutes with the torus; that is the Schur–Weyl
side.  `decompose_weightMap`: a weight map scales the `k`-th component by `w k`.
`commutant_preserves_weight`: a linear map commuting with the Cartan step `φ_q`, `q > 1`, sends
weight `m` into weight `m`. -/

theorem decompose_weightMap (w : ℤ → R) (y : A) (k : ℤ) :
    (DirectSum.decompose 𝒜 (weightMap 𝒜 w y) k : A) = w k • (DirectSum.decompose 𝒜 y k : A) := by
  induction y using DirectSum.Decomposition.inductionOn 𝒜 with
  | zero => simp
  | @homogeneous j x =>
    rw [weightMap_of_mem 𝒜 w x.2, DirectSum.decompose_smul, DirectSum.decompose_coe]
    by_cases hjk : j = k
    · subst hjk
      simp [DirectSum.smul_apply, DirectSum.of_eq_same]
    · simp [DirectSum.smul_apply, DirectSum.of_apply, hjk]
  | add x y hx hy =>
    rw [map_add, DirectSum.decompose_add, DirectSum.add_apply, Submodule.coe_add, hx,
      DirectSum.decompose_add, DirectSum.add_apply, Submodule.coe_add, hy, smul_add]

theorem commutant_preserves_weight [NoZeroSMulDivisors R A] (qU : Rˣ) (hq : 1 < (qU : R))
    (T : A →ₗ[R] A) (hT : ∀ a, T (step 𝒜 qU a) = step 𝒜 qU (T a)) {m : ℤ} {x : A}
    (hx : x ∈ 𝒜 m) : T x ∈ 𝒜 m := by
  set y := T x
  have hy : stepMap 𝒜 qU y = (((qU ^ m : Rˣ)) : R) • y := by
    rw [← step_apply, ← hT, step_apply, stepMap_of_mem 𝒜 _ hx, map_smul]
  have hcomp : ∀ k, k ≠ m → (DirectSum.decompose 𝒜 y k : A) = 0 := by
    intro k hk
    have h1 := decompose_weightMap 𝒜 (fun n => ((qU ^ n : Rˣ) : R)) y k
    have h2 : (DirectSum.decompose 𝒜 (stepMap 𝒜 qU y) k : A)
        = (((qU ^ m : Rˣ)) : R) • (DirectSum.decompose 𝒜 y k : A) := by
      rw [hy, DirectSum.decompose_smul]; rfl
    have h3 : ((((qU ^ k : Rˣ)) : R) - (((qU ^ m : Rˣ)) : R)) • (DirectSum.decompose 𝒜 y k : A) = 0 := by
      rw [sub_smul, ← h2]
      exact sub_eq_zero.mpr h1.symm
    rcases eq_zero_or_eq_zero_of_smul_eq_zero h3 with h4 | h4
    · exfalso
      have hu : qU ^ k = qU ^ m := Units.ext (sub_eq_zero.mp h4)
      apply zpow_ne_one_of_one_lt hq (sub_ne_zero.mpr hk)
      rw [zpow_sub, hu, mul_inv_cancel]
    · exact h4
  have hy' : DirectSum.decompose 𝒜 y = DirectSum.of (fun i => ↥(𝒜 i)) m (DirectSum.decompose 𝒜 y m) := by
    ext k
    by_cases hk : k = m
    · subst hk; simp [DirectSum.of_eq_same]
    · simp only [DirectSum.of_apply, dif_neg (Ne.symm hk), ZeroMemClass.coe_zero]
      exact hcomp k hk
  have : y = (DirectSum.decompose 𝒜 y m : A) := by
    conv_lhs => rw [← (DirectSum.decompose 𝒜).symm_apply_apply y, hy']
    rw [DirectSum.decompose_symm_of]
  rw [this]
  exact (DirectSum.decompose 𝒜 y m).2


/-- **The antipode turns left weight into minus right weight.**  If `S` intertwines the left
Cartan step with the inverse right one, `S ∘ φ^L_q = φ^R_{q⁻¹} ∘ S` (for a Hopf pairing,
`S(K ▷ x) = S(x) ◁ K⁻¹`), then `S` sends left weight `m` (grading `𝒜`) to right weight `−m`
(grading `ℬ`). -/
theorem antipode_reverses_weight₂ [NoZeroSMulDivisors R A] (ℬ : ℤ → Submodule R A)
    [GradedAlgebra ℬ] (qU : Rˣ) (hq : 1 < (qU : R))
    (S : A → A) (hsmul : ∀ (r : R) (a : A), S (r • a) = r • S a)
    (hS : ∀ a, S (step 𝒜 qU a) = step ℬ qU⁻¹ (S a)) {m : ℤ} {x : A}
    (hx : x ∈ 𝒜 m) : S x ∈ ℬ (-m) := by
  set y := S x
  have hy : stepMap ℬ qU⁻¹ y = (((qU ^ m : Rˣ)) : R) • y := by
    rw [← step_apply, ← hS, step_apply, stepMap_of_mem 𝒜 _ hx, hsmul]
  have hcomp : ∀ k, k ≠ -m → (DirectSum.decompose ℬ y k : A) = 0 := by
    intro k hk
    have h1 := decompose_weightMap ℬ (fun n => ((qU⁻¹ ^ n : Rˣ) : R)) y k
    have h2 : (DirectSum.decompose ℬ (stepMap ℬ qU⁻¹ y) k : A)
        = (((qU ^ m : Rˣ)) : R) • (DirectSum.decompose ℬ y k : A) := by
      rw [hy, DirectSum.decompose_smul]; rfl
    have h3 : ((((qU⁻¹ ^ k : Rˣ)) : R) - (((qU ^ m : Rˣ)) : R)) •
        (DirectSum.decompose ℬ y k : A) = 0 := by
      rw [sub_smul, ← h2]
      exact sub_eq_zero.mpr h1.symm
    rcases eq_zero_or_eq_zero_of_smul_eq_zero h3 with h4 | h4
    · exfalso
      have hu : qU⁻¹ ^ k = qU ^ m := Units.ext (sub_eq_zero.mp h4)
      have hne : -k - m ≠ 0 := by omega
      apply zpow_ne_one_of_one_lt hq hne
      rw [zpow_sub, zpow_neg, ← inv_zpow, hu, mul_inv_cancel]
    · exact h4
  have hy' : DirectSum.decompose ℬ y
      = DirectSum.of (fun i => ↥(ℬ i)) (-m) (DirectSum.decompose ℬ y (-m)) := by
    ext k
    by_cases hk : k = -m
    · subst hk; simp [DirectSum.of_eq_same]
    · simp only [DirectSum.of_apply, dif_neg (Ne.symm hk), ZeroMemClass.coe_zero]
      exact hcomp k hk
  have : y = (DirectSum.decompose ℬ y (-m) : A) := by
    conv_lhs => rw [← (DirectSum.decompose ℬ).symm_apply_apply y, hy']
    rw [DirectSum.decompose_symm_of]
  rw [this]
  exact (DirectSum.decompose ℬ y (-m)).2

/-- **The antipode reverses weight** (one grading).  If `S ∘ φ_q = φ_{q⁻¹} ∘ S`, then `S` sends
weight `m` to weight `−m`. -/
theorem antipode_reverses_weight [NoZeroSMulDivisors R A] (qU : Rˣ) (hq : 1 < (qU : R))
    (S : A → A) (hsmul : ∀ (r : R) (a : A), S (r • a) = r • S a)
    (hS : ∀ a, S (step 𝒜 qU a) = step 𝒜 qU⁻¹ (S a)) {m : ℤ} {x : A}
    (hx : x ∈ 𝒜 m) : S x ∈ 𝒜 (-m) :=
  antipode_reverses_weight₂ 𝒜 𝒜 qU hq S hsmul hS hx

end Ordered

section HopfPairing

/-! ### From the Hopf pairing to weight reversal

`U` (the quantum enveloping algebra) and `A` (the coordinate algebra) are Hopf algebras in a Hopf
pairing `P` (`HopfAlgebra.HopfPairing`), so `U` acts on `A` on both sides:
`g ▷ x = x₍₁₎ ⟨g, x₍₂₎⟩` and `x ◁ g = ⟨g, x₍₁₎⟩ x₍₂₎`.  The Cartan element `K` is group-like, and
its left and right actions are the q-steps of the left and right weight gradings `𝒜` and `ℬ`.
Nothing else is assumed: the antipode turns `K ▷` into `◁ K⁻¹`
(`HopfAlgebra.HopfPairing.antipode_lact_groupLike`, proved from the pairing axioms and
`Δ ∘ S = (S ⊗ S) ∘ τ ∘ Δ`), so `S ∘ φ^L_q = φ^R_{q⁻¹} ∘ S`
(`HopfPairedTorus.antipode_intertwines`), so `S` sends left weight `m` to right weight `−m`
(`HopfPairedTorus.antipode_reverses`), and the conjugate of a unit left charge has right weight
`−1` (`HopfPairedTorus.charge_conjugate_thermal`). -/

variable {R A U : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [Ring A]
  [HopfAlgebra R A] [Ring U] [HopfAlgebra R U]
variable (𝒜 ℬ : ℤ → Submodule R A) [GradedAlgebra 𝒜] [GradedAlgebra ℬ]

/-- A Hopf pairing whose group-like Cartan element `K` acts on the left by the q-step of the
left grading `𝒜` and on the right by the q-step of the right grading `ℬ`. -/
structure HopfPairedTorus (qU : Rˣ) where
  P : HopfAlgebra.HopfPairing R U A
  K : U
  K_comul : Coalgebra.comul (R := R) K = K ⊗ₜ[R] K
  K_counit : Coalgebra.counit (R := R) K = 1
  K_step : ∀ x : A, P.lact K x = step 𝒜 qU x
  K_rstep : ∀ x : A, P.ract K x = step ℬ qU x

namespace HopfPairedTorus

variable {𝒜 ℬ} {qU : Rˣ} (T : HopfPairedTorus (U := U) 𝒜 ℬ qU)
include T

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- `◁ S K` is the inverse right step. -/
theorem antipode_K_acts_inverse (z : A) :
    T.P.ract (HopfAlgebra.antipode R T.K) z = step ℬ qU⁻¹ z := by
  have hKS := (HopfAlgebra.antipode_groupLike (R := R) T.K T.K_comul T.K_counit).2
  have hz : z = step ℬ qU (step ℬ qU⁻¹ z) := by
    rw [step_comp, mul_inv_cancel, step_one_unit]
  conv_lhs => rw [hz, ← T.K_rstep, ← T.P.ract_mul, hKS, T.P.ract_one]

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- **`S ∘ φ^L_q = φ^R_{q⁻¹} ∘ S`**, from the pairing. -/
theorem antipode_intertwines (x : A) :
    HopfAlgebra.antipode R (step 𝒜 qU x) = step ℬ qU⁻¹ (HopfAlgebra.antipode R x) := by
  rw [← T.K_step, T.P.antipode_lact_groupLike T.K_comul T.K_counit, T.antipode_K_acts_inverse]

/-- **The antipode sends left weight `m` to right weight `−m`.** -/
theorem antipode_reverses [NoZeroSMulDivisors R A] (hq : 1 < (qU : R)) {m : ℤ} {x : A}
    (hx : x ∈ 𝒜 m) : HopfAlgebra.antipode R x ∈ ℬ (-m) :=
  antipode_reverses_weight₂ 𝒜 ℬ qU hq (HopfAlgebra.antipode R)
    (fun r a => (HopfAlgebra.antipode R).map_smul r a) T.antipode_intertwines hx

/-- **The charge conjugate of a unit charge**: `S e` has right weight `−1`, and the right
thermal step multiplies it by `q²`. -/
theorem charge_conjugate_thermal [NoZeroSMulDivisors R A] (hq : 1 < (qU : R)) {e : A}
    (he : e ∈ 𝒜 1) :
    HopfAlgebra.antipode R e ∈ ℬ (-1) ∧
      thermalStep ℬ qU (HopfAlgebra.antipode R e) = ((qU : R) ^ 2) • HopfAlgebra.antipode R e :=
  ⟨T.antipode_reverses hq he, thermalStep_weight_neg_one ℬ qU (T.antipode_reverses hq he)⟩

end HopfPairedTorus

end HopfPairing

end QOU.Core.ReebStepReadings

import QOU.BraidsAndKnots.RationalAssociator.GeneralStep
import Mathlib.RingTheory.Nilpotent.Exp
import Mathlib.Tactic.LinearCombination

/-!
# The hexagon fixes `R`: Bar-Natan's `R`-corrections are zero on horizontal chords

Bean `qou-3fdg`, audit §17s.

Bar-Natan 1997 (*Non-associative tangles*, §5, pp. 25–32; held:
`library/bar-natan-1997-non-associative-tangles`) solves the pentagon and the hexagons degree by
degree for a pair `(R, Φ)`. At degree `m` he corrects both: `R_m = R_{m-1} + r`, `r` of degree `m`
in the two-strand algebra (steps 2 and 3 of his five-step procedure, §5.3–5.4). Here `R` is fixed:
it is `exp(t/2)`, through `E = expHalfTrunc`. This file shows that, for horizontal chords, fixing
`R` loses nothing. A degree-`m` correction of `R` (`m ≥ 2`) that admits any associator modulo
`m + 1` is zero.

The argument is the **commutative shadow**. Every map from the four-strand generators to a single
element `s` of a commutative `ℚ`-algebra with `s ^ N = 0` respects the Drinfeld–Kohno relations,
so it factors through `U4 N`. Under it, `Φ(t, t')` becomes `Φ(s, s)`, which is `1` by (5.12), and
the hexagon becomes `e(2s) = e(s)²`, where `e(x) = E(x)`. A correction `c·t^m` then changes the
two sides at `s^m` by `c·2^m` and `2c`, which differ unless `c = 0`.

* `shadow N s hs`: the algebra map `U4 N → B`, every generator to `s`.
* `eval_self_eq_one`: `Φ(s, s) = 1` from `ε(Φ) = 1` and `Φ(s, s)² = 1`.
* `hexagon_shadow`: every associator modulo `N` for `E` gives `E(s + s) = E(s)²` in `B`.
* `eval_expHalfTrunc_add_self`: `expHalfTrunc N` satisfies the same identity (consistency).
* `hexagon_correction_rigid`: `AssocU4 N (expHalfTrunc N + c • X ^ m) Φ` with `2 ≤ m < N`
  forces `c = 0`.
* `assocU4_of_corrected`: a degree-`m` lift with `R` corrected (`R_m = E_m + c·t^m`) is a lift
  with `R = expHalfTrunc (m + 1)` fixed, and `c = 1 / (2^m m!)`.
* `not_assocU4_six_corrected`: live false-check: the explicit `Φ₅` (an associator modulo `6`)
  is not an associator modulo `6` for `expHalfTrunc 6 + X ^ 5`.

## What this does and does not settle

It settles difference 1 of audit §17r (`R` corrected vs `R` fixed) at the level of `R`: on
horizontal chords the only freedom in `R` is the degree-`1` coefficient `μ`, so Bar-Natan's
`r₂, r₃` vanish in any degree-`m` solution. It does **not** show that Bar-Natan's `ψ_diff` (the
part of the hexagon defect that degree-`m` corrections of `Φ` cannot touch, his (14)) vanishes
before the pentagon is solved; that is the hexagon part of `FurushoGroupStep`. And it says
nothing about difference 3: Bar-Natan proves `H⁴_Harr(A^P) = 0` for his algebra `A^P`, and in
§6.1 (pp. 32–33) states the same vanishing for horizontal chords (`A^P_hor`, the setting of
`U4`) as his **Conjecture 1**, checked by computer for degrees `m ≤ 5`.

No `axiom`, no `sorry`, no analysis.
-/

namespace QOU.BraidsAndKnots.RationalAssociator

open TensorProduct

local notation "F2" => FreeAlgebra ℚ (Fin 2)

section Shadow

variable {B : Type*} [CommRing B] [Algebra ℚ B]

omit [Algebra ℚ B] in
/-- A constant family in a commutative algebra is a Drinfeld–Kohno family. -/
theorem dk4_const (s : B) : DK4 s s s s s s :=
  ⟨Commute.all _ _, Commute.all _ _, Commute.all _ _, Commute.all _ _, Commute.all _ _,
    Commute.all _ _, Commute.all _ _, Commute.all _ _, Commute.all _ _, Commute.all _ _,
    Commute.all _ _, Commute.all _ _, Commute.all _ _, Commute.all _ _, Commute.all _ _⟩

/-- **The commutative shadow** `U4 N → B`, every generator `tᵢⱼ ↦ s`, for `s ^ N = 0`. -/
noncomputable def shadow (N : ℕ) (s : B) (hs : s ^ N = 0) : U4 N →ₐ[ℚ] B :=
  lift N (fun _ => s) (dk4_const s) (fun w hw => by
    rw [List.map_const', List.prod_replicate, hw, hs])

@[simp] theorem shadow_t (N : ℕ) (s : B) (hs : s ^ N = 0) (i : Fin 6) :
    shadow N s hs (t N i) = s := by
  simp [shadow]

/-- Evaluation of an element of the augmentation ideal at a pair from an ideal lands in it. -/
theorem eval_mem_ideal {I : Ideal B} {a b : B} (ha : a ∈ I) (hb : b ∈ I) {y : F2}
    (hy : y ∈ FF 1) : eval a b y ∈ I := by
  induction hy using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨w, hw, rfl⟩ := hx
    obtain ⟨i, w', rfl⟩ : ∃ i w', w = i :: w' := by
      cases w with
      | nil => simp at hw
      | cons i w' => exact ⟨i, w', rfl⟩
    rw [List.map_cons, List.prod_cons, map_mul]
    refine I.mul_mem_right _ ?_
    fin_cases i
    · simpa using ha
    · simpa using hb
  | zero => simp
  | add x y _ _ hx hy => rw [map_add]; exact I.add_mem hx hy
  | smul c x _ hx => rw [map_smul, Algebra.smul_def]; exact I.mul_mem_left _ hx

theorem isUnit_two : IsUnit (2 : B) := by
  refine IsUnit.of_mul_eq_one (a := (2 : B)) ((2 : ℚ)⁻¹ • (1 : B)) ?_
  rw [mul_smul_comm, mul_one, show (2 : B) = (2 : ℚ) • (1 : B) by
    rw [two_smul, one_add_one_eq_two], smul_smul]
  norm_num

/-- **`Φ(s, s) = 1`** from `ε(Φ) = 1` and `Φ(s, s)² = 1`, for nilpotent `s`. -/
theorem eval_self_eq_one {N : ℕ} {s : B} (hs : s ^ N = 0) {Φ : F2}
    (hc : FreeAlgebra.algebraMapInv Φ = 1) (hsq : eval s s Φ * eval s s Φ = 1) :
    eval s s Φ = 1 := by
  have hm : eval s s (Φ - 1) ∈ Ideal.span {s} :=
    eval_mem_ideal (Ideal.mem_span_singleton_self s) (Ideal.mem_span_singleton_self s)
      (sub_one_mem_FF_one hc)
  obtain ⟨z, hz⟩ := Ideal.mem_span_singleton'.1 hm
  rw [map_sub, map_one] at hz
  set n := z * s with hn
  have hnil : IsNilpotent n := ⟨N, by rw [hn, mul_pow, hs, mul_zero]⟩
  have hx : eval s s Φ = 1 + n := by rw [hz]; ring
  have hu : IsUnit (2 + n) := hnil.isUnit_add_left_of_commute isUnit_two (Commute.all _ _)
  have h0 : n * (2 + n) = 0 := by
    have : (1 + n) * (1 + n) = 1 := hx ▸ hsq
    linear_combination this
  have : n = 0 := hu.mul_left_eq_zero.1 h0
  rw [hx, this, add_zero]

/-- **The hexagon in the commutative shadow.** Every associator modulo `N` for `E` gives
`E(s + s) = E(s)²` at every `s` with `s ^ N = 0` in a commutative `ℚ`-algebra. -/
theorem hexagon_shadow {N : ℕ} {E Φ : F2} (h : AssocU4 N E Φ) {s : B} (hs : s ^ N = 0) :
    eval (s + s) 0 E = eval s 0 E * eval s 0 E := by
  set f := shadow N s hs
  have hi := h.inv (t N 0) (t N 0) (t_mem_Fil_one 0) (t_mem_Fil_one 0)
  have hi' := congrArg f hi
  rw [map_mul, map_one, map_eval, shadow_t] at hi'
  have h1 := eval_self_eq_one hs h.const hi'
  have hh := congrArg f h.hex
  simp only [map_mul, map_eval, map_add, map_zero, f, shadow_t] at hh
  rw [hh, h1]
  ring

/-- `expHalfTrunc N` at a nilpotent element is the nilpotent exponential of half of it. -/
theorem eval_expHalfTrunc_eq_exp {N : ℕ} {x : B} (hx : x ^ N = 0) :
    eval x 0 (expHalfTrunc N) = IsNilpotent.exp ((2 : ℚ)⁻¹ • x) := by
  rw [IsNilpotent.exp_eq_sum (k := N) (by rw [smul_pow, hx, smul_zero]), expHalfTrunc, map_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [map_smul, map_pow, eval_X, smul_pow, smul_smul]
  congr 1
  push_cast
  rw [mul_inv, inv_pow]
  ring

/-- **`expHalfTrunc` satisfies the shadow hexagon.** -/
theorem eval_expHalfTrunc_add_self {N : ℕ} {s : B} (hs : s ^ N = 0) :
    eval (s + s) 0 (expHalfTrunc N) = eval s 0 (expHalfTrunc N) * eval s 0 (expHalfTrunc N) := by
  have h2 : (s + s) ^ N = 0 := by rw [← two_mul, mul_pow, hs, mul_zero]
  have hn : IsNilpotent ((2 : ℚ)⁻¹ • s) := ⟨N, by rw [smul_pow, hs, smul_zero]⟩
  rw [eval_expHalfTrunc_eq_exp h2, eval_expHalfTrunc_eq_exp hs, smul_add,
    IsNilpotent.exp_add_of_commute (Commute.all _ _) hn hn]

end Shadow

/-! ### Rigidity of a degree-`m` correction of `R` -/

/-- The coefficient comparison at `s ^ m`. -/
theorem correction_coeff_eq_zero {B : Type*} [CommRing B] [Algebra ℚ B] {c : ℚ} {m : ℕ}
    {e s : B} (h : e * e + (c * 2 ^ m) • s ^ m = (e + c • s ^ m) * (e + c • s ^ m))
    (hsm : s ^ m * e = s ^ m) (h2m : s ^ m * s ^ m = 0) : (c * (2 ^ m - 2)) • s ^ m = 0 := by
  simp only [Algebra.smul_def, map_mul, map_pow, map_ofNat, map_sub] at h ⊢
  linear_combination h + 2 * algebraMap ℚ B c * hsm + algebraMap ℚ B c ^ 2 * h2m

/-- The truncated polynomial ring `ℚ[s] / (s ^ (m + 1))`. -/
abbrev TruncPoly (m : ℕ) := Polynomial ℚ ⧸ Ideal.span {(Polynomial.X : Polynomial ℚ) ^ (m + 1)}

/-- Its generator. -/
noncomputable abbrev sT (m : ℕ) : TruncPoly m := Ideal.Quotient.mk _ Polynomial.X

theorem sT_pow_succ (m : ℕ) : sT m ^ (m + 1) = 0 := by
  rw [← map_pow, Ideal.Quotient.eq_zero_iff_mem]
  exact Ideal.mem_span_singleton_self _

theorem sT_pow_ne_zero (m : ℕ) : sT m ^ m ≠ 0 := by
  rw [← map_pow, Ne, Ideal.Quotient.eq_zero_iff_mem, Ideal.mem_span_singleton,
    Polynomial.X_pow_dvd_iff]
  push_neg
  exact ⟨m, by omega, by simp⟩

/-- **A degree-`m` correction of `R` is zero.** If `expHalfTrunc N + c • X ^ m`, with
`2 ≤ m < N`, admits an associator modulo `N`, then `c = 0`. -/
theorem hexagon_correction_rigid {m N : ℕ} (hm : 2 ≤ m) (hmN : m < N) {c : ℚ} {Φ : F2}
    (h : AssocU4 N (expHalfTrunc N + c • FreeAlgebra.ι ℚ 0 ^ m) Φ) : c = 0 := by
  set s := sT m
  have hsN : s ^ N = 0 := pow_eq_zero_of_le (by omega) (sT_pow_succ m)
  have hsh := hexagon_shadow h hsN
  have hE := eval_expHalfTrunc_add_self (N := N) hsN
  set e := eval s 0 (expHalfTrunc N) with he
  -- `e - 1` lies in `(s)`
  have hm1 : e - 1 ∈ Ideal.span {s} := by
    have := eval_mem_ideal (I := Ideal.span {s}) (Ideal.mem_span_singleton_self s)
      (Submodule.zero_mem _) (sub_one_mem_FF_one (algebraMapInv_expHalfTrunc (N := N) (by omega)))
    rwa [map_sub, map_one] at this
  obtain ⟨z, hz⟩ := Ideal.mem_span_singleton'.1 hm1
  have hsm : s ^ m * e = s ^ m := by
    have : e = 1 + z * s := by rw [hz]; ring
    rw [this, mul_add, mul_one, ← mul_assoc, mul_comm (s ^ m) z, mul_assoc, ← pow_succ,
      sT_pow_succ, mul_zero, add_zero]
  have h2m : s ^ m * s ^ m = 0 := by
    rw [← pow_add]; exact pow_eq_zero_of_le (by omega) (sT_pow_succ m)
  simp only [map_add, map_smul, map_pow, eval_X] at hsh
  rw [hE] at hsh
  -- `c • (s + s) ^ m = 2 c • s ^ m`
  have e2 : (s + s) ^ m = (2 : ℚ) ^ m • s ^ m := by
    rw [← two_smul ℚ s, smul_pow]
  rw [e2, smul_smul, ← he] at hsh
  have key := correction_coeff_eq_zero hsh hsm h2m
  have h2 : (2 : ℚ) ^ m - 2 ≠ 0 := by
    have : (2 : ℚ) ^ 2 ≤ 2 ^ m := pow_le_pow_right₀ (by norm_num) hm
    intro h0; nlinarith
  rcases eq_zero_or_eq_zero_of_smul_eq_zero key with h0 | h0
  · exact (mul_eq_zero.1 h0).resolve_right h2
  · exact absurd h0 (sT_pow_ne_zero m)

/-- **Bar-Natan's `R`-correction at degree `m` is forced.** If a degree-`m` correction
`R_m = expHalfTrunc m + c·t^m` (`m ≥ 2`) admits an associator `Φ'` modulo `m + 1`, then
`c = 1 / (2^m m!)` and `Φ'` is an associator modulo `m + 1` for the fixed `expHalfTrunc (m + 1)`. -/
theorem assocU4_of_corrected {m : ℕ} (hm : 2 ≤ m) {c : ℚ} {Φ : F2}
    (h : AssocU4 (m + 1) (expHalfTrunc m + c • FreeAlgebra.ι ℚ 0 ^ m) Φ) :
    c = ((2 ^ m * m.factorial : ℕ) : ℚ)⁻¹ ∧ AssocU4 (m + 1) (expHalfTrunc (m + 1)) Φ := by
  have e : expHalfTrunc m + c • FreeAlgebra.ι ℚ 0 ^ m =
      expHalfTrunc (m + 1) + (c - ((2 ^ m * m.factorial : ℕ) : ℚ)⁻¹) • FreeAlgebra.ι ℚ 0 ^ m := by
    rw [sub_smul, ← expHalfTrunc_succ_sub]; abel
  rw [e] at h
  have hc := hexagon_correction_rigid hm (by omega) h
  rw [sub_eq_zero] at hc
  refine ⟨hc, ?_⟩
  rwa [hc, sub_self, zero_smul, add_zero] at h

/-! ### Live checks -/

/-- The shadow hexagon on the explicit `Φ₅`, modulo `6` (the hypothesis set is not empty). -/
theorem hexagon_shadow_six :
    eval (sT 5 + sT 5) 0 (expHalfTrunc 6) = eval (sT 5) 0 (expHalfTrunc 6) *
      eval (sT 5) 0 (expHalfTrunc 6) :=
  hexagon_shadow assocU4_six (sT_pow_succ 5)

/-- The rigidity hypothesis is met at `c = 0` by `Φ₅`. -/
theorem assocU4_six_corrected_zero :
    AssocU4 6 (expHalfTrunc 6 + (0 : ℚ) • FreeAlgebra.ι ℚ 0 ^ 5) phi5Poly := by
  rw [zero_smul, add_zero]; exact assocU4_six

/-- **False-check.** `Φ₅` is not an associator modulo `6` for `expHalfTrunc 6 + X ^ 5`. -/
theorem not_assocU4_six_corrected :
    ¬ AssocU4 6 (expHalfTrunc 6 + (1 : ℚ) • FreeAlgebra.ι ℚ 0 ^ 5) phi5Poly := fun h =>
  one_ne_zero (hexagon_correction_rigid (by norm_num) (by norm_num) h)

end QOU.BraidsAndKnots.RationalAssociator

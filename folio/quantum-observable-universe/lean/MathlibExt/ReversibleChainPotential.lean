/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Max
import Mathlib.Data.Fintype.BigOperators
import Mathlib.RingTheory.Artinian.Module
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Hitting probabilities and mean hitting times of a finite reversible Markov chain

A finite chain has transition weights `P x y ≥ 0` with row sums one, in an ordered commutative
ring. It is reversible for positive weights `μ` when `μ x * P x y = μ y * P y x`.

* `IsPotential P A B h`: `h y` is the probability, from `y`, of being in `A` before `B` (time zero
  counts). It is one on `A`, zero on `B` and satisfies the first-step equation elsewhere.
* `IsMeanTime P J w`: `w y` is the mean time to reach `J` from `y`.
* `step P h x` is the mean of `h` after one step. So `step P h x`, for `h` the potential of `J`
  against `x`, is the probability `ℙˣ[τ_J < τ_x]` of reaching `J` before returning to `x`.

The first-step equations determine these functions (`IsPotential.unique`, `IsMeanTime.unique`), and
they are the suprema of the probabilities and mean times up to time `n`, defined by recursion on
`n` (`IsPotential.isLUB`, `IsMeanTime.isLUB`). They exist over any Artinian ring, so over `ℚ` and
`ℝ` (`exists_isPotential`, `exists_isMeanTime`).

The two tools are the maximum principle (`nonneg_of_superharmonic`) and Green's identity
(`green`). They give the mean exit time as a quotient (`mul_meanTime`), the symmetry of capacities
(`capacity_symm`) and two bounds on potentials (`potential_mul_escape_le`, `one_sub_potential_le`).

-- Ref: [bovier-eckhoff-gayrard-klein2002] A. Bovier, M. Eckhoff, V. Gayrard, M. Klein,
--      Metastability and low lying spectra in reversible Markov chains, Commun. Math. Phys. 228
--      (2002), 219–255.
-/

set_option autoImplicit false

namespace MathlibExt.ReversibleChain

open Finset

variable {Γ R : Type*} [Fintype Γ] [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The mean of `f` after one step from `x`. -/
def step (P : Γ → Γ → R) (f : Γ → R) (x : Γ) : R := ∑ y, P x y * f y

/-- An irreducible Markov chain on a finite set. -/
structure IsChain (P : Γ → Γ → R) : Prop where
  nonneg : ∀ x y, 0 ≤ P x y
  sum_eq_one : ∀ x, ∑ y, P x y = 1
  irreducible : ∀ S : Finset Γ, S.Nonempty → S ≠ univ → ∃ x ∈ S, ∃ y ∉ S, 0 < P x y

/-- Reversibility for positive weights. -/
structure IsReversible (P : Γ → Γ → R) (μ : Γ → R) : Prop where
  pos : ∀ x, 0 < μ x
  symm : ∀ x y, μ x * P x y = μ y * P y x

/-- `h y` is the probability of being in `A` before `B`, from `y`. -/
structure IsPotential (P : Γ → Γ → R) (A B : Finset Γ) (h : Γ → R) : Prop where
  one : ∀ x ∈ A, h x = 1
  zero : ∀ x ∈ B, h x = 0
  harmonic : ∀ x, x ∉ A → x ∉ B → h x = step P h x

/-- `w y` is the mean time to reach `J` from `y`. -/
structure IsMeanTime (P : Γ → Γ → R) (J : Finset Γ) (w : Γ → R) : Prop where
  zero : ∀ x ∈ J, w x = 0
  first_step : ∀ x, x ∉ J → w x = 1 + step P w x

variable {P : Γ → Γ → R} {μ : Γ → R}

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem step_add (f g : Γ → R) (x : Γ) :
    step P (fun y => f y + g y) x = step P f x + step P g x := by
  simp only [step, mul_add, sum_add_distrib]

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem step_sub (f g : Γ → R) (x : Γ) :
    step P (fun y => f y - g y) x = step P f x - step P g x := by
  simp only [step, mul_sub, sum_sub_distrib]

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem step_mul (c : R) (f : Γ → R) (x : Γ) :
    step P (fun y => c * f y) x = c * step P f x := by
  simp only [step, mul_sum]; exact sum_congr rfl fun y _ => by ring

omit [IsStrictOrderedRing R] in
theorem IsChain.step_const (hP : IsChain P) (c : R) (x : Γ) : step P (fun _ => c) x = c := by
  rw [step, ← sum_mul, hP.sum_eq_one, one_mul]

theorem IsChain.step_mono (hP : IsChain P) {f g : Γ → R} (h : ∀ y, f y ≤ g y) (x : Γ) :
    step P f x ≤ step P g x :=
  sum_le_sum fun y _ => mul_le_mul_of_nonneg_left (h y) (hP.nonneg x y)

/-! ### The maximum principle -/

/-- **Maximum principle**: a function that is at least its mean after one step off a nonempty set
`C`, and non-negative on `C`, is non-negative. -/
theorem nonneg_of_superharmonic (hP : IsChain P) {C : Finset Γ} (hC : C.Nonempty) {f : Γ → R}
    (hf : ∀ x, x ∉ C → step P f x ≤ f x) (h0 : ∀ x ∈ C, 0 ≤ f x) (y : Γ) : 0 ≤ f y := by
  obtain ⟨z, -, hz⟩ := exists_min_image univ f ⟨y, mem_univ y⟩
  by_contra hy
  have hneg : f z < 0 := (hz y (mem_univ y)).trans_lt (not_le.1 hy)
  let S := univ.filter fun x => f x = f z
  have hS : ∀ x ∈ S, x ∉ C := fun x hx hxC =>
    absurd (h0 x hxC) (not_le.2 ((mem_filter.1 hx).2 ▸ hneg))
  obtain ⟨c, hc⟩ := hC
  obtain ⟨x, hx, w, hw, hpos⟩ := hP.irreducible S ⟨z, by simp [S]⟩ fun h =>
    hS c (h ▸ mem_univ c) hc
  have hxz : f x = f z := (mem_filter.1 hx).2
  have hlt : f z < f w := lt_of_le_of_ne (hz w (mem_univ w)) fun h => hw (by simp [S, h])
  have h1 : step P (fun _ => f z) x < step P f x :=
    sum_lt_sum (fun y _ => mul_le_mul_of_nonneg_left (hz y (mem_univ y)) (hP.nonneg x y))
      ⟨w, mem_univ w, mul_lt_mul_of_pos_left hlt hpos⟩
  rw [hP.step_const] at h1
  exact absurd (hf x (hS x hx)) (not_le.2 (hxz ▸ h1))

/-- Comparison of two functions with their means off `C`. -/
theorem le_of_step (hP : IsChain P) {C : Finset Γ} (hC : C.Nonempty) {f g : Γ → R}
    (hf : ∀ x, x ∉ C → f x - step P f x ≤ g x - step P g x) (h0 : ∀ x ∈ C, f x ≤ g x) (y : Γ) :
    f y ≤ g y := by
  have := nonneg_of_superharmonic hP hC (f := fun x => g x - f x)
    (fun x hx => by rw [step_sub]; linarith [hf x hx]) (fun x hx => sub_nonneg.2 (h0 x hx)) y
  linarith

section Potential

variable [DecidableEq Γ] {A B J : Finset Γ} {h h' w w' : Γ → R}

omit [IsStrictOrderedRing R] [LinearOrder R] in
theorem IsPotential.sub_step (hh : IsPotential P A B h) {x : Γ} (hx : x ∉ A ∪ B) :
    h x - step P h x = 0 := by
  rw [mem_union, not_or] at hx
  rw [← hh.harmonic x hx.1 hx.2, sub_self]

theorem IsPotential.nonneg (hP : IsChain P) (hAB : (A ∪ B).Nonempty) (hh : IsPotential P A B h)
    (y : Γ) : 0 ≤ h y :=
  nonneg_of_superharmonic hP hAB (fun x hx => by linarith [hh.sub_step hx]) (fun x hx => by
    rcases mem_union.1 hx with hx | hx
    · rw [hh.one x hx]; exact zero_le_one
    · exact (hh.zero x hx).ge) y

theorem IsPotential.le_one (hP : IsChain P) (hAB : (A ∪ B).Nonempty) (hh : IsPotential P A B h)
    (y : Γ) : h y ≤ 1 :=
  le_of_step hP hAB (g := fun _ => 1) (fun x hx => by
    rw [hh.sub_step hx, hP.step_const, sub_self]) (fun x hx => by
    rcases mem_union.1 hx with hx | hx
    · exact (hh.one x hx).le
    · rw [hh.zero x hx]; exact zero_le_one) y

theorem IsPotential.unique (hP : IsChain P) (hAB : (A ∪ B).Nonempty) (hh : IsPotential P A B h)
    (hh' : IsPotential P A B h') : h = h' := by
  have key : ∀ {h h' : Γ → R}, IsPotential P A B h → IsPotential P A B h' → ∀ y, h y ≤ h' y :=
    fun hh hh' => le_of_step hP hAB (fun x hx => by rw [hh.sub_step hx, hh'.sub_step hx])
      fun x hx => by
        rcases mem_union.1 hx with hx | hx
        · rw [hh.one x hx, hh'.one x hx]
        · rw [hh.zero x hx, hh'.zero x hx]
  exact funext fun y => le_antisymm (key hh hh' y) (key hh' hh y)

omit [DecidableEq Γ] [IsStrictOrderedRing R] in
/-- The complementary probability. -/
theorem IsPotential.one_sub (hP : IsChain P) (hh : IsPotential P A B h) :
    IsPotential P B A fun y => 1 - h y where
  one x hx := by rw [hh.zero x hx, sub_zero]
  zero x hx := by rw [hh.one x hx, sub_self]
  harmonic x hB hA := by rw [step_sub, hP.step_const, ← hh.harmonic x hA hB]

omit [DecidableEq Γ] in
theorem IsMeanTime.nonneg (hP : IsChain P) (hJ : J.Nonempty) (hw : IsMeanTime P J w) (y : Γ) :
    0 ≤ w y :=
  nonneg_of_superharmonic hP hJ (fun x hx => by rw [hw.first_step x hx]; linarith)
    (fun x hx => (hw.zero x hx).ge) y

omit [DecidableEq Γ] in
theorem IsMeanTime.unique (hP : IsChain P) (hJ : J.Nonempty) (hw : IsMeanTime P J w)
    (hw' : IsMeanTime P J w') : w = w' := by
  have key : ∀ {w w' : Γ → R}, IsMeanTime P J w → IsMeanTime P J w' → ∀ y, w y ≤ w' y :=
    fun {w w'} hw hw' => le_of_step hP hJ
      (fun x hx => by linarith [hw.first_step x hx, hw'.first_step x hx])
      fun x hx => by rw [hw.zero x hx, hw'.zero x hx]
  exact funext fun y => le_antisymm (key hw hw' y) (key hw' hw y)

/-! ### Existence -/

/-- A linear equation with prescribed values on a nonempty set `C` has a solution. -/
theorem exists_solution [IsArtinianRing R] (hP : IsChain P) {C : Finset Γ} (hC : C.Nonempty)
    (φ : Γ → R) : ∃ f : Γ → R, (∀ x ∈ C, f x = φ x) ∧ ∀ x, x ∉ C → f x = φ x + step P f x := by
  let T : (Γ → R) →ₗ[R] (Γ → R) :=
    { toFun := fun f x => if x ∈ C then f x else f x - step P f x
      map_add' := fun f g => funext fun x => by
        have := step_add (P := P) f g x
        simp only [Pi.add_apply]
        split_ifs
        · rfl
        · rw [show step P (f + g) x = step P f x + step P g x from this]; ring
      map_smul' := fun c f => funext fun x => by
        have := step_mul (P := P) c f x
        simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]
        split_ifs
        · rfl
        · rw [show step P (c • f) x = c * step P f x from this]; ring }
  have hinj : Function.Injective T := by
    refine (injective_iff_map_eq_zero T).2 fun f hf => ?_
    have h1 : ∀ x ∈ C, f x = 0 := fun x hx => by
      have := congrFun hf x
      simpa [T, hx] using this
    have h2 : ∀ x, x ∉ C → f x - step P f x = 0 := fun x hx => by
      have := congrFun hf x
      simpa [T, hx] using this
    refine funext fun y => le_antisymm ?_ ?_
    · exact le_of_step hP hC (g := fun _ => 0) (fun x hx => by
        rw [h2 x hx, hP.step_const, sub_self]) (fun x hx => (h1 x hx).le) y
    · exact le_of_step hP hC (f := fun _ => 0) (fun x hx => by
        rw [h2 x hx, hP.step_const, sub_self]) (fun x hx => (h1 x hx).ge) y
  obtain ⟨f, hf⟩ := IsArtinian.surjective_of_injective_endomorphism T hinj φ
  refine ⟨f, fun x hx => ?_, fun x hx => ?_⟩
  · have := congrFun hf x
    simpa [T, hx] using this
  · have h3 : f x - step P f x = φ x := by
      have := congrFun hf x
      simpa [T, hx] using this
    linear_combination h3

theorem exists_isPotential [IsArtinianRing R] (hP : IsChain P) (hAB : (A ∪ B).Nonempty)
    (hd : Disjoint A B) : ∃ h, IsPotential P A B h := by
  obtain ⟨f, h1, h2⟩ := exists_solution hP hAB fun x => if x ∈ A then 1 else 0
  refine ⟨f, fun x hx => ?_, fun x hx => ?_, fun x hA hB => ?_⟩
  · rw [h1 x (mem_union_left _ hx), if_pos hx]
  · rw [h1 x (mem_union_right _ hx), if_neg (disjoint_right.1 hd hx)]
  · have := h2 x (by simp [hA, hB])
    rwa [if_neg hA, zero_add] at this

theorem exists_isMeanTime [IsArtinianRing R] (hP : IsChain P) (hJ : J.Nonempty) :
    ∃ w, IsMeanTime P J w := by
  obtain ⟨f, h1, h2⟩ := exists_solution hP hJ fun x => if x ∈ J then 0 else 1
  exact ⟨f, fun x hx => by rw [h1 x hx, if_pos hx], fun x hx => by rw [h2 x hx, if_neg hx]⟩

/-! ### Finite horizons -/

/-- The probability that `J` has not been met at the times `0, …, n - 1`. -/
def survival (P : Γ → Γ → R) (J : Finset Γ) : ℕ → Γ → R
  | 0 => fun _ => 1
  | n + 1 => fun x => if x ∈ J then 0 else step P (survival P J n) x

/-- The probability of being in `A` before `B`, within `n` steps. -/
def hitWithin (P : Γ → Γ → R) (A B : Finset Γ) : ℕ → Γ → R
  | 0 => fun x => if x ∈ A then 1 else 0
  | n + 1 => fun x => if x ∈ A then 1 else if x ∈ B then 0 else step P (hitWithin P A B n) x

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem survival_zero (x : Γ) : survival P J 0 x = 1 := rfl

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem survival_succ (n : ℕ) (x : Γ) :
    survival P J (n + 1) x = if x ∈ J then 0 else step P (survival P J n) x := rfl

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem hitWithin_zero (x : Γ) : hitWithin P A B 0 x = if x ∈ A then 1 else 0 := rfl

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem hitWithin_succ (n : ℕ) (x : Γ) : hitWithin P A B (n + 1) x =
    if x ∈ A then 1 else if x ∈ B then 0 else step P (hitWithin P A B n) x := rfl

theorem survival_nonneg (hP : IsChain P) (n : ℕ) (x : Γ) : 0 ≤ survival P J n x := by
  induction n generalizing x with
  | zero => exact zero_le_one
  | succ n ih =>
    rw [survival_succ]; split_ifs
    · exact le_rfl
    · exact sum_nonneg fun y _ => mul_nonneg (hP.nonneg x y) (ih y)

theorem survival_succ_le (hP : IsChain P) (n : ℕ) (x : Γ) :
    survival P J (n + 1) x ≤ survival P J n x := by
  induction n generalizing x with
  | zero =>
    rw [survival_succ, survival_zero]; split_ifs
    · exact zero_le_one
    · exact (hP.step_const 1 x).le
  | succ n ih =>
    rw [survival_succ, survival_succ]; split_ifs
    · exact le_rfl
    · exact hP.step_mono ih x

/-- The mean time up to the horizon `n` is at most the mean time. -/
theorem IsMeanTime.sum_survival_le (hP : IsChain P) (hJ : J.Nonempty) (hw : IsMeanTime P J w)
    (n : ℕ) (x : Γ) : ∑ k ∈ range n, survival P J (k + 1) x ≤ w x := by
  induction n generalizing x with
  | zero => simpa using hw.nonneg hP hJ x
  | succ n ih =>
    by_cases hx : x ∈ J
    · rw [hw.zero x hx]
      exact (sum_eq_zero fun k _ => by rw [survival_succ, if_pos hx]).le
    · rw [sum_range_succ', hw.first_step x hx, survival_succ, if_neg hx]
      have h0 : step P (survival P J 0) x = 1 := hP.step_const 1 x
      have h1 : ∑ k ∈ range n, survival P J (k + 1 + 1) x =
          step P (fun y => ∑ k ∈ range n, survival P J (k + 1) y) x := by
        simp only [step, mul_sum]
        rw [sum_comm]
        exact sum_congr rfl fun k _ => by rw [survival_succ, if_neg hx, step]
      rw [h0, h1, add_comm]
      exact add_le_add_right (hP.step_mono ih x) 1

/-- The survival probability decays at least like the inverse of the time. -/
theorem IsMeanTime.nsmul_survival_le (hP : IsChain P) (hJ : J.Nonempty) (hw : IsMeanTime P J w)
    (n : ℕ) (x : Γ) : n • survival P J n x ≤ w x := by
  have hanti : Antitone fun n => survival P J n x := antitone_nat_of_succ_le fun n =>
    survival_succ_le hP n x
  refine le_trans ?_ (hw.sum_survival_le hP hJ n x)
  rw [← card_range n, ← sum_const, card_range]
  exact sum_le_sum fun k hk => hanti (Nat.succ_le_of_lt (mem_range.1 hk))

/-- **The mean time is the supremum of the mean times up to a finite horizon.** -/
theorem IsMeanTime.isLUB [Archimedean R] (hP : IsChain P) (hJ : J.Nonempty) (hw : IsMeanTime P J w)
    (x : Γ) : IsLUB (Set.range fun n => ∑ k ∈ range n, survival P J (k + 1) x) (w x) := by
  obtain ⟨z, -, hz⟩ := exists_max_image univ w ⟨x, mem_univ x⟩
  have hrem : ∀ n y, w y - ∑ k ∈ range n, survival P J (k + 1) y ≤ w z * survival P J n y := by
    intro n
    induction n with
    | zero => intro y; simpa [survival_zero] using hz y (mem_univ y)
    | succ n ih =>
      intro y
      by_cases hy : y ∈ J
      · rw [hw.zero y hy, survival_succ, if_pos hy,
          sum_eq_zero fun k _ => by rw [survival_succ, if_pos hy]]; simp
      · rw [sum_range_succ', hw.first_step y hy, survival_succ, survival_succ, if_neg hy,
          if_neg hy, ← step_mul]
        have h0 : step P (survival P J 0) y = 1 := hP.step_const 1 y
        have h1 : ∑ k ∈ range n, survival P J (k + 1 + 1) y =
            step P (fun y => ∑ k ∈ range n, survival P J (k + 1) y) y := by
          simp only [step, mul_sum]
          rw [sum_comm]
          exact sum_congr rfl fun k _ => by rw [survival_succ, if_neg hy, step]
        rw [h0, h1]
        have h2 := hP.step_mono ih y
        rw [step_sub] at h2
        linarith
  refine ⟨?_, fun c hc => ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact hw.sum_survival_le hP hJ n x
  · by_contra hlt
    obtain ⟨n, hn⟩ := Archimedean.arch (w z * w z) (sub_pos.2 (not_le.1 hlt))
    have hwz := hw.nonneg hP hJ z
    have h1 : w x - c ≤ w z * survival P J (n + 1) x :=
      (sub_le_sub_left (hc ⟨n + 1, rfl⟩) _).trans (hrem (n + 1) x)
    have h2 := hw.nsmul_survival_le hP hJ (n + 1) x
    have h3 : (n + 1) • (w x - c) ≤ w z * w z := by
      calc (n + 1) • (w x - c) ≤ (n + 1) • (w z * survival P J (n + 1) x) :=
            nsmul_le_nsmul_right h1 _
        _ = w z * ((n + 1) • survival P J (n + 1) x) := (mul_smul_comm _ _ _).symm
        _ ≤ w z * w z := mul_le_mul_of_nonneg_left (h2.trans (hz x (mem_univ x))) hwz
    rw [succ_nsmul] at h3
    linarith [sub_pos.2 (not_le.1 hlt)]

/-- **The potential is the supremum of the hitting probabilities within a finite horizon.** -/
theorem IsPotential.isLUB [Archimedean R] (hP : IsChain P) (hAB : (A ∪ B).Nonempty)
    (hh : IsPotential P A B h) (hw : IsMeanTime P (A ∪ B) w) (x : Γ) :
    IsLUB (Set.range fun n => hitWithin P A B n x) (h x) := by
  have hle : ∀ n y, hitWithin P A B n y ≤ h y := by
    intro n
    induction n with
    | zero =>
      intro y; rw [hitWithin_zero]; split_ifs with hy
      · exact (hh.one y hy).ge
      · exact hh.nonneg hP hAB y
    | succ n ih =>
      intro y; rw [hitWithin_succ]; split_ifs with hy hy'
      · exact (hh.one y hy).ge
      · exact (hh.zero y hy').ge
      · rw [hh.harmonic y hy hy']; exact hP.step_mono ih y
  have hrem : ∀ n y, h y - hitWithin P A B n y ≤ survival P (A ∪ B) n y := by
    intro n
    induction n with
    | zero =>
      intro y; rw [hitWithin_zero, survival_zero]; split_ifs with hy
      · rw [hh.one y hy, sub_self]; exact zero_le_one
      · rw [sub_zero]; exact hh.le_one hP hAB y
    | succ n ih =>
      intro y; rw [hitWithin_succ, survival_succ]
      by_cases hy : y ∈ A
      · rw [if_pos hy, if_pos (mem_union_left _ hy), hh.one y hy, sub_self]
      by_cases hy' : y ∈ B
      · rw [if_neg hy, if_pos hy', if_pos (mem_union_right _ hy'), hh.zero y hy', sub_self]
      · rw [if_neg hy, if_neg hy', if_neg (by simp [hy, hy']), hh.harmonic y hy hy', ← step_sub]
        exact hP.step_mono ih y
  refine ⟨?_, fun c hc => ?_⟩
  · rintro _ ⟨n, rfl⟩; exact hle n x
  · by_contra hlt
    obtain ⟨n, hn⟩ := Archimedean.arch (w x) (sub_pos.2 (not_le.1 hlt))
    have h1 : h x - c ≤ survival P (A ∪ B) (n + 1) x :=
      (sub_le_sub_left (hc ⟨n + 1, rfl⟩) _).trans (hrem (n + 1) x)
    have h2 := (nsmul_le_nsmul_right h1 (n + 1)).trans (hw.nsmul_survival_le hP hAB (n + 1) x)
    rw [succ_nsmul] at h2
    linarith [sub_pos.2 (not_le.1 hlt)]

/-! ### Green's identity -/

omit [DecidableEq Γ] [IsStrictOrderedRing R] in
/-- **Green's identity.** -/
theorem green (hμ : IsReversible P μ) (f g : Γ → R) :
    ∑ x, μ x * (f x * (g x - step P g x)) = ∑ x, μ x * (g x * (f x - step P f x)) := by
  have h1 : ∑ x, μ x * (f x * step P g x) = ∑ x, μ x * (g x * step P f x) := by
    simp only [step, mul_sum]
    rw [sum_comm]
    exact sum_congr rfl fun x _ => sum_congr rfl fun y _ => by
      linear_combination f y * g x * hμ.symm y x
  simp only [mul_sub, sum_sub_distrib, h1]
  congr 1
  exact sum_congr rfl fun x _ => by ring

omit [IsStrictOrderedRing R] in
/-- **The mean exit time.** With `h` the potential of `x` against `J`, so that `1 - step P h x` is
the probability of reaching `J` before returning to `x`, the mean time from `x` to `J` times that
probability is the weight of `h` relative to `x`. -/
theorem mul_meanTime (hμ : IsReversible P μ) {x : Γ} (hh : IsPotential P {x} J h)
    (hw : IsMeanTime P J w) : μ x * (1 - step P h x) * w x = ∑ y, μ y * h y := by
  have h1 := green hμ w h
  rw [sum_eq_single x] at h1
  · rw [hh.one x (mem_singleton_self x)] at h1
    rw [mul_assoc, mul_comm (1 - step P h x), h1]
    refine sum_congr rfl fun y _ => ?_
    by_cases hy : y ∈ J
    · rw [hh.zero y hy]; ring
    · rw [hw.first_step y hy]; ring
  · intro y _ hy
    by_cases hyJ : y ∈ J
    · rw [hw.zero y hyJ]; ring
    · rw [hh.sub_step (by simp [hy, hyJ])]; ring
  · exact fun h => absurd (mem_univ x) h

omit [IsStrictOrderedRing R] in
/-- **Symmetry**: with `h` and `f` the potentials of `x` and of `m` against `J`,
`μ x ℙˣ[τ_J < τ_x] f x = μ m ℙᵐ[τ_J < τ_m] h m`. -/
theorem capacity_symm (hμ : IsReversible P μ) {x m : Γ} {f : Γ → R}
    (hh : IsPotential P {x} J h) (hf : IsPotential P {m} J f) :
    μ x * (1 - step P h x) * f x = μ m * (1 - step P f m) * h m := by
  have key : ∀ {x m : Γ} {h f : Γ → R}, IsPotential P {x} J h → IsPotential P {m} J f →
      ∑ y, μ y * (f y * (h y - step P h y)) = μ x * (1 - step P h x) * f x := by
    intro x m h f hh hf
    rw [sum_eq_single x]
    · rw [hh.one x (mem_singleton_self x)]; ring
    · intro y _ hy
      by_cases hyJ : y ∈ J
      · rw [hf.zero y hyJ]; ring
      · rw [hh.sub_step (by simp [hy, hyJ])]; ring
    · exact fun h => absurd (mem_univ x) h
  rw [← key hh hf, ← key hf hh, green hμ]

/-- The probability of reaching `x` before `J` from `m` is small when `m` leaves for `J` more easily
than `x` does. -/
theorem potential_mul_escape_le (hP : IsChain P) (hμ : IsReversible P μ) {x m : Γ} {f : Γ → R}
    (hh : IsPotential P {x} J h) (hf : IsPotential P {m} J f) :
    μ m * (1 - step P f m) * h m ≤ μ x * (1 - step P h x) := by
  rw [← capacity_symm hμ hh hf]
  have hle : ∀ {z : Γ} {g : Γ → R}, IsPotential P {z} J g → ∀ y, g y ≤ 1 := fun {z g} hg =>
    hg.le_one hP ⟨z, by simp⟩
  have h1 : step P h x ≤ 1 := (hP.step_mono (hle hh) x).trans_eq (hP.step_const 1 x)
  exact mul_le_of_le_one_right (mul_nonneg (hμ.pos x).le (sub_nonneg.2 h1)) (hle hf x)

omit [IsStrictOrderedRing R] in
/-- **Reversal**: the paths from `x` to `y` that avoid `J`, `x` and `y` in between have the same
weight as the reversed ones. -/
theorem reversal (hμ : IsReversible P μ) {x y : Γ} {g f : Γ → R} (hxy : x ≠ y) (hxJ : x ∉ J)
    (hyJ : y ∉ J) (hg : IsPotential P {x} (insert y J) g) (hf : IsPotential P {y} (insert x J) f) :
    μ x * step P f x = μ y * step P g y := by
  have key : ∀ {a b : Γ} {u v : Γ → R}, a ≠ b → a ∉ J → IsPotential P {a} (insert b J) u →
      IsPotential P {b} (insert a J) v →
      ∑ z, μ z * (u z * (v z - step P v z)) = -(μ a * step P v a) := by
    intro a b u v hab haJ hu hv
    rw [sum_eq_single a]
    · rw [hu.one a (mem_singleton_self a), hv.zero a (mem_insert_self _ _)]; ring
    · intro z _ hz
      by_cases hzb : z ∈ insert b J
      · rw [hu.zero z hzb]; ring
      · rw [mem_insert, not_or] at hzb
        rw [hv.sub_step (by simp [hz, hzb])]; ring
    · exact fun h => absurd (mem_univ a) h
  have h3 := green hμ g f
  rw [key hxy hxJ hg hf, key hxy.symm hyJ hf hg] at h3
  exact neg_injective h3

/-- A point `y` from which `x` is reached easily, avoiding `J` and without returning to `y`, rarely
reaches `J` before `x`. Here `g` is the potential of `x` against `J` and `y`. -/
theorem one_sub_potential_le (hP : IsChain P) (hμ : IsReversible P μ) {x y : Γ} {g f : Γ → R}
    (hxJ : x ∉ J) (hyx : y ≠ x) (hh : IsPotential P {x} J h)
    (hg : IsPotential P {x} (insert y J) g) (hf : IsPotential P {y} (insert x (J.erase y)) f) :
    μ y * step P g y * (1 - h y) ≤ μ x * (1 - step P h x) := by
  have hk := hh.one_sub hP
  have hh1 := hh.le_one hP ⟨x, by simp⟩
  -- the potential of `J` against `x` dominates its value at `y` times the potential of `y`
  have hle : ∀ z, (1 - h y) * f z ≤ 1 - h z := by
    refine le_of_step hP (C := insert y (insert x J)) ⟨y, mem_insert_self _ _⟩ ?_ ?_
    · intro z hz
      simp only [mem_insert, not_or] at hz
      rw [step_mul, ← mul_sub, hf.sub_step (by simp [hz]), mul_zero, hk.sub_step (by simp [hz])]
    · intro z hz
      by_cases hzy : z = y
      · rw [hzy, hf.one y (mem_singleton_self y), mul_one]
      · rw [hf.zero z (by simpa [hzy] using hz), mul_zero]
        exact sub_nonneg.2 (hh1 z)
  have h1 := hP.step_mono hle x
  rw [step_mul, step_sub, hP.step_const] at h1
  have h2 := reversal (J := J.erase y) hμ hyx.symm (fun h => hxJ (mem_of_mem_erase h))
    (notMem_erase y J) (by
      rwa [show insert y (J.erase y) = insert y J by ext z; by_cases h : z = y <;> simp [h]]) hf
  calc μ y * step P g y * (1 - h y) = μ x * ((1 - h y) * step P f x) := by rw [← h2]; ring
    _ ≤ μ x * (1 - step P h x) := mul_le_mul_of_nonneg_left h1 (hμ.pos x).le

/-- From a point outside `J` the set `J` is reached before returning with positive
probability. -/
theorem escape_pos (hP : IsChain P) (hμ : IsReversible P μ) {x : Γ}
    (hh : IsPotential P {x} J h) (hw : IsMeanTime P J w) : 0 < 1 - step P h x := by
  have hne : ({x} ∪ J : Finset Γ).Nonempty := ⟨x, by simp⟩
  have h1 : 0 ≤ 1 - step P h x := by
    have := (hP.step_mono (hh.le_one hP hne) x).trans_eq (hP.step_const 1 x)
    linarith
  refine lt_of_le_of_ne h1 fun h0 => ?_
  have h2 := mul_meanTime hμ hh hw
  rw [← h0, mul_zero, zero_mul] at h2
  have h3 : μ x * h x ≤ ∑ y, μ y * h y := single_le_sum (f := fun y => μ y * h y)
    (fun y _ => mul_nonneg (hμ.pos y).le (hh.nonneg hP hne y)) (mem_univ x)
  rw [← h2, hh.one x (mem_singleton_self x), mul_one] at h3
  exact absurd (hμ.pos x) (not_lt.2 h3)

end Potential

end MathlibExt.ReversibleChain

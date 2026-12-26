/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.ReversibleChainPotential

/-!
# The exit time of a metastable chain is nearly geometric

Let `h` be the potential of `x` against `J`, let `T` be the mean of `h` summed over the time before
`J`, from `x`, and let `W` bound the mean time to reach `x` or `J`. `exponential_law` proves, for
every `n`, that the probability of not reaching `J` in `n` steps from `x` lies between
`(1 - 1 / T) ^ n / (1 + W / T)` and `(1 - 1 / T) ^ n + W / T + ε`, where `ε μ x = ∑ μ h (1 - h)`. By
`valley_bounds` the last error is small for a metastable point. The errors do not depend on `n`.

The proof uses no spectral theory. The chain that is killed in `J` takes the function `f` with
`f - P f = h` to `(1 - 1 / T) f` up to `W / T`, and reversibility bounds the probability of being
away from the valley of `x`.

-- Ref: [bovier-eckhoff-gayrard-klein2002] A. Bovier, M. Eckhoff, V. Gayrard, M. Klein,
--      Metastability and low lying spectra in reversible Markov chains, Commun. Math. Phys. 228
--      (2002), 219–255, Theorem 1.3 (iv).
-/

set_option autoImplicit false

namespace MathlibExt.ReversibleChain

open Finset

variable {Γ R : Type*} [Fintype Γ] [DecidableEq Γ] [CommRing R] {P : Γ → Γ → R} {μ : Γ → R}
  {J : Finset Γ}

/-- One step of the chain that is killed in `J`. -/
def killed (P : Γ → Γ → R) (J : Finset Γ) (f : Γ → R) (y : Γ) : R := if y ∈ J then 0 else step P f y

theorem killed_add (f g : Γ → R) :
    killed P J (fun y => f y + g y) = fun y => killed P J f y + killed P J g y := by
  funext y; simp only [killed]; split_ifs
  · rw [add_zero]
  · exact step_add f g y

theorem killed_mul (c : R) (f : Γ → R) :
    killed P J (fun y => c * f y) = fun y => c * killed P J f y := by
  funext y; simp only [killed]; split_ifs
  · rw [mul_zero]
  · exact step_mul c f y

theorem iterate_killed_add (n : ℕ) (f g : Γ → R) : (killed P J)^[n] (fun y => f y + g y) =
    fun y => (killed P J)^[n] f y + (killed P J)^[n] g y := by
  induction n generalizing f g with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply, killed_add, ih]; rfl

theorem iterate_killed_mul (n : ℕ) (c : R) (f : Γ → R) : (killed P J)^[n] (fun y => c * f y) =
    fun y => c * (killed P J)^[n] f y := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply, killed_mul, ih]; rfl

variable [LinearOrder R]

/-- The probability of not reaching `J` in `n` steps. -/
theorem survival_eq_iterate (hP : IsChain P) (n : ℕ) :
    survival P J (n + 1) = (killed P J)^[n] fun y => if y ∈ J then 0 else 1 := by
  induction n with
  | zero =>
    funext y
    rw [survival_succ]
    simp only [Function.iterate_zero, id]
    split_ifs
    · rfl
    · exact hP.step_const 1 y
  | succ n ih =>
    rw [Function.iterate_succ_apply', ← ih]
    funext y
    rw [survival_succ]; rfl

/-- The killed chain is symmetric for the weights. -/
theorem sum_mul_iterate_killed (hμ : IsReversible P μ) (n : ℕ) {a b : Γ → R}
    (ha : ∀ y ∈ J, a y = 0) (hb : ∀ y ∈ J, b y = 0) :
    ∑ y, μ y * (a y * (killed P J)^[n] b y) = ∑ y, μ y * ((killed P J)^[n] a y * b y) := by
  induction n generalizing b with
  | zero => rfl
  | succ n ih =>
    have h0 : ∀ y ∈ J, killed P J b y = 0 := fun y hy => if_pos hy
    have h1 : ∀ y ∈ J, (killed P J)^[n] a y = 0 := fun y hy => by
      cases n with
      | zero => exact ha y hy
      | succ n => rw [Function.iterate_succ_apply']; exact if_pos hy
    rw [Function.iterate_succ_apply, ih h0, Function.iterate_succ_apply']
    set c := (killed P J)^[n] a
    have h2 : ∀ {c b : Γ → R}, (∀ y ∈ J, c y = 0) →
        ∑ y, μ y * (c y * killed P J b y) = ∑ y, ∑ z, μ y * P y z * (c y * b z) := fun hc =>
      sum_congr rfl fun y _ => by
        by_cases hy : y ∈ J
        · simp [hc y hy]
        · rw [killed, if_neg hy, step, mul_sum, mul_sum]
          exact sum_congr rfl fun z _ => by ring
    calc ∑ y, μ y * (c y * killed P J b y) = ∑ y, ∑ z, μ y * P y z * (c y * b z) := h2 h1
      _ = ∑ y, ∑ z, μ y * P y z * (b y * c z) := by
          rw [sum_comm]
          exact sum_congr rfl fun y _ => sum_congr rfl fun z _ => by rw [hμ.symm]; ring
      _ = ∑ y, μ y * (b y * killed P J c y) := (h2 hb).symm
      _ = _ := sum_congr rfl fun y _ => by ring

variable [IsStrictOrderedRing R]

theorem killed_mono (hP : IsChain P) {f g : Γ → R} (h : ∀ y, f y ≤ g y) (y : Γ) :
    killed P J f y ≤ killed P J g y := by
  simp only [killed]; split_ifs
  · exact le_rfl
  · exact hP.step_mono h y

theorem iterate_killed_mono (hP : IsChain P) (n : ℕ) {f g : Γ → R} (h : ∀ y, f y ≤ g y) (y : Γ) :
    (killed P J)^[n] f y ≤ (killed P J)^[n] g y := by
  induction n generalizing f g with
  | zero => exact h y
  | succ n ih => exact ih (killed_mono hP h)

/-- **The exit time is nearly geometric.** Let `h` be the potential of `x` against `J`, let `f` be
the mean of `h` summed over the time before `J`, let `W` bound the mean time to reach `x` or `J`,
and let `κ = 1 / f x`. The probability of not reaching `J` in `n` steps from `x` is `(1 - κ) ^ n` up
to errors that do not depend on `n`. -/
theorem exponential_law (hP : IsChain P) (hμ : IsReversible P μ) {x : Γ} (hJ : J.Nonempty)
    {h f v : Γ → R} (hh : IsPotential P {x} J h) (hf0 : ∀ y ∈ J, f y = 0)
    (hf : ∀ y, y ∉ J → f y - step P f y = h y) (hv : IsMeanTime P (insert x J) v) {W κ ε : R}
    (hW : ∀ y, v y ≤ W) (hκ : κ * f x = 1) (hε : ∑ y, μ y * (h y * (1 - h y)) ≤ ε * μ x) (n : ℕ) :
    (1 - κ) ^ n ≤ (1 + κ * W) * survival P J (n + 1) x ∧
      survival P J (n + 1) x ≤ (1 - κ) ^ n + κ * W + ε := by
  have hne : ({x} ∪ J : Finset Γ).Nonempty := ⟨x, by simp⟩
  have hne' : (insert x J).Nonempty := ⟨x, mem_insert_self x J⟩
  have hh0 := hh.nonneg hP hne
  have hh1 := hh.le_one hP hne
  have hhx : h x = 1 := hh.one x (mem_singleton_self x)
  have hxJ : x ∉ J := fun hx => by
    have := hh.zero x hx
    rw [hhx] at this
    exact one_ne_zero this
  set T := f x with hT
  have hv0 := hv.nonneg hP hne'
  have hW0 : 0 ≤ W := (hv0 x).trans (hW x)
  have hf1 : ∀ y, 0 ≤ f y := nonneg_of_superharmonic hP hJ
    (fun y hy => by linarith [hf y hy, hh0 y]) fun y hy => (hf0 y hy).ge
  have hT1 : 1 ≤ T := by
    have h1 := hf x hxJ
    have h2 := (hP.step_const 0 x).symm.trans_le (hP.step_mono hf1 x)
    rw [hhx] at h1
    linarith
  have hκ0 : 0 ≤ κ := by
    by_contra! hneg
    have := mul_neg_of_neg_of_pos hneg (zero_lt_one.trans_le hT1)
    linarith
  have hκ1 : κ ≤ 1 := (le_mul_of_one_le_right hκ0 hT1).trans_eq hκ
  have hρ : 0 ≤ 1 - κ := sub_nonneg.2 hκ1
  -- `f` is `T h` up to `W`
  have hgs : ∀ y, y ∉ insert x J →
      (f y - T * h y) - step P (fun z => f z - T * h z) y = h y := fun y hy => by
    rw [mem_insert, not_or] at hy
    have h1 := hh.sub_step (x := y) (by simp [hy.1, hy.2])
    rw [step_sub, step_mul]
    linear_combination hf y hy.2 - T * h1
  have hgz : ∀ y ∈ insert x J, f y - T * h y = 0 := fun y hy => by
    rcases mem_insert.1 hy with rfl | hy
    · rw [hhx]; ring
    · rw [hf0 y hy, hh.zero y hy]; ring
  have hg0 : ∀ y, 0 ≤ f y - T * h y := nonneg_of_superharmonic hP hne'
    (fun y hy => by linarith [hgs y hy, hh0 y]) fun y hy => (hgz y hy).ge
  have hgW : ∀ y, f y - T * h y ≤ W := fun y => by
    refine (le_of_step hP hne' (f := fun y => f y - T * h y) (g := v) (fun z hz => ?_)
      (fun z hz => ?_) y).trans (hW y)
    · linarith [hgs z hz, hh1 z, hv.first_step z hz]
    · exact (hgz z hz).trans_le (hv.zero z hz).ge
  -- the killed chain multiplies `f` by `1 - κ`, up to `κ W`
  have hkf : ∀ y, killed P J f y = (1 - κ) * f y + κ * (f y - T * h y) := fun y => by
    have h1 : killed P J f y = f y - h y := by
      simp only [killed]; split_ifs with hy
      · rw [hf0 y hy, hh.zero y hy, sub_zero]
      · linarith [hf y hy]
    rw [h1]
    linear_combination h y * hκ
  have hlow : ∀ n y, (1 - κ) ^ n * f y ≤ (killed P J)^[n] f y := by
    intro n
    induction n with
    | zero => intro y; simp
    | succ n ih =>
      intro y
      rw [Function.iterate_succ_apply']
      refine le_trans ?_ (killed_mono hP ih y)
      rw [killed_mul]
      calc (1 - κ) ^ (n + 1) * f y = (1 - κ) ^ n * ((1 - κ) * f y) := by ring
        _ ≤ _ := mul_le_mul_of_nonneg_left (by
          rw [hkf]; linarith [mul_nonneg hκ0 (hg0 y)]) (pow_nonneg hρ n)
  have hhigh : ∀ n y, (killed P J)^[n] f y ≤ (1 - κ) ^ n * f y + W * (1 - (1 - κ) ^ n) := by
    intro n
    induction n with
    | zero => intro y; simp
    | succ n ih =>
      intro y
      have hpn := pow_nonneg hρ n
      have ha : 0 ≤ W * (1 - (1 - κ) ^ n) :=
        mul_nonneg hW0 (sub_nonneg.2 (pow_le_one₀ hρ (by linarith)))
      rw [Function.iterate_succ_apply']
      refine (killed_mono hP ih y).trans ?_
      rw [killed_add, killed_mul]
      have h1 : killed P J (fun _ => W * (1 - (1 - κ) ^ n)) y ≤ W * (1 - (1 - κ) ^ n) := by
        simp only [killed]; split_ifs
        · exact ha
        · exact (hP.step_const _ y).le
      have h2 := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left (hgW y) hκ0) hpn
      simp only [hkf]
      calc _ ≤ (1 - κ) ^ n * ((1 - κ) * f y + κ * (f y - T * h y)) + W * (1 - (1 - κ) ^ n) := by
            linarith
        _ ≤ _ := by rw [pow_succ]; linarith
  -- being away from the valley
  let b : Γ → R := fun y => (if y ∈ J then 0 else 1) - h y
  have hb0 : ∀ y ∈ J, b y = 0 := fun y hy => by simp [b, hy, hh.zero y hy]
  have haway : (killed P J)^[n] b x ≤ ε := by
    let a : Γ → R := fun y => if y = x then 1 else 0
    have ha0 : ∀ y ∈ J, a y = 0 := fun y hy => if_neg fun h' : y = x => hxJ (h' ▸ hy)
    have hah : ∀ n y, (killed P J)^[n] a y ≤ h y := by
      intro n
      induction n with
      | zero =>
        intro y
        simp only [Function.iterate_zero, id, a]
        split_ifs with hy
        · rw [hy, hhx]
        · exact hh0 y
      | succ n ih =>
        intro y
        rw [Function.iterate_succ_apply']
        refine (killed_mono hP ih y).trans ?_
        simp only [killed]
        split_ifs with hy
        · exact hh0 y
        · by_cases hyx : y = x
          · rw [hyx, hhx]; exact (hP.step_mono hh1 x).trans_eq (hP.step_const 1 x)
          · exact (hh.harmonic y (by simpa using hyx) hy).ge
    have h1 := sum_mul_iterate_killed hμ n ha0 hb0
    have h2 : ∑ y, μ y * (a y * (killed P J)^[n] b y) = μ x * (killed P J)^[n] b x := by
      simp [a]
    refine le_of_mul_le_mul_right ?_ (hμ.pos x)
    rw [mul_comm, ← h2, h1]
    refine (sum_le_sum fun y _ => ?_).trans hε
    refine mul_le_mul_of_nonneg_left ?_ (hμ.pos y).le
    by_cases hy : y ∈ J
    · rw [hb0 y hy, hh.zero y hy]; simp
    · have h3 : b y = 1 - h y := by simp [b, hy]
      rw [h3]
      exact mul_le_mul_of_nonneg_right (hah n y) (sub_nonneg.2 (hh1 y))
  have hpow := pow_nonneg hρ n
  rw [survival_eq_iterate hP]
  constructor
  · have h1 : ∀ y, f y ≤ (T + W) * (if y ∈ J then 0 else 1) := fun y => by
      split_ifs with hy
      · rw [hf0 y hy, mul_zero]
      · linarith [hgW y, mul_le_mul_of_nonneg_left (hh1 y) (zero_le_one.trans hT1)]
    have h2 := (hlow n x).trans (iterate_killed_mono hP n h1 x)
    rw [iterate_killed_mul] at h2
    have h3 := mul_le_mul_of_nonneg_left h2 hκ0
    calc (1 - κ) ^ n = κ * ((1 - κ) ^ n * f x) := by linear_combination -(1 - κ) ^ n * hκ
      _ ≤ _ := h3
      _ = _ := by linear_combination ((killed P J)^[n] (fun y => if y ∈ J then 0 else 1) x) * hκ
  · have hsplit : (fun y => if y ∈ J then (0 : R) else 1) = fun y => h y + b y :=
      funext fun y => by simp [b]
    have h1 : ∀ y, T * h y ≤ f y := fun y => by linarith [hg0 y]
    have h2 := (iterate_killed_mono hP n h1 x).trans (hhigh n x)
    rw [iterate_killed_mul] at h2
    have h3 := mul_le_mul_of_nonneg_left h2 hκ0
    have h4 : κ * (T * (killed P J)^[n] h x) = (killed P J)^[n] h x := by
      linear_combination ((killed P J)^[n] h x) * hκ
    have h5 : κ * ((1 - κ) ^ n * f x + W * (1 - (1 - κ) ^ n)) =
        (1 - κ) ^ n + κ * W - κ * W * (1 - κ) ^ n := by
      linear_combination (1 - κ) ^ n * hκ
    rw [h4, h5] at h3
    rw [hsplit, iterate_killed_add]
    linarith [mul_nonneg (mul_nonneg hκ0 hW0) hpow]

end MathlibExt.ReversibleChain

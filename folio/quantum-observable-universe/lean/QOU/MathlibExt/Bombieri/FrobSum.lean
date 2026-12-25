import QOU.MathlibExt.Bombieri.PoleOrders

/-!
# Bombieri, step 5: the Frobenius sum does not vanish

If the `uⱼ` have pole orders `j ≤ m` at `v` and `q₀ m < Q`, then `Σ uⱼ ^ q₀ yⱼ ^ Q` vanishes
only when every `yⱼ` does: the orders `-q₀ j + Q ord yⱼ` of its terms are distinct.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

variable {R K : Type*} [CommRing R] [IsDedekindDomain R] [Field K] [Algebra R K]
  [IsFractionRing R K]

theorem rest_ord {ι : Type*} [DecidableEq ι] (v : HeightOneSpectrum R) (w : ι → K) (a : ℤ)
    (t : Finset ι) (h : ∀ i ∈ t, w i ≠ 0 → a < ord K v (w i)) :
    (∑ i ∈ t, w i) = 0 ∨ a < ord K v (∑ i ∈ t, w i) := by
  induction t using Finset.induction_on with
  | empty => left; simp
  | insert b t hb ih =>
    rw [Finset.sum_insert hb]
    have ih := ih fun i hi => h i (Finset.mem_insert_of_mem hi)
    have hbw := h b (Finset.mem_insert_self b t)
    by_cases hb0 : w b = 0
    · rw [hb0, zero_add]; exact ih
    by_cases hne : ∑ i ∈ t, w i = 0
    · rw [hne, add_zero]; exact Or.inr (hbw hb0)
    rcases ih with ih | ih
    · exact absurd ih hne
    by_cases hs : w b + ∑ i ∈ t, w i = 0
    · exact Or.inl hs
    right
    have := min_le_ord_add v hb0 hne hs
    have := hbw hb0
    omega

theorem sum_ne_zero_of_unique_min {ι : Type*} [DecidableEq ι] (v : HeightOneSpectrum R)
    (s : Finset ι) (w : ι → K) {i₀ : ι} (hi₀ : i₀ ∈ s) (h0 : w i₀ ≠ 0)
    (h : ∀ i ∈ s, i ≠ i₀ → w i ≠ 0 → ord K v (w i₀) < ord K v (w i)) :
    ∑ i ∈ s, w i ≠ 0 := by
  rw [← Finset.add_sum_erase s w hi₀]
  rcases rest_ord v w (ord K v (w i₀)) (s.erase i₀) (fun i hi => h i (Finset.mem_of_mem_erase hi)
    (Finset.ne_of_mem_erase hi)) with hr | hr
  · rwa [hr, add_zero]
  · intro hs
    have : ∑ i ∈ s.erase i₀, w i = -w i₀ := eq_neg_of_add_eq_zero_right hs
    rw [this, ord_neg] at hr
    exact lt_irrefl _ hr

/-- **The Frobenius sum is nonzero.** -/
theorem frobSum_ne_zero (v : HeightOneSpectrum R) {q₀ Q m : ℕ} (hq₀ : 1 ≤ q₀) (hm : q₀ * m < Q)
    (J : Finset ℕ) (hJ : ∀ j ∈ J, j ≤ m) (u : ℕ → K)
    (hu : ∀ j ∈ J, u j ≠ 0 ∧ ord K v (u j) = -j) (y : ℕ → K) (hy : ∃ j ∈ J, y j ≠ 0) :
    ∑ j ∈ J, u j ^ q₀ * y j ^ Q ≠ 0 := by
  have hQ : 0 < Q := by omega
  set S : Set ℕ := {j | j ∈ J ∧ y j ≠ 0}
  have hS : S.Nonempty := by
    obtain ⟨j, hj, hyj⟩ := hy; exact ⟨j, hj, hyj⟩
  have hSfin : S.Finite := J.finite_toSet.subset fun j hj => hj.1
  have hw : ∀ j ∈ J, y j ≠ 0 → u j ^ q₀ * y j ^ Q ≠ 0 := fun j hj hyj =>
    mul_ne_zero (pow_ne_zero _ (hu j hj).1) (pow_ne_zero _ hyj)
  have hord : ∀ j ∈ J, y j ≠ 0 →
      ord K v (u j ^ q₀ * y j ^ Q) = -(q₀ * j : ℤ) + Q * ord K v (y j) := by
    intro j hj hyj
    rw [ord_mul v (pow_ne_zero _ (hu j hj).1) (pow_ne_zero _ hyj), ord_pow, ord_pow,
      (hu j hj).2]; ring
  obtain ⟨i₀, hi₀, hmin⟩ := Set.exists_min_image S (fun j => ord K v (u j ^ q₀ * y j ^ Q)) hSfin hS
  obtain ⟨hi₀J, hyi₀⟩ := hi₀
  refine sum_ne_zero_of_unique_min v J _ hi₀J (hw i₀ hi₀J hyi₀) fun i hi hne hwi => ?_
  have hyi : y i ≠ 0 := by rintro h; apply hwi; simp [h, zero_pow hQ.ne']
  have hle := hmin i ⟨hi, hyi⟩
  refine lt_of_le_of_ne hle fun heq => hne ?_
  rw [hord i hi hyi, hord i₀ hi₀J hyi₀] at heq
  have hdvd : (Q : ℤ) ∣ (q₀ : ℤ) * ((i : ℤ) - i₀) :=
    ⟨ord K v (y i) - ord K v (y i₀), by linarith⟩
  have hi_le := hJ i hi
  have hi₀_le := hJ i₀ hi₀J
  have habs : |(q₀ : ℤ) * ((i : ℤ) - i₀)| < Q := by
    rw [abs_lt]
    constructor <;> nlinarith
  have h0 := Int.eq_zero_of_abs_lt_dvd hdvd habs
  rcases mul_eq_zero.1 h0 with h | h
  · omega
  · omega

end RiemannRoch

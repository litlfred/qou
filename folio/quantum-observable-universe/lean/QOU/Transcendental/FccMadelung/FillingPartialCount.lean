import QOU.Transcendental.Radial.BallCountLittleO
import QOU.Core.FccBallCoulombLimit

/-!
# Inside its radius a ball filling is the ball

For `0 ≤ r < √N` the nonzero sites of `P` with `|a| ≤ r` are exactly the nonzero FCC sites of the
ball of radius `r`.

Archimedean step: T3 filling_partial_count
-/

open Real Finset MeasureTheory
open QOU.Nuclear.FccBallCoulombLimit QOU.Radial

namespace QOU.FccMadelung



set_option maxHeartbeats 16000000 in
/-- **Below its radius a ball filling counts like the ball:** `#{a ∈ P, a ≠ 0, |a| ≤ r}` is the
ball count at `r` minus one. -/
theorem filling_partial_count (P : Finset Site) (hF : ∀ x ∈ P, IsFcc x) (N : ℤ)
    (hlt : ∀ x, IsFcc x → normSq x < N → x ∈ P) (r : ℝ) (hr0 : 0 ≤ r) (hrN : r < √(N : ℝ)) :
    ((P.filter (fun a : Site => a ≠ 0 ∧
        √((a.1 : ℝ) ^ 2 + (a.2.1 : ℝ) ^ 2 + (a.2.2 : ℝ) ^ 2) ≤ r)).card : ℝ) =
    (∑ x ∈ Ioc (2 * -((⌈r⌉₊ + 1 : ℕ) : ℤ)) (2 * ((⌈r⌉₊ + 1 : ℕ) : ℤ)),
      ∑ y ∈ Ioc (2 * -((⌈r⌉₊ + 1 : ℕ) : ℤ)) (2 * ((⌈r⌉₊ + 1 : ℕ) : ℤ)),
        ∑ z ∈ Ioc (2 * -((⌈r⌉₊ + 1 : ℕ) : ℤ)) (2 * ((⌈r⌉₊ + 1 : ℕ) : ℤ)),
          (if (x + y + z) % 2 = 0 ∧ √((x : ℝ) ^ 2 + (y : ℝ) ^ 2 + (z : ℝ) ^ 2) ≤ r
            then (1 : ℝ) else 0)) - 1 := by
  have box_eq_card : ∀ (R : ℝ) (K : ℕ), (∑ x ∈ Ioc (2 * -(K : ℤ)) (2 * (K : ℤ)), ∑ y ∈ Ioc (2 * -(K : ℤ)) (2 * (K : ℤ)), ∑ z ∈ Ioc (2 * -(K : ℤ)) (2 * (K : ℤ)), (if (x + y + z) % 2 = 0 ∧ √((x : ℝ) ^ 2 + (y : ℝ) ^ 2 + (z : ℝ) ^ 2) ≤ R then (1 : ℝ) else 0)) = (((Ioc (2 * -(K : ℤ)) (2 * (K : ℤ))) ×ˢ ((Ioc (2 * -(K : ℤ)) (2 * (K : ℤ))) ×ˢ (Ioc (2 * -(K : ℤ)) (2 * (K : ℤ))))).filter (fun p : Site => (p.1 + p.2.1 + p.2.2) % 2 = 0 ∧ √((p.1 : ℝ) ^ 2 + (p.2.1 : ℝ) ^ 2 + (p.2.2 : ℝ) ^ 2) ≤ R)).card := by
    intro R K
    rw [Finset.natCast_card_filter, Finset.sum_product]
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [Finset.sum_product]
  rw [box_eq_card]
  set g : Site → ℝ := fun a => √((a.1 : ℝ) ^ 2 + (a.2.1 : ℝ) ^ 2 + (a.2.2 : ℝ) ^ 2) with hg
  set B := Ioc (2 * -((⌈r⌉₊ + 1 : ℕ) : ℤ)) (2 * ((⌈r⌉₊ + 1 : ℕ) : ℤ)) with hB
  have hNpos : (0 : ℝ) < N := by
    by_contra h
    have : √(N : ℝ) = 0 := Real.sqrt_eq_zero'.2 (not_lt.1 h)
    linarith
  have hbox : ∀ a : ℤ, (a : ℝ) ^ 2 ≤ r ^ 2 → a ∈ B := by
    intro a ha
    have h1 : |(a : ℝ)| ≤ r := by
      have := Real.abs_le_sqrt ha; rwa [Real.sqrt_sq hr0] at this
    have h2 : r ≤ (⌈r⌉₊ : ℝ) := Nat.le_ceil _
    have h3 := abs_le.1 (h1.trans h2)
    have hlo : (2 * -((⌈r⌉₊ + 1 : ℕ) : ℝ)) < (a : ℝ) := by push_cast; linarith
    have hhi : (a : ℝ) ≤ 2 * ((⌈r⌉₊ + 1 : ℕ) : ℝ) := by push_cast; linarith
    rw [hB, Finset.mem_Ioc]
    exact ⟨by exact_mod_cast hlo, by exact_mod_cast hhi⟩
  have heq : (B ×ˢ (B ×ˢ B)).filter (fun p : Site =>
      (p.1 + p.2.1 + p.2.2) % 2 = 0 ∧ g p ≤ r) = P.filter (fun a => g a ≤ r) := by
    ext p
    simp only [Finset.mem_filter, Finset.mem_product]
    constructor
    · rintro ⟨-, hpar, hpr⟩
      refine ⟨hlt p (Int.even_iff.2 hpar) ?_, hpr⟩
      have h1 : g p < √(N : ℝ) := lt_of_le_of_lt hpr hrN
      have h2 := (Real.sqrt_lt_sqrt_iff (by positivity)).1 h1
      have : ((normSq p : ℤ) : ℝ) < (N : ℝ) := by simp only [normSq]; push_cast; exact h2
      exact_mod_cast this
    · rintro ⟨hp, hpr⟩
      have hs : (p.1 : ℝ) ^ 2 + (p.2.1 : ℝ) ^ 2 + (p.2.2 : ℝ) ^ 2 ≤ r ^ 2 := by
        have := pow_le_pow_left₀ (Real.sqrt_nonneg _) hpr 2
        rwa [Real.sq_sqrt (by positivity)] at this
      have hp1 : (p.1 : ℝ) ^ 2 ≤ r ^ 2 := by nlinarith [sq_nonneg (p.2.1 : ℝ), sq_nonneg (p.2.2 : ℝ)]
      have hp2 : (p.2.1 : ℝ) ^ 2 ≤ r ^ 2 := by nlinarith [sq_nonneg (p.1 : ℝ), sq_nonneg (p.2.2 : ℝ)]
      have hp3 : (p.2.2 : ℝ) ^ 2 ≤ r ^ 2 := by nlinarith [sq_nonneg (p.2.1 : ℝ), sq_nonneg (p.1 : ℝ)]
      exact ⟨⟨hbox _ hp1, hbox _ hp2, hbox _ hp3⟩, Int.even_iff.1 (hF p hp), hpr⟩
  rw [heq]
  have h0P : (0 : Site) ∈ P.filter (fun a => g a ≤ r) := by
    rw [Finset.mem_filter]
    refine ⟨hlt 0 (by simp [IsFcc]) ?_, by simp [hg, hr0]⟩
    have : ((0 : ℤ) : ℝ) < N := by simpa using hNpos
    simpa [normSq] using (by exact_mod_cast this : (0 : ℤ) < N)
  have hsplit := Finset.filter_card_add_filter_neg_card_eq_card
    (s := P.filter (fun a => g a ≤ r)) (fun a : Site => a ≠ 0)
  have hone : ((P.filter (fun a => g a ≤ r)).filter (fun a : Site => ¬ a ≠ 0)) = {0} := by
    ext p; simp only [Finset.mem_filter, not_not, Finset.mem_singleton]
    constructor
    · exact fun h => h.2
    · rintro rfl; exact ⟨Finset.mem_filter.1 h0P, rfl⟩
  rw [hone, Finset.card_singleton, Finset.filter_filter] at hsplit
  have : (P.filter (fun a => g a ≤ r ∧ a ≠ 0)) = P.filter (fun a => a ≠ 0 ∧ g a ≤ r) := by
    ext p; simp only [Finset.mem_filter]; tauto
  rw [this] at hsplit
  rw [← hsplit]; push_cast; ring

end QOU.FccMadelung

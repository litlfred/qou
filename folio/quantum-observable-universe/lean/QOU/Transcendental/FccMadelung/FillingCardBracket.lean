import QOU.Transcendental.Radial.BallCountLittleO
import QOU.Core.FccBallCoulombLimit

/-!
# A ball filling is bracketed by two ball counts

A ball filling `P` with squared radius `N` holds every FCC site with `|a|² < N` and none beyond
`|a|² ≤ N`, so `#{|a| ≤ √(N − 1)} ≤ |P| ≤ #{|a| ≤ √N}`, both counts as box sums.

Archimedean step: T3 filling_card_bracket
-/

open Real Finset
open QOU.Nuclear.FccBallCoulombLimit QOU.Radial

namespace QOU.FccMadelung



set_option maxHeartbeats 16000000 in
/-- **A ball filling lies between the ball counts at `√(N − 1)` and `√N`.** -/
theorem filling_card_bracket (P : Finset Site) (hF : ∀ x ∈ P, IsFcc x) (N : ℤ) (hN1 : 1 ≤ N)
    (hle : ∀ x ∈ P, normSq x ≤ N) (hlt : ∀ x, IsFcc x → normSq x < N → x ∈ P) :
    (∑ x ∈ Ioc (2 * -((⌈√((N : ℝ) - 1)⌉₊ + 1 : ℕ) : ℤ)) (2 * ((⌈√((N : ℝ) - 1)⌉₊ + 1 : ℕ) : ℤ)),
      ∑ y ∈ Ioc (2 * -((⌈√((N : ℝ) - 1)⌉₊ + 1 : ℕ) : ℤ)) (2 * ((⌈√((N : ℝ) - 1)⌉₊ + 1 : ℕ) : ℤ)),
        ∑ z ∈ Ioc (2 * -((⌈√((N : ℝ) - 1)⌉₊ + 1 : ℕ) : ℤ)) (2 * ((⌈√((N : ℝ) - 1)⌉₊ + 1 : ℕ) : ℤ)),
          (if (x + y + z) % 2 = 0 ∧ √((x : ℝ) ^ 2 + (y : ℝ) ^ 2 + (z : ℝ) ^ 2) ≤ √((N : ℝ) - 1)
            then (1 : ℝ) else 0)) ≤ (P.card : ℝ) ∧
    (P.card : ℝ) ≤ ∑ x ∈ Ioc (2 * -((⌈√(N : ℝ)⌉₊ + 1 : ℕ) : ℤ)) (2 * ((⌈√(N : ℝ)⌉₊ + 1 : ℕ) : ℤ)),
      ∑ y ∈ Ioc (2 * -((⌈√(N : ℝ)⌉₊ + 1 : ℕ) : ℤ)) (2 * ((⌈√(N : ℝ)⌉₊ + 1 : ℕ) : ℤ)),
        ∑ z ∈ Ioc (2 * -((⌈√(N : ℝ)⌉₊ + 1 : ℕ) : ℤ)) (2 * ((⌈√(N : ℝ)⌉₊ + 1 : ℕ) : ℤ)),
          (if (x + y + z) % 2 = 0 ∧ √((x : ℝ) ^ 2 + (y : ℝ) ^ 2 + (z : ℝ) ^ 2) ≤ √(N : ℝ)
            then (1 : ℝ) else 0) := by
  have box_eq_card : ∀ (R : ℝ) (K : ℕ), (∑ x ∈ Ioc (2 * -(K : ℤ)) (2 * (K : ℤ)), ∑ y ∈ Ioc (2 * -(K : ℤ)) (2 * (K : ℤ)), ∑ z ∈ Ioc (2 * -(K : ℤ)) (2 * (K : ℤ)), (if (x + y + z) % 2 = 0 ∧ √((x : ℝ) ^ 2 + (y : ℝ) ^ 2 + (z : ℝ) ^ 2) ≤ R then (1 : ℝ) else 0)) = (((Ioc (2 * -(K : ℤ)) (2 * (K : ℤ))) ×ˢ ((Ioc (2 * -(K : ℤ)) (2 * (K : ℤ))) ×ˢ (Ioc (2 * -(K : ℤ)) (2 * (K : ℤ))))).filter (fun p : Site => (p.1 + p.2.1 + p.2.2) % 2 = 0 ∧ √((p.1 : ℝ) ^ 2 + (p.2.1 : ℝ) ^ 2 + (p.2.2 : ℝ) ^ 2) ≤ R)).card := by
    intro R K
    rw [Finset.natCast_card_filter, Finset.sum_product]
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [Finset.sum_product]
  rw [box_eq_card, box_eq_card]
  constructor
  · refine Nat.cast_le.2 (Finset.card_le_card fun p hp => ?_)
    obtain ⟨-, hpar, hs⟩ := by simpa only [Finset.mem_filter, Finset.mem_product] using hp
    have hs' : (p.1 : ℝ) ^ 2 + (p.2.1 : ℝ) ^ 2 + (p.2.2 : ℝ) ^ 2 ≤ (N : ℝ) - 1 :=
      (Real.sqrt_le_sqrt_iff (by
        have : (1 : ℝ) ≤ N := by exact_mod_cast hN1
        linarith)).1 hs
    refine hlt p (Int.even_iff.2 hpar) ?_
    have : ((normSq p : ℤ) : ℝ) ≤ (N : ℝ) - 1 := by
      simp only [normSq]; push_cast; exact hs'
    have : (normSq p : ℝ) < (N : ℝ) := by linarith
    exact_mod_cast this
  · refine Nat.cast_le.2 (Finset.card_le_card fun p hp => ?_)
    have hN : ((normSq p : ℤ) : ℝ) ≤ (N : ℝ) := by exact_mod_cast hle p hp
    simp only [normSq] at hN; push_cast at hN
    have hbox : ∀ a : ℤ, (a : ℝ) ^ 2 ≤ (N : ℝ) →
        a ∈ Ioc (2 * -((⌈√(N : ℝ)⌉₊ + 1 : ℕ) : ℤ)) (2 * ((⌈√(N : ℝ)⌉₊ + 1 : ℕ) : ℤ)) := by
      intro a ha
      have h1 : |(a : ℝ)| ≤ √(N : ℝ) := Real.abs_le_sqrt ha
      have h2 : √(N : ℝ) ≤ (⌈√(N : ℝ)⌉₊ : ℝ) := Nat.le_ceil _
      have h3 := abs_le.1 (h1.trans h2)
      have hlo : (2 * -((⌈√(N : ℝ)⌉₊ + 1 : ℕ) : ℝ)) < (a : ℝ) := by push_cast; linarith
      have hhi : (a : ℝ) ≤ 2 * ((⌈√(N : ℝ)⌉₊ + 1 : ℕ) : ℝ) := by push_cast; linarith
      rw [Finset.mem_Ioc]
      exact ⟨by exact_mod_cast hlo, by exact_mod_cast hhi⟩
    have hp1 : (p.1 : ℝ) ^ 2 ≤ (N : ℝ) := by nlinarith [sq_nonneg (p.2.1 : ℝ), sq_nonneg (p.2.2 : ℝ)]
    have hp2 : (p.2.1 : ℝ) ^ 2 ≤ (N : ℝ) := by nlinarith [sq_nonneg (p.1 : ℝ), sq_nonneg (p.2.2 : ℝ)]
    have hp3 : (p.2.2 : ℝ) ^ 2 ≤ (N : ℝ) := by nlinarith [sq_nonneg (p.2.1 : ℝ), sq_nonneg (p.1 : ℝ)]
    simp only [Finset.mem_filter, Finset.mem_product]
    exact ⟨⟨hbox _ hp1, hbox _ hp2, hbox _ hp3⟩, Int.even_iff.1 (hF p hp),
      Real.sqrt_le_sqrt hN⟩

end QOU.FccMadelung

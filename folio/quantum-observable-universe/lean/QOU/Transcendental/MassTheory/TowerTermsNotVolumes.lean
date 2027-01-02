import QOU.Transcendental.BraidsAndKnots.BraidVolume.Runs
import QOU.Transcendental.MassTheory.NegLi2qPositive

/-!
# The terms of the mass tower are not volumes of the smoothed links

The tower attaches to one letter, or to a pair of letters, of a braid word the term
`c (-Li₂^q(-x))`, with `x ≥ 0` a norm, `c = 1` for one letter and `c = z²` for two, where
`z = q³/(q² + 1)` is the Markov parameter. Keep the letters in `S` and smooth the
others. The closure of what is left has volume zero (`volume_runs`), while the term is not zero for
`x > 0` (`neg_Li2q_neg_pos`). So the term is not the volume times a factor, whatever the factor.

Archimedean step: T3 tower_terms_not_volumes

LaTeX label: `prop:short-smoothings-volume-zero`
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.TowerTermsNotVolumes

open QOU.LinkCarrier MathlibExt.CrossingChains QRogersPentagonEstimate NegLi2qPositive
  SymQIntReciprocalBound

/-- **Short smoothings have volume zero, and the tower terms are not zero.** On any number of strands:
the closure of a product of powers of distinct generators has volume zero; so has the closure of every
word with at most two letters; and for real `q > 0` and `0 < x < max(q, q⁻¹)` the series `Li₂^q(-x)`
converges absolutely and `-Li₂^q(-x)` is positive, so no `c ≠ 0` times it is a multiple of that volume. -/
theorem tower_terms_not_volumes (m : ℕ) :
    (∀ L : List (Fin m × ℤ), (L.map Prod.fst).Nodup →
      volume (close ⟨m, (L.map fun r => σ r.1 ^ r.2).prod⟩) = 0) ∧
    (∀ w : Word, w.length ≤ 2 → volume (close ⟨m, spell m w⟩) = 0) ∧
    ∀ {q x : ℝ}, 0 < q → 0 < x → x < max q q⁻¹ →
      Summable (fun n : ℕ => |(-x) ^ (n + 1) / (((n : ℝ) + 1) * symQInt q (n + 1))|) ∧
      0 < -Li2q q (-x) ∧
      ∀ (w : Word) (c ρ : ℝ), w.length ≤ 2 → c ≠ 0 →
        c * -Li2q q (-x) ≠ ρ * volume (close ⟨m, spell m w⟩) := by
  have h1 := volume_runs m
  have h2 : ∀ w : Word, w.length ≤ 2 → volume (close ⟨m, spell m w⟩) = 0 := by
    have hl : ∀ l : ℕ × Bool, letter m l = 1 ∨ ∃ (i : Fin m) (k : ℤ), letter m l = σ i ^ k := by
      rintro ⟨i, b⟩
      by_cases h : i < m
      · refine Or.inr ⟨⟨i, h⟩, if b then 1 else -1, ?_⟩
        cases b <;> simp [letter, h]
      · exact Or.inl (by simp [letter, h])
    have one : ∀ (i : Fin m) (k : ℤ), volume (close ⟨m, σ i ^ k⟩) = 0 := fun i k => by
      simpa using h1 [(i, k)] (by simp)
    intro w hw
    match w, hw with
    | [], _ => exact volume_values.2.1 m
    | [l], _ =>
      rw [show spell m [l] = letter m l by simp [spell]]
      obtain h | ⟨i, k, h⟩ := hl l
      · rw [h]; exact volume_values.2.1 m
      · rw [h]; exact one i k
    | [l, l'], _ =>
      rw [show spell m [l, l'] = letter m l * letter m l' by simp [spell]]
      obtain h | ⟨i, k, h⟩ := hl l <;> obtain h' | ⟨j, k', h'⟩ := hl l' <;> rw [h, h']
      · rw [one_mul]; exact volume_values.2.1 m
      · rw [one_mul]; exact one j k'
      · rw [mul_one]; exact one i k
      · rcases eq_or_ne i j with rfl | hij
        · rw [← zpow_add]; exact one i _
        · simpa using h1 [(i, k), (j, k')] (by simpa using hij)
  refine ⟨h1, h2, fun {q x} hq hx hxq => ?_⟩
  obtain ⟨hs, hp⟩ := neg_Li2q_neg_pos hq hx hxq
  refine ⟨hs, hp, fun w c ρ hw hc => ?_⟩
  rw [h2 w hw, mul_zero]
  exact mul_ne_zero hc hp.ne'

end QOU.Transcendental.MassTheory.TowerTermsNotVolumes

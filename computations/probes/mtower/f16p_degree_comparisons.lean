/-
F16p: the finite comparisons that make the extreme degrees of p and n exact for every colour k ≥ 1
(audit docs/audits/2026-12-01-mtower-f16p-pure-word-split.md).

Per word, from the state-sum bound and adequacy (cited, Lickorish Lemma 5.4 / Kalfagianni–Lee
Lemma degLe; convention matched exactly on all six words):
  exact:  b max 4k²+2k, min −7k²−11k;  a (diagram a′) min −7k²−11k;  c max 2k², min −5k²−9k;
          d = e max 4k²+4k, min −5k²−7k;  f max 6k²+6k.
  bounds: a max ≤ 3k²−k;  f min ≥ −5k²−5k.
p = (a+b+c+d)/4: max from d alone (`p_max_unique`), min from a and b together, equal signs
(−1)^{7k²} (`same_sign`), so no cancellation.
n = (b+d+e+f)/4: max from f alone (`n_max_unique`), min from b alone (`n_min_unique`).
-/
import Mathlib.Tactic

namespace F16p

/-- p: every other word's top degree is strictly below d's 4k²+4k. -/
theorem p_max_unique (k : ℤ) (hk : 1 ≤ k) :
    4*k^2 + 2*k < 4*k^2 + 4*k ∧ 2*k^2 < 4*k^2 + 4*k ∧ 3*k^2 - k < 4*k^2 + 4*k := by
  refine ⟨by nlinarith, by nlinarith, by nlinarith⟩

/-- p: c and d have bottom degree strictly above −7k²−11k (a and b attain it). -/
theorem p_min_others (k : ℤ) (hk : 1 ≤ k) :
    -7*k^2 - 11*k < -5*k^2 - 9*k ∧ -7*k^2 - 11*k < -5*k^2 - 7*k := by
  refine ⟨by nlinarith, by nlinarith⟩

/-- a and b have the same extreme sign (−1)^{c₊k²} with c₊ = 7 for both. -/
theorem same_sign (k : ℕ) : ((-1 : ℤ) ^ (7 * k ^ 2)) + (-1) ^ (7 * k ^ 2) ≠ 0 := by
  rcases neg_one_pow_eq_or ℤ (7 * k ^ 2) with h | h <;> rw [h] <;> norm_num

/-- n: every other word's top degree is strictly below f's 6k²+6k. -/
theorem n_max_unique (k : ℤ) (hk : 1 ≤ k) :
    4*k^2 + 2*k < 6*k^2 + 6*k ∧ 4*k^2 + 4*k < 6*k^2 + 6*k := by
  refine ⟨by nlinarith, by nlinarith⟩

/-- n: every other word's bottom degree is strictly above b's −7k²−11k. -/
theorem n_min_unique (k : ℤ) (hk : 1 ≤ k) :
    -7*k^2 - 11*k < -5*k^2 - 7*k ∧ -7*k^2 - 11*k < -5*k^2 - 5*k := by
  refine ⟨by nlinarith, by nlinarith⟩

/-- Second differences of the extreme degrees: the Garoufalidis exponents (slopes 2a). -/
theorem second_diff (a b k : ℤ) :
    (a*(k+2)^2 + b*(k+2)) - 2*(a*(k+1)^2 + b*(k+1)) + (a*k^2 + b*k) = 2*a := by ring

end F16p

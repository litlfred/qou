import QOU.Transcendental.MathlibExt.GrossKoblitz.SummableTeleTerm

/-!
# Gross–Koblitz formula: `tele_succ`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 tele_succ
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]

/-- The difference `p·S(k, t+1) − S(k, t)` of two values of a function
`S`; it is used with `S(k, x) = Σ_j teleTerm p a k x j`. -/
noncomputable def tele (p : ℕ) [Fact p.Prime] (S : ℕ → ℤ_[p] → ℚ_[p]) (k : ℕ) (t : ℤ_[p]) : ℚ_[p] :=
  p * S k (t + 1) - S k t

/-- One step of the telescoping. -/
theorem tele_succ (hp2 : p ≠ 2) {a : ℕ} (ha : a < p) (k : ℕ) {t : ℤ_[p]}
    (ht : ((p - 1 : ℕ) : ℤ_[p]) * t = a) :
    tele p (fun k x => ∑' j, teleTerm p a k x j) k t + (p : ℚ_[p]) ^ k * rising k t * (dworkCoeff p (a + p * k) : ℚ) = tele p (fun k x => ∑' j, teleTerm p a k x j) (k + 1) t := by
  have h1 := summable_teleTerm hp2 ha k (t + 1)
  have h2 := summable_teleTerm hp2 ha k t
  have h3 := summable_teleTerm hp2 ha (k + 1) (t + 1)
  have h4 := summable_teleTerm hp2 ha (k + 1) t
  have h5 := (summable_nat_add_iff 1).mpr h2
  have h0 : teleTerm p a k t 0 = (p : ℚ_[p]) ^ k * rising k t * (dworkCoeff p (a + p * k) : ℚ) := by
    simp [teleTerm]
  dsimp only [tele]
  rw [h2.tsum_eq_zero_add, h0, ← tsum_mul_left, ← tsum_mul_left]
  have ht' : ((p : ℚ_[p]) - 1) * t = a := by
    have := congrArg ((↑) : ℤ_[p] → ℚ_[p]) ht
    rw [Nat.cast_sub hp.out.one_lt.le] at this
    push_cast at this; exact this
  have key : ∀ j, (p : ℚ_[p]) * teleTerm p a k (t + 1) j - teleTerm p a k t (j + 1)
      = p * teleTerm p a (k + 1) (t + 1) j - teleTerm p a (k + 1) t j := fun j => by
    obtain ⟨q, hq⟩ : ∃ q, p = q + 1 := ⟨p - 1, (Nat.sub_add_cancel hp.out.one_lt.le).symm⟩
    have hrec := congrArg ((↑) : ℚ → ℚ_[p]) (dworkCoeff_rec hp.out.ne_zero (a + p * k + (p - 1) * j))
    have e1 : a + p * k + (p - 1) * j + p = a + p * (k + 1) + (p - 1) * j := by ring
    have e2 : a + p * k + (p - 1) * j + p - 1 = a + p * k + (p - 1) * (j + 1) := by
      have := hp.out.one_lt
      rw [mul_add (p - 1), mul_one]; omega
    rw [e2, e1] at hrec
    have hs1 : t + 1 + (j : ℤ_[p]) = t + j + 1 := by ring
    have hs2 : t + ((j + 1 : ℕ) : ℤ_[p]) = t + j + 1 := by push_cast; ring
    have hc : ((p - 1 : ℕ) : ℚ_[p]) = p - 1 := by rw [Nat.cast_sub hp.out.one_lt.le, Nat.cast_one]
    simp only [teleTerm, hs1, hs2]
    rw [rising_succ, rising_succ' k (t + (j : ℤ_[p]))]
    push_cast [hc] at hrec ⊢
    set C0 : ℚ_[p] := ((dworkCoeff p (a + p * k + (p - 1) * j) : ℚ) : ℚ_[p])
    set C1 : ℚ_[p] := ((dworkCoeff p (a + p * k + (p - 1) * (j + 1)) : ℚ) : ℚ_[p])
    set C2 : ℚ_[p] := ((dworkCoeff p (a + p * (k + 1) + (p - 1) * j) : ℚ) : ℚ_[p])
    set P := (-(p : ℚ_[p])) ^ j
    rw [pow_succ (-(p : ℚ_[p])), pow_succ (p : ℚ_[p])]
    linear_combination (-(P * p ^ k * p * rising k (t + (j : ℤ_[p]) + 1))) * hrec
      - (P * p ^ k * p * rising k (t + (j : ℤ_[p]) + 1) * C2) * ht'
  have h6 := tsum_congr (L := .unconditional ℕ) key
  rw [(h1.mul_left _).tsum_sub h5, (h3.mul_left _).tsum_sub h4] at h6
  rw [← h6]; ring

end MoritaGamma

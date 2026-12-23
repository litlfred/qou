import QOU.Transcendental.MathlibExt.BostConnes.Periodic

/-!
# Sieving a scaling state by finitely many primes

`cop S` is the indicator of the integers divisible by no prime of `S`. If `h (p y) = ω_p h(y)` for the
primes of `S`, a functional that scales with exponent `β` satisfies
`F (h · cop S) = ∏_{p ∈ S} (1 - ω_p p^(-β)) F h` (`apply_mul_cop`); in particular a scaling state gives `cop S`
the value `∏ (1 - p^(-β))`.

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

namespace Per

/-- The indicator of the multiples of `p`, and `0` for `p = 0`. -/
noncomputable def mult (p : ℕ) : Per := if hp : 0 < p then ind p hp else 0

theorem mult_apply {p : ℕ} (hp : 0 < p) (x : ℤ) : mult p x = if (p : ℤ) ∣ x then 1 else 0 := by
  rw [mult, dif_pos hp, ind_apply]

/-- The indicator of the integers divisible by no element of `S`. -/
noncomputable def cop (S : Finset ℕ) : Per := ∏ p ∈ S, (1 - mult p)

@[simp] theorem cop_empty : cop ∅ = 1 := Finset.prod_empty

theorem cop_insert {S : Finset ℕ} {p : ℕ} (hp : p ∉ S) : cop (insert p S) = (1 - mult p) * cop S :=
  Finset.prod_insert hp

theorem cop_apply {S : Finset ℕ} (hS : ∀ p ∈ S, p.Prime) (x : ℤ) :
    cop S x = if ∀ p ∈ S, ¬ (p : ℤ) ∣ x then 1 else 0 := by
  rw [cop, prod_apply]
  split_ifs with h
  · refine Finset.prod_eq_one fun p hp => ?_
    rw [sub_apply, mult_apply (hS p hp).pos, if_neg (h p hp), one_apply, sub_zero]
  · push_neg at h
    obtain ⟨p, hp, hx⟩ := h
    refine Finset.prod_eq_zero hp ?_
    rw [sub_apply, mult_apply (hS p hp).pos, if_pos hx, one_apply, sub_self]

/-- Multiplying the argument by a number coprime to `S` does not change `cop S`. -/
theorem dil_cop {S : Finset ℕ} (hS : ∀ p ∈ S, p.Prime) {n : ℕ} (hn : ∀ p ∈ S, ¬ p ∣ n) :
    dil n (cop S) = cop S := by
  ext x
  rw [dil_apply, cop_apply hS, cop_apply hS]
  congr 1
  refine propext (forall₂_congr fun p hp => not_congr ⟨fun h => ?_, fun h => h.mul_left _⟩)
  rw [Int.natCast_dvd, Int.natAbs_mul, Int.natAbs_natCast, (hS p hp).dvd_mul] at h
  exact Int.natCast_dvd.2 (h.resolve_left (hn p hp))

theorem smul_mul_eq (c : ℂ) (h k : Per) : (c • h) * k = c • (h * k) := by
  ext x
  simp only [mul_apply, smul_apply, mul_assoc]

end Per

open Per

variable {β : ℝ} {F : Per →ₗ[ℂ] ℂ}

/-- The value on the part of `h` carried by the multiples of `p`. -/
theorem Scales.apply_mult (hF : Scales β F) {p : ℕ} (hp : 0 < p) (h : Per) :
    F (mult p * h) = ((p : ℝ) ^ (-β) : ℝ) * F (dil p h) := by
  rw [mult, dif_pos hp, ind_mul, hF]

/-- **The sieve identity.** -/
theorem Scales.apply_mul_cop (hF : Scales β F) {h : Per} {ω : ℕ → ℂ} (S : Finset ℕ)
    (hS : ∀ p ∈ S, p.Prime) (hω : ∀ p ∈ S, dil p h = ω p • h) :
    F (h * cop S) = (∏ p ∈ S, (1 - ω p * ((p : ℝ) ^ (-β) : ℝ))) * F h := by
  induction S using Finset.induction_on with
  | empty => simp
  | insert p S hpS ih =>
    have hp := hS p (Finset.mem_insert_self _ _)
    have hS' := fun q hq => hS q (Finset.mem_insert_of_mem hq)
    have hd : dil p (cop S) = cop S := dil_cop hS' fun q hq hqp => hpS <| by
      rwa [(Nat.prime_dvd_prime_iff_eq (hS' q hq) hp).1 hqp] at hq
    have e : h * cop (insert p S) = h * cop S - mult p * (h * cop S) := by
      rw [cop_insert hpS]; ring
    rw [e, map_sub, hF.apply_mult hp.pos, map_mul (dil p), hd, hω p (Finset.mem_insert_self _ _),
      smul_mul_eq, map_smul, smul_eq_mul, Finset.prod_insert hpS,
      ih hS' fun q hq => hω q (Finset.mem_insert_of_mem hq)]
    ring

/-- A scaling state of the integers prime to `S`. -/
theorem Scales.apply_cop (hF : Scales β F) (h1 : F 1 = 1) (S : Finset ℕ) (hS : ∀ p ∈ S, p.Prime) :
    F (cop S) = ((∏ p ∈ S, (1 - (p : ℝ) ^ (-β)) : ℝ) : ℂ) := by
  have := hF.apply_mul_cop (h := 1) (ω := fun _ => 1) S hS fun p _ => by rw [one_smul, map_one]
  rw [one_mul, h1, mul_one] at this
  rw [this]
  push_cast
  simp

end BostConnes

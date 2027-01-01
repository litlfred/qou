import BraidKnotOctonion.MassLogSlopeNotVolume
import Mathlib.Algebra.BigOperators.Intervals

/-!
# The mass of a braid has no expansion in powers of `D / ħ²`

Suppose that an element `M` of the ground ring is `∑ n ≤ c, (D / ħ²) ^ n * a n`, where the
coefficients `a n` lie in the ground ring too. Multiplying by `ħ ^ (2 c)` and evaluating at `q = 1`,
where `ħ = 0`, leaves only the last term: `0 = D(1) ^ c * a c (1)`. So if `D` is not zero at `q = 1`,
the top coefficient vanishes there (`top_coeff_eq_zero`).

If the contributions of the crossings multiply, the expansion is `m₀ * ∏ (1 + (D / ħ²) η)`, and the
factor `m₀` or one of the `η` vanishes at `q = 1` (`product_form`). For `m₀` the mass of a braid class
and `η = 1` this is impossible (`massClass_ne_exponential`).

The multiplicative rule itself fails already for the Hopf link when "lifting" a crossing means changing
its sign (`hopf_not_local`).
-/

set_option autoImplicit false

namespace QOU.Torsion.CrossingGradedMass

open QOU.Torsion.MassTraceMarkovClass QOU.Torsion.MassClassRingHom

variable {R K L : Type*} [CommRing R] [CommRing K] [IsDomain K] [CommRing L]

/-- **The top coefficient vanishes at `q = 1`.** `i` embeds the ground ring `R` in a ring `L` where `ħ` is a
unit with inverse `u`, and `ev` is a homomorphism with `ev ħ = 0`. -/
theorem top_coeff_eq_zero {i : R →+* L} (hi : Function.Injective i) (ev : R →+* K) {hbar D M : R}
    {u : L} (hu : i hbar * u = 1) (hev : ev hbar = 0) (hD : ev D ≠ 0) {c : ℕ} (hc : c ≠ 0) (a : ℕ → R)
    (h : i M = ∑ n ∈ Finset.range (c + 1), (i D * u ^ 2) ^ n * i (a n)) : ev (a c) = 0 := by
  have key : M * (hbar ^ 2) ^ c
      = ∑ n ∈ Finset.range (c + 1), D ^ n * (hbar ^ 2) ^ (c - n) * a n := by
    apply hi
    rw [map_mul, h, Finset.sum_mul, map_sum]
    refine Finset.sum_congr rfl fun n hn => ?_
    have hle : n ≤ c := Nat.lt_succ_iff.mp (Finset.mem_range.mp hn)
    have e : (i hbar ^ 2) ^ c = (i hbar ^ 2) ^ n * (i hbar ^ 2) ^ (c - n) := by
      rw [← pow_add, Nat.add_sub_cancel' hle]
    have e' : (i D * u ^ 2) ^ n * (i hbar ^ 2) ^ n = i D ^ n := by
      rw [← mul_pow, mul_assoc, ← mul_pow, mul_comm u, hu, one_pow, mul_one]
    simp only [map_mul, map_pow]
    rw [e]
    linear_combination (i hbar ^ 2) ^ (c - n) * i (a n) * e'
  have e := congrArg ev key
  rw [map_mul, map_pow, map_pow, hev, zero_pow two_ne_zero, zero_pow hc, mul_zero, map_sum,
    Finset.sum_range_succ, Finset.sum_eq_zero, zero_add, Nat.sub_self, pow_zero, mul_one, map_mul,
    map_pow] at e
  · exact (mul_eq_zero.mp e.symm).resolve_left (pow_ne_zero c hD)
  · intro n hn
    rw [map_mul, map_mul, map_pow, map_pow, map_pow, hev, zero_pow two_ne_zero,
      zero_pow (Nat.sub_ne_zero_of_lt (Finset.mem_range.mp hn)), mul_zero, zero_mul]

/-- **Multiplicative crossings.** If `M = m₀ * ∏ (1 + (D / ħ²) η x)` over a nonempty finite set of
crossings, then `m₀` or one of the local factors `η x` vanishes at `q = 1`. -/
theorem product_form {X : Type*} {i : R →+* L} (hi : Function.Injective i) (ev : R →+* K)
    {hbar D M m₀ : R} {u : L} (hu : i hbar * u = 1) (hev : ev hbar = 0) (hD : ev D ≠ 0)
    (s : Finset X) (hs : s.Nonempty) (η : X → R)
    (h : i M = i m₀ * ∏ x ∈ s, (1 + i D * u ^ 2 * i (η x))) :
    ev m₀ = 0 ∨ ∃ x ∈ s, ev (η x) = 0 := by
  have key : M * (hbar ^ 2) ^ s.card = m₀ * ∏ x ∈ s, (hbar ^ 2 + D * η x) := by
    apply hi
    rw [map_mul, h, map_mul, map_prod, map_pow, mul_assoc, ← Finset.prod_const,
      ← Finset.prod_mul_distrib]
    congr 1
    refine Finset.prod_congr rfl fun x _ => ?_
    simp only [map_add, map_mul, map_pow]
    linear_combination i D * i (η x) * (i hbar * u + 1) * hu
  have e := congrArg ev key
  simp only [map_mul, map_pow, map_prod, map_add, hev, zero_pow two_ne_zero, zero_add,
    zero_pow (Finset.card_ne_zero.mpr hs), mul_zero] at e
  rcases mul_eq_zero.mp e.symm with h0 | h0
  · exact Or.inl h0
  · obtain ⟨x, hx, h1⟩ := Finset.prod_eq_zero_iff.mp h0
    exact Or.inr ⟨x, hx, (mul_eq_zero.mp h1).resolve_left hD⟩

/-- **No exponential law.** The factor in front of `(1 + D / ħ²) ^ c`, `c ≥ 1`, is not the mass of a braid
class, whatever element `M` of the ground ring stands on the left. -/
theorem massClass_ne_exponential [CharZero K] {i : R →+* L} (hi : Function.Injective i) (ev : R →+* K)
    (q qi wi : R) (hevq : ev q = 1) (hqi : q * qi = 1) (w : Fin 2 → R)
    (hw : (1 + q ^ 2) * wi = 1) (h0 : w 0 = 1) (h1 : w 1 = q ^ 2) {D : R} {u : L}
    (hu : i (1 - qi) * u = 1) (hD : ev D ≠ 0) {c : ℕ} (hc : c ≠ 0) (b : BraidClass) (M : R) :
    i M ≠ i (massClass q qi wi hqi w hw h0 h1 b) * (1 + i D * u ^ 2) ^ c := by
  intro h
  have hevi : ev qi = 1 := by
    have e := congrArg ev hqi
    rwa [map_mul, hevq, one_mul, map_one] at e
  have hp := product_form (m₀ := massClass q qi wi hqi w hw h0 h1 b) hi ev hu
    (by rw [map_sub, map_one, hevi, sub_self]) hD (Finset.range c)
    (Finset.nonempty_range_iff.mpr hc) (fun _ => 1)
    (by simpa only [map_one, mul_one, Finset.prod_const, Finset.card_range] using h)
  rcases hp with hp | ⟨_, _, hp⟩
  · rw [map_massClass] at hp
    exact MassLogSlope.massClass_one_ne_zero hevq _ _ _ _ _ b hp
  · rw [map_one] at hp
    exact one_ne_zero hp

/-- **The Hopf link is not local.** Let `g` satisfy the Hecke relation `g² = (q - q⁻¹) g + 1` and let `τ` be
the trace with `τ 1 = 1` and `(1 + q²) τ g = q³`. If changing the sign of a crossing of `g * g` multiplies
the trace by a factor of that crossing alone, then `(q² - 1) (q⁶ - 1) = 0`. -/
theorem hopf_not_local {A : Type*} [Ring A] [Algebra R A] (τ : A →ₗ[R] R) (q qi : R) (hqi : q * qi = 1)
    (g gi : A) (hg : g * gi = 1) (hg' : gi * g = 1) (hq : g * g = (q - qi) • g + 1) (h1 : τ 1 = 1)
    (hz : (1 + q ^ 2) * τ g = q ^ 3) (η₁ η₂ : R) (e1 : τ (gi * g) = τ (g * g) * η₁)
    (e2 : τ (g * gi) = τ (g * g) * η₂) (e12 : τ (gi * gi) = τ (g * g) * (η₁ * η₂)) :
    (q ^ 2 - 1) * (q ^ 6 - 1) = 0 := by
  have hgi : gi = g - (q - qi) • (1 : A) := by
    have := congrArg (gi * ·) hq
    simp only [mul_add, mul_smul_comm, hg', mul_one] at this
    rw [← mul_assoc, hg', one_mul] at this
    rw [this]; abel
  have hgi2 : gi * gi = g * g - (2 * (q - qi)) • g + ((q - qi) ^ 2) • (1 : A) := by
    rw [hgi]
    simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_sub, smul_smul]
    module
  have ta : τ (g * g) = (q - qi) * τ g + 1 := by
    rw [hq, map_add, map_smul, smul_eq_mul, h1]
  have tb : τ (gi * gi) = 1 - (q - qi) * τ g + (q - qi) ^ 2 := by
    rw [hgi2, map_add, map_sub, map_smul, map_smul, smul_eq_mul, smul_eq_mul, h1, ta]
    ring
  rw [hg', h1] at e1
  rw [hg, h1] at e2
  have p : τ (g * g) * τ (gi * gi) = 1 := by
    linear_combination τ (g * g) * e12 - (τ (g * g) * η₂) * e1 - e2
  rw [ta, tb] at p
  have a' : (1 + q ^ 2) * ((q - qi) * τ g + 1) = q ^ 4 + 1 := by
    linear_combination (q - qi) * hz - q ^ 2 * hqi
  have b' : q ^ 2 * (1 + q ^ 2) * (1 - (q - qi) * τ g + (q - qi) ^ 2) = q ^ 4 + 1 := by
    linear_combination (-q ^ 2 * (q - qi)) * hz
      + (q ^ 4 - (1 + q ^ 2) * (2 * q ^ 2 - q * qi - 1)) * hqi
  have : (q ^ 4 + 1) * (q ^ 4 + 1) = q ^ 2 * (1 + q ^ 2) ^ 2 := by
    linear_combination q ^ 2 * (1 + q ^ 2) ^ 2 * p
      - (q ^ 2 * (1 + q ^ 2) * (1 - (q - qi) * τ g + (q - qi) ^ 2)) * a' - (q ^ 4 + 1) * b'
  linear_combination this

end QOU.Torsion.CrossingGradedMass

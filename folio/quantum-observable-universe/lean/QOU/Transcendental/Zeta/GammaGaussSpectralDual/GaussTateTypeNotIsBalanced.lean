import QOU.Transcendental.Zeta.GammaGaussSpectralDual.GaussTateTypeIff

/-!
# A Gauss monomial of Tate type that is not balanced

Over the field with `16` elements all Gauss sums of characters of order `5` have the same value.
The monomial `g(χ) g(χ²)^{-3}` is therefore a root of unity times `16^{-1}`, but its weight is
`-1` at `t = 1` and `-2` at `t = 2`.

Archimedean step: T3 exists_gaussTateType_not_isBalanced
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual
open BetaSystem Complex Finset

/-- **Balance is not necessary over fields of characteristic `p ≢ 1 (mod N)`.** For `N = 5` and
`q = 16` there is a monomial of Tate type that is not balanced. -/
theorem exists_gaussTateType_not_isBalanced :
    ∃ m : Monomial, IsLevel 5 m ∧ ¬ IsBalanced 5 m ∧
      ∀ (F : Type) [Field F] [Fintype F] (χ : MulChar F ℂ) (ψ : AddChar F ℂ),
        Fintype.card F = 16 → orderOf χ = 5 → ψ.IsPrimitive →
          GaussTateType 5 χ ψ m (weight m 1) := by
  set m : Monomial := Finsupp.single (1 / 5) 1 + Finsupp.single (2 / 5) (-3) with hmdef
  have hw : ∀ t : ℤ, weight m t
      = Int.fract ((t : ℚ) * (1 / 5)) - 3 * Int.fract ((t : ℚ) * (2 / 5)) := fun t => by
    rw [weight, hmdef, Finsupp.sum_add_index' (fun _ => by simp) (fun _ _ _ => by push_cast; ring),
      Finsupp.sum_single_index (by simp), Finsupp.sum_single_index (by simp)]
    push_cast; ring
  have hm : IsLevel 5 m := fun a ha => by
    rcases Finset.mem_union.mp (Finsupp.support_add ha) with h | h
    · exact ⟨1, by rw [Finset.mem_singleton.mp (Finsupp.support_single_subset h)]; norm_num,
        by norm_num⟩
    · exact ⟨2, by rw [Finset.mem_singleton.mp (Finsupp.support_single_subset h)]; norm_num,
        by norm_num⟩
  have h1 : weight m 1 = -1 := by rw [hw]; norm_num [Int.fract]
  have h2 : weight m 2 = -2 := by rw [hw]; norm_num [Int.fract]
  have h3 : weight m 3 = 0 := by rw [hw]; norm_num [Int.fract]
  have h4 : weight m 4 = -1 := by rw [hw]; norm_num [Int.fract]
  refine ⟨m, hm, fun hb => ?_, fun F _ _ χ ψ hF hχ hψ => ?_⟩
  · have := hb 2 ⟨-2, 1, by norm_num⟩
    rw [h1, h2] at this; norm_num at this
  · haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    haveI : CharP F 2 := by
      refine ringChar.of_eq (CharP.ringChar_of_prime_eq_zero Nat.prime_two ?_)
      have h := FiniteField.cast_card_eq_zero F
      rw [hF, show 16 = 2 ^ 4 by norm_num, Nat.cast_pow] at h
      exact pow_eq_zero_iff (by norm_num) |>.mp h
    refine (gaussTateType_iff 2 (f := 4) (by rw [hF]; norm_num) hχ hψ hm _).mpr fun t ht => ?_
    have hc : ∀ a b : ℤ, a ≡ b [ZMOD (5 : ℕ)] → weight m a = weight m b := fun a b h =>
      weight_congr (by norm_num) (fun a ha => (hm a ha).imp fun _ h => h.1) h
    have ht5 : ¬ (5 : ℤ) ∣ t := fun h => by
      have := Int.isUnit_iff.mp (ht.isUnit_of_dvd' h (dvd_refl _)); omega
    have e : ∀ (i : ℕ) (b : ℤ), (2 ^ i * t - b) % 5 = 0 →
        weight m (((2 : ℕ) : ℤ) ^ i * t) = weight m b := fun i b h =>
      hc _ _ (Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr h)
    simp only [sum_range_succ, sum_range_zero, zero_add]
    rcases (show t % 5 = 1 ∨ t % 5 = 2 ∨ t % 5 = 3 ∨ t % 5 = 4 by omega) with h | h | h | h
    · rw [e 0 1 (by omega), e 1 2 (by omega), e 2 4 (by omega), e 3 3 (by omega), h1, h2, h3, h4]; norm_num
    · rw [e 0 2 (by omega), e 1 4 (by omega), e 2 3 (by omega), e 3 1 (by omega), h1, h2, h3, h4]; norm_num
    · rw [e 0 3 (by omega), e 1 1 (by omega), e 2 2 (by omega), e 3 4 (by omega), h1, h2, h3, h4]; norm_num
    · rw [e 0 4 (by omega), e 1 3 (by omega), e 2 1 (by omega), e 3 2 (by omega), h1, h2, h3, h4]; norm_num

end QOU.Transcendental.Zeta.GammaGaussSpectralDual

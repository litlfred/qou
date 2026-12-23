import MathlibExt.Stickelberger.GaussMonomial
import Mathlib.RingTheory.RootsOfUnity.Complex
import QOU.Transcendental.Zeta.GammaGaussSpectralDual

/-!
# Stickelberger's criterion for Gauss monomials

The complex form of `Stickelberger.gauss_monomial_iff`, with rational weights.

Archimedean step: T3 gaussTateType_iff
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual
open BetaSystem Complex Finset
variable {F : Type*} [Field F] [Fintype F]

/-- **Stickelberger's criterion for Gauss monomials.** Let `F` have `p^f` elements, `χ` exact order
`N`, `ψ` primitive. A level-`N` Gauss monomial is a root of unity times `q^w` if and only if the mean
of the weights `w_m(p^i t)`, `i < f`, is `w` for every `t` prime to `N`. -/
theorem gaussTateType_iff (p : ℕ) [hp : Fact p.Prime] [CharP F p] {f : ℕ}
    (hf : Fintype.card F = p ^ f) {N : ℕ} {χ : MulChar F ℂ} (hχ : orderOf χ = N)
    {ψ : AddChar F ℂ} (hψ : ψ.IsPrimitive) {m : Monomial} (hm : IsLevel N m) (w : ℚ) :
    GaussTateType N χ ψ m w ↔
      ∀ t : ℤ, IsCoprime t (N : ℤ) → ∑ i ∈ range f, weight m (p ^ i * t) = f * w := by
  have h1q := Fintype.one_lt_card (α := F)
  have hN : 0 < N := by
    rw [← hχ]
    exact orderOf_pos_iff.mpr (isOfFinOrder_iff_pow_eq_one.mpr
      ⟨_, by omega, Stickelberger.mulChar_pow_card_sub_one χ⟩)
  have hm' : ∀ a ∈ m.support, ∃ r : ℤ, a = (r : ℚ) / N := fun a ha =>
    (hm a ha).imp fun _ h => h.1
  haveI : NeZero (Fintype.card F - 1) := ⟨by omega⟩
  have hζ := Complex.isPrimitiveRoot_exp (Fintype.card F - 1) (by omega)
  have hd : (w.den : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr w.den_ne_zero
  have hw : w * w.den = w.num := Rat.mul_den_eq_num w
  have key := Stickelberger.gauss_monomial_iff p hf hζ hψ hχ m.support (charIndex N)
    (fun a ha => by obtain ⟨r, h1, h2⟩ := hm a ha; exact not_dvd_floor_emod hN h1 h2)
    (fun a => m a * w.den) w.num
  -- the monomial of the `den`-fold exponents is a power
  have hG : ∏ a ∈ m.support, gaussSum (χ ^ charIndex N a) ψ ^ (m a * w.den)
      = gaussMonomial N χ ψ m ^ w.den := by
    rw [gaussMonomial, Finsupp.prod, ← prod_pow]
    exact prod_congr rfl fun a _ => by rw [zpow_mul, zpow_natCast]
  have hQ : ((Fintype.card F : ℂ) ^ ((w : ℚ) : ℂ)) ^ w.den = (Fintype.card F : ℂ) ^ w.num := by
    rw [← Complex.cpow_mul_nat, ← Complex.cpow_intCast]
    congr 1; exact_mod_cast hw
  have hQ0 : (Fintype.card F : ℂ) ^ ((w : ℚ) : ℂ) ≠ 0 := by
    rw [Ne, Complex.cpow_eq_zero_iff]
    exact fun h => Fintype.card_ne_zero (Nat.cast_eq_zero.mp h.1)
  rw [hG, ← hQ] at key
  have hleft : GaussTateType N χ ψ m w ↔ ∃ n : ℕ, 0 < n ∧ (gaussMonomial N χ ψ m ^ w.den) ^ n
      = (((Fintype.card F : ℂ) ^ ((w : ℚ) : ℂ)) ^ w.den) ^ n := by
    constructor
    · rintro ⟨ζ, ⟨n, hn, h1⟩, h2⟩
      refine ⟨n, hn, ?_⟩
      rw [h2, mul_pow, mul_pow, ← pow_mul ζ, mul_comm w.den, pow_mul, h1, one_pow, one_mul]
    · rintro ⟨n, hn, h1⟩
      refine ⟨gaussMonomial N χ ψ m / (Fintype.card F : ℂ) ^ ((w : ℚ) : ℂ),
        ⟨w.den * n, Nat.mul_pos w.den_pos hn, ?_⟩, (div_mul_cancel₀ _ hQ0).symm⟩
      rw [div_pow, pow_mul, pow_mul, h1, div_self (pow_ne_zero _ (pow_ne_zero _ hQ0))]
  rw [hleft, key]
  have hsum : ∀ t : ℕ, ∑ i ∈ range f, ∑ a ∈ m.support, ((m a * w.den : ℤ) : ℚ)
      * Int.fract ((p : ℚ) ^ i * (t * (charIndex N a / N)))
      = (∑ i ∈ range f, weight m (p ^ i * t)) * w.den := fun t => by
    rw [sum_mul]
    refine sum_congr rfl fun i _ => ?_
    rw [weight, Finsupp.sum, sum_mul]
    refine sum_congr rfl fun a ha => ?_
    obtain ⟨r, h1, -⟩ := hm a ha
    have h2 : Int.fract (((p ^ i * t : ℤ) : ℚ) * ((charIndex N a : ℚ) / N))
        = Int.fract (((p ^ i * t : ℤ) : ℚ) * a) := fract_mul_floor_emod hN h1 (p ^ i * t)
    push_cast at h2 ⊢
    rw [← h2, mul_assoc ((p : ℚ) ^ i)]; ring
  constructor
  · intro h t ht
    set t' := (t % N).toNat
    have ht' : (t' : ℤ) = t % N := Int.toNat_of_nonneg (Int.emod_nonneg _ (by omega))
    have hmod : t ≡ t' [ZMOD N] := by rw [ht']; exact (Int.mod_modEq t N).symm
    have hco : t'.Coprime N := by
      rw [← Nat.isCoprime_iff_coprime, ht', Int.emod_def, sub_eq_add_neg, ← mul_neg]
      exact ht.add_mul_left_left _
    have h1 := h t' hco
    rw [hsum, ← hw, ← mul_assoc] at h1
    rw [← mul_right_cancel₀ hd h1]
    exact sum_congr rfl fun i _ => weight_congr hN hm' (hmod.mul_left _)
  · intro h t ht
    rw [hsum, h t (Nat.isCoprime_iff_coprime.mpr ht), ← hw, mul_assoc]

end QOU.Transcendental.Zeta.GammaGaussSpectralDual

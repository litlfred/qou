import MathlibExt.KummerAdams

/-!
# Kummer's congruences along a residue class (algebraic half of the `p`-adic zeta function)

Fix a prime `p` and an even residue class `i` with `(p − 1) ∤ i`. Along the class
`k = i + (p − 1) n` the Euler-regularised values

`ζ*(1 − k) = −(1 − p^{k−1}) B_k / k`

satisfy Kummer's congruences (`MathlibExt.KummerAdams.kummerCongruence`, proved for every prime
and every level): if `p^{e−1} ∣ n − n'` then the values agree to `p`-adic order `p^{−e}`
(`padicNorm_zetaReg_weight_sub_le`). This is a statement about `padicNorm` on `ℚ` and nothing
else: no topology, no completion.

The completion step (density of `ℕ` in `ℤ_p`, completeness of `ℚ_p`, the uniformly continuous
extension `padicZeta`, interpolation and uniqueness) and the link to Mathlib's `riemannZeta`
live in `QOU.Transcendental.Zeta.PadicZetaKummer`, under the same namespace and declaration
names.

* `Admissible p i`, `weight p i n = i + (p − 1) n`.
* `padicNorm_le_of_congrModPow`: a congruence mod `p^e` bounds `padicNorm` by `p^{−e}`.
* `padicNorm_zetaReg_weight_sub_le`: **Kummer along the class**.

Reference: L. C. Washington, *Introduction to Cyclotomic Fields*, 2nd ed., GTM 83, §5.2 and
Cor. 5.14.

Sorry-free, axiom-free.
-/

namespace QOU.Infra.PadicZetaKummer

open QOU.Infra.Kummer

/-- The admissible residue classes: `i ≥ 2` even with `(p − 1) ∤ i`. For `p = 2` the condition
`(p − 1) ∤ i` is never met, so an admissible class forces `p` odd. -/
structure Admissible (p i : ℕ) : Prop where
  two_le : 2 ≤ i
  even : Even i
  not_dvd : ¬ (p - 1) ∣ i

/-- The weight at position `n` of the class: `k = i + (p − 1) n`. -/
def weight (p i n : ℕ) : ℕ := i + (p - 1) * n

variable {p : ℕ} [hp : Fact p.Prime] {i : ℕ}

lemma Admissible.even_sub_one (hi : Admissible p i) : Even (p - 1) := by
  rcases hp.out.eq_two_or_odd' with h | h
  · subst h; exact absurd (one_dvd i) hi.not_dvd
  · rcases h with ⟨m, hm⟩; exact ⟨m, by omega⟩

omit hp in
lemma Admissible.two_le_weight (hi : Admissible p i) (n : ℕ) : 2 ≤ weight p i n := by
  unfold weight; have := hi.two_le; omega

lemma Admissible.even_weight (hi : Admissible p i) (n : ℕ) : Even (weight p i n) :=
  hi.even.add (hi.even_sub_one.mul_right n)

omit hp in
lemma Admissible.not_dvd_weight (hi : Admissible p i) (n : ℕ) : ¬ (p - 1) ∣ weight p i n :=
  fun h => hi.not_dvd ((Nat.dvd_add_right (dvd_mul_right _ _)).1 (by simpa [weight, add_comm]
    using h))

/-- `CongrModPow p e a b` bounds the `p`-adic norm of `a − b` by `p^{−e}`. -/
lemma padicNorm_le_of_congrModPow {e : ℕ} {a b : ℚ} (h : CongrModPow p e a b) :
    padicNorm p (a - b) ≤ ((p : ℚ)⁻¹) ^ e := by
  obtain ⟨n, d, hd, hab⟩ := h
  rw [hab, padicNorm.div, padicNorm.mul, (padicNorm.int_eq_one_iff d).2 hd, div_one]
  have hn : padicNorm p (n : ℚ) ≤ 1 := padicNorm.of_int n
  have hpe : padicNorm p ((p : ℚ) ^ e) = ((p : ℚ)⁻¹) ^ e :=
    QOU.Infra.VonStaudt.padicNorm_p_pow e
  rw [hpe]
  calc ((p : ℚ)⁻¹) ^ e * padicNorm p (n : ℚ) ≤ ((p : ℚ)⁻¹) ^ e * 1 :=
        mul_le_mul_of_nonneg_left hn (pow_nonneg (inv_nonneg.2 (Nat.cast_nonneg _)) _)
    _ = _ := mul_one _

/-- **Kummer, along the class.** If `p^{e−1} ∣ n − n'` (`e ≥ 1`), the regularised values at
`k = i + (p − 1) n` and `k' = i + (p − 1) n'` agree to order `p^{−e}`. -/
theorem padicNorm_zetaReg_weight_sub_le (hi : Admissible p i) {e : ℕ} (he : 1 ≤ e) {n n' : ℕ}
    (hdiv : ((p : ℤ) ^ (e - 1)) ∣ ((n : ℤ) - n')) :
    padicNorm p (zetaReg p (weight p i n) - zetaReg p (weight p i n')) ≤ ((p : ℚ)⁻¹) ^ e := by
  apply padicNorm_le_of_congrModPow
  apply QOU.Infra.KummerAdams.kummerCongruence p e _ _ he (hi.two_le_weight n)
    (hi.two_le_weight n') (hi.even_weight n) (hi.even_weight n') (hi.not_dvd_weight n)
  rw [Nat.modEq_iff_dvd]
  have hp1 : 1 ≤ p := hp.out.one_le
  have : ((weight p i n' : ℕ) : ℤ) - ((weight p i n : ℕ) : ℤ) = ((p : ℤ) - 1) * -((n : ℤ) - n') := by
    simp only [weight]; push_cast [Nat.cast_sub hp1]; ring
  rw [this]
  push_cast [Nat.cast_sub hp1]
  exact mul_dvd_mul_left _ (dvd_neg.2 hdiv)

end QOU.Infra.PadicZetaKummer

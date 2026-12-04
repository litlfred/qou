import MathlibExt.KummerAdams
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues

/-!
# The `p`-adic zeta function from Kummer's congruences alone

Fix a prime `p` and an even residue class `i` with `(p − 1) ∤ i`. Along the class
`k = i + (p − 1) n` the Euler-regularised values

`ζ*(1 − k) = −(1 − p^{k−1}) B_k / k = (1 − p^{k−1}) ζ(1 − k)`

satisfy Kummer's congruences (`MathlibExt.KummerAdams.kummerCongruence`, proved for every prime
and every level): if `n ≡ n'` mod `p^{e−1}` then the values agree mod `p^e`. That is exactly
uniform continuity of `n ↦ ζ*(1 − k)` for the `p`-adic metric on `n`. The natural numbers are
dense in `ℤ_p` and `ℚ_p` is complete, so the map extends uniquely to a uniformly continuous
function on `ℤ_p`: the Kubota–Leopoldt branch `ζ_{p,i}`.

No complex analysis, no integral, no measure: the `p`-adic continuation of `ζ` is built from
congruences between Bernoulli numbers alone.

* `padicZeta p i : ℤ_[p] → ℚ_[p]`, the extension by density.
* `uniformContinuous_padicZeta`: it is uniformly continuous.
* `padicZeta_natCast`: at `s = n ∈ ℕ` it is `ζ*(1 − k)`, `k = i + (p − 1) n`.
* `padicZeta_unique`: it is the only continuous function with these values.
* `zetaReg_eq_riemannZeta`: `ζ*(1 − k) = (1 − p^{k−1}) · riemannZeta (1 − k)` in `ℂ`, so the
  interpolated values are Mathlib's `ζ` with the Euler factor at `p` removed.

The parameter is `s = n`, the position along the class; Washington's `L_p(1 − k, ω^i)` is the same
function read through `k = i + (p − 1) s`.

Reference: L. C. Washington, *Introduction to Cyclotomic Fields*, 2nd ed., GTM 83, §5.2 and
Cor. 5.14; T. Kubota, H.-W. Leopoldt, *Eine p-adische Theorie der Zetawerte I*, J. reine angew.
Math. 214/215 (1964).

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

variable (p i)

/-- The natural numbers inside `ℤ_p`. -/
def natPts : Set ℤ_[p] := Set.range (Nat.cast : ℕ → ℤ_[p])

lemma dense_natPts : Dense (natPts p) := PadicInt.denseRange_natCast

/-- The Kummer values as a function on `ℕ ⊆ ℤ_p`. -/
noncomputable def onNat (x : natPts p) : ℚ_[p] :=
  (zetaReg p (weight p i (Classical.choose x.2)) : ℚ_[p])

variable {p i}

lemma onNat_eq (x : natPts p) (n : ℕ) (h : (n : ℤ_[p]) = x.1) :
    onNat p i x = (zetaReg p (weight p i n) : ℚ_[p]) := by
  have hc := Classical.choose_spec x.2
  have : Classical.choose x.2 = n := Nat.cast_injective (R := ℤ_[p]) (hc.trans h.symm)
  simp only [onNat, this]

lemma uniformInducing_val : IsUniformInducing (Subtype.val : natPts p → ℤ_[p]) :=
  isUniformEmbedding_subtype_val.isUniformInducing

lemma denseRange_val : DenseRange (Subtype.val : natPts p → ℤ_[p]) :=
  (dense_natPts p).denseRange_val

/-- **Kummer = uniform continuity.** -/
theorem uniformContinuous_onNat (hi : Admissible p i) : UniformContinuous (onNat p i) := by
  rw [Metric.uniformContinuous_iff]
  intro ε hε
  have hp1 : (1 : ℝ) < p := by exact_mod_cast hp.out.one_lt
  obtain ⟨m, hm⟩ := exists_pow_lt_of_lt_one hε (inv_lt_one_of_one_lt₀ hp1)
  refine ⟨(p : ℝ) ^ (-(m : ℤ)), zpow_pos (by linarith) _, ?_⟩
  rintro ⟨a, n, rfl⟩ ⟨b, n', rfl⟩ hab
  rw [onNat_eq _ n rfl, onNat_eq _ n' rfl, dist_eq_norm, ← Rat.cast_sub, Padic.eq_padicNorm]
  rw [Subtype.dist_eq, dist_eq_norm] at hab
  have hdiv : ((p : ℤ) ^ m) ∣ ((n : ℤ) - n') := by
    rw [← PadicInt.norm_int_le_pow_iff_dvd]
    push_cast; exact hab.le
  have key := padicNorm_zetaReg_weight_sub_le hi (e := m + 1) (by omega)
    (by simpa using hdiv)
  calc ((padicNorm p (zetaReg p (weight p i n) - zetaReg p (weight p i n')) : ℚ) : ℝ)
      ≤ (((p : ℚ)⁻¹ ^ (m + 1) : ℚ) : ℝ) := by exact_mod_cast key
    _ ≤ ((p : ℝ)⁻¹) ^ m := by
        push_cast
        exact pow_le_pow_of_le_one (inv_nonneg.2 (Nat.cast_nonneg _))
          (inv_le_one_of_one_le₀ hp1.le) (Nat.le_succ m)
    _ < ε := hm

variable (p i)

/-- **The `p`-adic zeta function on the class `i`**, `ζ_{p,i} : ℤ_p → ℚ_p`: the extension by
density of `n ↦ ζ*(1 − (i + (p − 1) n))` from `ℕ` to `ℤ_p`. -/
noncomputable def padicZeta : ℤ_[p] → ℚ_[p] :=
  (uniformInducing_val.isDenseInducing denseRange_val).extend (onNat p i)

variable {p i}

/-- `ζ_{p,i}` is uniformly continuous on `ℤ_p`. -/
theorem uniformContinuous_padicZeta (hi : Admissible p i) : UniformContinuous (padicZeta p i) :=
  uniformContinuous_uniformly_extend uniformInducing_val denseRange_val (uniformContinuous_onNat hi)

theorem continuous_padicZeta (hi : Admissible p i) : Continuous (padicZeta p i) :=
  (uniformContinuous_padicZeta hi).continuous

/-- **Interpolation.** At `s = n ∈ ℕ`, `ζ_{p,i}(n) = ζ*(1 − k)` with `k = i + (p − 1) n`. -/
theorem padicZeta_natCast (hi : Admissible p i) (n : ℕ) :
    padicZeta p i (n : ℤ_[p]) = (zetaReg p (i + (p - 1) * n) : ℚ_[p]) := by
  have := uniformly_extend_of_ind uniformInducing_val denseRange_val (uniformContinuous_onNat hi)
    ⟨(n : ℤ_[p]), n, rfl⟩
  rw [onNat_eq _ n rfl] at this
  exact this

/-- **Uniqueness.** `ζ_{p,i}` is the only continuous function on `ℤ_p` with these values on `ℕ`. -/
theorem padicZeta_unique (hi : Admissible p i) (f : ℤ_[p] → ℚ_[p]) (hf : Continuous f)
    (hval : ∀ n : ℕ, f n = (zetaReg p (i + (p - 1) * n) : ℚ_[p])) : f = padicZeta p i :=
  PadicInt.denseRange_natCast.equalizer hf (continuous_padicZeta hi)
    (funext fun n => by simp only [Function.comp_apply, hval, padicZeta_natCast hi])

/-- The regularised values are Mathlib's `ζ` at negative odd integers with the Euler factor at `p`
removed: for even `k ≥ 2`, `ζ*(1 − k) = (1 − p^{k−1}) · ζ(1 − k)`. -/
theorem zetaReg_eq_riemannZeta (p : ℕ) {k : ℕ} (hk : 2 ≤ k) (he : Even k) :
    (zetaReg p k : ℂ) = (1 - (p : ℂ) ^ (k - 1)) * riemannZeta (1 - k) := by
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  have hz := riemannZeta_neg_nat_eq_bernoulli j
  have hj : Odd j := by
    rcases he with ⟨r, hr⟩; exact ⟨r - 1, by omega⟩
  have h1 : (1 : ℂ) - ((j + 1 : ℕ) : ℂ) = -(j : ℂ) := by push_cast; ring
  rw [h1, hz, hj.neg_one_pow]
  simp only [zetaReg, Nat.add_sub_cancel]
  push_cast
  ring

end QOU.Infra.PadicZetaKummer

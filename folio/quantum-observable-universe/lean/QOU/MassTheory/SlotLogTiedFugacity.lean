import QOU.LiftingDescent.GmLogUniversal
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

set_option autoImplicit false

/-!
# QOU.MassTheory.SlotLogTiedFugacity

**N17 needs only two slot levels at one fugacity** (mass-tower named choice N17, 2026-12-07).

The slot functional is `f(x) = h Σ_m ln(1 + x q^{−(2m+1)})`. Every slot site `m` has the same
fugacity `x`; only its level weight `a_m = q^{−(2m+1)}` differs. The formal-group argument of
`SlotLogUniqueness` (PR 11733) treats two sites as independent formal variables `s`, `t`. The slot
never supplies independent variables: its sites are tied to the one fugacity. This file shows the
tie costs nothing.

* `TiedAdditive a b F`: `F(x(a + b + abx)) = F(ax) + F(bx)` in `R⟦x⟧`, i.e. a functional of the
  site factor is additive when the two sites `1 + ax`, `1 + bx` are combined. One variable.
* `tied_eq_zero`, `tied_unique`: if `(a + b)ⁿ − aⁿ − bⁿ` is a non-zero-divisor for `n ≥ 2`, a
  tied-additive `F` is fixed by its linear term `F₁`, and `F(0) = 0` (any commutative ring,
  division-free).
* `tied_reg_of_pos`: on positive weights over an ordered ring the condition holds, since
  `(a + b)ⁿ − aⁿ − bⁿ > 0`. The slot weights `q⁻¹`, `q⁻³` (levels `m = 0, 1`) are positive for
  `q > 0`.
* `logOnePlus_tiedAdditive`, `tied_eq_smul_log`: over a `ℚ`-algebra, `log(1 + t)` is tied-additive
  (specialise the universal identity `logOnePlus_subst_mulLaw` at `X = ax`, `Y = bx`), so a
  tied-additive `F` equals `F₁ · log(1 + t)`.

Human statement: *if the cost of a slot depends only on its factor and is additive when two
levels of the same slot are combined, it is a constant times the logarithm of the factor.* Two
levels suffice; independent fugacities are not needed.

What N17 still chooses: that the cost of a set of slot levels is one function of their joint
factor, additive over disjoint sets of levels. Pure algebra; no measured value.

-- Ref: [hazewinkel1978] M. Hazewinkel, Formal Groups and Applications, Academic Press (1978),
--   §1.6 (a morphism to the additive law is determined by its linear term over a ℚ-algebra).
-/

namespace QOU.MassTheory.SlotLogTiedFugacity

open PowerSeries

noncomputable section

variable {R : Type*} [CommRing R]

theorem coeff_pow_X_mul (u : R⟦X⟧) (n d : ℕ) :
    coeff n ((X * u) ^ d) = if d ≤ n then coeff (n - d) (u ^ d) else 0 := by
  rw [mul_pow, coeff_X_pow_mul']

/-- If `G` has no coefficient below `n`, the `n`-th coefficient of `G(x·u)` is `G_n · u(0)ⁿ`. -/
theorem coeff_subst_X_mul_of_low (u G : R⟦X⟧) (n : ℕ) (hG : ∀ k < n, coeff k G = 0) :
    coeff n (G.subst (X * u)) = coeff n G * (constantCoeff u) ^ n := by
  have hb : HasSubst (X * u : R⟦X⟧) := HasSubst.of_constantCoeff_zero' (by simp)
  rw [coeff_subst' hb, finsum_eq_single _ n]
  · rw [coeff_pow_X_mul, if_pos le_rfl, Nat.sub_self, coeff_zero_eq_constantCoeff_apply, map_pow,
      smul_eq_mul]
  · intro d hd
    rcases lt_or_gt_of_ne hd with h | h
    · rw [hG d h, zero_smul]
    · rw [coeff_pow_X_mul, if_neg (by omega), smul_zero]

/-- **Additivity over two slot sites with tied fugacities.** The sites have factors `1 + a x` and
`1 + b x` (one fugacity `x`, level weights `a`, `b`); their joint factor is
`(1 + a x)(1 + b x) = 1 + x (a + b + a b x)`. A functional `F` of the factor is additive over the
two sites when `F(x (a + b + a b x)) = F(a x) + F(b x)`, one variable only. -/
def TiedAdditive (a b : R) (F : R⟦X⟧) : Prop :=
  F.subst (X * (C (a + b) + C (a * b) * X)) = F.subst (X * C a) + F.subst (X * C b)

/-- Tied additivity is linear in `F`. -/
theorem TiedAdditive.sub {a b : R} {F G : R⟦X⟧} (hF : TiedAdditive a b F)
    (hG : TiedAdditive a b G) : TiedAdditive a b (F - G) := by
  unfold TiedAdditive at *
  have h1 : HasSubst (X * (C (a + b) + C (a * b) * X) : R⟦X⟧) :=
    HasSubst.of_constantCoeff_zero' (by simp)
  have h2 : HasSubst (X * C a : R⟦X⟧) := HasSubst.of_constantCoeff_zero' (by simp)
  have h3 : HasSubst (X * C b : R⟦X⟧) := HasSubst.of_constantCoeff_zero' (by simp)
  have e : ∀ {c : R⟦X⟧} (hc : HasSubst c), (F - G).subst c = F.subst c - G.subst c := by
    intro c hc
    rw [sub_eq_add_neg, subst_add hc, sub_eq_add_neg, ← neg_one_smul R G, subst_smul hc,
      neg_one_smul]
  rw [e h1, e h2, e h3, hF, hG]
  ring

/-- The coefficient identity read at order `n`, once all lower coefficients vanish:
`G_n · (a + b)ⁿ = G_n · aⁿ + G_n · bⁿ`. -/
theorem tied_coeff (a b : R) (G : R⟦X⟧) (hG : TiedAdditive a b G) (n : ℕ)
    (hlow : ∀ k < n, coeff k G = 0) :
    coeff n G * (a + b) ^ n = coeff n G * a ^ n + coeff n G * b ^ n := by
  have h := congrArg (coeff n) hG
  rw [coeff_subst_X_mul_of_low (C (a + b) + C (a * b) * X) G n hlow,
    (coeff n).map_add, coeff_subst_X_mul_of_low (C a) G n hlow,
    coeff_subst_X_mul_of_low (C b) G n hlow] at h
  simpa using h

/-- **Uniqueness with tied fugacities.** If `G` is additive over two tied slot sites, has no
linear term, and `(a + b)ⁿ − aⁿ − bⁿ` is not a zero divisor for `n ≥ 2`, then `G = 0`. -/
theorem tied_eq_zero (a b : R) (G : R⟦X⟧) (hG : TiedAdditive a b G) (h1 : coeff 1 G = 0)
    (hreg : ∀ n, 2 ≤ n → ∀ r : R, r * ((a + b) ^ n - a ^ n - b ^ n) = 0 → r = 0) : G = 0 := by
  ext n
  rw [map_zero]
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    have hc := tied_coeff a b G hG n ih
    rcases n with _ | _ | m
    · simp only [pow_zero, mul_one] at hc
      linear_combination -hc
    · exact h1
    · apply hreg (m + 2) (by omega)
      linear_combination hc

/-- **The slot functional is fixed by its linear term, from two tied sites.** Two functionals
additive over the same two tied sites with the same linear term coincide. -/
theorem tied_unique (a b : R) (F F' : R⟦X⟧) (hF : TiedAdditive a b F) (hF' : TiedAdditive a b F')
    (h1 : coeff 1 F = coeff 1 F')
    (hreg : ∀ n, 2 ≤ n → ∀ r : R, r * ((a + b) ^ n - a ^ n - b ^ n) = 0 → r = 0) : F = F' := by
  have := tied_eq_zero a b (F - F') (hF.sub hF') (by rw [map_sub, h1, sub_self]) hreg
  exact sub_eq_zero.mp this

/-- On positive level weights over an ordered ring the regularity hypothesis holds:
`(a + b)ⁿ − aⁿ − bⁿ > 0` for `n ≥ 2`. -/
theorem tied_gap_pos {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] {a b : S}
    (ha : 0 < a) (hb : 0 < b) (n : ℕ) (hn : 2 ≤ n) : 0 < (a + b) ^ n - a ^ n - b ^ n := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 2 := ⟨n - 2, by omega⟩
  have hle := pow_add_pow_le ha.le hb.le (Nat.succ_ne_zero m)
  have hab : 0 < a * b ^ (m + 1) + b * a ^ (m + 1) := by positivity
  have hmul := mul_le_mul_of_nonneg_left hle (by positivity : (0 : S) ≤ a + b)
  have e : (a + b) ^ (m + 2) - a ^ (m + 2) - b ^ (m + 2) =
      ((a + b) * (a + b) ^ (m + 1) - (a + b) * (a ^ (m + 1) + b ^ (m + 1))) +
        (a * b ^ (m + 1) + b * a ^ (m + 1)) := by ring
  rw [e]
  exact add_pos_of_nonneg_of_pos (sub_nonneg.mpr hmul) hab

theorem tied_reg_of_pos {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    {a b : S} (ha : 0 < a) (hb : 0 < b) :
    ∀ n, 2 ≤ n → ∀ r : S, r * ((a + b) ^ n - a ^ n - b ^ n) = 0 → r = 0 := by
  intro n hn r hr
  rcases mul_eq_zero.mp hr with h | h
  · exact h
  · exact absurd h (tied_gap_pos ha hb n hn).ne'

section Log

variable {K : Type*} [CommRing K] [Algebra ℚ K]

open FormalGroups FormalGroups.GmLog in
/-- **Existence:** `log(1 + t)` is additive over two tied sites, for any level weights `a`, `b`.
Specialise the universal identity `L(X + Y + XY) = L(X) + L(Y)` at `X = a x`, `Y = b x`. -/
theorem logOnePlus_tiedAdditive (a b : K) : TiedAdditive a b (logOnePlus (K := K)) := by
  let σ : Fin 2 × Unit → K⟦X⟧ := fun i => if i.1 = 0 then X * C a else X * C b
  have hσ : MvPowerSeries.HasSubst σ := by
    apply MvPowerSeries.hasSubst_of_constantCoeff_zero
    intro i
    simp only [σ]
    split_ifs
    · exact (show PowerSeries.constantCoeff (X * C a : K⟦X⟧) = 0 by simp)
    · exact (show PowerSeries.constantCoeff (X * C b : K⟦X⟧) = 0 by simp)
  have comp : ∀ (c : MvPowerSeries (Fin 2 × Unit) K), HasSubst c →
      MvPowerSeries.subst σ (PowerSeries.subst c (logOnePlus (K := K))) =
        PowerSeries.subst (MvPowerSeries.subst σ c) (logOnePlus (K := K)) := by
    intro c hc
    rw [PowerSeries.subst, MvPowerSeries.subst_comp_subst_apply hc.const hσ]
    rfl
  have h := congrArg (MvPowerSeries.subst σ) (logOnePlus_subst_mulLaw (K := K))
  have h0 : HasSubst (MvPowerSeries.X ((0 : Fin 2), ()) : MvPowerSeries (Fin 2 × Unit) K) :=
    HasSubst.X _
  have h1 : HasSubst (MvPowerSeries.X ((1 : Fin 2), ()) : MvPowerSeries (Fin 2 × Unit) K) :=
    HasSubst.X _
  have hm : HasSubst (xx + yy + xx * yy : MvPowerSeries (Fin 2 × Unit) K) :=
    HasSubst.of_constantCoeff_zero (by simp)
  try simp only at h
  rw [MvPowerSeries.subst_add hσ, comp _ hm, comp _ h0, comp _ h1] at h
  rw [MvPowerSeries.subst_add hσ, MvPowerSeries.subst_add hσ, MvPowerSeries.subst_mul hσ,
    MvPowerSeries.subst_X hσ, MvPowerSeries.subst_X hσ] at h
  unfold TiedAdditive
  convert h using 2
  · simp only [σ]
    simp only [Fin.isValue, ↓reduceIte, one_ne_zero, map_add, map_mul]
    ring
  all_goals simp [σ]

open FormalGroups FormalGroups.GmLog in
/-- **The slot functional is `h · log` from two tied sites.** Over a `ℚ`-algebra, if `F` is
additive over two tied slot sites with regular level weights, then `F = F₁ · log(1 + t)`. -/
theorem tied_eq_smul_log (a b : K) (F : K⟦X⟧) (hF : TiedAdditive a b F)
    (hreg : ∀ n, 2 ≤ n → ∀ r : K, r * ((a + b) ^ n - a ^ n - b ^ n) = 0 → r = 0) :
    F = coeff 1 F • logOnePlus (K := K) := by
  have hL := logOnePlus_tiedAdditive (K := K) a b
  have hs : TiedAdditive a b (coeff 1 F • logOnePlus (K := K)) := by
    unfold TiedAdditive at *
    have e : ∀ {c : K⟦X⟧} (hc : HasSubst c),
        (coeff 1 F • logOnePlus (K := K)).subst c = coeff 1 F • (logOnePlus (K := K)).subst c :=
      fun hc => subst_smul hc _ _
    rw [e (HasSubst.of_constantCoeff_zero' (by simp)), e (HasSubst.of_constantCoeff_zero' (by simp)),
      e (HasSubst.of_constantCoeff_zero' (by simp)), hL, smul_add]
  refine tied_unique a b F _ hF hs ?_ hreg
  rw [LinearMap.map_smul_of_tower, coeff_logOnePlus_one, smul_eq_mul, mul_one]

end Log

end

end QOU.MassTheory.SlotLogTiedFugacity

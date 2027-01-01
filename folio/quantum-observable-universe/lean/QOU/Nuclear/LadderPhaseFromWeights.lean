/-
Copyright (c) 2026 litlfred. All rights reserved.

# The ladder phase against the Wedderburn weights: what is determined, and what is not

Bean `qou-q2oa` (parent `qou-cdx1`, tranche `qou-cds1`). Companion probe
`computations/qbeta/qbeta_ladder_phase_from_wedderburn_weights.py`.

## The question

The Q_β precision ladder's N=1 rung carries the phase

  `alpha = (z - 1) * h / 2`,   `h = q - q⁻¹`

(`QOU.QBeta.phaseTwice z h = (z-1)*h`, carried doubled so the parity
bookkeeping needs no division). Per
`computations/qbeta/qbeta_d_frame_ladder_structure_probe.py` assertion A1 it
is the ONLY place a Markov-trace convention enters the entire ladder.

PR #5187 asserted `alpha = -h/4 - (h/2)*y_(2,1)` and **retracted** it: the
relation was read off the vector `(z, 1/2-z, z)`, which satisfies the
normalisation and **fails** the other two Markov conditions (PR #5185), so
`1/2 - z` is not `y_(2,1)`. The retracted relation was therefore not merely
inaccurate but **tautological** — fed its own instance it returns `alpha`
identically (probe check A0/A0b), so no arithmetic check could have caught
it. Only checking the instance's defining conditions could.

This file asks what `alpha` is against the weights that DO satisfy all three
conditions, and answers in two halves — one negative, one positive.

## The negative half (§3): `alpha` is not a function of the weights

`no_weight_function_gives_phase` is a **structural exclusion with a named
proved invariant** (AGENTS.md §"Before declaring refuted", scope (b)): the
invariant is bar-parity. Every convention-D weight is bar-EVEN — proved in
this corpus as `markovWeightsD_y21_barEven` / `markovWeightsD_y3_barEven`
(`QOU.QBeta.MarkovWeightsConventionD`), and re-verified symbolically for
n = 2..9 in the probe — so any function of the weight vector is bar-invariant.
The phase is not: `phaseTwice_bar_anomaly` gives `bar(alpha) + alpha = h²/2`,
so `alpha` is bar-invariant iff `alpha = h²/4`, i.e. iff `2z - h = 2`. Under D
that fails (`zD_loopMean_sub_two_num`, `quartic_neg_on_Icc_one_two`).

This settles the bean's question in the form the bean itself allows: *"Derive
`alpha` from the weight vector above, or establish that it is not determined
by the weights alone — a clean negative is a result here."*

## The positive half (§1-§2): what the weights DO determine, and how much

The weights determine `alpha` completely **once `h` is supplied**, and the
n-dependence collapses entirely:

1. `chi_sigma_collapse` — for every `λ`, with `mp`/`mm` the multiplicities of
   the `σ₁`-eigenvalues `q` and `-q⁻¹` on `V_λ`,
   `2*χ_λ(σ₁) - h*f^λ = [2]_q * (mp - mm)`, and `mp - mm` is the ORDINARY
   `S_n` character `χ^λ(τ)` at a transposition (the `q → 1` specialisation).
   Pure `field_simp`/`ring`. **This is where the bar-odd `h` cancels.**
2. `loopMean_eq_twoQ_mul_moment` — summing (1) against the two Markov
   conditions `Σ f^λ y_λ = 1` and `Σ χ_λ(σ₁) y_λ = z` gives, over any finite
   index and in ANY convention,
   `2z - h = [2]_q * Ξ`,  `Ξ := Σ_λ χ^λ(τ) * y_λ`.
3. `moment_independent_of_index` — since the left-hand side `2z - h` contains
   no `n`, the moment `Ξ` is **the same for every `n`**. This is a two-line
   consequence, but it is the content: n-independence is forced, not observed.
   (Its value under D is `(1+q⁴)/(1+q²)²` — `zD_loopMean_eq_twoQ_mul_xi`.
   The probe confirms `Ξ_n` computed from the actual weights matches for
   n = 2..9, by Frobenius `Σ_λ χ^λ(μ)s_λ = p_μ` with `μ = (2,1^{n-2})`.)
4. `phaseTwice_eq_moment_form` — hence
   `alpha = (h/4)*([2]_q*Ξ + h - 2)`.

So the bar-odd content of `alpha` comes from the `h` factor and nothing else,
and the weights supply its bar-even multiplier. `MarkovWeightsConventionD`
already named `h` as a permitted source ("it must come from elsewhere — the
`h` factor, the Kashiwara `f̃₁` shift, or the framing"); what is added here is
that the multiplier is **pinned**, and pinned by an n-independent functional.

## Scope — what this does NOT do

* The ansatz `alpha = (z-1)h/2` is **asserted upstream**, not derived here
  (`LadderPhaseMirrorCovariance` calls it "the asserted phase"). §1-§2 derive
  what that ansatz EQUALS in terms of the weights; they do not derive the
  ansatz.
* No `c_k` value, tier, or wiring changes. Every `c_k` conclusion in the
  corpus is convention-C-frame and has NOT been re-derived under D (bean
  `qou-cds1`); nothing here re-derives one. The `qbeta-decay` channel's
  registration is untouched.
* §2 is an identity following from the Markov *defining* conditions. It is
  not an independent determination of `z` from the weights — §3 proves no
  such determination exists.
* No experimental Q_β is inverted anywhere. `alpha` here is an exact rational
  function of `q`; the production `c₃ = (Q_codata/Q_N2 - 1)/u³` is a CODATA
  inversion and a fit in every convention, and is not used.

Base ring (§7c): this whole file is generic `[Field F]` — the σ₁ eigenvalue
`-q⁻¹` forces inverses but nothing archimedean. The one statement that needs
an ordering (that the quartic of §4 really is nonzero at the substrate pin)
is an `ℝ`-specialisation and therefore lives in a separate file,
`QOU.QBeta.LadderPhaseSubstratePin`.

Sorry-free.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import QOU.Nuclear.LadderPhaseMirrorCovariance

namespace QOU.QBeta
open _root_.ZBarParity

open Finset

/-! ## §1. The character collapse: where the bar-odd `h` cancels

`σ₁` satisfies the Hecke relation, so on any irreducible `V_λ` it acts with
the two eigenvalues `q` and `-q⁻¹`, with multiplicities `mp` and `mm`
summing to `f^λ = dim V_λ`. Hence `χ_λ(σ₁) = q*mp - q⁻¹*mm`.

The combination `2*χ_λ(σ₁) - h*f^λ` then loses every trace of `h`: -/

variable {F : Type*} [CommRing F]

/-- The quantum integer `[2]_q = q + q⁻¹`. Bar-EVEN, unlike `h = q - q⁻¹`. -/
noncomputable def twoQ (q : F) : F := q + Ring.inverse q

/-- **`2·χ_λ(σ₁) - h·f^λ = [2]_q·(mp - mm)`.** -/
theorem chi_sigma_collapse (q mp mm : F) :
    2 * (q * mp - Ring.inverse q * mm) - (q - Ring.inverse q) * (mp + mm)
      = twoQ q * (mp - mm) := by
  unfold twoQ; ring

/-! ## §2. The loop-mean identity, and the collapse of the `n`-dependence -/

/-- **`2z - h = [2]_q · Ξ`**, where `Ξ = Σ_λ χ^λ(τ)·y_λ`. -/
theorem loopMean_eq_twoQ_mul_moment {ι : Type*} (s : Finset ι)
    (q z : F) (y mp mm : ι → F)
    (hnorm : ∑ i ∈ s, (mp i + mm i) * y i = 1)
    (hsigma : ∑ i ∈ s, (q * mp i - Ring.inverse q * mm i) * y i = z) :
    2 * z - (q - Ring.inverse q) = twoQ q * ∑ i ∈ s, (mp i - mm i) * y i := by
  have key : ∀ i ∈ s,
      twoQ q * ((mp i - mm i) * y i)
        = 2 * ((q * mp i - Ring.inverse q * mm i) * y i)
          - (q - Ring.inverse q) * ((mp i + mm i) * y i) := by
    intro i _
    have := chi_sigma_collapse q (mp i) (mm i)
    linear_combination (y i) * this.symm
  symm
  calc twoQ q * ∑ i ∈ s, (mp i - mm i) * y i
      = ∑ i ∈ s, twoQ q * ((mp i - mm i) * y i) := by
        rw [Finset.mul_sum]
    _ = ∑ i ∈ s, (2 * ((q * mp i - Ring.inverse q * mm i) * y i)
          - (q - Ring.inverse q) * ((mp i + mm i) * y i)) := Finset.sum_congr rfl key
    _ = 2 * (∑ i ∈ s, (q * mp i - Ring.inverse q * mm i) * y i)
          - (q - Ring.inverse q) * ∑ i ∈ s, (mp i + mm i) * y i := by
        simp [Finset.sum_sub_distrib, Finset.mul_sum]
    _ = 2 * z - (q - Ring.inverse q) := by rw [hnorm, hsigma]; ring

/-- **The transposition moment does not depend on `n`.** -/
theorem moment_independent_of_index (q z Ξ₁ Ξ₂ : F) (h2 : IsUnit (twoQ q))
    (h₁ : 2 * z - (q - Ring.inverse q) = twoQ q * Ξ₁)
    (h₂ : 2 * z - (q - Ring.inverse q) = twoQ q * Ξ₂) : Ξ₁ = Ξ₂ :=
  h2.mul_left_cancel (h₁ ▸ h₂)

/-- **The phase in moment form: `4α = [2]_q·Ξ·h + h² - 2h`.** -/
theorem phaseTwice_eq_moment_form (q z Ξ : F)
    (hmom : 2 * z - (q - Ring.inverse q) = twoQ q * Ξ) :
    2 * phaseTwice z (q - Ring.inverse q) - (q - Ring.inverse q) ^ 2
      = (twoQ q * Ξ - 2) * (q - Ring.inverse q) := by
  rw [phaseTwice_projected_eq_loopMean z (q - Ring.inverse q)]
  unfold loopMeanTwice
  linear_combination (q - Ring.inverse q) * hmom

/-! ## §3. The negative half: `alpha` is NOT a function of the weights -/

/-- **The core clash: the phase is not bar-fixed.** -/
theorem phaseTwice_not_bar_fixed [IsDomain F] (z h : F) (hh : h ≠ 0)
    (hne : 2 * z - h ≠ 2) :
    phaseTwice (z - h) (-h) ≠ phaseTwice z h := by
  intro hEq
  have hprod : h * (2 * z - h - 2) = 0 := by
    unfold phaseTwice at hEq
    linear_combination -hEq
  rcases mul_eq_zero.mp hprod with hc | hc
  · exact hh hc
  · exact hne (by linear_combination hc)

/-- **No function of the weight vector reproduces the ladder phase.** -/
theorem no_weight_function_gives_phase [IsDomain F] {Y : Type*} (G : Y → F) (y ybar : Y)
    (z zb h : F)
    (hh : h ≠ 0) (hne : 2 * z - h ≠ 2)
    (hbar : zb = z - h) (hy : ybar = y)
    (hF : phaseTwice z h = G y)
    (hFbar : phaseTwice zb (-h) = G ybar) : False := by
  subst hy
  subst hbar
  exact phaseTwice_not_bar_fixed z h hh hne (by rw [hFbar, hF])

/-! ## §4. Convention D: the loop mean and the exclusion's hypothesis, algebraically -/

/-- **`2·z_D - h - 2` has numerator `q⁴ - 2q³ - 2q + 1`.** -/
theorem zD_loopMean_sub_two_num (q : F) (hq : IsUnit q) (hd : IsUnit (q ^ 2 + 1)) :
    (2 * zD q - (q - Ring.inverse q) - 2) * (q * (q ^ 2 + 1))
      = q ^ 4 - 2 * q ^ 3 - 2 * q + 1 := by
  unfold zD
  have eq : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  have ed : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ hd
  linear_combination (2 * q ^ 4) * ed + (q ^ 2 + 1) * eq

/-- **The D-frame loop mean, in closed form.** -/
theorem zD_loopMean_eq_twoQ_mul_xi (q : F) (hq : IsUnit q) (hd : IsUnit (q ^ 2 + 1)) :
    2 * zD q - (q - Ring.inverse q) = twoQ q * ((q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2)) := by
  unfold zD twoQ
  have eq : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  have ed : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ hd
  rw [← Ring.inverse_pow]
  grind

/-- The same, denominator-cleared: `(2·z_D - h)·q·(q²+1) = q⁴ + 1`. -/
theorem zD_loopMean_num (q : F) (hq : IsUnit q) (hd : IsUnit (q ^ 2 + 1)) :
    (2 * zD q - (q - Ring.inverse q)) * (q * (q ^ 2 + 1)) = q ^ 4 + 1 := by
  unfold zD
  have eq : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  have ed : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ hd
  linear_combination (2 * q ^ 4) * ed + (q ^ 2 + 1) * eq

end QOU.QBeta

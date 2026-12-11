import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic
import QOU.Core.RingInverse
/-
# The bond decay rates are the transfer matrix's spectral ratio

Bean `qou-cds1`, Step 28. Computed in
`computations/qbeta/qbeta_bond_decay_rates_from_transfer_spectrum_probe.py` (5/5).

Step 27 stopped because an all-pairs nucleon coupling needs a falloff rate per
bond type, and three fitted rates would be three free parameters. They are not
free. `chi_monotone_transfer._alpha_beta` reduces each fine-Bratteli transfer
step by Cayley–Hamilton,

    O_g = ∏_j (σ_g + d_j·1) = α·σ_g + β·I ,
    E₁ = ∏_j (q + d_j) ,   E₂ = ∏_j (−1/q + d_j) ,

so `E₁, E₂` **are** the step's spectrum and the falloff carried across one bond
is the spectral ratio `E₂/E₁`. For the corpus's own single-letter bond templates
that is a closed form in `q`, proved below:

| bond | template | offset `d` | `E₂/E₁` |
|---|---|---|---|
| p–p | `σ` | `0` | `−1/q²` |
| n–n | `σ⁻¹` | `−h` | `−q²` |
| p–n | average | `−h/2` | `−1` exactly |

## They are not independent

`rates_dependent`: `r_pp · r_nn = r_pn²`, and `rate_ratio`: `r_nn / r_pp = q⁴`.
One exact relation among three rates, so **one** degree of freedom — `q²` — not
three. An all-pairs coupling built on these adds no parameter to the framework.

## They are sector-indexed, by bar parity

`interaction-sector-taxonomy.md` classifies the three interaction sectors by the
bar involution `q ↦ 1/q`: strong is bar-even (cosh channel), weak bar-odd (sinh),
and electromagnetic is provably the cell admitting no pure parity. The rates
reproduce it. `bar_exchange`: p–p and n–n swap under the bar, while `bar_fixed`
says p–n does not move. Hence their **product** is bar-even (strong) and their
**ratio** bar-odd (weak).

The p–n bond sits at the intertwiner point, and `pn_departure_in_q` says what
moves it off `−1`: the colour weight `d = −h(½ − δ/4)` gives

    1 − |r_pn| = 2δ(q²−1) / (δ(q²−1) + 2q² + 2)  =  tanh(ln q)·δ + O(δ²),

because `tanh_log_eq`: `tanh(ln q) = (q²−1)/(q²+1)`.

> **🛑 The electromagnetic reading of that coefficient is WITHDRAWN
> (2026-09-01, bean `qou-i9gk`).** This file previously said `tanh(ln q₀) =
> 0.103963710` is "exactly the odd-to-even ratio the taxonomy derives for the
> electromagnetic coupling", implying a link. It is a **triviality**, three ways:
> a census finds 5 of 12 unrelated corpus `q`-quantities have that ratio and
> **`q` alone is one of them** (every quantum integer is bar-even, so
> `[9]_q[10]_q` divides out of the taxonomy's coupling and contributes nothing to
> the number); `X = q·B` with `B` bar-even gives the ratio identically for *any*
> `B`; and `tanh(ln q)` **is** `h/(q+1/q)`, the ratio of the most basic bar-odd
> and bar-even quantities — which is exactly how it arises here (numerator `h`
> from the offset, denominator `q+1/q` from the averaged eigenvalue). The two
> "matching" expressions are one expression written twice. The discriminator
> settles it: the taxonomy's *dressed* ratio is `0.10356`, differing from the
> bare by `54×` the measured residual, and the match lands on the **bare**
> value — the algebraic form, not the physical coupling.
>
> `tanh_log_eq` and `pn_departure_*` below are unaffected; only the gloss changes.
> Measured in `computations/qbeta/qbeta_tanh_em_match_is_formal_probe.py` (4/4).

## What is not here

That `δ = flavor_split_leading(q)` vanishes to order `h³` — CAL-3's order, the
pion-sector bar-even channel's — is a **measurement** (`2.99999` in the probe) and belongs in
the witness. So does the coupling word: a non-adjacent nucleon pair has no single
generator to sit on, `σ_g` coupling strands `g` and `g+1` only, so building the
all-pairs braid remains a construction. What is removed here is only the
three-free-parameter objection.
-/

/-!
# BondDecayRates

**Algebraic part, moved out of `QOU.Transcendental.Nuclear.BondDecayRates`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.
-/
namespace QOU.QBeta

/-! ### The transfer step's spectrum, and the rate it carries -/

/-- `E₁` of a one-letter transfer step with offset `d`: the `σ`-eigenvalue `q`
shifted by `d`. -/
def transferE1 {R : Type*} [CommRing R] (q d : R) : R := q + d

/-- `E₂` of the same step: the `σ`-eigenvalue `−1/q` shifted by `d`. -/
noncomputable def transferE2 {R : Type*} [CommRing R] (q d : R) : R := -(Ring.inverse q) + d

/-- The falloff carried across one bond — the transfer step's **spectral gap**,
`|λ₂/λ₁|` with `λ₁` the LARGER-magnitude eigenvalue.

⚠️ **Corrected 2026-09-01.** This first read `E₂/E₁` in the fixed `(q, −1/q)`
order, which is the reciprocal of the gap whenever `|E₂| > |E₁|` — as it is for
`n–n`. `σ⁻¹` has `σ`'s spectrum up to sign, so the gap is `1/q²` for **both**
like-nucleon bonds, not `1/q²` and `q²`. Independently derived on `main` by
bean `qou-brng` (`computations/probes/spectral_gap_bond_decay_probe.py`), which
had it right; the two claims this file built on the wrong ordering — an exact
relation `r_pp·r_nn = r_pn²` and a bar-exchange giving a strong/weak sector
split — are **withdrawn**, not restated. -/
noncomputable def bondRate (q d : ℝ) : ℝ :=
  min |transferE1 q d| |transferE2 q d| / max |transferE1 q d| |transferE2 q d|

/-! ### The two claims that the ordering error cost -/

/-! ### The electromagnetic ratio -/

section Rates

variable {K : Type*} [CommRing K]

open QOU.Core.RingInverse

/-- `1/q · q² = q` and its relatives, for a positive unit `q`: the one fact every rate uses. -/
private theorem inv_sq_mul (q : K) (hu : IsUnit q) :
    Ring.inverse (q ^ 2) * q = Ring.inverse q := by
  rw [sq, inverse_mul_of_isUnit hu hu]
  have e := Ring.mul_inverse_cancel q hu
  linear_combination Ring.inverse q * e

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- **p–p** (`σ`, `d = 0`): the rate is `1/q²`, read fraction-free as `|E₂| = q⁻²·|E₁|`. -/
theorem rate_pp {q : K} (hq : 1 < q) (hu : IsUnit q) :
    |transferE2 q 0| = Ring.inverse (q ^ 2) * |transferE1 q 0| := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hi := inverse_pos_of_pos hq0 hu
  unfold transferE1 transferE2
  rw [add_zero, add_zero, abs_of_pos hq0, abs_neg, abs_of_pos hi, inv_sq_mul q hu]

/-- **n–n** (`σ⁻¹`, `d = −h`, `h = q − 1/q`): the rate is `1/q²`, read fraction-free as `|E₁| = q⁻²·|E₂|`. -/
theorem rate_nn {q : K} (hq : 1 < q) (hu : IsUnit q) :
    |transferE1 q (-(q - Ring.inverse q))|
      = Ring.inverse (q ^ 2) * |transferE2 q (-(q - Ring.inverse q))| := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hi := inverse_pos_of_pos hq0 hu
  unfold transferE1 transferE2
  rw [show q + -(q - Ring.inverse q) = Ring.inverse q by ring,
      show -(Ring.inverse q) + -(q - Ring.inverse q) = -q by ring,
      abs_of_pos hi, abs_neg, abs_of_pos hq0, inv_sq_mul q hu]

/-- **p–n**, strict average (`d = −h/2`): the rate is `−1` **exactly**, for every
`q`, read fraction-free as `E₂ = −E₁`. The averaged interface is the bar-fixed point of the three templates. -/
theorem rate_pn (q : K) (h2 : IsUnit (2 : K)) :
    transferE2 q (-((q - Ring.inverse q) * Ring.inverse 2))
      = -transferE1 q (-((q - Ring.inverse q) * Ring.inverse 2)) := by
  have e := Ring.mul_inverse_cancel (2 : K) h2
  unfold transferE1 transferE2
  linear_combination (-(q - Ring.inverse q)) * e

/-- **WITHDRAWN 2026-09-01.** With the gap correctly magnitude-ordered, `r_pp`
and `r_nn` are *both* `1/q²`, so the exact relation `r_pp · r_nn = r_pn²` this
file previously proved is false as stated (the product is `1/q⁴`, not `1`), and
the bar-exchange that carried the strong/weak sector split is vacuous — equal
rates do not exchange. Recorded as a deletion rather than a restatement: nothing
replaces them.

What survives is below, and it is the part that did not depend on the ordering:
`r_pn = 1` exactly for the averaged interface (equal magnitudes either way), and
its colour-weighted departure carrying `tanh(ln q)`.

**And `like_nucleon_rates_coincide` was empty until 2026-09-03.** The withdrawal
above left it stated as

    theorem like_nucleon_rates_coincide {q : ℝ} (_hq : 1 < q) :
        (1 : ℝ) / q ^ 2 = 1 / q ^ 2 := rfl

— literally `X = X`, closed by `rfl`, with the hypothesis bound under a `_`
because nothing used it. It named the surviving claim and asserted none of it:
`1/q² = 1/q²` holds for every real `q` and says nothing about nucleon bonds. That
is the tautological conclusion AGENTS.md §5 bans, and it was found by
`proof-no-unused-hypothesis-rfl` in the repo's vacuity audit.

It now states what the name says: that the p–p and n–n rates — reached through
**different** expressions, `|E₂|/|E₁|` at `d = 0` versus `|E₁|/|E₂|` at
`d = −h` — are equal, here in the fraction-free cross-multiplied form over any
ordered commutative ring. That is falsifiable (the two sides are different terms; the
ordering error this file records made them `1/q²` and `q²`), and the proof
composes `rate_pp` and `rate_nn`, so it genuinely needs `1 < q`. -/
theorem like_nucleon_rates_coincide {q : K} (hq : 1 < q) (hu : IsUnit q) :
    |transferE2 q 0| * |transferE2 q (-(q - Ring.inverse q))|
      = |transferE1 q (-(q - Ring.inverse q))| * |transferE1 q 0| := by
  rw [rate_pp hq hu, rate_nn hq hu]
  ring

end Rates

section PnDeparture

variable {R : Type*} [CommRing R]

/-- The colour-weighted p–n bond's departure from `−1`, exactly. With
`x = (q + 1/q)/2` and `y = hδ/4`, `|r| = (x − y)/(x + y)` and the departure is
`2y/(x + y)` (over any commutative ring, `1/z` read as `Ring.inverse z`). -/
theorem pn_departure_exact (x y : R) (h : IsUnit (x + y)) :
    1 - (x - y) * Ring.inverse (x + y) = 2 * y * Ring.inverse (x + y) := by
  have e := Ring.mul_inverse_cancel _ h
  · linear_combination (-1) * e

/-- The denominator of the departure, cleared: `1/((q + 1/q)/2 + (q − 1/q)δ/4) = 4q/D` with
`D = δ(q² − 1) + 2q² + 2`. -/
theorem pn_departure_den (q δ : R) (hq : IsUnit q) (h2 : IsUnit (2 : R))
    (hD : IsUnit (δ * (q ^ 2 - 1) + 2 * q ^ 2 + 2)) :
    Ring.inverse ((q + Ring.inverse q) * Ring.inverse 2
        + (q - Ring.inverse q) * δ * Ring.inverse 4)
      = 4 * q * Ring.inverse (δ * (q ^ 2 - 1) + 2 * q ^ 2 + 2) := by
  apply QOU.Core.RingInverse.inverse_eq_of_mul_eq_one
  have e1 := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ h2
  have e4 := Ring.mul_inverse_cancel _ (show IsUnit (4 : R) by
    have : (4 : R) = 2 * 2 := by norm_num
    rw [this]; exact h2.mul h2)
  have eD := Ring.mul_inverse_cancel _ hD
  · linear_combination (-4*q^2*δ*Ring.inverse 4*Ring.inverse (δ * (q ^ 2 - 1) + 2 * q ^ 2
      + 2) - 4*q^2*Ring.inverse 2*Ring.inverse (δ * (q ^ 2 - 1) + 2 * q ^ 2
      + 2) - 8*q*δ*Ring.inverse q*Ring.inverse 2*Ring.inverse 4*Ring.inverse (δ * (q ^ 2 - 1)
      + 2 * q ^ 2 + 2) + 4*q*δ*Ring.inverse q*Ring.inverse 4*Ring.inverse (δ * (q ^ 2 - 1)
      + 2 * q ^ 2 + 2)
      + 16*q*Ring.inverse q*Ring.inverse 2*Ring.inverse 4*Ring.inverse (δ * (q ^ 2 - 1)
      + 2 * q ^ 2 + 2) - 4*q*Ring.inverse q*Ring.inverse 2*Ring.inverse (δ * (q ^ 2 - 1)
      + 2 * q ^ 2 + 2) + 1) * e1
      + (-q*Ring.inverse q*(4*q^2*δ*Ring.inverse 4*Ring.inverse (δ * (q ^ 2 - 1) + 2 * q ^ 2
      + 2) - 16*q^2*Ring.inverse 2*Ring.inverse 4*Ring.inverse (δ * (q ^ 2 - 1) + 2 * q ^ 2 + 2)
      + 4*q^2*Ring.inverse 2*Ring.inverse (δ * (q ^ 2 - 1) + 2 * q ^ 2
      + 2) - 4*q*δ*Ring.inverse q*Ring.inverse 4*Ring.inverse (δ * (q ^ 2 - 1) + 2 * q ^ 2
      + 2) - 16*q*Ring.inverse q*Ring.inverse 2*Ring.inverse 4*Ring.inverse (δ * (q ^ 2 - 1)
      + 2 * q ^ 2 + 2) + 4*q*Ring.inverse q*Ring.inverse 2*Ring.inverse (δ * (q ^ 2 - 1)
      + 2 * q ^ 2 + 2) - 1)) * e2
      + (-2*q*Ring.inverse q*Ring.inverse 2*(4*q^2*Ring.inverse 2*Ring.inverse (δ * (q ^ 2 - 1)
      + 2 * q ^ 2 + 2) + 4*q*Ring.inverse q*Ring.inverse 2*Ring.inverse (δ * (q ^ 2 - 1)
      + 2 * q ^ 2 + 2) - 1)) * e4 + (8*q*Ring.inverse q*Ring.inverse 2*Ring.inverse 4) * eD

/-- Its leading coefficient in `δ` is `(q² − 1)/(q² + 1) = tanh(ln q)`: the
departure is `tanh(ln q)·δ + O(δ²)`. Stated as the exact rational form whose
`δ → 0` limit gives that coefficient. -/
theorem pn_departure_in_q (q δ : R) (hq : IsUnit q) (h2 : IsUnit (2 : R))
    (hD : IsUnit (δ * (q ^ 2 - 1) + 2 * q ^ 2 + 2)) :
    2 * ((q - Ring.inverse q) * δ * Ring.inverse 4)
        * Ring.inverse ((q + Ring.inverse q) * Ring.inverse 2
          + (q - Ring.inverse q) * δ * Ring.inverse 4)
      = 2 * δ * (q ^ 2 - 1) * Ring.inverse (δ * (q ^ 2 - 1) + 2 * q ^ 2 + 2) := by
  rw [pn_departure_den q δ hq h2 hD]
  have e1 := Ring.mul_inverse_cancel q hq
  have e4 := Ring.mul_inverse_cancel _ (show IsUnit (4 : R) by
    have : (4 : R) = 2 * 2 := by norm_num
    rw [this]; exact h2.mul h2)
  · linear_combination (-2*δ*Ring.inverse (δ * (q ^ 2 - 1) + 2 * q ^ 2
      + 2)*(4*q^2*Ring.inverse 4 - q^2 + 1)) * e1
      + (2*q*δ*Ring.inverse q*Ring.inverse (δ * (q ^ 2 - 1) + 2 * q ^ 2 + 2)*(q - 1)*(q + 1)) * e4

end PnDeparture

end QOU.QBeta

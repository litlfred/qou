import QOU.Core.QPowDoubleRootIdentity
import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic

/-!
# First-order writhe expansion of the ribbon-framed chirality factor, as `q → 1`

Archimedean step: T3 chirality_writhe_ribbon_first_order (continuity at `q = 1` of the
second-order remainder; the algebraic double-root identity is in
`QOU.Core.QPowDoubleRootIdentity`).

`prop:chirality-writhe-ribbon-derivation` claims
`a^fr_K(β) = 1 + w(β)·⟨c⟩_β·h + O(h²)` **as `q → 1`**, with `h = q − q⁻¹`.
The library theorem `QOU.BraidKnot.ChiralityWritheRibbon.chirality_writhe_ribbon`
works at one fixed `q` and lets the remainder be `(residual)/h²`, which exists for
every first-order coefficient when `h ≠ 0`; it does not carry the `O(h²)` claim.
This file proves the claim: the remainder is a function `R(q)` that is **continuous
at `q = 1`** (hence bounded near `q = 1`), and the expansion holds on a
neighbourhood of `q = 1`, with channel weights `y_λ(q) χ^λ(β)(q)` that are only
assumed continuous at `q = 1` and an untwisted trace that does not vanish there.

The mechanism is a double root. For an integer `m`, `q^{2m} − 1 − m h` vanishes at
`q = 1` to second order, and so does `h²`; the quotient is a rational function regular
at `q = 1`. For `m = n ≥ 0` this is the polynomial identity (over any commutative ring)

  `q (q^{2n} − 1) − n (q² − 1) = (q − 1)² (S_n(q) − n)`,
  `S_n(q) = Σ_{i < 2n} Σ_{j ≤ i} q^j`,

which gives `q^{2n} = 1 + n h + h² g_n(q)` with `g_n(q) = q (S_n(q) − n)/(q + 1)²`;
negative `m` follow from `q ↦ q⁻¹`, which sends `h ↦ −h`.

Axioms: `propext`, `Classical.choice`, `Quot.sound`.
-/

namespace QOU.Transcendental.BraidsAndKnots.ChiralityWritheRibbonFirstOrder

open Finset Topology Filter
open QOU.Core.QPowDoubleRoot (dblSum double_root_identity)

/-! ## The second-order remainder over `ℝ` -/

/-- `g_n(q) = q (S_n(q) − n) / (q + 1)²`, the second-order coefficient of `q^{2n}`. -/
noncomputable def gNat (n : ℕ) (q : ℝ) : ℝ := q * (dblSum n q - n) / (q + 1) ^ 2

/-- Second-order coefficient for an integer exponent: `g_m(q)` for `m ≥ 0`, and
    `g_{−m}(q⁻¹)` for `m < 0`. -/
noncomputable def gInt (m : ℤ) (q : ℝ) : ℝ :=
  if 0 ≤ m then gNat m.toNat q else gNat (-m).toNat q⁻¹

/-! ## The chirality factor to first order in `h`, as `q → 1` -/

/-- **First-order writhe expansion of the ribbon-framed chirality factor**
    (`prop:chirality-writhe-ribbon-derivation`).

    Finitely many Wedderburn channels `i ∈ s` carry weights `yχ i q = y_λ(q) χ^λ(β)(q)`,
    continuous at `q = 1`, and total contents `κ i`; the untwisted trace
    `U(q) = Σ_i yχ i q` does not vanish at `q = 1`. The ribbon framing by the writhe `w`
    multiplies channel `i` by `q^{2wκ_i}`. Then there is a remainder `R`, **continuous at
    `q = 1`** (so bounded near `q = 1`), such that on a neighbourhood of `q = 1`

      `a^fr(q) = 1 + w · h · ⟨c⟩(q) + R(q) · h²`,   `⟨c⟩ = Σ_i yχ_i κ_i / U`,

    i.e. `a^fr = 1 + w ⟨c⟩ h + O(h²)` as `q → 1`. -/
theorem chirality_writhe_ribbon_first_order {ι : Type*} (s : Finset ι)
    (yχ : ι → ℝ → ℝ) (κ : ι → ℤ) (w : ℤ)
    (hcont : ∀ i ∈ s, ContinuousAt (yχ i) 1)
    (hU : ∑ i ∈ s, yχ i 1 ≠ 0) :
    ∃ R : ℝ → ℝ, ContinuousAt R 1 ∧
      ∀ᶠ q in 𝓝 (1 : ℝ),
        (∑ i ∈ s, yχ i q * q ^ (2 * w * κ i)) / (∑ i ∈ s, yχ i q)
          = 1 + (w : ℝ) * (q - q⁻¹) * ((∑ i ∈ s, yχ i q * (κ i : ℝ)) / (∑ i ∈ s, yχ i q))
            + R q * (q - q⁻¹) ^ 2 := by
  -- Second-order expansion of each framing eigenvalue (q > 0): q^{2n} = 1 + n h + h² g_n(q).
  have pow_two_mul_eq_nat : ∀ (n : ℕ) {q : ℝ}, 0 < q →
      q ^ (2 * n) = 1 + (n : ℝ) * (q - q⁻¹) + (q - q⁻¹) ^ 2 * gNat n q := by
    intro n q hq
    have hq0 : q ≠ 0 := hq.ne'
    have hq1 : q + 1 ≠ 0 := by positivity
    have hE := double_root_identity n q
    unfold gNat
    have key : (q - q⁻¹) ^ 2 * (q * (dblSum n q - n) / (q + 1) ^ 2)
        = (q - 1) ^ 2 * (dblSum n q - n) / q := by
      field_simp
      ring
    have hh : q - q⁻¹ = (q ^ 2 - 1) / q := by field_simp
    rw [key, hh, ← hE]
    field_simp
    ring

  -- g_n is continuous at q = 1 (a quotient of polynomials, denominator 4 at q = 1).
  have continuousAt_gNat : ∀ n : ℕ, ContinuousAt (gNat n) 1 := by
    intro n
    unfold gNat dblSum
    have : ((1 : ℝ) + 1) ^ 2 ≠ 0 := by norm_num
    fun_prop (disch := exact this)

  -- Integer exponents: m < 0 via q ↦ q⁻¹, which sends h ↦ −h.
  have zpow_two_mul_eq : ∀ (m : ℤ) {q : ℝ}, 0 < q →
      q ^ (2 * m) = 1 + (m : ℝ) * (q - q⁻¹) + (q - q⁻¹) ^ 2 * gInt m q := by
    intro m q hq
    unfold gInt
    split_ifs with hm
    · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hm
      simp only [Int.toNat_natCast, Int.cast_natCast]
      rw [← pow_two_mul_eq_nat n hq, show (2 : ℤ) * (n : ℤ) = ((2 * n : ℕ) : ℤ) by push_cast; ring,
        zpow_natCast]
    · obtain ⟨n, hn⟩ := Int.exists_eq_neg_ofNat (le_of_lt (not_le.mp hm))
      subst hn
      simp only [neg_neg, Int.toNat_natCast, Int.cast_neg, Int.cast_natCast]
      have key := pow_two_mul_eq_nat n (inv_pos.mpr hq)
      rw [inv_inv] at key
      rw [show (2 : ℤ) * -(n : ℤ) = -((2 * n : ℕ) : ℤ) by push_cast; ring, zpow_neg, zpow_natCast,
        ← inv_pow, key]
      ring

  have continuousAt_gInt : ∀ m : ℤ, ContinuousAt (gInt m) 1 := by
    intro m
    unfold gInt
    split_ifs
    · exact continuousAt_gNat _
    · have hinv : ContinuousAt (fun q : ℝ => q⁻¹) 1 := continuousAt_inv₀ one_ne_zero
      have hg : ContinuousAt (gNat (-m).toNat) ((fun q : ℝ => q⁻¹) 1) := by
        simpa using continuousAt_gNat (-m).toNat
      exact hg.comp hinv

  set U : ℝ → ℝ := fun q => ∑ i ∈ s, yχ i q with hUdef
  have hUc : ContinuousAt U 1 := by
    simp only [hUdef]
    exact tendsto_finset_sum s (fun i hi => hcont i hi)
  refine ⟨fun q => (∑ i ∈ s, yχ i q * gInt (w * κ i) q) / U q, ?_, ?_⟩
  · refine ContinuousAt.div ?_ hUc hU
    exact tendsto_finset_sum s (fun i hi => (hcont i hi).mul (continuousAt_gInt _))
  · have hUev : ∀ᶠ q in 𝓝 (1 : ℝ), U q ≠ 0 := hUc.eventually_ne hU
    have hpos : ∀ᶠ q in 𝓝 (1 : ℝ), 0 < q := lt_mem_nhds one_pos
    filter_upwards [hUev, hpos] with q hUq hq
    have hterm : ∀ i ∈ s, yχ i q * q ^ (2 * w * κ i)
        = yχ i q + (w : ℝ) * (q - q⁻¹) * (yχ i q * (κ i : ℝ))
          + yχ i q * gInt (w * κ i) q * (q - q⁻¹) ^ 2 := by
      intro i _
      rw [show 2 * w * κ i = 2 * (w * κ i) by ring, zpow_two_mul_eq (w * κ i) hq]
      push_cast
      ring
    rw [Finset.sum_congr rfl hterm, Finset.sum_add_distrib, Finset.sum_add_distrib,
      ← Finset.mul_sum, ← Finset.sum_mul]
    simp only [hUdef] at hUq ⊢
    field_simp

end QOU.Transcendental.BraidsAndKnots.ChiralityWritheRibbonFirstOrder

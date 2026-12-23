import MathlibExt.PBWCrystal.TypeA1A1
import MathlibExt.PBWCrystal.TypeA2
import MathlibExt.PBWCrystal.TypeB2
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.Localization.Away.Basic

/-!
# Salisbury–Schultze–Tingley, Lemmas 2.16 and 2.17

An element `b` of `B(∞)` has one Lusztig datum `c(b)` for each reduced word of `w₀`: the label of the PBW monomial
whose class modulo `q L(∞)` is `b`. In rank two there are two reduced words, and the lemmas give `c'(b)` from `c(b)`:
`lemma_2_16_1` for `sl₂ × sl₂`, `lemma_2_16_2` for `sl₃`, `lemma_2_17` for `B₂`, each with the formulas of the paper.
That `c(b)` and `c'(b)` exist and are unique is in the fields `bijOn` and `bijOn'` of `isCrystalPair`.

The coefficients are a commutative ring `K` with a subring `S` that contains `q` and in which `1 + qS` consists of
units (`AtZero S q`). No field is needed: `atZero_laurent` gives `K = R((q))`, `S = R[[q]]` for every commutative
ring `R`. There Kashiwara's operators exist, so the hypotheses of the three lemmas hold (`laurent_nonempty`).

Not proved here: the last sentence of both lemmas, about a braid move inside a longer reduced word of a general `𝔤`.
`IsCrystalPair.transport` reduces it to rank two once Lusztig's automorphisms `T_w` of `U_q(𝔤)` are available. The
root vectors are given by Lusztig's explicit formulas (37.1.3), not computed from the `T_i`.
-/

namespace QuantumWeight.PBWCrystal

open UqMinus UqSl2Mod

variable {K : Type*} [CommRing K] [Nontrivial K] {S : Subring K} {q : Kˣ}

/-- **Lemma 2.16(1)**, `𝔤 = sl₂ × sl₂`: the two Lusztig data of `b` agree at each root.
Cited result: arxiv-1606.01978v2#lemma:2.16 (part; missing:
the last sentence, on a braid move inside a longer reduced word) -/
theorem lemma_2_16_1 (hS : AtZero S q) (k : ∀ i, KashiwaraOps A1A1.cartan q i)
    {b : _} (hb : b ∈ Binf S q (fun i => (k i).f) 1) {c₁ c₂ c₁' c₂' : ℕ}
    (hc : cls S q (fun i => (k i).f) 1 (A1A1.B q (c₁, c₂)) = b)
    (hc' : cls S q (fun i => (k i).f) 1 (A1A1.B' q (c₁', c₂')) = b) :
    c₁' = c₁ ∧ c₂' = c₂ :=
  Prod.mk.injEq .. ▸ (A1A1.isCrystalPair hS k).transition b hb _ _ hc hc'

/-- **Lemma 2.16(2)**, `𝔤 = sl₃`, with the formulas of the paper.
Cited result: arxiv-1606.01978v2#lemma:2.16 (part; missing:
the last sentence, on a braid move inside a longer reduced word) -/
theorem lemma_2_16_2 (hS : AtZero S q) (k : ∀ i, KashiwaraOps QuantumWeight.A2.cartan q i)
    {b : _} (hb : b ∈ Binf S q (fun i => (k i).f) 1) {c₁ c₁₂ c₂ c₁' c₁₂' c₂' : ℕ}
    (hc : cls S q (fun i => (k i).f) 1 (A2.B q (c₁, c₁₂, c₂)) = b)
    (hc' : cls S q (fun i => (k i).f) 1 (A2.B' q (c₁', c₁₂', c₂')) = b) :
    (c₁' : ℤ) = max (c₁₂ : ℤ) (c₁ + c₁₂ - c₂) ∧ (c₁₂' : ℤ) = min (c₁ : ℤ) c₂ ∧
      (c₂' : ℤ) = max (c₁₂ : ℤ) (c₂ + c₁₂ - c₁) := by
  have h := (A2.isCrystalPair hS k).transition b hb _ _ hc hc'
  have := A2.M_eq c₁ c₁₂ c₂
  rwa [← h] at this

/-- **Lemma 2.17**, `𝔤 = B₂` with `α₁` the long root, with the formulas of the paper.
Cited result: arxiv-1606.01978v2#lemma:2.17 (part; missing:
the last sentence, on a braid move inside a longer reduced word) -/
theorem lemma_2_17 (hS : AtZero S q) (k : ∀ i, KashiwaraOps B2.cartan q i)
    {b : _} (hb : b ∈ Binf S q (fun i => (k i).f) 1) {c₁ c₁₂ c₁₂₂ c₂ c₁' c₁₂' c₁₂₂' c₂' : ℕ}
    (hc : cls S q (fun i => (k i).f) 1 (B2.B q (c₁, c₁₂, c₁₂₂, c₂)) = b)
    (hc' : cls S q (fun i => (k i).f) 1 (B2.B' q (c₁', c₁₂', c₁₂₂', c₂')) = b) {p₁ p₂ : ℤ}
    (hp₁ : p₁ = min (min ((c₁ : ℤ) + c₁₂) (c₁ + c₂)) (c₁₂₂ + c₂))
    (hp₂ : p₂ = min (min (2 * (c₁ : ℤ) + c₁₂) (2 * c₁ + c₂)) (2 * c₁₂₂ + c₂)) :
    (c₁' : ℤ) = c₁ + c₁₂ + c₁₂₂ - p₁ ∧ (c₁₂' : ℤ) = 2 * p₁ - p₂ ∧ (c₁₂₂' : ℤ) = p₂ - p₁ ∧
      (c₂' : ℤ) = c₁₂ + 2 * c₁₂₂ + c₂ - p₂ := by
  have h := (B2.isCrystalPair hS k).transition b hb _ _ hc hc'
  have := B2.M_eq c₁ c₁₂ c₁₂₂ c₂
  rw [← h] at this
  subst hp₁ hp₂
  exact this

/-! ### Laurent series -/

section Laurent

open PowerSeries

variable (R : Type*) [CommRing R]

/-- `R((q)) = R[[q]][q⁻¹]`. -/
abbrev Laurent : Type _ := Localization.Away (PowerSeries.X : PowerSeries R)

/-- `R[[q]]` inside `R((q))`. -/
noncomputable def laurentLattice : Subring (Laurent R) := (algebraMap (PowerSeries R) (Laurent R)).range

/-- The unit `q` of `R((q))`. -/
noncomputable def laurentQ : (Laurent R)ˣ := (IsLocalization.Away.algebraMap_isUnit (PowerSeries.X : PowerSeries R)).unit

theorem laurentQ_val : (laurentQ R : Laurent R) = algebraMap (PowerSeries R) (Laurent R) PowerSeries.X := rfl

theorem algebraMap_laurent_injective : Function.Injective (algebraMap (PowerSeries R) (Laurent R)) := by
  refine IsLocalization.injective (M := Submonoid.powers (PowerSeries.X : PowerSeries R)) _ ?_
  rw [Submonoid.powers_le, mem_nonZeroDivisors_iff_right]
  intro f hf
  ext n
  have := congrArg (coeff (n + 1)) hf
  rwa [coeff_succ_mul_X, map_zero] at this

instance [Nontrivial R] : Nontrivial (Laurent R) := (algebraMap_laurent_injective R).nontrivial

/-- **`R((q))` with `R[[q]]` is an instance**, for every commutative ring `R`. -/
theorem atZero_laurent : AtZero (laurentLattice R) (laurentQ R) := by
  refine ⟨⟨PowerSeries.X, rfl⟩, ?_⟩
  rintro _ ⟨f, rfl⟩
  have hu : IsUnit (1 + PowerSeries.X * f) := by
    rw [PowerSeries.isUnit_iff_constantCoeff]; simp
  obtain ⟨g, hg⟩ := hu.exists_right_inv
  refine ⟨algebraMap _ _ g, ⟨g, rfl⟩, ?_⟩
  rw [laurentQ_val, ← map_one (algebraMap (PowerSeries R) (Laurent R)), ← map_mul, ← map_add, ← map_mul, hg]

/-- Kashiwara's operators exist over `R((q))` for the three types, so the lemmas above apply there. -/
theorem laurent_nonempty :
    (∀ i, Nonempty (KashiwaraOps A1A1.cartan (laurentQ R) i)) ∧
    (∀ i, Nonempty (KashiwaraOps QuantumWeight.A2.cartan (laurentQ R) i)) ∧
    ∀ i, Nonempty (KashiwaraOps B2.cartan (laurentQ R) i) :=
  have h := atZero_laurent R
  ⟨A1A1.exists_kashiwaraOps (isUnit_qInt h), A2.exists_kashiwaraOps (isUnit_qInt h),
    B2.exists_kashiwaraOps (isUnit_qInt h) (isUnit_qInt h.sq)⟩

end Laurent

end QuantumWeight.PBWCrystal

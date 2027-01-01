import QOU.BraidsAndKnots.CFromColorFlavorSwap
import QOU.BraidsAndKnots.ColourWeightedChannelCollapse

/-!
# What the crossing needs from `conj:c-from-color-flavor-swap`

The conjecture asks that the colour-pair weights `W` be unchanged, entry by entry, when both
nucleons' flavours are conjugated. The refined crossing `X = Σ W · g(ε)` sees less.

* `two_smul_colourWeighted_signed`: if the weights sum to `1`, then
  `2X = 2σ - (1 - Σ W ε) h`. The crossing depends on `W` only through the signed sum `Σ W ε`.
* `colourWeighted_eq_iff`: two weightings of sum `1`, with their own signs, give the same crossing
  if and only if their signed sums agree, when `2` and `h` can be cancelled.
* `swapStatement_implies_signedSum`: the conjecture implies that the signed sum is unchanged.
* `signedSum_invariant_not_swapStatement`: the converse fails. A non-negative weight of sum `1` has
  an unchanged signed sum on all contents and changes entries.

-- Ref: [leitner2026] conj:c-from-color-flavor-swap
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.ColourSwapOnGenerator

open Finset QOU.BraidsAndKnots.ColourWeightedChannelCollapse

section Crossing

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- The numerical value of a sign. -/
def chirVal : Chir → R
  | .pos => 1
  | .neg => -1
  | .zero => 0

/-- The signed sum `Σ W ε`. -/
def signedSum {ι : Type*} (s : Finset ι) (W : ι → R) (e : ι → Chir) : R :=
  ∑ i ∈ s, W i * chirVal (e i)

/-- **The crossing through its signed sum.** -/
theorem two_smul_colourWeighted_signed {ι : Type*} (s : Finset ι) (W : ι → R) (e : ι → Chir)
    (σ σi a : A) (h : R) (hσ : σ - σi = algebraMap R A h) (ha : a + a = σ + σi)
    (hW : ∑ i ∈ s, W i = 1) :
    colourWeighted s W e σ σi a + colourWeighted s W e σ σi a =
      σ + σ - algebraMap R A ((1 - signedSum s W e) * h) := by
  have hσi : σi = σ - algebraMap R A h := by rw [← hσ, sub_sub_cancel]
  have hterm : ∀ i, W i • gen σ σi a (e i) + W i • gen σ σi a (e i) =
      W i • (σ + σ) - algebraMap R A ((W i - W i * chirVal (e i)) * h) := by
    intro i
    rw [← smul_add]
    cases e i
    · simp [gen, chirVal]
    · simp only [gen, chirVal, hσi, Algebra.algebraMap_eq_smul_one]
      module
    · simp only [gen, chirVal, ha, hσi, Algebra.algebraMap_eq_smul_one]
      module
  unfold colourWeighted
  rw [← sum_add_distrib, sum_congr rfl fun i _ => hterm i, sum_sub_distrib, ← sum_smul, hW,
    one_smul, ← map_sum, ← sum_mul, sum_sub_distrib, hW]
  rfl

/-- **Same crossing if and only if same signed sum.** -/
theorem colourWeighted_eq_iff {ι : Type*} (s : Finset ι) (W W' : ι → R) (e e' : ι → Chir)
    (σ σi a : A) (h : R) (hσ : σ - σi = algebraMap R A h) (ha : a + a = σ + σi)
    (hW : ∑ i ∈ s, W i = 1) (hW' : ∑ i ∈ s, W' i = 1)
    (h2 : ∀ x y : A, x + x = y + y → x = y)
    (hinj : Function.Injective (algebraMap R A)) (hh : IsRightRegular h) :
    colourWeighted s W e σ σi a = colourWeighted s W' e' σ σi a ↔
      signedSum s W e = signedSum s W' e' := by
  have k := two_smul_colourWeighted_signed s W e σ σi a h hσ ha hW
  have k' := two_smul_colourWeighted_signed s W' e' σ σi a h hσ ha hW'
  constructor
  · intro hX
    rw [hX, k'] at k
    have := hh (hinj (sub_right_injective k))
    exact (sub_right_injective this).symm
  · intro hs
    apply h2
    rw [k, k', hs]

end Crossing

/-- The signed sum of a weight tensor over the nine colour pairs. -/
def tensorSignedSum (W : ColorSheet → ColorSheet → NucleonColorContent → NucleonColorContent → ℚ)
    (F₁ F₂ : NucleonColorContent) : ℚ :=
  (colorPairs.map fun p => W p.1 p.2 F₁ F₂ * (chiralitySign p.1 p.2 F₁ F₂ : ℚ)).sum

/-- The conjecture, for a tensor `W`, gives an unchanged signed sum. -/
theorem swapStatement_implies_signedSum
    {W : ColorSheet → ColorSheet → NucleonColorContent → NucleonColorContent → ℚ}
    (hW : CFromColorFlavorSwapStatement W) (F₁ F₂ : NucleonColorContent) :
    tensorSignedSum W F₁.conj F₂.conj = tensorSignedSum W F₁ F₂ := by
  simp only [tensorSignedSum, hW _ _ F₁ F₂, chiralitySign_conj_invariant]

/-- Whether all three sheets of a content carry the up quark. -/
def allUp : NucleonColorContent → Bool
  | (.u, .u, .u) => true
  | _ => false

/-- All weight on the pair `(r, r)` when both contents are `(u, u, u)`, and on `(g, g)` when both
are its conjugate; uniform otherwise. -/
def sheetWeight (c₁ c₂ : ColorSheet) (F₁ F₂ : NucleonColorContent) : ℚ :=
  if allUp F₁ && allUp F₂ then (if c₁ = .r ∧ c₂ = .r then 1 else 0)
  else if allUp F₁.conj && allUp F₂.conj then (if c₁ = .g ∧ c₂ = .g then 1 else 0)
  else 1 / 9

theorem sheetWeight_nonneg (c₁ c₂ : ColorSheet) (F₁ F₂ : NucleonColorContent) :
    0 ≤ sheetWeight c₁ c₂ F₁ F₂ := by
  unfold sheetWeight
  split_ifs <;> norm_num

theorem sheetWeight_normalized (F₁ F₂ : NucleonColorContent) :
    (colorPairs.map fun p => sheetWeight p.1 p.2 F₁ F₂).sum = 1 := by
  unfold sheetWeight
  by_cases h : (allUp F₁ && allUp F₂) = true
  · simp [colorPairs, h]
  · by_cases h' : (allUp F₁.conj && allUp F₂.conj) = true
    · simp [colorPairs, h, h']
    · simp only [colorPairs, h, h', List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
      norm_num

theorem eq_of_allUp {F : NucleonColorContent} (h : allUp F = true) : F = (.u, .u, .u) := by
  obtain ⟨a, b, c⟩ := F
  cases a <;> cases b <;> cases c <;> first | rfl | exact absurd h (by decide)

/-- On the two special contents the signed sum is `1`. -/
theorem signedSum_special :
    tensorSignedSum sheetWeight (.u, .u, .u) (.u, .u, .u) = 1 ∧
      tensorSignedSum sheetWeight (NucleonColorContent.conj (.u, .u, .u))
        (NucleonColorContent.conj (.u, .u, .u)) = 1 := by
  constructor <;> decide +kernel

/-- **The signed sum is unchanged and the entries are not.** -/
theorem signedSum_invariant_not_swapStatement :
    (∀ F₁ F₂, tensorSignedSum sheetWeight F₁.conj F₂.conj = tensorSignedSum sheetWeight F₁ F₂) ∧
      ¬CFromColorFlavorSwapStatement sheetWeight := by
  constructor
  · intro F₁ F₂
    by_cases h : (allUp F₁ && allUp F₂) = true
    · rw [Bool.and_eq_true] at h
      rw [eq_of_allUp h.1, eq_of_allUp h.2, signedSum_special.1, signedSum_special.2]
    · by_cases h' : (allUp F₁.conj && allUp F₂.conj) = true
      · rw [Bool.and_eq_true] at h'
        have e₁ : F₁ = NucleonColorContent.conj (.u, .u, .u) := by
          rw [← eq_of_allUp h'.1, NucleonColorContent.conj_involutive]
        have e₂ : F₂ = NucleonColorContent.conj (.u, .u, .u) := by
          rw [← eq_of_allUp h'.2, NucleonColorContent.conj_involutive]
        rw [e₁, e₂]
        exact signedSum_special.1.trans signedSum_special.2.symm
      · simp only [tensorSignedSum, chiralitySign_conj_invariant, sheetWeight,
          NucleonColorContent.conj_involutive, h, h']
  · intro h
    have := h .r .r (.u, .u, .u) (.u, .u, .u)
    simp [sheetWeight, allUp, NucleonColorContent.conj, QuarkFlavor.conj] at this

end QOU.BraidsAndKnots.ColourSwapOnGenerator

import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Module.BigOperators
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

/-!
# QOU.BraidsAndKnots.ColourWeightedChannelCollapse — the braid side of the colour-tube channel

Canonical Lean for content block `prop:colour-weighted-channel-collapse`, the braid side of
`conj:inter-nucleon-channel-color-tube`.

An inter-nucleon crossing is refined by a colour-weighted sum
`X = Σ_{(c₁,c₂)} W_{c₁c₂} · g(ε(c₁,c₂))`, where `g(+) = σ`, `g(−) = σ⁻¹` and `g(0) = a`, the
average crossing, given ring-first by `2a = σ + σ⁻¹`. In any algebra over a commutative ring `R`
in which `σ − σ⁻¹ = h·1`:

* `colourWeighted_eq` — the sum is `W₊σ + W₋σ⁻¹ + W₀a`, with `W_ε` the total weight of the
  colour pairs of sign `ε`;
* `two_smul_colourWeighted` — if the weights sum to `1`, then `2X = 2σ − (2W₋ + W₀)·h·1`:
  every refinement lies on the line `σ − w·h`, so nine weights reach the Hecke algebra
  through the single scalar `2W₋ + W₀`;
* `colourWeighted_sub_swap` — swapping `σ ↔ σ⁻¹` changes `X` by exactly `(W₊ − W₋)·h·1`;
* `colourWeighted_comm` — anything commuting with `σ`, `σ⁻¹` and `a` commutes with `X`.

No fraction is used: `½` enters only through the hypothesis `2a = σ + σ⁻¹`.

-- Ref: [leitner2026] quantum-observable-universe/brings-surface/colour-weighted-channel-collapse.md
-/

namespace QOU.BraidsAndKnots.ColourWeightedChannelCollapse

open Finset

/-- The chirality sign of a colour pair: `pos` (σ), `neg` (σ⁻¹) or `zero` (the average). -/
inductive Chir | pos | neg | zero
  deriving DecidableEq

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- The crossing assigned to a sign. -/
def gen (σ σi a : A) : Chir → A
  | .pos => σ
  | .neg => σi
  | .zero => a

/-- The colour-weighted refined crossing `Σ_i W i • g(ε i)`. -/
def colourWeighted {ι : Type*} (s : Finset ι) (W : ι → R) (e : ι → Chir) (σ σi a : A) : A :=
  ∑ i ∈ s, W i • gen σ σi a (e i)

/-- Total weight of the colour pairs of a given sign. -/
def signWeight {ι : Type*} (s : Finset ι) (W : ι → R) (e : ι → Chir) (c : Chir) : R :=
  ∑ i ∈ s, if e i = c then W i else 0

lemma gen_smul_split (σ σi a : A) (w : R) (c : Chir) :
    w • gen σ σi a c =
      (if c = .pos then w else 0) • σ + (if c = .neg then w else 0) • σi
        + (if c = .zero then w else 0) • a := by
  cases c <;> simp [gen]

/-- **The nine-term sum collapses to three sign totals.** -/
theorem colourWeighted_eq {ι : Type*} (s : Finset ι) (W : ι → R) (e : ι → Chir) (σ σi a : A) :
    colourWeighted s W e σ σi a =
      signWeight s W e .pos • σ + signWeight s W e .neg • σi + signWeight s W e .zero • a := by
  unfold colourWeighted signWeight
  simp_rw [gen_smul_split, sum_add_distrib, sum_smul]

/-- The sign totals add up to the total weight. -/
theorem signWeight_sum {ι : Type*} (s : Finset ι) (W : ι → R) (e : ι → Chir) :
    signWeight s W e .pos + signWeight s W e .neg + signWeight s W e .zero = ∑ i ∈ s, W i := by
  unfold signWeight
  rw [← sum_add_distrib, ← sum_add_distrib]
  refine sum_congr rfl fun i _ => ?_
  cases e i <;> simp

/-- **Collapse to the line `σ − w·h`.** If `σ − σ⁻¹ = h·1`, `2a = σ + σ⁻¹` and the weights sum
to `1`, then `2X = 2σ − (2W₋ + W₀)·h·1`. -/
theorem two_smul_colourWeighted {ι : Type*} (s : Finset ι) (W : ι → R) (e : ι → Chir)
    (σ σi a : A) (h : R) (hσ : σ - σi = h • (1 : A)) (ha : (2 : R) • a = σ + σi)
    (hW : ∑ i ∈ s, W i = 1) :
    (2 : R) • colourWeighted s W e σ σi a =
      (2 : R) • σ - ((2 : R) * signWeight s W e .neg + signWeight s W e .zero) • h • (1 : A) := by
  have hsum := signWeight_sum s W e
  rw [hW] at hsum
  have hσi : σi = σ - h • (1 : A) := by rw [← hσ, sub_sub_cancel]
  rw [colourWeighted_eq]
  set wp := signWeight s W e .pos
  set wm := signWeight s W e .neg
  set w0 := signWeight s W e .zero
  have hwp : wp = 1 - wm - w0 := by linear_combination hsum
  have h2a : (2 : R) • (w0 • a) = w0 • (σ + σi) := by rw [smul_comm, ha]
  rw [smul_add, smul_add, h2a, hwp, hσi]
  module

/-- **The chirality defect.** Swapping `σ ↔ σ⁻¹` changes the refined crossing by
`(W₊ − W₋)·h·1`; it is fixed by the swap when `W₊ = W₋`. -/
theorem colourWeighted_sub_swap {ι : Type*} (s : Finset ι) (W : ι → R) (e : ι → Chir)
    (σ σi a : A) (h : R) (hσ : σ - σi = h • (1 : A)) :
    colourWeighted s W e σ σi a - colourWeighted s W e σi σ a =
      (signWeight s W e .pos - signWeight s W e .neg) • h • (1 : A) := by
  rw [colourWeighted_eq, colourWeighted_eq, sub_smul, ← hσ]
  module

/-- **Monodromy invariance.** Any element commuting with `σ`, `σ⁻¹` and `a` (for instance an
operator on colour space that commutes with the braiding) commutes with every refinement. -/
theorem colourWeighted_comm {ι : Type*} (s : Finset ι) (W : ι → R) (e : ι → Chir)
    (σ σi a m : A) (h1 : Commute m σ) (h2 : Commute m σi) (h3 : Commute m a) :
    Commute m (colourWeighted s W e σ σi a) := by
  rw [colourWeighted_eq]
  exact ((h1.smul_right _).add_right (h2.smul_right _)).add_right (h3.smul_right _)

/-- **The production assignment.** A single colour pair of sign `+`, `−` or `0` gives back
`σ` (pp), `σ⁻¹` (nn) or the average `a` (pn). -/
theorem colourWeighted_single (c : Chir) (σ σi a : A) :
    colourWeighted ({()} : Finset Unit) (fun _ => (1 : R)) (fun _ => c) σ σi a = gen σ σi a c := by
  simp [colourWeighted]

/-- **A colour-weighted crossing depends on its weights only through one scalar**, every item of
`prop:colour-weighted-channel-collapse`. `X = Σ Wᵢ g(εᵢ)` with `g(+1) = σ`, `g(-1) = σ⁻¹`, `g(0) = a`.
(1) `X` in terms of the total weights. (2) `2X = 2σ - (2W₋ + W₀)h` when the weights sum to `1`.
(3) `X - X† = (W₊ - W₋)h`. (4) What commutes with `σ`, `σ⁻¹` and `a` commutes with `X`. -/
theorem colour_weighted_collapse {ι : Type*} (s : Finset ι) (W : ι → R) (e : ι → Chir) (σ : Aˣ)
    (a : A) (h : R) (hσ : (σ : A) - ((σ⁻¹ : Aˣ) : A) = h • (1 : A))
    (ha : (2 : R) • a = (σ : A) + ((σ⁻¹ : Aˣ) : A)) :
    colourWeighted s W e (σ : A) ((σ⁻¹ : Aˣ) : A) a =
      signWeight s W e .pos • (σ : A) + signWeight s W e .neg • ((σ⁻¹ : Aˣ) : A) +
        signWeight s W e .zero • a ∧
    (∑ i ∈ s, W i = 1 → (2 : R) • colourWeighted s W e (σ : A) ((σ⁻¹ : Aˣ) : A) a =
      (2 : R) • (σ : A) - ((2 : R) * signWeight s W e .neg + signWeight s W e .zero) • h • (1 : A)) ∧
    colourWeighted s W e (σ : A) ((σ⁻¹ : Aˣ) : A) a -
        colourWeighted s W e ((σ⁻¹ : Aˣ) : A) (σ : A) a =
      (signWeight s W e .pos - signWeight s W e .neg) • h • (1 : A) ∧
    ∀ m : A, Commute m σ → Commute m ((σ⁻¹ : Aˣ) : A) → Commute m a →
      Commute m (colourWeighted s W e (σ : A) ((σ⁻¹ : Aˣ) : A) a) :=
  ⟨colourWeighted_eq s W e _ _ a, two_smul_colourWeighted s W e _ _ a h hσ ha,
    colourWeighted_sub_swap s W e _ _ a h hσ, fun m => colourWeighted_comm s W e _ _ a m⟩

end QOU.BraidsAndKnots.ColourWeightedChannelCollapse

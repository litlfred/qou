/-
Copyright (c) 2026 litlfred. All rights reserved.

# The ladder's Alexander polynomials, computed from the braid words

`LinkAnnulusGenerationIndex` and `EssentialSeparatingLinkCount` take the
two-variable Alexander polynomials of the three lepton links as tabulated input:

    Δ_e = 1,   Δ_μ = 1 + t₁t₂,   Δ_τ = (t₁ - 1)(t₂ - 1).

This file computes them from the words `e = σ₀σ₁σ₀`, `μ = σ₀⁴σ₁⁻¹`,
`τ = σ₀²σ₁⁻¹σ₀σ₁⁻¹` with the coloured (unreduced) Burau matrices, and proves,
over any field with `t₁, t₂ ≠ 0`:

1. each word carries a colouring of its strands by `{t₁, t₂}` that is
   preserved by the closure and uses both colours (`colouring_closes`);
2. the principal minor `M₀₀` of `I - B(w)` (delete the first row and column)
   equals `u · (1 - t₁) · Δ_w` with `u` a signed monomial: `1`, `t₂⁻¹`,
   `-(t₁t₂)⁻¹` (`minor_e`, `minor_mu`, `minor_tau`).

The topological step, that this minor is the Alexander polynomial of the closed
braid up to a unit (Morton's formula for the coloured Burau matrix), is **not**
proved. It is carried as the named hypothesis `BurauAlexanderHypothesis` (H5).
Under it, `tabulated_delta_of_burau` derives the three tabulated polynomials. No
measured value enters.

Convention, fixed by exact computation: a positive crossing `σᵢ` at positions
`i, i+1` acts on that block by `[[1 - t, t], [1, 0]]`, where `t` is the colour of
the strand at position `i+1`; a negative crossing acts by `[[0, 1], [t⁻¹, 1 - t⁻¹]]`,
where `t` is the colour of the strand at position `i`; matrices multiply left to
right along the word.
-/
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

namespace QOU.BringsSurface.LeptonColouredBurau

variable {K : Type*} [Field K]

/-- A 3×3 matrix as nine entries, so that identities close by `ring`. -/
@[ext] structure M3 (K : Type*) where
  a00 : K
  a01 : K
  a02 : K
  a10 : K
  a11 : K
  a12 : K
  a20 : K
  a21 : K
  a22 : K

namespace M3

def mul (m n : M3 K) : M3 K :=
  ⟨m.a00 * n.a00 + m.a01 * n.a10 + m.a02 * n.a20,
   m.a00 * n.a01 + m.a01 * n.a11 + m.a02 * n.a21,
   m.a00 * n.a02 + m.a01 * n.a12 + m.a02 * n.a22,
   m.a10 * n.a00 + m.a11 * n.a10 + m.a12 * n.a20,
   m.a10 * n.a01 + m.a11 * n.a11 + m.a12 * n.a21,
   m.a10 * n.a02 + m.a11 * n.a12 + m.a12 * n.a22,
   m.a20 * n.a00 + m.a21 * n.a10 + m.a22 * n.a20,
   m.a20 * n.a01 + m.a21 * n.a11 + m.a22 * n.a21,
   m.a20 * n.a02 + m.a21 * n.a12 + m.a22 * n.a22⟩

def one : M3 K := ⟨1, 0, 0, 0, 1, 0, 0, 0, 1⟩

/-- The principal minor of `I - m` obtained by deleting row 0 and column 0. -/
def minor00 (m : M3 K) : K := (1 - m.a11) * (1 - m.a22) - m.a12 * m.a21

end M3

open M3

/-- Positive crossing at positions (0,1) or (1,2), with colour `t`. -/
def pos0 (t : K) : M3 K := ⟨1 - t, t, 0, 1, 0, 0, 0, 0, 1⟩
def pos1 (t : K) : M3 K := ⟨1, 0, 0, 0, 1 - t, t, 0, 1, 0⟩
/-- Negative crossing at positions (0,1) or (1,2), with colour `t`. -/
def neg0 (t : K) : M3 K := ⟨0, 1, 0, t⁻¹, 1 - t⁻¹, 0, 0, 0, 1⟩
def neg1 (t : K) : M3 K := ⟨1, 0, 0, 0, 0, 1, 0, t⁻¹, 1 - t⁻¹⟩

/-- The colours of the strands at positions 0, 1, 2. -/
abbrev Cols := Bool × Bool × Bool

/-- A word: letters `1, -1, 2, -2` for `σ₀, σ₀⁻¹, σ₁, σ₁⁻¹`. -/
abbrev Word := List Int

/-- Move the colours through one letter. -/
def stepCols : Int → Cols → Cols
  | 1, (x, y, z) => (y, x, z)
  | -1, (x, y, z) => (y, x, z)
  | 2, (x, y, z) => (x, z, y)
  | -2, (x, y, z) => (x, z, y)
  | _, c => c

def finalCols : Word → Cols → Cols
  | [], c => c
  | g :: w, c => finalCols w (stepCols g c)

/-- `false ↦ t₁`, `true ↦ t₂`. -/
def colour (t₁ t₂ : K) (b : Bool) : K := if b then t₂ else t₁

def letter (t₁ t₂ : K) : Int → Cols → M3 K
  | 1, (_, y, _) => pos0 (colour t₁ t₂ y)
  | -1, (x, _, _) => neg0 (colour t₁ t₂ x)
  | 2, (_, _, z) => pos1 (colour t₁ t₂ z)
  | -2, (_, y, _) => neg1 (colour t₁ t₂ y)
  | _, _ => one

/-- The coloured Burau matrix of a word, from a starting colouring. -/
def burau (t₁ t₂ : K) : Word → Cols → M3 K
  | [], _ => one
  | g :: w, c => mul (letter t₁ t₂ g c) (burau t₁ t₂ w (stepCols g c))

def wordE : Word := [1, 2, 1]
def wordMu : Word := [1, 1, 1, 1, -2]
def wordTau : Word := [1, 1, -2, 1, -2]

/-- The strand colourings: component of each starting position. -/
def colsE : Cols := (false, true, false)
def colsMu : Cols := (false, true, true)
def colsTau : Cols := (false, true, false)

/-- Each colouring is preserved by the closure and uses both colours. -/
theorem colouring_closes :
    finalCols wordE colsE = colsE ∧ finalCols wordMu colsMu = colsMu ∧
    finalCols wordTau colsTau = colsTau := by decide

theorem minor_e (t₁ t₂ : K) : minor00 (burau t₁ t₂ wordE colsE) = 1 - t₁ := by
  simp [minor00, burau, wordE, colsE, letter, stepCols, colour, mul, pos0, pos1, one]

theorem minor_mu (t₁ t₂ : K) (h₂ : t₂ ≠ 0) :
    minor00 (burau t₁ t₂ wordMu colsMu) = t₂⁻¹ * (1 - t₁) * (1 + t₁ * t₂) := by
  simp [minor00, burau, wordMu, colsMu, letter, stepCols, colour, mul, pos0, neg1, one]
  field_simp
  ring

theorem minor_tau (t₁ t₂ : K) (h₁ : t₁ ≠ 0) (h₂ : t₂ ≠ 0) :
    minor00 (burau t₁ t₂ wordTau colsTau) =
      -(t₁ * t₂)⁻¹ * (1 - t₁) * ((t₁ - 1) * (t₂ - 1)) := by
  simp [minor00, burau, wordTau, colsTau, letter, stepCols, colour, mul, pos0, neg1, one]
  field_simp
  ring

/-! ## The topological step, as a named hypothesis -/

/-- **H5 (not proved here).** For the three lepton links, the Alexander polynomial
`Δ` satisfies `M₀₀ = u · (1 - t₁) · Δ` for a unit `u` read off the words, where
`t₁` is the colour of strand 0. This is Morton's formula for the coloured Burau
matrix of a closed braid, specialised to these three links; it is the only
topological input. The Alexander polynomial is defined only up to multiplication
by `±t₁^a t₂^b`; fixing `u` fixes the representative, and the tabulated `Δ` are
the representatives with constant term `1`. -/
class BurauAlexanderHypothesis (K : Type*) [Field K] where
  alex : Word → K → K → K
  morton_e : ∀ t₁ t₂ : K, t₁ ≠ 0 → t₂ ≠ 0 →
    minor00 (burau t₁ t₂ wordE colsE) = (1 - t₁) * alex wordE t₁ t₂
  morton_mu : ∀ t₁ t₂ : K, t₁ ≠ 0 → t₂ ≠ 0 →
    minor00 (burau t₁ t₂ wordMu colsMu) = t₂⁻¹ * (1 - t₁) * alex wordMu t₁ t₂
  morton_tau : ∀ t₁ t₂ : K, t₁ ≠ 0 → t₂ ≠ 0 →
    minor00 (burau t₁ t₂ wordTau colsTau) = -(t₁ * t₂)⁻¹ * (1 - t₁) * alex wordTau t₁ t₂

/-- Under H5, the Alexander polynomials are the tabulated ones, wherever `t₁ ≠ 1`. -/
theorem tabulated_delta_of_burau [h : BurauAlexanderHypothesis K]
    (t₁ t₂ : K) (h₁ : t₁ ≠ 0) (h₂ : t₂ ≠ 0) (h₁' : t₁ ≠ 1) :
    h.alex wordE t₁ t₂ = 1 ∧
    h.alex wordMu t₁ t₂ = 1 + t₁ * t₂ ∧
    h.alex wordTau t₁ t₂ = (t₁ - 1) * (t₂ - 1) := by
  have hne : (1 - t₁) ≠ 0 := sub_ne_zero.mpr (Ne.symm h₁')
  refine ⟨?_, ?_, ?_⟩
  · have := (h.morton_e t₁ t₂ h₁ h₂).symm.trans (minor_e t₁ t₂)
    have h' : (1 - t₁) * h.alex wordE t₁ t₂ = (1 - t₁) * 1 := by rw [this]; ring
    exact mul_left_cancel₀ hne h'
  · have := (h.morton_mu t₁ t₂ h₁ h₂).symm.trans (minor_mu t₁ t₂ h₂)
    have hu : t₂⁻¹ * (1 - t₁) ≠ 0 := mul_ne_zero (inv_ne_zero h₂) hne
    exact mul_left_cancel₀ hu this
  · have := (h.morton_tau t₁ t₂ h₁ h₂).symm.trans (minor_tau t₁ t₂ h₁ h₂)
    have hu : -(t₁ * t₂)⁻¹ * (1 - t₁) ≠ 0 :=
      mul_ne_zero (neg_ne_zero.mpr (inv_ne_zero (mul_ne_zero h₁ h₂))) hne
    exact mul_left_cancel₀ hu this

end QOU.BringsSurface.LeptonColouredBurau

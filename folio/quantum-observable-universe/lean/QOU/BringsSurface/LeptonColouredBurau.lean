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
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace QOU.BringsSurface.LeptonColouredBurau

/-! Ring-first: everything is stated over a commutative ring `R`. A colour `t` comes
with a chosen inverse `s` (`t * s = 1`), so a negative crossing uses `s` in place of
`t⁻¹`; no division and no field structure is needed. -/

variable {R : Type*} [CommRing R]

/-- A 3×3 array as nine entries, so that identities close by `ring`. -/
@[ext] structure M3 (R : Type*) where
  a00 : R
  a01 : R
  a02 : R
  a10 : R
  a11 : R
  a12 : R
  a20 : R
  a21 : R
  a22 : R

namespace M3

def mul (m n : M3 R) : M3 R :=
  ⟨m.a00 * n.a00 + m.a01 * n.a10 + m.a02 * n.a20,
   m.a00 * n.a01 + m.a01 * n.a11 + m.a02 * n.a21,
   m.a00 * n.a02 + m.a01 * n.a12 + m.a02 * n.a22,
   m.a10 * n.a00 + m.a11 * n.a10 + m.a12 * n.a20,
   m.a10 * n.a01 + m.a11 * n.a11 + m.a12 * n.a21,
   m.a10 * n.a02 + m.a11 * n.a12 + m.a12 * n.a22,
   m.a20 * n.a00 + m.a21 * n.a10 + m.a22 * n.a20,
   m.a20 * n.a01 + m.a21 * n.a11 + m.a22 * n.a21,
   m.a20 * n.a02 + m.a21 * n.a12 + m.a22 * n.a22⟩

def one : M3 R := ⟨1, 0, 0, 0, 1, 0, 0, 0, 1⟩

/-- The principal minor of `I - m` obtained by deleting row 0 and column 0. -/
def minor00 (m : M3 R) : R := (1 - m.a11) * (1 - m.a22) - m.a12 * m.a21

end M3

open M3

/-- Positive crossing at positions (0,1) or (1,2), with colour `t`. -/
def pos0 (t : R) : M3 R := ⟨1 - t, t, 0, 1, 0, 0, 0, 0, 1⟩
def pos1 (t : R) : M3 R := ⟨1, 0, 0, 0, 1 - t, t, 0, 1, 0⟩
/-- Negative crossing at positions (0,1) or (1,2), with colour inverse `s` (`t * s = 1`). -/
def neg0 (s : R) : M3 R := ⟨0, 1, 0, s, 1 - s, 0, 0, 0, 1⟩
def neg1 (s : R) : M3 R := ⟨1, 0, 0, 0, 0, 1, 0, s, 1 - s⟩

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

/-- `false ↦ a`, `true ↦ b`. -/
def colour (a b : R) (c : Bool) : R := if c then b else a

/-- The crossing matrix of one letter; `t₁ t₂` are the colours and `s₁ s₂` their inverses. -/
def letter (t₁ t₂ s₁ s₂ : R) : Int → Cols → M3 R
  | 1, (_, y, _) => pos0 (colour t₁ t₂ y)
  | -1, (x, _, _) => neg0 (colour s₁ s₂ x)
  | 2, (_, _, z) => pos1 (colour t₁ t₂ z)
  | -2, (_, y, _) => neg1 (colour s₁ s₂ y)
  | _, _ => one

/-- The coloured Burau matrix of a word, from a starting colouring. -/
def burau (t₁ t₂ s₁ s₂ : R) : Word → Cols → M3 R
  | [], _ => one
  | g :: w, c => mul (letter t₁ t₂ s₁ s₂ g c) (burau t₁ t₂ s₁ s₂ w (stepCols g c))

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

theorem minor_e (t₁ t₂ s₁ s₂ : R) : minor00 (burau t₁ t₂ s₁ s₂ wordE colsE) = 1 - t₁ := by
  simp [minor00, burau, wordE, colsE, letter, stepCols, colour, mul, pos0, pos1, one]

theorem minor_mu (t₁ t₂ s₁ s₂ : R) :
    minor00 (burau t₁ t₂ s₁ s₂ wordMu colsMu) = s₂ * (1 - t₁) * (1 + t₁ * t₂) := by
  simp [minor00, burau, wordMu, colsMu, letter, stepCols, colour, mul, pos0, neg1, one]
  ring

theorem minor_tau (t₁ t₂ s₁ s₂ : R) (h₁ : t₁ * s₁ = 1) (h₂ : t₂ * s₂ = 1) :
    minor00 (burau t₁ t₂ s₁ s₂ wordTau colsTau) =
      -(s₁ * s₂) * (1 - t₁) * ((t₁ - 1) * (t₂ - 1)) := by
  simp [minor00, burau, wordTau, colsTau, letter, stepCols, colour, mul, pos0, neg1, one]
  linear_combination (-s₂ * t₁ * t₂ + 2 * s₂ * t₂ - s₂ + t₁ - 2) * h₁ + (-s₁ - t₁ + 2) * h₂

/-! ## The topological step, as a named hypothesis -/

/-- **H5 (not proved here).** For the three lepton links, the Alexander polynomial
`Δ` satisfies `M₀₀ = u · (1 - t₁) · Δ` for a unit `u` read off the words, where
`t₁` is the colour of strand 0. This is Morton's formula for the coloured Burau
matrix of a closed braid, specialised to these three links; it is the only
topological input. The Alexander polynomial is defined only up to multiplication
by `±t₁^a t₂^b`; fixing `u` fixes the representative, and the tabulated `Δ` are
the representatives with constant term `1`. Colours are units of `R`, given with
their inverses `s₁ s₂`. -/
class BurauAlexanderHypothesis (R : Type*) [CommRing R] where
  alex : Word → R → R → R
  morton_e : ∀ t₁ t₂ s₁ s₂ : R, t₁ * s₁ = 1 → t₂ * s₂ = 1 →
    minor00 (burau t₁ t₂ s₁ s₂ wordE colsE) = (1 - t₁) * alex wordE t₁ t₂
  morton_mu : ∀ t₁ t₂ s₁ s₂ : R, t₁ * s₁ = 1 → t₂ * s₂ = 1 →
    minor00 (burau t₁ t₂ s₁ s₂ wordMu colsMu) = s₂ * (1 - t₁) * alex wordMu t₁ t₂
  morton_tau : ∀ t₁ t₂ s₁ s₂ : R, t₁ * s₁ = 1 → t₂ * s₂ = 1 →
    minor00 (burau t₁ t₂ s₁ s₂ wordTau colsTau) = -(s₁ * s₂) * (1 - t₁) * alex wordTau t₁ t₂

/-- Under H5, the Alexander polynomials are the tabulated ones, wherever `1 - t₁` is
cancellable (in a domain: wherever `t₁ ≠ 1`). -/
theorem tabulated_delta_of_burau [h : BurauAlexanderHypothesis R]
    (t₁ t₂ s₁ s₂ : R) (h₁ : t₁ * s₁ = 1) (h₂ : t₂ * s₂ = 1) (hreg : IsLeftRegular (1 - t₁)) :
    h.alex wordE t₁ t₂ = 1 ∧
    h.alex wordMu t₁ t₂ = 1 + t₁ * t₂ ∧
    h.alex wordTau t₁ t₂ = (t₁ - 1) * (t₂ - 1) := by
  refine ⟨?_, ?_, ?_⟩
  · have := (h.morton_e t₁ t₂ s₁ s₂ h₁ h₂).symm.trans (minor_e t₁ t₂ s₁ s₂)
    apply hreg
    simp only
    rw [this, mul_one]
  · have := (h.morton_mu t₁ t₂ s₁ s₂ h₁ h₂).symm.trans (minor_mu t₁ t₂ s₁ s₂)
    apply hreg
    simp only
    linear_combination t₂ * this - (1 - t₁) * (h.alex wordMu t₁ t₂ - (1 + t₁ * t₂)) * h₂
  · have := (h.morton_tau t₁ t₂ s₁ s₂ h₁ h₂).symm.trans (minor_tau t₁ t₂ s₁ s₂ h₁ h₂)
    apply hreg
    simp only
    linear_combination (-(t₁ * t₂)) * this
      - (1 - t₁) * (h.alex wordTau t₁ t₂ - (t₁ - 1) * (t₂ - 1)) * (t₂ * s₂) * h₁
      - (1 - t₁) * (h.alex wordTau t₁ t₂ - (t₁ - 1) * (t₂ - 1)) * h₂

end QOU.BringsSurface.LeptonColouredBurau

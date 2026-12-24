import QOU.Core.Pillowcase
import QOU.Core.StrandRelation
import Mathlib.RingTheory.Coprime.Basic
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Core.SlopeRelation — the curves of one slope on the pillowcase, and the space they close up

* `slopeSetoid m n`: two points of the pillowcase lie on one curve `m x + n y = const`.
* `Bridge m₀ n₀ m n`: the product of the pillowcase with `[0, 1]`, in which every curve `m₀ x + n₀ y = const` of the
  bottom and every curve `m x + n y = const` of the top is collapsed to a point.
* `Bridge.IsLink`: the points on the four strands over the corners. For `m₀ = 1`, `n₀ = -1` this is the description of
  a 2-bridge link by two trivial tangles: the four strands are closed at each end along the curves of its slope.
* `shearSlope`, `wordSlope`: the slope at the top for a word in the two shears, starting with any slope.
* `isCoprime_wordSlope`: the two entries of this slope are coprime.
-/

set_option autoImplicit false

namespace QOU.Core

namespace Pillowcase

variable {R : Type*} [CommRing R]

/-- The orbits move with a point of a curve. -/
theorem slope_move {m n : ℤ} {x x' y : R × R} (h : PillowRel x x') (e : (m : R) * x'.1 + n * x'.2 = m * y.1 + n * y.2) :
    ∃ y', PillowRel y y' ∧ (m : R) * x.1 + n * x.2 = m * y'.1 + n * y'.2 := by
  obtain ⟨i, j, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩ := h.symm
  · exact ⟨(y.1 + 2 * i, y.2 + 2 * j), ⟨i, j, .inl ⟨rfl, rfl⟩⟩, by
      rw [h1, h2]; dsimp only; linear_combination e⟩
  · exact ⟨(-y.1 + 2 * i, -y.2 + 2 * j), ⟨i, j, .inr ⟨rfl, rfl⟩⟩, by
      rw [h1, h2]; dsimp only; linear_combination -e⟩

/-- **The curves of one slope.** -/
def slopeSetoid (R : Type*) [CommRing R] (m n : ℤ) : Setoid (Pillowcase R) where
  r z z' := ∃ x x' : R × R, z = mk x ∧ z' = mk x' ∧ (m : R) * x.1 + n * x.2 = m * x'.1 + n * x'.2
  iseqv := by
    refine ⟨fun z => ?_, ?_, ?_⟩
    · obtain ⟨x, rfl⟩ := Quot.exists_rep z
      exact ⟨x, x, rfl, rfl, rfl⟩
    · rintro z z' ⟨x, x', h, h', e⟩
      exact ⟨x', x, h', h, e.symm⟩
    · rintro z z' z'' ⟨x, x', h, h', e⟩ ⟨y, y', k, k', e'⟩
      obtain ⟨w, hw, ew⟩ := slope_move (mk_eq_iff.1 (h'.symm.trans k)) e'
      exact ⟨x, w, h, k'.trans (mk_eq_iff.2 hw), e.trans ew⟩

end Pillowcase

/-- The covector `(m, n)` after the shear `(x, y - x)` or `(x - y, y)`. -/
def shearSlope (b : Bool) (k : ℤ × ℤ) : ℤ × ℤ := if b then (k.1, k.1 + k.2) else (k.1 + k.2, k.2)

/-- **The slope for a word**: the covector `k` after the shears of the letters `1`, …, `m`, the last one first. -/
def wordSlope (ℓ : ℕ → Bool) : ℕ → ℤ × ℤ → ℤ × ℤ
  | 0, k => k
  | m + 1, k => wordSlope ℓ m (shearSlope (ℓ (m + 1)) k)

/-- The shears keep the two entries coprime. -/
theorem isCoprime_wordSlope (ℓ : ℕ → Bool) (m : ℕ) {k : ℤ × ℤ} (h : IsCoprime k.1 k.2) :
    IsCoprime (wordSlope ℓ m k).1 (wordSlope ℓ m k).2 := by
  induction m generalizing k with
  | zero => exact h
  | succ m ih =>
    refine ih ?_
    obtain ⟨a, b, e⟩ := h
    cases ℓ (m + 1)
    · exact ⟨a, b - a, by change a * (k.1 + k.2) + (b - a) * k.2 = 1; linear_combination e⟩
    · exact ⟨a - b, b, by change (a - b) * k.1 + b * (k.1 + k.2) = 1; linear_combination e⟩

namespace SimplexGluing

variable (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **The product of the pillowcase with `[0, 1]`, with the curves of a slope collapsed at each end.** -/
abbrev Bridge (m₀ n₀ m n : ℤ) : Type _ := Quotient (strandSetoid (R := R) (fun _ : Pillowcase R => False)
  (Pillowcase.slopeSetoid R m₀ n₀) (Pillowcase.slopeSetoid R m n))

variable {R}

/-- **The link**: the points on the strands over the four corners. -/
def Bridge.IsLink {m₀ n₀ m n : ℤ} (y : Bridge R m₀ n₀ m n) : Prop :=
  ∃ x : Under fun _ : Pillowcase R => (1 : R), x.1.1.IsCorner ∧ Quotient.mk _ x = y

end SimplexGluing

end QOU.Core

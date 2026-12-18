/-
# Colour-singlet cycles on Bring's surface are null-homologous

Thread "Derive generations, chirality and mixing" (S2), bean `qou-x4qm`. Owner ruling
2026-12-04: three generations is a conditional theorem on the premise that each lepton
component stays null-homologous on the aether `Σ₄` (`EvenLadderEssentialCurves`); keep
attacking the premise.

**Input (proved in the corpus).** `BringH1Standard.h1Equiv_equivariant`: over any commutative
ring with `30` invertible, `H¹(Σ₄; R) ≅ 2·(W ⊗ sgn)` as an `S₅`-module, where `W` is the
standard 4-dimensional representation on the sum-zero vectors of the five Bring coordinates.

**Result (this file).** Let `S₃ ⊂ S₅` permute three of the five coordinates and fix the other
two (here `{2,3,4}`; all ten such subgroups are conjugate, `fixed_conj_zero`). Then the only
`S₃`-invariant class in `H¹(Σ₄; R)` is `0` (`colour_fixed_zero`). Two smaller groups do the
same: a 5-cycle (`faceRotation_fixed_zero`, the face rotation of Bring's regular map), and
`⟨(0 1), (2 3)⟩`. Consequently `H¹(Σ₄; R)^{S₅} = 0`.

**Why it holds.** A transposition `(a b)` is odd, so on `W ⊗ sgn` it acts by
`x ↦ −(x with x_a and x_b swapped)` on sum-zero vectors `x ∈ R⁵`. Being fixed by `(2 3)` then
says `x₀ = −x₀` and `x₁ = −x₁`; being fixed by `(3 4)` says `x₂ = −x₂`. With `2` a unit these
vanish, and `x₃`, `x₄` follow from `x₃ = −x₂` and `∑ xᵢ = 0`. For the 5-cycle, all coordinates
of a fixed vector are equal, and the sum-zero condition gives `5x₀ = 0`.

**What this does to the premise.** By Poincaré duality (cited; `S₅` acts by
orientation-preserving map automorphisms, so duality is equivariant), a class in `H₁(Σ₄)` fixed
by a subgroup `H` is dual to a class in `H¹` fixed by `H`. So:

> if the homology class of a link component is invariant under the colour `S₃` (the
> permutations of three colour coordinates among Bring's five, as in the Georgi–Glashow slot
> assignment `5̄ = 3̄ ⊕ 2`), the component is null-homologous on `Σ₄`.

**Caveat (trivial character).** The hypothesis is `σ · x = x`. If a colour permutation could
act on the class by the sign character, `σ · x = sgn(σ) x`, the conclusion fails: such classes
exist (`signTwisted_colour_exists`, #13720). So the reduction needs a colour singlet to transform
by the trivial character of `S₃`, which is a second named premise alongside the slot assignment.

A lepton is a colour singlet, so under that slot assignment and the trivial-character premise its
data is `S₃`-invariant, and the
null-homology premise of `EvenLadderEssentialCurves` follows. The remaining premise is therefore
the slot assignment itself (which three of Bring's coordinates are colour), the same conditional
definition `StrandSlotSeparatesGen1` (PR #9674) already uses for chirality. Note the contrast: a
weak doublet swap `(3 4)` alone fixes a 2-dimensional subspace of `H¹`, and so does the full
lepton monodromy of order 2, 4 or 6, so neither the weak symmetry nor the lepton's own rotation
forces null-homology. Only colour does. A colour triplet (a quark) is not `S₃`-invariant, so the
premise does not constrain quarks, which is consistent with quarks not being counted by the
lepton ladder.

Tier: the representation theory is standard. The slot assignment is framework (a definition,
not derived). No measured value enters.
-/
import QOU.BringsSurface.BringH1Standard

namespace QOU.BringsSurface.ColourSingletNullHomology

open Equiv Equiv.Perm Matrix QOU.BringsSurface.BringH1Standard

variable {R : Type*} [CommRing R]

/-- `x = −x` forces `x = 0` when `2` is a unit. -/
theorem eq_zero_of_eq_neg {i2 : R} (h2 : (2 : R) * i2 = 1) {x : R} (h : x = -x) : x = 0 := by
  have : (2 : R) * x = 0 := by linear_combination h
  linear_combination i2 * this - x * h2

/-- Fixed rows of `W ⊗ sgn` under `(2 3)` and `(3 4)` vanish. Coordinates: `w = (x₀,x₁,x₂,x₃)`
in the basis `fⱼ = eⱼ − e₄`. -/
theorem row_fixed_S3_zero {i2 : R} (h2 : (2 : R) * i2 = 1) (w : Fin 4 → R)
    (ha : sgnR (R := R) (swap 2 3) • (stdR (swap 2 3) *ᵥ w) = w)
    (hb : sgnR (R := R) (swap 3 4) • (stdR (swap 3 4) *ᵥ w) = w) : w = 0 := by
  have ea := fun k => congrFun ha k
  have eb := fun k => congrFun hb k
  simp [sgnR, stdR, projR, inclR, permR, Matrix.mulVec, dotProduct,
    Matrix.mul_apply, Fin.sum_univ_five, Fin.sum_univ_four, swap_apply_def] at ea eb
  have a0 := ea 0; have a1 := ea 1; have a2 := ea 2; have a3 := ea 3
  have b0 := eb 0; have b1 := eb 1; have b2 := eb 2; have b3 := eb 3
  simp at a0 a1 a2 a3 b0 b1 b2 b3
  have w0 : w 0 = 0 := eq_zero_of_eq_neg h2 (by linear_combination -a0)
  have w1 : w 1 = 0 := eq_zero_of_eq_neg h2 (by linear_combination -a1)
  have w2 : w 2 = 0 := eq_zero_of_eq_neg h2 (by linear_combination -b2)
  have w3 : w 3 = 0 := by linear_combination -a2 - w2
  funext k; fin_cases k <;> simp [w0, w1, w2, w3]

/-- A 5-cycle. -/
def c5 : Perm (Fin 5) := swap 0 1 * swap 1 2 * swap 2 3 * swap 3 4

/-- Fixed rows of `W ⊗ sgn` under a 5-cycle vanish when `5` is a unit. -/
theorem row_fixed_c5_zero {i5 : R} (h5 : (5 : R) * i5 = 1) (w : Fin 4 → R)
    (hF : sgnR (R := R) c5 • (stdR c5 *ᵥ w) = w) : w = 0 := by
  have e := fun k => congrFun hF k
  simp [sgnR, stdR, projR, inclR, permR, Matrix.mulVec, dotProduct,
    Matrix.mul_apply, Fin.sum_univ_five, Fin.sum_univ_four, c5, swap_apply_def] at e
  have e0 := e 0; have e1 := e 1; have e2 := e 2; have e3 := e 3
  simp at e0 e1 e2 e3
  have h0 : (5 : R) * w 0 = 0 := by linear_combination -e0 + 3 * e1 + 2 * e2 + e3
  have w0 : w 0 = 0 := by linear_combination i5 * h0 - w 0 * h5
  have w1 : w 1 = 0 := by linear_combination -e1 + w0
  have w2 : w 2 = 0 := by linear_combination -e2 + w1
  have w3 : w 3 = 0 := by linear_combination -e3 + w2
  funext k; fin_cases k <;> simp [w0, w1, w2, w3]

/-- Fixed rows of `W ⊗ sgn` under `(0 1)` and `(2 3)` vanish when `2` is a unit. -/
theorem row_fixed_V4_zero {i2 : R} (h2 : (2 : R) * i2 = 1) (w : Fin 4 → R)
    (ha : sgnR (R := R) (swap 0 1) • (stdR (swap 0 1) *ᵥ w) = w)
    (hb : sgnR (R := R) (swap 2 3) • (stdR (swap 2 3) *ᵥ w) = w) : w = 0 := by
  have ea := fun k => congrFun ha k
  have eb := fun k => congrFun hb k
  simp [sgnR, stdR, projR, inclR, permR, Matrix.mulVec, dotProduct,
    Matrix.mul_apply, Fin.sum_univ_five, Fin.sum_univ_four, swap_apply_def] at ea eb
  have a0 := ea 0; have a2 := ea 2; have a3 := ea 3; have b0 := eb 0; have b1 := eb 1
  simp at a0 a2 a3 b0 b1
  have w0 : w 0 = 0 := eq_zero_of_eq_neg h2 (by linear_combination -b0)
  have w1 : w 1 = 0 := eq_zero_of_eq_neg h2 (by linear_combination -b1)
  have w2 : w 2 = 0 := eq_zero_of_eq_neg h2 (by linear_combination -a2)
  have w3 : w 3 = 0 := eq_zero_of_eq_neg h2 (by linear_combination -a3)
  funext k; fin_cases k <;> simp [w0, w1, w2, w3]

/-! ## Lifting to `H¹(Σ₄; R)` -/

section Lift

variable {inv30 : R} (h30 : (30 : R) * inv30 = 1)
include h30

/-- A class whose image under `h1Equiv` has every row zero is zero. -/
theorem zero_of_rows (x : H1 R) (hr : ∀ a, row (h1Equiv inv30 h30 x) a = 0) : x = 0 := by
  have : h1Equiv inv30 h30 x = 0 := by
    funext p; exact congrFun (hr p.1) p.2
  simpa using this

/-- Transport a fixed-point hypothesis on `H¹` to the rows of the model. -/
theorem row_fixed (σ : Dart) (x : H1 R) (hx : h1Rep (R := R) σ x = x) (a : Fin 2) :
    sgnR (R := R) σ • (stdR σ *ᵥ row (h1Equiv inv30 h30 x) a) = row (h1Equiv inv30 h30 x) a := by
  rw [← row_tgt, ← h1Equiv_equivariant, hx]

/-- **Colour singlets are null-homologous.** A class of `H¹(Σ₄; R)` fixed by the permutations of
the three coordinates `{2,3,4}` is zero. -/
theorem colour_fixed_zero (x : H1 R) (ha : h1Rep (R := R) (swap 2 3) x = x)
    (hb : h1Rep (R := R) (swap 3 4) x = x) : x = 0 :=
  zero_of_rows h30 x fun a => row_fixed_S3_zero (i2 := 15 * inv30)
    (by linear_combination h30) _ (row_fixed h30 _ x ha a) (row_fixed h30 _ x hb a)

/-- A class fixed by a 5-cycle is zero. -/
theorem c5_fixed_zero (x : H1 R) (h : h1Rep (R := R) c5 x = x) : x = 0 :=
  zero_of_rows h30 x fun a => row_fixed_c5_zero (i5 := 6 * inv30)
    (by linear_combination h30) _ (row_fixed h30 _ x h a)

/-- A class fixed by `(0 1)` and `(2 3)` is zero. -/
theorem V4_fixed_zero (x : H1 R) (ha : h1Rep (R := R) (swap 0 1) x = x)
    (hb : h1Rep (R := R) (swap 2 3) x = x) : x = 0 :=
  zero_of_rows h30 x fun a => row_fixed_V4_zero (i2 := 15 * inv30)
    (by linear_combination h30) _ (row_fixed h30 _ x ha a) (row_fixed h30 _ x hb a)

/-- **`H¹(Σ₄; R)^{S₅} = 0`.** -/
theorem S5_fixed_zero (x : H1 R) (h : ∀ σ, h1Rep (R := R) σ x = x) : x = 0 :=
  c5_fixed_zero h30 x (h _)

/-- Conjugation: the statement holds for every one of the ten `S₃`'s on three coordinates. -/
theorem fixed_conj_zero (g : Dart) (x : H1 R)
    (ha : h1Rep (R := R) (g * swap 2 3 * g⁻¹) x = x)
    (hb : h1Rep (R := R) (g * swap 3 4 * g⁻¹) x = x) : x = 0 := by
  set y := h1Rep (R := R) g⁻¹ x with hy
  have fix : ∀ σ, h1Rep (R := R) (g * σ * g⁻¹) x = x → h1Rep (R := R) σ y = y := by
    intro σ hσ
    have : h1Rep (R := R) σ y = h1Rep (R := R) g⁻¹ (h1Rep (R := R) (g * σ * g⁻¹) x) := by
      rw [hy, ← Module.End.mul_apply, ← Module.End.mul_apply, ← map_mul, ← map_mul]
      congr 2; group
    rw [this, hσ]
  have y0 : y = 0 := colour_fixed_zero h30 y (fix _ ha) (fix _ hb)
  have : x = h1Rep (R := R) g y := by
    rw [hy, ← Module.End.mul_apply, ← map_mul]; simp
  rw [this, y0, map_zero]

end Lift

end QOU.BringsSurface.ColourSingletNullHomology

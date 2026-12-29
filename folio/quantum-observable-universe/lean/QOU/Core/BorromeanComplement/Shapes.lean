import Mathlib.Data.ZMod.Basic
import QOU.Core.AngledGluingCount
import QOU.Core.AngledGluingProduct
import QOU.Core.BorromeanComplement.Gluing

/-!
# The gluing equations of the two octahedra

Let `i` be a unit with `i ^ 2 = -1` in a commutative ring, such that `1 + i` is a unit. Give all eight tetrahedra of `octGluing` the shape
parameters `i`, `i / (1 + i)` and `1 + i`. Over the complex numbers these are `y`, `1 / (1 - y)` and `(y - 1) / y` for `y = i`. Then the product
is `1` around every edge (`edgeProd_octGluing`) and along every closed normal curve in the links of the vertices (`curve_octGluing`).

**Why.** The parameters are products of powers of `i` and `1 + i`, so they are the values of a homomorphism on `ZMod 4 × ℤ` (`exponent`). The
triangles of the links are drawn in the plane: `side t v k` is the direction and the length of the side in the face `k`. The next side of
a curve is the last one turned by the parameter of the corner between them, and this holds in all eight tetrahedra. So a closed curve comes
back to the same side, and the product is `1`.
-/

set_option autoImplicit false

namespace QOU.Core.BorromeanComplement

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing

/-- The exponents of `i` and `1 + i` in the three shape parameters. -/
def exponent (x : Fin 8 × Fin 3) : ZMod 4 × ℤ := ![(1, 0), (1, -1), (0, 1)] x.2

/-- One flag on each of the eight edges. -/
def octEdges : Fin 8 → Flag 8 :=
  ![(0, 0, 1), (0, 0, 2), (0, 0, 3), (0, 1, 2), (0, 2, 3), (1, 0, 1), (2, 0, 3), (4, 2, 3)]

/-- The number of tetrahedra at an edge: `4` at the edges of the label `0`, and `8` at the others. -/
def turnLength (φ : Flag 8) : ℕ := ![4, 8, 8] (edgeLabel φ.2.1 φ.2.2)

/-- The sides of the triangles at the vertices: `triangleSide t v k` is the side in the face `k` of the triangle at the vertex `v` of the tetrahedron
`t`, as the exponents of `i` and `1 + i`. For `k = v` there is no side, and the value is not used. -/
def triangleSide : Fin 8 → Fin 4 → Fin 4 → ZMod 4 × ℤ :=
  ![![![(0, 0), (0, 0), (2, -1), (3, -1)], ![(1, 0), (0, 0), (0, -1), (3, -1)], ![(0, 0), (1, 0), (0, 0), (2, 1)], ![(0, 0), (3, 0), (1, 1), (0, 0)]],
    ![![(0, 0), (2, 0), (0, -1), (1, -1)], ![(3, 0), (0, 0), (2, -1), (1, -1)], ![(2, 0), (3, 0), (0, 0), (0, 1)], ![(0, 0), (3, 0), (1, 1), (0, 0)]],
    ![![(0, 0), (0, 0), (2, -1), (3, -1)], ![(1, 0), (0, 0), (0, -1), (3, -1)], ![(2, 0), (3, 0), (0, 0), (0, 1)], ![(2, 0), (1, 0), (3, 1), (0, 0)]],
    ![![(0, 0), (2, 0), (0, -1), (1, -1)], ![(3, 0), (0, 0), (2, -1), (1, -1)], ![(0, 0), (1, 0), (0, 0), (2, 1)], ![(2, 0), (1, 0), (3, 1), (0, 0)]],
    ![![(0, 0), (3, 0), (1, -1), (2, -1)], ![(2, 0), (0, 0), (1, -1), (0, -1)], ![(3, 0), (0, 0), (0, 0), (1, 1)], ![(1, 0), (0, 0), (2, 1), (0, 0)]],
    ![![(0, 0), (3, 0), (1, -1), (2, -1)], ![(2, 0), (0, 0), (1, -1), (0, -1)], ![(1, 0), (2, 0), (0, 0), (3, 1)], ![(3, 0), (2, 0), (0, 1), (0, 0)]],
    ![![(0, 0), (1, 0), (3, -1), (0, -1)], ![(0, 0), (0, 0), (3, -1), (2, -1)], ![(3, 0), (0, 0), (0, 0), (1, 1)], ![(3, 0), (2, 0), (0, 1), (0, 0)]],
    ![![(0, 0), (1, 0), (3, -1), (0, -1)], ![(0, 0), (0, 0), (3, -1), (2, -1)], ![(1, 0), (2, 0), (0, 0), (3, 1)], ![(1, 0), (0, 0), (2, 1), (0, 0)]]]

theorem iterate_turnLength : ∀ φ : Flag 8, φ.2.1 ≠ φ.2.2 → octGluing.next^[turnLength φ] φ = φ := by
  decide +kernel

theorem iterate_ne : ∀ φ : Flag 8, φ.2.1 ≠ φ.2.2 → ∀ j : Fin 8, 0 < j.1 → j.1 < turnLength φ → octGluing.next^[j] φ ≠ φ := by
  decide +kernel

theorem minimalPeriod_octGluing {φ : Flag 8} (hφ : φ.2.1 ≠ φ.2.2) :
    Function.minimalPeriod octGluing.next φ = turnLength φ := by
  have hpos : 0 < turnLength φ ∧ turnLength φ ≤ 8 := by
    unfold turnLength
    generalize edgeLabel φ.2.1 φ.2.2 = c
    revert c; decide
  have hp : Function.IsPeriodicPt octGluing.next (turnLength φ) φ := iterate_turnLength φ hφ
  refine le_antisymm (hp.minimalPeriod_le hpos.1) (not_lt.1 fun h => ?_)
  exact iterate_ne φ hφ ⟨_, h.trans_le hpos.2⟩ (hp.minimalPeriod_pos hpos.1) h Function.iterate_minimalPeriod

/-- The exponents add up to zero around every edge. -/
theorem edgeSum_exponent {φ : Flag 8} (hφ : φ.2.1 ≠ φ.2.2) : edgeSum octGluing exponent φ = 0 := by
  rw [edgeSum, minimalPeriod_octGluing hφ]
  revert φ
  decide +kernel

theorem onDifferentEdges_octEdges : OnDifferentEdges octGluing octEdges := by
  have he : ∀ a, (octEdges a).2.1 ≠ (octEdges a).2.2 := by decide
  have h8 : ∀ a, turnLength (octEdges a) ≤ 8 := by decide
  have key : ∀ a b, a ≠ b → ∀ m : Fin 8, octGluing.next^[m] (octEdges a) ≠ octEdges b ∧
      octGluing.next^[m] (octEdges a) ≠ flip (octEdges b) := by decide
  intro a b hab
  constructor <;> intro hm <;> obtain ⟨m, hm, e⟩ := Finset.mem_image.1 hm <;>
    rw [Finset.mem_range, minimalPeriod_octGluing (he a)] at hm
  · exact (key a b hab ⟨m, hm.trans_le (h8 a)⟩).1 e
  · exact (key a b hab ⟨m, hm.trans_le (h8 a)⟩).2 e

/-- **The next side** of a curve is the last one, turned by the parameter of the corner between them. -/
theorem triangleSide_next : ∀ (t : Fin 8) (v a b : Fin 4), a ≠ v → b ≠ v → a ≠ b →
    triangleSide (octGluing.partner t b).1 (octGluing.perm t b v) (octGluing.perm t b b) =
      triangleSide t v a + (if inversions ![v, a, b, 2 - v - a - b] % 2 = 1 then (1 : ℤ) else -1) • exponent (t, edgeLabel a b) := by
  decide

/-- The exponents add up to zero along every closed normal curve. -/
theorem holonomy_exponent {s : ℕ → Seg 8} {N : ℕ} (h : IsClosedCurve octGluing s N) : holonomy exponent s N = 0 := by
  let f : Seg 8 → ZMod 4 × ℤ := fun s => triangleSide s.tet s.v s.enter
  have hf : ∀ j, f (s (j + 1)) = f (s j) + (s j).turn • exponent (s j).corner := fun j => by
    obtain ⟨h1, h2, h3⟩ := h.follows j
    show triangleSide _ _ _ = _
    rw [h1, h2, h3]
    exact triangleSide_next _ _ _ _ (s j).enter_ne (s j).exit_ne (s j).ne
  have : ∀ m, f (s m) = f (s 0) + holonomy exponent s m := by
    intro m
    induction m with
    | zero => simp [holonomy]
    | succ m ih => rw [hf, ih, holonomy, holonomy, Finset.sum_range_succ, add_assoc]
  have e := this N
  rw [h.closed] at e
  exact left_eq_add.1 e

variable {R : Type*} [CommRing R]

/-- The homomorphism that sends the two generators to the units `i` and `d`. -/
def evalExponent (i d : Rˣ) (hi : i ^ 4 = 1) : ZMod 4 × ℤ →+ Additive Rˣ :=
  (ZMod.lift 4 ⟨zmultiplesHom _ (Additive.ofMul i), by
    show ((4 : ℕ) : ℤ) • Additive.ofMul i = 0
    rw [natCast_zsmul, ← ofMul_pow, hi, ofMul_one]⟩).coprod (zmultiplesHom _ (Additive.ofMul d))

/-- The shape parameters `i`, `i / d` and `d`, for `d = 1 + i`. -/
def octShape (i d : Rˣ) (x : Fin 8 × Fin 3) : Rˣ := ![i, i * d⁻¹, d] x.2

theorem evalExponent_exponent (i d : Rˣ) (hi : i ^ 4 = 1) (x : Fin 8 × Fin 3) :
    evalExponent i d hi (exponent x) = Additive.ofMul (octShape i d x) := by
  have h1 : (ZMod.lift 4 ⟨zmultiplesHom (Additive Rˣ) (Additive.ofMul i), by
    show ((4 : ℕ) : ℤ) • Additive.ofMul i = 0
    rw [natCast_zsmul, ← ofMul_pow, hi, ofMul_one]⟩) (1 : ZMod 4) = Additive.ofMul i := by
    have := ZMod.lift_coe 4 ⟨zmultiplesHom (Additive Rˣ) (Additive.ofMul i), by
      show ((4 : ℕ) : ℤ) • Additive.ofMul i = 0
      rw [natCast_zsmul, ← ofMul_pow, hi, ofMul_one]⟩ 1
    rw [Int.cast_one] at this
    rw [this]; exact one_zsmul _
  obtain ⟨t, c⟩ := x
  fin_cases c
  · show _ + (0 : ℤ) • Additive.ofMul d = _
    rw [zero_zsmul, add_zero]; exact h1
  · show _ + (-1 : ℤ) • Additive.ofMul d = _
    rw [neg_one_zsmul]; exact congrArg (· + _) h1
  · refine (AddMonoidHom.coprod_apply _ _ _).trans ?_
    show ZMod.lift 4 _ (0 : ZMod 4) + (1 : ℤ) • Additive.ofMul d = _
    rw [map_zero, zero_add, one_zsmul]; rfl

/-- **The product around every edge is `1`.** -/
theorem edgeProd_octGluing (i d : Rˣ) (hi : i ^ 4 = 1) {φ : Flag 8} (hφ : φ.2.1 ≠ φ.2.2) :
    edgeProd octGluing (octShape i d) φ = 1 := by
  have h := congrArg (evalExponent i d hi) (edgeSum_exponent hφ)
  rw [edgeSum, cycleSum_eq_sum_range, map_sum, map_zero] at h
  simp only [evalExponent_exponent] at h
  exact h

/-- **The product along every closed normal curve is `1`.** -/
theorem curve_octGluing (i d : Rˣ) (hi : i ^ 4 = 1) {s : ℕ → Seg 8} {N : ℕ} (h : IsClosedCurve octGluing s N) :
    ∏ j ∈ Finset.range N, octShape i d (s j).corner ^ (s j).turn = 1 := by
  have h := congrArg (evalExponent i d hi) (holonomy_exponent h)
  rw [holonomy, map_sum, map_zero] at h
  simp only [map_zsmul, evalExponent_exponent] at h
  exact h

end QOU.Core.BorromeanComplement

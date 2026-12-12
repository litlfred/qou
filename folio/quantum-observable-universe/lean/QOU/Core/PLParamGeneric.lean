import BraidKnotOctonion.PLPolygonalLink
import Mathlib.Algebra.Order.Floor.Ring

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# QOU.Core.PLParamGeneric — the piecewise-linear parametrization over an ordered ring

The standard parametrization of a polygon `P` (vertices `v 0, …, v n`, `N = n + 1`) over a
commutative ordered ring `𝕜` with a `ℚ`-algebra structure and a floor. No field is assumed:
the only inverse needed is `1/N`, which is `algebraMap ℚ 𝕜 (1/N)` (`Polygon.invN`).

* `hatG`, `closedV`, `pathRaw` — the tent function, the closed vertex list, the path on `[0,1]`;
* `paramG t = pathRaw (fract t)` — period `1`;
* `pathRaw_piece`, `paramG_local`: on piece `i` the parametrization is the segment
  `v i + a • (v (i+1) − v i)` at time `(i + a) · (1/N)`;
* `exists_piece`: every `s ∈ [0,1)` is `(i + u)/N`, `0 ≤ u < 1`;
* `vtime i = i/N`, `paramG_vtime`.

`QOU.Core.PLPolygonParam` carries the `ℝ` version; the bridge to it is in
`QOU.Core.PLParamGenericBridge`. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.PLParamGeneric

open Set Int QOU.MathlibExt.PL

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

/-- The tent function `max 0 (1 - |x|)`. -/
def hatG (x : 𝕜) : 𝕜 := max 0 (1 - |x|)

lemma hatG_zero : hatG (0 : 𝕜) = 1 := by simp [hatG]

lemma hatG_of_one_le_abs {x : 𝕜} (h : 1 ≤ |x|) : hatG x = 0 := by
  simp only [hatG]
  exact max_eq_left (by linarith)

lemma hatG_of_mem_Icc {u : 𝕜} (h0 : 0 ≤ u) (h1 : u ≤ 1) : hatG u = 1 - u := by
  simp only [hatG, abs_of_nonneg h0]
  exact max_eq_right (by linarith)

lemma hatG_sub_one_of_mem_Icc {u : 𝕜} (h0 : 0 ≤ u) (h1 : u ≤ 1) : hatG (u - 1) = u := by
  simp only [hatG, abs_of_nonpos (by linarith : u - 1 ≤ 0)]
  rw [max_eq_right (by linarith)]
  ring

variable {E : Type*} [AddCommGroup E] [Module 𝕜 E]

/-- The closed vertex list `v 0, …, v n, v 0`. -/
def closedV (P : Polygon 𝕜 E) : Fin (P.n + 2) → E := Fin.snoc (α := fun _ => E) P.v (P.v 0)

/-- The path on `[0, 1]`, extended to `𝕜` by the same formula. -/
def pathRaw (P : Polygon 𝕜 E) (s : 𝕜) : E :=
  ∑ k : Fin (P.n + 2), hatG (((P.n : 𝕜) + 1) * s - k) • closedV P k

section Param
variable [FloorRing 𝕜]

/-- **The standard parametrization**, of period `1`. -/
def paramG (P : Polygon 𝕜 E) (t : 𝕜) : E := pathRaw P (fract t)

variable (P : Polygon 𝕜 E)

lemma pathRaw_zero : pathRaw P (0 : 𝕜) = P.v 0 := by
  simp only [pathRaw, mul_zero, zero_sub]
  rw [Finset.sum_eq_single (0 : Fin (P.n + 2))]
  · simp [hatG_zero, closedV]
  · intro k _ hk
    have hk1 : (1 : 𝕜) ≤ k := by
      have : (1 : ℕ) ≤ k.val := Nat.one_le_iff_ne_zero.mpr fun h => hk (Fin.ext h)
      exact_mod_cast this
    rw [hatG_of_one_le_abs (by rw [abs_neg, abs_of_nonneg (by linarith)]; exact hk1), zero_smul]
  · simp

lemma pathRaw_one : pathRaw P (1 : 𝕜) = P.v 0 := by
  simp only [pathRaw, mul_one]
  rw [Finset.sum_eq_single (Fin.last (P.n + 1))]
  · simp [hatG_zero, closedV]
  · intro k _ hk
    have hk1 : (k : 𝕜) + 1 ≤ P.n + 1 := by
      have : k.val + 1 ≤ P.n + 1 := by
        have := k.isLt
        have : k.val ≠ P.n + 1 := fun h => hk (Fin.ext h)
        omega
      exact_mod_cast this
    rw [hatG_of_one_le_abs (by rw [abs_of_nonneg (by linarith)]; linarith), zero_smul]
  · simp

theorem paramG_add_one (t : 𝕜) : paramG P (t + 1) = paramG P t := by
  simp [paramG]

lemma closedV_castSucc (i : Fin (P.n + 1)) : closedV P i.castSucc = P.v i := by
  simp [closedV]

lemma closedV_succ (i : Fin (P.n + 1)) : closedV P i.succ = P.v (P.next i) := by
  rcases Fin.eq_castSucc_or_eq_last i with ⟨k, rfl⟩ | rfl
  · rw [P.next_castSucc_lt k, closedV, Fin.succ_castSucc, Fin.snoc_castSucc]
  · rw [P.next_last, Fin.succ_last]
    simp [closedV]

end Param

section Piece
variable [FloorRing 𝕜] [Algebra ℚ 𝕜] (P : Polygon 𝕜 E)

/-- `1 / N`, `N = n + 1`, as an element of the `ℚ`-algebra: no field is needed. -/
def invN : 𝕜 := algebraMap ℚ 𝕜 (1 / ((P.n : ℚ) + 1))

lemma mul_invN : ((P.n : 𝕜) + 1) * invN P = 1 := by
  have h : ((P.n : ℚ) + 1) * (1 / ((P.n : ℚ) + 1)) = 1 := by
    exact mul_one_div_cancel (by positivity)
  have := congrArg (algebraMap ℚ 𝕜) h
  simpa [invN, map_mul, map_add, map_natCast] using this

lemma natPos : (0 : 𝕜) < (P.n : 𝕜) + 1 := by positivity

lemma invN_pos : 0 < invN P := by
  by_contra h
  push_neg at h
  have := mul_nonpos_of_nonneg_of_nonpos (natPos P).le h
  rw [mul_invN] at this
  linarith

lemma N_mul_div {x : 𝕜} : ((P.n : 𝕜) + 1) * (x * invN P) = x := by
  rw [mul_left_comm, mul_invN, mul_one]

/-- **On its `i`-th piece the path is the straight segment from `v i` to `v (i+1)`.** -/
theorem pathRaw_piece (i : Fin (P.n + 1)) {u : 𝕜} (h0 : 0 ≤ u) (h1 : u ≤ 1) :
    pathRaw P (((i : 𝕜) + u) * invN P) = (1 - u) • P.v i + u • P.v (P.next i) := by
  have hs : ∀ k : Fin (P.n + 2),
      ((P.n : 𝕜) + 1) * (((i : 𝕜) + u) * invN P) - k = (i : 𝕜) + u - k := by
    intro k; rw [N_mul_div]
  simp only [pathRaw, hs]
  rw [Finset.sum_eq_add (i.castSucc) (i.succ)]
  · rw [closedV_castSucc, closedV_succ]
    simp only [Fin.coe_castSucc, Fin.val_succ, Nat.cast_add, Nat.cast_one]
    rw [show (i : 𝕜) + u - i = u by ring, show (i : 𝕜) + u - (i + 1) = u - 1 by ring,
      hatG_of_mem_Icc h0 h1, hatG_sub_one_of_mem_Icc h0 h1]
  · exact fun h => by simpa [Fin.ext_iff] using congrArg Fin.val h
  · intro c _ ⟨hc1, hc2⟩
    have hv1 : c.val ≠ i.val := fun h => hc1 (Fin.ext (by simpa using h))
    have hv2 : c.val ≠ i.val + 1 := fun h => hc2 (Fin.ext (by simpa using h))
    rw [hatG_of_one_le_abs, zero_smul]
    rcases Nat.lt_or_gt_of_ne hv1 with h | h
    · have : (c.val : 𝕜) + 1 ≤ i.val := by exact_mod_cast h
      exact le_abs.mpr (Or.inl (by linarith))
    · have : (i.val : 𝕜) + 2 ≤ c.val := by exact_mod_cast (by omega : i.val + 2 ≤ c.val)
      exact le_abs.mpr (Or.inr (by linarith))
  · simp
  · simp

lemma paramG_eq_pathRaw {x : 𝕜} (h0 : 0 ≤ x) (h1 : x ≤ 1) : paramG P x = pathRaw P x := by
  rcases h1.lt_or_eq with h | rfl
  · rw [paramG, Int.fract_eq_self.mpr ⟨h0, h⟩]
  · rw [paramG, Int.fract_one, pathRaw_zero, pathRaw_one]

/-- The time of vertex `i`. -/
def vtime (i : Fin (P.n + 1)) : 𝕜 := (i : 𝕜) * invN P

/-- **The parametrization at local coordinate `a` on piece `i`.** -/
lemma paramG_local (i : Fin (P.n + 1)) {a : 𝕜} (ha0 : 0 ≤ a) (ha1 : a ≤ 1) :
    paramG P (((i : 𝕜) + a) * invN P) = P.v i + a • (P.v (P.next i) - P.v i) := by
  have hi : (i : 𝕜) ≤ P.n := by exact_mod_cast Nat.lt_succ_iff.mp i.isLt
  have hv := invN_pos P
  have hx0 : 0 ≤ ((i : 𝕜) + a) * invN P := by positivity
  have hx1 : ((i : 𝕜) + a) * invN P ≤ 1 := by
    have : ((i : 𝕜) + a) * invN P ≤ ((P.n : 𝕜) + 1) * invN P :=
      mul_le_mul_of_nonneg_right (by linarith) hv.le
    rwa [mul_invN] at this
  rw [paramG_eq_pathRaw P hx0 hx1, pathRaw_piece P i ha0 ha1]
  module

lemma paramG_vtime (i : Fin (P.n + 1)) : paramG P (vtime P i) = P.v i := by
  have := paramG_local P i (le_refl (0 : 𝕜)) zero_le_one
  simpa [vtime] using this

/-- Every `s ∈ [0, 1)` lies on a piece: `s = (i + u)/N` with `0 ≤ u < 1`. -/
lemma exists_piece {s : 𝕜} (hs0 : 0 ≤ s) (hs1 : s < 1) :
    ∃ (i : Fin (P.n + 1)) (u : 𝕜), 0 ≤ u ∧ u < 1 ∧ s = ((i : 𝕜) + u) * invN P := by
  have hN := natPos P
  set k := ⌊((P.n : 𝕜) + 1) * s⌋₊
  have hk : (k : 𝕜) ≤ ((P.n : 𝕜) + 1) * s := Nat.floor_le (by positivity)
  have hk' : ((P.n : 𝕜) + 1) * s < k + 1 := Nat.lt_floor_add_one _
  have hkn : k < P.n + 1 := by
    have : (k : 𝕜) < P.n + 1 := by nlinarith
    exact_mod_cast this
  refine ⟨⟨k, hkn⟩, ((P.n : 𝕜) + 1) * s - k, by linarith, by linarith, ?_⟩
  simp only
  rw [add_sub_cancel, mul_comm, ← mul_assoc, mul_comm (invN P), mul_invN, one_mul]

end Piece

end QOU.Core.PLParamGeneric

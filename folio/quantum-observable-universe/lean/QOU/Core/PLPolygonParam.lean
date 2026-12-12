import BraidKnotOctonion.PLPolygonalLink
import Mathlib.Algebra.Order.Floor.Ring
import QOU.Core.PLParamGeneric
import QOU.Core.PLSampleGeneric

set_option autoImplicit false

/-!
# QOU.Core.PLPolygonParam — the standard piecewise-linear parametrization of a polygon

Definitions and lemmas extracted from `QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy`
(per-theorem transcendental strangler, owner 2026-12-04). There they sat next to the
continuity statements and carried the topological instances only through `omit`; none of
them uses topology or analysis. They are statements about the ordered field `ℝ` with its
floor (`Int.fract`, `Nat.floor`) and a real vector space `E`: the scalar field is `ℝ` only
because `QOU.MathlibExt.PL.Polygon` is defined over `ℝ`; no limit, norm or completeness is
used, and every proof is field arithmetic, `abs`, floor and finite sums.

For a polygon `P` with vertices `v 0, …, v n` (`N = n + 1`):

* `hat x = max 0 (1 − |x|)`, the tent function, with `hat 0 = 1`, `hat x = 0` for `|x| ≥ 1`,
  and its two linear pieces on `[0, 1]`.
* `closedV`: the closed vertex list `v 0, …, v n, v 0`; `closedV_castSucc`, `closedV_succ`.
* `pathRaw s = Σₖ hat (N s − k) • closedV k` and `param t = pathRaw (fract t)`.
* `pathRaw_zero`, `pathRaw_one`, `param_zero`, `param_add_one`, `param_add_int`: the path
  starts and ends at `v 0` and `param` has period `1`.
* `pathRaw_piece`: on `[i/N, (i+1)/N]` the path is the segment `(1 − u) v i + u v (i+1)`.
* `exists_piece`: every `s ∈ [0, 1)` is `(i + u)/N` with `0 ≤ u < 1`.
* `range_param`: the image of `param` is exactly the polygon's point set.
* `param_rotate`, `param_rotateBy`, `rotateBy_n`: re-indexing by `r` vertices shifts the
  parameter by `r/N`.

The source file keeps only the continuity of `hat`, `pathRaw` and `param`, and re-exports
these names into `QOU.MathlibExt.PL` / `QOU.MathlibExt.PL.Polygon` (so `P.param` still works).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.PLPolygonParam

open Set Int QOU.MathlibExt.PL

/-- The tent function `max 0 (1 - |x|)`. -/
noncomputable def hat (x : ℝ) : ℝ := max 0 (1 - |x|)

lemma hat_zero : hat 0 = 1 := by simp [hat]

lemma hat_of_one_le_abs {x : ℝ} (h : 1 ≤ |x|) : hat x = 0 := by
  simp only [hat]
  exact max_eq_left (by linarith)

lemma hat_of_mem_Icc {u : ℝ} (h0 : 0 ≤ u) (h1 : u ≤ 1) : hat u = 1 - u := by
  simp only [hat, abs_of_nonneg h0]
  exact max_eq_right (by linarith)

lemma hat_sub_one_of_mem_Icc {u : ℝ} (h0 : 0 ≤ u) (h1 : u ≤ 1) : hat (u - 1) = u := by
  simp only [hat, abs_of_nonpos (by linarith : u - 1 ≤ 0)]
  rw [max_eq_right (by linarith)]
  ring

variable {E : Type*} [AddCommGroup E] [Module ℝ E]

/-- The closed vertex list `v 0, …, v n, v 0`. -/
def closedV (P : Polygon ℝ E) : Fin (P.n + 2) → E := Fin.snoc (α := fun _ => E) P.v (P.v 0)

/-- The path on `[0, 1]`, extended to `ℝ` by the same formula. -/
noncomputable def pathRaw (P : Polygon ℝ E) (s : ℝ) : E :=
  ∑ k : Fin (P.n + 2), hat ((P.n + 1 : ℝ) * s - k) • closedV P k

/-- **The standard parametrization**, of period `1`. -/
noncomputable def param (P : Polygon ℝ E) (t : ℝ) : E := pathRaw P (fract t)

variable (P : Polygon ℝ E)

lemma pathRaw_zero : pathRaw P 0 = P.v 0 := by
  simp only [pathRaw, mul_zero, zero_sub]
  rw [Finset.sum_eq_single (0 : Fin (P.n + 2))]
  · simp [hat_zero, closedV]
  · intro k _ hk
    have hk1 : (1 : ℝ) ≤ k := by
      have : (1 : ℕ) ≤ k.val := Nat.one_le_iff_ne_zero.mpr fun h => hk (Fin.ext h)
      exact_mod_cast this
    rw [hat_of_one_le_abs (by rw [abs_neg, abs_of_nonneg (by linarith)]; exact hk1), zero_smul]
  · simp

lemma pathRaw_one : pathRaw P 1 = P.v 0 := by
  simp only [pathRaw, mul_one]
  rw [Finset.sum_eq_single (Fin.last (P.n + 1))]
  · simp [hat_zero, closedV]
  · intro k _ hk
    have hk1 : (k : ℝ) + 1 ≤ P.n + 1 := by
      have : k.val + 1 ≤ P.n + 1 := by
        have := k.isLt
        have : k.val ≠ P.n + 1 := fun h => hk (Fin.ext h)
        omega
      exact_mod_cast this
    rw [hat_of_one_le_abs (by rw [abs_of_nonneg (by linarith)]; linarith), zero_smul]
  · simp

theorem param_add_one (t : ℝ) : param P (t + 1) = param P t := by
  simp [param]

theorem param_zero : param P 0 = P.v 0 := by
  simp [param, pathRaw_zero]

lemma closedV_castSucc (i : Fin (P.n + 1)) : closedV P i.castSucc = P.v i := by
  simp [closedV]

lemma closedV_succ (i : Fin (P.n + 1)) : closedV P i.succ = P.v (P.next i) := by
  rcases Fin.eq_castSucc_or_eq_last i with ⟨k, rfl⟩ | rfl
  · rw [P.next_castSucc_lt k, closedV, Fin.succ_castSucc, Fin.snoc_castSucc]
  · rw [P.next_last, Fin.succ_last]
    simp [closedV]

/-- **On its `i`-th piece the path is the straight segment from `v i` to `v (i+1)`.** -/
theorem pathRaw_piece (i : Fin (P.n + 1)) {u : ℝ} (h0 : 0 ≤ u) (h1 : u ≤ 1) :
    pathRaw P (((i : ℝ) + u) / (P.n + 1)) = (1 - u) • P.v i + u • P.v (P.next i) := by
  have hN : ((P.n : ℝ) + 1) ≠ 0 := by positivity
  have hs : ∀ k : Fin (P.n + 2),
      (P.n + 1 : ℝ) * (((i : ℝ) + u) / (P.n + 1)) - k = (i : ℝ) + u - k := by
    intro k; rw [mul_div_cancel₀ _ hN]
  simp only [pathRaw, hs]
  rw [Finset.sum_eq_add (i.castSucc) (i.succ)]
  · rw [closedV_castSucc, closedV_succ]
    simp only [Fin.coe_castSucc, Fin.val_succ, Nat.cast_add, Nat.cast_one]
    rw [show (i : ℝ) + u - i = u by ring, show (i : ℝ) + u - (i + 1) = u - 1 by ring,
      hat_of_mem_Icc h0 h1, hat_sub_one_of_mem_Icc h0 h1]
  · exact fun h => by simpa [Fin.ext_iff] using congrArg Fin.val h
  · intro c _ ⟨hc1, hc2⟩
    have hv1 : c.val ≠ i.val := fun h => hc1 (Fin.ext (by simpa using h))
    have hv2 : c.val ≠ i.val + 1 := fun h => hc2 (Fin.ext (by simpa using h))
    rw [hat_of_one_le_abs, zero_smul]
    rcases Nat.lt_or_gt_of_ne hv1 with h | h
    · have : (c.val : ℝ) + 1 ≤ i.val := by exact_mod_cast h
      exact le_abs.mpr (Or.inl (by linarith))
    · have : (i.val : ℝ) + 2 ≤ c.val := by exact_mod_cast (by omega : i.val + 2 ≤ c.val)
      exact le_abs.mpr (Or.inr (by linarith))
  · simp
  · simp

/-- **The parametrization traces exactly the polygon.** -/
theorem range_param : Set.range (param P) = P.carrier := by
  have hN : (0 : ℝ) < P.n + 1 := by positivity
  apply Set.Subset.antisymm
  · rintro _ ⟨t, rfl⟩
    set s := fract t
    have hs0 : 0 ≤ s := fract_nonneg t
    have hs1 : s < 1 := fract_lt_one t
    set k := ⌊(P.n + 1 : ℝ) * s⌋₊
    have hk : (k : ℝ) ≤ (P.n + 1) * s := Nat.floor_le (by positivity)
    have hk' : (P.n + 1) * s < k + 1 := Nat.lt_floor_add_one _
    have hkn : k < P.n + 1 := by
      have : (k : ℝ) < P.n + 1 := by nlinarith
      exact_mod_cast this
    set i : Fin (P.n + 1) := ⟨k, hkn⟩
    set u := (P.n + 1) * s - k
    have he : s = ((i : ℝ) + u) / (P.n + 1) := by
      rw [eq_div_iff hN.ne']; simp only [i, u]; ring
    show pathRaw P s ∈ P.carrier
    rw [he, pathRaw_piece P i (by simp only [u]; linarith) (by simp only [u]; linarith)]
    refine Set.mem_iUnion.mpr ⟨i, ?_⟩
    exact ⟨1 - u, u, by simp only [u]; linarith, by simp only [u]; linarith, by ring, rfl⟩
  · intro x hx
    obtain ⟨i, a, b, ha, hb, hab, rfl⟩ := Set.mem_iUnion.mp hx
    have ha' : a = 1 - b := by linarith
    subst ha'
    have hpiece := pathRaw_piece P i hb (by linarith)
    by_cases hlt : ((i : ℝ) + b) / (P.n + 1) < 1
    · refine ⟨((i : ℝ) + b) / (P.n + 1), ?_⟩
      rw [param, fract_eq_self.mpr ⟨by positivity, hlt⟩, hpiece]
    · refine ⟨0, ?_⟩
      have h1 : ((i : ℝ) + b) / (P.n + 1) = 1 := by
        have : (i : ℝ) ≤ P.n := by exact_mod_cast Nat.lt_succ_iff.mp i.isLt
        rw [div_lt_one hN] at hlt
        rw [div_eq_one_iff_eq hN.ne']
        linarith
      rw [← hpiece, h1, param, fract_zero, pathRaw_zero, pathRaw_one]

/-- Every `s ∈ [0, 1)` lies on a piece: `s = (i + u) / N` with `0 ≤ u < 1`. -/
lemma exists_piece {s : ℝ} (hs0 : 0 ≤ s) (hs1 : s < 1) :
    ∃ (i : Fin (P.n + 1)) (u : ℝ), 0 ≤ u ∧ u < 1 ∧ s = ((i : ℝ) + u) / (P.n + 1) := by
  have hN : (0 : ℝ) < P.n + 1 := by positivity
  set k := ⌊(P.n + 1 : ℝ) * s⌋₊
  have hk : (k : ℝ) ≤ (P.n + 1) * s := Nat.floor_le (by positivity)
  have hk' : (P.n + 1) * s < k + 1 := Nat.lt_floor_add_one _
  have hkn : k < P.n + 1 := by
    have : (k : ℝ) < P.n + 1 := by nlinarith
    exact_mod_cast this
  refine ⟨⟨k, hkn⟩, (P.n + 1) * s - k, by linarith, by linarith, ?_⟩
  simp only
  rw [eq_div_iff hN.ne']
  ring

lemma param_add_int (t : ℝ) (z : ℤ) : param P (t + z) = param P t := by
  simp [param]

/-- **Re-indexing shifts the parameter by one step**, `1 / N`. -/
theorem param_rotate (t : ℝ) : param P.rotate t = param P (t + 1 / (P.n + 1)) := by
  have hN : (0 : ℝ) < P.n + 1 := by positivity
  have key : ∀ s, 0 ≤ s → s < 1 → pathRaw P.rotate s = param P (s + 1 / (P.n + 1)) := by
    intro s hs0 hs1
    obtain ⟨i, u, hu0, hu1, rfl⟩ := exists_piece P hs0 hs1
    have hl : pathRaw P.rotate (((i : ℝ) + u) / (P.n + 1)) =
        (1 - u) • P.v (P.next i) + u • P.v (P.next (P.next i)) :=
      pathRaw_piece P.rotate i hu0 hu1.le
    rw [hl]
    rcases Fin.eq_castSucc_or_eq_last i with ⟨k, rfl⟩ | rfl
    · have hnext : ((P.next k.castSucc : Fin (P.n + 1)) : ℝ) = (k : ℝ) + 1 := by
        rw [P.next_castSucc_lt k]; simp
      have hk : (k : ℝ) + 1 ≤ P.n := by exact_mod_cast k.isLt
      have he : ((k.castSucc : Fin (P.n + 1)) : ℝ) = k := by simp
      have hlt : ((P.next k.castSucc : ℝ) + u) / (P.n + 1) < 1 := by
        rw [div_lt_one hN, hnext]; linarith
      rw [show (((k.castSucc : Fin (P.n + 1)) : ℝ) + u) / (P.n + 1) + 1 / (P.n + 1) =
          ((P.next k.castSucc : ℝ) + u) / (P.n + 1) by rw [hnext, he]; ring]
      rw [param, fract_eq_self.mpr ⟨by positivity, hlt⟩, pathRaw_piece P _ hu0 hu1.le]
    · have he : ((Fin.last P.n : Fin (P.n + 1)) : ℝ) = P.n := by simp
      rw [show (((Fin.last P.n : Fin (P.n + 1)) : ℝ) + u) / (P.n + 1) + 1 / (P.n + 1) =
          (((0 : Fin (P.n + 1)) : ℝ) + u) / (P.n + 1) + ((1 : ℤ) : ℝ) by
            rw [he, Fin.val_zero, Nat.cast_zero, zero_add, Int.cast_one, div_add_div_same,
              div_add_one hN.ne']; congr 1; ring]
      have hlt : (((0 : Fin (P.n + 1)) : ℝ) + u) / (P.n + 1) < 1 := by
        rw [div_lt_one hN]; simp; linarith
      rw [param_add_int, param, fract_eq_self.mpr ⟨by simp; positivity, hlt⟩,
        pathRaw_piece P _ hu0 hu1.le, P.next_last]
  have hfl : t + 1 / (P.n + 1) = (fract t + 1 / (P.n + 1)) + (⌊t⌋ : ℝ) := by
    linarith [Int.fract_add_floor t]
  rw [hfl, param_add_int]
  exact key _ (fract_nonneg t) (fract_lt_one t)

lemma rotateBy_n (r : ℕ) : (P.rotateBy r).n = P.n := by
  induction r with
  | zero => rfl
  | succ r ih => exact ih

/-- Re-indexing by `r` vertices shifts the parameter by `r / N`. -/
theorem param_rotateBy (r : ℕ) (t : ℝ) :
    param (P.rotateBy r) t = param P (t + r / (P.n + 1)) := by
  induction r generalizing t with
  | zero => simp [Polygon.rotateBy]
  | succ r ih =>
    show param (P.rotateBy r).rotate t = _
    rw [param_rotate, ih, rotateBy_n]
    push_cast
    ring_nf

end QOU.Core.PLPolygonParam

/-! ### The vector-valued parametrization over an ordered ring

The same parametrization over a commutative ordered ring with a `ℚ`-algebra structure and a
floor: no field is assumed (`invN`, the `ℚ`-image of `1/(n+1)`, replaces division). The scalar
side is `QOU.Core.PLParamGeneric`; on `ℝ`, `paramG = Polygon.param` holds by `rfl`. -/

set_option linter.unusedSectionVars false

namespace QOU.Core.PLParamGeneric

open Set Int QOU.MathlibExt.PL

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
  {E : Type*} [AddCommGroup E] [Module 𝕜 E]

/-- The closed vertex list `v 0, …, v n, v 0`. -/
def closedV (P : Polygon 𝕜 E) : Fin (P.n + 2) → E := Fin.snoc (α := fun _ => E) P.v (P.v 0)

/-- The path on `[0, 1]`, extended to `𝕜` by the same formula. -/
def pathRaw (P : Polygon 𝕜 E) (s : 𝕜) : E :=
  ∑ k : Fin (P.n + 2), hatG (((P.n : 𝕜) + 1) * s - k) • closedV P k

section Param
variable [FloorRing 𝕜] [Algebra ℚ 𝕜]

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

/-- **On its `i`-th piece the path is the straight segment from `v i` to `v (i+1)`.** -/
theorem pathRaw_piece (i : Fin (P.n + 1)) {u : 𝕜} (h0 : 0 ≤ u) (h1 : u ≤ 1) :
    pathRaw P (((i : 𝕜) + u) * invN P.n) = (1 - u) • P.v i + u • P.v (P.next i) := by
  have hs : ∀ k : Fin (P.n + 2),
      ((P.n : 𝕜) + 1) * (((i : 𝕜) + u) * invN P.n) - k = (i : 𝕜) + u - k := by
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

/-- **The parametrization at local coordinate `a` on piece `i`.** -/
lemma paramG_local (i : Fin (P.n + 1)) {a : 𝕜} (ha0 : 0 ≤ a) (ha1 : a ≤ 1) :
    paramG P (((i : 𝕜) + a) * invN P.n) = P.v i + a • (P.v (P.next i) - P.v i) := by
  have hi : (i : 𝕜) ≤ P.n := by exact_mod_cast Nat.lt_succ_iff.mp i.isLt
  have hv := invN_pos (𝕜 := 𝕜) P.n
  have hx0 : 0 ≤ ((i : 𝕜) + a) * invN P.n := by positivity
  have hx1 : ((i : 𝕜) + a) * invN P.n ≤ 1 := by
    have : ((i : 𝕜) + a) * invN P.n ≤ ((P.n : 𝕜) + 1) * invN P.n :=
      mul_le_mul_of_nonneg_right (by linarith) hv.le
    rwa [mul_invN] at this
  rw [paramG_eq_pathRaw P hx0 hx1, pathRaw_piece P i ha0 ha1]
  module

lemma paramG_vtime (i : Fin (P.n + 1)) : paramG P (vtime P.n i) = P.v i := by
  have := paramG_local P i (le_refl (0 : 𝕜)) zero_le_one
  simpa [vtime] using this

end Param

section Sampled
variable [FloorRing 𝕜] [Algebra ℚ 𝕜]

/-- The polygon through `paramG` at the sampled times `σ`. -/
def sampledG (Q : Polygon 𝕜 E) {m : ℕ} (hm : 2 ≤ m) (σ : Fin (m + 1) → 𝕜) : Polygon 𝕜 E where
  n := m
  two_le := hm
  v k := paramG Q (σ k)

lemma param_snext (Q : Polygon 𝕜 E) {m : ℕ} (σ : Fin (m + 1) → 𝕜) (k : Fin (m + 1)) :
    paramG Q (snext σ k) = paramG Q (σ (finRotate (m + 1) k)) := by
  by_cases hk : k = Fin.last m
  · simp only [snext, hk, if_true]; exact paramG_add_one Q _
  · rw [snext_of_ne hk]

/-- **Points of a sampled edge are `paramG` of the matching times.** -/
lemma edge_param (Q : Polygon 𝕜 E) {m : ℕ} {σ : Fin (m + 1) → 𝕜} {γ Γ : 𝕜}
    (hS : IsSampleN Q.n σ γ Γ) (hm : 2 ≤ m) (k : Fin (m + 1)) {r : 𝕜}
    (hr0 : 0 ≤ r) (hr1 : r ≤ 1) :
    (sampledG Q hm σ).v k + r • ((sampledG Q hm σ).v ((sampledG Q hm σ).next k) -
      (sampledG Q hm σ).v k) = paramG Q (σ k + r * (snext σ k - σ k)) := by
  obtain ⟨i, a, b, ha0, hab, hb1, hk, hk'⟩ := hS.piece k
  have hvk : (sampledG Q hm σ).v k = Q.v i + a • (Q.v (Q.next i) - Q.v i) := by
    show paramG Q (σ k) = _; rw [hk]; exact paramG_local Q i ha0 (hab.trans hb1)
  have hvk' : (sampledG Q hm σ).v ((sampledG Q hm σ).next k) =
      Q.v i + b • (Q.v (Q.next i) - Q.v i) := by
    show paramG Q (σ (finRotate (m + 1) k)) = _
    rw [← param_snext Q σ k, hk']; exact paramG_local Q i (ha0.trans hab) hb1
  have ht : σ k + r * (snext σ k - σ k) = ((i : 𝕜) + (a + r * (b - a))) * invN Q.n := by
    rw [hk, hk']; ring
  rw [hvk, hvk', ht, paramG_local Q i (by nlinarith [mul_nonneg hr0 (sub_nonneg.mpr hab)])
    (by nlinarith [mul_le_mul_of_nonneg_right hr1 (sub_nonneg.mpr hab)])]
  module

/-- **A point of a sampled edge lies on the parametrisation between the two sample times.** -/
lemma mem_edge_time (Q : Polygon 𝕜 E) {m : ℕ} {σ : Fin (m + 1) → 𝕜} {γ Γ : 𝕜}
    (hS : IsSampleN Q.n σ γ Γ) (hm : 2 ≤ m) {k : Fin (m + 1)} {a : E}
    (ha : a ∈ (sampledG Q hm σ).edge k) :
    ∃ x, σ k ≤ x ∧ x ≤ snext σ k ∧ a = paramG Q x := by
  have h : a ∈ segment 𝕜 ((sampledG Q hm σ).v k)
      ((sampledG Q hm σ).v ((sampledG Q hm σ).next k)) := ha
  rw [segment_eq_image'] at h
  obtain ⟨r, ⟨hr0, hr1⟩, rfl⟩ := h
  have hg : 0 ≤ snext σ k - σ k := (sub_pos.mpr (hS.lt_snext k)).le
  refine ⟨σ k + r * (snext σ k - σ k), ?_, ?_, edge_param Q hS hm k hr0 hr1⟩
  · nlinarith [mul_nonneg hr0 hg]
  · nlinarith [mul_nonneg (sub_nonneg.mpr hr1) hg]

end Sampled

end QOU.Core.PLParamGeneric

/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLPolygonalLink
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Data.ZMod.Defs

/-!
# The arc parametrization of a polygon

For a polygon `P` with `N = n + 1` vertices over an ordered commutative ring with a floor, the
parametrization `Polygon.param P s = v k + fract s • (v (k + 1) - v k)`, `k = ⌊s⌋ mod N`, runs along
edge `k` for `s ∈ [k, k + 1)`. It lies on that edge (`param_mem_edge`), takes the vertex values at
the integers (`param_natCast`), and covers the polygon over `[0, N)` (`carrier_subset_param_image`).
For a simple polygon in a module with no zero divisors it is injective on `[0, N)`
(`IsSimple.param_injOn`) and a point with non-integer parameter is not a vertex
(`IsSimple.param_ne_v`).

Ring arithmetic, the order and the floor only. No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set Fin.CommRing

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] [FloorRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E]

namespace Polygon

variable (P : Polygon 𝕜 E)

/-- The index of the edge that parameter `s` runs along. -/
def idx (s : 𝕜) : Fin (P.n + 1) := ((⌊s⌋ : ℤ) : Fin (P.n + 1))

/-- The arc parametrization: along edge `⌊s⌋ mod N` at fraction `fract s`. -/
def param (s : 𝕜) : E :=
  P.v (P.idx s) + Int.fract s • (P.v (P.next (P.idx s)) - P.v (P.idx s))

lemma param_mem_edge (s : 𝕜) : P.param s ∈ P.edge (P.idx s) := by
  refine ⟨1 - Int.fract s, Int.fract s, by linarith [Int.fract_lt_one s], Int.fract_nonneg s,
    by ring, ?_⟩
  simp only [param, smul_sub, sub_smul, one_smul]
  abel

lemma param_mem_carrier (s : 𝕜) : P.param s ∈ P.carrier :=
  P.edge_subset_carrier _ (P.param_mem_edge s)

lemma idx_natCast (k : ℕ) : P.idx (k : 𝕜) = (k : Fin (P.n + 1)) := by
  simp [idx]

lemma param_natCast (k : ℕ) : P.param (k : 𝕜) = P.v (k : Fin (P.n + 1)) := by
  simp [param, idx_natCast]

lemma idx_add_natCast (s : 𝕜) (k : ℕ) : P.idx (s + k) = P.idx s + (k : Fin (P.n + 1)) := by
  simp [idx, Int.floor_add_natCast]

lemma idx_add_one (s : 𝕜) : P.idx (s + 1) = P.next (P.idx s) := by
  have := P.idx_add_natCast s 1
  simp only [Nat.cast_one] at this
  rw [this, next, finRotate_succ_apply]

/-- The parametrization is periodic with period `N`. -/
lemma param_add_card (s : 𝕜) : P.param (s + (P.n + 1 : ℕ)) = P.param s := by
  have h : P.idx (s + (P.n + 1 : ℕ)) = P.idx s := by
    rw [idx_add_natCast]; simp
  simp only [param, h, Int.fract_add_natCast]

/-- A point of the edge `i` at fraction `t ∈ [0, 1)` is the parametrization at `i + t`. -/
lemma param_add_of_lt (i : Fin (P.n + 1)) {t : 𝕜} (h0 : 0 ≤ t) (h1 : t < 1) :
    P.param ((i : ℕ) + t) = P.v i + t • (P.v (P.next i) - P.v i) := by
  have hfl : ⌊((i : ℕ) : 𝕜) + t⌋ = (i : ℕ) := by
    rw [Int.floor_eq_iff]; push_cast; constructor <;> linarith
  have hfr : Int.fract (((i : ℕ) : 𝕜) + t) = t := by
    rw [Int.fract, hfl]; push_cast; ring
  have hidx : P.idx ((i : ℕ) + t) = i := by
    simp only [idx, hfl, Int.cast_natCast, Fin.cast_val_eq_self]
  simp only [param, hidx, hfr]

/-- **The parametrization covers the polygon over one period.** -/
theorem carrier_subset_param_image : P.carrier ⊆ P.param '' Ico 0 (P.n + 1 : ℕ) := by
  intro x hx
  obtain ⟨_, ⟨i, rfl⟩, hxi⟩ := hx
  obtain ⟨a, t, ha, ht, hat, rfl⟩ := hxi
  have hi := i.isLt
  rcases lt_or_eq_of_le (show t ≤ 1 by linarith) with h1 | h1
  · refine ⟨(i : ℕ) + t, ⟨by positivity, ?_⟩, ?_⟩
    · have : ((i : ℕ) : 𝕜) + 1 ≤ (P.n + 1 : ℕ) := by exact_mod_cast hi
      linarith
    · rw [P.param_add_of_lt i ht h1]
      obtain rfl : a = 1 - t := by linarith
      simp only [smul_sub, sub_smul, one_smul]
      abel
  · subst h1
    obtain rfl : a = 0 := by linarith
    refine ⟨((P.next i : Fin (P.n + 1)) : ℕ), ⟨by positivity, by exact_mod_cast (P.next i).isLt⟩, ?_⟩
    rw [param_natCast]
    simp

/-- On one period, the parameter is the edge index plus the fraction. -/
lemma eq_idx_add_fract {s : 𝕜} (hs : s ∈ Ico (0 : 𝕜) ((P.n + 1 : ℕ) : 𝕜)) :
    s = ((P.idx s : ℕ) : 𝕜) + Int.fract s := by
  obtain ⟨m, hm⟩ : ∃ m : ℕ, ⌊s⌋ = m := ⟨⌊s⌋.toNat, (Int.toNat_of_nonneg (Int.floor_nonneg.mpr hs.1)).symm⟩
  have hlt : m < P.n + 1 := by
    have h1 : (⌊s⌋ : 𝕜) ≤ s := Int.floor_le s
    rw [hm] at h1
    have h2 : (m : 𝕜) < (P.n + 1 : ℕ) := lt_of_le_of_lt (by exact_mod_cast h1) hs.2
    exact_mod_cast h2
  have hidx : ((P.idx s : ℕ)) = m := by
    simp only [idx, hm, Int.cast_natCast, Fin.val_natCast, Nat.mod_eq_of_lt hlt]
  rw [hidx, Int.fract, hm]
  push_cast
  ring

variable [NoZeroSMulDivisors 𝕜 E] {P}

/-- **A point of a simple polygon with non-integer parameter is not a vertex.** -/
theorem IsSimple.param_ne_v (hP : P.IsSimple) {s : 𝕜} (hs : Int.fract s ≠ 0)
    (k : Fin (P.n + 1)) : P.param s ≠ P.v k := by
  intro h
  have hab : P.v (P.next (P.idx s)) - P.v (P.idx s) ≠ 0 :=
    sub_ne_zero.mpr fun e => P.next_ne (P.idx s) (hP.1 e)
  by_cases hki : k = P.idx s
  · rw [hki] at h
    have := congrArg (· - P.v (P.idx s)) h
    simp only [param, add_sub_cancel_left, sub_self] at this
    rw [smul_eq_zero] at this
    rcases this with h1 | h1
    · exact hs h1
    · exact hab h1
  by_cases hkn : k = P.next (P.idx s)
  · rw [hkn] at h
    have : (1 - Int.fract s) • (P.v (P.next (P.idx s)) - P.v (P.idx s)) = 0 := by
      have h' : P.v (P.idx s) + Int.fract s • (P.v (P.next (P.idx s)) - P.v (P.idx s)) =
          P.v (P.next (P.idx s)) := h
      rw [sub_smul, one_smul]
      calc _ = P.v (P.next (P.idx s)) - (P.v (P.idx s) +
            Int.fract s • (P.v (P.next (P.idx s)) - P.v (P.idx s))) := by abel
        _ = 0 := by rw [h', sub_self]
    exact hab ((smul_eq_zero.mp this).resolve_left
      (sub_ne_zero.mpr (Int.fract_lt_one s).ne'))
  have hmem : P.v k ∈ P.edge (P.idx s) ∩ P.edge k := ⟨h ▸ P.param_mem_edge s, left_mem_segment 𝕜 _ _⟩
  rw [hP.2 (P.idx s) k (Ne.symm hki), if_neg hkn] at hmem
  split_ifs at hmem with hik
  · exact hki (hP.1 hmem)
  · exact hmem

/-- **The parametrization of a simple polygon is injective on one period.** -/
theorem IsSimple.param_injOn (hP : P.IsSimple) : InjOn P.param (Ico 0 (P.n + 1 : ℕ)) := by
  -- a vertex value forces an integer parameter
  have hvert : ∀ s ∈ Ico (0 : 𝕜) (P.n + 1 : ℕ), ∀ s' ∈ Ico (0 : 𝕜) (P.n + 1 : ℕ),
      Int.fract s = 0 → P.param s = P.param s' → s = s' := by
    intro s hs s' hs' h0 h
    have hv : P.param s = P.v (P.idx s) := by simp [param, h0]
    have h0' : Int.fract s' = 0 := by
      by_contra hne
      exact hP.param_ne_v hne (P.idx s) (h.symm.trans hv)
    have hv' : P.param s' = P.v (P.idx s') := by simp [param, h0']
    have hi : P.idx s = P.idx s' := hP.1 (hv.symm.trans (h.trans hv'))
    rw [P.eq_idx_add_fract hs, P.eq_idx_add_fract hs', hi, h0, h0']
  intro s hs s' hs' h
  by_cases h0 : Int.fract s = 0
  · exact hvert s hs s' hs' h0 h
  by_cases h0' : Int.fract s' = 0
  · exact (hvert s' hs' s hs h0' h.symm).symm
  by_cases hi : P.idx s = P.idx s'
  · have hab : P.v (P.next (P.idx s)) - P.v (P.idx s) ≠ 0 :=
      sub_ne_zero.mpr fun e => P.next_ne _ (hP.1 e)
    have hf : (Int.fract s - Int.fract s') • (P.v (P.next (P.idx s)) - P.v (P.idx s)) = 0 := by
      have h' := h
      simp only [param, ← hi] at h'
      rw [sub_smul, add_left_cancel h', sub_self]
    have hff : Int.fract s = Int.fract s' := sub_eq_zero.mp ((smul_eq_zero.mp hf).resolve_right hab)
    rw [P.eq_idx_add_fract hs, P.eq_idx_add_fract hs', hi, hff]
  · exfalso
    have hmem : P.param s ∈ P.edge (P.idx s) ∩ P.edge (P.idx s') :=
      ⟨P.param_mem_edge s, h ▸ P.param_mem_edge s'⟩
    rw [hP.2 _ _ hi] at hmem
    split_ifs at hmem with h1 h2
    · exact hP.param_ne_v h0 _ hmem
    · exact hP.param_ne_v h0 _ hmem
    · exact hmem

end Polygon

end QOU.MathlibExt.PL

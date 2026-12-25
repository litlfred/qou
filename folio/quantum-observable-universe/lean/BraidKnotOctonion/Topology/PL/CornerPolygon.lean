/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.LinearAlgebra.Ray
import BraidKnotOctonion.PLDropVertex
import QOU.Core.PL.VertexFunction

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The polygon around one vertex, over an ordered ring

`polyOf 𝕜 V` is the polygon with vertices `V : Fin (N + 3) → E` in a module over an ordered
commutative ring `𝕜`. Its last vertex `v = V (last)` has neighbours `a = V (iA N)` and `b = V 0`;
the other edges form the path from `b` to `a` (`coreSet`).

* `polyOf_next_*`, `polyOf_edge_*`: successors and edges by kind of index.
* `corner_adj`, `corner_adj_zero`, `corner_adj_core`, `corner_disj_iA`, `corner_disj_last`,
  `corner_v_notMem_core`, `corner_ne`: what simplicity says about the edges near `v`.
* `corner_not_sameRay_of_inv`: in a simple polygon the two edges at `v` are not parallel, when every
  positive scalar is invertible. Over `ℤ` a segment is only its two endpoints and this fails.
* `MoveConds`: the incidence conditions under which Δ-moves carry `v` to a new point `w`.

No norm, topology or limit. Extracted from
`QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear` and its chain, and generalised from `ℝ`,
by the per-theorem transcendental strangler (bean `qou-tnz4`). Names and namespace are unchanged;
the scalar ring is now an explicit argument of `polyOf`, `coreSet` and `MoveConds`.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E]

variable (𝕜) in
/-- The polygon with `N + 3` vertices `V`. -/
def polyOf {N : ℕ} (V : Fin (N + 3) → E) : Polygon 𝕜 E := ⟨N + 2, by omega, V⟩

variable {N : ℕ} (V : Fin (N + 3) → E)

lemma polyOf_next_iA : (polyOf 𝕜 V).next (iA N) = Fin.last (N + 2) := by
  have := (polyOf 𝕜 V).next_castSucc_lt (Fin.last (N + 1))
  simpa [iA] using this

lemma polyOf_next_last : (polyOf 𝕜 V).next (Fin.last (N + 2)) = 0 := (polyOf 𝕜 V).next_last

lemma polyOf_next_core (k : Fin (N + 1)) :
    (polyOf 𝕜 V).next k.castSucc.castSucc = k.succ.castSucc := by
  have := (polyOf 𝕜 V).next_castSucc_lt k.castSucc
  rw [this, Fin.succ_castSucc]

lemma polyOf_edge_iA : (polyOf 𝕜 V).edge (iA N) = segment 𝕜 (V (iA N)) (V (Fin.last (N + 2))) := by
  simp only [Polygon.edge, polyOf_next_iA]; rfl

lemma polyOf_edge_last : (polyOf 𝕜 V).edge (Fin.last (N + 2)) =
    segment 𝕜 (V (Fin.last (N + 2))) (V 0) := by
  simp only [Polygon.edge, polyOf_next_last]; rfl

lemma polyOf_edge_core (k : Fin (N + 1)) :
    (polyOf 𝕜 V).edge k.castSucc.castSucc =
      segment 𝕜 (V k.castSucc.castSucc) (V k.succ.castSucc) := by
  simp only [Polygon.edge, polyOf_next_core]; rfl

variable {V}

lemma last_ne_zero' : Fin.last (N + 2) ≠ 0 := by
  simp [Fin.ext_iff]

lemma iA_ne_zero : iA N ≠ 0 := by
  simp [iA, Fin.ext_iff]

lemma core_ne_last (k : Fin (N + 1)) : k.castSucc.castSucc ≠ Fin.last (N + 2) := by
  simp [Fin.ext_iff]; omega

lemma core_ne_iA (k : Fin (N + 1)) : k.castSucc.castSucc ≠ iA N := by
  simp [iA, Fin.ext_iff]; omega

/-- The two edges at the moving vertex meet only there. -/
lemma corner_adj (hP : (polyOf 𝕜 V).IsSimple) :
    segment 𝕜 (V (iA N)) (V (Fin.last (N + 2))) ∩ segment 𝕜 (V (Fin.last (N + 2))) (V 0) =
      {V (Fin.last (N + 2))} := by
  have := hP.adj (iA N)
  rwa [polyOf_next_iA, polyOf_edge_iA, polyOf_edge_last] at this

/-- The closing edge meets the first core edge only at `V 0`. -/
lemma corner_adj_zero (hP : (polyOf 𝕜 V).IsSimple) :
    segment 𝕜 (V (Fin.last (N + 2))) (V 0) ∩ segment 𝕜 (V 0) (V 1) = {V 0} := by
  have := hP.adj (Fin.last (N + 2))
  rw [polyOf_next_last, polyOf_edge_last] at this
  have h0 := polyOf_edge_core (𝕜 := 𝕜) V 0
  simp only [Fin.castSucc_zero, Fin.succ_zero_eq_one, Fin.castSucc_one] at h0
  rwa [h0] at this

/-- The last core edge meets `[a, v]` only at `a`. -/
lemma corner_adj_core (hP : (polyOf 𝕜 V).IsSimple) :
    segment 𝕜 (V (Fin.last N).castSucc.castSucc) (V (iA N)) ∩
      segment 𝕜 (V (iA N)) (V (Fin.last (N + 2))) = {V (iA N)} := by
  have := hP.adj (Fin.last N).castSucc.castSucc
  have e : (Fin.last N).succ.castSucc = iA N := by simp [iA]
  rwa [polyOf_next_core, polyOf_edge_core, e, polyOf_edge_iA] at this

lemma corner_disj_iA (hP : (polyOf 𝕜 V).IsSimple) {k : Fin (N + 1)} (hk : k ≠ Fin.last N) :
    Disjoint (segment 𝕜 (V k.castSucc.castSucc) (V k.succ.castSucc))
      (segment 𝕜 (V (iA N)) (V (Fin.last (N + 2)))) := by
  rw [← polyOf_edge_core, ← polyOf_edge_iA]
  refine hP.disj (core_ne_iA k) ?_ ?_
  · rw [polyOf_next_core]
    simp [iA, Fin.ext_iff]
    intro h; exact hk (Fin.ext (by simp; omega))
  · rw [polyOf_next_iA]; exact core_ne_last k

lemma corner_disj_last (hP : (polyOf 𝕜 V).IsSimple) {k : Fin (N + 1)} (hk : k ≠ 0) :
    Disjoint (segment 𝕜 (V k.castSucc.castSucc) (V k.succ.castSucc))
      (segment 𝕜 (V (Fin.last (N + 2))) (V 0)) := by
  rw [← polyOf_edge_core, ← polyOf_edge_last]
  refine hP.disj (core_ne_last k) ?_ ?_
  · rw [polyOf_next_core]; simp [Fin.ext_iff]; omega
  · rw [polyOf_next_last]
    intro h; exact hk (Fin.ext (by have := congrArg Fin.val h; simpa using this))

lemma corner_v_notMem_core (hP : (polyOf 𝕜 V).IsSimple) (k : Fin (N + 1)) :
    V (Fin.last (N + 2)) ∉ segment 𝕜 (V k.castSucc.castSucc) (V k.succ.castSucc) := by
  rw [← polyOf_edge_core]
  intro h
  rcases hP.eq_or_next_eq_of_v_mem_edge (P := polyOf 𝕜 V) h with h | h
  · exact core_ne_last k h
  · rw [polyOf_next_core] at h; simp [Fin.ext_iff] at h; omega

lemma corner_ne (hP : (polyOf 𝕜 V).IsSimple) {i j : Fin (N + 3)} (h : i ≠ j) : V i ≠ V j :=
  fun e => h (hP.1 e)

variable (𝕜) in
/-- The edges `[V k, V (k+1)]`, `k ≤ N`, of the path from `b = V 0` to `a = V (N + 1)`. -/
def coreSet {N : ℕ} (V : Fin (N + 3) → E) : Set E :=
  ⋃ k : Fin (N + 1), segment 𝕜 (V k.castSucc.castSucc) (V k.succ.castSucc)

variable (𝕜) in
/-- The pointwise conditions of `PolygonalLink.reaches_moveLast`, with `RR` the path `b … a`
together with the other components. -/
structure MoveConds (RR : Set E) (a b v w p q : E) : Prop where
  hp : p ∈ openSegment 𝕜 v b
  hq : q ∈ openSegment 𝕜 a v
  hcut : convexHull 𝕜 {q, p, v} ∩ (RR ∪ segment 𝕜 a q ∪ segment 𝕜 p b) ⊆ {q, p}
  hwq : w ≠ q
  hwp : w ≠ p
  hwseg : segment 𝕜 q w ∩ segment 𝕜 w p ⊆ {w}
  hins : convexHull 𝕜 {q, p, w} ∩ (RR ∪ segment 𝕜 a q ∪ segment 𝕜 p b) ⊆ {q, p}
  hdq : convexHull 𝕜 {a, w, q} ∩ (RR ∪ segment 𝕜 w p ∪ segment 𝕜 p b) ⊆ {a, w}
  hdp : convexHull 𝕜 {w, b, p} ∩ (RR ∪ segment 𝕜 a w) ⊆ {w, b}

/-- **The edges at the moving vertex are not parallel.** -/
theorem corner_not_sameRay_of_inv (hinv : ∀ t : 𝕜, 0 < t → ∃ u, t * u = 1)
    (hP : (polyOf 𝕜 V).IsSimple) :
    ¬ SameRay 𝕜 (V (iA N) - V (Fin.last (N + 2))) (V 0 - V (Fin.last (N + 2))) := by
  set a := V (iA N); set v := V (Fin.last (N + 2)); set b := V 0
  have hav : a ≠ v := corner_ne hP iA_ne_last
  have hbv : b ≠ v := corner_ne hP last_ne_zero'.symm
  have hab : a ≠ b := corner_ne hP iA_ne_zero
  intro hs
  obtain ⟨r₁, r₂, h1, h2, he⟩ := hs.exists_pos (sub_ne_zero.mpr hav) (sub_ne_zero.mpr hbv)
  have hadj := corner_adj hP
  -- scaling by the inverse of the larger coefficient puts one neighbour on the other edge
  have scale : ∀ {r s : 𝕜} {x y : E}, 0 < r → 0 < s → s ≤ r → r • (x - v) = s • (y - v) →
      x ∈ segment 𝕜 v y := by
    intro r s x y hr hs hsr h
    obtain ⟨u, hu⟩ := hinv r hr
    have hu0 : 0 ≤ u := by
      by_contra hn
      push_neg at hn
      have := mul_neg_of_pos_of_neg hr hn
      rw [hu] at this
      linarith
    rw [segment_eq_image']
    refine ⟨s * u, ⟨mul_nonneg hs.le hu0, ?_⟩, ?_⟩
    · calc s * u ≤ r * u := mul_le_mul_of_nonneg_right hsr hu0
        _ = 1 := hu
    · have : x - v = (s * u) • (y - v) := by
        rw [mul_comm s u, mul_smul, ← h, smul_smul, mul_comm u r, hu, one_smul]
      simp only
      rw [← this]
      abel
  rcases le_total r₂ r₁ with h | h
  · have ha : a ∈ segment 𝕜 v b := scale h1 h2 h he
    have : a ∈ ({v} : Set E) := hadj ▸ ⟨left_mem_segment 𝕜 _ _, ha⟩
    exact hav this
  · have hb : b ∈ segment 𝕜 a v := by rw [segment_symm]; exact scale h2 h1 h he.symm
    have : b ∈ ({v} : Set E) := hadj ▸ ⟨hb, right_mem_segment 𝕜 _ _⟩
    exact hbv this

end QOU.MathlibExt.PL

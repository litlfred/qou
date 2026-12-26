/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.StripArcs
import QOU.Transcendental.BraidKnotOctonion.ConnectedSum.EdgeSystemFamily

set_option autoImplicit false

/-!
# The side closure of a braid

The closing arcs of `GenBraid.genClosure` are nested rectangles in the plane `z = 0`. Here they
are turned about the strands into arcs in parallel planes `y = -lvl q`, one plane for each
position `q`, above the braid. In this **side closure** every arc can be moved without looking
at the others, which is what the connected sum needs.

The turn is a continuous family: at time `t` the arc of level `a` has its top side at
`(y, z) = (a (1 - 2 t), 2 a H t)`, where `H` bounds the heights of the strands. The linear map
`(x, y, z) ↦ (x, y + z / H)` sends the turned arc to the nested rectangle, whatever `t` is, and
the strands to points below the axis. So the arcs stay disjoint, and off the strands, because
the nested rectangles are.

## What is a DEFINITION here

* `GenBraid.vtx`, `GenBraid.stripS`, `GenBraid.stripT` : the breakpoint vertices, and the starts
  and ends of the strand pieces.
* `GenBraid.rotV m H t a` : the vertices of the arc of level `a` at time `t` of the turn.
* `GenBraid.sideS a`, `GenBraid.sideT a` : the braid closed by the plane arcs `a q`.

## What is a THEOREM here

* `GenBraid.genClosure_dedges` : the directed edges of the closure.
* `GenBraid.edgeSystem_side` : the side closure is an edge system.
* `GenBraid.deltaEquiv_side₅`, `GenBraid.deltaEquiv_side₃` : **the closure of a braid is
  Δ-equivalent to its side closure**, with or without a corner in the middle of the vertical
  sides.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (closureRect closureRect_injective closureRect_not_strip closureRect_affine lvl
  one_le_lvl lvl_injective)

namespace GenBraid

variable {n K : ℕ} (B : GenBraid n K)

/-- The vertex of strand `p` at breakpoint `j`. -/
def vtx (p : Fin n) (j : Fin (K + 1)) : Fin 3 → ℝ := ![B.x j, (B.pos p j).1, (B.pos p j).2]

/-- Starts of the strand pieces. -/
def stripS (i : Fin n × Fin K) : Fin 3 → ℝ := B.vtx i.1 i.2.castSucc

/-- Ends of the strand pieces. -/
def stripT (i : Fin n × Fin K) : Fin 3 → ℝ := B.vtx i.1 i.2.succ

lemma strip_lerp (i : Fin n × Fin K) (u : ℝ) : (1 - u) • B.stripS i + u • B.stripT i =
    ![B.xlerp i.2 u, (B.lerpYZ i.1 i.2 u).1, (B.lerpYZ i.1 i.2 u).2] := by
  ext k; fin_cases k <;> simp [stripS, stripT, vtx, xlerp, lerpYZ]

lemma vtx_zero (p : Fin n) : B.vtx p 0 = arcPt (-lvl p) (0, 0) := by
  simp [vtx, B.x_zero, B.pos_zero, arcPt]

lemma vtx_last (p : Fin n) :
    B.vtx p (Fin.last K) = arcPt (-lvl (B.perm p)) (B.x (Fin.last K), 0) := by
  simp [vtx, B.pos_last, arcPt]

lemma strip_inj (hB : B.Distinct) (i j : Fin n × Fin K) (u u' : ℝ) (hu : u ∈ Ico (0 : ℝ) 1)
    (hu' : u' ∈ Ico (0 : ℝ) 1)
    (h : (1 - u) • B.stripS i + u • B.stripT i = (1 - u') • B.stripS j + u' • B.stripT j) :
    i = j ∧ u = u' := by
  rw [strip_lerp, strip_lerp] at h
  obtain ⟨h1, rfl⟩ := B.xlerp_injective hu hu' (congrFun h 0)
  obtain ⟨p, k⟩ := i
  obtain ⟨p', k'⟩ := j
  simp only at h1
  subst h1
  exact ⟨by rw [hB k u (Ico_subset_Icc_self hu) p p' (Prod.ext (congrFun h 1) (congrFun h 2))],
    rfl⟩

/-- A point of a strand piece lies in the strip, at height `0` on its left side. -/
lemma strip_region {H : ℝ} (hH : ∀ p j, (B.pos p j).2 < H) (i : Fin n × Fin K) {u : ℝ}
    (hu : u ∈ Ico (0 : ℝ) 1) :
    0 ≤ B.xlerp i.2 u ∧ B.xlerp i.2 u < B.x (Fin.last K) ∧ (B.lerpYZ i.1 i.2 u).1 ≤ -1 ∧
      (B.lerpYZ i.1 i.2 u).2 < H ∧ (B.xlerp i.2 u = 0 → (B.lerpYZ i.1 i.2 u).2 = 0) := by
  have hx := B.xlerp_mem i.2 hu
  refine ⟨(B.x_nonneg _).trans hx.1, hx.2.trans_le (B.x_le_last _),
    B.lerpYZ_fst_le _ _ (Ico_subset_Icc_self hu), ?_, fun h0 => ?_⟩
  · have h1 := hH i.1 i.2.castSucc
    have h2 := hH i.1 i.2.succ
    obtain ⟨hu0, hu1⟩ := hu
    simp only [lerpYZ]
    nlinarith
  · have hK : 0 < K := i.2.pos
    have h1 : B.xlerp i.2 u = B.xlerp ⟨0, hK⟩ 0 := by
      rw [h0, xlerp_zero, ← B.x_zero]; rfl
    obtain ⟨e1, rfl⟩ := B.xlerp_injective hu ⟨le_rfl, one_pos⟩ h1
    rw [e1, lerpYZ_zero]
    have : (⟨0, hK⟩ : Fin K).castSucc = 0 := rfl
    rw [this, B.pos_zero]

lemma stripT_or (i : Fin n × Fin K) :
    (∃ j, B.stripS j = B.stripT i) ∨ B.vtx i.1 (Fin.last K) = B.stripT i := by
  obtain ⟨p, k⟩ := i
  by_cases hk : k.val + 1 < K
  · exact Or.inl ⟨(p, ⟨k + 1, hk⟩), rfl⟩
  · right
    show _ = B.vtx p k.succ
    congr 1
    exact Fin.ext (by have := k.isLt; simp; omega)

lemma stripS_or (i : Fin n × Fin K) :
    (∃ j, B.stripT j = B.stripS i) ∨ B.vtx i.1 0 = B.stripS i := by
  obtain ⟨p, k⟩ := i
  by_cases hk : k.val = 0
  · right
    show _ = B.vtx p k.castSucc
    congr 1
    exact Fin.ext (by simp [hk])
  · refine Or.inl ⟨(p, ⟨k - 1, by have := k.isLt; omega⟩), ?_⟩
    show B.vtx p _ = B.vtx p _
    congr 1
    exact Fin.ext (by simp; omega)

variable {B}

/-- **Strands closed by arcs** from the right end to the left end of the strip. -/
theorem edgeSystem_arcs (hK : 0 < K) (hB : B.Distinct) {M : ℕ} (hM : 0 < M)
    {w : Fin n → ℕ → Fin 3 → ℝ}
    (hW : ∀ q q', ∀ j < M, ∀ j' < M, ∀ u ∈ Ico (0 : ℝ) 1, ∀ u' ∈ Ico (0 : ℝ) 1,
      (1 - u) • w q j + u • w q (j + 1) = (1 - u') • w q' j' + u' • w q' (j' + 1) →
        q = q' ∧ j = j' ∧ u = u')
    (hA : ∀ i, ∀ u ∈ Ico (0 : ℝ) 1, ∀ q, ∀ j < M, ∀ u' ∈ Ico (0 : ℝ) 1,
      (1 - u) • B.stripS i + u • B.stripT i ≠ (1 - u') • w q j + u' • w q (j + 1))
    (h0 : ∀ q, w q 0 = arcPt (-lvl q) (B.x (Fin.last K), 0))
    (h1 : ∀ q, w q M = arcPt (-lvl q) (0, 0)) :
    EdgeSystem ℝ (Sum.elim B.stripS fun i : Fin n × Fin M => w i.1 i.2)
      (Sum.elim B.stripT fun i : Fin n × Fin M => w i.1 (i.2 + 1)) := by
  refine edgeSystem_strandsArcs hM (B.strip_inj hB) hW hA (fun i => ?_) (fun i => ?_)
    (fun q => ?_) (fun q => ?_)
  · refine (B.stripT_or i).imp_right fun h => ⟨B.perm i.1, ?_⟩
    rw [h0, ← vtx_last, h]
  · refine (B.stripS_or i).imp_right fun h => ⟨i.1, ?_⟩
    rw [h1, ← vtx_zero, h]
  · refine ⟨(q, ⟨0, hK⟩), ?_⟩
    rw [h1, ← vtx_zero]; rfl
  · refine ⟨(B.perm.symm q, ⟨K - 1, by omega⟩), ?_⟩
    have := B.vtx_last (B.perm.symm q)
    rw [Equiv.apply_symm_apply] at this
    rw [h0, ← this]
    show B.vtx _ _ = B.vtx _ _
    congr 1
    exact Fin.ext (by simp; omega)

/-! ## Turning the closing arcs -/

/-- The vertices of the closing arc of level `a` at time `t` of the turn. -/
def rotV (m H t a : ℝ) : ℕ → Fin 3 → ℝ
  | 0 => ![m, -a, 0]
  | 1 => ![m + a, -a, 0]
  | 2 => ![m + a, a * (1 - 2 * t), 2 * a * H * t]
  | 3 => ![-a, a * (1 - 2 * t), 2 * a * H * t]
  | 4 => ![-a, -a, 0]
  | _ => ![0, -a, 0]

/-- The linear map `(x, y, z) ↦ (x, y + z / H)` sends the turned arc to the nested rectangle. -/
lemma rotV_flat {m H t a : ℝ} (hH : 0 < H) {j : ℕ} (hj : j < 5) (u : ℝ) :
    (((1 - u) • rotV m H t a j + u • rotV m H t a (j + 1)) 0,
      ((1 - u) • rotV m H t a j + u • rotV m H t a (j + 1)) 1 +
        ((1 - u) • rotV m H t a j + u • rotV m H t a (j + 1)) 2 / H) = closureRect m a j u := by
  have e : H * H⁻¹ = 1 := mul_inv_cancel₀ hH.ne'
  interval_cases j <;> simp only [rotV, closureRect] <;> ext <;> simp [div_eq_mul_inv] <;>
    first
    | ring1
    | linear_combination (u * (2 * a * t)) * e
    | linear_combination (2 * a * t) * e
    | linear_combination ((1 - u) * (2 * a * t)) * e

lemma edgeSystem_rot (hK : 0 < K) (hB : B.Distinct) {H : ℝ} (hH0 : 0 < H)
    (hH : ∀ p j, (B.pos p j).2 < H) (t : ℝ) :
    EdgeSystem ℝ (Sum.elim B.stripS
        fun i : Fin n × Fin 5 => rotV (B.x (Fin.last K)) H t (lvl i.1) i.2)
      (Sum.elim B.stripT
        fun i : Fin n × Fin 5 => rotV (B.x (Fin.last K)) H t (lvl i.1) (i.2 + 1)) := by
  have hm := B.x_nonneg (Fin.last K)
  have ha : ∀ q : Fin n, 0 < lvl q := fun q => by linarith [one_le_lvl q]
  refine edgeSystem_arcs (w := fun q j => rotV (B.x (Fin.last K)) H t (lvl q) j) hK hB
    (by norm_num) ?_ ?_ (fun q => rfl) (fun q => rfl)
  · intro q q' j hj j' hj' u hu u' hu' h
    have e := rotV_flat (m := B.x (Fin.last K)) (t := t) (a := lvl q) hH0 hj u
    (try simp only at h)
    rw [h, rotV_flat hH0 hj' u'] at e
    obtain ⟨h1, h2, h3⟩ := closureRect_injective hm (ha q') (ha q) hj' hj hu' hu e
    exact ⟨(lvl_injective h1).symm, h2.symm, h3.symm⟩
  · intro i u hu q j hj u' hu' h
    have e := rotV_flat (m := B.x (Fin.last K)) (t := t) (a := lvl q) hH0 hj u'
    rw [← h, strip_lerp] at e
    obtain ⟨r1, r2, r3, r4, -⟩ := B.strip_region hH i hu
    refine closureRect_not_strip hm (ha q) hj hu' ?_
    rw [← e]
    refine ⟨r1, r2, ?_⟩
    show (B.lerpYZ i.1 i.2 u).1 + (B.lerpYZ i.1 i.2 u).2 / H < 0
    have : (B.lerpYZ i.1 i.2 u).2 / H < 1 := (div_lt_one hH0).2 r4
    linarith

lemma pt_eq_rot (p : Fin n) (j : Fin 5) (H : ℝ) :
    B.pt p (K + j) 0 = rotV (B.x (Fin.last K)) H 0 (lvl (B.perm p)) j ∧
    B.pt p (K + j) 1 = rotV (B.x (Fin.last K)) H 0 (lvl (B.perm p)) (j + 1) := by
  rw [B.pt_arc p (by omega), B.pt_arc p (by omega), Nat.add_sub_cancel_left]
  constructor <;> fin_cases j <;> ext k <;> fin_cases k <;> simp [rotV, closureRect] <;> ring

/-- **The directed edges of the closure of a generic braid.** -/
theorem genClosure_dedges (hB : B.Distinct) (H : ℝ) : (B.genClosure hB).dedges =
    edgeSet (Sum.elim B.stripS
        fun i : Fin n × Fin 5 => rotV (B.x (Fin.last K)) H 0 (lvl i.1) i.2)
      (Sum.elim B.stripT
        fun i : Fin n × Fin 5 => rotV (B.x (Fin.last K)) H 0 (lvl i.1) (i.2 + 1)) := by
  -- first in terms of the pieces of the passes
  have h1 : (B.genClosure hB).dedges = {e | ∃ p, ∃ k < K + 5, e = (B.pt p k 0, B.pt p k 1)} := by
    have hseg : ∀ r (i : Fin ((B.comp B.perm r).n + 1)),
        ((B.comp B.perm r).v i, (B.comp B.perm r).v ((B.comp B.perm r).next i)) =
          (B.pt ((B.perm ^ (i.val / (K + 5))) r) (i.val % (K + 5)) 0,
            B.pt ((B.perm ^ (i.val / (K + 5))) r) (i.val % (K + 5)) 1) := fun r i => by
      rw [← comp_seg, ← comp_seg, Polygon.seg_zero, Polygon.seg_one]
    ext e
    constructor
    · rintro ⟨a, i, rfl⟩
      exact ⟨_, _, Nat.mod_lt _ (by omega), hseg (repOf B.perm a) i⟩
    · rintro ⟨p, k, hk, rfl⟩
      obtain ⟨a, m, hm, rfl⟩ := exists_rep B.perm p
      have hN := B.comp_N B.perm (repOf B.perm a)
      have hi : m * (K + 5) + k < (B.comp B.perm (repOf B.perm a)).n + 1 := by
        rw [hN]; nlinarith
      refine ⟨a, ⟨m * (K + 5) + k, hi⟩, ?_⟩
      refine Eq.trans ?_ (hseg (repOf B.perm a) ⟨m * (K + 5) + k, hi⟩).symm
      have e1 : (m * (K + 5) + k) / (K + 5) = m := by
        rw [Nat.mul_comm, Nat.mul_add_div (by omega), Nat.div_eq_of_lt hk, Nat.add_zero]
      have e2 : (m * (K + 5) + k) % (K + 5) = k := by
        rw [Nat.mul_comm, Nat.mul_add_mod, Nat.mod_eq_of_lt hk]
      simp only [e1, e2]
  have hs : ∀ (p : Fin n) (k : Fin K), (B.pt p k 0, B.pt p k 1) =
      (B.stripS (p, k), B.stripT (p, k)) := fun p k => by
    rw [B.pt_strip p k.isLt, B.pt_strip p k.isLt]
    simp [stripS, stripT, vtx]
  rw [h1]
  ext e
  constructor
  · rintro ⟨p, k, hk, rfl⟩
    by_cases hkK : k < K
    · exact ⟨Sum.inl (p, ⟨k, hkK⟩), (hs p ⟨k, hkK⟩).symm⟩
    · refine ⟨Sum.inr (B.perm p, ⟨k - K, by omega⟩), ?_⟩
      obtain ⟨e1, e2⟩ := pt_eq_rot (B := B) p ⟨k - K, by omega⟩ H
      rw [show K + (k - K) = k by omega] at e1 e2
      exact (Prod.ext e1 e2).symm
  · rintro ⟨⟨p, k⟩ | ⟨q, j⟩, rfl⟩
    · exact ⟨p, k, by omega, (hs p k).symm⟩
    · refine ⟨B.perm.symm q, K + j, by omega, ?_⟩
      obtain ⟨e1, e2⟩ := pt_eq_rot (B := B) (B.perm.symm q) j H
      rw [Equiv.apply_symm_apply] at e1 e2
      exact (Prod.ext e1 e2).symm

/-! ## The side closure -/

variable (B)

/-- Starts of the edges of the braid closed by the plane arcs `a q`. -/
def sideS (M : ℕ) (a : Fin n → ℕ → ℝ × ℝ) : (Fin n × Fin K) ⊕ (Fin n × Fin M) → Fin 3 → ℝ :=
  Sum.elim B.stripS (arcS (fun q => -lvl q) M a)

/-- Ends of the edges of the braid closed by the plane arcs `a q`. -/
def sideT (M : ℕ) (a : Fin n → ℕ → ℝ × ℝ) : (Fin n × Fin K) ⊕ (Fin n × Fin M) → Fin 3 → ℝ :=
  Sum.elim B.stripT (arcT (fun q => -lvl q) M a)

variable {B}

/-- **The side closure is an edge system.** -/
theorem edgeSystem_side (hK : 0 < K) (hB : B.Distinct) {H : ℝ} (hH : ∀ p j, (B.pos p j).2 < H)
    {M : ℕ} (hM : 0 < M) {a : Fin n → ℕ → ℝ × ℝ} (hP : ∀ q, PathInj M (a q))
    (hA : ∀ q, ∀ j < M, ∀ u ∈ Ico (0 : ℝ) 1, ∀ x z, 0 ≤ x → x < B.x (Fin.last K) → z < H →
      (x = 0 → z = 0) → (1 - u) • a q j + u • a q (j + 1) ≠ (x, z))
    (h0 : ∀ q, a q 0 = (B.x (Fin.last K), 0)) (h1 : ∀ q, a q M = (0, 0)) :
    EdgeSystem ℝ (B.sideS M a) (B.sideT M a) := by
  refine edgeSystem_arcs (w := fun q j => arcPt (-lvl q) (a q j)) hK hB hM ?_ ?_
    (fun q => congrArg (arcPt _) (h0 q))
    (fun q => congrArg (arcPt _) (h1 q))
  · intro q q' j hj j' hj' u hu u' hu' h
    rw [arcPt_lerp, arcPt_lerp] at h
    have hq : q = q' := lvl_injective (neg_injective (congrFun h 1))
    subst hq
    exact ⟨rfl, hP q j hj j' hj' u hu u' hu' (Prod.ext (congrFun h 0) (congrFun h 2))⟩
  · intro i u hu q j hj u' hu' h
    rw [arcPt_lerp, strip_lerp] at h
    obtain ⟨r1, r2, -, r4, r5⟩ := B.strip_region hH i hu
    exact hA q j hj u' hu' _ _ r1 r2 r4 r5
      (Prod.ext (congrFun h 0).symm (congrFun h 2).symm)

lemma edgeSystem_side₅ (hK : 0 < K) (hB : B.Distinct) {H : ℝ} (hH : ∀ p j, (B.pos p j).2 < H)
    {T δ α δ' α' : Fin n → ℝ} (hT : ∀ q, H ≤ T q)
    (h : ∀ q, ArcOK 0 (B.x (Fin.last K)) (T q) (δ q) (α q) (δ' q) (α' q)) :
    EdgeSystem ℝ
      (B.sideS 5 fun q => arc₅ 0 (B.x (Fin.last K)) (T q) (δ q) (α q) (δ' q) (α' q))
      (B.sideT 5 fun q => arc₅ 0 (B.x (Fin.last K)) (T q) (δ q) (α q) (δ' q) (α' q)) :=
  edgeSystem_side hK hB hH (by norm_num) (fun q => arc₅_pathInj (h q))
    (fun q _ hj _ hu _ _ hx hx' hz h0 => arc₅_avoid (h q) hj hu hx hx' (hz.trans_le (hT q)) h0)
    (fun _ => rfl) (fun _ => rfl)

lemma x_last_pos (hK : 0 < K) : 0 < B.x (Fin.last K) := by
  rw [← B.x_zero]
  exact B.x_strictMono (Fin.lt_def.2 (by simpa using hK))

lemma edgeSystem_side₃ (hK : 0 < K) (hB : B.Distinct) {H : ℝ} (hH0 : 0 < H)
    (hH : ∀ p j, (B.pos p j).2 < H) :
    EdgeSystem ℝ (B.sideS 3 fun _ => arc₃ 0 (B.x (Fin.last K)) H)
      (B.sideT 3 fun _ => arc₃ 0 (B.x (Fin.last K)) H) :=
  edgeSystem_side hK hB hH (by norm_num) (fun _ => arc₃_pathInj (x_last_pos hK) hH0)
    (fun _ _ hj _ hu _ _ hx hx' hz h0 => arc₃_avoid (x_last_pos hK) hH0 hj hu hx hx' hz h0)
    (fun _ => rfl) (fun _ => rfl)

lemma rotV_one (m H a : ℝ) (j : ℕ) :
    rotV m H 1 a j = arcPt (-a) (arc₅ 0 m (2 * a * H) a 0 a 0 j) := by
  rcases j with _ | _ | _ | _ | _ | j <;> ext k <;> fin_cases k <;> simp [rotV, arcPt, arc₅] <;>
    ring

/-- **The closure of a braid is Δ-equivalent to its side closure**, with a corner in the middle
of each vertical side. -/
theorem deltaEquiv_side₅ (hK : 0 < K) (hB : B.Distinct) {H : ℝ} (hH0 : 0 < H)
    (hH : ∀ p j, (B.pos p j).2 < H) {L : PolygonalLink ℝ (Fin 3 → ℝ)}
    (hL : L.dedges = edgeSet
      (B.sideS 5 fun _ => arc₅ 0 (B.x (Fin.last K)) H 0 (H / 2) 0 (H / 2))
      (B.sideT 5 fun _ => arc₅ 0 (B.x (Fin.last K)) H 0 (H / 2) 0 (H / 2))) :
    DeltaEquiv (B.genClosure hB) L := by
  set m := B.x (Fin.last K)
  have hm : 0 < m := x_last_pos hK
  -- the turn
  obtain ⟨L₁, h1⟩ := (edgeSystem_rot hK hB hH0 hH 1).exists_link
  have d1 : DeltaEquiv (B.genClosure hB) L₁ := by
    refine EdgeSystem.deltaEquiv_of_family
      (fun t => Sum.elim B.stripS fun i : Fin n × Fin 5 => rotV m H t.1 (lvl i.1) i.2)
      (fun t => Sum.elim B.stripT fun i : Fin n × Fin 5 => rotV m H t.1 (lvl i.1) (i.2 + 1))
      ?_ ?_ (fun t => edgeSystem_rot hK hB hH0 hH t.1) (genClosure_dedges hB H) h1
    all_goals
      rintro (i | ⟨q, j⟩)
      · exact continuous_const
      · refine continuous_pi fun k => ?_
        fin_cases j <;> fin_cases k <;> simp [rotV] <;> fun_prop
  -- in each plane: push the corners in and the top down to `H`
  set T : unitInterval → Fin n → ℝ := fun t q => (1 - t.1) * (2 * lvl q * H) + t.1 * H
  have ok : ∀ t q, ArcOK 0 m (T t q) ((1 - t.1) * lvl q) (t.1 * (H / 2)) ((1 - t.1) * lvl q)
      (t.1 * (H / 2)) ∧ H ≤ T t q := by
    rintro ⟨t, ht0, ht1⟩ q
    have hq := one_le_lvl q
    have h2 : 2 * H ≤ 2 * lvl q * H := by nlinarith
    have hT : H ≤ T ⟨t, ht0, ht1⟩ q := by
      show H ≤ (1 - t) * (2 * lvl q * H) + t * H
      nlinarith [mul_le_mul_of_nonneg_left h2 (sub_nonneg.2 ht1)]
    have hαT : t * (H / 2) < T ⟨t, ht0, ht1⟩ q := lt_of_lt_of_le (by nlinarith) hT
    have hpos : 0 < (1 - t) * lvl q ∨ 0 < t * (H / 2) := by
      rcases ht1.lt_or_eq with h | rfl
      · exact Or.inl (mul_pos (by linarith) (by linarith))
      · right; positivity
    have h3 : 0 ≤ (1 - t) * lvl q := mul_nonneg (by linarith) (by linarith)
    have h4 : 0 ≤ t * (H / 2) := by positivity
    exact ⟨⟨hm, h3, h4, hαT, hpos, h3, h4, hαT, hpos⟩, hT⟩
  refine Relation.EqvGen.trans _ _ _ d1 (EdgeSystem.deltaEquiv_of_family
    (fun t => B.sideS 5 fun q => arc₅ 0 m (T t q) ((1 - t.1) * lvl q) (t.1 * (H / 2))
      ((1 - t.1) * lvl q) (t.1 * (H / 2)))
    (fun t => B.sideT 5 fun q => arc₅ 0 m (T t q) ((1 - t.1) * lvl q) (t.1 * (H / 2))
      ((1 - t.1) * lvl q) (t.1 * (H / 2)))
    ?_ ?_ (fun t => edgeSystem_side₅ hK hB hH (fun q => (ok t q).2) fun q => (ok t q).1) ?_ ?_)
  · rintro (i | ⟨q, j⟩)
    · exact continuous_const
    · refine continuous_pi fun k => ?_
      fin_cases j <;> fin_cases k <;> simp [sideS, arcS, arcPt, arc₅, T] <;> fun_prop
  · rintro (i | ⟨q, j⟩)
    · exact continuous_const
    · refine continuous_pi fun k => ?_
      fin_cases j <;> fin_cases k <;> simp [sideT, arcT, arcPt, arc₅, T] <;> fun_prop
  · rw [h1]
    congr 1 <;> funext i <;> rcases i with i | ⟨q, j⟩
    · rfl
    · simp only [Sum.elim_inr, sideS, arcS, rotV_one]; congr 2 <;> simp [T]
    · rfl
    · simp only [Sum.elim_inr, sideT, arcT, rotV_one]; congr 2 <;> simp [T]
  · rw [hL]
    simp [T]

/-- **The closure of a braid is Δ-equivalent to its side closure.** -/
theorem deltaEquiv_side₃ (hK : 0 < K) (hB : B.Distinct) {H : ℝ} (hH0 : 0 < H)
    (hH : ∀ p j, (B.pos p j).2 < H) {L : PolygonalLink ℝ (Fin 3 → ℝ)}
    (hL : L.dedges = edgeSet (B.sideS 3 fun _ => arc₃ 0 (B.x (Fin.last K)) H)
      (B.sideT 3 fun _ => arc₃ 0 (B.x (Fin.last K)) H)) :
    DeltaEquiv (B.genClosure hB) L := by
  have hm : 0 < B.x (Fin.last K) := x_last_pos hK
  have ok : ArcOK 0 (B.x (Fin.last K)) H 0 (H / 2) 0 (H / 2) := by
    constructor <;> first | exact hm | exact le_rfl | (right; linarith) | linarith
  obtain ⟨L', hL'⟩ := (edgeSystem_side₅ hK hB hH (T := fun _ => H) (δ := fun _ => 0)
    (α := fun _ => H / 2) (δ' := fun _ => 0) (α' := fun _ => H / 2) (fun _ => le_rfl)
    fun _ => ok).exists_link
  exact Relation.EqvGen.trans _ _ _ (deltaEquiv_side₅ hK hB hH0 hH hL')
    (Relation.EqvGen.symm _ _ (deltaEquiv_arc₃_arc₅ hH0 (edgeSystem_side₃ hK hB hH0 hH) hL hL'))

end GenBraid

end QOU.MathlibExt.PL

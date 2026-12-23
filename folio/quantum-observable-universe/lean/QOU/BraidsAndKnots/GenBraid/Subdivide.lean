/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.Linear
import BraidKnotOctonion.Topology.PL.GenBraid.Refine

set_option autoImplicit false

/-!
# Adding a breakpoint does not change the closure

Insert a breakpoint into piece `j` of a generic braid `B`, at `x = (1 - a) x_j + a x_{j+1}`,
with every strand at `(1 - c) P_j + c P_{j+1}` there (`insertAt B j a c`).

* For `c = a` every strand runs straight through the new breakpoint, so each component of the
  closure only gains vertices on its edges: it is a **refinement**, and refinements are reached
  by Δ-moves (`PolygonalLink.deltaEquiv_of_refines`, in
  `BraidKnotOctonion.Topology.PL.GenBraid.Refine`). This is `deltaEquiv_insertAt_self`.
* For any `c ∈ [0, 1]` the two new pieces run along the old piece `[P_j, P_{j+1}]` of each strand
  in the `(y, z)`-picture, at the same parameters for all strands, so the strands still never
  meet; moving `c` to `a` is a straight-line isotopy (`deltaEquiv_insertAt`).

With `c = 0` or `c = 1` the new breakpoint **repeats** breakpoint `j` or `j + 1`. Since the
breakpoints themselves do not matter (`deltaEquiv_of_pos_eq`), a braid whose positions repeat a
breakpoint `r` times has the closure of the braid without the repeats (`deltaEquiv_stutter`).
This is the reusable piece that changes the number of pieces of a braid.

## What is a DEFINITION here

* `GenBraid.insertAt B j a c` — the braid with a breakpoint inserted into piece `j`.
* `GenBraid.stutIdx b r i` — the breakpoint index map that repeats breakpoint `b` `r` times.

## What is a THEOREM here

* `GenBraid.deltaEquiv_insertAt_self` — **a breakpoint through which every strand runs straight
  can be added.**
* `GenBraid.deltaEquiv_insertAt` — any convex breakpoint can be added.
* `GenBraid.deltaEquiv_dup` — a breakpoint can be repeated.
* `GenBraid.deltaEquiv_stutter` — **a braid whose positions repeat breakpoint `b` `r` times has
  the closure of the braid without the repeats.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (lvl)


namespace GenBraid

variable {n K : ℕ}

/-! ## Inserting a breakpoint -/

/-- Insert `new` after entry `j` of `f`. -/
def ins {α : Type*} (j : Fin K) (f : Fin (K + 1) → α) (new : α) (i : Fin (K + 2)) : α :=
  if h : i.val ≤ j.val then f ⟨i.val, by have := j.isLt; omega⟩
  else if i.val = j.val + 1 then new
  else f ⟨i.val - 1, by have := i.isLt; omega⟩

lemma ins_le {α : Type*} {j : Fin K} (f : Fin (K + 1) → α) (new : α) {i : Fin (K + 2)}
    (h : i.val ≤ j.val) : ins j f new i = f ⟨i.val, by have := j.isLt; omega⟩ := by
  simp [ins, h]

lemma ins_eq {α : Type*} {j : Fin K} (f : Fin (K + 1) → α) (new : α) {i : Fin (K + 2)}
    (h : i.val = j.val + 1) : ins j f new i = new := by
  simp [ins, h]

lemma ins_gt {α : Type*} {j : Fin K} (f : Fin (K + 1) → α) (new : α) {i : Fin (K + 2)}
    (h : j.val + 2 ≤ i.val) : ins j f new i = f ⟨i.val - 1, by have := i.isLt; omega⟩ := by
  simp [ins, show ¬ i.val ≤ j by omega, show i.val ≠ j + 1 by omega]

/-- **Insert a breakpoint into piece `j`**, at `x = (1 - a) x_j + a x_{j+1}`, with every strand
at `(1 - c) P_j + c P_{j+1}` there. -/
noncomputable def insertAt (B : GenBraid n K) (j : Fin K) (a : ℝ) (ha : a ∈ Ioo (0 : ℝ) 1)
    (c : ℝ) (hc : c ∈ Icc (0 : ℝ) 1) : GenBraid n (K + 1) where
  x := ins j B.x ((1 - a) * B.x j.castSucc + a * B.x j.succ)
  x_strictMono := by
    refine Fin.strictMono_iff_lt_succ.2 fun i => ?_
    have hd := B.x_lt_succ j
    obtain ⟨ha0, ha1⟩ := ha
    have c1 : (Fin.castSucc i).val = i.val := rfl
    have c2 : (Fin.succ i).val = i.val + 1 := rfl
    rcases lt_trichotomy i.val j.val with h | h | h
    · rw [ins_le _ _ (by omega), ins_le _ _ (by omega)]
      exact B.x_strictMono (Fin.mk_lt_mk.2 (by omega))
    · rw [ins_le _ _ (by omega), ins_eq _ _ (by omega)]
      have e : (⟨(Fin.castSucc i).val, by omega⟩ : Fin (K + 1)) = j.castSucc :=
        Fin.ext (by simp [h])
      rw [e]; nlinarith
    · by_cases h2 : i.val = j.val + 1
      · rw [ins_eq _ _ (by omega), ins_gt _ _ (by omega)]
        have e : (⟨(Fin.succ i).val - 1, by omega⟩ : Fin (K + 1)) = j.succ :=
          Fin.ext (by simp [h2])
        rw [e]; nlinarith
      · rw [ins_gt _ _ (by omega), ins_gt _ _ (by omega)]
        exact B.x_strictMono (Fin.mk_lt_mk.2 (by omega))
  x_zero := by rw [ins_le _ _ (by simp)]; exact B.x_zero
  pos p := ins j (B.pos p) ((1 - c) • B.pos p j.castSucc + c • B.pos p j.succ)
  perm := B.perm
  pos_zero p := by rw [ins_le _ _ (by simp)]; exact B.pos_zero p
  pos_last p := by
    rw [ins_gt _ _ (by simp; omega)]
    have e : (⟨(Fin.last (K + 1)).val - 1, by simp⟩ : Fin (K + 1)) = Fin.last K := Fin.ext (by simp)
    rw [e]; exact B.pos_last p
  pos_fst_le p i := by
    unfold ins
    split_ifs
    · exact B.pos_fst_le p _
    · have h1 := B.pos_fst_le p j.castSucc
      have h2 := B.pos_fst_le p j.succ
      obtain ⟨hc0, hc1⟩ := hc
      simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul]
      nlinarith
    · exact B.pos_fst_le p _

section insert

variable (B : GenBraid n K) (j : Fin K) (a : ℝ) (ha : a ∈ Ioo (0 : ℝ) 1) (c : ℝ)
  (hc : c ∈ Icc (0 : ℝ) 1)

lemma insertAt_x_last : (B.insertAt j a ha c hc).x (Fin.last (K + 1)) = B.x (Fin.last K) := by
  show ins _ _ _ _ = _
  rw [ins_gt _ _ (by simp; omega)]
  congr 1

lemma pt_insertAt_le (p : Fin n) {k : ℕ} (hk : k ≤ j.val) :
    (B.insertAt j a ha c hc).pt p k 0 = B.pt p k 0 := by
  have hk1 : k < K + 1 := by omega
  have hk2 : k < K := by omega
  rw [pt_strip _ p hk1, pt_strip _ p hk2, xlerp_zero, xlerp_zero, lerpYZ_zero, lerpYZ_zero]
  simp only [insertAt]
  rw [ins_le _ _ (by simp; omega), ins_le _ _ (by simp; omega)]
  rfl

lemma pt_insertAt_new (p : Fin n) :
    (B.insertAt j a ha c hc).pt p (j.val + 1) 0 =
      ![(1 - a) * B.x j.castSucc + a * B.x j.succ,
        ((1 - c) • B.pos p j.castSucc + c • B.pos p j.succ).1,
        ((1 - c) • B.pos p j.castSucc + c • B.pos p j.succ).2] := by
  have hk1 : j.val + 1 < K + 1 := by omega
  rw [pt_strip _ p hk1, xlerp_zero, lerpYZ_zero]
  simp only [insertAt]
  rw [ins_eq _ _ (by simp), ins_eq _ _ (by simp)]

lemma pt_insertAt_gt (p : Fin n) {k : ℕ} (hk : j.val + 2 ≤ k) :
    (B.insertAt j a ha c hc).pt p k 0 = B.pt p (k - 1) 0 := by
  by_cases hk1 : k < K + 1
  · have hk2 : k - 1 < K := by omega
    rw [pt_strip _ p hk1, pt_strip _ p hk2, xlerp_zero, xlerp_zero, lerpYZ_zero, lerpYZ_zero]
    simp only [insertAt]
    rw [ins_gt _ _ (by simp; omega), ins_gt _ _ (by simp; omega)]
    rfl
  · have hk2 : ¬ k - 1 < K := by omega
    rw [pt_arc _ p hk1, pt_arc _ p hk2, insertAt_x_last]
    have e : k - (K + 1) = k - 1 - K := by omega
    rw [e]; rfl

end insert

/-- **A breakpoint through which every strand runs straight can be added.** -/
theorem deltaEquiv_insertAt_self (B : GenBraid n K) (j : Fin K) (a : ℝ) (ha : a ∈ Ioo (0 : ℝ) 1)
    (hB : B.Distinct) (hB' : (B.insertAt j a ha a (Ioo_subset_Icc_self ha)).Distinct) :
    DeltaEquiv (B.genClosure hB) ((B.insertAt j a ha a (Ioo_subset_Icc_self ha)).genClosure hB') := by
  set B' := B.insertAt j a ha a (Ioo_subset_Icc_self ha) with hB'def
  have hperm : B'.perm = B.perm := rfl
  set σ := B.perm
  refine PolygonalLink.deltaEquiv_of_refines _ _ rfl
    (fun i => List.ofFn (B.verts σ (repOf σ i))) (fun i => List.ofFn (B'.verts σ (repOf σ i)))
    (fun i => by simp only [List.length_ofFn]; omega)
    (fun i => by simp only [List.length_ofFn]; omega)
    (fun i => (Polygon.ofList_ofFn _).symm) (fun i => (Polygon.ofList_ofFn _).symm)
    (fun i => ?_)
  set r := repOf σ i
  set d := period σ r
  have hM : j.val + 1 < K + 5 := by omega
  refine refines_insertEach d (K + 5) j.val hM (B.compVerts σ r) (B'.compVerts σ r)
    (fun t => B'.pt ((σ ^ t) r) (j.val + 1) 0) (fun t _ => ?_) (fun t _ k hk => ?_)
    (fun t _ => ?_) (fun t _ k hk hk' => ?_) (vertN_add σ r) ?_
  · -- the new vertex is on the open edge
    obtain ⟨e1, e2⟩ := divmod_mk (t := t) (show j.val < K + 5 by omega)
    obtain ⟨e3, e4⟩ := divmod_mk (t := t) (show j.val + 1 < K + 5 by omega)
    simp only [compVerts, e1, e2, add_assoc, e3, e4]
    have hj : j.val < K := j.isLt
    rw [← B.pt_one_succ _ (show j.val + 1 < K + 5 by omega), B.pt_strip _ hj, B.pt_strip _ hj,
      xlerp_zero, lerpYZ_zero, xlerp_one, lerpYZ_one, pt_insertAt_new]
    refine ⟨1 - a, a, by linarith [ha.2], ha.1, by ring, ?_⟩
    ext m; fin_cases m <;> simp
  · obtain ⟨e1, e2⟩ := divmod_mk (t := t) (show k < K + 6 by omega)
    obtain ⟨e3, e4⟩ := divmod_mk (t := t) (show k < K + 5 by omega)
    simp only [compVerts, e1, e2, e3, e4]
    exact B.pt_insertAt_le j a ha a _ _ hk
  · obtain ⟨e1, e2⟩ := divmod_mk (t := t) (show j.val + 1 < K + 6 by omega)
    simp only [compVerts, e1, e2]
  · obtain ⟨e1, e2⟩ := divmod_mk (t := t) (show k < K + 6 by omega)
    obtain ⟨e3, e4⟩ := divmod_mk (t := t) (show k - 1 < K + 5 by omega)
    simp only [compVerts, e1, e2, e3, e4]
    exact B.pt_insertAt_gt j a ha a _ _ hk
  · show vertN (K + 1) σ r + 3 = d * (K + 5 + 1)
    exact vertN_add σ r

/-- The new strand positions stay on the old pieces, at the same parameters for all strands, so
**inserting a breakpoint keeps the strands apart.** -/
theorem insertAt_distinct (B : GenBraid n K) (j : Fin K) (a : ℝ) (ha : a ∈ Ioo (0 : ℝ) 1)
    (c : ℝ) (hc : c ∈ Icc (0 : ℝ) 1) (hB : B.Distinct) : (B.insertAt j a ha c hc).Distinct := by
  rw [distinct_iff] at hB ⊢
  intro k u hu p p' h
  simp only [insertAt] at h
  obtain ⟨hu0, hu1⟩ := hu
  obtain ⟨hc0, hc1⟩ := hc
  have c1 : (Fin.castSucc k).val = k.val := rfl
  have c2 : (Fin.succ k).val = k.val + 1 := rfl
  set N : Fin n → ℝ × ℝ := fun q => (1 - c) • B.pos q j.castSucc + c • B.pos q j.succ
  rcases lt_trichotomy k.val j.val with hk | hk | hk
  · have e1 : ∀ q, ins j (B.pos q) (N q) k.castSucc = B.pos q (⟨k.val, by omega⟩ : Fin K).castSucc :=
      fun q => ins_le _ _ (by omega)
    have e2 : ∀ q, ins j (B.pos q) (N q) k.succ = B.pos q (⟨k.val, by omega⟩ : Fin K).succ :=
      fun q => by rw [ins_le _ _ (by omega)]; rfl
    rw [e1, e1, e2, e2] at h
    exact hB _ u ⟨hu0, hu1⟩ p p' h
  · have e1 : ∀ q, ins j (B.pos q) (N q) k.castSucc = B.pos q j.castSucc :=
      fun q => by rw [ins_le _ _ (by omega)]; congr 1; ext; simp [hk]
    have e2 : ∀ q, ins j (B.pos q) (N q) k.succ = N q := fun q => ins_eq _ _ (by omega)
    rw [e1, e1, e2, e2] at h
    have e3 : ∀ q, (1 - u) • B.pos q j.castSucc + u • N q =
        (1 - c * u) • B.pos q j.castSucc + (c * u) • B.pos q j.succ := fun q => by
      simp only [N]; module
    rw [e3, e3] at h
    exact hB j (c * u) ⟨by positivity, by nlinarith⟩ p p' h
  · by_cases hk2 : k.val = j.val + 1
    · have e1 : ∀ q, ins j (B.pos q) (N q) k.castSucc = N q := fun q => ins_eq _ _ (by omega)
      have e2 : ∀ q, ins j (B.pos q) (N q) k.succ = B.pos q j.succ :=
        fun q => by rw [ins_gt _ _ (by omega)]; congr 1; ext; simp [hk2]
      rw [e1, e1, e2, e2] at h
      have e3 : ∀ q, (1 - u) • N q + u • B.pos q j.succ =
          (1 - (c + (1 - c) * u)) • B.pos q j.castSucc + (c + (1 - c) * u) • B.pos q j.succ :=
        fun q => by simp only [N]; module
      rw [e3, e3] at h
      exact hB j _ ⟨by nlinarith, by nlinarith⟩ p p' h
    · have e1 : ∀ q, ins j (B.pos q) (N q) k.castSucc =
          B.pos q (⟨k.val - 1, by omega⟩ : Fin K).castSucc :=
        fun q => by rw [ins_gt _ _ (by omega)]; rfl
      have e2 : ∀ q, ins j (B.pos q) (N q) k.succ = B.pos q (⟨k.val - 1, by omega⟩ : Fin K).succ :=
        fun q => by rw [ins_gt _ _ (by omega)]; congr 1; ext; simp; omega
      rw [e1, e1, e2, e2] at h
      exact hB _ u ⟨hu0, hu1⟩ p p' h

/-- **Any convex breakpoint can be added**: `insertAt B j a c` has the closure of `B` for every
`c ∈ [0, 1]`, by the straight-line isotopy from `c = a`. -/
theorem deltaEquiv_insertAt (B : GenBraid n K) (j : Fin K) (a : ℝ) (ha : a ∈ Ioo (0 : ℝ) 1)
    (c : ℝ) (hc : c ∈ Icc (0 : ℝ) 1) (hB : B.Distinct)
    (hB' : (B.insertAt j a ha c hc).Distinct) :
    DeltaEquiv (B.genClosure hB) ((B.insertAt j a ha c hc).genClosure hB') := by
  have ha' := Ioo_subset_Icc_self ha
  refine Relation.EqvGen.trans _ _ _ (deltaEquiv_insertAt_self B j a ha hB
    (insertAt_distinct B j a ha a ha' hB)) ?_
  refine deltaEquiv_of_linear (B.insertAt j a ha a ha') (B.insertAt j a ha c hc) rfl
    (fun s hs => ?_) _ _
  have hcs : (1 - s) * a + s * c ∈ Icc (0 : ℝ) 1 := by
    obtain ⟨hs0, hs1⟩ := hs; obtain ⟨hc0, hc1⟩ := hc; obtain ⟨ha0, ha1⟩ := ha'
    constructor <;> nlinarith
  have e : (fun p i => (1 - s) • (B.insertAt j a ha a ha').pos p i +
      s • (B.insertAt j a ha c hc).pos p i) = (B.insertAt j a ha _ hcs).pos := by
    funext p i
    simp only [insertAt, ins]
    split_ifs
    · rw [← add_smul]; simp
    · module
    · rw [← add_smul]; simp
  rw [e, ← distinct_iff]
  exact insertAt_distinct B j a ha _ hcs hB

/-! ## Repeating a breakpoint -/

/-- The breakpoint index map that repeats breakpoint `b` `r` times. -/
def stutIdx (b : ℕ) (hb : b ≤ K) (r : ℕ) (i : Fin (K + r + 1)) : Fin (K + 1) :=
  ⟨if i.val ≤ b then i.val else if i.val ≤ b + r then b else i.val - r, by
    have := i.isLt; split_ifs <;> omega⟩

lemma stutIdx_val (b : ℕ) (hb : b ≤ K) (r : ℕ) (i : Fin (K + r + 1)) :
    (stutIdx b hb r i).val = if i.val ≤ b then i.val else if i.val ≤ b + r then b else i.val - r :=
  rfl

/-- **A braid whose positions repeat a breakpoint keeps its strands apart.** -/
theorem distinctPos_stutter (B : GenBraid n K) (hB : B.Distinct) (hK : 0 < K) (b : ℕ)
    (hb : b ≤ K) (r : ℕ) : DistinctPos fun p (i : Fin (K + r + 1)) => B.pos p (stutIdx b hb r i) := by
  rw [distinct_iff] at hB
  intro k u hu p p' h
  have c1 : (Fin.castSucc k).val = k.val := rfl
  have c2 : (Fin.succ k).val = k.val + 1 := rfl
  by_cases h1 : k.val + 1 ≤ b
  · have e1 : stutIdx b hb r k.castSucc = (⟨k.val, by omega⟩ : Fin K).castSucc :=
      Fin.ext (by rw [stutIdx_val]; simp only [Fin.coe_castSucc]; split_ifs <;> omega)
    have e2 : stutIdx b hb r k.succ = (⟨k.val, by omega⟩ : Fin K).succ :=
      Fin.ext (by rw [stutIdx_val]; simp only [Fin.val_succ]; split_ifs <;> omega)
    simp only [e1, e2] at h
    exact hB _ u hu p p' h
  · by_cases h2 : k.val < b + r
    · -- a repeated (constant) piece: both ends at breakpoint `b`
      have e1 : stutIdx b hb r k.castSucc = ⟨b, by omega⟩ :=
        Fin.ext (by rw [stutIdx_val]; simp only [Fin.coe_castSucc]; split_ifs <;> omega)
      have e2 : stutIdx b hb r k.succ = ⟨b, by omega⟩ :=
        Fin.ext (by rw [stutIdx_val]; simp only [Fin.val_succ]; split_ifs <;> omega)
      simp only [e1, e2, ← add_smul, sub_add_cancel, one_smul] at h
      by_cases hbK : b < K
      · have := hB ⟨b, hbK⟩ 0 ⟨le_rfl, zero_le_one⟩ p p'
        simp only [sub_zero, one_smul, zero_smul, add_zero] at this
        exact this h
      · have := hB ⟨K - 1, by omega⟩ 1 ⟨zero_le_one, le_rfl⟩ p p'
        simp only [sub_self, zero_smul, one_smul, zero_add] at this
        have e : (⟨K - 1, by omega⟩ : Fin K).succ = ⟨b, by omega⟩ := Fin.ext (by simp; omega)
        rw [e] at this
        exact this h
    · have e1 : stutIdx b hb r k.castSucc = (⟨k.val - r, by omega⟩ : Fin K).castSucc :=
        Fin.ext (by rw [stutIdx_val]; simp only [Fin.coe_castSucc]; split_ifs <;> omega)
      have e2 : stutIdx b hb r k.succ = (⟨k.val - r, by omega⟩ : Fin K).succ :=
        Fin.ext (by rw [stutIdx_val]; simp only [Fin.val_succ]; split_ifs <;> omega)
      simp only [e1, e2] at h
      exact hB _ u hu p p' h

/-- The braid with the positions of `B` repeated at breakpoint `b`, `r` times. -/
noncomputable def stutter (B : GenBraid n K) (b : ℕ) (hb : b ≤ K) (r : ℕ) : GenBraid n (K + r) :=
  mkStd (fun p i => B.pos p (stutIdx b hb r i)) B.perm
    (fun p => by
      have : stutIdx b hb r 0 = 0 := Fin.ext (by rw [stutIdx_val]; simp)
      show B.pos p (stutIdx b hb r 0) = _
      rw [this, B.pos_zero])
    (fun p => by
      have : stutIdx b hb r (Fin.last (K + r)) = Fin.last K :=
        Fin.ext (by rw [stutIdx_val]; simp; split_ifs <;> omega)
      show B.pos p (stutIdx b hb r (Fin.last (K + r))) = _
      rw [this, B.pos_last])
    (fun p i => B.pos_fst_le p _)

/-- **A breakpoint can be repeated.** -/
theorem deltaEquiv_dup (B : GenBraid n K) (hB : B.Distinct) (hK : 0 < K) (b : ℕ) (hb : b ≤ K)
    (B' : GenBraid n (K + 1)) (hB' : B'.Distinct)
    (hpos : ∀ p i, B'.pos p i = B.pos p (stutIdx b hb 1 i)) (hperm : B'.perm = B.perm) :
    DeltaEquiv (B.genClosure hB) (B'.genClosure hB') := by
  have ha : (1 / 2 : ℝ) ∈ Ioo (0 : ℝ) 1 := ⟨by norm_num, by norm_num⟩
  by_cases hbK : b < K
  · set I := B.insertAt ⟨b, hbK⟩ (1 / 2) ha 0 ⟨le_rfl, zero_le_one⟩
    have hI := insertAt_distinct B ⟨b, hbK⟩ (1 / 2) ha 0 ⟨le_rfl, zero_le_one⟩ hB
    refine Relation.EqvGen.trans _ _ _ (deltaEquiv_insertAt B _ _ ha _ _ hB hI)
      (deltaEquiv_of_pos_eq _ _ ?_ hperm _ _)
    funext p i
    rw [hpos]
    simp only [I, insertAt, ins]
    split_ifs with h1 h2
    · congr 1; ext; rw [stutIdx_val]; split_ifs <;> simp <;> omega
    · simp only [sub_zero, one_smul, zero_smul, add_zero]
      congr 1; ext; rw [stutIdx_val]; split_ifs <;> simp <;> omega
    · congr 1; ext; rw [stutIdx_val]; split_ifs <;> simp <;> omega
  · set I := B.insertAt ⟨K - 1, by omega⟩ (1 / 2) ha 1 ⟨zero_le_one, le_rfl⟩
    have hI := insertAt_distinct B ⟨K - 1, by omega⟩ (1 / 2) ha 1 ⟨zero_le_one, le_rfl⟩ hB
    refine Relation.EqvGen.trans _ _ _ (deltaEquiv_insertAt B _ _ ha _ _ hB hI)
      (deltaEquiv_of_pos_eq _ _ ?_ hperm _ _)
    funext p i
    rw [hpos]
    simp only [I, insertAt, ins]
    split_ifs with h1 h2
    · congr 1; ext; rw [stutIdx_val]; split_ifs <;> simp <;> omega
    · simp only [sub_self, one_smul, zero_smul, zero_add]
      congr 1; ext; rw [stutIdx_val]; split_ifs <;> simp <;> omega
    · congr 1; ext; rw [stutIdx_val]; split_ifs <;> simp <;> omega

/-- **A braid whose positions repeat breakpoint `b` `r` times has the closure of the braid without
the repeats.** The breakpoints of `B'` are arbitrary. -/
theorem deltaEquiv_stutter (B : GenBraid n K) (hB : B.Distinct) (hK : 0 < K) (b : ℕ)
    (hb : b ≤ K) (r : ℕ) (B' : GenBraid n (K + r)) (hB' : B'.Distinct)
    (hpos : ∀ p i, B'.pos p i = B.pos p (stutIdx b hb r i)) (hperm : B'.perm = B.perm) :
    DeltaEquiv (B.genClosure hB) (B'.genClosure hB') := by
  induction r with
  | zero =>
    refine deltaEquiv_of_pos_eq B B' ?_ hperm hB hB'
    funext p i
    rw [hpos]; congr 1; ext; rw [stutIdx_val]; split_ifs <;> omega
  | succ r ih =>
    have hS : (B.stutter b hb r).Distinct :=
      (distinct_iff _).2 (distinctPos_stutter B hB hK b hb r)
    refine Relation.EqvGen.trans _ _ _ (ih _ hS (fun p i => rfl) rfl) ?_
    refine deltaEquiv_dup (B.stutter b hb r) hS (by omega) b (by omega) B' hB' (fun p i => ?_)
      hperm
    rw [hpos]
    show B.pos p _ = B.pos p _
    congr 1; ext; simp only [stutIdx_val]; split_ifs <;> omega

end GenBraid

end QOU.MathlibExt.PL

/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.GenBraid.Linear
import BraidKnotOctonion.PLSubdivide

set_option autoImplicit false

/-!
# Adding a breakpoint does not change the closure

Insert a breakpoint into piece `j` of a generic braid `B`, at `x = (1 - a) x_j + a x_{j+1}`,
with every strand at `(1 - c) P_j + c P_{j+1}` there (`insertAt B j a c`).

* For `c = a` every strand runs straight through the new breakpoint, so each component of the
  closure only gains vertices on its edges: it is a **refinement**, and refinements are reached
  by Δ-moves (`PolygonalLink.Reaches.of_refines`). This is `deltaEquiv_insertAt_self`.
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

* `PolygonalLink.deltaEquiv_of_refines` — **links whose components refine those of another,
  one by one, are Δ-equivalent to it.**
* `refines_insertEach` — inserting one point on the same edge of each pass of a periodic vertex
  list is a refinement.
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

section lists

variable {E : Type*} [AddCommGroup E] [Module ℝ E]

omit [AddCommGroup E] [Module ℝ E] in
lemma sampleList_cons (p : E × List E) (ps : List (E × List E)) :
    sampleList (p :: ps) = p.1 :: (p.2 ++ sampleList ps) := rfl

omit [AddCommGroup E] [Module ℝ E] in
lemma sampleList_append (ps qs : List (E × List E)) :
    sampleList (ps ++ qs) = sampleList ps ++ sampleList qs := by
  simp [sampleList]

lemma sampleList_flatten (L : List (List (E × List E))) :
    sampleList L.flatten = (L.map sampleList).flatten := by
  induction L with
  | nil => rfl
  | cons a L ih => simp [List.flatten_cons, sampleList_append, ih]

lemma sampleList_ofFn_nil (F : ℕ → E) :
    ∀ M : ℕ, sampleList (List.ofFn fun k : Fin M => (F k, ([] : List E))) =
      List.ofFn fun k : Fin M => F k
  | 0 => rfl
  | M + 1 => by
    rw [List.ofFn_succ, List.ofFn_succ, sampleList_cons]
    simp only [Fin.val_zero, List.nil_append, Fin.val_succ, List.cons.injEq, true_and]
    exact sampleList_ofFn_nil (fun k => F (k + 1)) M

/-- One pass: inserting `C` after entry `j`. -/
lemma sampleList_ofFn_insert (C : E) :
    ∀ (j : ℕ) (F G : ℕ → E) (M : ℕ), j + 1 < M →
      (∀ k, k ≤ j → G k = F k) → G (j + 1) = C →
      (∀ k, j + 2 ≤ k → k ≤ M → G k = F (k - 1)) →
      sampleList (List.ofFn fun k : Fin M => (F k, if k.val = j then [C] else [])) =
        List.ofFn fun k : Fin (M + 1) => G k
  | 0, F, G, M, hM, h1, h2, h3 => by
    obtain ⟨M, rfl⟩ : ∃ M', M = M' + 1 := ⟨M - 1, by omega⟩
    rw [List.ofFn_succ, sampleList_cons, List.ofFn_succ, List.ofFn_succ]
    simp only [Fin.val_zero, if_true, Fin.val_succ, Nat.add_one_ne_zero, if_false,
      List.singleton_append]
    rw [sampleList_ofFn_nil (fun k => F (k + 1)), h1 0 le_rfl, h2]
    congr 2
    refine List.ofFn_inj.2 (funext fun k => ?_)
    rw [h3 _ (by omega) (by omega)]
    rfl
  | j + 1, F, G, M, hM, h1, h2, h3 => by
    obtain ⟨M, rfl⟩ : ∃ M', M = M' + 1 := ⟨M - 1, by omega⟩
    rw [List.ofFn_succ, sampleList_cons, List.ofFn_succ]
    simp only [Fin.val_zero, Nat.zero_ne_add_one, if_false, List.nil_append, Fin.val_succ,
      Nat.add_right_cancel_iff]
    rw [h1 0 (by omega)]
    congr 1
    exact sampleList_ofFn_insert C j (fun k => F (k + 1)) (fun k => G (k + 1)) M (by omega)
      (fun k hk => h1 _ (by omega)) h2
      (fun k hk hk' => by
        show G (k + 1) = F (k - 1 + 1)
        rw [h3 _ (by omega) (by omega)]; congr 1; omega)

lemma divmod_mk {M t k : ℕ} (hk : k < M) : (t * M + k) / M = t ∧ (t * M + k) % M = k := by
  have hM : 0 < M := by omega
  constructor
  · rw [Nat.mul_comm, Nat.mul_add_div hM, Nat.div_eq_of_lt hk, Nat.add_zero]
  · rw [Nat.mul_comm, Nat.mul_add_mod, Nat.mod_eq_of_lt hk]

/-- **Inserting a point on the same edge of every pass is a refinement.** A vertex list of `d`
passes of `M` vertices, `f (t M + k)`, is refined by the list of `d` passes of `M + 1` vertices
that has, in each pass `t`, a point `c t` of the open edge `(f (t M + j), f (t M + j + 1))`
inserted after entry `j`. -/
theorem refines_insertEach (d M j : ℕ) (hj : j + 1 < M) (f g c : ℕ → E)
    (hc : ∀ t < d, c t ∈ openSegment ℝ (f (t * M + j)) (f (t * M + j + 1)))
    (hg1 : ∀ t < d, ∀ k ≤ j, g (t * (M + 1) + k) = f (t * M + k))
    (hg2 : ∀ t < d, g (t * (M + 1) + (j + 1)) = c t)
    (hg3 : ∀ t < d, ∀ k, j + 2 ≤ k → k ≤ M → g (t * (M + 1) + k) = f (t * M + (k - 1)))
    {N N' : ℕ} (hN : N = d * M) (hN' : N' = d * (M + 1)) :
    Refines (List.ofFn fun i : Fin N => f i) (List.ofFn fun i : Fin N' => g i) := by
  subst hN hN'
  set ps := List.ofFn fun i : Fin (d * M) =>
    (f i, if i.val % M = j then [c (i.val / M)] else []) with hps
  have h1 : ps.map Prod.fst = List.ofFn fun i : Fin (d * M) => f i := by
    simp [ps, List.map_ofFn]; rfl
  have h2 : sampleList ps = List.ofFn fun i : Fin (d * (M + 1)) => g i := by
    rw [hps, List.ofFn_mul, List.ofFn_mul, sampleList_flatten, List.map_ofFn]
    congr 1
    refine List.ofFn_inj.2 (funext fun t => ?_)
    simp only [Function.comp_apply]
    have e : ∀ k : Fin M, (t.val * M + k.val) % M = k.val ∧ (t.val * M + k.val) / M = t.val :=
      fun k => ⟨(divmod_mk k.isLt).2, (divmod_mk k.isLt).1⟩
    simp only [e]
    exact sampleList_ofFn_insert (c t) j (fun k => f (t * M + k)) (fun k => g (t * (M + 1) + k))
      M hj (fun k hk => hg1 t t.isLt k hk) (hg2 t t.isLt)
      (fun k hk hkM => hg3 t t.isLt k hk hkM)
  have h := refines_sampleList ps (fun k hk => ?_)
  · rwa [h1, h2] at h
  · have hk' : k < d * M := by simpa [ps] using hk
    simp only [ps, List.getElem_ofFn]
    split_ifs with hkj
    · have hlen : ps.length = d * M := by simp [ps]
      have hk1 : k + 1 < d * M := by
        have := Nat.div_add_mod k M
        have : k / M < d := by rw [Nat.div_lt_iff_lt_mul (by omega)]; omega
        nlinarith
      simp only [List.length_ofFn, Nat.mod_eq_of_lt hk1, OrderedOn, and_true]
      have hkd : k / M < d := by rw [Nat.div_lt_iff_lt_mul (by omega)]; omega
      have hkk : k = k / M * M + j := by have := Nat.div_add_mod k M; rw [← hkj]; linarith
      have := hc (k / M) hkd
      rw [← hkk] at this
      exact this
    · trivial

end lists

namespace PolygonalLink

variable {E : Type*} [AddCommGroup E] [Module ℝ E]

/-- **Links whose components refine those of another, one by one, are Δ-equivalent to it.** -/
theorem deltaEquiv_of_refines (L L' : PolygonalLink ℝ E) (hk : L.k = L'.k)
    (l l' : Fin L.k → List E) (hl : ∀ i, 3 ≤ (l i).length) (hl' : ∀ i, 3 ≤ (l' i).length)
    (hL : ∀ i, L.comp i = Polygon.ofList (l i) (hl i))
    (hL' : ∀ i, L'.comp (Fin.cast hk i) = Polygon.ofList (l' i) (hl' i))
    (hr : ∀ i, Refines (l i) (l' i)) : DeltaEquiv L L' := by
  have key : ∀ s ≤ L.k, ∃ M : PolygonalLink ℝ E, DeltaEquiv L M ∧ ∃ hM : L.k = M.k,
      ∀ i, M.comp (Fin.cast hM i) =
        if i.val < s then Polygon.ofList (l' i) (hl' i) else L.comp i := by
    intro s
    induction s with
    | zero => exact fun _ => ⟨L, Relation.EqvGen.refl _, rfl, fun i => by simp⟩
    | succ s ih =>
      intro hs
      obtain ⟨M, hd, hM, hc⟩ := ih (by omega)
      set m : Fin L.k := ⟨s, by omega⟩
      have hm : M.comp (Fin.cast hM m) = Polygon.ofList (l m) (hl m) := by
        rw [hc]; simp [m, hL]
      obtain ⟨M', hd', hk', hc'⟩ := Reaches.of_refines M (Fin.cast hM m) (hr m) (hl m) hm
      refine ⟨M', Relation.EqvGen.trans _ _ _ hd hd', hM.trans hk', fun i => ?_⟩
      have e : Fin.cast (hM.trans hk') i = Fin.cast hk' (Fin.cast hM i) := by
        ext; simp
      rw [e, hc']
      by_cases hi : i = m
      · subst hi; simp [m]
      · have hi' : Fin.cast hM i ≠ Fin.cast hM m := fun h => hi (Fin.cast_injective _ h)
        rw [Function.update_of_ne hi', hc]
        have : i.val ≠ s := fun h => hi (Fin.ext h)
        by_cases his : i.val < s
        · simp [his, show i.val < s + 1 by omega]
        · simp [his, show ¬ i.val < s + 1 by omega]
  obtain ⟨M, hd, hM, hc⟩ := key L.k le_rfl
  refine Relation.EqvGen.trans _ _ _ hd (Relation.EqvGen.rel _ _ ?_)
  refine Move.relabel M L' (finCongr (hM.symm.trans hk)) (fun _ => 0) fun i => ?_
  have hi := hc (Fin.cast hM.symm i)
  simp only [Fin.cast_cast, Fin.cast_eq_self, Fin.is_lt, if_true] at hi
  rw [Polygon.rotateBy, hi, ← hL']
  congr 1

end PolygonalLink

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

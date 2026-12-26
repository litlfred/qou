/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLSubdivide
import BraidKnotOctonion.PLListPolygon

set_option autoImplicit false

/-!
# Refining every component of a polygonal link

A vertex list `l'` refines `l` when it adds vertices on the edges of `l` (`Refines`). The vertex
list of a polygon read through `sampleList` is such a refinement when every inserted point lies
on its edge. This file records the list bookkeeping used to insert one point on the same edge
of each pass of a periodic vertex list, and the link-level statement: a link whose components
refine those of another, one by one, is Δ-equivalent to it.

## What is a THEOREM here

* `sampleList_cons`, `sampleList_append`, `sampleList_flatten`, `sampleList_ofFn_nil`,
  `sampleList_ofFn_insert` — how `sampleList` reads concatenated and generated lists.
* `refines_insertEach` — inserting one point on the same edge of each pass of a periodic vertex
  list is a refinement.
* `PolygonalLink.deltaEquiv_of_refines` — **links whose components refine those of another,
  one by one, are Δ-equivalent to it**, by one `Reaches.of_refines` per component.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

section lists

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E]

lemma sampleList_cons (p : E × List E) (ps : List (E × List E)) :
    sampleList (p :: ps) = p.1 :: (p.2 ++ sampleList ps) := rfl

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
    (hc : ∀ t < d, c t ∈ openSegment 𝕜 (f (t * M + j)) (f (t * M + j + 1)))
    (hg1 : ∀ t < d, ∀ k ≤ j, g (t * (M + 1) + k) = f (t * M + k))
    (hg2 : ∀ t < d, g (t * (M + 1) + (j + 1)) = c t)
    (hg3 : ∀ t < d, ∀ k, j + 2 ≤ k → k ≤ M → g (t * (M + 1) + k) = f (t * M + (k - 1)))
    {N N' : ℕ} (hN : N = d * M) (hN' : N' = d * (M + 1)) :
    Refines 𝕜 (List.ofFn fun i : Fin N => f i) (List.ofFn fun i : Fin N' => g i) := by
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
  have h := refines_sampleList (𝕜 := 𝕜) ps (fun k hk => ?_)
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

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E]

/-- **Links whose components refine those of another, one by one, are Δ-equivalent to it.** -/
theorem deltaEquiv_of_refines [NoZeroSMulDivisors 𝕜 E] (L L' : PolygonalLink 𝕜 E) (hk : L.k = L'.k)
    (l l' : Fin L.k → List E) (hl : ∀ i, 3 ≤ (l i).length) (hl' : ∀ i, 3 ≤ (l' i).length)
    (hL : ∀ i, L.comp i = Polygon.ofList 𝕜 (l i) (hl i))
    (hL' : ∀ i, L'.comp (Fin.cast hk i) = Polygon.ofList 𝕜 (l' i) (hl' i))
    (hr : ∀ i, Refines 𝕜 (l i) (l' i)) : DeltaEquiv L L' := by
  have key : ∀ s ≤ L.k, ∃ M : PolygonalLink 𝕜 E, DeltaEquiv L M ∧ ∃ hM : L.k = M.k,
      ∀ i, M.comp (Fin.cast hM i) =
        if i.val < s then Polygon.ofList 𝕜 (l' i) (hl' i) else L.comp i := by
    intro s
    induction s with
    | zero => exact fun _ => ⟨L, Relation.EqvGen.refl _, rfl, fun i => by simp⟩
    | succ s ih =>
      intro hs
      obtain ⟨M, hd, hM, hc⟩ := ih (by omega)
      set m : Fin L.k := ⟨s, by omega⟩
      have hm : M.comp (Fin.cast hM m) = Polygon.ofList 𝕜 (l m) (hl m) := by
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

end QOU.MathlibExt.PL

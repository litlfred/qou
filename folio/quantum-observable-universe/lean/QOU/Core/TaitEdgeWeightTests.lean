import QOU.Core.TaitEdgeWeight
import Mathlib.Data.List.Dedup

/-!
# The Tait edge weight on the figure-eight and the Borromean diagrams

Issue #12021, bean `qou-fl77`. `QOU.Core.TaitEdgeWeight` counts the loops of a state by
Euler's formula, `2 k(S) + |S| - |V|`. Here the loops are traced on the planar diagram
itself and the two counts are compared in every state.

A diagram with `n` crossings is given by its planar diagram code: `2n` arcs, and at each
crossing the four arcs `a, b, c, d` in cyclic order. The split that keeps the Tait edge
joins `a` to `b` and `c` to `d`; the other joins `b` to `c` and `d` to `a`. The loops of a
state are the components of the arcs under these joins.

* `figureEight_loops`, `borromean_loops`: the two counts agree in all 16 and all 64
  states.
* `figureEight_trees`, `borromean_trees`: the Tait graphs have 5 and 16 spanning trees.
* `figureEight_bracket_zero`, `borromean_bracket_zero`: both diagrams are alternating, so
  every sign is `1`, and at loop value `0` the bracket is `5` and `16`, over every
  commutative ring and for every unit `A`.
-/

set_option autoImplicit false

namespace QOU.TaitWeight

open Finset

/-! ## Counting components by relabelling -/

/-- Give the class of `b` the label of `a`. -/
def merge (l : List ℕ) (p : ℕ × ℕ) : List ℕ :=
  l.map fun z => if z = l.getD p.2 0 then l.getD p.1 0 else z

/-- Labels of `0, …, n - 1` after all joins in `es`. -/
def labels (n : ℕ) (es : List (ℕ × ℕ)) : List ℕ :=
  es.foldl merge (List.range n)

theorem merge_length (l : List ℕ) (p : ℕ × ℕ) : (merge l p).length = l.length := by
  simp [merge]

theorem getD_merge (l : List ℕ) (p : ℕ × ℕ) {i : ℕ} (hi : i < l.length) :
    (merge l p).getD i 0 = if l.getD i 0 = l.getD p.2 0 then l.getD p.1 0 else l.getD i 0 := by
  simp [merge, List.getD_eq_getElem?_getD, hi]

/-- Two positions have the same label exactly when a chain of joins connects them. -/
theorem labels_spec (n : ℕ) (es : List (ℕ × ℕ)) (hes : ∀ p ∈ es, p.1 < n ∧ p.2 < n) :
    (labels n es).length = n ∧ ∀ i j : Fin n,
      (labels n es).getD i 0 = (labels n es).getD j 0 ↔
        Relation.EqvGen (fun u v : Fin n => ((u : ℕ), (v : ℕ)) ∈ es) i j := by
  induction es using List.reverseRecOn with
  | nil =>
    refine ⟨by simp [labels], fun i j => ?_⟩
    have h : (labels n []).getD i 0 = (labels n []).getD j 0 ↔ i = j := by
      simp [labels, List.getD_eq_getElem?_getD, Fin.ext_iff]
    rw [h]
    constructor
    · rintro rfl
      exact .refl _
    · clear h
      intro hr
      induction hr with
      | rel _ _ h => exact absurd h (List.not_mem_nil)
      | refl _ => rfl
      | symm _ _ _ ih => exact ih.symm
      | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2
  | append_singleton es p ih =>
    obtain ⟨hlen, hsp⟩ := ih fun q hq => hes q (by simp [hq])
    obtain ⟨ha, hb⟩ := hes p (by simp)
    have hl : labels n (es ++ [p]) = merge (labels n es) p := by simp [labels]
    have hmono : ∀ i j : Fin n, Relation.EqvGen (fun u v : Fin n => ((u : ℕ), (v : ℕ)) ∈ es) i j →
        Relation.EqvGen (fun u v : Fin n => ((u : ℕ), (v : ℕ)) ∈ es ++ [p]) i j :=
      fun i j hij => Relation.EqvGen.mono (fun _ _ h => by simp [h]) i j hij
    have hnew : Relation.EqvGen (fun u v : Fin n => ((u : ℕ), (v : ℕ)) ∈ es ++ [p])
        ⟨p.1, ha⟩ ⟨p.2, hb⟩ := .rel _ _ (by simp)
    refine ⟨by rw [hl, merge_length, hlen], fun i j => ?_⟩
    rw [hl, getD_merge _ _ (by omega), getD_merge _ _ (by omega)]
    have hA := fun i : Fin n => hsp i ⟨p.1, ha⟩
    have hB := fun i : Fin n => hsp i ⟨p.2, hb⟩
    simp only at hA hB
    constructor
    · intro h
      by_cases h1 : (labels n es).getD i 0 = (labels n es).getD p.2 0 <;>
      by_cases h2 : (labels n es).getD j 0 = (labels n es).getD p.2 0
      · exact hmono _ _ ((hsp i j).1 (h1.trans h2.symm))
      · rw [if_pos h1, if_neg h2] at h
        exact (hmono _ _ ((hB i).1 h1)).trans _ _ _
          (hnew.symm.trans _ _ _ (hmono _ _ ((hA j).1 h.symm)).symm)
      · rw [if_neg h1, if_pos h2] at h
        exact (hmono _ _ ((hA i).1 h)).trans _ _ _
          (hnew.trans _ _ _ (hmono _ _ ((hB j).1 h2)).symm)
      · rw [if_neg h1, if_neg h2] at h
        exact hmono _ _ ((hsp i j).1 h)
    · intro h
      induction h with
      | rel u v h =>
        rcases List.mem_append.1 h with h | h
        · rw [(hsp u v).2 (.rel _ _ h)]
        · have hp : p = ((u : ℕ), (v : ℕ)) := (List.mem_singleton.1 h).symm
          subst hp
          simp
      | refl _ => rfl
      | symm _ _ _ ih => exact ih.symm
      | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2

/-- The number of labels is the number of components. -/
theorem card_quot_eq (n : ℕ) (es : List (ℕ × ℕ)) (hes : ∀ p ∈ es, p.1 < n ∧ p.2 < n) :
    Nat.card (Quot fun u v : Fin n => ((u : ℕ), (v : ℕ)) ∈ es)
      = (labels n es).dedup.length := by
  obtain ⟨hlen, hsp⟩ := labels_spec n es hes
  let f : Quot (fun u v : Fin n => ((u : ℕ), (v : ℕ)) ∈ es) → (labels n es).toFinset :=
    Quot.lift (fun i => ⟨(labels n es).getD i 0, by
        have hi : (i : ℕ) < (labels n es).length := by omega
        simp [List.getD_eq_getElem?_getD, hi]⟩)
      fun u v h => Subtype.ext ((hsp u v).2 (.rel _ _ h))
  have hf : Function.Bijective f := by
    constructor
    · intro x y h
      obtain ⟨i, rfl⟩ := Quot.mk_surjective x
      obtain ⟨j, rfl⟩ := Quot.mk_surjective y
      exact Quot.eqvGen_sound ((hsp i j).1 (congrArg Subtype.val h))
    · rintro ⟨z, hz⟩
      obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem (List.mem_toFinset.1 hz)
      exact ⟨Quot.mk _ ⟨i, by omega⟩, Subtype.ext (by
        simp [f, List.getD_eq_getElem?_getD, hi])⟩
  rw [Nat.card_eq_of_bijective f hf, Nat.card_eq_fintype_card, Fintype.card_coe,
    List.card_toFinset]

/-! ## Diagrams and their Tait graphs -/

/-- The kept edges of a graph on `Fin n`, as a list of joins. -/
def keptJoins {n m : ℕ} (src tgt : Fin m → Fin n) (S : Finset (Fin m)) : List (ℕ × ℕ) :=
  ((List.finRange m).filter (· ∈ S)).map fun e => ((src e : ℕ), (tgt e : ℕ))

theorem comp_eq {n m : ℕ} (src tgt : Fin m → Fin n) (S : Finset (Fin m)) :
    comp src tgt S = (labels n (keptJoins src tgt S)).dedup.length := by
  rw [← card_quot_eq n _ (by
    intro p hp
    obtain ⟨e, -, rfl⟩ := List.mem_map.1 hp
    exact ⟨(src e).2, (tgt e).2⟩), comp]
  have : Joined src tgt S = fun u v : Fin n => ((u : ℕ), (v : ℕ)) ∈ keptJoins src tgt S := by
    funext u v
    simp [Joined, keptJoins, Fin.ext_iff]
  rw [this]

/-- Being a spanning tree is decided by relabelling. -/
instance {n m : ℕ} (src tgt : Fin m → Fin n) : DecidablePred (IsSpanningTree src tgt) :=
  fun S => decidable_of_iff
    ((labels n (keptJoins src tgt S)).dedup.length = 1 ∧ S.card + 1 = Fintype.card (Fin n))
    (by rw [IsSpanningTree, comp_eq])

/-- The joins of arcs in the state `S` of a planar diagram code. -/
def arcJoins {m : ℕ} (pd : Fin m → ℕ × ℕ × ℕ × ℕ) (S : Finset (Fin m)) : List (ℕ × ℕ) :=
  (List.finRange m).flatMap fun c =>
    let (a, b, c', d) := pd c
    if c ∈ S then [(a, b), (c', d)] else [(b, c'), (d, a)]

/-- The loops of the state `S`, traced on the diagram. -/
noncomputable def diagramLoops {m : ℕ} (pd : Fin m → ℕ × ℕ × ℕ × ℕ) (S : Finset (Fin m)) : ℕ :=
  Nat.card (Quot fun u v : Fin (2 * m) => ((u : ℕ), (v : ℕ)) ∈ arcJoins pd S)

/-- Figure-eight knot. -/
def figureEightPD : Fin 4 → ℕ × ℕ × ℕ × ℕ :=
  ![(3, 1, 4, 0), (7, 5, 0, 4), (5, 2, 6, 3), (1, 6, 2, 7)]

/-- Borromean rings. -/
def borromeanPD : Fin 6 → ℕ × ℕ × ℕ × ℕ :=
  ![(5, 0, 6, 1), (11, 7, 8, 6), (3, 11, 0, 10), (9, 4, 10, 5), (7, 3, 4, 2), (1, 8, 2, 9)]

/-- Tait graph of the figure-eight diagram: a triangle with one doubled edge. -/
def figureEightSrc : Fin 4 → Fin 3 := ![2, 0, 1, 1]
/-- See `figureEightSrc`. -/
def figureEightTgt : Fin 4 → Fin 3 := ![0, 2, 0, 2]

/-- Tait graph of the Borromean diagram: the complete graph on four vertices. -/
def borromeanSrc : Fin 6 → Fin 4 := ![3, 1, 3, 0, 0, 1]
/-- See `borromeanSrc`. -/
def borromeanTgt : Fin 6 → Fin 4 := ![2, 3, 0, 2, 1, 2]

theorem figureEight_loops (S : Finset (Fin 4)) :
    diagramLoops figureEightPD S = loops figureEightSrc figureEightTgt S := by
  rw [diagramLoops, card_quot_eq _ _ (by revert S; decide +kernel), loops, comp_eq]
  revert S
  decide +kernel

theorem borromean_loops (S : Finset (Fin 6)) :
    diagramLoops borromeanPD S = loops borromeanSrc borromeanTgt S := by
  rw [diagramLoops, card_quot_eq _ _ (by revert S; decide +kernel), loops, comp_eq]
  revert S
  decide +kernel

theorem figureEight_trees :
    #{S : Finset (Fin 4) | IsSpanningTree figureEightSrc figureEightTgt S} = 5 := by
  decide +kernel

theorem borromean_trees :
    #{S : Finset (Fin 6) | IsSpanningTree borromeanSrc borromeanTgt S} = 16 := by
  decide +kernel

variable {R : Type*} [CommRing R]

/-- With all signs `1` the bracket at loop value `0` is `A^{2(|V|-1) - |E|}` times the number
of spanning trees. -/
theorem bracket_zero_of_alternating {n m t : ℕ} [NeZero n] (src tgt : Fin m → Fin n) (A : Rˣ)
    (ht : #{S : Finset (Fin m) | IsSpanningTree src tgt S} = t)
    (hb : m + 2 = 2 * n) : bracket src tgt A (fun _ => 1) (0 : R) = t := by
  have h : ∀ S ∈ ({S : Finset (Fin m) | IsSpanningTree src tgt S} : Finset _),
      ∏ e ∈ S, (((A ^ 2) ^ (1 : ℤ) : Rˣ) : R) = ((A ^ m : Rˣ) : R) := by
    intro S hS
    have hc : S.card + 1 = n := by simpa using (mem_filter.1 hS).2.2
    rw [prod_const, zpow_one, ← Units.val_pow_eq_pow_val, ← pow_mul]
    congr 2
    omega
  have : (A ^ (-∑ _e : Fin m, (1 : ℤ)) : Rˣ) * A ^ m = 1 := by simp
  have h1 := congrArg (Units.val) this
  rw [Units.val_mul, Units.val_one] at h1
  rw [bracket_zero]
  have h2 := sum_congr rfl h
  rw [sum_const, nsmul_eq_mul] at h2
  calc _ = ((A ^ (-∑ _e : Fin m, (1 : ℤ)) : Rˣ) : R) *
        ((#{S : Finset (Fin m) | IsSpanningTree src tgt S} : ℕ) * ((A ^ m : Rˣ) : R)) := by
          rw [← h2]
    _ = (#{S : Finset (Fin m) | IsSpanningTree src tgt S} : ℕ) := by
          rw [mul_left_comm, h1, mul_one]
    _ = t := by rw [ht]

theorem figureEight_bracket_zero (A : Rˣ) :
    bracket figureEightSrc figureEightTgt A (fun _ => 1) (0 : R) = 5 := by
  exact_mod_cast bracket_zero_of_alternating _ _ A figureEight_trees rfl

theorem borromean_bracket_zero (A : Rˣ) :
    bracket borromeanSrc borromeanTgt A (fun _ => 1) (0 : R) = 16 := by
  exact_mod_cast bracket_zero_of_alternating _ _ A borromean_trees rfl

end QOU.TaitWeight

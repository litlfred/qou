import MathlibExt.LinkDiagramStateSum
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Sum
import Mathlib.Tactic.Abel

/-!
# The turn slide follows from the Reidemeister moves

`ReidemeisterEquiv.slide`: `t` full turns can be moved from both incoming edges of a crossing onto
both outgoing edges, using only the moves `r1`, `r2par`, `r2anti`, `r3` of `LinkDiagramCode` and the
join moves. In the plane this is the isotopy that rotates a neighbourhood of the crossing.

The idea is that an antiparallel bigon can be removed in two ways. The move `r2anti` puts the turn
of the bigon on the strand that passes over. `uAnti_aux` proves the version with the turn on the
strand that passes under:

1. apply `r2anti` to the two ends of the under strand itself, which adds two crossings `S'`, `S`
   of that strand with itself;
2. the over strand passes `S` by the triangle move (`tri`), and now meets the under strand in a
   parallel bigon, which `r2par` removes;
3. `S` and then `S'` are kinks whose loops carry the turn that `r1` asks for, so both go.

For one turn past a negative crossing (`slide_aux`), add a cancelling pair of crossings with
`r2anti` and remove the other pair with `uAnti_aux`. The turn has moved from the under strand on one
side to the over strand on the other, and collecting turns gives the slide. The general case
follows by composing slides (`slides_add`, `slides_neg`) and by conjugating with a parallel bigon
for the positive crossing (`slides_true`).

Two related results in the literature. Becerra and van Helden (arXiv:2506.15628, Theorem 1.1) give
a minimal set of moves for rotational diagrams that contains the slide past each crossing and the
parallel move of type II, and derive the antiparallel ones; here the antiparallel moves are basic
and the slide is derived. For matrices, the two descriptions of the antiparallel bigon are the
identities between a skew-invertible R-matrix and its skew inverse in Isaev, Ogievetsky and Pyatov
(arXiv:math/0509251, Proposition 1).

`Slides`, `spare`: a derivation may use new edges, because a code can be embedded in one with more
edges.
-/

namespace PLDiagram

open Code

universe u

set_option autoImplicit false

variable {E : Type u} [Fintype E] [DecidableEq E]

/-! ### Rearranging and relabelling codes -/

omit [Fintype E] [DecidableEq E] in
theorem code_ext {D D' : Code E} (hx : D.xs = D'.xs) (hj : D.js = D'.js) : D = D' := by
  cases D; cases D'; simp_all

/-- Replace a code by an equal one on either side of a Reidemeister equivalence. -/
theorem ReidemeisterEquiv.of_eq {D₁ D₂ D₁' D₂' : Code E}
    (h : ReidemeisterEquiv ⟨E, D₁⟩ ⟨E, D₂⟩) (h₁ : D₁' = D₁) (h₂ : D₂ = D₂') :
    ReidemeisterEquiv ⟨E, D₁'⟩ ⟨E, D₂'⟩ := by
  subst h₁ h₂; exact h

omit [Fintype E] [DecidableEq E] in
/-- A relabelling that fixes every edge of a code leaves the code unchanged. -/
theorem Code.map_eq_self_of_occurs (f : E → E) (D : Code E) (h : ∀ e, D.Occurs e → f e = e) :
    D.map f = D := by
  refine code_ext ?_ ?_
  · conv_rhs => rw [← Multiset.map_id D.xs]
    refine Multiset.map_congr rfl fun x hx => ?_
    have hm : ∀ e, x.Mentions e → f e = e := fun e he => h e (Or.inl ⟨x, hx, he⟩)
    simp only [Crossing.map, id]
    rw [hm _ (Or.inl rfl), hm _ (Or.inr (Or.inl rfl)), hm _ (Or.inr (Or.inr (Or.inl rfl))),
      hm _ (Or.inr (Or.inr (Or.inr rfl)))]
  · conv_rhs => rw [← Multiset.map_id D.js]
    refine Multiset.map_congr rfl fun j hj => ?_
    simp only [Prod.map, id]
    rw [h _ (Or.inr ⟨j, hj, Or.inl rfl⟩), h _ (Or.inr ⟨j, hj, Or.inr rfl⟩)]

omit [Fintype E] [DecidableEq E] in
theorem Code.map_add' (f : E → E) (D D' : Code E) :
    (D + D').map f = D.map f + D'.map f := by
  refine code_ext ?_ ?_ <;> simp [Code.map, Multiset.map_add]

omit [Fintype E] [DecidableEq E] in
theorem Code.map_congr_occurs {F : Type u} (f g : E → F) (D : Code E)
    (h : ∀ x, D.Occurs x → f x = g x) : D.map f = D.map g := by
  refine code_ext ?_ ?_
  · refine Multiset.map_congr rfl fun x hx => ?_
    have hm : ∀ e, x.Mentions e → f e = g e := fun e he => h e (Or.inl ⟨x, hx, he⟩)
    simp only [Crossing.map]
    rw [hm _ (Or.inl rfl), hm _ (Or.inr (Or.inl rfl)), hm _ (Or.inr (Or.inr (Or.inl rfl))),
      hm _ (Or.inr (Or.inr (Or.inr rfl)))]
  · refine Multiset.map_congr rfl fun j hj => ?_
    simp only [Prod.map]
    rw [h _ (Or.inr ⟨j, hj, Or.inl rfl⟩), h _ (Or.inr ⟨j, hj, Or.inr rfl⟩)]

namespace TurnSlide

/-- The code with the listed crossings and joins. -/
def cd (xs : Multiset (Crossing E)) (js : Multiset (E × E × ℤ)) : Code E := ⟨xs, js⟩

/-- `R` with the listed crossings and joins added. -/
abbrev pl (R : Code E) (xs : Multiset (Crossing E)) (js : Multiset (E × E × ℤ)) : Code E :=
  R + cd xs js

omit [Fintype E] [DecidableEq E] in
theorem occurs_cd (xs : Multiset (Crossing E)) (js : Multiset (E × E × ℤ)) (e : E) :
    (cd xs js).Occurs e ↔ (∃ x ∈ xs, x.Mentions e) ∨ (∃ j ∈ js, j.1 = e ∨ j.2.1 = e) := Iff.rfl

/-- Equality of codes up to the order of the listed crossings and joins. -/
local macro "codeq" : tactic => `(tactic| (
  refine code_ext ?_ ?_ <;>
  simp only [pl, cd, ofJs, ofXs, add_xs, add_js, Multiset.insert_eq_cons, ← Multiset.singleton_add,
    add_zero, zero_add, bigonPar, bigonAnti, triL, triR, kink, kinkTurn, bigonTurn, if_true,
    Bool.not_true, Bool.not_false, Bool.false_eq_true, Bool.true_eq_false, if_false,
    reduceCtorEq, reduceIte] <;>
  try abel))

/-- Close a conjunction of inequalities that are hypotheses, up to symmetry. -/
local macro "neq" : tactic => `(tactic| (
  and_intros <;> first
    | assumption
    | exact Ne.symm (by assumption)
    | exact fun h => (by assumption : ¬ _) h.symm))

/-- Freshness of an edge. -/
local macro "fresh" : tactic => `(tactic| (
  simp only [pl, occurs_add, occurs_cd, ofXs, ofJs, Crossing.Mentions, Multiset.insert_eq_cons,
    Multiset.mem_cons, Multiset.mem_singleton, Multiset.notMem_zero, false_and, exists_false,
    or_false, false_or, exists_eq_or_imp, exists_eq_left, Set.mem_insert_iff,
    Set.mem_singleton_iff, forall_eq_or_imp, forall_eq, not_or, ne_eq]
  neq))

theorem step {D D' A B : Code E} (h : Move ⟨E, A⟩ ⟨E, B⟩) (h₁ : D = A) (h₂ : B = D') :
    ReidemeisterEquiv ⟨E, D⟩ ⟨E, D'⟩ := by subst h₁ h₂; exact .of_move h

theorem step' {D D' A B : Code E} (h : Move ⟨E, A⟩ ⟨E, B⟩) (h₁ : D = B) (h₂ : A = D') :
    ReidemeisterEquiv ⟨E, D⟩ ⟨E, D'⟩ := by subst h₁ h₂; exact (ReidemeisterEquiv.of_move h).symm

/-- A join `(a, n, 0)` or `(n, a, 0)` at an edge `n` that occurs only in `K` is removed by renaming
`n` to `a` in `K`. -/
theorem absorb (R K : Code E) (a n : E) (hna : n ≠ a) (hR : ¬ R.Occurs n) (hK : K.Occurs n)
    (J : Multiset (E × E × ℤ)) (hJ : J = {(a, n, 0)} ∨ J = {(n, a, 0)}) :
    ReidemeisterEquiv ⟨E, R + K + cd 0 J⟩ ⟨E, R + K.map (Function.update id n a)⟩ := by
  have hRm : R.map (Function.update id n a) = R := Code.map_eq_self_of_occurs _ _ fun e he => by
    rw [Function.update_of_ne (by rintro rfl; exact hR he)]; rfl
  rcases hJ with rfl | rfl
  · refine step (Move.contract (R + K) a n hna.symm (.inr ((occurs_add _ _ _).2 (.inr hK))))
      rfl ?_
    rw [Code.map_add', hRm]
  · refine (ReidemeisterEquiv.of_move
      (Move.contract (R + K) n a hna (.inl ((occurs_add _ _ _).2 (.inr hK))))).trans ?_
    refine step (Move.embed (Equiv.swap n a).toEmbedding _) rfl ?_
    rw [Code.map_map, ← hRm, ← Code.map_add', hRm]
    refine Code.map_congr_occurs _ _ _ fun e _ => ?_
    simp only [Function.comp_apply, Equiv.coe_toEmbedding, Function.update_apply, id]
    split_ifs with h1 h2 h2
    all_goals first
      | (simp_all; done)
      | (rw [Equiv.swap_apply_of_ne_of_ne] <;> simp_all)


/-- Joins compose at an otherwise unused edge. -/
theorem mrg (R : Code E) (a b c : E) (t t' s : ℤ) (h : t + t' = s) (hb : ¬ R.Occurs b)
    (hab : b ≠ a) (hcb : b ≠ c) :
    ReidemeisterEquiv ⟨E, R + cd 0 {(a, b, t), (b, c, t')}⟩ ⟨E, R + cd 0 {(a, c, s)}⟩ := by
  subst h; exact .of_move (Move.merge R a b c t t' hb hab hcb)

/-- Unpack the freshness hypotheses given as lists. -/
local macro "unpack" h:ident hd:ident hb:ident : tactic => `(tactic| (
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq,
    List.nodup_cons, not_or, List.nodup_nil, and_true, not_false_eq_true, ne_eq]
    at $h:ident $hd:ident $hb:ident
  casesm* _ ∧ _))

/-- The triangle move with the over strand `a` crossing a positive crossing of `b` over `c`,
where `a` meets `b` negatively and `c` positively. Every strand is written with a join. -/
theorem tri (R : Code E) (a₀ a₁ a₂ a₃ p b₀ b₁ b₂ b₃ q c₀ c₁ c₂ : E)
    (hR : ∀ x ∈ [a₁, a₂, p, b₁, b₂, q, c₁], ¬ R.Occurs x)
    (hd : [a₁, a₂, p, b₁, b₂, q, c₁].Nodup)
    (hbd : ∀ x ∈ [a₁, a₂, p, b₁, b₂, q, c₁], ∀ y ∈ [a₀, a₃, b₀, b₃, c₀, c₂], x ≠ y) :
    ReidemeisterEquiv
      ⟨E, R + cd {⟨b₀, b₁, a₀, a₁, false⟩, ⟨c₀, c₁, b₁, b₂, true⟩, ⟨c₁, c₂, a₁, a₂, true⟩}
        {(a₂, a₃, 0), (b₂, b₃, 0)}⟩
      ⟨E, R + cd {⟨c₀, c₁, a₂, p, true⟩, ⟨c₁, c₂, b₂, q, true⟩, ⟨q, b₃, p, a₃, false⟩}
        {(a₀, a₂, 0), (b₀, b₂, 0)}⟩ := by
  unpack hR hd hbd
  refine (step (Move.r2par (R + cd {⟨b₀, b₁, a₀, a₁, false⟩, ⟨c₀, c₁, b₁, b₂, true⟩,
    ⟨c₁, c₂, a₁, a₂, true⟩} 0) a₂ a₃ b₂ b₃ p q true ?_ ?_ ?_ ?_) (by codeq) rfl).trans ?_
  · fresh
  · fresh
  · fresh
  · fresh
  refine (step' (Move.r3 (R + cd {⟨b₀, b₁, a₀, a₁, false⟩, ⟨q, b₃, p, a₃, false⟩} 0)
    a₁ a₂ p b₁ b₂ q c₀ c₁ c₂ ?_ ?_ ?_ ?_ ?_) (by codeq) rfl).trans ?_
  · fresh
  · fresh
  · fresh
  · fresh
  · fresh
  refine step' (Move.r2par (R + cd {⟨c₀, c₁, a₂, p, true⟩, ⟨c₁, c₂, b₂, q, true⟩,
    ⟨q, b₃, p, a₃, false⟩} 0) a₀ a₂ b₀ b₂ a₁ b₁ false ?_ ?_ ?_ ?_) (by codeq) (by codeq)
  · fresh
  · fresh
  · fresh
  · fresh

/-- `absorb` for a single crossing. -/
theorem absorbX (R : Code E) (x x' : Crossing E) (a n : E) (hna : n ≠ a) (hR : ¬ R.Occurs n)
    (hx : x.Mentions n) (hx' : x.map (Function.update id n a) = x')
    (J : Multiset (E × E × ℤ)) (hJ : J = {(a, n, 0)} ∨ J = {(n, a, 0)}) :
    ReidemeisterEquiv ⟨E, R + cd {x} J⟩ ⟨E, R + cd {x'} 0⟩ := by
  have h := absorb R (cd {x} 0) a n hna hR (.inl ⟨x, by simp [cd], hx⟩) J hJ
  have h₁ : R + cd {x} 0 + cd 0 J = R + cd {x} J := by codeq
  have h₂ : (cd {x} 0).map (Function.update id n a) = cd {x'} 0 := by
    subst hx'; simp [cd, Code.map]
  rwa [h₁, h₂] at h

/-- Side goals of `absorbX`: the renamed crossing. -/
local macro "ren" : tactic => `(tactic| (
  simp only [Crossing.map, Function.update_apply, id, Crossing.mk.injEq]; grind))

/-- **The antiparallel bigon with its turn on the under strand.** The strand `a → b` passes over
`c → d` twice, and the turn of the bigon is on `c → d`. -/
theorem uAnti_aux (R : Code E) (a b c d e A l₁ l₂ f₁ f₂ y g h₁ h₂ h₃ p q : E)
    (hR : ∀ x ∈ [e, A, l₁, l₂, f₁, f₂, y, g, h₁, h₂, h₃, p, q], ¬ R.Occurs x)
    (hd : [e, A, l₁, l₂, f₁, f₂, y, g, h₁, h₂, h₃, p, q].Nodup)
    (hb : ∀ x ∈ [e, A, l₁, l₂, f₁, f₂, y, g, h₁, h₂, h₃, p, q], ∀ z ∈ [a, b, c, d], x ≠ z) :
    ReidemeisterEquiv
      ⟨E, R + cd {⟨f₂, l₂, a, e, false⟩, ⟨l₁, f₁, e, A, true⟩}
        {(A, b, 0), (f₁, f₂, -1), (c, l₁, 0), (l₂, d, 0)}⟩
      ⟨E, R + cd 0 {(a, b, 0), (c, d, -1)}⟩ := by
  unpack hR hd hb
  -- split the outgoing under strand
  refine ((mrg (pl R {Crossing.mk f₂ l₂ a e false, Crossing.mk l₁ f₁ e A true}
    {(A, b, 0), (f₁, f₂, -1), (c, l₁, 0)}) l₂ y d 1 (-1) 0 (by norm_num) (by fresh) (by neq)
    (by neq)).symm.of_eq (by codeq) rfl).trans ?_
  -- the antiparallel bigon between the two ends of the under strand
  refine (step (Move.r2anti (pl R {Crossing.mk f₂ l₂ a e false, Crossing.mk l₁ f₁ e A true}
    {(A, b, 0), (f₁, f₂, -1), (y, d, -1)}) l₂ y c l₁ h₁ h₂ g true (by fresh) (by neq)
    (by neq) (by neq) (by fresh)) (by codeq) rfl).trans ?_
  refine ((mrg (pl R {Crossing.mk f₂ l₂ a e false, Crossing.mk l₁ f₁ e A true,
    Crossing.mk g l₁ l₂ h₁ true,
    Crossing.mk c g h₂ y false} {(A, b, 0), (f₁, f₂, -1), (y, d, -1)}) h₁ h₃ h₂ 0 1 1 (by norm_num)
    (by fresh) (by neq) (by neq)).symm.of_eq (by codeq) rfl).trans ?_
  -- the over strand passes the new crossing
  refine ((tri (pl R {Crossing.mk c g h₂ y false} {(f₁, f₂, -1), (y, d, -1), (h₃, h₂, 1)})
    a e A b p f₂ l₂ h₁ h₃ q g l₁ f₁ ?_ ?_ ?_).of_eq (by codeq) rfl).trans ?_
  · simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]; fresh
  · simp only [List.mem_cons, List.not_mem_nil, or_false, List.nodup_cons, not_or,
      List.nodup_nil, and_true, not_false_eq_true]; neq
  · simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]; neq
  -- the first kink
  refine ((mrg (pl R {Crossing.mk c g h₂ y false, Crossing.mk g l₁ A p true,
    Crossing.mk l₁ f₁ h₁ q true,
    Crossing.mk q h₃ p b false} {(y, d, -1), (h₃, h₂, 1), (a, A, 0)}) f₁ f₂ h₁ (-1) 0 (-1)
    (by norm_num) (by fresh) (by neq) (by neq)).of_eq (by codeq) rfl).trans ?_
  refine (step' (Move.r1 (pl R {Crossing.mk c g h₂ y false, Crossing.mk g l₁ A p true,
    Crossing.mk q h₃ p b false} {(y, d, -1), (h₃, h₂, 1), (a, A, 0)}) l₁ q f₁ h₁ true true
    (by fresh) (by fresh) (by neq) (by fresh)) (by codeq) rfl).trans ?_
  refine ((absorbX (pl R {Crossing.mk c g h₂ y false, Crossing.mk g l₁ A p true}
    {(y, d, -1), (h₃, h₂, 1), (a, A, 0)})
    (Crossing.mk q h₃ p b false) (Crossing.mk l₁ h₃ p b false) l₁ q
    (by neq) (by fresh) (.inl rfl) (by ren) _ (.inl rfl)).of_eq (by codeq) rfl).trans ?_
  -- the parallel bigon
  refine (step' (Move.r2par (pl R {Crossing.mk c g h₂ y false}
    {(y, d, -1), (h₃, h₂, 1), (a, A, 0)}) A b g h₃ p l₁ true
    (by fresh) (by fresh) (by neq) (by fresh)) (by codeq) rfl).trans ?_
  refine ((mrg (pl R {Crossing.mk c g h₂ y false} {(y, d, -1), (h₃, h₂, 1), (g, h₃, 0)})
    a A b 0 0 0 (by norm_num) (by fresh) (by neq) (by neq)).of_eq (by codeq) rfl).trans ?_
  refine ((mrg (pl R {Crossing.mk c g h₂ y false} {(y, d, -1), (a, b, 0)})
    g h₃ h₂ 0 1 1 (by norm_num) (by fresh) (by neq) (by neq)).of_eq (by codeq) rfl).trans ?_
  -- the second kink
  refine (step' (Move.r1 (pl R 0 {(y, d, -1), (a, b, 0)}) c y g h₂ true false
    (by fresh) (by fresh) (by neq) (by fresh)) (by codeq) rfl).trans ?_
  exact (mrg (pl R 0 {(a, b, 0)}) c y d 0 (-1) (-1) (by norm_num) (by fresh) (by neq)
    (by neq)).of_eq (by codeq) (by codeq)

section Slide

/-- **One negative turn past a negative crossing**, with every auxiliary edge named. -/
theorem slide_aux (R : Code E) (U V O P u o v x w y g l e₁ e₂ e₃ k₁ k₂ k₃ k₄ k₅ k₆ k₇ : E)
    (hR : ∀ z ∈ [u, o, v, x, w, y, g, l, e₁, e₂, e₃, k₁, k₂, k₃, k₄, k₅, k₆, k₇], ¬ R.Occurs z)
    (hd : [u, o, v, x, w, y, g, l, e₁, e₂, e₃, k₁, k₂, k₃, k₄, k₅, k₆, k₇].Nodup)
    (hb : ∀ z ∈ [u, o, v, x, w, y, g, l, e₁, e₂, e₃, k₁, k₂, k₃, k₄, k₅, k₆, k₇],
      ∀ b ∈ [U, V, O, P], z ≠ b) :
    ReidemeisterEquiv
      ⟨E, R + cd {⟨u, V, o, P, false⟩} {(U, u, -1), (O, o, -1)}⟩
      ⟨E, R + cd {⟨U, g, O, y, false⟩} {(g, V, -1), (y, P, -1)}⟩ := by
  unpack hR hd hb
  -- joins on the outgoing edges
  refine ((absorbX (pl R 0 {(U, u, -1), (O, o, -1)}) (Crossing.mk u v o P false)
    (Crossing.mk u V o P false) V v (by neq) (by fresh) (.inr (.inl rfl)) (by ren) _
    (.inr rfl)).symm.of_eq (by codeq) rfl).trans ?_
  refine ((absorbX (pl R 0 {(U, u, -1), (O, o, -1), (v, V, 0)}) (Crossing.mk u v o x false)
    (Crossing.mk u v o P false) P x (by neq) (by fresh) (.inr (.inr (.inr rfl))) (by ren) _
    (.inr rfl)).symm.of_eq (by codeq) rfl).trans ?_
  -- room for an antiparallel bigon
  refine ((mrg (pl R {Crossing.mk u v o x false} {(U, u, -1), (O, o, -1), (v, V, 0)})
    x y P 1 (-1) 0 (by norm_num) (by fresh) (by neq) (by neq)).symm.of_eq (by codeq) rfl).trans ?_
  refine ((mrg (pl R {Crossing.mk u v o x false} {(x, y, 1), (y, P, -1), (O, o, -1), (v, V, 0)})
    U w u 0 (-1) (-1) (by norm_num) (by fresh) (by neq) (by neq)).symm.of_eq
      (by codeq) rfl).trans ?_
  refine (step (Move.r2anti (pl R {Crossing.mk u v o x false}
    {(y, P, -1), (O, o, -1), (v, V, 0), (w, u, -1)}) x y U w e₁ e₂ g true (by fresh) (by neq)
    (by neq) (by neq) (by fresh)) (by codeq) rfl).trans ?_
  refine ((mrg (pl R {Crossing.mk u v o x false, Crossing.mk g w x e₁ true,
      Crossing.mk U g e₂ y false} {(y, P, -1), (O, o, -1), (v, V, 0), (w, u, -1)})
    e₁ e₃ e₂ 0 1 1 (by norm_num) (by fresh) (by neq) (by neq)).symm.of_eq
      (by codeq) rfl).trans ?_
  refine ((absorbX (pl R {Crossing.mk u v o x false, Crossing.mk U g e₂ y false}
      {(y, P, -1), (O, o, -1), (v, V, 0), (w, u, -1), (e₁, e₃, 0), (e₃, e₂, 1)})
    (Crossing.mk l w x e₁ true) (Crossing.mk g w x e₁ true) g l (by neq) (by fresh)
    (.inl rfl) (by ren) _ (.inl rfl)).symm.of_eq (by codeq) rfl).trans ?_
  -- cancel the other pair, with the turn on the under strand
  refine ((uAnti_aux (pl R {Crossing.mk U g e₂ y false}
      {(y, P, -1), (O, o, -1), (e₃, e₂, 1)}) o e₃ g V x e₁ l v w u k₁ k₂ k₃ k₄ k₅ k₆ k₇
      ?_ ?_ ?_).of_eq (by codeq) rfl).trans ?_
  · simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]; fresh
  · simp only [List.mem_cons, List.not_mem_nil, or_false, List.nodup_cons, not_or,
      List.nodup_nil, and_true, not_false_eq_true]; neq
  · simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]; neq
  -- collect the turns
  refine ((mrg (pl R {Crossing.mk U g e₂ y false} {(y, P, -1), (e₃, e₂, 1), (g, V, -1)})
    O o e₃ (-1) 0 (-1) (by norm_num) (by fresh) (by neq) (by neq)).of_eq (by codeq) rfl).trans ?_
  refine ((mrg (pl R {Crossing.mk U g e₂ y false} {(y, P, -1), (g, V, -1)})
    O e₃ e₂ (-1) 1 0 (by norm_num) (by fresh) (by neq) (by neq)).of_eq (by codeq) rfl).trans ?_
  exact (absorbX (pl R 0 {(y, P, -1), (g, V, -1)})
    (Crossing.mk U g e₂ y false) (Crossing.mk U g O y false) O e₂ (by neq) (by fresh)
    (.inr (.inr (.inl rfl))) (by ren) _ (.inl rfl)).of_eq (by codeq) (by codeq)

/-! ### Spare edges -/

omit [Fintype E] [DecidableEq E] in
theorem occurs_map_inl {F : Type u} (R : Code E) (z : E ⊕ F) :
    (R.map Sum.inl).Occurs z ↔ ∃ e, R.Occurs e ∧ Sum.inl e = z := by
  constructor
  · rintro (⟨x, hx, h⟩ | ⟨j, hj, h⟩)
    · obtain ⟨x, hx', rfl⟩ := Multiset.mem_map.1 hx
      rcases h with h | h | h | h
      exacts [⟨_, .inl ⟨x, hx', .inl rfl⟩, h⟩, ⟨_, .inl ⟨x, hx', .inr (.inl rfl)⟩, h⟩,
        ⟨_, .inl ⟨x, hx', .inr (.inr (.inl rfl))⟩, h⟩,
        ⟨_, .inl ⟨x, hx', .inr (.inr (.inr rfl))⟩, h⟩]
    · obtain ⟨j, hj', rfl⟩ := Multiset.mem_map.1 hj
      rcases h with h | h
      exacts [⟨_, .inr ⟨j, hj', .inl rfl⟩, h⟩, ⟨_, .inr ⟨j, hj', .inr rfl⟩, h⟩]
  · rintro ⟨e, ⟨x, hx, h⟩ | ⟨j, hj, h⟩, rfl⟩
    · refine .inl ⟨_, Multiset.mem_map_of_mem _ hx, ?_⟩
      rcases h with h | h | h | h <;> simp [Crossing.map, Crossing.Mentions, h]
    · refine .inr ⟨_, Multiset.mem_map_of_mem _ hj, ?_⟩
      rcases h with h | h <;> simp [h]

/-- `n` spare edges may be used in a derivation. -/
theorem spare (n : ℕ) {D D' : Code E}
    (h : ReidemeisterEquiv ⟨E ⊕ ULift.{u} (Fin n), D.map Sum.inl⟩
      ⟨E ⊕ ULift.{u} (Fin n), D'.map Sum.inl⟩) : ReidemeisterEquiv ⟨E, D⟩ ⟨E, D'⟩ :=
  (ReidemeisterEquiv.of_move (Move.embed Function.Embedding.inl D)).trans
    (h.trans (ReidemeisterEquiv.of_move (Move.embed Function.Embedding.inl D')).symm)

end Slide

/-- The slide of `t` turns past a crossing of sign `s`, from the edges `u, o` in front of it to
the edges `u', o'` behind it. -/
def Slides (s : Bool) (t : ℤ) : Prop :=
  ∀ (E : Type u) [Fintype E] [DecidableEq E] (R : Code E) (U V O P u o u' o' : E),
    (∀ z ∈ [u, o, u', o'], ¬ R.Occurs z) → [u, o, u', o'].Nodup →
    (∀ z ∈ [u, o, u', o'], ∀ b ∈ [U, V, O, P], z ≠ b) →
    ReidemeisterEquiv ⟨E, R + cd {⟨u, V, o, P, s⟩} {(U, u, t), (O, o, t)}⟩
      ⟨E, R + cd {⟨U, u', O, o', s⟩} {(u', V, t), (o', P, t)}⟩

/-- `neq` after unfolding lists. -/
local macro "lneq" : tactic => `(tactic| (
  simp only [List.mem_cons, List.not_mem_nil, or_false, List.nodup_cons, not_or,
    List.nodup_nil, and_true, not_false_eq_true, forall_eq_or_imp, forall_eq, ne_eq]
  neq))

/-- `fresh` after unfolding lists. -/
local macro "lfresh" : tactic => `(tactic| (
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
  fresh))

/-- Freshness of the edges of `E ⊕ Fin n`, from the freshness hypotheses in `E`. -/
local macro "sumfresh" : tactic => `(tactic| (
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq, ne_eq,
    List.nodup_cons, not_or, List.nodup_nil, occurs_map_inl, Sum.inl.injEq, Sum.inr.injEq,
    reduceCtorEq, ULift.up.injEq, Fin.reduceEq, and_false, exists_false, not_false_eq_true,
    exists_eq_right, and_true, true_and]
  neq))

/-- The image of a listed code in `E ⊕ Fin n`. -/
local macro "sumcode" : tactic => `(tactic| (
  refine code_ext ?_ ?_ <;> simp [cd, Code.map, Crossing.map, ofXs, ofJs]))

/-- `slide_aux` without the auxiliary edges. -/
theorem slides_neg_one : Slides.{u} false (-1) := by
  intro E _ _ R U V O P u o u' o' hR hd hb
  unpack hR hd hb
  refine spare 14 ?_
  refine (slide_aux (R.map (Sum.inl : E → E ⊕ ULift.{u} (Fin 14))) (.inl U) (.inl V) (.inl O)
    (.inl P) (.inl u) (.inl o) (.inr ⟨0⟩) (.inr ⟨1⟩) (.inr ⟨2⟩) (.inl o') (.inl u') (.inr ⟨3⟩)
    (.inr ⟨4⟩) (.inr ⟨5⟩) (.inr ⟨6⟩) (.inr ⟨7⟩) (.inr ⟨8⟩) (.inr ⟨9⟩) (.inr ⟨10⟩) (.inr ⟨11⟩)
    (.inr ⟨12⟩) (.inr ⟨13⟩) (by sumfresh) (by sumfresh) (by sumfresh)).of_eq
      (by sumcode) (by sumcode)

/-- No turn: only the edges are renamed. -/
theorem slides_zero (s : Bool) : Slides.{u} s 0 := by
  intro E _ _ R U V O P u o u' o' hR hd hb
  unpack hR hd hb
  refine ((absorbX (pl R 0 {(O, o, 0)}) (Crossing.mk u V o P s) (Crossing.mk U V o P s) U u
    (by neq) (by fresh) (.inl rfl) (by ren) _ (.inl rfl)).of_eq (by codeq) rfl).trans ?_
  refine ((absorbX (pl R 0 0) (Crossing.mk U V o P s) (Crossing.mk U V O P s) O o
    (by neq) (by fresh) (.inr (.inr (.inl rfl))) (by ren) _ (.inl rfl)).of_eq
      (by codeq) rfl).trans ?_
  refine ((absorbX (pl R 0 0) (Crossing.mk U u' O P s) (Crossing.mk U V O P s) V u'
    (by neq) (by fresh) (.inr (.inl rfl)) (by ren) _ (.inr rfl)).symm.of_eq
      (by codeq) rfl).trans ?_
  exact (absorbX (pl R 0 {(u', V, 0)}) (Crossing.mk U u' O o' s) (Crossing.mk U u' O P s) P o'
    (by neq) (by fresh) (.inr (.inr (.inr rfl))) (by ren) _ (.inr rfl)).symm.of_eq
      (by codeq) (by codeq)

/-- Slides compose. -/
theorem slides_add {s : Bool} {t t' : ℤ} (h : Slides.{u} s t) (h' : Slides.{u} s t') :
    Slides.{u} s (t + t') := by
  have key : ∀ (E : Type u) [Fintype E] [DecidableEq E] (R : Code E)
      (U V O P u o u' o' m n w z : E), (∀ y ∈ [u, o, u', o', m, n, w, z], ¬ R.Occurs y) →
      [u, o, u', o', m, n, w, z].Nodup →
      (∀ y ∈ [u, o, u', o', m, n, w, z], ∀ b ∈ [U, V, O, P], y ≠ b) →
      ReidemeisterEquiv ⟨E, R + cd {⟨u, V, o, P, s⟩} {(U, u, t + t'), (O, o, t + t')}⟩
        ⟨E, R + cd {⟨U, u', O, o', s⟩} {(u', V, t + t'), (o', P, t + t')}⟩ := by
    intro E _ _ R U V O P u o u' o' m n w z hR hd hb
    unpack hR hd hb
    refine ((mrg (pl R {Crossing.mk u V o P s} {(O, o, t + t')}) U m u t t' _ rfl
      (by fresh) (by neq) (by neq)).symm.of_eq (by codeq) rfl).trans ?_
    refine ((mrg (pl R {Crossing.mk u V o P s} {(U, m, t), (m, u, t')}) O n o t t' _ rfl
      (by fresh) (by neq) (by neq)).symm.of_eq (by codeq) rfl).trans ?_
    refine ((h' E (pl R 0 {(U, m, t), (O, n, t)}) m V n P u o w z (by lfresh) (by lneq)
      (by lneq)).of_eq (by codeq) rfl).trans ?_
    refine ((h E (pl R 0 {(w, V, t'), (z, P, t')}) U w O z m n u' o' (by lfresh) (by lneq)
      (by lneq)).of_eq (by codeq) rfl).trans ?_
    refine ((mrg (pl R {Crossing.mk U u' O o' s} {(z, P, t'), (o', z, t)}) u' w V t t' _ rfl
      (by fresh) (by neq) (by neq)).of_eq (by codeq) rfl).trans ?_
    exact (mrg (pl R {Crossing.mk U u' O o' s} {(u', V, t + t')}) o' z P t t' _ rfl
      (by fresh) (by neq) (by neq)).of_eq (by codeq) (by codeq)
  intro E _ _ R U V O P u o u' o' hR hd hb
  unpack hR hd hb
  refine spare 4 ?_
  exact (key _ (R.map (Sum.inl : E → E ⊕ ULift.{u} (Fin 4))) (.inl U) (.inl V) (.inl O)
    (.inl P) (.inl u) (.inl o) (.inl u') (.inl o') (.inr ⟨0⟩) (.inr ⟨1⟩) (.inr ⟨2⟩) (.inr ⟨3⟩)
    (by sumfresh) (by sumfresh) (by sumfresh)).of_eq (by sumcode) (by sumcode)

/-- A slide undone is a slide of the opposite turn. -/
theorem slides_neg {s : Bool} {t : ℤ} (h : Slides.{u} s t) : Slides.{u} s (-t) := by
  have key : ∀ (E : Type u) [Fintype E] [DecidableEq E] (R : Code E)
      (U V O P u o u' o' m n w z : E), (∀ y ∈ [u, o, u', o', m, n, w, z], ¬ R.Occurs y) →
      [u, o, u', o', m, n, w, z].Nodup →
      (∀ y ∈ [u, o, u', o', m, n, w, z], ∀ b ∈ [U, V, O, P], y ≠ b) →
      ReidemeisterEquiv ⟨E, R + cd {⟨u, V, o, P, s⟩} {(U, u, -t), (O, o, -t)}⟩
        ⟨E, R + cd {⟨U, u', O, o', s⟩} {(u', V, -t), (o', P, -t)}⟩ := by
    intro E _ _ R U V O P u o u' o' m n w z hR hd hb
    unpack hR hd hb
    refine ((absorbX (pl R 0 {(U, u, -t), (O, o, -t)}) (Crossing.mk u w o P s)
      (Crossing.mk u V o P s) V w (by neq) (by fresh) (.inr (.inl rfl)) (by ren) _
      (.inr rfl)).symm.of_eq (by codeq) rfl).trans ?_
    refine ((absorbX (pl R 0 {(U, u, -t), (O, o, -t), (w, V, 0)}) (Crossing.mk u w o z s)
      (Crossing.mk u w o P s) P z (by neq) (by fresh) (.inr (.inr (.inr rfl))) (by ren) _
      (.inr rfl)).symm.of_eq (by codeq) rfl).trans ?_
    refine ((mrg (pl R {Crossing.mk u w o z s} {(U, u, -t), (O, o, -t), (z, P, 0)}) w u' V
      t (-t) 0 (add_neg_cancel t) (by fresh) (by neq) (by neq)).symm.of_eq
        (by codeq) rfl).trans ?_
    refine ((mrg (pl R {Crossing.mk u w o z s} {(U, u, -t), (O, o, -t), (w, u', t), (u', V, -t)})
      z o' P t (-t) 0 (add_neg_cancel t) (by fresh) (by neq) (by neq)).symm.of_eq
        (by codeq) rfl).trans ?_
    refine ((h E (pl R 0 {(U, u, -t), (O, o, -t), (u', V, -t), (o', P, -t)}) u u' o o' m n w z
      (by lfresh) (by lneq) (by lneq)).symm.of_eq (by codeq) rfl).trans ?_
    refine ((mrg (pl R {Crossing.mk m u' n o' s} {(O, o, -t), (o, n, t), (u', V, -t), (o', P, -t)})
      U u m (-t) t 0 (neg_add_cancel t) (by fresh) (by neq) (by neq)).of_eq
        (by codeq) rfl).trans ?_
    refine ((mrg (pl R {Crossing.mk m u' n o' s} {(U, m, 0), (u', V, -t), (o', P, -t)})
      O o n (-t) t 0 (neg_add_cancel t) (by fresh) (by neq) (by neq)).of_eq
        (by codeq) rfl).trans ?_
    refine ((absorbX (pl R 0 {(O, n, 0), (u', V, -t), (o', P, -t)}) (Crossing.mk m u' n o' s)
      (Crossing.mk U u' n o' s) U m (by neq) (by fresh) (.inl rfl) (by ren) _
      (.inl rfl)).of_eq (by codeq) rfl).trans ?_
    exact (absorbX (pl R 0 {(u', V, -t), (o', P, -t)}) (Crossing.mk U u' n o' s)
      (Crossing.mk U u' O o' s) O n (by neq) (by fresh) (.inr (.inr (.inl rfl))) (by ren) _
      (.inl rfl)).of_eq (by codeq) (by codeq)
  intro E _ _ R U V O P u o u' o' hR hd hb
  unpack hR hd hb
  refine spare 4 ?_
  exact (key _ (R.map (Sum.inl : E → E ⊕ ULift.{u} (Fin 4))) (.inl U) (.inl V) (.inl O)
    (.inl P) (.inl u) (.inl o) (.inl u') (.inl o') (.inr ⟨0⟩) (.inr ⟨1⟩) (.inr ⟨2⟩) (.inr ⟨3⟩)
    (by sumfresh) (by sumfresh) (by sumfresh)).of_eq (by sumcode) (by sumcode)

/-- The slide past a positive crossing, from the slide past a negative one. -/
theorem slides_true {t : ℤ} (h : Slides.{u} false t) : Slides.{u} true t := by
  have key : ∀ (E : Type u) [Fintype E] [DecidableEq E] (R : Code E)
      (U V O P u o u' o' m n w z : E), (∀ y ∈ [u, o, u', o', m, n, w, z], ¬ R.Occurs y) →
      [u, o, u', o', m, n, w, z].Nodup →
      (∀ y ∈ [u, o, u', o', m, n, w, z], ∀ b ∈ [U, V, O, P], y ≠ b) →
      ReidemeisterEquiv ⟨E, R + cd {⟨u, V, o, P, true⟩} {(U, u, t), (O, o, t)}⟩
        ⟨E, R + cd {⟨U, u', O, o', true⟩} {(u', V, t), (o', P, t)}⟩ := by
    intro E _ _ R U V O P u o u' o' m n w z hR hd hb
    unpack hR hd hb
    refine ((mrg (pl R {Crossing.mk u V o P true} {(O, o, t)}) U m u 0 t _ (zero_add t)
      (by fresh) (by neq) (by neq)).symm.of_eq (by codeq) rfl).trans ?_
    refine ((mrg (pl R {Crossing.mk u V o P true} {(U, m, 0), (m, u, t)}) O n o 0 t _ (zero_add t)
      (by fresh) (by neq) (by neq)).symm.of_eq (by codeq) rfl).trans ?_
    refine (step (Move.r2par (pl R {Crossing.mk u V o P true} {(m, u, t), (n, o, t)})
      O n U m o' u' true (by fresh) (by fresh) (by neq) (by fresh)) (by codeq) rfl).trans ?_
    refine ((h E (pl R {Crossing.mk u V o P true, Crossing.mk U u' O o' true} 0)
      u' u o' o w z m n (by lfresh) (by lneq) (by lneq)).symm.of_eq (by codeq) rfl).trans ?_
    refine (step' (Move.r2par (pl R {Crossing.mk U u' O o' true} {(u', w, t), (o', z, t)})
      z P w V o u false (by fresh) (by fresh) (by neq) (by fresh)) (by codeq) rfl).trans ?_
    refine ((mrg (pl R {Crossing.mk U u' O o' true} {(o', z, t), (z, P, 0)}) u' w V t 0 _
      (add_zero t) (by fresh) (by neq) (by neq)).of_eq (by codeq) rfl).trans ?_
    exact (mrg (pl R {Crossing.mk U u' O o' true} {(u', V, t)}) o' z P t 0 _
      (add_zero t) (by fresh) (by neq) (by neq)).of_eq (by codeq) (by codeq)
  intro E _ _ R U V O P u o u' o' hR hd hb
  unpack hR hd hb
  refine spare 4 ?_
  exact (key _ (R.map (Sum.inl : E → E ⊕ ULift.{u} (Fin 4))) (.inl U) (.inl V) (.inl O)
    (.inl P) (.inl u) (.inl o) (.inl u') (.inl o') (.inr ⟨0⟩) (.inr ⟨1⟩) (.inr ⟨2⟩) (.inr ⟨3⟩)
    (by sumfresh) (by sumfresh) (by sumfresh)).of_eq (by sumcode) (by sumcode)

/-- The slide for either sign and any number of turns. -/
theorem slides (s : Bool) (t : ℤ) : Slides.{u} s t := by
  have h₁ : Slides.{u} false 1 := by simpa using slides_neg slides_neg_one
  have hf : ∀ t : ℤ, Slides.{u} false t := fun t => by
    induction t using Int.induction_on with
    | zero => exact slides_zero _
    | succ n ih => exact slides_add ih h₁
    | pred n ih => exact slides_add ih slides_neg_one
  cases s
  exacts [hf t, slides_true (hf t)]

/-- `Slides` with the same new edges on both sides. -/
theorem slide_same {E : Type u} [Fintype E] [DecidableEq E] (R : Code E)
    (U V O P u o u' o' : E) (s : Bool) (t : ℤ) (hR : ∀ z ∈ [u, o, u', o'], ¬ R.Occurs z)
    (hd : [u, o, u', o'].Nodup) (hb : ∀ z ∈ [u, o, u', o'], ∀ b ∈ [U, V, O, P], z ≠ b) :
    ReidemeisterEquiv ⟨E, R + cd {⟨u, V, o, P, s⟩} {(U, u, t), (O, o, t)}⟩
      ⟨E, R + cd {⟨U, u, O, o, s⟩} {(u, V, t), (o, P, t)}⟩ := by
  refine (slides s t E R U V O P u o u' o' hR hd hb).trans ?_
  unpack hR hd hb
  refine ((mrg (pl R {Crossing.mk U u' O o' s} {(o', P, t)}) u' u V 0 t _ (zero_add t)
    (by fresh) (by neq) (by neq)).symm.of_eq (by codeq) rfl).trans ?_
  refine ((mrg (pl R {Crossing.mk U u' O o' s} {(u', u, 0), (u, V, t)}) o' o P 0 t _ (zero_add t)
    (by fresh) (by neq) (by neq)).symm.of_eq (by codeq) rfl).trans ?_
  refine ((absorbX (pl R 0 {(u, V, t), (o', o, 0), (o, P, t)}) (Crossing.mk U u' O o' s)
    (Crossing.mk U u O o' s) u u' (by neq) (by fresh) (.inr (.inl rfl)) (by ren) _
    (.inr rfl)).of_eq (by codeq) rfl).trans ?_
  exact (absorbX (pl R 0 {(u, V, t), (o, P, t)}) (Crossing.mk U u O o' s)
    (Crossing.mk U u O o s) o o' (by neq) (by fresh) (.inr (.inr (.inr rfl))) (by ren) _
    (.inr rfl)).of_eq (by codeq) (by codeq)

/-- **Turn slide.** A full turn of the neighbourhood of a crossing: `t` turns move from both
incoming edges onto both outgoing edges. It follows from `r1`, `r2par`, `r2anti`, `r3` and the
join moves. -/
theorem _root_.PLDiagram.ReidemeisterEquiv.slide {E : Type u} [Fintype E] [DecidableEq E]
    (R : Code E) (uin uout oin oout e f : E) (s : Bool) (t : ℤ) (he : ¬ R.Occurs e)
    (hf : ¬ R.Occurs f)
    (hef : e ≠ f) (hbd : ∀ x ∈ ({uin, uout, oin, oout} : Set E), x ≠ e ∧ x ≠ f) :
    ReidemeisterEquiv
      ⟨E, R + (Code.ofXs {⟨e, uout, f, oout, s⟩} + Code.ofJs {(uin, e, t), (oin, f, t)})⟩
      ⟨E, R + (Code.ofXs {⟨uin, e, oin, f, s⟩} + Code.ofJs {(e, uout, t), (f, oout, t)})⟩ := by
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff, forall_eq_or_imp, forall_eq, ne_eq] at hbd
  casesm* _ ∧ _
  refine spare 2 ?_
  exact (slide_same (R.map (Sum.inl : E → E ⊕ ULift.{u} (Fin 2))) (.inl uin) (.inl uout)
    (.inl oin) (.inl oout) (.inl e) (.inl f) (.inr ⟨0⟩) (.inr ⟨1⟩) s t (by sumfresh)
    (by sumfresh) (by sumfresh)).of_eq (by sumcode) (by sumcode)

end TurnSlide

end PLDiagram

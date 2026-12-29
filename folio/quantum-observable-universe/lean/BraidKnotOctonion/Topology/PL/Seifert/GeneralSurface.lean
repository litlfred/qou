/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.SurfaceDiagram
import BraidKnotOctonion.Topology.PL.Seifert.MeetsOpen
import BraidKnotOctonion.Topology.PL.GeneralPosition
import BraidKnotOctonion.Topology.PL.ConnectedSum.Carry

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

/-!
# Every connected Seifert surface can be moved to general position

A small move of the vertices of a Seifert surface gives a Seifert surface with the same triangles, whose boundary is Δ-equivalent to the first boundary
(`exists_moved`). Near each choice of the positions there is one in general position over the plane (`exists_genericPos`). So each connected
Seifert surface with boundary has the same Euler characteristic as one in general position, with a boundary of the same type
(`exists_generic`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set MathlibExt.LinkDiagram PolygonalLink

/-! ## Positions in general position -/

section Poly

variable {V : Type*} [Fintype V] [DecidableEq V]

open MvPolynomial

/-- The coordinate `c` of the vertex `v`. -/
private noncomputable def x' (v : V) (c : Fin 3) : MvPolynomial (V × Fin 3) ℝ := X (v, c)

private noncomputable def l₁ (a b : V) : MvPolynomial (V × Fin 3) ℝ := -(x' b 1 - x' a 1)
private noncomputable def l₂ (a b : V) : MvPolynomial (V × Fin 3) ℝ := x' b 0 - x' a 0
private noncomputable def l₀ (a b : V) : MvPolynomial (V × Fin 3) ℝ := (x' b 1 - x' a 1) * x' a 0 - (x' b 0 - x' a 0) * x' a 1

private noncomputable def collPoly (a b c : V) : MvPolynomial (V × Fin 3) ℝ := l₁ a b * x' c 0 + l₂ a b * x' c 1 + l₀ a b

private noncomputable def triplePoly (a b c d e f : V) : MvPolynomial (V × Fin 3) ℝ :=
  l₁ a b * (l₂ c d * l₀ e f - l₀ c d * l₂ e f) - l₂ a b * (l₁ c d * l₀ e f - l₀ c d * l₁ e f) + l₀ a b * (l₁ c d * l₂ e f - l₂ c d * l₁ e f)

private lemma eval_coll (g : V → Fin 3 → ℝ) (a b c : V) :
    eval (fun p : V × Fin 3 => g p.1 p.2) (collPoly a b c) = side (pr (g a)) (pr (g b)) (pr (g c)) := by
  simp only [collPoly, l₁, l₂, l₀, x', map_add, map_mul, map_sub, map_neg, eval_X, side, pr_apply]; ring

private lemma eval_triple (g : V → Fin 3 → ℝ) {a b c d e f : V} {x : ℝ × ℝ} (h1 : side (pr (g a)) (pr (g b)) x = 0)
    (h2 : side (pr (g c)) (pr (g d)) x = 0) (h3 : side (pr (g e)) (pr (g f)) x = 0) :
    eval (fun p : V × Fin 3 => g p.1 p.2) (triplePoly a b c d e f) = 0 := by
  simp only [triplePoly, l₁, l₂, l₀, x', map_add, map_mul, map_sub, map_neg, eval_X]
  simp only [side, pr_apply] at h1 h2 h3
  have e1 : (g b 1 - g a 1) * g a 0 - (g b 0 - g a 0) * g a 1 = (g b 1 - g a 1) * x.1 - (g b 0 - g a 0) * x.2 := by linear_combination h1
  have e2 : (g d 1 - g c 1) * g c 0 - (g d 0 - g c 0) * g c 1 = (g d 1 - g c 1) * x.1 - (g d 0 - g c 0) * x.2 := by linear_combination h2
  have e3 : (g f 1 - g e 1) * g e 0 - (g f 0 - g e 0) * g e 1 = (g f 1 - g e 1) * x.1 - (g f 0 - g e 0) * x.2 := by linear_combination h3
  rw [e1, e2, e3]; ring

/-- **Near each choice of positions there is one in general position over the plane.** -/
theorem exists_genericPos (g₀ : V → Fin 3 → ℝ) {δ : ℝ} (hδ : 0 < δ) : ∃ g : V → Fin 3 → ℝ, (∀ v, ‖g v - g₀ v‖ ≤ δ) ∧
    (∀ a b c, a ≠ b → a ≠ c → b ≠ c → side (pr (g a)) (pr (g b)) (pr (g c)) ≠ 0) ∧
    ∀ a b c d e f : V, [a, b, c, d, e, f].Nodup → ∀ x, x ∈ segment ℝ (pr (g a)) (pr (g b)) →
      x ∈ segment ℝ (pr (g c)) (pr (g d)) → x ∉ segment ℝ (pr (g e)) (pr (g f)) := by
  let I := {q : V × V × V // q.1 ≠ q.2.1 ∧ q.1 ≠ q.2.2 ∧ q.2.1 ≠ q.2.2} ⊕
    {q : V × V × V × V × V × V // [q.1, q.2.1, q.2.2.1, q.2.2.2.1, q.2.2.2.2.1, q.2.2.2.2.2].Nodup}
  let Q : I → MvPolynomial (V × Fin 3) ℝ := Sum.elim (fun q => collPoly q.1.1 q.1.2.1 q.1.2.2)
    fun q => triplePoly q.1.1 q.1.2.1 q.1.2.2.1 q.1.2.2.2.1 q.1.2.2.2.2.1 q.1.2.2.2.2.2
  have hQ : ∀ i ∈ (Finset.univ : Finset I), Q i ≠ 0 := by
    rintro (⟨⟨a, b, c⟩, hi⟩ | ⟨⟨a, b, c, d, e, f⟩, hn⟩) - h0
    · obtain ⟨h1, h2, h3⟩ : a ≠ b ∧ a ≠ c ∧ b ≠ c := hi
      have := congrArg (eval fun p : V × Fin 3 => if p.2 = 0 then (if p.1 = b then (1 : ℝ) else 0) else if p.1 = c then 1 else 0) h0
      rw [map_zero] at this
      simp only [Q, Sum.elim_inl, collPoly, l₁, l₂, l₀, x', map_add, map_mul, map_sub, map_neg, eval_X, one_ne_zero, if_true, if_false,
        if_pos rfl, if_neg h1, if_neg h2, if_neg h3, if_neg h3.symm] at this
      norm_num at this
    · simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, not_or, not_false_eq_true, List.nodup_nil, and_true] at hn
      obtain ⟨⟨n1, n2, n3, n4, n5⟩, ⟨n6, n7, n8, n9⟩, ⟨n10, n11, n12⟩, ⟨n13, n14⟩, n15⟩ := hn
      have := congrArg (eval fun p : V × Fin 3 => if p.2 = 0 then (if p.1 = b ∨ p.1 = e then (1 : ℝ) else 0) else if p.1 = d ∨ p.1 = f then 1 else 0) h0
      rw [map_zero] at this
      simp only [Q, Sum.elim_inr, triplePoly, l₁, l₂, l₀, x', map_add, map_mul, map_sub, map_neg, eval_X, one_ne_zero, if_true, if_false,
        n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, Ne.symm n1, Ne.symm n2, Ne.symm n3, Ne.symm n4, Ne.symm n5, Ne.symm n6,
        Ne.symm n7, Ne.symm n8, Ne.symm n9, Ne.symm n10, Ne.symm n11, Ne.symm n12, Ne.symm n13, Ne.symm n14, Ne.symm n15, or_false, false_or, true_or,
        or_true, if_true, if_false] at this
      norm_num at this
  obtain ⟨y, hy, hne⟩ := exists_forall_eval_ne_zero_near_field Finset.univ Q hQ (fun p => g₀ p.1 p.2) hδ
  refine ⟨fun v c => y (v, c), fun v => ?_, fun a b c h1 h2 h3 h => ?_, fun a b c d e f hn x h1 h2 h3 => ?_⟩
  · rw [pi_norm_le_iff_of_nonneg hδ.le]
    exact fun c => (hy (v, c)).le
  · refine hne (Sum.inl ⟨(a, b, c), h1, h2, h3⟩) (Finset.mem_univ _) ?_
    exact (eval_coll (fun v c => y (v, c)) a b c).trans h
  · refine hne (Sum.inr ⟨(a, b, c, d, e, f), hn⟩) (Finset.mem_univ _) ?_
    exact eval_triple (fun v c => y (v, c)) (SeifertSurface.Generic.side_segment h1) (SeifertSurface.Generic.side_segment h2)
      (SeifertSurface.Generic.side_segment h3)

end Poly

namespace SeifertSurface

variable {L : PolygonalLink ℝ (Fin 3 → ℝ)} (S : SeifertSurface L)

/-- The weight of a point of an edge. -/
private lemma isBaryOn_edge (T : S.T) (k : Fin 3) {u : ℝ} (h0 : 0 ≤ u) (h1 : u ≤ 1) :
    IsBaryOn (Finset.univ.image (S.tri T)) (fun v => (1 - u) * (if v = S.tri T k then 1 else 0) + u * if v = S.tri T (k + 1) then 1 else 0) := by
  refine ⟨fun v => ?_, ?_, fun v hv => ?_⟩
  · dsimp only; split_ifs <;> linarith
  · rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum]; simp
  · dsimp only
    rw [if_neg fun e => hv (by rw [e]; exact Finset.mem_image_of_mem _ (Finset.mem_univ k)),
      if_neg fun e => hv (by rw [e]; exact Finset.mem_image_of_mem _ (Finset.mem_univ (k + 1)))]; ring

private lemma realize_edge (g : S.V → Fin 3 → ℝ) (a b : S.V) (u : ℝ) :
    realize g (fun v => (1 - u) * (if v = a then 1 else 0) + u * if v = b then 1 else 0) = (1 - u) • g a + u • g b := by
  unfold realize
  simp only [add_smul, mul_smul, Finset.sum_add_distrib, ← Finset.smul_sum, ite_smul, one_smul, zero_smul, Finset.sum_ite_eq', Finset.sum_ite_eq,
    Finset.mem_univ, if_true]

open PolygonalLink in
/-- At the start of a boundary edge another one ends. -/
lemma Bd.prev {S : SeifertSurface L} {q : S.T × Fin 3} (h : S.Bd q.1 q.2) : ∃ q' : S.T × Fin 3, S.Bd q'.1 q'.2 ∧ S.tri q'.1 (q'.2 + 1) = S.tri q.1 q.2 := by
  obtain ⟨p, hp⟩ := exists_vtx (mem_dedges_iff.2 ⟨q, h, rfl, rfl⟩)
  obtain ⟨q', h1, -, h2⟩ := exists_dart (S := S) (L.succ.symm p)
  refine ⟨q', h1, S.pos_injective ?_⟩
  rw [h2, Equiv.apply_symm_apply]; exact (congrArg Prod.fst hp).symm

/-- **The boundary edges close up** for all positions for which the triangles meet properly. -/
theorem edgeSystem {g : S.V → Fin 3 → ℝ} (hg : ∀ i j, MeetsProperly g (Finset.univ.image (S.tri i)) (Finset.univ.image (S.tri j))) :
    EdgeSystem ℝ (fun q : {q : S.T × Fin 3 // S.Bd q.1 q.2} => g (S.tri q.1.1 q.1.2)) fun q => g (S.tri q.1.1 (q.1.2 + 1)) where
  inj := by
    rintro ⟨q, hq⟩ ⟨q', hq'⟩ u u' ⟨u0, u1⟩ ⟨u0', u1'⟩ e
    dsimp only at e
    rw [← realize_edge, ← realize_edge] at e
    have h := hg q.1 q'.1 _ _ (S.isBaryOn_edge q.1 q.2 u0 u1.le) (S.isBaryOn_edge q'.1 q'.2 u0' u1'.le) e
    have n := S.tri_ne q.1 q.2
    have n' := S.tri_ne q'.1 q'.2
    have ha := congrFun h (S.tri q.1 q.2)
    have hb := congrFun h (S.tri q.1 (q.2 + 1))
    have ha' := congrFun h (S.tri q'.1 q'.2)
    rw [if_pos rfl, if_neg n] at ha
    rw [if_neg n.symm, if_pos rfl] at hb
    rw [if_pos rfl, if_neg n'] at ha'
    by_cases h1 : S.tri q.1 q.2 = S.tri q'.1 q'.2
    · obtain rfl := Bd.unique hq hq' h1
      rw [if_pos rfl, if_neg n] at ha
      exact ⟨rfl, by linarith⟩
    · exfalso
      rw [if_neg h1] at ha
      rw [if_neg (Ne.symm h1)] at ha'
      by_cases h2 : S.tri q'.1 q'.2 = S.tri q.1 (q.2 + 1)
      · by_cases h3 : S.tri q.1 q.2 = S.tri q'.1 (q'.2 + 1)
        · exact hq q'.1 q'.2 ⟨h2, h3.symm⟩
        · rw [if_neg h3] at ha; linarith
      · rw [if_neg h2] at ha'; linarith
  ends := fun ⟨q, hq⟩ => by
    obtain ⟨q', h1, h2⟩ := Bd.next hq
    exact ⟨⟨q', h1⟩, by dsimp only; rw [h2]⟩
  starts := fun ⟨q, hq⟩ => by
    obtain ⟨q', h1, h2⟩ := Bd.prev hq
    exact ⟨⟨q', h1⟩, by dsimp only; rw [h2]⟩

/-- The surface with other positions of the vertices. -/
def move {g : S.V → Fin 3 → ℝ} (hg : ∀ i j, MeetsProperly g (Finset.univ.image (S.tri i)) (Finset.univ.image (S.tri j)))
    {L' : PolygonalLink ℝ (Fin 3 → ℝ)}
    (hL : L'.dedges = edgeSet (fun q : {q : S.T × Fin 3 // S.Bd q.1 q.2} => g (S.tri q.1.1 q.1.2)) fun q => g (S.tri q.1.1 (q.1.2 + 1))) :
    SeifertSurface L' where
  V := S.V
  T := S.T
  pos := g
  tri := S.tri
  tri_injective := S.tri_injective
  meets := hg
  coherent := S.coherent
  used := S.used
  fan := S.fan
  boundary := by
    rw [hL]
    ext e
    constructor
    · rintro ⟨⟨⟨T, k⟩, h⟩, rfl⟩
      exact ⟨T, k, rfl, fun T' l e => h T' l ⟨congrArg Prod.fst e, congrArg Prod.snd e⟩⟩
    · rintro ⟨T, k, rfl, h⟩
      exact ⟨⟨(T, k), fun T' l h' => h T' l (Prod.ext h'.1 h'.2)⟩, rfl⟩

/-- **A small move of the vertices** does not change the type of the boundary. -/
theorem exists_moved : ∃ δ > 0, ∀ g : S.V → Fin 3 → ℝ, (∀ v, ‖g v - S.pos v‖ ≤ δ) →
    ∃ (hg : ∀ i j, MeetsProperly g (Finset.univ.image (S.tri i)) (Finset.univ.image (S.tri j))) (L' : PolygonalLink ℝ (Fin 3 → ℝ))
      (_ : L'.dedges = edgeSet (fun q : {q : S.T × Fin 3 // S.Bd q.1 q.2} => g (S.tri q.1.1 q.1.2)) fun q => g (S.tri q.1.1 (q.1.2 + 1))),
      DeltaEquiv L L' := by
  have h : ∀ q : S.T × S.T, ∃ δ > 0, ∀ g : S.V → Fin 3 → ℝ, (∀ v, ‖g v - S.pos v‖ ≤ δ) →
      MeetsProperly g (Finset.univ.image (S.tri q.1)) (Finset.univ.image (S.tri q.2)) := fun q => (S.meets q.1 q.2).exists_near
  choose δ hδ hm using h
  obtain ⟨δ₀, h0, h1⟩ : ∃ δ₀ > 0, ∀ q, δ₀ ≤ δ q := by
    rcases isEmpty_or_nonempty (S.T × S.T) with he | he
    · exact ⟨1, one_pos, fun q => he.elim q⟩
    · obtain ⟨q₀, hq₀⟩ := Finite.exists_min δ
      exact ⟨δ q₀, hδ q₀, hq₀⟩
  have good : ∀ g : S.V → Fin 3 → ℝ, (∀ v, ‖g v - S.pos v‖ ≤ δ₀) → ∀ i j, MeetsProperly g (Finset.univ.image (S.tri i)) (Finset.univ.image (S.tri j)) :=
    fun g hg i j => hm (i, j) g fun v => (hg v).trans (h1 _)
  refine ⟨δ₀, h0, fun g hg => ⟨good g hg, ?_⟩⟩
  obtain ⟨L', hL'⟩ := (S.edgeSystem (good g hg)).exists_link
  refine ⟨L', hL', ?_⟩
  -- the straight path
  let G : unitInterval → S.V → Fin 3 → ℝ := fun x v => S.pos v + x.1 • (g v - S.pos v)
  have hG : ∀ x v, ‖G x v - S.pos v‖ ≤ δ₀ := fun x v => by
    change ‖S.pos v + x.1 • (g v - S.pos v) - S.pos v‖ ≤ δ₀
    rw [add_sub_cancel_left, norm_smul, Real.norm_eq_abs, abs_of_nonneg x.2.1]
    exact (mul_le_of_le_one_left (norm_nonneg _) x.2.2).trans (hg v)
  have G0 : G 0 = S.pos := by funext v; simp [G]
  have G1 : G 1 = g := by funext v; simp [G]
  refine EdgeSystem.deltaEquiv_of_straight (fun x (q : {q : S.T × Fin 3 // S.Bd q.1 q.2}) => G x (S.tri q.1.1 q.1.2))
    (fun x q => G x (S.tri q.1.1 (q.1.2 + 1))) (fun q => ⟨_, _, fun x => rfl⟩) (fun q => ⟨_, _, fun x => rfl⟩)
    (fun x => S.edgeSystem (good _ (hG x))) ?_ ?_
  · (try dsimp only)
    rw [G0]
    ext e
    rw [S.boundary]
    constructor
    · rintro ⟨T, k, rfl, h⟩
      exact ⟨⟨(T, k), fun T' l h' => h T' l (Prod.ext h'.1 h'.2)⟩, rfl⟩
    · rintro ⟨⟨⟨T, k⟩, h⟩, rfl⟩
      exact ⟨T, k, rfl, fun T' l e => h T' l ⟨congrArg Prod.fst e, congrArg Prod.snd e⟩⟩
  · (try dsimp only); rw [G1]; exact hL'

/-- **Every connected Seifert surface with boundary can be moved to general position.** -/
theorem exists_generic (hc : S.Connected) (hL : L.dedges.Nonempty) : ∃ (L' : PolygonalLink ℝ (Fin 3 → ℝ)) (S' : SeifertSurface L'),
    DeltaEquiv L L' ∧ S'.Generic ∧ S'.Connected ∧ L'.dedges.Nonempty ∧ S'.euler = S.euler := by
  obtain ⟨δ, hδ, h⟩ := S.exists_moved
  obtain ⟨g, h1, h2, h3⟩ := exists_genericPos S.pos hδ
  obtain ⟨hg, L', hL', he⟩ := h g h1
  have hne : L'.dedges.Nonempty := by
    obtain ⟨e, he⟩ := hL
    rw [S.boundary] at he
    obtain ⟨T, k, -, h⟩ := he
    rw [hL']
    exact ⟨_, ⟨(T, k), fun T' l h' => h T' l (Prod.ext h'.1 h'.2)⟩, rfl⟩
  have hc' : (S.move hg hL').Connected := hc
  exact ⟨L', S.move hg hL', he, ⟨fun _ _ hT => hc'.apart hne hT, h2, h3⟩, hc', hne, rfl⟩

end SeifertSurface

end QOU.MathlibExt.PL

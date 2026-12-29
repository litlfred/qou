import QOU.Transcendental.SimplexGluing.FanClosed
import QOU.Transcendental.SimplexGluing.QuotientModel
import QOU.Transcendental.SimplexGluing.StrandClosed
import QOU.Transcendental.SimplexGluing.ZipFormula

/-!
# SimplexGluing: folding the curves of a surface, or collapsing them

* `IsFan.exists_zip_homeo`: let the compact surface `A` be cut into strips along a family of closed curves. Form
  `A × [0, 1]`, with the strands over the corners in one class and any closed identification `D` at the top. It makes
  no difference whether, at the bottom, each strip is folded onto its partner or each curve is collapsed to a point.
  The homeomorphism takes the strands to the strands.

Archimedean step: T3 `IsFan.exists_zip_homeo`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- **Folding the curves at the bottom is the same as collapsing them.** -/
theorem IsFan.exists_zip_homeo {A I : Type*} [TopologicalSpace A] [CompactSpace A] [T2Space A] [Finite I]
    {C : A → Prop} {E : I → ℝ → ℝ → A} {b : I → I} {dead : I → ℝ → Prop} (h : IsFan C E b dead)
    (hC : IsClosed {z | C z}) (hE : ∀ i, Continuous fun p : ℝ × ℝ => E i p.1 p.2) {D : Setoid A}
    (hD : IsClosed {p : A × A | D p.1 p.2}) :
    ∃ e : Quotient (strandSetoid (R := ℝ) C h.collapse D) ≃ Quotient (strandSetoid (R := ℝ) C h.fold D),
      Continuous e ∧ Continuous e.symm ∧ ∀ x y, e (Quotient.mk _ x) = Quotient.mk _ y →
        (OnStrand C h.collapse D x ↔ OnStrand C h.fold D y) := by
  obtain ⟨ξ, σ, cξ, cσ, Z, Zs⟩ := exists_zip_maps
  let J := Icc (0 : ℝ) 1
  let π : (Σ _ : I, J × J × J) → Under fun _ : A => (1 : ℝ) := fun q =>
    ⟨(E q.1 q.2.1.1 q.2.2.1.1, q.2.2.2.1), q.2.2.2.2⟩
  let ψ : (Σ _ : I, J × J × J) → Under fun _ : A => (1 : ℝ) := fun q =>
    ⟨(E q.1 q.2.1.1 (ξ q.2.2.1.1 q.2.2.2.1), σ q.2.2.1.1 q.2.2.2.1),
      (Z _ _ q.2.2.1.2.1 q.2.2.1.2.2 q.2.2.2.2.1 q.2.2.2.2.2).1.2.2⟩
  have c1 : Continuous fun q : J × J × J => q.1.1 := continuous_subtype_val.comp continuous_fst
  have c2 : Continuous fun q : J × J × J => q.2.1.1 :=
    continuous_subtype_val.comp (continuous_fst.comp continuous_snd)
  have c3 : Continuous fun q : J × J × J => q.2.2.1 :=
    continuous_subtype_val.comp (continuous_snd.comp continuous_snd)
  have cπ : Continuous π := continuous_sigma fun i => (((hE i).comp (c1.prodMk c2)).prodMk c3).subtype_mk _
  have cψ : Continuous ψ := continuous_sigma fun i =>
    (((hE i).comp (c1.prodMk (cξ.comp (c2.prodMk c3)))).prodMk (cσ.comp (c2.prodMk c3))).subtype_mk _
  have sπ : ∀ v, ∃ q, π q = v := by
    rintro ⟨⟨z, s⟩, hs⟩
    obtain ⟨i, u, X, h0, h1, x0, x1, rfl⟩ := h.surj z
    exact ⟨⟨i, ⟨u, h0, h1⟩, ⟨X, x0, x1⟩, ⟨s, hs⟩⟩, rfl⟩
  have sψ : ∀ w, ∃ q, ψ q = w := by
    rintro ⟨⟨z, s⟩, hs⟩
    obtain ⟨i, u, x, h0, h1, x0, x1, rfl⟩ := h.surj z
    obtain ⟨X, Y, a, b, c, d, e1, e2⟩ := Zs x s x0 x1 hs.1 hs.2
    exact ⟨⟨i, ⟨u, h0, h1⟩, ⟨X, a, b⟩, ⟨Y, c, d⟩⟩, Subtype.ext (Prod.ext (congrArg (E i u) e1) e2)⟩
  -- The strands.
  have satF : ∀ {k z}, C k → h.fold k z → C z := by
    rintro k z c (⟨-, a⟩ | ⟨i, i', u, X, h0, h1, x0, x1, rfl, rfl, p⟩)
    · exact a
    · exact h.corner_pair h0 h1 x0 x1 p c
  have ends : ∀ {i u X}, 0 ≤ u → u ≤ 1 → 0 ≤ X → X ≤ 1 → C (E i u X) → u = 0 ∨ u = 1 := fun a b c d h' =>
    ((h.corner _ _ _ a b c d).1 h').elim (h.dead_end _ _) And.left
  have on : ∀ q, OnStrand C h.collapse D (π q) ↔ OnStrand C h.fold D (ψ q) := by
    rintro ⟨i, ⟨u, h0, h1⟩, ⟨X, x0, x1⟩, ⟨Y, y0, y1⟩⟩
    obtain ⟨⟨r0, r1, -, -⟩, z1, z2, z3, z4, z5, z6, z7, z8, -⟩ := Z X Y x0 x1 y0 y1
    by_cases hY : Y = 1
    · have : π ⟨i, ⟨u, h0, h1⟩, ⟨X, x0, x1⟩, ⟨Y, y0, y1⟩⟩ = ψ ⟨i, ⟨u, h0, h1⟩, ⟨X, x0, x1⟩, ⟨Y, y0, y1⟩⟩ :=
        Subtype.ext (Prod.ext (congrArg (E i u) (z2 hY).symm) (hY.trans (z1.2 hY).symm))
      rw [this]
      have n0 : (ψ ⟨i, ⟨u, h0, h1⟩, ⟨X, x0, x1⟩, ⟨Y, y0, y1⟩⟩).1.2 ≠ 0 := by
        change σ X Y ≠ 0; rw [z1.2 hY]; exact one_ne_zero
      exact or_congr Iff.rfl (or_congr ⟨fun h => absurd h.1 n0, fun h => absurd h.1 n0⟩ Iff.rfl)
    · have key : C (E i u X) ∨ (Y = 0 ∧ (u = 0 ∨ u = 1)) ↔ C (E i u (ξ X Y)) := by
        rw [h.corner i u X h0 h1 x0 x1, h.corner i u _ h0 h1 r0 r1]
        constructor
        · rintro ((d | ⟨a, c⟩) | ⟨a, c⟩)
          · exact .inl d
          · exact .inr ⟨a, z7 c⟩
          · exact .inr ⟨c, (z5 a).1⟩
        · rintro (d | ⟨a, c⟩)
          · exact .inl (.inl d)
          · exact (z6 c).elim (fun c => .inl (.inr ⟨a, c⟩)) fun c => .inr ⟨c, a⟩
      constructor
      · rintro (c | ⟨a, k, c, e⟩ | ⟨a, -⟩)
        · exact .inl (key.1 (.inl c))
        · refine .inl (key.1 ?_)
          obtain ⟨j, j', v, v', V, V', a1, a2, a3, a4, b1, b2, b3, b4, rfl, e', p⟩ := e
          by_cases hc : C (E i u X)
          · exact .inl hc
          · change E j' v' V' = E i u X at e'
            obtain ⟨rfl, -⟩ := h.eq b1 b2 b3 b4 h0 h1 x0 x1 e' (by rwa [e'])
            refine .inr ⟨a, p.elim (fun p => p ▸ ends a1 a2 a3 a4 c) And.right⟩
        · exact absurd a hY
      · rintro (c | ⟨a, k, c, e⟩ | ⟨a, -⟩)
        · rcases key.2 c with c | ⟨a, c⟩
          · exact .inl c
          · refine .inr (.inl ⟨a, E i u 1, ?_, i, i, u, u, 1, X, h0, h1, zero_le_one, le_rfl, h0, h1, x0, x1, rfl, rfl,
              .inl rfl⟩)
            exact (h.corner _ _ _ h0 h1 zero_le_one le_rfl).2 (.inr ⟨c, rfl⟩)
        · rcases key.2 (satF c e) with c | ⟨a, c⟩
          · exact .inl c
          · refine .inr (.inl ⟨a, E i u 1, ?_, i, i, u, u, 1, X, h0, h1, zero_le_one, le_rfl, h0, h1, x0, x1, rfl, rfl,
              .inl rfl⟩)
            exact (h.corner _ _ _ h0 h1 zero_le_one le_rfl).2 (.inr ⟨c, rfl⟩)
        · exact absurd (z1.1 a) hY
  obtain ⟨cF, cG⟩ := h.isClosed_relations hC hE
  haveI : CompactSpace (Under fun _ : A => (1 : ℝ)) := ⟨by
    have c : Continuous fun p : A × J => (⟨(p.1, p.2.1), p.2.2⟩ : Under fun _ : A => (1 : ℝ)) :=
      (continuous_fst.prodMk (continuous_subtype_val.comp continuous_snd)).subtype_mk _
    convert isCompact_range c
    exact (Set.range_eq_univ.2 fun x => ⟨(x.1.1, ⟨x.1.2, x.2⟩), rfl⟩).symm⟩
  obtain ⟨e, ce, ce', he⟩ := exists_quotient_homeo (strandSetoid (R := ℝ) C h.collapse D)
    (strandSetoid (R := ℝ) C h.fold D) (isClosed_strandSetoid hC cF hD) cπ cψ sπ
    (fun w => (sψ w).imp fun q hq => .inl hq) (fun q q' => by
      by_cases hq : OnStrand C h.collapse D (π q)
      · constructor
        · intro r
          exact .inr (.inr (.inr ⟨(on q).1 hq, (on q').1 (onStrand_of_rel r hq)⟩))
        · intro r
          exact .inr (.inr (.inr ⟨hq, (on q').2 (onStrand_of_rel r ((on q).1 hq))⟩))
      by_cases hq' : OnStrand C h.collapse D (π q')
      · constructor
        · intro r
          exact absurd (onStrand_of_rel (Setoid.symm' _ r) hq') hq
        · intro r
          exact absurd ((on q).2 (onStrand_of_rel (Setoid.symm' _ r) ((on q').1 hq'))) hq
      have wq := fun c => hq ((on q).2 c)
      have wq' := fun c => hq' ((on q').2 c)
      obtain ⟨i, ⟨u, h0, h1⟩, ⟨X, x0, x1⟩, ⟨Y, y0, y1⟩⟩ := q
      obtain ⟨i', ⟨u', h0', h1'⟩, ⟨X', x0', x1'⟩, ⟨Y', y0', y1'⟩⟩ := q'
      obtain ⟨⟨r0, r1, -, -⟩, z1, z2, z3, z4, z5, z6, z7, z8, inj⟩ := Z X Y x0 x1 y0 y1
      obtain ⟨⟨r0', r1', -, -⟩, z1', z2', z3', z4', z5', z6', z7', z8', -⟩ := Z X' Y' x0' x1' y0' y1'
      have nc : ¬C (E i u X) := fun c => hq (.inl c)
      have nc' : ¬C (E i' u' X') := fun c => hq' (.inl c)
      have mc : ¬C (E i u (ξ X Y)) := fun c => wq (.inl c)
      have mc' : ¬C (E i' u' (ξ X' Y')) := fun c => wq' (.inl c)
      constructor
      · rintro (r | ⟨r, a, a'⟩ | ⟨r, a, a'⟩ | ⟨r, -⟩)
        · obtain ⟨e1, e2⟩ := Prod.mk.inj (congrArg Subtype.val r)
          change E i u X = E i' u' X' at e1
          change Y = Y' at e2
          subst e2
          obtain ⟨rfl, rfl, p⟩ := h.eq h0 h1 x0 x1 h0' h1' x0' x1' e1 nc
          rcases p with p | p | ⟨p, p'⟩
          · refine .inl (Subtype.ext (Prod.ext ?_ rfl))
            change E i u (ξ X Y) = E i' u (ξ X Y)
            rw [z7 p, ← p]; exact e1
          · exact .inl (Subtype.ext (Prod.ext (p _ r0 r1) rfl))
          · rcases z4 p with s0 | s0
            · refine .inr (.inl ⟨.inr ⟨i, i', u, _, h0, h1, r0, r1, rfl, rfl, .inr (.inr ?_)⟩, s0, s0⟩)
              have := h.same _ _ u h0 h1 p'
              rwa [h.bb] at this
            · refine .inl (Subtype.ext (Prod.ext ?_ rfl))
              change E i u (ξ X Y) = E i' u (ξ X Y)
              rw [s0, ← p]; exact e1
        · change Y = 0 at a
          change Y' = 0 at a'
          obtain ⟨j, j', v, v', V, V', a1, a2, a3, a4, b1, b2, b3, b4, e, e', p⟩ := r
          change E j v V = E i u X at e
          change E j' v' V' = E i' u' X' at e'
          obtain ⟨rfl, -⟩ := h.eq a1 a2 a3 a4 h0 h1 x0 x1 e (by rwa [e])
          obtain ⟨rfl, -⟩ := h.eq b1 b2 b3 b4 h0' h1' x0' x1' e' (by rwa [e'])
          rcases p with rfl | ⟨p, -⟩
          · refine .inr (.inl ⟨.inr ⟨i, i', v, 1, h0, h1, zero_le_one, le_rfl, ?_, ?_, .inl rfl⟩, (z5 a).2, (z5' a').2⟩)
            · change _ = E i v (ξ X Y); rw [(z5 a).1]
            · change _ = E i' v (ξ X' Y'); rw [(z5' a').1]
          · refine absurd ((h.corner i v _ h0 h1 r0 r1).2 (.inr ⟨p, (z5 a).1⟩)) mc
        · change Y = 1 at a
          change Y' = 1 at a'
          refine .inr (.inr (.inl ⟨?_, z1.2 a, z1'.2 a'⟩))
          change D (E i u (ξ X Y)) (E i' u' (ξ X' Y'))
          rw [z2 a, z2' a']; exact r
        · exact absurd r hq
      · -- The points over one point of the bottom.
        have low : u = u' → Y = 0 → Y' = 0 → strandSetoid (R := ℝ) C h.collapse D
            (π ⟨i, ⟨u, h0, h1⟩, ⟨X, x0, x1⟩, ⟨Y, y0, y1⟩⟩) (π ⟨i', ⟨u', h0', h1'⟩, ⟨X', x0', x1'⟩, ⟨Y', y0', y1'⟩⟩) :=
          fun a b c => .inr (.inl ⟨⟨i, i', u, u', X, X', h0, h1, x0, x1, h0', h1', x0', x1', rfl, rfl, .inl a⟩, b, c⟩)
        rintro (r | ⟨r, a, a'⟩ | ⟨r, a, a'⟩ | ⟨r, -⟩)
        · obtain ⟨e1, e2⟩ := Prod.mk.inj (congrArg Subtype.val r)
          change E i u (ξ X Y) = E i' u' (ξ X' Y') at e1
          change σ X Y = σ X' Y' at e2
          obtain ⟨rfl, e3, p⟩ := h.eq h0 h1 r0 r1 h0' h1' r0' r1' e1 mc
          rcases inj X' Y' x0' x1' y0' y1' e3 e2 with ⟨y, y'⟩ | ⟨rfl, rfl⟩
          · exact low rfl y y'
          · rcases p with p | p | ⟨p, p'⟩
            · rcases z6 p with p' | p'
              · refine .inl (Subtype.ext (Prod.ext ?_ rfl))
                change E i u X = E i' u X
                rw [p, ← p'] at e1; exact e1
              · exact low rfl p' p'
            · exact .inl (Subtype.ext (Prod.ext (p _ x0 x1) rfl))
            · refine .inl (Subtype.ext (Prod.ext ?_ rfl))
              change E i u X = E i' u X
              rw [z8 p, h.zero i' u h0 h1]; exact p' 0 le_rfl zero_le_one
        · change σ X Y = 0 at a
          change σ X' Y' = 0 at a'
          rcases r with ⟨c, -⟩ | ⟨j, j', v, V, a1, a2, a3, a4, e, e', p⟩
          · exact absurd c mc
          change E j v V = E i u (ξ X Y) at e
          change E j' v V = E i' u' (ξ X' Y') at e'
          obtain ⟨rfl, f1, q⟩ := h.eq a1 a2 a3 a4 h0 h1 r0 r1 e (by rwa [e])
          obtain ⟨rfl, f1', q'⟩ := h.eq a1 a2 a3 a4 h0' h1' r0' r1' e' (by rwa [e'])
          rcases inj X' Y' x0' x1' y0' y1' (f1.symm.trans f1') (a.trans a'.symm) with ⟨y, y'⟩ | ⟨rfl, rfl⟩
          · exact low rfl y y'
          rcases z3 a with y | x
          · exact low rfl y y
          by_cases hV : V = 1
          · rcases z6 (f1.symm.trans hV) with x' | y
            · exact absurd (x.symm.trans x') zero_ne_one
            · exact low rfl y y
          have pr : ∀ {k k'}, V = 1 ∨ SameStrip E k k' v ∨ (V = 0 ∧ SameStrip E k (b k') v) →
              E k v 0 = E k' v 0 := by
            rintro k k' (p | p | ⟨-, p⟩)
            · exact absurd p hV
            · exact p 0 le_rfl zero_le_one
            · rw [h.zero k' v h0 h1]; exact p 0 le_rfl zero_le_one
          have pj : E j v 0 = E j' v 0 := by
            rcases p with p | p | p
            · exact absurd p hV
            · exact p 0 le_rfl zero_le_one
            · rw [h.zero j v h0 h1]; exact p 0 le_rfl zero_le_one
          refine .inl (Subtype.ext (Prod.ext ?_ rfl))
          change E i v X = E i' v X
          rw [x, ← pr q, pj, pr q']
        · have a := z1.1 a
          have a' := z1'.1 a'
          refine .inr (.inr (.inl ⟨?_, a, a'⟩))
          change D (E i u (ξ X Y)) (E i' u' (ξ X' Y')) at r
          rw [z2 a, z2' a'] at r; exact r
        · exact absurd r wq)
  refine ⟨e, ce, ce', fun x y hxy => ?_⟩
  obtain ⟨q, rfl⟩ := sπ x
  rw [he] at hxy
  exact (on q).trans ⟨onStrand_of_rel (Quotient.exact hxy), onStrand_of_rel (Setoid.symm' _ (Quotient.exact hxy))⟩

end QOU.Core.SimplexGluing

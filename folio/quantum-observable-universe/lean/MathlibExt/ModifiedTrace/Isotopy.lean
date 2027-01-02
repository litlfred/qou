import MathlibExt.ModifiedTrace.Cut

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The value of a cut is an isotopy invariant

`Isotopic.matched`: if two diagrams are related by the relations of a ribbon category, then both or
neither have an edge coloured in the class of the modified trace, and cutting either of them gives the
same functional. The proof compares one cut on each side, for each relation. All other cuts agree with
that one by `Cut.val_eq`.
-/

set_option autoImplicit false

namespace MathlibExt

open CategoryTheory MonoidalCategory BraidedCategory BalancedCategory

namespace RibbonGraph

open RibbonTrace

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
  [RightRigidCategory C] [RibbonCategory C] {K : Type w} {M : ModifiedTrace C K}

omit [BraidedCategory C] [RibbonCategory C] in
/-- A coloured end belongs to a coloured edge. -/
theorem Diagram.hasEdge_of_boundary {P : C → Prop} {X Y : RibObj C} (T : Diagram X Y) :
    (Coloured P X → T.HasEdge P) ∧ (Coloured P Y → T.HasEdge P) := by
  induction T with
  | comp f g hf hg => exact ⟨fun h => .inl (hf.1 h), fun h => .inr (hg.2 h)⟩
  | whiskerLeft Z f hf =>
    exact ⟨fun h => h.imp _root_.id hf.1, fun h => h.imp _root_.id hf.2⟩
  | whiskerRight f Z hf =>
    exact ⟨fun h => h.imp hf.1 _root_.id, fun h => h.imp hf.2 _root_.id⟩
  | _ => exact ⟨.inl, .inr⟩

/-- Two diagrams are matched: both or neither have an edge of the class, and if they do, their cuts
have the same value. -/
def Matched (M : ModifiedTrace C K) {X Y : RibObj C} (T T' : Diagram X Y) : Prop :=
  (T.HasEdge M.mem ↔ T'.HasEdge M.mem) ∧ (T.HasEdge M.mem →
    ∃ (W : C) (a : obj X ⟶ W) (b : W ⟶ obj Y) (W' : C) (a' : obj X ⟶ W') (b' : W' ⟶ obj Y)
      (h : Cut M T W a b) (h' : Cut M T' W' a' b'),
      ∀ g, M.val h.mem a b g = M.val h'.mem a' b' g)

theorem Matched.val_eq {X Y : RibObj C} {T T' : Diagram X Y} (hm : Matched M T T') {W W' : C}
    {a : obj X ⟶ W} {b : W ⟶ obj Y} {a' : obj X ⟶ W'} {b' : W' ⟶ obj Y} (h : Cut M T W a b)
    (h' : Cut M T' W' a' b') (hT : T.HasEdge M.mem) (g : obj Y ⟶ obj X) :
    M.val h.mem a b g = M.val h'.mem a' b' g := by
  obtain ⟨_, _, _, _, _, _, c, c', H⟩ := hm.2 hT
  rw [h.val_eq c, H, c'.val_eq h']

/-- Matching from an intermediate object `u : W ⟶ W'` that both cuts pass through. -/
theorem Matched.of_slide {X Y : RibObj C} {T T' : Diagram X Y} {W W' : C} {a : obj X ⟶ W}
    {b : W ⟶ obj Y} {a' : obj X ⟶ W'} {b' : W' ⟶ obj Y} (h : Cut M T W a b)
    (h' : Cut M T' W' a' b') (u : W ⟶ W') (ha : a ≫ u = a') (hb : u ≫ b' = b) :
    ∃ (W : C) (a : obj X ⟶ W) (b : W ⟶ obj Y) (W' : C) (a' : obj X ⟶ W') (b' : W' ⟶ obj Y)
      (h : Cut M T W a b) (h' : Cut M T' W' a' b'),
      ∀ g, M.val h.mem a b g = M.val h'.mem a' b' g := by
  refine ⟨_, _, _, _, _, _, h, h', fun g => ?_⟩
  subst ha hb
  exact M.val_slide _ _ u a b' g

theorem Matched.of {X Y : RibObj C} {T T' : Diagram X Y} (hT : Isotopic T T')
    (hi : T.HasEdge M.mem ↔ T'.HasEdge M.mem) (h : T.HasEdge M.mem →
      (Coloured M.mem X ∨ Coloured M.mem Y) ∨
    ∃ (W : C) (a : obj X ⟶ W) (b : W ⟶ obj Y) (W' : C) (a' : obj X ⟶ W') (b' : W' ⟶ obj Y)
      (h : Cut M T W a b) (h' : Cut M T' W' a' b'),
      ∀ g, M.val h.mem a b g = M.val h'.mem a' b' g) : Matched M T T' := by
  refine ⟨hi, fun he => (h he).elim (fun hb => ?_) id⟩
  obtain ⟨_, _, _, c⟩ := exists_cut he
  obtain ⟨_, _, _, c'⟩ := exists_cut (hi.1 he)
  exact ⟨_, _, _, _, _, _, c, c', Cut.val_eq_of_boundary hT.eval_eq hb c c'⟩

set_option linter.unusedSimpArgs false in
-- One case for each of the relations of `Isotopic`.
set_option maxHeartbeats 1600000 in
/-- **Cuts are isotopy invariant.** -/
theorem Isotopic.matched {X Y : RibObj C} {T T' : Diagram X Y} (h : Isotopic T T') :
    Matched M T T' := by
  induction h with
  | refl f =>
    refine ⟨Iff.rfl, fun h => ?_⟩
    obtain ⟨_, _, _, c⟩ := exists_cut h
    exact ⟨_, _, _, _, _, _, c, c, fun _ => rfl⟩
  | symm _ ih =>
    refine ⟨ih.1.symm, fun h => ?_⟩
    obtain ⟨_, _, _, _, _, _, c, c', H⟩ := ih.2 (ih.1.2 h)
    exact ⟨_, _, _, _, _, _, c', c, fun g => (H g).symm⟩
  | trans _ _ h₁ h₂ =>
    refine ⟨h₁.1.trans h₂.1, fun h => ?_⟩
    obtain ⟨_, _, _, _, _, _, c, c', H⟩ := h₁.2 h
    obtain ⟨_, _, _, _, _, _, d, d', H'⟩ := h₂.2 (h₁.1.1 h)
    exact ⟨_, _, _, _, _, _, c, d', fun g => by rw [H, c'.val_eq d, H']⟩
  | @comp _ _ _ f f' g g' hf hg h₁ h₂ =>
    refine ⟨or_congr h₁.1 h₂.1, ?_⟩
    rintro (h | h)
    · obtain ⟨_, a, b, _, a', b', c, c', H⟩ := h₁.2 h
      refine ⟨_, _, _, _, _, _, c.first g, c'.first g', fun k => ?_⟩
      simpa [ModifiedTrace.val, hg.eval_eq] using H (g'.eval ≫ k)
    · obtain ⟨_, a, b, _, a', b', c, c', H⟩ := h₂.2 h
      refine ⟨_, _, _, _, _, _, c.second f, c'.second f', fun k => ?_⟩
      simpa [ModifiedTrace.val, hf.eval_eq] using H (k ≫ f'.eval)
  | whiskerLeft Z hf h₁ => 
    refine Matched.of (.whiskerLeft Z hf) (or_congr Iff.rfl h₁.1) ?_
    rintro (h | h)
    · exact .inl (.inl (.inl h))
    · obtain ⟨_, a, b, _, a', b', c, c', H⟩ := h₁.2 h
      refine .inr ⟨_, _, _, _, _, _, c.left Z, c'.left Z, fun g => ?_⟩
      rw [M.val_whiskerLeft c.mem, M.val_whiskerLeft c'.mem, H]
  | whiskerRight Z hf h₁ => 
    refine Matched.of (.whiskerRight Z hf) (or_congr h₁.1 Iff.rfl) ?_
    rintro (h | h)
    · obtain ⟨_, a, b, _, a', b', c, c', H⟩ := h₁.2 h
      refine .inr ⟨_, _, _, _, _, _, c.right Z, c'.right Z, fun g => ?_⟩
      rw [M.val_whiskerRight c.mem, M.val_whiskerRight c'.mem, H]
    · exact .inl (.inl (.inr h))
  | id_comp f =>
    have hf := f.hasEdge_of_boundary (P := M.mem)
    refine Matched.of (.id_comp f) (by
      by_cases hb : f.HasEdge M.mem
      · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, hb, true_or, or_true]
      · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, hb, mt hf.1 hb, mt hf.2 hb, or_self,
          or_false, false_or]) ?_
    rintro (h | h)
    · exact .inl (.inl (or_self_iff.1 h))
    · obtain ⟨_, a, b, c⟩ := exists_cut h
      exact .inr (Matched.of_slide (c.second _) c (𝟙 _) (by simp [Diagram.eval]) (by simp))
  | comp_id f =>
    have hf := f.hasEdge_of_boundary (P := M.mem)
    refine Matched.of (.comp_id f) (by
      by_cases hb : f.HasEdge M.mem
      · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, hb, true_or, or_true]
      · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, hb, mt hf.1 hb, mt hf.2 hb, or_self,
          or_false, false_or]) ?_
    rintro (h | h)
    · obtain ⟨_, a, b, c⟩ := exists_cut h
      exact .inr (Matched.of_slide (c.first _) c (𝟙 _) (by simp) (by simp [Diagram.eval]))
    · exact .inl (.inr (or_self_iff.1 h))
  | comp_assoc f g h =>
    refine Matched.of (.comp_assoc f g h) or_assoc ?_
    rintro ((h' | h') | h')
    · obtain ⟨_, a, b, c⟩ := exists_cut h'
      exact .inr (Matched.of_slide ((c.first g).first h) (c.first _) (𝟙 _) (by simp)
        (by simp [Diagram.eval]))
    · obtain ⟨_, a, b, c⟩ := exists_cut h'
      exact .inr (Matched.of_slide ((c.second f).first h) ((c.first h).second f) (𝟙 _) (by simp) (by simp))
    · obtain ⟨_, a, b, c⟩ := exists_cut h'
      exact .inr (Matched.of_slide (c.second (f.comp g)) ((c.second g).second f) (𝟙 _)
        (by simp [Diagram.eval]) (by simp))
  | whiskerLeft_comp W f g =>
    refine Matched.of (.whiskerLeft_comp W f g) (by
      simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
          or_self_left, or_self, or_false, false_or]) ?_
    rintro (h | h | h)
    · exact .inl (.inl (.inl h))
    · obtain ⟨_, a, b, c⟩ := exists_cut h
      exact .inr (Matched.of_slide ((c.first g).left W) ((c.left W).first _) (𝟙 _) (by (try simp))
        (by simp [Diagram.eval]))
    · obtain ⟨_, a, b, c⟩ := exists_cut h
      exact .inr (Matched.of_slide ((c.second f).left W) ((c.left W).second _) (𝟙 _)
        (by simp [Diagram.eval]) (by (try simp)))
  | comp_whiskerRight f g W =>
    refine Matched.of (.comp_whiskerRight f g W) (by
      simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
          or_self_left, or_self, or_false, false_or]) ?_
    rintro ((h | h) | h)
    · obtain ⟨_, a, b, c⟩ := exists_cut h
      exact .inr (Matched.of_slide ((c.first g).right W) ((c.right W).first _) (𝟙 _) (by (try simp))
        (by simp [Diagram.eval]))
    · obtain ⟨_, a, b, c⟩ := exists_cut h
      exact .inr (Matched.of_slide ((c.second f).right W) ((c.right W).second _) (𝟙 _)
        (by simp [Diagram.eval]) (by (try simp)))
    · exact .inl (.inl (.inr h))
  | @exchange W X Y Z f g =>
    have hf := f.hasEdge_of_boundary (P := M.mem)
    have hg := g.hasEdge_of_boundary (P := M.mem)
    refine Matched.of (.exchange f g) (by
      by_cases hb : f.HasEdge M.mem
      · simp only [Diagram.HasEdge, hb, true_or, or_true]
      by_cases hc : g.HasEdge M.mem
      · simp only [Diagram.HasEdge, hc, true_or, or_true]
      simp only [Diagram.HasEdge, hb, hc, mt hf.1 hb, mt hf.2 hb, mt hg.1 hc, mt hg.2 hc,
        or_self]) ?_
    rintro ((h | h) | h | h)
    · exact .inl (.inl (.inl h))
    · obtain ⟨V, a, b, c⟩ := exists_cut h
      exact .inr (Matched.of_slide ((c.left W).first _) ((c.left X).second _) (f.eval ▷ V)
        (whisker_exchange _ _) (whisker_exchange _ _).symm)
    · obtain ⟨V, a, b, c⟩ := exists_cut h
      obtain ⟨_, _, _, _, _, _, c₁, c₂, H⟩ := Matched.of_slide ((c.right Y).first (g.whiskerLeft X))
        ((c.right Z).second (g.whiskerLeft W)) (V ◁ g.eval)
        (whisker_exchange _ _).symm (whisker_exchange _ _)
      exact .inr ⟨_, _, _, _, _, _, c₂, c₁, fun g => (H g).symm⟩
    · exact .inl (.inr (.inr h))
  | assoc_left f Y Z =>
    have hf := f.hasEdge_of_boundary (P := M.mem)
    refine Matched.of (.assoc_left f Y Z) (by
      by_cases hb : f.HasEdge M.mem
      · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, hb, true_or, or_true]
      · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, hb, mt hf.1 hb, mt hf.2 hb, or_self,
          or_false, false_or]) ?_
    intro h
    by_cases hb : f.HasEdge M.mem
    · obtain ⟨V, a, b, c⟩ := exists_cut hb
      exact .inr (Matched.of_slide (((c.right Y).right Z).first _) ((c.right (.tensor Y Z)).second _)
        (α_ V (obj Y) (obj Z)).hom (by simp [Diagram.eval, obj]) (by simp [Diagram.eval, obj]))
    · refine .inl ?_
      simpa only [Diagram.HasEdge, Diagram.HasEnd, Coloured, hb, mt hf.1 hb, mt hf.2 hb,
        or_assoc, or_left_comm, or_comm,
          or_self_left, or_self, or_false, false_or] using h
  | assoc_middle X f Z =>
    have hf := f.hasEdge_of_boundary (P := M.mem)
    refine Matched.of (.assoc_middle X f Z) (by
      by_cases hb : f.HasEdge M.mem
      · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, hb, true_or, or_true]
      · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, hb, mt hf.1 hb, mt hf.2 hb, or_self,
          or_false, false_or]) ?_
    intro h
    by_cases hb : f.HasEdge M.mem
    · obtain ⟨V, a, b, c⟩ := exists_cut hb
      exact .inr (Matched.of_slide (((c.left X).right Z).first _) (((c.right Z).left X).second _)
        (α_ (obj X) V (obj Z)).hom (by simp [Diagram.eval, obj]) (by simp [Diagram.eval, obj]))
    · refine .inl ?_
      simpa only [Diagram.HasEdge, Diagram.HasEnd, Coloured, hb, mt hf.1 hb, mt hf.2 hb,
        or_assoc, or_left_comm, or_comm,
          or_self_left, or_self, or_false, false_or] using h
  | assoc_right X Y f =>
    have hf := f.hasEdge_of_boundary (P := M.mem)
    refine Matched.of (.assoc_right X Y f) (by
      by_cases hb : f.HasEdge M.mem
      · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, hb, true_or, or_true]
      · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, hb, mt hf.1 hb, mt hf.2 hb, or_self,
          or_false, false_or]) ?_
    intro h
    by_cases hb : f.HasEdge M.mem
    · obtain ⟨V, a, b, c⟩ := exists_cut hb
      exact .inr (Matched.of_slide ((c.left (.tensor X Y)).first _) (((c.left Y).left X).second _)
        (α_ (obj X) (obj Y) V).hom (by simp [Diagram.eval, obj]) (by simp [Diagram.eval, obj]))
    · refine .inl ?_
      simpa only [Diagram.HasEdge, Diagram.HasEnd, Coloured, hb, mt hf.1 hb, mt hf.2 hb,
        or_assoc, or_left_comm, or_comm,
          or_self_left, or_self, or_false, false_or] using h
  | leftUnitor_nat f =>
    have hf := f.hasEdge_of_boundary (P := M.mem)
    refine Matched.of (.leftUnitor_nat f) (by
      by_cases hb : f.HasEdge M.mem
      · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, hb, true_or, or_true]
      · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, hb, mt hf.1 hb, mt hf.2 hb, or_self,
          or_false, false_or]) ?_
    intro h
    have hb : f.HasEdge M.mem := by
      by_contra hb
      simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, hb, mt hf.1 hb, mt hf.2 hb,
        or_self] at h
    obtain ⟨V, a, b, c⟩ := exists_cut hb
    exact .inr (Matched.of_slide ((c.left .unit).first _) (c.second _) (λ_ V).hom
      (by simp [Diagram.eval, obj]) (by simp [Diagram.eval, obj]))
  | rightUnitor_nat f =>
    have hf := f.hasEdge_of_boundary (P := M.mem)
    refine Matched.of (.rightUnitor_nat f) (by
      by_cases hb : f.HasEdge M.mem
      · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, hb, true_or, or_true]
      · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, hb, mt hf.1 hb, mt hf.2 hb, or_self,
          or_false, false_or]) ?_
    intro h
    have hb : f.HasEdge M.mem := by
      by_contra hb
      simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, hb, mt hf.1 hb, mt hf.2 hb,
        or_self] at h
    obtain ⟨V, a, b, c⟩ := exists_cut hb
    exact .inr (Matched.of_slide ((c.right .unit).first _) (c.second _) (ρ_ V).hom
      (by simp [Diagram.eval, obj]) (by simp [Diagram.eval, obj]))
  | braid_right X f =>
    have hf := f.hasEdge_of_boundary (P := M.mem)
    refine Matched.of (.braid_right X f) (by
      by_cases hb : f.HasEdge M.mem
      · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, hb, true_or, or_true]
      · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, hb, mt hf.1 hb, mt hf.2 hb, or_self,
          or_false, false_or]) ?_
    intro h
    by_cases hb : f.HasEdge M.mem
    · obtain ⟨V, a, b, c⟩ := exists_cut hb
      exact .inr (Matched.of_slide ((c.left X).first _) ((c.right X).second _) (β_ (obj X) V).hom
        (by simp [Diagram.eval]) (by simp [Diagram.eval]))
    · refine .inl ?_
      simpa only [Diagram.HasEdge, Diagram.HasEnd, Coloured, hb, mt hf.1 hb, mt hf.2 hb,
        or_assoc, or_left_comm, or_comm,
          or_self_left, or_self, or_false, false_or] using h
  | braid_left f Z =>
    have hf := f.hasEdge_of_boundary (P := M.mem)
    refine Matched.of (.braid_left f Z) (by
      by_cases hb : f.HasEdge M.mem
      · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, hb, true_or, or_true]
      · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, hb, mt hf.1 hb, mt hf.2 hb, or_self,
          or_false, false_or]) ?_
    intro h
    by_cases hb : f.HasEdge M.mem
    · obtain ⟨V, a, b, c⟩ := exists_cut hb
      exact .inr (Matched.of_slide ((c.right Z).first _) ((c.left Z).second _) (β_ V (obj Z)).hom
        (by simp [Diagram.eval]) (by simp [Diagram.eval]))
    · refine .inl ?_
      simpa only [Diagram.HasEdge, Diagram.HasEnd, Coloured, hb, mt hf.1 hb, mt hf.2 hb,
        or_assoc, or_left_comm, or_comm,
          or_self_left, or_self, or_false, false_or] using h
  | twist_nat f =>
    have hf := f.hasEdge_of_boundary (P := M.mem)
    refine Matched.of (.twist_nat f) (by
      by_cases hb : f.HasEdge M.mem
      · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, hb, true_or, or_true]
      · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, hb, mt hf.1 hb, mt hf.2 hb, or_self,
          or_false, false_or]) ?_
    intro h
    have hb : f.HasEdge M.mem := by
      by_contra hb
      simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, hb, mt hf.1 hb, mt hf.2 hb,
        or_self] at h
    obtain ⟨V, a, b, c⟩ := exists_cut hb
    obtain ⟨_, _, _, _, _, _, c₁, c₂, H⟩ := Matched.of_slide (c.first (.twist _))
      (c.second (.twist _)) (BalancedCategory.twist V)
      (BalancedCategory.twist_naturality _).symm (BalancedCategory.twist_naturality _)
    exact .inr ⟨_, _, _, _, _, _, c₂, c₁, fun g => (H g).symm⟩
  | twist_unit =>
    exact Matched.of .twist_unit (by simp [Diagram.HasEdge, Diagram.HasEnd, Coloured])
      (fun h => by simp [Diagram.HasEdge, Diagram.HasEnd, Coloured] at h)
  | assoc_inv X Y Z =>
    refine Matched.of (.assoc_inv X Y Z) ?_ fun h => .inl ?_
    · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or]
    · simpa only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or] using h
  | inv_assoc X Y Z =>
    refine Matched.of (.inv_assoc X Y Z) ?_ fun h => .inl ?_
    · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or]
    · simpa only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or] using h
  | leftUnitor_inv X =>
    refine Matched.of (.leftUnitor_inv X) ?_ fun h => .inl ?_
    · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or]
    · simpa only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or] using h
  | inv_leftUnitor X =>
    refine Matched.of (.inv_leftUnitor X) ?_ fun h => .inl ?_
    · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or]
    · simpa only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or] using h
  | rightUnitor_inv X =>
    refine Matched.of (.rightUnitor_inv X) ?_ fun h => .inl ?_
    · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or]
    · simpa only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or] using h
  | inv_rightUnitor X =>
    refine Matched.of (.inv_rightUnitor X) ?_ fun h => .inl ?_
    · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or]
    · simpa only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or] using h
  | pentagon W X Y Z =>
    refine Matched.of (.pentagon W X Y Z) ?_ fun h => .inl ?_
    · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or]
    · simpa only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or] using h
  | triangle X Y =>
    refine Matched.of (.triangle X Y) ?_ fun h => .inl ?_
    · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or]
    · simpa only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or] using h
  | braid_inv X Y =>
    refine Matched.of (.braid_inv X Y) ?_ fun h => .inl ?_
    · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or]
    · simpa only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or] using h
  | inv_braid X Y =>
    refine Matched.of (.inv_braid X Y) ?_ fun h => .inl ?_
    · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or]
    · simpa only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or] using h
  | hexagon_forward X Y Z =>
    refine Matched.of (.hexagon_forward X Y Z) ?_ fun h => .inl ?_
    · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or]
    · simpa only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or] using h
  | hexagon_reverse X Y Z =>
    refine Matched.of (.hexagon_reverse X Y Z) ?_ fun h => .inl ?_
    · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or]
    · simpa only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or] using h
  | zigzag X =>
    refine Matched.of (.zigzag X) ?_ fun h => .inl ?_
    · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or]
    · simpa only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or] using h
  | zagzig X =>
    refine Matched.of (.zagzig X) ?_ fun h => .inl ?_
    · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or]
    · simpa only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or] using h
  | twist_inv X =>
    refine Matched.of (.twist_inv X) ?_ fun h => .inl ?_
    · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or]
    · simpa only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or] using h
  | inv_twist X =>
    refine Matched.of (.inv_twist X) ?_ fun h => .inl ?_
    · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or]
    · simpa only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or] using h
  | twist_tensor X Y =>
    refine Matched.of (.twist_tensor X Y) ?_ fun h => .inl ?_
    · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or]
    · simpa only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or] using h
  | twist_dual X =>
    refine Matched.of (.twist_dual X) ?_ fun h => .inl ?_
    · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or]
    · simpa only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or] using h
  | whiskerLeft_id X Y =>
    refine Matched.of (.whiskerLeft_id X Y) ?_ fun h => .inl ?_
    · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or]
    · simpa only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or] using h
  | id_whiskerRight X Y =>
    refine Matched.of (.id_whiskerRight X Y) ?_ fun h => .inl ?_
    · simp only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or]
    · simpa only [Diagram.HasEdge, Diagram.HasEnd, Coloured, or_assoc, or_left_comm, or_comm,
        or_self_left, or_self, or_false, false_or] using h

end RibbonGraph
end MathlibExt

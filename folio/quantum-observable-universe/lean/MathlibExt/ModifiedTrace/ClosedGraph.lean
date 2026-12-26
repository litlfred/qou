import MathlibExt.ModifiedTrace.Isotopy

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The invariant of closed ribbon graphs that a modified trace defines

* `RibbonGraph.invariant`: the value of a closed graph with an edge coloured in the class;
* `RibbonGraph.invariant_trR`: if the graph is the closure of `T`, the value is the modified trace of
  `F(T)`;
* `RibbonGraph.exists_cutting`: every such graph is the closure of a graph with one open strand, whose
  colour is in the class.
-/

set_option autoImplicit false

namespace MathlibExt

open CategoryTheory MonoidalCategory BraidedCategory BalancedCategory

universe v u w

namespace RibbonTrace

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
  [RightRigidCategory C] [RibbonCategory C]

/-- The trace of an endomorphism of the unit is that endomorphism. -/
theorem trR_unit (f : 𝟙_ C ⟶ 𝟙_ C) : trR f = f := by
  rw [trR_eq_pairing (𝟙_ C), twist_unit, Category.comp_id, braiding_tensorUnit_left]
  show (ρ_ (𝟙_ C)).inv ≫ f ▷ 𝟙_ C ≫ _ ≫ (ρ_ (𝟙_ C)).hom = _
  simp [unitors_equal]

end RibbonTrace

namespace RibbonGraph

open RibbonTrace

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
  [RightRigidCategory C] [RibbonCategory C] {K : Type w} (M : ModifiedTrace C K)

/-- The ribbon graph has an edge whose colour is in the class of `M`. -/
def HasColour {X Y : RibObj C} : (X ⟶ Y) → Prop :=
  Quotient.lift (Diagram.HasEdge M.mem) fun _ _ h => propext (Isotopic.matched (M := M) h).1

variable {M}

/-- The value of a graph does not depend on the diagram or on the cut. -/
theorem exists_value {X Y : RibObj C} (L : X ⟶ Y) (hL : HasColour M L) (g : obj Y ⟶ obj X) :
    ∃ k : K, ∀ (d : Diagram X Y), mk d = L → ∀ (W : C) (a : obj X ⟶ W) (b : W ⟶ obj Y)
      (h : Cut M d W a b), M.val h.mem a b g = k := by
  obtain ⟨d₀, rfl⟩ := exists_mk L
  obtain ⟨W, a, b, c⟩ := exists_cut (T := d₀) hL
  refine ⟨M.val c.mem a b g, fun d hd W' a' b' c' => ?_⟩
  have hi : Isotopic d₀ d := Quotient.exact hd.symm
  exact (hi.matched.val_eq c c' hL g).symm

/-- **The re-normalised invariant** `F'(L)` of a closed ribbon graph with an edge coloured in the
class of the modified trace: cut `L` at any level through such an edge. -/
noncomputable def invariant (L : 𝟙_ (RibObj C) ⟶ 𝟙_ (RibObj C)) (hL : HasColour M L) : K :=
  (exists_value L hL (𝟙 _)).choose

/-- The invariant, computed from any cut of any diagram. -/
theorem invariant_eq (d : Diagram (C := C) .unit .unit) (hL : HasColour M (mk d)) {W : C}
    {a : 𝟙_ C ⟶ W} {b : W ⟶ 𝟙_ C} (h : Cut M d W a b) :
    invariant (mk d) hL = M.tr h.mem (b ≫ a) := by
  have := (exists_value (mk d) hL (𝟙 _)).choose_spec d rfl W a b h
  rw [invariant, ← this, ModifiedTrace.val]
  exact congrArg _ (congrArg (b ≫ ·) (Category.id_comp a))

/-- The closure of a graph with an open strand coloured in the class has a coloured edge. -/
theorem hasColour_trR {X : RibObj C} (hX : Coloured M.mem X) (T : X ⟶ X) :
    HasColour M (trR T) := by
  obtain ⟨d, rfl⟩ := exists_mk T
  exact Or.inl (Or.inr (Or.inl hX))

/-- **Cutting an edge**: if `L` is the closure of `T`, an endomorphism of a word with a letter in
the class, then `F'(L)` is the modified trace of `F(T)`. -/
theorem invariant_trR {X : RibObj C} (hX : Coloured M.mem X) (T : X ⟶ X)
    (hL : HasColour M (trR T)) : invariant (trR T) hL = M.tr hX.mem (F T) := by
  obtain ⟨d, rfl⟩ := exists_mk T
  let r : Diagram (.tensor X (.dual X)) .unit :=
    ((d.comp (.twist X)).whiskerRight (.dual X)).comp ((Diagram.braid X (.dual X)).comp (.cap X))
  have hr : Coloured M.mem (.tensor X (.dual X)) := .inl hX
  have c : Cut M ((Diagram.cup X).comp r) _ _ _ := .second _ (.source r hr)
  refine (invariant_eq ((Diagram.cup X).comp r) hL c).trans ?_
  have e : r.eval ≫ (Diagram.cup X).eval ≫ 𝟙 _ =
      d.eval ▷ (obj X)ᘁ ≫ tcap (obj X) ≫ η_ (obj X) (obj X)ᘁ := by
    simp only [r, Diagram.eval, tcap, rcap, comp_whiskerRight, Category.assoc, Category.comp_id]
    rfl
  rw [e]
  refine (M.tr_ptrR hX.mem (W := (obj X)ᘁ) _).trans ?_
  rw [ptrR_whiskerRight_comp, ptrR_tcap_coevaluation, Category.comp_id]
  rfl

omit [BraidedCategory C] [RibbonCategory C] in
/-- Every graph with an edge in the class factors through a word with a letter in the class. -/
theorem exists_level {P : C → Prop} {X Y : RibObj C} (d : Diagram X Y) (h : d.HasEdge P) :
    ∃ (Z : RibObj C) (a : X ⟶ Z) (b : Z ⟶ Y), Coloured P Z ∧ a ≫ b = mk d := by
  induction d with
  | comp f g hf hg =>
    rcases h with h | h
    · obtain ⟨Z, a, b, hZ, e⟩ := hf h
      exact ⟨Z, a, b ≫ mk g, hZ, by rw [← Category.assoc, e]; rfl⟩
    · obtain ⟨Z, a, b, hZ, e⟩ := hg h
      exact ⟨Z, mk f ≫ a, b, hZ, by rw [Category.assoc, e]; rfl⟩
  | whiskerLeft Z f hf =>
    rcases h with h | h
    · exact ⟨_, 𝟙 _, _, .inl h, Category.id_comp _⟩
    · obtain ⟨W, a, b, hW, e⟩ := hf h
      exact ⟨Z ⊗ W, Z ◁ a, Z ◁ b, .inr hW, by rw [← MonoidalCategory.whiskerLeft_comp, e]; rfl⟩
  | whiskerRight f Z hf =>
    rcases h with h | h
    · obtain ⟨W, a, b, hW, e⟩ := hf h
      exact ⟨W ⊗ Z, a ▷ Z, b ▷ Z, .inl hW, by rw [← comp_whiskerRight, e]; rfl⟩
    · exact ⟨_, 𝟙 _, _, .inr h, Category.id_comp _⟩
  | _ =>
    rcases h with h | h
    · exact ⟨_, 𝟙 _, _, h, Category.id_comp _⟩
    · exact ⟨_, _, 𝟙 _, h, Category.comp_id _⟩

omit [BraidedCategory C] [RibbonCategory C] in
/-- The closure of an endomorphism of a coloured word is the closure of a graph with one open
strand, whose colour is in the class. -/
theorem exists_strand {P : C → Prop} : ∀ {X : RibObj C}, Coloured P X → ∀ T : X ⟶ X,
    ∃ (V : C) (_ : P V) (T' : RibObj.of V ⟶ RibObj.of V), trR T' = trR T
  | .of V, h, T => ⟨V, h, T, rfl⟩
  | .tensor X Y, .inl h, T => by
    obtain ⟨V, hV, T', e⟩ := exists_strand h (ptrR (X := X) (Y := Y) T)
    exact ⟨V, hV, T', e.trans (trR_ptrR _)⟩
  | .tensor X Y, .inr h, T => by
    obtain ⟨V, hV, T', e⟩ := exists_strand h (ptrL (X := Y) (Y := X) T)
    refine ⟨V, hV, T', e.trans ?_⟩
    rw [ptrL_eq_ptrR, trR_ptrR]
    exact trR_conj (β_ Y X) _
  | .dual X, h, T => by
    let i : (Xᘁ : RibObj C) ⟶ Xᘁ ⊗ X ⊗ Xᘁ := (ρ_ _).inv ≫ Xᘁ ◁ η_ X Xᘁ
    let r : Xᘁ ⊗ X ⊗ Xᘁ ⟶ (Xᘁ : RibObj C) := (α_ _ _ _).inv ≫ ε_ X Xᘁ ▷ Xᘁ ≫ (λ_ _).hom
    have hir : i ≫ r = 𝟙 _ := by
      have := ExactPairing.coevaluation_evaluation X Xᘁ
      simp only [i, r, Category.assoc]
      rw [reassoc_of% this]; simp
    obtain ⟨V, hV, T', e⟩ := exists_strand (P := P) (X := X) h (ptrR (ptrL (r ≫ T ≫ i)))
    refine ⟨V, hV, T', e.trans ?_⟩
    rw [trR_ptrR, ptrL_eq_ptrR, trR_ptrR, trR_conj, trR_comp_comm, Category.assoc, hir]
    exact congrArg trR (Category.comp_id T)

/-- **Every closed graph with an edge in the class can be cut**: it is the closure of a graph with
one open strand whose colour is in the class. -/
theorem exists_cutting (L : 𝟙_ (RibObj C) ⟶ 𝟙_ (RibObj C)) (hL : HasColour M L) :
    ∃ (V : C) (_ : M.mem V) (T : RibObj.of V ⟶ RibObj.of V), trR T = L := by
  obtain ⟨d, rfl⟩ := exists_mk L
  obtain ⟨Z, a, b, hZ, e⟩ := exists_level d hL
  obtain ⟨V, hV, T, h⟩ := exists_strand hZ (b ≫ a)
  exact ⟨V, hV, T, by rw [h, trR_comp_comm, e]; exact trR_unit _⟩

end RibbonGraph
end MathlibExt

import MathlibExt.FibredGerbe.Obstruction

/-!
# The obstruction class of an object along a central extension of gerbes

`X` is a final object of the site and `j` an object of `ℋ` over `X`. `obstructionClass_wellDefined`
collects what makes the class of `j` well defined: the isomorphisms on the overlaps have a 2-cocycle,
only one; two choices of isomorphisms between the same local lifts give cohomologous cocycles on the
same cover; and the class in the colimit over all covers is the same for every cover, every local
lift and every choice of isomorphisms.
-/

set_option autoImplicit false

universe w₁ w₂ w₃ w₄ w v u

namespace MathlibExt.FibredGerbe.CentralExtension

open CategoryTheory Opposite Limits _root_.CentralExtension.CechGerbe

variable {C : Type u} [Category.{v} C] {J : GrothendieckTopology C}
  {𝒢 : FibredGroupoid.{w₁, w₂} C} {ℋ : FibredGroupoid.{w₃, w₄} C} {𝒩 : Cᵒᵖ ⥤ GrpCat.{w}}
  {E : CentralExtension.{max u v} J 𝒢 ℋ 𝒩} {X : C} {j : ℋ.Obj X}

/-- The 2-cocycle of a gluing is unique. -/
theorem Gluing.Represents.unique {𝒰 : Cover.{max u v} X} {L : E.LocalLift j 𝒰} {G : Gluing L}
    {c c' : TwoCocycle 𝒰.obj 𝒩} (h : G.Represents c) (h' : G.Represents c') :
    ∀ (k l m : 𝒰.ι) {T : C} (a : T ⟶ 𝒰.obj k) (b : T ⟶ 𝒰.obj l) (d : T ⟶ 𝒰.obj m),
      c.ev k l m a b d = c'.ev k l m a b d := fun k l m T a b d => by
  obtain ⟨t, ⟨α⟩⟩ := 𝒢.pull a (L.obj k)
  exact E.act_injective (G.map k m a d t α) ((h k l m a b d t α).symm.trans (h' k l m a b d t α))

/-- **`prop:quantum-characteristic-classes-unique`.** The isomorphisms of a gluing have exactly one
2-cocycle, unique up to coboundary for given local lifts, and the class of `j` depends on no choice. -/
theorem obstructionClass_wellDefined (hX : IsTerminal X) :
    (∀ {𝒰 : Cover.{max u v} X} {L : E.LocalLift j 𝒰} (G : Gluing L),
      ∃ c : TwoCocycle 𝒰.obj 𝒩, G.Represents c ∧ ∀ c' : TwoCocycle 𝒰.obj 𝒩, G.Represents c' →
        ∀ (k l m : 𝒰.ι) {T : C} (a : T ⟶ 𝒰.obj k) (b : T ⟶ 𝒰.obj l) (d : T ⟶ 𝒰.obj m),
          c'.ev k l m a b d = c.ev k l m a b d) ∧
    (∀ {𝒰 : Cover.{max u v} X} {L : E.LocalLift j 𝒰} (G G' : Gluing L) {c c' : TwoCocycle 𝒰.obj 𝒩},
      G.Represents c → G'.Represents c' → TwoCocycle.Rel c c') ∧
    ∀ {𝒰 𝒰' : Cover.{max u v} X} (h𝒰 : IsCovering J 𝒰) (h𝒰' : IsCovering J 𝒰')
      {L : E.LocalLift j 𝒰} {L' : E.LocalLift j 𝒰'} (G : Gluing L) (G' : Gluing L')
      {c : TwoCocycle 𝒰.obj 𝒩} {c' : TwoCocycle 𝒰'.obj 𝒩}, G.Represents c → G'.Represents c' →
        cechClass 𝒰 h𝒰 c = cechClass 𝒰' h𝒰' c' := by
  refine ⟨fun G => ?_, fun G G' _ _ h h' => G.rel_of_represents hX G' h h',
    fun h𝒰 h𝒰' _ _ G G' _ _ h h' => cechClass_eq hX h𝒰 h𝒰' G G' h h'⟩
  obtain ⟨c, hc⟩ := G.exists_represents hX
  exact ⟨c, hc, fun c' h' => h'.unique hc⟩

end MathlibExt.FibredGerbe.CentralExtension

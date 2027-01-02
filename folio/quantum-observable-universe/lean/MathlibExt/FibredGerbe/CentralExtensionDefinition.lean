import MathlibExt.FibredGerbe.Defs

/-!
# Central extensions of gerbes, in the words of the source

A central extension of gerbes `1 → 𝒩 → 𝒢 → ℋ → 1` is an extension whose kernel is a central
subgroupoid of `𝒢`. The structure `CentralExtension` has the sheaf `𝒩` and the maps
`χ_x : 𝒩(T) → Aut(x)`. The theorem below says that this is the definition of the source.

-- Ref: [yekutieli2010] §3, arXiv:0801.0083
-/

set_option autoImplicit false

universe w' w₁ w₂ w₃ w₄ w v u

namespace MathlibExt.FibredGerbe

open CategoryTheory Opposite

variable {C : Type u} [Category.{v} C]

/-- **Yekutieli, the definition of a central extension of gerbes.** `𝒢` and `ℋ` are gerbes, and `F`
is a weak epimorphism. For every object `x` of `𝒢`, the map `χ_x` is a bijection from `𝒩(T)` onto
the kernel of `F` on the automorphisms of `x`. The kernel is central: `χ` commutes with every
morphism `x → y` of `𝒢`, and so `χ_x(n)` commutes with every automorphism of `x`.

Cited result: arxiv-0801.0083v4#definition:3.21 -/
theorem centralExtension_laws {J : GrothendieckTopology C} {𝒢 : FibredGroupoid.{w₁, w₂} C}
    {ℋ : FibredGroupoid.{w₃, w₄} C} {𝒩 : Cᵒᵖ ⥤ GrpCat.{w}} (E : CentralExtension.{w'} J 𝒢 ℋ 𝒩) :
    FibredGroupoid.IsGerbe.{w'} 𝒢 J ∧ FibredGroupoid.IsGerbe.{w'} ℋ J ∧ E.F.IsWeakEpi J ∧
    (∀ {T : C} (x : 𝒢.Obj T), Set.BijOn (E.chi x) Set.univ {m | E.F.map m = ℋ.id (E.F.obj x)}) ∧
    (∀ {S T : C} {f : S ⟶ T} {x : 𝒢.Obj S} {y : 𝒢.Obj T} (a : 𝒢.Hom f x y) (n : 𝒩.obj (op T)),
      𝒢.comp (Category.id_comp f) (E.chi x (𝒩.map f.op n)) a =
        𝒢.comp (Category.comp_id f) a (E.chi y n)) ∧
    ∀ {T : C} (x : 𝒢.Obj T) (m : 𝒢.Hom (𝟙 T) x x) (n : 𝒩.obj (op T)),
      𝒢.comp (Category.id_comp (𝟙 T)) (E.chi x n) m =
        𝒢.comp (Category.comp_id (𝟙 T)) m (E.chi x n) := by
  refine ⟨E.isGerbe, E.isGerbe', E.weakEpi, fun x => ⟨fun n _ => (E.exact x _).2 ⟨n, rfl⟩,
    (E.chi_injective x).injOn, fun m hm => ?_⟩, E.chi_comm, fun {T} x m n => ?_⟩
  · obtain ⟨n, hn⟩ := (E.exact x m).1 hm
    exact ⟨n, trivial, hn⟩
  · have h := E.chi_comm m n
    rwa [show 𝒩.map (𝟙 T).op n = n by rw [op_id, 𝒩.map_id]; rfl] at h

end MathlibExt.FibredGerbe

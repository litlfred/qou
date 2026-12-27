import MathlibExt.FibredGerbe.FilteredGroup
import Mathlib.CategoryTheory.Sites.Spaces

/-!
# Gluing isomorphisms and objects of a stack on a topological space

The two conditions of `FibredGroupoid.IsStack` in terms of `Is x y T`, the isomorphisms from `x` to
`y` over the open set `T`:

* `exists_glue`: isomorphisms over the members of a cover that agree on the overlaps glue.
* `exists_descent`: objects over the members of a cover, with isomorphisms over the overlaps that
  satisfy the cocycle condition, come from one object.

-- Ref: [yekutieli2010] §2, arXiv:0801.0083.
-/

set_option autoImplicit false

universe w₁ w₂ w' u

namespace MathlibExt.FibredGerbe

open CategoryTheory Opposite TopologicalSpace _root_.CentralExtension.CechGerbe

variable {X : Type u} [TopologicalSpace X] {𝒢 : FibredGroupoid.{w₁, w₂} (Opens X)}

theorem Isom.rs_comp {S S' : Opens X} {x : 𝒢.Obj S} {y : 𝒢.Obj S'} {T T' : Opens X} {h : T ≤ S}
    {h' : T ≤ S'} (f : Is x y T h h') (i : T' ≤ T) {t' : 𝒢.Obj T'} {t : 𝒢.Obj T}
    (c : 𝒢.Hom (homOfLE i) t' t) (α : 𝒢.Hom (homOfLE h) t x) :
    (f.rs i).toFun t' (𝒢.comp rfl c α) = 𝒢.comp rfl c (f.toFun t α) := f.res_comp _ _ c α

/-- The sieve of the open sets inside one of the `V k`. -/
def insideSieve {ι : Type w'} (V : ι → Opens X) (T : Opens X) : Sieve T where
  arrows W _ := ∃ k, W ≤ V k
  downward_closed := by
    rintro W W' _ ⟨k, hk⟩ g
    exact ⟨k, (leOfHom g).trans hk⟩

theorem insideSieve_mem {ι : Type w'} {V : ι → Opens X} {T : Opens X} (hV : T ≤ ⨆ k, V k) :
    insideSieve V T ∈ Opens.grothendieckTopology X T := by
  intro p hp
  obtain ⟨k, hk⟩ := Opens.mem_iSup.1 (hV hp)
  exact ⟨T ⊓ V k, homOfLE inf_le_left, ⟨k, inf_le_right⟩, hp, hk⟩

/-- **Isomorphisms glue.** -/
theorem exists_glue (h𝒢 : 𝒢.IsPrestack (Opens.grothendieckTopology X)) {S S' : Opens X}
    {x : 𝒢.Obj S} {y : 𝒢.Obj S'} {T : Opens X} (h : T ≤ S) (h' : T ≤ S') {ι : Type w'}
    {V : ι → Opens X} (hV : ∀ k, V k ≤ T) (hT : T ≤ ⨆ k, V k)
    (f : ∀ k, Is x y (V k) ((hV k).trans h) ((hV k).trans h'))
    (hf : ∀ k l, (f k).rs (inf_le_left : V k ⊓ V l ≤ V k) = (f l).rs inf_le_right) :
    ∃ g : Is x y T h h', ∀ k, g.rs (hV k) = f k := by
  have hf' : ∀ k l (W : Opens X) (i : W ≤ V k) (j : W ≤ V l), (f k).rs i = (f l).rs j := by
    intro k l W i j
    have := congrArg (fun g => g.rs (le_inf i j)) (hf k l)
    simpa only [Isom.rs_rs] using this
  obtain ⟨t₀, ⟨α₀⟩⟩ := 𝒢.pull (homOfLE h) x
  let F : ∀ (W : Opens X) (hW : W ≤ T), (∃ k, W ≤ V k) → Is x y W (hW.trans h) (hW.trans h') :=
    fun W hW H => (f H.choose).rs H.choose_spec
  have hF : ∀ (W : Opens X) (hW : W ≤ T) (k) (i : W ≤ V k), F W hW ⟨k, i⟩ = (f k).rs i :=
    fun W hW k i => hf' _ _ _ _ _
  obtain ⟨m, hm, -⟩ := h𝒢 (homOfLE h') t₀ y (insideSieve V T) (insideSieve_mem hT)
    (fun {W} g hg u a => (F W (leOfHom g) hg).toFun u (𝒢.comp rfl a α₀)) (by
      intro W W' g hg k hk u u' c a
      obtain ⟨l, hl⟩ := hg
      have e1 := hF W (leOfHom g) l hl
      have e2 := hF W' (leOfHom (k ≫ g)) l ((leOfHom k).trans hl)
      beta_reduce
      rw [e1, e2, ← Isom.rs_rs (f l) hl (leOfHom k)]
      exact (congrArg ((((f l).rs hl).rs (leOfHom k)).toFun u')
        (𝒢.assoc rfl rfl rfl rfl c a α₀)).trans (Isom.rs_comp _ (leOfHom k) c _))
  obtain ⟨g, hg⟩ := Isom.exists_ofHom α₀ m
  refine ⟨g, fun k => ?_⟩
  obtain ⟨v, ⟨c⟩⟩ := 𝒢.pull (homOfLE (hV k)) t₀
  refine Isom.ext_hom (𝒢.comp rfl c α₀) ?_
  rw [Isom.rs_comp, hg]
  refine (hm (homOfLE (hV k)) ⟨k, le_rfl⟩ v c).trans ?_
  rw [hF (V k) (hV k) k le_rfl, Isom.rs_self]

/-- **Objects glue.** -/
theorem exists_descent (h𝒢 : FibredGroupoid.IsStack.{w'} 𝒢 (Opens.grothendieckTopology X))
    {U : Opens X} {ι : Type w'} {V : ι → Opens X} (hV : ∀ k, V k ≤ U) (hU : U ≤ ⨆ k, V k)
    (x : ∀ k, 𝒢.Obj (V k)) (f : ∀ k l, Is (x k) (x l) (V k ⊓ V l) inf_le_left inf_le_right)
    (hf : ∀ k l m, ((f k l).rs (inf_le_left : V k ⊓ V l ⊓ V m ≤ V k ⊓ V l)).trans
        ((f l m).rs (le_inf (inf_le_left.trans inf_le_right) inf_le_right)) =
      (f k m).rs (le_inf (inf_le_left.trans inf_le_left) inf_le_right)) :
    ∃ y : 𝒢.Obj U, ∀ k, Nonempty (Is (x k) y (V k) le_rfl (hV k)) := by
  let 𝒰 : Cover.{w'} U := ⟨ι, V, fun k => homOfLE (hV k)⟩
  have h𝒰 : IsCovering (Opens.grothendieckTopology X) 𝒰 := by
    intro p hp
    obtain ⟨k, hk⟩ := Opens.mem_iSup.1 (hU hp)
    exact ⟨V k, homOfLE (hV k), ⟨V k, 𝟙 _, _, ⟨k⟩, rfl⟩, hk⟩
  obtain ⟨y, ψ, -⟩ := h𝒢.2 𝒰 h𝒰 x
    (fun k l T a b _ z α => ((f k l).rs (le_inf (leOfHom a) (leOfHom b))).toFun z α) (by
      intro k l T T' φ a b a' b' ha hb _ _ z z' c α
      beta_reduce
      have e := Isom.rs_rs (f k l) (le_inf (leOfHom a) (leOfHom b)) (leOfHom φ)
      have := Isom.rs_comp ((f k l).rs (le_inf (leOfHom a) (leOfHom b))) (leOfHom φ) c α
      rw [e] at this
      exact this) (by
      intro k l m T a b d _ _ z α
      have := congrArg (fun g => (g.rs (le_inf (le_inf (leOfHom a) (leOfHom b)) (leOfHom d))).toFun
        z α) (hf k l m)
      beta_reduce at this
      rw [Isom.rs_trans, Isom.rs_rs, Isom.rs_rs, Isom.rs_rs] at this
      exact this)
  exact ⟨y, fun k => ⟨(Isom.exists_ofMor (ψ k) rfl).choose⟩⟩

end MathlibExt.FibredGerbe

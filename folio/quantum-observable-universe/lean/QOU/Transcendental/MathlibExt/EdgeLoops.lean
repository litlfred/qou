import QOU.Transcendental.MathlibExt.PathClass
import QOU.Transcendental.MathlibExt.RealizationPaths

/-!
# Loops in the realization are products of edges

`SSet.exists_section`: let `K` be a simplicial set with one vertex and `φ` a continuous map from
`|K|` to a space. If `φ` sends the edges of `K` to null-homotopic loops, it sends all loops to
null-homotopic loops.
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {m n : ℕ} {Z : Type u} [TopologicalSpace Z]

instance (n : ℕ) : ContractibleSpace (simplex.{u} n) := contractibleSpace_simplex n

/-- The characteristic map of a simplex, followed by a map to a space. -/
noncomputable def along (φ : C(toTop.obj K, Z)) (x : K _⦋n⦌) : C(simplex.{u} n, Z) :=
  φ.comp (charMap x).hom

theorem push_vertices (θ : ⦋m⦌ ⟶ ⦋n⦌) (i : Fin (m + 1)) :
    push θ (vertices.{u} m i) = vertices n (θ.toOrderHom i) := by
  refine hom_ext_coord fun j => (push_apply θ _ j).trans ?_
  simp [vertices, Pi.single_apply, eq_comm]

theorem pointOf_vertices (h₀ : Subsingleton (K _⦋0⦌)) (x₀ : K _⦋0⦌) (x : K _⦋n⦌) (i : Fin (n + 1)) :
    pointOf x (vertices n i) = pointOf x₀ (vertices 0 0) := by
  let θ : ⦋0⦌ ⟶ ⦋n⦌ := SimplexCategory.const _ _ i
  rw [h₀.elim x₀ (K.map θ.op x), pointOf_map]
  exact congrArg _ (push_vertices θ 0).symm

theorem pathConnectedSpace (h₀ : Subsingleton (K _⦋0⦌)) (x₀ : K _⦋0⦌) :
    PathConnectedSpace (toTop.obj K) := by
  have j (p : toTop.obj K) : Joined (pointOf x₀ (vertices 0 0)) p := by
    obtain ⟨n, x, t, rfl⟩ := exists_pointOf p
    rw [← pointOf_vertices h₀ x₀ x 0]
    exact ⟨(PathConnectedSpace.somePath (vertices n 0) t).map (charMap x).hom.continuous⟩
  exact ⟨⟨pointOf x₀ (vertices 0 0)⟩, fun p q => (j p).symm.trans (j q)⟩

variable (φ : C(toTop.obj K, Z))

theorem mapClass_along_map (θ : ⦋m⦌ ⟶ ⦋n⦌) (x : K _⦋n⦌) (a b : simplex.{u} m) :
    mapClass (along φ (K.map θ.op x)) a b =
      eqToHom (fg_congr (congrArg φ (pointOf_map θ x a))) ≫
        mapClass (along φ x) (push θ a) (push θ b) ≫
        eqToHom (fg_congr (congrArg φ (pointOf_map θ x b).symm)) :=
  mapClass_map (along φ x) (along φ (K.map θ.op x)) ⟨push θ, (SimplexCategory.toTop.map θ).hom.continuous⟩
    (fun z => congrArg φ (pointOf_map θ x z)) a b

theorem eq_eqToHom {C : Type*} [Category C] {A B B' A' : C} {f : B ⟶ B'} {h : A = B} {h' : B' = A'}
    {e : A = A'} (he : eqToHom h ≫ f ≫ eqToHom h' = eqToHom e) :
    f = eqToHom (h.symm.trans (e.trans h'.symm)) := by
  subst h h'; simpa using he

theorem eq_conj {C : Type*} [Category C] {A B B' A' : C} {f : B ⟶ B'} {g : A ⟶ A'} {h : A = B}
    {h' : B' = A'} (he : eqToHom h ≫ f ≫ eqToHom h' = g) :
    f = eqToHom h.symm ≫ g ≫ eqToHom h'.symm := by
  subst h h'; simpa using he

theorem mapClass_vertices
    (edge : ∀ x : K _⦋1⦌, ∃ h, mapClass (along φ x) (vertices 1 0) (vertices 1 1) = eqToHom h)
    (x : K _⦋n⦌) (j : Fin (n + 1)) :
    ∃ h, mapClass (along φ x) (vertices n 0) (vertices n j) = eqToHom h := by
  let θ : ⦋1⦌ ⟶ ⦋n⦌ := SimplexCategory.mkHom ⟨![0, j], by
    intro a b hab
    fin_cases a <;> fin_cases b
    · exact le_rfl
    · exact Fin.zero_le _
    · exact absurd hab (by decide)
    · exact le_rfl⟩
  obtain ⟨h, e⟩ := edge (K.map θ.op x)
  have e' := eq_eqToHom ((mapClass_along_map φ θ x _ _).symm.trans e)
  exact ⟨_, eq_eqToHom ((mapClass_congr (along φ x) (push_vertices θ 0)
    (push_vertices θ 1)).symm.trans e')⟩

/-- If the edges are sent to null-homotopic loops, there is a compatible choice of paths from the base
point. -/
theorem exists_section (h₀ : Subsingleton (K _⦋0⦌)) (x₀ : K _⦋0⦌)
    (edge : ∀ x : K _⦋1⦌, ∃ h, mapClass (along φ x) (vertices 1 0) (vertices 1 1) = eqToHom h) :
    ∃ w : ∀ p : toTop.obj K, (⟨φ (pointOf x₀ (vertices 0 0))⟩ : FundamentalGroupoid Z) ⟶ ⟨φ p⟩,
      ∀ (p q : toTop.obj K) (γ : Path p q), w p ≫ pathClass (γ.map φ.continuous) = w q := by
  let b : FundamentalGroupoid Z := ⟨φ (pointOf x₀ (vertices 0 0))⟩
  let W (n : ℕ) (x : K _⦋n⦌) (t : simplex.{u} n) : b ⟶ ⟨φ (pointOf x t)⟩ :=
    eqToHom (fg_congr (congrArg φ (pointOf_vertices h₀ x₀ x 0).symm)) ≫
      mapClass (along φ x) (vertices n 0) t
  let S := Σ z : Z, (b ⟶ (⟨z⟩ : FundamentalGroupoid Z))
  have ext {z z' : Z} (g : b ⟶ ⟨z⟩) (g' : b ⟶ ⟨z'⟩) (h : z = z')
      (e : g ≫ eqToHom (fg_congr h) = g') : (⟨z, g⟩ : S) = ⟨z', g'⟩ := by
    subst h; simp at e; rw [e]
  let G : toTop.obj K → S := descFun (fun n x t => ⟨φ (pointOf x t), W n x t⟩) (by
    intro m n θ x t
    refine ext _ _ (congrArg φ (pointOf_map θ x t)) ?_
    obtain ⟨h, e⟩ := mapClass_vertices φ edge x (θ.toOrderHom 0)
    simp only [W, mapClass_along_map]
    rw [mapClass_congr (along φ x) (push_vertices θ 0) rfl]
    have := mapClass_comp (along φ x) (vertices n 0) (vertices n (θ.toOrderHom 0)) (push θ t)
    rw [e] at this
    change _ = _ ≫ mapClass (along φ x) (vertices n 0) (push θ t)
    rw [← this]
    simp)
  have hG (n) (x : K _⦋n⦌) (t) : G (pointOf x t) = ⟨φ (pointOf x t), W n x t⟩ :=
    descFun_pointOf _ _ x t
  have hp (p) : (G p).1 = φ p := by
    obtain ⟨n, x, t, rfl⟩ := exists_pointOf p
    rw [hG]
  let w (p) : b ⟶ ⟨φ p⟩ := (G p).2 ≫ eqToHom (fg_congr (hp p))
  have hw (n) (x : K _⦋n⦌) (t) : w (pointOf x t) = W n x t := by
    have h : ∀ (s : S) (e : s = ⟨φ (pointOf x t), W n x t⟩) (h : s.1 = φ (pointOf x t)),
        s.2 ≫ eqToHom (fg_congr h) = W n x t := by
      rintro _ rfl h; simp
    exact h _ (hG n x t) (hp _)
  refine ⟨w, fun p q γ => path_induction K
    (fun x y γ => w x ≫ pathClass (γ.map φ.continuous) = w y) ⟨?_, ?_⟩ ?_ p q γ⟩
  · intro x y γ γ' h e
    rw [← e, pathClass_eq_iff.mpr (h.symm.map φ)]
  · intro x y z γ γ' e e'
    rw [Path.map_trans, pathClass_trans, ← Category.assoc, e, e']
  · intro n x a b δ
    change w (pointOf x a) ≫ _ = w (pointOf x b)
    rw [hw, hw]
    have := mapClass_eq (along φ x) δ
    change _ ≫ pathClass (δ.map (along φ x).continuous) = _
    rw [this, Category.assoc, mapClass_comp]

end SSet

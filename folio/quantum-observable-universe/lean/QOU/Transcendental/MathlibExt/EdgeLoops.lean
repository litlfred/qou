import QOU.Transcendental.MathlibExt.PathClass
import QOU.Transcendental.MathlibExt.RealizationPaths

/-!
# Loops in the realization are products of edges

`SSet.exists_extension`: a choice of paths to the vertices of a realization that is compatible with
the edges extends to all points, compatibly with all paths.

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

/-- The point of the realization given by a vertex. -/
noncomputable abbrev vertexPoint (v : K _⦋0⦌) : toTop.obj K := pointOf v (vertices 0 0)

/-- A vertex of a simplex. -/
abbrev vert (x : K _⦋n⦌) (i : Fin (n + 1)) : K _⦋0⦌ := K.map (SimplexCategory.const ⦋0⦌ ⦋n⦌ i).op x

theorem pointOf_vert (x : K _⦋n⦌) (i : Fin (n + 1)) : vertexPoint (vert x i) = pointOf x (vertices n i) :=
  (pointOf_map _ x _).trans (congrArg _ (push_vertices _ 0))

theorem vert_map (θ : ⦋m⦌ ⟶ ⦋n⦌) (x : K _⦋n⦌) (i : Fin (m + 1)) :
    vert (K.map θ.op x) i = vert x (θ.toOrderHom i) :=
  (FunctorToTypes.map_comp_apply K θ.op (SimplexCategory.const ⦋0⦌ ⦋m⦌ i).op x).symm

/-- The class of the image of the edge from the vertex `i` to the vertex `j` of a simplex. -/
noncomputable def edgeClass (x : K _⦋n⦌) (i j : Fin (n + 1)) {v v' : K _⦋0⦌} (h : vert x i = v)
    (h' : vert x j = v') :
    (⟨φ (vertexPoint v)⟩ : FundamentalGroupoid Z) ⟶ ⟨φ (vertexPoint v')⟩ :=
  eqToHom (fg_congr (congrArg φ (by rw [← h, pointOf_vert]; rfl))) ≫
    mapClass (along φ x) (vertices n i) (vertices n j) ≫
    eqToHom (fg_congr (congrArg φ (by rw [← h', pointOf_vert]; rfl)))

theorem edgeClass_comp (x : K _⦋n⦌) (i j l : Fin (n + 1)) {v v' v'' : K _⦋0⦌} (h : vert x i = v)
    (h' : vert x j = v') (h'' : vert x l = v'') :
    edgeClass φ x i j h h' ≫ edgeClass φ x j l h' h'' = edgeClass φ x i l h h'' := by
  simp [edgeClass, ← mapClass_comp (along φ x) (vertices n i) (vertices n j) (vertices n l)]

theorem edgeClass_map (θ : ⦋m⦌ ⟶ ⦋n⦌) (x : K _⦋n⦌) (i j : Fin (m + 1)) {v v' : K _⦋0⦌}
    (h : vert (K.map θ.op x) i = v) (h' : vert (K.map θ.op x) j = v') :
    edgeClass φ (K.map θ.op x) i j h h' =
      edgeClass φ x (θ.toOrderHom i) (θ.toOrderHom j) ((vert_map θ x i).symm.trans h)
        ((vert_map θ x j).symm.trans h') := by
  rw [edgeClass, mapClass_along_map, mapClass_congr (along φ x) (push_vertices θ i) (push_vertices θ j)]
  simp [edgeClass]

theorem vertexSection_congr {b : FundamentalGroupoid Z} (W₀ : ∀ v : K _⦋0⦌, b ⟶ ⟨φ (vertexPoint v)⟩)
    {v v' : K _⦋0⦌} (h : v = v') :
    W₀ v ≫ eqToHom (fg_congr (congrArg (fun v => φ (vertexPoint v)) h)) = W₀ v' := by
  subst h; simp

/-- Compatibility with the edges gives compatibility with the edges at the vertex `0` of all
simplices. -/
theorem vertexSection_edge {b : FundamentalGroupoid Z} (W₀ : ∀ v : K _⦋0⦌, b ⟶ ⟨φ (vertexPoint v)⟩)
    (edge : ∀ x : K _⦋1⦌, W₀ (vert x 0) ≫ edgeClass φ x 0 1 rfl rfl = W₀ (vert x 1))
    (x : K _⦋n⦌) (j : Fin (n + 1)) :
    W₀ (vert x 0) ≫ edgeClass φ x 0 j rfl rfl = W₀ (vert x j) := by
  let θ : ⦋1⦌ ⟶ ⦋n⦌ := SimplexCategory.mkHom ⟨![0, j], by
    intro a b hab
    fin_cases a <;> fin_cases b
    · exact le_rfl
    · exact Fin.zero_le _
    · exact absurd hab (by decide)
    · exact le_rfl⟩
  have e := edge (K.map θ.op x)
  rw [edgeClass_map, ← vertexSection_congr φ W₀ (vert_map θ x 0).symm,
    ← vertexSection_congr φ W₀ (vert_map θ x 1).symm] at e
  have h₁ : vert x j = vert (K.map θ.op x) 1 := (vert_map θ x 1).symm
  rw [← cancel_mono (eqToHom (fg_congr (congrArg (fun v => φ (vertexPoint v)) h₁)))]
  refine Eq.trans ?_ e
  simp only [edgeClass, Category.assoc, eqToHom_trans, eqToHom_trans_assoc]
  rfl

/-- The paths to the points of a simplex. -/
noncomputable def simplexSection {b : FundamentalGroupoid Z}
    (W₀ : ∀ v : K _⦋0⦌, b ⟶ ⟨φ (vertexPoint v)⟩) (x : K _⦋n⦌) (t : simplex.{u} n) :
    b ⟶ ⟨φ (pointOf x t)⟩ :=
  W₀ (vert x 0) ≫ eqToHom (fg_congr (congrArg φ (pointOf_vert x 0))) ≫
    mapClass (along φ x) (vertices n 0) t

theorem simplexSection_map {b : FundamentalGroupoid Z}
    (W₀ : ∀ v : K _⦋0⦌, b ⟶ ⟨φ (vertexPoint v)⟩)
    (edge : ∀ x : K _⦋1⦌, W₀ (vert x 0) ≫ edgeClass φ x 0 1 rfl rfl = W₀ (vert x 1))
    (θ : ⦋m⦌ ⟶ ⦋n⦌) (x : K _⦋n⦌) (t : simplex.{u} m) :
    simplexSection φ W₀ (K.map θ.op x) t ≫ eqToHom (fg_congr (congrArg φ (pointOf_map θ x t))) =
      simplexSection φ W₀ x (push θ t) := by
  rw [simplexSection, simplexSection,
    ← mapClass_comp (along φ x) (vertices n 0) (vertices n (θ.toOrderHom 0)) (push θ t),
    mapClass_along_map, mapClass_congr (along φ x) (push_vertices θ 0) rfl,
    ← vertexSection_congr φ W₀ (vert_map θ x 0).symm, ← vertexSection_edge φ W₀ edge x]
  simp only [edgeClass, Category.assoc, eqToHom_trans, eqToHom_trans_assoc, eqToHom_refl,
    Category.comp_id]
  exact congrArg (_ ≫ _ ≫ _ ≫ ·) (Category.id_comp _)

theorem simplexSection_vertex {b : FundamentalGroupoid Z}
    (W₀ : ∀ v : K _⦋0⦌, b ⟶ ⟨φ (vertexPoint v)⟩) (v : K _⦋0⦌) :
    simplexSection φ W₀ v (vertices 0 0) = W₀ v := by
  have h : vert v 0 = v := by
    have : SimplexCategory.const ⦋0⦌ ⦋0⦌ 0 = 𝟙 _ := Subsingleton.elim _ _
    rw [vert, this]
    exact FunctorToTypes.map_id_apply K v
  rw [simplexSection, mapClass_self, ← vertexSection_congr φ W₀ h]
  exact congrArg _ (Category.comp_id _)

/-- A choice of paths to the vertices that is compatible with the edges extends to a choice of paths to
all points that is compatible with all paths. -/
theorem exists_extension {b : FundamentalGroupoid Z} (W₀ : ∀ v : K _⦋0⦌, b ⟶ ⟨φ (vertexPoint v)⟩)
    (edge : ∀ x : K _⦋1⦌, W₀ (vert x 0) ≫ edgeClass φ x 0 1 rfl rfl = W₀ (vert x 1)) :
    ∃ w : ∀ p : toTop.obj K, b ⟶ ⟨φ p⟩, (∀ v, w (vertexPoint v) = W₀ v) ∧
      ∀ (p q : toTop.obj K) (γ : Path p q), w p ≫ pathClass (γ.map φ.continuous) = w q := by
  let S := Σ z : Z, (b ⟶ (⟨z⟩ : FundamentalGroupoid Z))
  have ext {z z' : Z} (g : b ⟶ ⟨z⟩) (g' : b ⟶ ⟨z'⟩) (h : z = z')
      (e : g ≫ eqToHom (fg_congr h) = g') : (⟨z, g⟩ : S) = ⟨z', g'⟩ := by
    subst h; simp at e; rw [e]
  let G : toTop.obj K → S := descFun (fun n x t => ⟨φ (pointOf x t), simplexSection φ W₀ x t⟩) (by
    intro m n θ x t
    exact ext _ _ (congrArg φ (pointOf_map θ x t)) (simplexSection_map φ W₀ edge θ x t))
  have hG (n) (x : K _⦋n⦌) (t) : G (pointOf x t) = ⟨φ (pointOf x t), simplexSection φ W₀ x t⟩ :=
    descFun_pointOf _ _ x t
  have hp (p) : (G p).1 = φ p := by
    obtain ⟨n, x, t, rfl⟩ := exists_pointOf p
    rw [hG]
  let w (p) : b ⟶ ⟨φ p⟩ := (G p).2 ≫ eqToHom (fg_congr (hp p))
  have hw (n) (x : K _⦋n⦌) (t) : w (pointOf x t) = simplexSection φ W₀ x t := by
    have h : ∀ (s : S) (e : s = ⟨φ (pointOf x t), simplexSection φ W₀ x t⟩) (h : s.1 = φ (pointOf x t)),
        s.2 ≫ eqToHom (fg_congr h) = simplexSection φ W₀ x t := by
      rintro _ rfl h; simp
    exact h _ (hG n x t) (hp _)
  refine ⟨w, fun v => ?_, fun p q γ => path_induction K
    (fun x y γ => w x ≫ pathClass (γ.map φ.continuous) = w y) ⟨?_, ?_⟩ ?_ p q γ⟩
  · rw [hw]
    exact simplexSection_vertex φ W₀ v
  · intro x y γ γ' h e
    rw [← e, pathClass_eq_iff.mpr (h.symm.map φ)]
  · intro x y z γ γ' e e'
    rw [Path.map_trans, pathClass_trans, ← Category.assoc, e, e']
  · intro n x a b δ
    change w (pointOf x a) ≫ _ = w (pointOf x b)
    rw [hw, hw]
    have := mapClass_eq (along φ x) δ
    change _ ≫ pathClass (δ.map (along φ x).continuous) = _
    rw [this, simplexSection, simplexSection, Category.assoc, Category.assoc, mapClass_comp]

/-- If the edges are sent to null-homotopic loops, there is a compatible choice of paths from the base
point. -/
theorem exists_section (h₀ : Subsingleton (K _⦋0⦌)) (x₀ : K _⦋0⦌)
    (edge : ∀ x : K _⦋1⦌, ∃ h, mapClass (along φ x) (vertices 1 0) (vertices 1 1) = eqToHom h) :
    ∃ w : ∀ p : toTop.obj K, (⟨φ (vertexPoint x₀)⟩ : FundamentalGroupoid Z) ⟶ ⟨φ p⟩,
      ∀ (p q : toTop.obj K) (γ : Path p q), w p ≫ pathClass (γ.map φ.continuous) = w q := by
  obtain ⟨w, -, hw⟩ := exists_extension φ
    (fun v => eqToHom (fg_congr (congrArg (fun v => φ (vertexPoint v)) (h₀.elim x₀ v)))) fun x => by
      obtain ⟨h, e⟩ := edge x
      simp [edgeClass, e]
  exact ⟨w, hw⟩

end SSet

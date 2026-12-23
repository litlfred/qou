import MathlibExt.NerveCoverChains
import QOU.Transcendental.MathlibExt.ConeCovering
import QOU.Transcendental.MathlibExt.ConeSimplyConnected

/-!
# The covering of a mapping cone of classifying spaces is simply connected

Let `a : A →* P` and `π : P →* Q` be homomorphisms, with `π` surjective and the range of `a` equal to
the kernel of `π`. Then the covering `TopCat.coneCover a h` of the mapping cone of `BA ⟶ BP` is simply
connected (`TopCat.coneCover.simplyConnectedSpace`).
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

namespace copies

variable {Q : Type u} {K L : SSet.{u}}

/-- The copy in which a point lies. -/
noncomputable def index (Q : Type u) (K : SSet.{u}) : toTop.obj (copies Q K) → Q :=
  descFun (fun _ x _ => x.1) fun _ _ _ _ _ => rfl

theorem index_pointOf {n : ℕ} (x : (copies Q K) _⦋n⦌) (t : TopCat.simplex.{u} n) :
    index Q K (pointOf x t) = x.1 := descFun_pointOf _ _ x t

theorem index_map (f : K ⟶ L) (p : toTop.obj (copies Q K)) :
    index Q L (toTop.map (copies.map Q f) p) = index Q K p := by
  obtain ⟨n, x, t, rfl⟩ := exists_pointOf p
  rw [toTop_map_pointOf, index_pointOf, index_pointOf]; rfl

theorem exists_incl (p : toTop.obj (copies Q K)) :
    ∃ y, toTop.map (incl (index Q K p) K) y = p := by
  obtain ⟨n, x, t, rfl⟩ := exists_pointOf p
  rw [index_pointOf]
  exact ⟨pointOf x.2 t, toTop_map_pointOf _ _ t⟩

/-- Points of one copy have the same image in the copies of the point. -/
theorem map_toPoint_incl (q : Q) (y y' : toTop.obj K) :
    toTop.map (copies.map Q (toPoint K)) (toTop.map (incl q K) y) =
      toTop.map (copies.map Q (toPoint K)) (toTop.map (incl q K) y') := by
  have e (y) : toTop.map (copies.map Q (toPoint K)) (toTop.map (incl q K) y) =
      toTop.map (incl q Δ[0]) (toTop.map (toPoint K) y) :=
    ConcreteCategory.congr_hom ((toTop.map_comp (incl q K) (copies.map Q (toPoint K))).symm.trans
      (toTop.map_comp (toPoint K) (incl q Δ[0]))) y
  rw [e, e, subsingleton_toTop_point.elim (toTop.map (toPoint K) y)]

end copies

namespace nerveCover

variable {P Q A : Type u} [Group P] [Group Q] [Group A] (π : P →* Q)

/-- The simplex of the covering with given elements of `P` on its vertices. -/
def tuple {n : ℕ} (c : Fin (n + 1) → P) : (nerveCover π) _⦋n⦌ :=
  ⟨⟨nerveMk (op ⦋n⦌) (fun i j _ => c j * (c i)⁻¹) (fun i => mul_inv_cancel _)
    (fun i j l _ _ => by group), fun i => π (c i)⟩, fun i j h => by
      change π (c j) = π (c j * (c i)⁻¹) * π (c i)
      rw [← map_mul]; group⟩

variable {π}

theorem vertex_ext {v v' : (nerveCover π) _⦋0⦌} (h : v.1.2 0 = v'.1.2 0) : v = v' :=
  Subtype.ext (Prod.ext ((classifyingSpace.subsingleton_vertex P).elim _ _)
    (funext fun i => by rw [Fin.subsingleton_one.elim i 0]; exact h))

theorem exists_tuple {n : ℕ} (x : (nerveCover π) _⦋n⦌) (d : P) (h : π d = x.1.2 0) :
    ∃ c, c 0 = d ∧ tuple π c = x := by
  refine ⟨fun i => nerveArrow x.1.1 (Fin.zero_le i) * d, ?_, Subtype.ext (Prod.ext
    (nerve_ext fun i j hij => ?_) (funext fun i => ?_))⟩
  · dsimp only; rw [nerveArrow_self, one_mul]
  · change nerveArrow x.1.1 (Fin.zero_le j) * d * (nerveArrow x.1.1 (Fin.zero_le i) * d)⁻¹ = _
    rw [nerveArrow_trans x.1.1 (Fin.zero_le i) hij]; group
  · change π (nerveArrow x.1.1 (Fin.zero_le i) * d) = _
    rw [map_mul, h, x.2 0 i (Fin.zero_le i)]

variable {Z : Type u} [TopologicalSpace Z] (φ : C(toTop.obj (nerveCover π), Z))

theorem edgeClass_tuple {n : ℕ} (c : Fin (n + 1) → P) {i j : Fin (n + 1)} (hij : i ≤ j)
    {d e : P} (hd : c i = d) (he : c j = e)
    {v v' : (nerveCover π) _⦋0⦌} (h : vert (tuple π c) i = v) (h' : vert (tuple π c) j = v')
    (k : vert (tuple π ![d, e]) 0 = v) (k' : vert (tuple π ![d, e]) 1 = v') :
    edgeClass φ (tuple π c) i j h h' = edgeClass φ (tuple π ![d, e]) 0 1 k k' := by
  subst hd he
  let θ : ⦋1⦌ ⟶ ⦋n⦌ := SimplexCategory.mkHom ⟨![i, j], by
    intro a b hab
    fin_cases a <;> fin_cases b
    · exact le_rfl
    · exact hij
    · exact absurd hab (by decide)
    · exact le_rfl⟩
  have e : (nerveCover π).map θ.op (tuple π c) = tuple π ![c i, c j] := by
    have : c ∘ θ.toOrderHom = ![c i, c j] := by
      funext a; fin_cases a <;> rfl
    rw [← this]; rfl
  subst h h'
  revert k k'
  rw [← e]
  intro k k'
  exact (edgeClass_map φ θ (tuple π c) 0 1 k k').symm

end nerveCover

end SSet

namespace TopCat.coneCover

open SSet nerveCover

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q} (a : A →* P)
  (h : ∀ x, π (a x) = 1)

/-- The inclusion of the covering of `BP`. -/
noncomputable abbrev incl : toTop.obj (nerveCover π) ⟶ coneCover a h :=
  doubleCylinder.incl (left a h) (right Q A)

/-- The edges of a copy of `BA` are null-homotopic. -/
theorem edgeClass_lift_null (q : Q) (z : (nerve (SingleObj A)) _⦋1⦌)
    (y : (copies Q (nerve (SingleObj A))) _⦋1⦌) (hy : y = (copies.incl q _).app _ z)
    {v v' : (nerveCover π) _⦋0⦌} (k : vert ((nerveCover.lift a h).app _ y) 0 = v)
    (k' : vert ((nerveCover.lift a h).app _ y) 1 = v') :
    ∃ H, edgeClass (incl a h).hom ((nerveCover.lift a h).app _ y) 0 1 k k' = eqToHom H := by
  have pt (t) : pointOf y t = toTop.map (copies.incl q _) (pointOf z t) := by
    rw [hy]; exact (toTop_map_pointOf _ z t).symm
  have h₀ := classifyingSpace.subsingleton_vertex A
  let x₀ := (groupHomology.barEquiv A 0).symm 1
  have ends : pointOf y (vertices 1 1) = pointOf y (vertices 1 0) :=
    (pt _).trans ((congrArg _ ((pointOf_vertices h₀ x₀ z 1).trans
      (pointOf_vertices h₀ x₀ z 0).symm)).trans (pt _).symm)
  obtain ⟨H, main⟩ := doubleCylinder.edge_null (left a h) (right Q A) (𝟙 _) (𝟙 _)
    (nerveCover.lift a h) rfl y ends
    (fun t => (congrArg (right Q A) (pt t)).trans ((copies.map_toPoint_incl _ _ _).trans
      (congrArg (right Q A) (pt _)).symm))
  have hv : vertexPoint v' = vertexPoint v := by
    rw [← k, ← k', pointOf_vert, pointOf_vert, ← toTop_map_pointOf, ← toTop_map_pointOf, ends]
  refine ⟨fg_congr (congrArg _ hv.symm), (congrArg (fun f => eqToHom _ ≫ f ≫ eqToHom _) main).trans ?_⟩
  rw [eqToHom_trans, eqToHom_trans]

theorem tuple_eq_lift {d e : P} {x : A} (hx : a x = e * d⁻¹) :
    tuple π ![d, e] = (nerveCover.lift a h).app _ ((copies.incl (π d) _).app _
      (nerveMk (op ⦋1⦌) (fun i j _ => ![1, x] j * (![1, x] i)⁻¹) (fun i => mul_inv_cancel _)
        (fun i j l _ _ => by group) : (nerve (SingleObj A)) _⦋1⦌)) := by
  have hπ : π e = π d := by
    have := h x
    rwa [hx, map_mul, map_inv, mul_inv_eq_one] at this
  refine Subtype.ext (Prod.ext (nerve_ext fun i j hij => ?_) (funext fun i => ?_))
  · change ![d, e] j * (![d, e] i)⁻¹ = a (![1, x] j * (![1, x] i)⁻¹)
    fin_cases i <;> fin_cases j
    · simp
    · simp [hx]
    · exact absurd hij (by decide)
    · simp
  · change π (![d, e] i) = π d
    fin_cases i
    · rfl
    · exact hπ

/-- The edges that come from `A` are null-homotopic. -/
theorem edgeClass_null {d e : P} (hde : e * d⁻¹ ∈ a.range) {v v' : (nerveCover π) _⦋0⦌}
    (k : vert (tuple π ![d, e]) 0 = v) (k' : vert (tuple π ![d, e]) 1 = v') :
    ∃ H, edgeClass (incl a h).hom (tuple π ![d, e]) 0 1 k k' = eqToHom H := by
  obtain ⟨x, hx⟩ := hde
  revert k k'
  rw [tuple_eq_lift a h hx]
  exact edgeClass_lift_null a h _ _ _ rfl

theorem vert_tuple_zero {d e : P} {v : (nerveCover π) _⦋0⦌} (hd : π d = v.1.2 0) :
    vert (tuple π ![d, e]) 0 = v := vertex_ext hd

theorem vert_tuple_one {d e : P} {v : (nerveCover π) _⦋0⦌} (he : π e = v.1.2 0) :
    vert (tuple π ![d, e]) 1 = v := vertex_ext he

/-- The class of the edge with given elements of `P` at its ends. -/
noncomputable def tupleClass (d e : P) {v v' : (nerveCover π) _⦋0⦌} (hd : π d = v.1.2 0)
    (he : π e = v'.1.2 0) : (⟨incl a h (vertexPoint v)⟩ : FundamentalGroupoid (coneCover a h)) ⟶
      ⟨incl a h (vertexPoint v')⟩ :=
  edgeClass (incl a h).hom (tuple π ![d, e]) 0 1 (vert_tuple_zero hd) (vert_tuple_one he)

theorem tupleClass_comp (c d e : P) {v v' v'' : (nerveCover π) _⦋0⦌} (hc : π c = v.1.2 0)
    (hd : π d = v'.1.2 0) (he : π e = v''.1.2 0) :
    tupleClass a h c d hc hd ≫ tupleClass a h d e hd he = tupleClass a h c e hc he := by
  have t₀ : vert (tuple π ![c, d, e]) 0 = v := vertex_ext hc
  have t₁ : vert (tuple π ![c, d, e]) 1 = v' := vertex_ext hd
  have t₂ : vert (tuple π ![c, d, e]) 2 = v'' := vertex_ext he
  have e₀ := edgeClass_tuple (incl a h).hom ![c, d, e] (i := 0) (j := 1) (by decide)
    (d := c) (e := d) rfl rfl t₀ t₁ (vert_tuple_zero hc) (vert_tuple_one hd)
  have e₁ := edgeClass_tuple (incl a h).hom ![c, d, e] (i := 1) (j := 2) (by decide)
    (d := d) (e := e) rfl rfl t₁ t₂ (vert_tuple_zero hd) (vert_tuple_one he)
  have e₂ := edgeClass_tuple (incl a h).hom ![c, d, e] (i := 0) (j := 2) (by decide)
    (d := c) (e := e) rfl rfl t₀ t₂ (vert_tuple_zero hc) (vert_tuple_one he)
  rw [tupleClass, tupleClass, tupleClass, ← e₀, ← e₁, ← e₂]
  exact edgeClass_comp (incl a h).hom _ 0 1 2 t₀ t₁ t₂

theorem tupleClass_null (d e : P) (hde : e * d⁻¹ ∈ a.range) {v : (nerveCover π) _⦋0⦌}
    (hd : π d = v.1.2 0) (he : π e = v.1.2 0) : tupleClass a h d e hd he = 𝟙 _ := by
  obtain ⟨H, null⟩ := edgeClass_null a h hde (vert_tuple_zero hd) (vert_tuple_one he)
  exact null.trans (eqToHom_refl _ _)

/-- The class of the edge from `1` to `d` depends only on the image of `d` in `Q`. -/
theorem tupleClass_eq (ha : π.ker = a.range) (c d e : P) {v v' : (nerveCover π) _⦋0⦌}
    (hc : π c = v.1.2 0) (hd : π d = v'.1.2 0) (he : π e = v'.1.2 0) :
    tupleClass a h c d hc hd = tupleClass a h c e hc he := by
  rw [← tupleClass_comp a h c d e hc hd he, tupleClass_null a h d e (ha ▸ by
    change π (e * d⁻¹) = 1
    rw [map_mul, map_inv, hd, he, mul_inv_cancel]) hd he, Category.comp_id]

/-- The points of the covering of `BP` can be joined to a base point in the covering of the mapping
cone, compatibly with all paths. -/
theorem exists_paths (hπ : Function.Surjective π) (ha : π.ker = a.range) :
    ∃ (b : FundamentalGroupoid (coneCover a h)) (W : ∀ y, b ⟶ ⟨incl a h y⟩),
      ∀ (y y') (γ : Path y y'), W y ≫ pathClass (γ.map (incl a h).hom.continuous) = W y' := by
  choose s hs using hπ
  let v₁ : (nerveCover π) _⦋0⦌ := tuple π fun _ => 1
  obtain ⟨W, -, hW⟩ := exists_extension (incl a h).hom (b := ⟨incl a h (vertexPoint v₁)⟩)
    (fun v => tupleClass a h 1 (s (v.1.2 0)) (v := v₁) rfl (hs _)) fun x => by
    obtain ⟨c, -, rfl⟩ := exists_tuple x (s (x.1.2 0)) (hs _)
    have e₄ : edgeClass (incl a h).hom (tuple π c) 0 1 rfl rfl = tupleClass a h (c 0) (c 1) rfl rfl :=
      edgeClass_tuple (incl a h).hom c (i := 0) (j := 1) (by decide) (d := c 0) (e := c 1)
        rfl rfl rfl rfl (vert_tuple_zero rfl) (vert_tuple_one rfl)
    refine (congrArg₂ (· ≫ ·) (tupleClass_eq a h ha 1 _ (c 0) rfl (hs _) rfl) e₄).trans ?_
    exact (tupleClass_comp a h 1 (c 0) (c 1) rfl rfl rfl).trans
      (tupleClass_eq a h ha 1 _ _ rfl rfl (hs _))
  exact ⟨_, W, hW⟩

omit [Group Q] in
theorem right_surjective : Function.Surjective (right Q A) := by
  refine surjective_toTop_map fun n y => ⟨(y.1, nerveMk (op ⦋n⦌) (fun _ _ _ => 1)
    (fun _ => rfl) (fun _ _ _ _ _ => (one_mul 1).symm)), Prod.ext rfl ?_⟩
  refine stdSimplex.objEquiv.injective (SimplexCategory.Hom.ext _ _ (OrderHom.ext _ _
    (funext fun i => ?_)))
  exact Subsingleton.elim (α := Fin 1) _ _

omit [Group Q] in
/-- Two points over the same cone point are joined by a path over that point. -/
theorem right_fiber (x x' : toTop.obj (copies Q (nerve (SingleObj A))))
    (e : right Q A x = right Q A x') : ∃ δ : Path x x', ∀ t, right Q A (δ t) = right Q A x := by
  have i : copies.index Q _ x = copies.index Q _ x' := by
    rw [← copies.index_map (toPoint _) x, ← copies.index_map (toPoint _) x']
    exact congrArg _ e
  obtain ⟨y, hy⟩ := copies.exists_incl x
  obtain ⟨y', hy'⟩ := copies.exists_incl x'
  rw [← i] at hy'
  let δ := PathConnectedSpace.somePath (X := classifyingSpace A) y y'
  exact ⟨(δ.map (toTop.map (copies.incl (copies.index Q _ x) _)).hom.continuous).cast
    hy.symm hy'.symm, fun t => (copies.map_toPoint_incl _ (δ t) y).trans (congrArg (right Q A) hy)⟩

theorem path_const {v v' : toTop.obj (copies Q (Δ[0] : SSet.{u}))} (γ : Path v v') (t : I) :
    γ t = v :=
  ((copies.isCoveringMap_proj Q (Δ[0] : SSet.{u})).const_of_comp γ.continuous
    (fun _ _ => subsingleton_toTop_point.elim _ _) t 0).trans γ.source

/-- **The covering of the mapping cone is simply connected** if `π` is surjective with kernel the range
of `a`. -/
theorem simplyConnectedSpace (hπ : Function.Surjective π) (ha : π.ker = a.range) :
    SimplyConnectedSpace (coneCover a h) := by
  obtain ⟨b, W, hW⟩ := exists_paths a h hπ ha
  exact doubleCylinder.simplyConnectedSpace_of_fibers W hW right_surjective right_fiber
    fun _ _ => path_const

end TopCat.coneCover

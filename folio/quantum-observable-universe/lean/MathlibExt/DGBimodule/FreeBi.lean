import MathlibExt.DGBimodule.Lifting

/-!
# Free complexes of bimodules

* `Fr`: the tensor product `S ⊗ T` over `R`, with the action of `S` on the first factor and of `T` on the second. It is free
  of rank one among the modules with commuting actions of `S` and `T`.
* `freeCpx`: a complex whose underlying module is free with basis `I`, where the differential of a basis element is given.
-/

set_option autoImplicit false

open TensorProduct DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u v w

variable {R S T : Type u} {G : Type v} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [AddCommGroup G]
  [DecidableEq G] {𝒮 : G → Submodule R S} {𝒯 : G → Submodule R T}

section Fr

variable (R S T) in
/-- The free module of rank one for commuting actions of `S` and `T`. -/
def Fr : Type u := S ⊗[R] T

instance : AddCommGroup (Fr R S T) := inferInstanceAs (AddCommGroup (S ⊗[R] T))
instance : Module R (Fr R S T) := inferInstanceAs (Module R (S ⊗[R] T))
instance frModS : Module S (Fr R S T) := inferInstanceAs (Module S (S ⊗[R] T))
instance : IsScalarTower R S (Fr R S T) := inferInstanceAs (IsScalarTower R S (S ⊗[R] T))

variable (R) in
/-- The element `a ⊗ b`. -/
def fr (a : S) (b : T) : Fr R S T := a ⊗ₜ[R] b

/-- The action of `T` on the second factor. -/
def frR : T →ₐ[R] Module.End R (S ⊗[R] T) where
  toFun a := (Algebra.lsmul R R T a).lTensor S
  map_one' := by rw [map_one]; exact LinearMap.lTensor_id _ _
  map_mul' a b := by rw [map_mul]; exact LinearMap.lTensor_comp _ _ _
  map_zero' := by rw [map_zero]; exact LinearMap.lTensor_zero _
  map_add' a b := by rw [map_add]; exact LinearMap.lTensor_add _ _ _
  commutes' r := TensorProduct.ext' fun x y => by
    change x ⊗ₜ[R] (algebraMap R T r • y) = r • (x ⊗ₜ[R] y)
    rw [algebraMap_smul, TensorProduct.tmul_smul]

instance frModT : Module T (Fr R S T) := Module.compHom (S ⊗[R] T) (frR (R := R) (S := S) (T := T)).toRingHom

theorem fr_ext {N : Type*} [AddCommGroup N] [Module R N] {f g : Fr R S T →ₗ[R] N}
    (h : ∀ a b, f (fr R a b) = g (fr R a b)) : f = g :=
  TensorProduct.ext' (g := (f : S ⊗[R] T →ₗ[R] N)) (h := g) h

theorem fr_induction {p : Fr R S T → Prop} (h0 : p 0) (ht : ∀ a b, p (fr R a b)) (ha : ∀ z w, p z → p w → p (z + w))
    (z : Fr R S T) : p z := TensorProduct.induction_on z h0 ht ha

theorem smul_fr (c a : S) (b : T) : c • fr R a b = fr R (c * a) b := rfl
theorem smul_fr' (c : T) (a : S) (b : T) : c • fr R a b = fr R a (c * b) := rfl

instance : IsScalarTower R T (Fr R S T) := ⟨fun r a z => by
  change frR (r • a) z = r • frR a z; rw [map_smul]; rfl⟩
instance : SMulCommClass S T (Fr R S T) := ⟨fun a b z => by
  refine fr_induction (p := fun z => a • b • z = b • a • z) (by simp only [smul_zero]) (fun x y => rfl)
    (fun z w hz hw => ?_) z
  simp only [smul_add, hz, hw]⟩

variable {M : Type*} [AddCommGroup M] [Module R M] [Module S M] [Module T M] [IsScalarTower R S M] [IsScalarTower R T M]
  [SMulCommClass S T M]

/-- The map `a ⊗ b ↦ a b m`. -/
def act (m : M) : Fr R S T →ₗ[R] M :=
  TensorProduct.lift ((LinearMap.lcomp R M ((LinearMap.toSpanSingleton T M m).restrictScalars R)) ∘ₗ
    (Algebra.lsmul R R M (A := S)).toLinearMap)

omit [SMulCommClass S T M] in
theorem act_fr (m : M) (a : S) (b : T) : act m (fr R a b) = a • b • m := by
  exact TensorProduct.lift.tmul (R := R) _ _

omit [SMulCommClass S T M] in
theorem act_left (m : M) (a : S) (z : Fr R S T) : act m (a • z) = a • act m z :=
  LinearMap.congr_fun (fr_ext (f := act m ∘ₗ Algebra.lsmul R R (Fr R S T) a) (g := Algebra.lsmul R R M a ∘ₗ act m)
    fun x y => by
      change act m (a • fr R x y) = a • act m (fr R x y)
      rw [smul_fr, act_fr, act_fr, mul_smul]) z

theorem act_right (m : M) (a : T) (z : Fr R S T) : act m (a • z) = a • act m z :=
  LinearMap.congr_fun (fr_ext (f := act m ∘ₗ Algebra.lsmul R R (Fr R S T) a) (g := Algebra.lsmul R R M a ∘ₗ act m)
    fun x y => by
      change act m (a • fr R x y) = a • act m (fr R x y)
      rw [smul_fr', act_fr, act_fr, mul_smul, ← smul_comm x a]) z

variable (𝒮 𝒯) in
/-- The grading of `S ⊗ T`. -/
def frGr (g : G) : Submodule R (Fr R S T) := tensorGr 𝒮 𝒯 g

theorem frGr_internal (hS : IsInternal 𝒮) (hT : IsInternal 𝒯) : IsInternal (frGr 𝒮 𝒯) := tensor_internal hS hT

omit [DecidableEq G] in
theorem frGr_induction {g : G} {N : Type*} [AddCommGroup N] [Module R N] {f : Fr R S T →ₗ[R] N} {K : Submodule R N}
    (h : ∀ i j, i + j = g → ∀ a ∈ 𝒮 i, ∀ b ∈ 𝒯 j, f (fr R a b) ∈ K) {z : Fr R S T} (hz : z ∈ frGr 𝒮 𝒯 g) : f z ∈ K := by
  have : frGr 𝒮 𝒯 g ≤ K.comap f := Submodule.span_le.2 (by
    rintro _ ⟨i, j, hij, x, hx, y, hy, rfl⟩; exact h i j hij x hx y hy)
  exact this hz

omit [DecidableEq G] in
theorem fr_mem {i j g : G} (h : i + j = g) {a : S} (ha : a ∈ 𝒮 i) {b : T} (hb : b ∈ 𝒯 j) : fr R a b ∈ frGr 𝒮 𝒯 g :=
  tmul_mem h ha hb

end Fr

section Free

variable {I : Type w} (c : I → ℤ) (γ : I → G)

variable (R S T) in
/-- The free module with basis `I`. -/
abbrev FrI (I : Type w) : Type (max w u) := I →₀ Fr R S T

variable (R S T) in
/-- The basis element `i`. -/
def bas (i : I) : FrI R S T I := Finsupp.single i (fr R 1 1)

theorem single_fr (i : I) (a : S) (b : T) : Finsupp.single i (fr R a b) = a • b • bas R S T i := by
  rw [bas, Finsupp.smul_single, Finsupp.smul_single, smul_fr', smul_fr, mul_one, mul_one]

/-- Linear maps that agree on the elements `a b e` for `e` in the basis are equal. -/
theorem frI_ext {N : Type*} [AddCommGroup N] [Module R N] {f g : FrI R S T I →ₗ[R] N}
    (h : ∀ (i : I) (a : S) (b : T), f (a • b • bas R S T i) = g (a • b • bas R S T i)) : f = g := by
  refine Finsupp.lhom_ext' fun i => fr_ext fun a b => ?_
  have := h i a b
  rw [← single_fr] at this; exact this

variable {M : Type*} [AddCommGroup M] [Module R M] [Module S M] [Module T M] [IsScalarTower R S M] [IsScalarTower R T M]
  [SMulCommClass S T M]

/-- The map linear for both actions with given values on the basis. -/
def ext (m : I → M) : FrI R S T I →ₗ[R] M := Finsupp.lsum R fun i => act (m i)

omit [SMulCommClass S T M] in
theorem ext_bas (m : I → M) (i : I) : ext m (bas R S T i) = m i := by
  rw [ext, bas, Finsupp.lsum_single, act_fr, one_smul, one_smul]

omit [SMulCommClass S T M] in
theorem ext_left (m : I → M) (a : S) (z : FrI R S T I) : ext m (a • z) = a • ext m z :=
  LinearMap.congr_fun (Finsupp.lhom_ext (φ := ext m ∘ₗ Algebra.lsmul R R _ a) (ψ := Algebra.lsmul R R M a ∘ₗ ext m)
    fun i x => by
      change ext m (a • Finsupp.single i x) = a • ext m (Finsupp.single i x)
      rw [Finsupp.smul_single, ext, Finsupp.lsum_single, Finsupp.lsum_single, act_left]) z

theorem ext_right (m : I → M) (a : T) (z : FrI R S T I) : ext m (a • z) = a • ext m z :=
  LinearMap.congr_fun (Finsupp.lhom_ext (φ := ext m ∘ₗ Algebra.lsmul R R _ a) (ψ := Algebra.lsmul R R M a ∘ₗ ext m)
    fun i x => by
      change ext m (a • Finsupp.single i x) = a • ext m (Finsupp.single i x)
      rw [Finsupp.smul_single, ext, Finsupp.lsum_single, Finsupp.lsum_single, act_right]) z

omit [SMulCommClass S T M] in
/-- The values of the map lie in every submodule, stable for both actions, that contains the values on the basis. -/
theorem ext_mem_of_stable {K : Submodule R M} (hl : ∀ (a : S), ∀ x ∈ K, a • x ∈ K) (hr : ∀ (b : T), ∀ x ∈ K, b • x ∈ K)
    {m : I → M} (hm : ∀ i, m i ∈ K) (z : FrI R S T I) : ext m z ∈ K := by
  induction z using Finsupp.induction_linear with
  | zero => rw [map_zero]; exact zero_mem _
  | add x y hx hy => rw [map_add]; exact add_mem hx hy
  | single i x =>
    rw [ext, Finsupp.lsum_single]
    refine fr_induction (p := fun x => act (m i) x ∈ K) (by simp only [map_zero]; exact zero_mem _) (fun a b => ?_)
      (fun x y hx hy => by simp only [map_add]; exact add_mem hx hy) x
    beta_reduce; rw [act_fr]; exact hl a _ (hr b _ (hm i))

variable (𝒮 𝒯) in
/-- The part of the summand `i` in degree `(p, g)`, if the basis element `i` has degree `(c i, γ i)`. -/
def cellGr (i : I) (j : ℤ × G) : Submodule R (Fr R S T) := if c i = j.1 then frGr 𝒮 𝒯 (j.2 - γ i) else ⊥

variable (𝒮 𝒯) in
/-- The grading of the free module, for basis elements of degree `(c i, γ i)`. -/
def freeGr (j : ℤ × G) : Submodule R (FrI R S T I) where
  carrier := {f | ∀ i, f i ∈ cellGr 𝒮 𝒯 c γ i j}
  add_mem' hf hg i := add_mem (hf i) (hg i)
  zero_mem' _ := zero_mem _
  smul_mem' r _ hf i := Submodule.smul_mem _ r (hf i)

omit [DecidableEq G] in
theorem single_mem_freeGr {i : I} {j : ℤ × G} {x : Fr R S T} (hx : x ∈ cellGr 𝒮 𝒯 c γ i j) :
    Finsupp.single i x ∈ freeGr 𝒮 𝒯 c γ j := fun k => by
  obtain rfl | h := eq_or_ne k i
  · rw [Finsupp.single_eq_same]; exact hx
  · rw [Finsupp.single_eq_of_ne h]; exact zero_mem _

theorem freeGr_internal (hS : IsInternal 𝒮) (hT : IsInternal 𝒯) : IsInternal (freeGr (I := I) 𝒮 𝒯 c γ) := by
  let q : ℤ × G → I → Fr R S T →ₗ[R] Fr R S T := fun j i => if c i = j.1 then proj (frGr_internal hS hT) (j.2 - γ i) else 0
  let π : ℤ × G → FrI R S T I →ₗ[R] FrI R S T I := fun j => Finsupp.lsum R fun i => Finsupp.lsingle i ∘ₗ q j i
  have hπ : ∀ j f i, π j f i = q j i (f i) := fun j f i => by
    refine LinearMap.congr_fun (Finsupp.lhom_ext (φ := Finsupp.lapply i ∘ₗ π j) (ψ := q j i ∘ₗ Finsupp.lapply i)
      fun k x => ?_) f
    change (Finsupp.lsum R (fun i => Finsupp.lsingle i ∘ₗ q j i) (Finsupp.single k x)) i = q j i (Finsupp.single k x i)
    rw [Finsupp.lsum_single]
    change Finsupp.single k (q j k x) i = _
    obtain rfl | h := eq_or_ne i k
    · rw [Finsupp.single_eq_same, Finsupp.single_eq_same]
    · rw [Finsupp.single_eq_of_ne h, Finsupp.single_eq_of_ne h, map_zero]
  refine isInternal_of_proj ?_ π (fun j f hf => Finsupp.ext fun i => ?_) fun j k hjk f hf => Finsupp.ext fun i => ?_
  · rw [eq_top_iff]
    rintro f -
    induction f using Finsupp.induction_linear with
    | zero => exact zero_mem _
    | add f g hf hg => exact add_mem hf hg
    | single i x =>
      refine induction (frGr_internal hS hT) (p := fun x => Finsupp.single i x ∈ ⨆ j, freeGr 𝒮 𝒯 c γ j) ?_
        (fun x y hx hy => ?_) (fun g x hx => ?_) x
      · beta_reduce; rw [Finsupp.single_zero]; exact zero_mem _
      · beta_reduce; rw [Finsupp.single_add]; exact add_mem hx hy
      · refine Submodule.mem_iSup_of_mem (c i, g + γ i) (single_mem_freeGr c γ ?_)
        rw [cellGr, if_pos rfl, add_sub_cancel_right]; exact hx
  · have := hf i
    rw [hπ]; rw [cellGr] at this
    simp only [q]
    split_ifs at this ⊢ with h
    · exact proj_same _ this
    · exact ((Submodule.mem_bot R).1 this).symm
  · have := hf i
    rw [hπ]; rw [cellGr] at this
    simp only [q]
    split_ifs with h
    · split_ifs at this with h'
      · exact proj_ne _ (fun e => hjk (Prod.ext (h'.symm.trans h) (sub_left_injective e))) this
      · rw [(Submodule.mem_bot R).1 this, map_zero]; rfl
    · rfl

omit [DecidableEq G] in
theorem bas_mem (h1 : (1 : S) ∈ 𝒮 0) (h1' : (1 : T) ∈ 𝒯 0) (i : I) : bas R S T i ∈ freeGr 𝒮 𝒯 c γ (c i, γ i) := by
  refine single_mem_freeGr c γ ?_
  rw [cellGr, if_pos rfl]
  exact fr_mem (by rw [add_zero, sub_self]) h1 h1'

omit [DecidableEq G] in
theorem frGr_left (hS : ∀ {g h : G} {a b : S}, a ∈ 𝒮 g → b ∈ 𝒮 h → a * b ∈ 𝒮 (g + h)) {g h : G} {a : S} {z : Fr R S T}
    (ha : a ∈ 𝒮 g) (hz : z ∈ frGr 𝒮 𝒯 h) : a • z ∈ frGr 𝒮 𝒯 (g + h) :=
  frGr_induction (K := frGr 𝒮 𝒯 (g + h)) (f := Algebra.lsmul R R (Fr R S T) a)
    (fun i j hij x hx y hy => fr_mem (by rw [add_assoc, hij]) (hS ha hx) hy) hz

omit [DecidableEq G] in
theorem frGr_right (hT : ∀ {g h : G} {a b : T}, a ∈ 𝒯 g → b ∈ 𝒯 h → a * b ∈ 𝒯 (g + h)) {g h : G} {a : T} {z : Fr R S T}
    (ha : a ∈ 𝒯 g) (hz : z ∈ frGr 𝒮 𝒯 h) : a • z ∈ frGr 𝒮 𝒯 (g + h) :=
  frGr_induction (K := frGr 𝒮 𝒯 (g + h)) (f := Algebra.lsmul R R (Fr R S T) a)
    (fun i j hij x hx y hy => fr_mem (i := i) (j := g + j) (by rw [add_left_comm, hij]) hx (hT ha hy)) hz

omit [DecidableEq G] [SMulCommClass S T M] in
/-- The map with given homogeneous values on the basis is homogeneous. -/
theorem ext_mem {N : ℤ × G → Submodule R M}
    (hl : ∀ {p : ℤ} {g h : G} {a : S} {x : M}, a ∈ 𝒮 g → x ∈ N (p, h) → a • x ∈ N (p, g + h))
    (hr : ∀ {p : ℤ} {g h : G} {a : T} {x : M}, a ∈ 𝒯 g → x ∈ N (p, h) → a • x ∈ N (p, g + h))
    {m : I → M} {k : ℤ} {l : G} (hm : ∀ i, m i ∈ N (c i + k, γ i + l)) {p : ℤ} {g : G} {z : FrI R S T I}
    (hz : z ∈ freeGr 𝒮 𝒯 c γ (p, g)) : ext m z ∈ N (p + k, g + l) := by
  rw [ext, Finsupp.lsum_apply]
  refine Submodule.sum_mem _ fun i _ => ?_
  have := hz i
  rw [cellGr] at this
  change act (m i) (z i) ∈ _
  split_ifs at this with h
  · refine frGr_induction (K := N (p + k, g + l)) (f := act (m i)) (fun x y hxy a ha b hb => ?_) this
    rw [act_fr]
    have h2 := hl ha (hr hb (hm i))
    rw [show x + (y + (γ i + l)) = g + l by rw [← add_assoc, hxy, ← add_assoc]; simp, h] at h2
    exact h2
  · rw [(Submodule.mem_bot R).1 this, map_zero]; exact zero_mem _

omit [DecidableEq G] in
theorem freeGr_left (hS : ∀ {g h : G} {a b : S}, a ∈ 𝒮 g → b ∈ 𝒮 h → a * b ∈ 𝒮 (g + h)) {p : ℤ} {g h : G} {a : S}
    {z : FrI R S T I} (ha : a ∈ 𝒮 g) (hz : z ∈ freeGr 𝒮 𝒯 c γ (p, h)) : a • z ∈ freeGr 𝒮 𝒯 c γ (p, g + h) := fun i => by
  have := hz i
  rw [cellGr] at this ⊢
  split_ifs at this ⊢
  · have h2 := frGr_left hS ha this
    rwa [← add_sub_assoc] at h2
  · rw [Finsupp.smul_apply, (Submodule.mem_bot R).1 this, smul_zero]; exact zero_mem _

omit [DecidableEq G] in
theorem freeGr_right (hT : ∀ {g h : G} {a b : T}, a ∈ 𝒯 g → b ∈ 𝒯 h → a * b ∈ 𝒯 (g + h)) {p : ℤ} {g h : G} {a : T}
    {z : FrI R S T I} (ha : a ∈ 𝒯 g) (hz : z ∈ freeGr 𝒮 𝒯 c γ (p, h)) : a • z ∈ freeGr 𝒮 𝒯 c γ (p, g + h) := fun i => by
  have := hz i
  rw [cellGr] at this ⊢
  split_ifs at this ⊢
  · have h2 := frGr_right hT ha this
    rwa [← add_sub_assoc] at h2
  · rw [Finsupp.smul_apply, (Submodule.mem_bot R).1 this, smul_zero]; exact zero_mem _

/-- **The complex with free underlying module**, for a basis `I` with basis elements of degree `(c i, γ i)` and given
values `w i` of the differential. -/
def freeCpx {I : Type} (c : I → ℤ) (γ : I → G) (hS : IsInternal 𝒮) (hT : IsInternal 𝒯) (hmS : ∀ {g h : G} {a b : S}, a ∈ 𝒮 g → b ∈ 𝒮 h → a * b ∈ 𝒮 (g + h))
    (hmT : ∀ {g h : G} {a b : T}, a ∈ 𝒯 g → b ∈ 𝒯 h → a * b ∈ 𝒯 (g + h)) (w : I → FrI R S T I)
    (hw : ∀ i, w i ∈ freeGr 𝒮 𝒯 c γ (c i + 1, γ i)) (hww : ∀ i, ext w (w i) = 0) : BiCpx 𝒮 𝒯 where
  X := FrI R S T I
  gr := freeGr 𝒮 𝒯 c γ
  internal := freeGr_internal c γ hS hT
  left_mem ha hx := freeGr_left c γ hmS ha hx
  right_mem ha hx := freeGr_right c γ hmT ha hx
  d := ext w
  d_left := ext_left w
  d_right := ext_right w
  d_mem {p g x} hx := by
    have := ext_mem (N := freeGr 𝒮 𝒯 c γ) c γ (freeGr_left c γ hmS) (freeGr_right c γ hmT) (m := w) (k := 1) (l := 0)
      (fun i => by rw [add_zero]; exact hw i) hx
    rwa [add_zero] at this
  d_d z := LinearMap.congr_fun (frI_ext (f := ext w ∘ₗ ext w) (g := 0) fun i a b => by
    rw [LinearMap.comp_apply, ext_left, ext_right, ext_bas, ext_left, ext_right, hww, smul_zero, smul_zero]; rfl) z

/-- The same for a basis `I` in the universe of the algebras, for a basis with basis elements of degree `(c i, γ i)` and given
values `w i` of the differential. -/
def freeCpx' {I : Type u} (c : I → ℤ) (γ : I → G) (hS : IsInternal 𝒮) (hT : IsInternal 𝒯) (hmS : ∀ {g h : G} {a b : S}, a ∈ 𝒮 g → b ∈ 𝒮 h → a * b ∈ 𝒮 (g + h))
    (hmT : ∀ {g h : G} {a b : T}, a ∈ 𝒯 g → b ∈ 𝒯 h → a * b ∈ 𝒯 (g + h)) (w : I → FrI R S T I)
    (hw : ∀ i, w i ∈ freeGr 𝒮 𝒯 c γ (c i + 1, γ i)) (hww : ∀ i, ext w (w i) = 0) : BiCpx 𝒮 𝒯 where
  X := FrI R S T I
  gr := freeGr 𝒮 𝒯 c γ
  internal := freeGr_internal c γ hS hT
  left_mem ha hx := freeGr_left c γ hmS ha hx
  right_mem ha hx := freeGr_right c γ hmT ha hx
  d := ext w
  d_left := ext_left w
  d_right := ext_right w
  d_mem {p g x} hx := by
    have := ext_mem (N := freeGr 𝒮 𝒯 c γ) c γ (freeGr_left c γ hmS) (freeGr_right c γ hmT) (m := w) (k := 1) (l := 0)
      (fun i => by rw [add_zero]; exact hw i) hx
    rwa [add_zero] at this
  d_d z := LinearMap.congr_fun (frI_ext (f := ext w ∘ₗ ext w) (g := 0) fun i a b => by
    rw [LinearMap.comp_apply, ext_left, ext_right, ext_bas, ext_left, ext_right, hww, smul_zero, smul_zero]; rfl) z

end Free

end MathlibExt.DGBimodule

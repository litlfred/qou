import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.Algebra.Homology.Homotopy
import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.Data.Finset.NatAntidiagonal
import Mathlib.LinearAlgebra.TensorProduct.Map

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The tensor product of two chain complexes of modules

For chain complexes `C` and `D` of `k`-modules, indexed by `ℕ`, the complex `C ⊗ D` has in degree
`n` the product, over the pairs `p + q = n`, of the modules `C_p ⊗ D_q`, with the boundary
`d (x ⊗ y) = d x ⊗ y + (-1)^p x ⊗ d y`.  It is built by hand, with its components accessible
elementwise.

* `ChainTensor.complex C D`, and `ChainTensor.map f g` for chain maps `f` and `g`.
* `ChainTensor.homologyMap_eq_of_htpy`: chain maps related by a homotopy given degreewise agree
  on homology.
-/

open CategoryTheory TensorProduct

universe u

namespace ChainTensor

variable {k : Type u} [CommRing k]

/-- The pairs `(p, q)` with `p + q = n`. -/
abbrev Pair (n : ℕ) := ↥(Finset.antidiagonal n)

/-- The pair `(p, q)`, as an element of `Pair n`. -/
def pr {n : ℕ} (p q : ℕ) (h : p + q = n) : Pair n := ⟨(p, q), Finset.mem_antidiagonal.2 h⟩

theorem sum_eq {n : ℕ} (pq : Pair n) : pq.1.1 + pq.1.2 = n := Finset.mem_antidiagonal.1 pq.2

variable (C D : ChainComplex (ModuleCat.{u} k) ℕ)

/-- The chains of degree `n`. -/
abbrev X (n : ℕ) : Type u := ∀ pq : Pair n, C.X pq.1.1 ⊗[k] D.X pq.1.2

/-- The boundary of `C`, as a linear map. -/
abbrev dl (C : ChainComplex (ModuleCat.{u} k) ℕ) (p : ℕ) : C.X (p + 1) →ₗ[k] C.X p :=
  (C.d (p + 1) p).hom

theorem dl_dl (C : ChainComplex (ModuleCat.{u} k) ℕ) (p : ℕ) (x : C.X (p + 2)) :
    dl C p (dl C (p + 1) x) = 0 :=
  congrArg (fun φ => ModuleCat.Hom.hom φ x) (C.d_comp_d (p + 2) (p + 1) p)

/-- The component of bidegree `(p, q)`, as a linear map. -/
def get {n : ℕ} (p q : ℕ) (h : p + q = n) : X C D n →ₗ[k] C.X p ⊗[k] D.X q :=
  LinearMap.proj (R := k) (φ := fun pq : Pair n => C.X pq.1.1 ⊗[k] D.X pq.1.2) (pr p q h)

theorem get_apply {n : ℕ} (p q : ℕ) (h : p + q = n) (x : X C D n) :
    get C D p q h x = x (pr p q h) := rfl

/-- The boundary, as a linear map. -/
noncomputable def dAux (n : ℕ) : X C D (n + 1) →ₗ[k] X C D n :=
  LinearMap.pi fun pq =>
    TensorProduct.map (dl C pq.1.1) LinearMap.id ∘ₗ
        get C D (pq.1.1 + 1) pq.1.2 (by have := sum_eq pq; omega) +
      ((-1 : k) ^ pq.1.1) • (TensorProduct.map LinearMap.id (dl D pq.1.2) ∘ₗ
        get C D pq.1.1 (pq.1.2 + 1) (by have := sum_eq pq; omega))

theorem dAux_apply {n : ℕ} (x : X C D (n + 1)) (pq : Pair n) :
    dAux C D n x pq = TensorProduct.map (dl C pq.1.1) LinearMap.id
        (get C D (pq.1.1 + 1) pq.1.2 (by have := sum_eq pq; omega) x) +
      ((-1 : k) ^ pq.1.1) • TensorProduct.map LinearMap.id (dl D pq.1.2)
        (get C D pq.1.1 (pq.1.2 + 1) (by have := sum_eq pq; omega) x) := rfl

theorem get_dAux {n : ℕ} (p q : ℕ) (h : p + q = n) (x : X C D (n + 1)) :
    get C D p q h (dAux C D n x) = TensorProduct.map (dl C p) LinearMap.id
        (get C D (p + 1) q (by omega) x) +
      ((-1 : k) ^ p) • TensorProduct.map LinearMap.id (dl D q) (get C D p (q + 1) (by omega) x) :=
  rfl

theorem map_map_eq {A B A' B' A'' B'' : Type u} [AddCommGroup A] [Module k A] [AddCommGroup B]
    [Module k B] [AddCommGroup A'] [Module k A'] [AddCommGroup B'] [Module k B'] [AddCommGroup A'']
    [Module k A''] [AddCommGroup B''] [Module k B''] (f : A →ₗ[k] A') (g : B →ₗ[k] B')
    (f' : A' →ₗ[k] A'') (g' : B' →ₗ[k] B'') (t : A ⊗[k] B) :
    TensorProduct.map f' g' (TensorProduct.map f g t) =
      TensorProduct.map (f' ∘ₗ f) (g' ∘ₗ g) t := by
  rw [TensorProduct.map_comp, LinearMap.comp_apply]

theorem map_eq_zero_left {A B A' B' : Type u} [AddCommGroup A] [Module k A] [AddCommGroup B]
    [Module k B] [AddCommGroup A'] [Module k A'] [AddCommGroup B'] [Module k B']
    {f : A →ₗ[k] A'} (hf : f = 0) (g : B →ₗ[k] B') (t : A ⊗[k] B) :
    TensorProduct.map f g t = 0 := by
  rw [hf, TensorProduct.map_zero_left, LinearMap.zero_apply]

theorem map_eq_zero_right {A B A' B' : Type u} [AddCommGroup A] [Module k A] [AddCommGroup B]
    [Module k B] [AddCommGroup A'] [Module k A'] [AddCommGroup B'] [Module k B']
    (f : A →ₗ[k] A') {g : B →ₗ[k] B'} (hg : g = 0) (t : A ⊗[k] B) :
    TensorProduct.map f g t = 0 := by
  rw [hg, TensorProduct.map_zero_right, LinearMap.zero_apply]

theorem dAux_dAux (n : ℕ) (x : X C D (n + 2)) : dAux C D n (dAux C D (n + 1) x) = 0 := by
  funext pq
  obtain ⟨⟨p, q⟩, hpq⟩ := pq
  have h := Finset.mem_antidiagonal.1 hpq
  change get C D p q h (dAux C D n (dAux C D (n + 1) x)) = 0
  rw [get_dAux, get_dAux, get_dAux]
  simp only [map_add, map_smul, map_map_eq, LinearMap.id_comp, LinearMap.comp_id]
  rw [map_eq_zero_left (LinearMap.ext fun x => dl_dl C _ x),
    map_eq_zero_right _ (LinearMap.ext fun x => dl_dl D _ x)]
  simp only [smul_zero, zero_add, add_zero, pow_succ, mul_neg, mul_one, neg_smul]
  exact neg_add_cancel _

/-- **The tensor product of two chain complexes.** -/
noncomputable def complex : ChainComplex (ModuleCat.{u} k) ℕ :=
  ChainComplex.of (fun n => ModuleCat.of k (X C D n)) (fun n => ModuleCat.ofHom (dAux C D n))
    fun n => ModuleCat.hom_ext (LinearMap.ext fun x => dAux_dAux C D n x)

theorem complex_d (n : ℕ) (x : X C D (n + 1)) :
    ((complex C D).d (n + 1) n).hom x = dAux C D n x := by
  unfold complex
  simp only [ChainComplex.of_d]
  rfl

/-- The inclusion of the component of bidegree `(p, q)`. -/
def ins {n : ℕ} (p q : ℕ) (h : p + q = n) : C.X p ⊗[k] D.X q →ₗ[k] X C D n :=
  LinearMap.single k (fun pq : Pair n => C.X pq.1.1 ⊗[k] D.X pq.1.2) (pr p q h)

theorem get_ins_self {n : ℕ} (p q : ℕ) (h h' : p + q = n) (t : C.X p ⊗[k] D.X q) :
    get C D p q h (ins C D p q h' t) = t :=
  Pi.single_eq_same (M := fun pq : Pair n => C.X pq.1.1 ⊗[k] D.X pq.1.2) (pr p q h) t

theorem get_ins_ne {n : ℕ} {a b p q : ℕ} (h : a + b = n) (h' : p + q = n) (t : C.X p ⊗[k] D.X q)
    (hne : ¬(a = p ∧ b = q)) : get C D a b h (ins C D p q h' t) = 0 := by
  refine Pi.single_eq_of_ne (M := fun pq : Pair n => C.X pq.1.1 ⊗[k] D.X pq.1.2)
    (i := pr p q h') (i' := pr a b h) ?_ t
  intro he
  have := congrArg Subtype.val he
  simp only [pr, Prod.mk.injEq] at this
  exact hne this

theorem get_ext {n : ℕ} {x y : X C D n}
    (h : ∀ p q (h : p + q = n), get C D p q h x = get C D p q h y) :
    x = y := by
  funext pq
  obtain ⟨⟨p, q⟩, hpq⟩ := pq
  exact h p q (Finset.mem_antidiagonal.1 hpq)

/-! ## Functoriality -/

variable {C D} {C' D' C'' D'' : ChainComplex (ModuleCat.{u} k) ℕ}

/-- The components of a chain map, as linear maps. -/
abbrev fl (f : C ⟶ C') (p : ℕ) : C.X p →ₗ[k] C'.X p := (f.f p).hom

theorem fl_dl (f : C ⟶ C') (p : ℕ) : fl f p ∘ₗ dl C p = dl C' p ∘ₗ fl f (p + 1) :=
  (congrArg ModuleCat.Hom.hom (f.comm (p + 1) p)).symm

/-- The map of chains in degree `n`. -/
noncomputable def mapAux (f : C ⟶ C') (g : D ⟶ D') (n : ℕ) : X C D n →ₗ[k] X C' D' n :=
  LinearMap.pi fun pq => TensorProduct.map (fl f pq.1.1) (fl g pq.1.2) ∘ₗ
    get C D pq.1.1 pq.1.2 (sum_eq pq)

theorem get_mapAux (f : C ⟶ C') (g : D ⟶ D') {n : ℕ} (p q : ℕ) (h : p + q = n) (x : X C D n) :
    get C' D' p q h (mapAux f g n x) = TensorProduct.map (fl f p) (fl g q) (get C D p q h x) :=
  rfl

theorem mapAux_dAux (f : C ⟶ C') (g : D ⟶ D') (n : ℕ) (x : X C D (n + 1)) :
    mapAux f g n (dAux C D n x) = dAux C' D' n (mapAux f g (n + 1) x) := by
  refine get_ext C' D' fun p q h => ?_
  rw [get_mapAux, get_dAux, get_dAux, get_mapAux, get_mapAux, map_add, map_smul]
  simp only [map_map_eq, LinearMap.id_comp, LinearMap.comp_id, fl_dl]

/-- **The tensor product of two chain maps.** -/
noncomputable def map (f : C ⟶ C') (g : D ⟶ D') : complex C D ⟶ complex C' D' :=
  ChainComplex.ofHom (fun n => ModuleCat.ofHom (mapAux f g n))
    fun n => ModuleCat.hom_ext (LinearMap.ext fun x => by
      simp only [ModuleCat.hom_comp, LinearMap.comp_apply, ModuleCat.hom_ofHom, complex_d]
      exact (mapAux_dAux f g n x).symm)

theorem map_f (f : C ⟶ C') (g : D ⟶ D') (n : ℕ) (x : X C D n) :
    ((map f g).f n).hom x = mapAux f g n x := rfl

theorem map_comp (f : C ⟶ C') (g : D ⟶ D') (f' : C' ⟶ C'') (g' : D' ⟶ D'') :
    map (f ≫ f') (g ≫ g') = map f g ≫ map f' g' := by
  ext n x : 3
  refine get_ext C'' D'' fun p q h => ?_
  change get C'' D'' p q h (mapAux _ _ n x) = get C'' D'' p q h (mapAux f' g' n (mapAux f g n x))
  rw [get_mapAux, get_mapAux, get_mapAux, map_map_eq]
  rfl

theorem map_id : map (𝟙 C) (𝟙 D) = 𝟙 (complex C D) := by
  ext n x : 3
  refine get_ext C D fun p q h => ?_
  change get C D p q h (mapAux _ _ n x) = get C D p q h x
  rw [get_mapAux]
  change TensorProduct.map LinearMap.id LinearMap.id _ = _
  rw [TensorProduct.map_id]; rfl

/-! ## Homotopies -/

/-- Chain maps related by a homotopy given degreewise agree on homology. -/
theorem homologyMap_eq_of_htpy {A B : ChainComplex (ModuleCat.{u} k) ℕ} (f g : A ⟶ B)
    (H : ∀ n, A.X n ⟶ B.X (n + 1)) (h₀ : f.f 0 - g.f 0 = H 0 ≫ B.d 1 0)
    (hs : ∀ n, f.f (n + 1) - g.f (n + 1) = H (n + 1) ≫ B.d (n + 2) (n + 1) + A.d (n + 1) n ≫ H n)
    (n : ℕ) : HomologicalComplex.homologyMap f n = HomologicalComplex.homologyMap g n := by
  let h (i j : ℕ) (hij : (ComplexShape.down ℕ).Rel j i) : A.X i ⟶ B.X j :=
    H i ≫ eqToHom (congrArg B.X hij)
  have e : f - g = Homotopy.nullHomotopicMap' h := by
    ext1 n
    cases n with
    | zero =>
      rw [Homotopy.nullHomotopicMap'_f_of_not_rel_left (k₁ := 1) (k₀ := 0) rfl (by simp)]
      exact h₀.trans (congrArg (· ≫ _) (Category.comp_id _)).symm
    | succ n =>
      refine (hs n).trans (Eq.symm ((Homotopy.nullHomotopicMap'_f (k₂ := n + 2) (k₁ := n + 1)
        (k₀ := n) rfl rfl h).trans ?_))
      refine (add_comm _ _).trans ?_
      exact congrArg₂ (· + ·) (congrArg (· ≫ _) (Category.comp_id _))
        (congrArg (_ ≫ ·) (Category.comp_id _))
  have H' : Homotopy (f - g) 0 := (Homotopy.ofEq e).trans (Homotopy.nullHomotopy' h)
  have := H'.homologyMap_eq n
  rw [HomologicalComplex.homologyMap_sub, HomologicalComplex.homologyMap_zero, sub_eq_zero] at this
  exact this

/-! ## Homotopies in each variable -/

section Left

variable (f f' : C ⟶ C') (g : D ⟶ D') (Hc : ∀ n, C.X n ⟶ C'.X (n + 1))

/-- The homotopy on the tensor product induced by a homotopy in the first variable. -/
noncomputable def hl (n : ℕ) : X C D n →ₗ[k] X C' D' (n + 1) :=
  LinearMap.pi fun pq =>
    match pq with
    | ⟨(0, _), _⟩ => 0
    | ⟨(p + 1, q), h⟩ => TensorProduct.map (Hc p).hom (fl g q) ∘ₗ
        get C D p q (by have := Finset.mem_antidiagonal.1 h; simp at this; omega)

theorem get_hl_zero {n : ℕ} (q : ℕ) (h : 0 + q = n + 1) (x : X C D n) :
    get C' D' 0 q h (hl g Hc n x) = 0 := rfl

theorem get_hl_succ {n : ℕ} (p q : ℕ) (h : p + 1 + q = n + 1) (x : X C D n) :
    get C' D' (p + 1) q h (hl g Hc n x) =
      TensorProduct.map (Hc p).hom (fl g q) (get C D p q (by omega) x) := rfl

variable {f f' Hc}
variable (h₀ : f.f 0 - f'.f 0 = Hc 0 ≫ C'.d 1 0)
  (hs : ∀ n, f.f (n + 1) - f'.f (n + 1) = Hc (n + 1) ≫ C'.d (n + 2) (n + 1) + C.d (n + 1) n ≫ Hc n)

include h₀ in
theorem fl_zero : fl f 0 = dl C' 0 ∘ₗ (Hc 0).hom + fl f' 0 := by
  have := congrArg ModuleCat.Hom.hom h₀
  rw [ModuleCat.hom_sub, ModuleCat.hom_comp] at this
  rw [← this, sub_add_cancel]

include hs in
theorem fl_succ (p : ℕ) :
    fl f (p + 1) = dl C' (p + 1) ∘ₗ (Hc (p + 1)).hom + (Hc p).hom ∘ₗ dl C p + fl f' (p + 1) := by
  have := congrArg ModuleCat.Hom.hom (hs p)
  rw [ModuleCat.hom_sub, ModuleCat.hom_add, ModuleCat.hom_comp, ModuleCat.hom_comp] at this
  rw [← this, sub_add_cancel]

include h₀ hs in
theorem homologyMap_map_left (n : ℕ) :
    HomologicalComplex.homologyMap (map f g) n = HomologicalComplex.homologyMap (map f' g) n := by
  refine homologyMap_eq_of_htpy _ _ (fun n => ModuleCat.ofHom (hl g Hc n)) ?_ ?_ n
  · ext x : 2
    refine get_ext C' D' fun p q h => ?_
    obtain rfl : p = 0 := by omega
    obtain rfl : q = 0 := by omega
    change get C' D' 0 0 h (mapAux f g 0 x - mapAux f' g 0 x) =
      get C' D' 0 0 h (((complex C' D').d 1 0).hom (hl g Hc 0 x))
    rw [complex_d, get_dAux, map_sub, get_mapAux, get_mapAux, get_hl_succ, get_hl_zero, map_zero,
      smul_zero, add_zero, map_map_eq, fl_zero h₀, TensorProduct.map_add_left, LinearMap.add_apply,
      LinearMap.id_comp, add_sub_cancel_right]
  · intro n
    ext x : 2
    refine get_ext C' D' fun p q h => ?_
    rw [ModuleCat.hom_sub, ModuleCat.hom_add, ModuleCat.hom_comp, ModuleCat.hom_comp,
      LinearMap.sub_apply, LinearMap.add_apply, LinearMap.comp_apply, LinearMap.comp_apply,
      ModuleCat.hom_ofHom, ModuleCat.hom_ofHom, complex_d, complex_d]
    change get C' D' p q h (mapAux f g (n + 1) x - mapAux f' g (n + 1) x) =
      get C' D' p q h (dAux C' D' (n + 1) (hl g Hc (n + 1) x) + hl g Hc n (dAux C D n x))
    rw [map_add, map_sub, get_mapAux, get_mapAux, get_dAux]
    cases p with
    | zero =>
      rw [get_hl_succ, get_hl_zero, get_hl_zero, map_zero, smul_zero, add_zero, add_zero,
        map_map_eq, LinearMap.id_comp, fl_zero h₀, TensorProduct.map_add_left,
        LinearMap.add_apply, add_sub_cancel_right]
    | succ p =>
      rw [get_hl_succ, get_hl_succ, get_hl_succ, get_dAux]
      simp only [map_add, map_smul, map_map_eq, LinearMap.comp_id, LinearMap.id_comp]
      rw [fl_succ hs p, TensorProduct.map_add_left, TensorProduct.map_add_left,
        LinearMap.add_apply, LinearMap.add_apply, ← fl_dl g q, pow_succ]
      simp only [mul_neg, mul_one, neg_smul]
      abel

end Left

section Right

variable (f : C ⟶ C') (g g' : D ⟶ D') (Hd : ∀ n, D.X n ⟶ D'.X (n + 1))

/-- The homotopy on the tensor product induced by a homotopy in the second variable. -/
noncomputable def hr (n : ℕ) : X C D n →ₗ[k] X C' D' (n + 1) :=
  LinearMap.pi fun pq =>
    match pq with
    | ⟨(_, 0), _⟩ => 0
    | ⟨(p, q + 1), h⟩ => ((-1 : k) ^ p) • (TensorProduct.map (fl f p) (Hd q).hom ∘ₗ
        get C D p q (by have := Finset.mem_antidiagonal.1 h; simp at this; omega))

theorem get_hr_zero {n : ℕ} (p : ℕ) (h : p + 0 = n + 1) (x : X C D n) :
    get C' D' p 0 h (hr f Hd n x) = 0 := rfl

theorem get_hr_succ {n : ℕ} (p q : ℕ) (h : p + (q + 1) = n + 1) (x : X C D n) :
    get C' D' p (q + 1) h (hr f Hd n x) =
      ((-1 : k) ^ p) • TensorProduct.map (fl f p) (Hd q).hom (get C D p q (by omega) x) := rfl

variable {g g' Hd}
variable (h₀ : g.f 0 - g'.f 0 = Hd 0 ≫ D'.d 1 0)
  (hs : ∀ n, g.f (n + 1) - g'.f (n + 1) = Hd (n + 1) ≫ D'.d (n + 2) (n + 1) + D.d (n + 1) n ≫ Hd n)

theorem neg_one_pow_smul_smul (p : ℕ) {M : Type u} [AddCommGroup M] [Module k M] (t : M) :
    ((-1 : k) ^ p) • ((-1 : k) ^ p) • t = t := by
  rw [smul_smul, ← mul_pow, neg_one_mul, neg_neg, one_pow, one_smul]

include h₀ hs in
theorem homologyMap_map_right (n : ℕ) :
    HomologicalComplex.homologyMap (map f g) n = HomologicalComplex.homologyMap (map f g') n := by
  refine homologyMap_eq_of_htpy _ _ (fun n => ModuleCat.ofHom (hr f Hd n)) ?_ ?_ n
  · ext x : 2
    refine get_ext C' D' fun p q h => ?_
    obtain rfl : p = 0 := by omega
    obtain rfl : q = 0 := by omega
    change get C' D' 0 0 h (mapAux f g 0 x - mapAux f g' 0 x) =
      get C' D' 0 0 h (((complex C' D').d 1 0).hom (hr f Hd 0 x))
    rw [complex_d, get_dAux, map_sub, get_mapAux, get_mapAux, get_hr_succ, get_hr_zero, map_zero,
      zero_add, map_smul, map_map_eq, pow_zero, one_smul, one_smul, LinearMap.id_comp,
      fl_zero h₀, TensorProduct.map_add_right, LinearMap.add_apply, add_sub_cancel_right]
  · intro n
    ext x : 2
    refine get_ext C' D' fun p q h => ?_
    rw [ModuleCat.hom_sub, ModuleCat.hom_add, ModuleCat.hom_comp, ModuleCat.hom_comp,
      LinearMap.sub_apply, LinearMap.add_apply, LinearMap.comp_apply, LinearMap.comp_apply,
      ModuleCat.hom_ofHom, ModuleCat.hom_ofHom, complex_d, complex_d]
    change get C' D' p q h (mapAux f g (n + 1) x - mapAux f g' (n + 1) x) =
      get C' D' p q h (dAux C' D' (n + 1) (hr f Hd (n + 1) x) + hr f Hd n (dAux C D n x))
    rw [map_add, map_sub, get_mapAux, get_mapAux, get_dAux]
    cases q with
    | zero =>
      rw [get_hr_succ, get_hr_zero, get_hr_zero]
      simp only [map_zero, zero_add, add_zero, map_smul, map_map_eq, LinearMap.id_comp,
        neg_one_pow_smul_smul]
      rw [fl_zero h₀, TensorProduct.map_add_right, LinearMap.add_apply, add_sub_cancel_right]
    | succ q =>
      rw [get_hr_succ, get_hr_succ, get_hr_succ, get_dAux]
      simp only [map_add, map_smul, map_map_eq, LinearMap.comp_id, LinearMap.id_comp,
        neg_one_pow_smul_smul]
      rw [fl_succ hs q, TensorProduct.map_add_right, TensorProduct.map_add_right,
        LinearMap.add_apply, LinearMap.add_apply, ← fl_dl f p, pow_succ]
      simp only [mul_neg, mul_one, neg_smul, smul_add, neg_one_pow_smul_smul]
      abel

end Right

end ChainTensor

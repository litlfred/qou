import Mathlib.LinearAlgebra.TensorProduct.Associator
import MathlibExt.ChainKunneth

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Commutativity and associativity of the tensor product of chain complexes

* `ChainTensor.dAux_tmul`: the boundary `d (x ⊗ y) = d x ⊗ y + (-1)^p x ⊗ d y`, for all chains.
* `ChainTensor.swap`: the chain map `x ⊗ y ↦ (-1)^(p q) y ⊗ x`.
* `ChainTensor.assoc`: the chain map `(x ⊗ y) ⊗ z ↦ x ⊗ (y ⊗ z)`.
-/

open CategoryTheory TensorProduct

universe u

namespace ChainTensor

variable {k : Type u} [CommRing k] (A B C D : ChainComplex (ModuleCat.{u} k) ℕ)

/-- The inclusion of the component of bidegree `(p, q)`, zero when `p + q ≠ n`. -/
noncomputable def insT (p q n : ℕ) : C.X p ⊗[k] D.X q →ₗ[k] X C D n :=
  if h : p + q = n then ins C D p q h else 0

variable {C D} in
theorem insT_eq {p q n : ℕ} (h : p + q = n) : insT C D p q n = ins C D p q h := dif_pos h

variable {C D} in
theorem insT_ne {p q n : ℕ} (h : p + q ≠ n) : insT C D p q n = 0 := dif_neg h

/-- The boundary of `C`, from degree `p` to degree `p - 1`. It is zero for `p = 0`. -/
noncomputable abbrev bd (p : ℕ) : C.X p →ₗ[k] C.X (p - 1) := (C.d p (p - 1)).hom

theorem bd_zero (x : C.X 0) : bd C 0 x = 0 := by
  rw [bd, C.shape 0 (0 - 1) (by simp)]; rfl

theorem dAux_tmul {p q n : ℕ} (h : p + q = n + 1) (x : C.X p) (y : D.X q) :
    dAux C D n (ins C D p q h (x ⊗ₜ y)) = insT C D (p - 1) q n (bd C p x ⊗ₜ y) +
      ((-1 : k) ^ p) • insT C D p (q - 1) n (x ⊗ₜ bd D q y) := by
  refine get_ext C D fun a b hab => ?_
  rw [get_dAux, map_add, map_smul]
  congr 1
  · cases p with
    | zero =>
      rw [get_ins_ne _ _ _ _ _ (by omega), map_zero, bd_zero, zero_tmul, map_zero, map_zero]
    | succ p =>
      rw [insT_eq (by omega : p + 1 - 1 + q = n)]
      by_cases h1 : a = p ∧ b = q
      · obtain ⟨rfl, rfl⟩ := h1
        rw [get_ins_self, TensorProduct.map_tmul]
        exact (get_ins_self C D a b hab _ _).symm
      · rw [get_ins_ne _ _ _ _ _ (by omega), map_zero]
        exact (get_ins_ne C D hab (by omega) _ h1).symm
  · by_cases ha : a = p
    · subst ha
      congr 1
      cases q with
      | zero =>
        rw [get_ins_ne _ _ _ _ _ (by omega), map_zero, bd_zero, tmul_zero, map_zero, map_zero]
      | succ q =>
        obtain rfl : b = q := by omega
        rw [insT_eq (by omega : a + (b + 1 - 1) = n), get_ins_self, TensorProduct.map_tmul]
        exact (get_ins_self C D a b hab _ _).symm
    · rw [get_ins_ne _ _ _ _ _ (fun h => ha h.1), map_zero, smul_zero]
      by_cases hq : p + (q - 1) = n
      · rw [insT_eq hq, get_ins_ne _ _ _ _ _ (fun h => ha h.1), smul_zero]
      · rw [insT_ne hq, LinearMap.zero_apply, map_zero, smul_zero]

variable {A B C D}

/-- The boundary of `x ⊗ y`, in any degree. -/
theorem bd_tmul {p q n : ℕ} (h : p + q = n) (x : C.X p) (y : D.X q) :
    bd (complex C D) n (ins C D p q h (x ⊗ₜ y)) = insT C D (p - 1) q (n - 1) (bd C p x ⊗ₜ y) +
      ((-1 : k) ^ p) • insT C D p (q - 1) (n - 1) (x ⊗ₜ bd D q y) := by
  cases n with
  | zero =>
    obtain rfl : p = 0 := by omega
    obtain rfl : q = 0 := by omega
    rw [bd_zero, bd_zero, bd_zero]
    have h₀ : ((-1 : k) ^ 0) • insT C D 0 (0 - 1) (0 - 1) (x ⊗ₜ (0 : D.X (0 - 1))) = 0 := by
      rw [tmul_zero, map_zero, smul_zero]
    have h₁ : insT C D (0 - 1) 0 (0 - 1) ((0 : C.X (0 - 1)) ⊗ₜ y) = 0 := by
      rw [zero_tmul, map_zero]
    exact ((congrArg₂ (· + ·) h₁ h₀).trans (add_zero _)).symm
  | succ n => exact (complex_d C D n _).trans (dAux_tmul C D h x y)

/-- The boundary of `x ⊗ y`, in positive degrees. -/
theorem bd_tmul_succ {p q n : ℕ} (h : p + q = n + 1) (x : C.X p) (y : D.X q) :
    (show X C D n from bd (complex C D) (n + 1) (ins C D p q h (x ⊗ₜ y))) =
      insT C D (p - 1) q n (bd C p x ⊗ₜ y) +
        ((-1 : k) ^ p) • insT C D p (q - 1) n (x ⊗ₜ bd D q y) := bd_tmul h x y

/-! ### Maps out of the tensor product -/

section Desc

variable {n : ℕ} {M : Type u} [AddCommGroup M] [Module k M]

/-- The linear map given by its values on the components. -/
noncomputable def descX (φ : ∀ p q : ℕ, p + q = n → C.X p ⊗[k] D.X q →ₗ[k] M) : X C D n →ₗ[k] M :=
  ∑ pq : Pair n, φ pq.1.1 pq.1.2 (sum_eq pq) ∘ₗ get C D pq.1.1 pq.1.2 (sum_eq pq)

theorem descX_ins (φ : ∀ p q : ℕ, p + q = n → C.X p ⊗[k] D.X q →ₗ[k] M) (p q : ℕ) (h : p + q = n)
    (t : C.X p ⊗[k] D.X q) : descX φ (ins C D p q h t) = φ p q h t := by
  rw [descX, LinearMap.sum_apply, Finset.sum_eq_single (pr p q h)]
  · rw [LinearMap.comp_apply]
    exact congrArg _ (get_ins_self C D p q h h t)
  · intro pq _ hne
    rw [LinearMap.comp_apply, get_ins_ne, map_zero]
    exact fun e => hne (Subtype.ext (Prod.ext e.1 e.2))
  · exact fun h => absurd (Finset.mem_univ _) h

/-- Linear maps that agree on the elements `x ⊗ y` are equal. -/
theorem hom_ext_tmul {f g : X C D n →ₗ[k] M}
    (h : ∀ (p q : ℕ) (hpq : p + q = n) (x : C.X p) (y : D.X q),
      f (ins C D p q hpq (x ⊗ₜ y)) = g (ins C D p q hpq (x ⊗ₜ y))) : f = g := by
  refine LinearMap.ext fun t => ?_
  rw [← sum_ins t, map_sum, map_sum]
  refine Finset.sum_congr rfl fun pq _ => ?_
  exact LinearMap.congr_fun (TensorProduct.ext' (g := f ∘ₗ ins C D pq.1.1 pq.1.2 (sum_eq pq))
    (h := g ∘ₗ ins C D pq.1.1 pq.1.2 (sum_eq pq)) fun x y => h _ _ _ x y) (t pq)

/-- A chain map, from linear maps that commute with the boundary on the elements `x ⊗ y`. -/
noncomputable def ofTmul {E : ChainComplex (ModuleCat.{u} k) ℕ} (f : ∀ n, X C D n →ₗ[k] E.X n)
    (hf : ∀ (p q n : ℕ) (h : p + q = n + 1) (x : C.X p) (y : D.X q),
      bd E (n + 1) (f (n + 1) (ins C D p q h (x ⊗ₜ y))) =
        f n (show X C D n from bd (complex C D) (n + 1) (ins C D p q h (x ⊗ₜ y)))) : complex C D ⟶ E where
  f n := ModuleCat.ofHom (f n)
  comm' := by
    rintro _ n rfl
    exact ModuleCat.hom_ext (hom_ext_tmul fun p q h x y => hf p q n h x y)

end Desc

/-! ### Commutativity -/

variable (C D) in
/-- The components of the map `x ⊗ y ↦ (-1)^(p q) y ⊗ x`. -/
noncomputable def swapAux (n : ℕ) : X C D n →ₗ[k] X D C n :=
  descX fun p q h => ((-1 : k) ^ (p * q)) • ins D C q p ((add_comm q p).trans h) ∘ₗ
    (TensorProduct.comm k _ _).toLinearMap

theorem swapAux_insT (p q n : ℕ) (x : C.X p) (y : D.X q) :
    swapAux C D n (insT C D p q n (x ⊗ₜ y)) = ((-1 : k) ^ (p * q)) • insT D C q p n (y ⊗ₜ x) := by
  by_cases h : p + q = n
  · rw [insT_eq h, insT_eq ((add_comm q p).trans h), swapAux, descX_ins]; rfl
  · rw [insT_ne h, insT_ne (by omega), LinearMap.zero_apply, LinearMap.zero_apply, map_zero,
      smul_zero]

variable (C D) in
/-- **Commutativity of the tensor product**: the chain map `x ⊗ y ↦ (-1)^(p q) y ⊗ x`. -/
noncomputable def swap : complex C D ⟶ complex D C := ofTmul (swapAux C D) fun p q n h x y => by
  have e : swapAux C D (n + 1) (ins C D p q h (x ⊗ₜ y)) =
      ((-1 : k) ^ (p * q)) • ins D C q p ((add_comm q p).trans h) (y ⊗ₜ x) := by
    rw [← insT_eq h, swapAux_insT, insT_eq ((add_comm q p).trans h)]
  refine (congrArg (bd (complex D C) (n + 1)) e).trans ((map_smul (bd (complex D C) (n + 1)) _
    _).trans ((congrArg _ (bd_tmul_succ _ _ _)).trans ?_))
  refine Eq.trans ?_ (congrArg (swapAux C D n) (bd_tmul_succ h x y)).symm
  have h₁ : ((-1 : k) ^ (p * q) * (-1) ^ q) • insT D C q (p - 1) n (y ⊗ₜ bd C p x) =
      ((-1 : k) ^ ((p - 1) * q)) • insT D C q (p - 1) n (y ⊗ₜ bd C p x) := by
    cases p with
    | zero => rw [bd_zero, tmul_zero, map_zero, smul_zero, smul_zero]
    | succ p =>
      congr 1
      rw [← pow_add, Nat.add_sub_cancel, show (p + 1) * q + q = p * q + 2 * q by ring, pow_add,
        pow_mul (-1 : k) 2, neg_one_sq, one_pow, mul_one]
  have h₂ : ((-1 : k) ^ (p * q)) • insT D C (q - 1) p n (bd D q y ⊗ₜ x) =
      ((-1 : k) ^ p * (-1) ^ (p * (q - 1))) • insT D C (q - 1) p n (bd D q y ⊗ₜ x) := by
    cases q with
    | zero => rw [bd_zero, zero_tmul, map_zero, smul_zero, smul_zero]
    | succ q =>
      congr 1
      rw [← pow_add, Nat.add_sub_cancel, Nat.mul_succ, add_comm p]
  rw [map_add, map_smul, swapAux_insT, swapAux_insT, smul_add, smul_smul, smul_smul]
  exact (congrArg₂ (· + ·) h₂ h₁).trans (add_comm _ _)

/-! ### Associativity -/

variable (A B C) in
/-- The components of the map `(x ⊗ y) ⊗ z ↦ x ⊗ (y ⊗ z)`. -/
noncomputable def assocAux (n : ℕ) : X (complex A B) C n →ₗ[k] X A (complex B C) n :=
  descX fun m r h => TensorProduct.lift (descX fun p q h' => TensorProduct.curry
    (ins A (complex B C) p (q + r) (by omega) ∘ₗ
      TensorProduct.map LinearMap.id (ins B C q r rfl) ∘ₗ
        (TensorProduct.assoc k _ _ _).toLinearMap))

theorem assocAux_ins {p q r m s n : ℕ} (h' : p + q = m) (h : m + r = n) (hs : q + r = s)
    (hn : p + s = n) (x : A.X p) (y : B.X q) (z : C.X r) :
    assocAux A B C n (ins (complex A B) C m r h (ins A B p q h' (x ⊗ₜ y) ⊗ₜ z)) =
      ins A (complex B C) p s hn (x ⊗ₜ ins B C q r hs (y ⊗ₜ z)) := by
  subst hs
  rw [assocAux, descX_ins, TensorProduct.lift.tmul]
  exact LinearMap.congr_fun (descX_ins (C := A) (D := B) _ p q h' (x ⊗ₜ y)) z

theorem assocAux_insT {p q r m s n : ℕ} (h : p + q + r = n) (h' : p + q = m) (hs : q + r = s)
    (x : A.X p) (y : B.X q) (z : C.X r) :
    assocAux A B C n (insT (complex A B) C m r n (insT A B p q m (x ⊗ₜ y) ⊗ₜ z)) =
      insT A (complex B C) p s n (x ⊗ₜ insT B C q r s (y ⊗ₜ z)) := by
  rw [insT_eq (by omega), insT_eq h', insT_eq (by omega), insT_eq hs]
  exact assocAux_ins h' (by omega) hs (by omega) x y z

/-- Chain maps out of a triple tensor product, on the elements `(x ⊗ y) ⊗ z`. -/
theorem hom_ext_tmul₃ {n : ℕ} {M : Type u} [AddCommGroup M] [Module k M]
    {f g : X (complex A B) C n →ₗ[k] M}
    (H : ∀ (p q r m : ℕ) (h : p + q = m) (h' : m + r = n) (x : A.X p) (y : B.X q) (z : C.X r),
      f (ins (complex A B) C m r h' (ins A B p q h (x ⊗ₜ y) ⊗ₜ z)) =
        g (ins (complex A B) C m r h' (ins A B p q h (x ⊗ₜ y) ⊗ₜ z))) : f = g := by
  refine hom_ext_tmul fun m r h' t z => ?_
  exact LinearMap.congr_fun (hom_ext_tmul (C := A) (D := B)
    (f := f ∘ₗ ins (complex A B) C m r h' ∘ₗ (TensorProduct.mk k _ _).flip z)
    (g := g ∘ₗ ins (complex A B) C m r h' ∘ₗ (TensorProduct.mk k _ _).flip z)
    fun p q h x y => H p q r m h h' x y z) t

theorem assocAux_bd {p q r m n : ℕ} (h : p + q = m) (h' : m + r = n + 1) (x : A.X p) (y : B.X q)
    (z : C.X r) : (show X A (complex B C) n from bd (complex A (complex B C)) (n + 1)
        (assocAux A B C (n + 1) (ins (complex A B) C m r h' (ins A B p q h (x ⊗ₜ y) ⊗ₜ z)))) =
      assocAux A B C n (show X (complex A B) C n from bd (complex (complex A B) C) (n + 1)
        (ins (complex A B) C m r h' (ins A B p q h (x ⊗ₜ y) ⊗ₜ z))) := by
  rw [assocAux_ins h h' rfl (by omega), bd_tmul_succ, bd_tmul_succ, bd_tmul, bd_tmul,
    add_tmul, map_add, map_add, map_add, ← smul_tmul', map_smul, map_smul, map_smul, add_assoc,
    ← insT_eq (C := B) (D := C) rfl]
  congr 1
  · cases p with
    | zero => rw [bd_zero, zero_tmul, zero_tmul, map_zero, map_zero, zero_tmul, map_zero, map_zero]
    | succ p => exact (assocAux_insT (by omega) (by omega) rfl _ _ _).symm
  · rw [tmul_add, map_add, smul_add, tmul_smul, map_smul, smul_smul, ← pow_add, h]
    congr 2
    · cases q with
      | zero => rw [bd_zero, zero_tmul, map_zero, tmul_zero, map_zero, tmul_zero, map_zero,
          zero_tmul, map_zero, map_zero]
      | succ q => exact (assocAux_insT (by omega) (by omega) (by omega) _ _ _).symm
    · cases r with
      | zero => rw [bd_zero, tmul_zero, tmul_zero, map_zero, map_zero, tmul_zero, map_zero, map_zero]
      | succ r =>
        rw [← insT_eq h]
        exact (assocAux_insT (by omega) h (by omega) _ _ _).symm

variable (A B C) in
/-- **Associativity of the tensor product**: the chain map `(x ⊗ y) ⊗ z ↦ x ⊗ (y ⊗ z)`. -/
noncomputable def assoc : complex (complex A B) C ⟶ complex A (complex B C) where
  f n := ModuleCat.ofHom (assocAux A B C n)
  comm' := by
    rintro _ n rfl
    exact ModuleCat.hom_ext (hom_ext_tmul₃ fun p q r m h h' x y z => assocAux_bd h h' x y z)

/-! ### Naturality -/

variable {A' B' C' D' : ChainComplex (ModuleCat.{u} k) ℕ}

theorem mapAux_tmul (f : C ⟶ C') (g : D ⟶ D') {p q n : ℕ} (h : p + q = n) (x : C.X p) (y : D.X q) :
    mapAux f g n (ins C D p q h (x ⊗ₜ y)) = ins C' D' p q h (fl f p x ⊗ₜ fl g q y) := by
  rw [mapAux_ins, TensorProduct.map_tmul]

theorem swap_naturality (f : C ⟶ C') (g : D ⟶ D') :
    map f g ≫ swap C' D' = swap C D ≫ map g f := by
  refine HomologicalComplex.hom_ext _ _ fun n =>
    ModuleCat.hom_ext (hom_ext_tmul fun p q h x y => ?_)
  change swapAux C' D' n (mapAux f g n (ins C D p q h (x ⊗ₜ y))) =
    mapAux g f n (swapAux C D n (ins C D p q h (x ⊗ₜ y)))
  rw [mapAux_tmul, ← insT_eq h, ← insT_eq h, swapAux_insT, swapAux_insT,
    insT_eq ((add_comm q p).trans h), insT_eq ((add_comm q p).trans h), map_smul, mapAux_tmul]

theorem assoc_naturality (f : A ⟶ A') (g : B ⟶ B') (e : C ⟶ C') :
    map (map f g) e ≫ assoc A' B' C' = assoc A B C ≫ map f (map g e) := by
  refine HomologicalComplex.hom_ext _ _ fun n =>
    ModuleCat.hom_ext (hom_ext_tmul₃ fun p q r m h h' x y z => ?_)
  change assocAux A' B' C' n (mapAux (map f g) e n (ins (complex A B) C m r h'
      (ins A B p q h (x ⊗ₜ y) ⊗ₜ z))) =
    mapAux f (map g e) n (assocAux A B C n (ins (complex A B) C m r h'
      (ins A B p q h (x ⊗ₜ y) ⊗ₜ z)))
  have e₁ : fl (map f g) m (ins A B p q h (x ⊗ₜ y)) = ins A' B' p q h (fl f p x ⊗ₜ fl g q y) :=
    mapAux_tmul f g h x y
  have e₂ : fl (map g e) (q + r) (ins B C q r rfl (y ⊗ₜ z)) =
      ins B' C' q r rfl (fl g q y ⊗ₜ fl e r z) := mapAux_tmul g e rfl y z
  rw [mapAux_tmul, e₁, assocAux_ins h h' rfl (by omega), assocAux_ins h h' rfl (by omega),
    mapAux_tmul, e₂]

end ChainTensor

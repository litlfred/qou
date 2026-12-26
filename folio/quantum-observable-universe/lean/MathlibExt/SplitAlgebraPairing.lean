import Mathlib.LinearAlgebra.TensorProduct.Tower
import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.LinearAlgebra.Pi
import Mathlib.Algebra.Module.BigOperators
import Mathlib.Algebra.Module.LinearMap.Basic

/-!
# Balanced tensors over a split algebra

Let `A` be an algebra over a commutative ring `R` with an anti-automorphism `s`, and let `X`, `Y` be
`A`-modules. A tensor `t ∈ X ⊗ Y` is *balanced* if `(a ⊗ 1) t = (1 ⊗ s a) t` for all `a`. For a
group algebra with `s g = g⁻¹` these are the invariants of `X ⊗ Y`.

`MatrixUnits E b` says that `A` is split: the `E l i j`, for finitely many blocks `l`, are matrix
units that span `A`, their diagonal elements add up to `1`, and they are the elementary matrices of
a module `S l` in a basis `b l`. Let `E' l i j = s (E l j i)` have the same property for a second
basis `b' l` of the same modules; for a form on `S l` with `⟨a x, y⟩ = ⟨x, s a y⟩` this is the dual
basis.

* `pair l (f ⊗ g) = ∑ i, f (b l i) ⊗ g (b' l i)` for `A`-linear maps `f : S l → X`, `g : S l → Y`;
* `pairingEquiv`: **the module of balanced tensors is the direct sum over `l` of
  `Hom_A (S l, X) ⊗ Hom_A (S l, Y)`**, by these maps.

For the group algebra of the symmetric group acting on `V^{⊗ d}` and `W^{⊗ d}` this is the Cauchy
decomposition of the symmetric tensors of `V ⊗ W`.

-- Ref: [fulton-harris1991] Fulton–Harris, Representation Theory, GTM 129, §6.1, Exercise 6.11
-/

set_option autoImplicit false

namespace MathlibExt.SplitPairing

open TensorProduct

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
variable {L : Type*} [Fintype L] [DecidableEq L] {n : L → Type*} [∀ l, Fintype (n l)]
  [∀ l, DecidableEq (n l)]
variable {S : L → Type*} [∀ l, AddCommGroup (S l)] [∀ l, Module R (S l)] [∀ l, Module A (S l)]
  [∀ l, IsScalarTower R A (S l)]
variable {X Y : Type*} [AddCommGroup X] [Module R X] [Module A X] [IsScalarTower R A X]
  [AddCommGroup Y] [Module R Y] [Module A Y] [IsScalarTower R A Y]

/-- The `E l i j` are matrix units that span `A`, and act on `S l` as the elementary matrices in the
basis `b l`. -/
structure MatrixUnits (E : ∀ l, n l → n l → A) (b : ∀ l, Module.Basis (n l) R (S l)) : Prop where
  /-- products in one block -/
  mul_same : ∀ l i j k m, E l i j * E l k m = if j = k then E l i m else 0
  /-- products of different blocks -/
  mul_ne : ∀ l l', l ≠ l' → ∀ i j k m, E l i j * E l' k m = 0
  /-- the diagonal elements add up to `1` -/
  sum_one : ∑ l, ∑ i, E l i i = 1
  /-- the matrix units span `A` -/
  span : Submodule.span R {a | ∃ l i j, a = E l i j} = ⊤
  /-- the action on the own module -/
  smul_same : ∀ l i j k, E l i j • b l k = if j = k then b l i else 0
  /-- the action on the other modules -/
  smul_ne : ∀ l l', l ≠ l' → ∀ i j k, E l i j • b l' k = 0

namespace MatrixUnits

variable {E : ∀ l, n l → n l → A} {b : ∀ l, Module.Basis (n l) R (S l)} (h : MatrixUnits E b)
include h

omit [DecidableEq L] [∀ l, IsScalarTower R A (S l)] in
/-- A property of the elements of `A` that is linear holds if it holds for the matrix units. -/
theorem induction {M : Type*} [AddCommGroup M] [Module R M] {φ ψ : A →ₗ[R] M}
    (hE : ∀ l i j, φ (E l i j) = ψ (E l i j)) (a : A) : φ a = ψ a := by
  have : φ = ψ := LinearMap.ext_on h.span (by rintro _ ⟨l, i, j, rfl⟩; exact hE l i j)
  rw [this]

/-- `x` gives the `A`-linear map `S l → X` with `b l k ↦ E l k o x`. -/
noncomputable def toHom (l : L) (o : n l) : X →ₗ[R] (S l →ₗ[A] X) where
  toFun x :=
    { toFun := fun v => ∑ k, (b l).repr v k • (E l k o • x)
      map_add' := fun v w => by simp [add_smul, Finset.sum_add_distrib]
      map_smul' := fun a v => by
        simp only [RingHom.id_apply]
        let φ : A →ₗ[R] X := ∑ k, (((Finsupp.lapply k).comp ((b l).repr.toLinearMap.comp
          ((Algebra.lsmul R R (S l)).toLinearMap.flip v))).smulRight (E l k o • x))
        let ψ : A →ₗ[R] X := (Algebra.lsmul R R X).toLinearMap.flip
          (∑ k, (b l).repr v k • (E l k o • x))
        have key := h.induction (φ := φ) (ψ := ψ) (fun l' i j => ?_) a
        · calc _ = φ a := by simp [φ]
            _ = ψ a := key
            _ = _ := rfl
        · simp only [φ, ψ, LinearMap.sum_apply, LinearMap.smulRight_apply, LinearMap.comp_apply,
            LinearMap.flip_apply, AlgHom.toLinearMap_apply, Algebra.lsmul_coe,
            LinearEquiv.coe_coe, Finsupp.lapply_apply, Finset.smul_sum]
          have hv : E l' i j • v = ∑ k, (b l).repr v k • (E l' i j • b l k) := by
            conv_lhs => rw [← (b l).sum_repr v, Finset.smul_sum]
            exact Finset.sum_congr rfl fun k _ => smul_comm _ _ _
          rcases eq_or_ne l' l with rfl | hl
          · have h1 : E l' i j • v = (b l').repr v j • b l' i := by
              rw [hv, Finset.sum_eq_single j]
              · rw [h.smul_same, if_pos rfl]
              · intro k _ hk; rw [h.smul_same, if_neg (Ne.symm hk), smul_zero]
              · simp
            rw [h1, Finset.sum_eq_single i, Finset.sum_eq_single j]
            · rw [smul_comm (E l' i j), ← mul_smul (E l' i j), h.mul_same, if_pos rfl]
              simp
            · intro k _ hk
              rw [smul_comm (E l' i j), ← mul_smul (E l' i j), h.mul_same, if_neg (Ne.symm hk),
                zero_smul, smul_zero]
            · simp
            · intro k _ hk
              simp [Finsupp.single_eq_of_ne hk]
            · simp
          · have h1 : E l' i j • v = 0 := by
              rw [hv]; exact Finset.sum_eq_zero fun k _ => by rw [h.smul_ne _ _ hl, smul_zero]
            rw [h1]
            simp only [map_zero, Finsupp.coe_zero, Pi.zero_apply, zero_smul, Finset.sum_const_zero]
            exact (Finset.sum_eq_zero fun k _ => by
              rw [smul_comm (E l' i j), ← mul_smul (E l' i j), h.mul_ne _ _ hl, zero_smul,
                smul_zero]).symm }
  map_add' x y := by ext v; simp [Finset.sum_add_distrib]
  map_smul' c x := by
    ext v
    simp only [LinearMap.coe_mk, AddHom.coe_mk, RingHom.id_apply, LinearMap.smul_apply,
      Finset.smul_sum]
    exact Finset.sum_congr rfl fun k _ => by 
      rw [smul_comm (E l k o) c x, smul_comm ((b l).repr v k) c]

omit [DecidableEq L] in
theorem toHom_basis (l : L) (o k : n l) (x : X) : h.toHom l o x (b l k) = E l k o • x := by
  show ∑ m, (b l).repr (b l k) m • (E l m o • x) = _
  rw [Finset.sum_eq_single k]
  · simp
  · intro m _ hm; simp [Finsupp.single_eq_of_ne hm]
  · simp

omit [DecidableEq L] in
theorem toHom_apply_same (l : L) (o k : n l) (f : S l →ₗ[A] X) :
    h.toHom l o (f (b l k)) = if o = k then f else 0 := by
  refine LinearMap.restrictScalars_injective R ((b l).ext fun m => ?_)
  show h.toHom l o (f (b l k)) (b l m) = _
  rw [h.toHom_basis, ← map_smul, h.smul_same]
  split_ifs <;> simp

omit [DecidableEq L] in
theorem toHom_apply_ne {l l' : L} (hl : l' ≠ l) (o : n l') (k : n l) (f : S l →ₗ[A] X) :
    h.toHom l' o (f (b l k)) = 0 := by
  refine LinearMap.restrictScalars_injective R ((b l').ext fun m => ?_)
  show h.toHom l' o (f (b l k)) (b l' m) = _
  rw [h.toHom_basis, ← map_smul, h.smul_ne _ _ hl]
  simp

omit [DecidableEq L] in
theorem toHom_basis_self (l : L) (o : n l) (f : S l →ₗ[A] X) : h.toHom l o (f (b l o)) = f := by
  rw [h.toHom_apply_same, if_pos rfl]

/-- `f ↦ f (b l o)` identifies the multiplicity module `Hom_A (S l, X)` with `E l o o X`. -/
noncomputable def homEquiv (l : L) (o : n l) :
    (S l →ₗ[A] X) ≃ₗ[R] LinearMap.range (Algebra.lsmul R R X (E l o o)) where
  toFun f := ⟨f (b l o), f (b l o), by
    show E l o o • f (b l o) = f (b l o)
    rw [← map_smul, h.smul_same, if_pos rfl]⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  invFun x := h.toHom l o x.1
  left_inv f := h.toHom_basis_self l o f
  right_inv := by
    rintro ⟨_, x, rfl⟩
    refine Subtype.ext ?_
    show h.toHom l o (E l o o • x) (b l o) = E l o o • x
    rw [h.toHom_basis, ← mul_smul, h.mul_same, if_pos rfl]

end MatrixUnits

/-! ## Balanced tensors -/

/-- The tensors `t` with `(a ⊗ 1) t = (1 ⊗ s a) t` for all `a`. -/
def balanced (s : A →ₗ[R] A) (X Y : Type*) [AddCommGroup X] [Module R X] [Module A X]
    [IsScalarTower R A X] [AddCommGroup Y] [Module R Y] [Module A Y] [IsScalarTower R A Y] :
    Submodule R (X ⊗[R] Y) where
  carrier := {t | ∀ a,
    (Algebra.lsmul R R X a).rTensor Y t = (Algebra.lsmul R R Y (s a)).lTensor X t}
  add_mem' ht hu a := by rw [map_add, map_add, ht a, hu a]
  zero_mem' a := by rw [map_zero, map_zero]
  smul_mem' c t ht a := by rw [map_smul, map_smul, ht a]

variable {E E' : ∀ l, n l → n l → A} {b b' : ∀ l, Module.Basis (n l) R (S l)}

variable (b b' X Y) in
/-- `f ⊗ g ↦ ∑ i, f (b l i) ⊗ g (b' l i)`. -/
noncomputable def pair (l : L) : (S l →ₗ[A] X) ⊗[R] (S l →ₗ[A] Y) →ₗ[R] X ⊗[R] Y :=
  ∑ i, TensorProduct.map
    ((LinearMap.applyₗ (b l i)).comp (LinearMap.restrictScalarsₗ R A (S l) X R))
    ((LinearMap.applyₗ (b' l i)).comp (LinearMap.restrictScalarsₗ R A (S l) Y R))

omit [Fintype L] [DecidableEq L] [∀ l, DecidableEq (n l)] in
theorem pair_tmul (l : L) (f : S l →ₗ[A] X) (g : S l →ₗ[A] Y) :
    pair X Y b b' l (f ⊗ₜ g) = ∑ i, f (b l i) ⊗ₜ[R] g (b' l i) := by
  simp [pair]

variable (h : MatrixUnits E b) (h' : MatrixUnits E' b') {s : A →ₗ[R] A}
  (hs : ∀ l i j, s (E l j i) = E' l i j)
include h h' hs

omit [DecidableEq L] in
theorem pair_mem (l : L) (t : (S l →ₗ[A] X) ⊗[R] (S l →ₗ[A] Y)) :
    pair X Y b b' l t ∈ balanced s X Y := by
  induction t with
  | zero => rw [map_zero]; exact Submodule.zero_mem _
  | add t u ht hu => rw [map_add]; exact Submodule.add_mem _ ht hu
  | tmul f g =>
    intro a
    rw [pair_tmul, map_sum, map_sum]
    let φ : A →ₗ[R] X ⊗[R] Y := ∑ i, ((TensorProduct.mk R X Y).flip (g (b' l i))).comp
      ((Algebra.lsmul R R X).toLinearMap.flip (f (b l i)))
    let ψ : A →ₗ[R] X ⊗[R] Y := ∑ i, ((TensorProduct.mk R X Y) (f (b l i))).comp
      (((Algebra.lsmul R R Y).toLinearMap.flip (g (b' l i))).comp s)
    have key := h.induction (φ := φ) (ψ := ψ) (fun l' j k => ?_) a
    · simpa [φ, ψ] using key
    · simp only [φ, ψ, LinearMap.sum_apply, LinearMap.comp_apply, LinearMap.flip_apply,
        AlgHom.toLinearMap_apply, Algebra.lsmul_coe, TensorProduct.mk_apply, hs, ← map_smul]
      rcases eq_or_ne l' l with rfl | hl
      · simp only [h.smul_same, h'.smul_same]
        rw [Finset.sum_eq_single k, Finset.sum_eq_single j]
        · simp
        · intro i _ hi; rw [if_neg (Ne.symm hi), map_zero, tmul_zero]
        · simp
        · intro i _ hi; rw [if_neg (Ne.symm hi), map_zero, zero_tmul]
        · simp
      · simp only [h.smul_ne _ _ hl, h'.smul_ne _ _ hl, map_zero, zero_tmul, tmul_zero]

/-- **The balanced tensors are the direct sum of the products of the multiplicity modules.** -/
noncomputable def pairingEquiv (o : ∀ l, n l) :
    (∀ l, (S l →ₗ[A] X) ⊗[R] (S l →ₗ[A] Y)) ≃ₗ[R] balanced s X Y :=
  LinearEquiv.ofLinear
    (LinearMap.codRestrict _ (∑ l, (pair X Y b b' l).comp (LinearMap.proj l)) fun t => by
      rw [LinearMap.sum_apply]
      exact Submodule.sum_mem _ fun l _ => pair_mem h h' hs l _)
    ((LinearMap.pi fun l => TensorProduct.map (h.toHom l (o l)) (h'.toHom l (o l))).comp
      (Submodule.subtype _))
    (by
      refine LinearMap.ext fun t => Subtype.ext ?_
      have key : ∀ l,
          (pair X Y b b' l) (TensorProduct.map (h.toHom l (o l)) (h'.toHom l (o l)) t.1) =
          ∑ i, (Algebra.lsmul R R X (E l i i)).rTensor Y t.1 := by
        intro l
        have h1 : (pair X Y b b' l).comp (TensorProduct.map (h.toHom l (o l)) (h'.toHom l (o l))) =
            ∑ i, ((Algebra.lsmul R R X (E l i (o l))).rTensor Y).comp
              ((Algebra.lsmul R R Y (E' l i (o l))).lTensor X) := by
          refine TensorProduct.ext' fun x y => ?_
          simp [pair_tmul, h.toHom_basis, h'.toHom_basis]
        have h2 := LinearMap.congr_fun h1 t.1
        rw [LinearMap.comp_apply] at h2
        rw [h2, LinearMap.sum_apply]
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [LinearMap.comp_apply, ← hs, ← t.2 (E l (o l) i), ← LinearMap.comp_apply,
          ← LinearMap.rTensor_comp]
        congr 2
        ext x
        show E l i (o l) • E l (o l) i • x = E l i i • x
        rw [← mul_smul, h.mul_same, if_pos rfl]
      simp only [LinearMap.comp_apply, LinearMap.codRestrict_apply, LinearMap.sum_apply,
        LinearMap.proj_apply, LinearMap.pi_apply, Submodule.subtype_apply, LinearMap.id_apply, key]
      have h3 : ∑ l, ∑ i, (Algebra.lsmul R R X (E l i i)).rTensor Y = LinearMap.id := by
        refine TensorProduct.ext' fun x y => ?_
        simp only [LinearMap.sum_apply, LinearMap.rTensor_tmul, Algebra.lsmul_coe, ← sum_tmul,
          ← Finset.sum_smul, h.sum_one, one_smul, LinearMap.id_apply]
      simpa [LinearMap.sum_apply] using LinearMap.congr_fun h3 t.1)
    (by
      refine LinearMap.ext fun t => funext fun l => ?_
      simp only [LinearMap.comp_apply, Submodule.subtype_apply, LinearMap.codRestrict_apply,
        LinearMap.sum_apply, LinearMap.proj_apply, LinearMap.pi_apply, LinearMap.id_apply, map_sum]
      have hsame : ∀ u, TensorProduct.map (h.toHom l (o l)) (h'.toHom l (o l))
          (pair X Y b b' l u) = u := by
        intro u
        induction u with
        | zero => simp
        | add u v hu hv => rw [map_add, map_add, hu, hv]
        | tmul f g =>
          rw [pair_tmul, map_sum, Finset.sum_eq_single (o l)]
          · rw [TensorProduct.map_tmul, h.toHom_apply_same, h'.toHom_apply_same, if_pos rfl,
              if_pos rfl]
          · intro i _ hi
            rw [TensorProduct.map_tmul, h.toHom_apply_same, if_neg (Ne.symm hi), zero_tmul]
          · simp
      have hne : ∀ l', l' ≠ l → ∀ u : (S l' →ₗ[A] X) ⊗[R] (S l' →ₗ[A] Y),
          TensorProduct.map (h.toHom l (o l)) (h'.toHom l (o l)) (pair X Y b b' l' u) = 0 := by
        intro l' hl u
        induction u with
        | zero => simp
        | add u v hu hv => rw [map_add, map_add, hu, hv, add_zero]
        | tmul f g =>
          rw [pair_tmul, map_sum]
          refine Finset.sum_eq_zero fun i _ => by
            rw [TensorProduct.map_tmul, h.toHom_apply_ne hl.symm, zero_tmul]
      exact (Finset.sum_eq_single l (fun l' _ hl => hne l' hl _)
        fun h => absurd (Finset.mem_univ l) h).trans (hsame _))

omit [DecidableEq L] in
theorem pairingEquiv_apply (o : ∀ l, n l) (t : ∀ l, (S l →ₗ[A] X) ⊗[R] (S l →ₗ[A] Y)) :
    (pairingEquiv h h' hs o t : X ⊗[R] Y) = ∑ l, pair X Y b b' l (t l) := by
  simp [pairingEquiv]

theorem pairingEquiv_single (o : ∀ l, n l) (l : L) (f : S l →ₗ[A] X) (g : S l →ₗ[A] Y) :
    (pairingEquiv h h' hs o (Pi.single l (f ⊗ₜ g)) : X ⊗[R] Y) = ∑ i, f (b l i) ⊗ₜ g (b' l i) := by
  rw [pairingEquiv_apply, Finset.sum_eq_single l, Pi.single_eq_same, pair_tmul]
  · intro l' _ hl; rw [Pi.single_eq_of_ne hl, map_zero]
  · exact fun hl => absurd (Finset.mem_univ l) hl

end MathlibExt.SplitPairing

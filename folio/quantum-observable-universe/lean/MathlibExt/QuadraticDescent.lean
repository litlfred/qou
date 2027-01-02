import Mathlib.RingTheory.HopfAlgebra.TensorProduct
import Mathlib.RingTheory.IsTensorProduct
import Mathlib.RingTheory.TensorProduct.Free
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Abel

/-!
# Descent along a quadratic extension, for modules and for Hopf algebras

`K → A` is an injective map of commutative rings, `q` is a unit of `A`, and `bar` is an involution of `A` with
`bar q = q⁻¹` whose fixed elements are exactly `K`. The one condition is that `q - q⁻¹` is a unit. An example is
`A = K[x]/(x² - δ x + 1)` with `q = x` and `δ² - 4` a unit of `K`.

* `isBaseChange_fixed`: if `σ` is an involution of an `A`-module `M` with `σ (a m) = bar a · σ m`, then `M` is
  `A ⊗ M^σ`, with `M^σ` the elements that `σ` fixes. The splitting is `m = x + q y`, `y = (m - σ m)/(q - q⁻¹)`.
* `mem_range_of_fixed`: an element of `A ⊗ P` that the involution fixes comes from `P`.
* `HopfDatum`, `HopfDatum.hopfAlgebra`: if `σ` is such an involution of a Hopf algebra over `A`, and it commutes with
  the coproduct, the counit and the antipode, then the fixed elements are a Hopf algebra over `K`.
* `HopfDatum.baseChangeEquiv`: adding `q` to it gives back the Hopf algebra over `A`.
* `HopfDatum.exists_coaction`: a comodule with an involution that commutes with the coaction descends too.
-/

set_option autoImplicit false

open TensorProduct

namespace MathlibExt.QuadraticDescent

/-- A quadratic extension `K → A` with a unit `q`, an involution that inverts `q`, and `q - q⁻¹` a unit. -/
structure Quad (K A : Type*) [CommRing K] [CommRing A] [Algebra K A] where
  /-- The unit that is added to `K`. -/
  q : Aˣ
  /-- The involution. -/
  bar : A →+* A
  bar_bar : ∀ a, bar (bar a) = a
  bar_q : bar q = ((q⁻¹ : Aˣ) : A)
  bar_algebraMap : ∀ k, bar (algebraMap K A k) = algebraMap K A k
  exists_of_bar : ∀ a, bar a = a → ∃ k, algebraMap K A k = a
  injective : Function.Injective (algebraMap K A)
  /-- The inverse of `q - q⁻¹`. -/
  w : A
  w_mul : w * ((q : A) - ((q⁻¹ : Aˣ) : A)) = 1

variable {K A : Type*} [CommRing K] [CommRing A] [Algebra K A] (D : Quad K A)

namespace Quad

theorem bar_qi : D.bar ((D.q⁻¹ : Aˣ) : A) = D.q := by rw [← D.bar_q, D.bar_bar]

/-- The involution changes the sign of `(q - q⁻¹)⁻¹`. -/
theorem bar_w : D.bar D.w = -D.w := by
  have h := congrArg D.bar D.w_mul
  rw [map_mul, map_sub, D.bar_q, D.bar_qi, map_one] at h
  linear_combination (-D.w) * h - (D.bar D.w) * D.w_mul

end Quad

/-! ### Modules -/

section Module

variable {M : Type*} [AddCommGroup M] [Module K M] [Module A M] [IsScalarTower K A M]

/-- The elements that `σ` fixes. -/
def fixed (σ : M →+ M) (hσ : ∀ (a : A) m, σ (a • m) = D.bar a • σ m) : Submodule K M where
  carrier := {m | σ m = m}
  add_mem' {x y} hx hy := by rw [Set.mem_ofPred_eq] at *; rw [map_add, hx, hy]
  zero_mem' := map_zero σ
  smul_mem' k x hx := by
    rw [Set.mem_ofPred_eq] at *
    rw [← algebraMap_smul A k x, hσ, D.bar_algebraMap, hx]

variable {D}

/-- Every element splits as `x + q y` with `x` and `y` fixed. -/
theorem exists_split {σ : M →+ M} (hσ : ∀ (a : A) m, σ (a • m) = D.bar a • σ m) (h2 : ∀ m, σ (σ m) = m)
    (m : M) : ∃ x ∈ fixed D σ hσ, ∃ y ∈ fixed D σ hσ, m = x + (D.q : A) • y := by
  have hy : σ (D.w • (m - σ m)) = D.w • (m - σ m) := by
    rw [hσ, map_sub, h2, D.bar_w, neg_smul, ← smul_neg, neg_sub]
  refine ⟨m - (D.q : A) • (D.w • (m - σ m)), ?_, _, hy, by abel⟩
  change σ _ = _
  rw [map_sub, hσ, hy, D.bar_q]
  have h3 : D.w • (((D.q : A) - ((D.q⁻¹ : Aˣ) : A)) • (m - σ m)) = m - σ m := by
    rw [smul_smul, D.w_mul, one_smul]
  have h4 : (D.q : A) • (D.w • (m - σ m)) - ((D.q⁻¹ : Aˣ) : A) • (D.w • (m - σ m)) = m - σ m := by
    rw [← sub_smul, smul_smul, mul_comm, ← smul_smul, h3]
  generalize (D.q : A) • (D.w • (m - σ m)) = u at h4 ⊢
  generalize ((D.q⁻¹ : Aˣ) : A) • (D.w • (m - σ m)) = v at h4 ⊢
  have h5 : m = σ m + (u - v) := by rw [h4]; abel
  calc σ m - v = (σ m + (u - v)) - u := by abel
    _ = m - u := by rw [← h5]

omit [Module K M] [IsScalarTower K A M] in
/-- The splitting is unique. -/
theorem split_unique {σ : M →+ M} (hσ : ∀ (a : A) m, σ (a • m) = D.bar a • σ m) {x y : M} (hx : σ x = x)
    (hy : σ y = y) (h : x + (D.q : A) • y = 0) : x = 0 ∧ y = 0 := by
  have h1 := congrArg σ h
  rw [map_add, hσ, hx, hy, D.bar_q, map_zero] at h1
  have h2 : ((D.q : A) - ((D.q⁻¹ : Aˣ) : A)) • y = 0 := by
    rw [sub_smul, sub_eq_zero]; exact add_left_cancel (h.trans h1.symm)
  have h3 : y = 0 := by rw [← one_smul A y, ← D.w_mul, ← smul_smul, h2, smul_zero]
  exact ⟨by rwa [h3, smul_zero, add_zero] at h, h3⟩

/-- An element of `A ⊗ P` is `1 ⊗ x + q ⊗ y`. -/
theorem exists_tmul (D : Quad K A) {P : Type*} [AddCommGroup P] [Module K P] (t : A ⊗[K] P) :
    ∃ x y : P, t = 1 ⊗ₜ x + (D.q : A) ⊗ₜ y := by
  induction t using TensorProduct.inductionOn with
  | add s t hs ht =>
    obtain ⟨x, y, rfl⟩ := hs
    obtain ⟨x', y', rfl⟩ := ht
    exact ⟨x + x', y + y', by rw [tmul_add, tmul_add]; abel⟩
  | tmul a p =>
    obtain ⟨x, hx, y, hy, h⟩ := exists_split (D := D) (σ := D.bar.toAddMonoidHom)
      (fun a m => map_mul D.bar a m) D.bar_bar a
    obtain ⟨k, rfl⟩ := D.exists_of_bar x hx
    obtain ⟨l, rfl⟩ := D.exists_of_bar y hy
    refine ⟨k • p, l • p, ?_⟩
    rw [h, add_tmul, Algebra.algebraMap_eq_smul_one, smul_tmul, Algebra.algebraMap_eq_smul_one, smul_eq_mul,
      mul_smul_comm, mul_one, smul_tmul]

/-- **Descent for modules.** An `A`-module with an involution over `bar` is `A ⊗` its fixed elements. -/
theorem isBaseChange_fixed {σ : M →+ M} (hσ : ∀ (a : A) m, σ (a • m) = D.bar a • σ m)
    (h2 : ∀ m, σ (σ m) = m) : IsBaseChange A (fixed D σ hσ).subtype := by
  refine IsBaseChange.of_equiv (LinearEquiv.ofBijective ((fixed D σ hσ).subtype.liftBaseChange A) (And.intro ?_ ?_))
    (fun x => (LinearMap.liftBaseChange_tmul A _ 1 x).trans (one_smul A _))
  · rw [injective_iff_map_eq_zero]
    intro t ht
    obtain ⟨x, y, rfl⟩ := exists_tmul D t
    rw [map_add, LinearMap.liftBaseChange_tmul, LinearMap.liftBaseChange_tmul, one_smul] at ht
    obtain ⟨hx, hy⟩ := split_unique hσ x.2 y.2 ht
    have hx' : x = 0 := Subtype.ext hx
    have hy' : y = 0 := Subtype.ext hy
    rw [hx', hy', tmul_zero, tmul_zero, add_zero]
  · intro m
    obtain ⟨x, hx, y, hy, h⟩ := exists_split hσ h2 m
    exact ⟨1 ⊗ₜ ⟨x, hx⟩ + (D.q : A) ⊗ₜ ⟨y, hy⟩, by simp [h]⟩

variable {P Q N : Type*} [AddCommGroup P] [Module K P] [AddCommGroup Q] [Module K Q]
  [AddCommGroup N] [Module K N] [Module A N] [IsScalarTower K A N]

/-- The involution `bar ⊗ 1` of `A ⊗ P`. -/
noncomputable def barTensor (D : Quad K A) (P : Type*) [AddCommGroup P] [Module K P] : A ⊗[K] P →ₗ[K] A ⊗[K] P :=
  LinearMap.rTensor P { D.bar.toAddMonoidHom with
    map_smul' := fun k a => by
      change D.bar (k • a) = k • D.bar a
      rw [Algebra.smul_def, map_mul, D.bar_algebraMap, Algebra.smul_def] }

theorem barTensor_tmul (a : A) (p : P) : barTensor D P (a ⊗ₜ p) = D.bar a ⊗ₜ p := rfl

/-- The coordinate `1` of `A = K + K q`. -/
theorem exists_retraction (D : Quad K A) : ∃ r : A →ₗ[K] K, r 1 = 1 := by
  have hσ : ∀ (a m : A), D.bar.toAddMonoidHom (a • m) = D.bar a • D.bar.toAddMonoidHom m :=
    fun a m => map_mul D.bar a m
  have key : ∀ a : A, ∃ k l : K, a = algebraMap K A k + D.q * algebraMap K A l := fun a => by
    obtain ⟨x, hx, y, hy, h⟩ := exists_split (D := D) hσ D.bar_bar a
    obtain ⟨k, rfl⟩ := D.exists_of_bar x hx
    obtain ⟨l, rfl⟩ := D.exists_of_bar y hy
    exact ⟨k, l, h⟩
  choose k l hkl using key
  have uniq : ∀ a x y, a = algebraMap K A x + D.q * algebraMap K A y → k a = x := fun a x y h => by
    have h1 : algebraMap K A (k a - x) + (D.q : A) • algebraMap K A (l a - y) = 0 := by
      rw [map_sub, map_sub, smul_eq_mul]; linear_combination h - hkl a
    have h2 := (split_unique (D := D) hσ (D.bar_algebraMap _) (D.bar_algebraMap _) h1).1
    exact sub_eq_zero.mp (D.injective (h2.trans (map_zero _).symm))
  refine ⟨⟨⟨k, fun a b => uniq _ _ (l a + l b) ?_⟩, fun c a => uniq _ _ (c * l a) ?_⟩, uniq _ _ 0 (by simp)⟩
  · rw [map_add, map_add]; linear_combination hkl a + hkl b
  · rw [RingHom.id_apply, smul_eq_mul, map_mul, map_mul, Algebra.smul_def]
    linear_combination (algebraMap K A c) * hkl a

/-- The map from a form over `K` is injective. -/
theorem injective_of_isBaseChange (D : Quad K A) {f : P →ₗ[K] M} (hf : IsBaseChange A f) :
    Function.Injective f := by
  obtain ⟨r, hr⟩ := exists_retraction D
  rw [injective_iff_map_eq_zero]
  intro p hp
  have h1 : (1 : A) ⊗ₜ[K] p = 0 := by rw [← hf.equiv_symm_apply, hp, map_zero]
  have h2 := congrArg (fun t => TensorProduct.lid K P (r.rTensor P t)) h1
  simpa [hr] using h2

/-- **What the involution fixes comes from the form over `K`.** -/
theorem mem_range_of_fixed {f : P →ₗ[K] M} (hf : IsBaseChange A f) {σ : M →+ M}
    (hσ : ∀ (a : A) m, σ (a • m) = D.bar a • σ m) (h1 : ∀ p, σ (f p) = f p) {m : M} (hm : σ m = m) :
    ∃ p, f p = m := by
  obtain ⟨t, rfl⟩ := hf.equiv.surjective m
  obtain ⟨x, y, rfl⟩ := exists_tmul D t
  rw [map_add, hf.equiv_tmul, hf.equiv_tmul, one_smul] at hm ⊢
  have h3 : (0 : M) + (D.q : A) • f y = 0 := by
    have h4 : σ (f x + (D.q : A) • f y) = f x + ((D.q⁻¹ : Aˣ) : A) • f y := by
      rw [map_add, hσ, h1, h1, D.bar_q]
    have h5 : ((D.q : A) - ((D.q⁻¹ : Aˣ) : A)) • f y = 0 := by
      rw [sub_smul, sub_eq_zero]; exact (add_left_cancel (h4.symm.trans hm)).symm
    have h6 : f y = 0 := by rw [← one_smul A (f y), ← D.w_mul, ← smul_smul, h5, smul_zero]
    rw [h6, smul_zero, add_zero]
  rw [zero_add] at h3
  exact ⟨x, by rw [h3, add_zero]⟩

/-- The map `P ⊗ Q → M ⊗ N` from the tensor product over `K` to that over `A`. -/
noncomputable def tens (f : P →ₗ[K] M) (g : Q →ₗ[K] N) : P ⊗[K] Q →ₗ[K] M ⊗[A] N :=
  TensorProduct.lift (LinearMap.mk₂ K (fun p q => f p ⊗ₜ[A] g q)
    (fun p p' q => by rw [map_add, add_tmul]) (fun k p q => by rw [map_smul, smul_tmul'])
    (fun p q q' => by rw [map_add, tmul_add])
    (fun k p q => by rw [map_smul, ← algebraMap_smul A k (g q), tmul_smul, algebraMap_smul]))

@[simp] theorem tens_tmul (f : P →ₗ[K] M) (g : Q →ₗ[K] N) (p : P) (q : Q) :
    tens (A := A) f g (p ⊗ₜ q) = f p ⊗ₜ[A] g q := rfl

/-- The tensor product of two forms is a form of the tensor product. -/
theorem isBaseChange_tens {f : P →ₗ[K] M} {g : Q →ₗ[K] N} (hf : IsBaseChange A f) (hg : IsBaseChange A g) :
    IsBaseChange A (tens (A := A) f g) :=
  IsBaseChange.of_equiv ((AlgebraTensorModule.distribBaseChange K A P Q).trans
    (TensorProduct.congr hf.equiv hg.equiv)) fun t => by
      induction t using TensorProduct.inductionOn with
      | add s t hs ht => rw [tmul_add, map_add, map_add, hs, ht]
      | tmul p q => simp [IsBaseChange.equiv_tmul]

/-- **Descent for maps.** A map that commutes with the involutions restricts to the forms over `K`. -/
theorem exists_restrict {f : P →ₗ[K] M} {g : Q →ₗ[K] N} (hg : IsBaseChange A g) {σ : M →+ M} {τ : N →+ N}
    (hτ : ∀ (a : A) m, τ (a • m) = D.bar a • τ m) (hf : ∀ p, σ (f p) = f p) (hg' : ∀ q, τ (g q) = g q)
    (φ : M →ₗ[A] N) (hφ : ∀ m, τ (φ m) = φ (σ m)) : ∃ ψ : P →ₗ[K] Q, ∀ p, g (ψ p) = φ (f p) := by
  have h : ∀ p, ∃ q, g q = φ (f p) := fun p => mem_range_of_fixed (D := D) hg hτ hg' (by rw [hφ, hf])
  choose ψ hψ using h
  have hi := injective_of_isBaseChange D hg
  exact ⟨⟨⟨ψ, fun p p' => hi (by rw [map_add, hψ, hψ, hψ, map_add, map_add])⟩,
    fun k p => hi (by rw [RingHom.id_apply, map_smul, hψ, hψ, map_smul, ← algebraMap_smul A k, map_smul, algebraMap_smul])⟩, hψ⟩

/-- The map `σ ⊗ τ` of `M ⊗ N`, for `σ` and `τ` over `bar`. -/
noncomputable def twMap (D : Quad K A) (σ : M →+ M) (hσ : ∀ (a : A) m, σ (a • m) = D.bar a • σ m) (τ : N →+ N)
    (hτ : ∀ (a : A) m, τ (a • m) = D.bar a • τ m) : M ⊗[A] N →+ M ⊗[A] N :=
  TensorProduct.liftAddHom
    (AddMonoidHom.mk' (fun b => AddMonoidHom.mk' (fun c => σ b ⊗ₜ[A] τ c)
      fun c c' => by rw [map_add, tmul_add])
      fun b b' => AddMonoidHom.ext fun c => by
        change σ (b + b') ⊗ₜ[A] τ c = σ b ⊗ₜ[A] τ c + σ b' ⊗ₜ[A] τ c
        rw [map_add, add_tmul])
    (fun a b c => by
      change σ (a • b) ⊗ₜ[A] τ c = σ b ⊗ₜ[A] τ (a • c)
      rw [hσ, hτ, smul_tmul])

omit [Module K M] [IsScalarTower K A M] [Module K N] [IsScalarTower K A N] in
@[simp] theorem twMap_tmul (σ : M →+ M) (hσ : ∀ (a : A) m, σ (a • m) = D.bar a • σ m) (τ : N →+ N)
    (hτ : ∀ (a : A) m, τ (a • m) = D.bar a • τ m) (b : M) (c : N) :
    twMap D σ hσ τ hτ (b ⊗ₜ c) = σ b ⊗ₜ τ c := rfl

omit [Module K M] [IsScalarTower K A M] [Module K N] [IsScalarTower K A N] in
theorem twMap_smul (σ : M →+ M) (hσ : ∀ (a : A) m, σ (a • m) = D.bar a • σ m) (τ : N →+ N)
    (hτ : ∀ (a : A) m, τ (a • m) = D.bar a • τ m) (a : A) (z : M ⊗[A] N) :
    twMap D σ hσ τ hτ (a • z) = D.bar a • twMap D σ hσ τ hτ z := by
  induction z using TensorProduct.inductionOn with
  | tmul b c => rw [smul_tmul', twMap_tmul, hσ, twMap_tmul, smul_tmul']
  | add s t hs ht => rw [smul_add, map_add, hs, ht, map_add, smul_add]

end Module

/-! ### Hopf algebras -/

section Hopf

variable {B : Type*} [Ring B]

section Algebra

variable [Algebra A B]

/-- The map `σ ⊗ σ` of `B ⊗ B`, for `σ` over `bar`. -/
noncomputable def tw (σ : B →+* B) (hσ : ∀ (a : A) b, σ (a • b) = D.bar a • σ b) : B ⊗[A] B →+ B ⊗[A] B :=
  twMap D σ.toAddMonoidHom hσ σ.toAddMonoidHom hσ

@[simp] theorem tw_tmul (σ : B →+* B) (hσ : ∀ (a : A) b, σ (a • b) = D.bar a • σ b) (b c : B) :
    tw D σ hσ (b ⊗ₜ c) = σ b ⊗ₜ σ c := rfl

theorem tw_smul (σ : B →+* B) (hσ : ∀ (a : A) b, σ (a • b) = D.bar a • σ b) (a : A) (z : B ⊗[A] B) :
    tw D σ hσ (a • z) = D.bar a • tw D σ hσ z := twMap_smul _ _ _ _ a z

theorem tw_mul (σ : B →+* B) (hσ : ∀ (a : A) b, σ (a • b) = D.bar a • σ b) (y z : B ⊗[A] B) :
    tw D σ hσ (y * z) = tw D σ hσ y * tw D σ hσ z := by
  induction y using TensorProduct.inductionOn with
  | add s t hs ht => rw [add_mul, map_add, hs, ht, map_add, add_mul]
  | tmul a b =>
    induction z using TensorProduct.inductionOn with
    | add s t hs ht => rw [mul_add, map_add, hs, ht, map_add, mul_add]
    | tmul c d => simp only [Algebra.TensorProduct.tmul_mul_tmul, tw_tmul, map_mul]

end Algebra

variable [HopfAlgebra A B]

variable (B) in
/-- An involution of a Hopf algebra over `A` that is `bar` on the scalars and commutes with the structure maps. -/
structure HopfDatum where
  /-- The involution. -/
  σ : B →+* B
  map_smul : ∀ (a : A) b, σ (a • b) = D.bar a • σ b
  invol : ∀ b, σ (σ b) = b
  comul : ∀ b, tw D σ map_smul (Coalgebra.comul (R := A) b) = Coalgebra.comul (R := A) (σ b)
  counit : ∀ b, D.bar (Coalgebra.counit (R := A) b) = Coalgebra.counit (R := A) (σ b)
  antipode : ∀ b, σ (HopfAlgebra.antipode A b) = HopfAlgebra.antipode A (σ b)

namespace HopfDatum

variable {D} (S : HopfDatum D B) [Algebra K B] [IsScalarTower K A B]

/-- The elements that the involution fixes, as an algebra over `K`. -/
def form : Subalgebra K B where
  carrier := {b | S.σ b = b}
  mul_mem' {x y} hx hy := by rw [Set.mem_ofPred_eq] at *; rw [map_mul, hx, hy]
  add_mem' {x y} hx hy := by rw [Set.mem_ofPred_eq] at *; rw [map_add, hx, hy]
  algebraMap_mem' k := by
    rw [Set.mem_ofPred_eq, IsScalarTower.algebraMap_apply K A B, Algebra.algebraMap_eq_smul_one, S.map_smul,
      D.bar_algebraMap, map_one]

/-- The form is the fixed elements of the involution. -/
theorem mem_form {b : B} : b ∈ S.form ↔ S.σ b = b := Iff.rfl

/-- The inclusion. -/
def incl : S.form →ₗ[K] B := S.form.val.toLinearMap

@[simp] theorem incl_apply (x : S.form) : S.incl x = x := rfl

/-- **Adding `q` to the fixed elements gives the algebra back.** -/
theorem isBaseChange : IsBaseChange A S.incl :=
  isBaseChange_fixed (D := D) (σ := S.σ.toAddMonoidHom) S.map_smul S.invol

theorem incl_injective : Function.Injective S.incl := Subtype.val_injective

/-- The inclusion of `H ⊗ H`, as an algebra map. -/
noncomputable def incl₂ : S.form ⊗[K] S.form →ₐ[K] B ⊗[A] B :=
  Algebra.TensorProduct.lift
    ((Algebra.TensorProduct.includeLeft : B →ₐ[K] B ⊗[A] B).comp S.form.val)
    (((Algebra.TensorProduct.includeRight : B →ₐ[A] B ⊗[A] B).restrictScalars K).comp S.form.val)
    fun x y => by
      change (x : B) ⊗ₜ[A] (1 : B) * (1 : B) ⊗ₜ[A] (y : B) = (1 : B) ⊗ₜ[A] (y : B) * (x : B) ⊗ₜ[A] (1 : B)
      simp

theorem incl₂_tmul (x y : S.form) : S.incl₂ (x ⊗ₜ y) = (x : B) ⊗ₜ[A] (y : B) := by
  refine (Algebra.TensorProduct.lift_tmul _ _ _ x y).trans ?_
  change (x : B) ⊗ₜ[A] (1 : B) * (1 : B) ⊗ₜ[A] (y : B) = _
  simp

theorem incl₂_eq (t : S.form ⊗[K] S.form) : S.incl₂ t = tens (A := A) S.incl S.incl t := by
  induction t using TensorProduct.inductionOn with
  | tmul x y => rw [incl₂_tmul]; rfl
  | add s t hs ht => rw [map_add, map_add, hs, ht]

theorem isBaseChange₂ : IsBaseChange A (tens (A := A) S.incl S.incl) := isBaseChange_tens S.isBaseChange S.isBaseChange

theorem incl₂_injective : Function.Injective S.incl₂ := fun s t h =>
  injective_of_isBaseChange D S.isBaseChange₂ (by rwa [incl₂_eq, incl₂_eq] at h)

/-- The coproduct of a fixed element comes from the form. -/
theorem comul_mem (x : S.form) : ∃ t, S.incl₂ t = Coalgebra.comul (R := A) (x : B) := by
  obtain ⟨t, ht⟩ := mem_range_of_fixed (D := D) S.isBaseChange₂ (σ := tw D S.σ S.map_smul) (tw_smul D S.σ S.map_smul)
    (fun t => by
      induction t using TensorProduct.inductionOn with
      | tmul x y => rw [tens_tmul, tw_tmul]; exact congrArg₂ (· ⊗ₜ[A] ·) x.2 y.2
      | add s t hs ht => rw [map_add, map_add, hs, ht])
    (m := Coalgebra.comul (R := A) (x : B)) (by rw [S.comul, S.mem_form.mp x.2])
  exact ⟨t, by rw [incl₂_eq, ht]⟩

/-- The counit of a fixed element is in `K`. -/
theorem counit_mem (x : S.form) : ∃ k, algebraMap K A k = Coalgebra.counit (R := A) (x : B) :=
  D.exists_of_bar _ (by rw [S.counit, S.mem_form.mp x.2])

/-- The coproduct of the form. -/
noncomputable def comulHom : S.form →ₐ[K] S.form ⊗[K] S.form :=
  (AlgEquiv.ofInjective S.incl₂ S.incl₂_injective).symm.toAlgHom.comp
    ((((Bialgebra.comulAlgHom A B).restrictScalars K).comp S.form.val).codRestrict _ S.comul_mem)

theorem incl₂_comul (x : S.form) : S.incl₂ (S.comulHom x) = Coalgebra.comul (R := A) (x : B) :=
  congrArg Subtype.val ((AlgEquiv.ofInjective S.incl₂ S.incl₂_injective).apply_symm_apply _)

/-- The counit of the form. -/
noncomputable def counitHom : S.form →ₐ[K] K :=
  (AlgEquiv.ofInjective (Algebra.ofId K A) D.injective).symm.toAlgHom.comp
    ((((Bialgebra.counitAlgHom A B).restrictScalars K).comp S.form.val).codRestrict _ S.counit_mem)

theorem algebraMap_counit (x : S.form) :
    algebraMap K A (S.counitHom x) = Coalgebra.counit (R := A) (x : B) :=
  congrArg Subtype.val ((AlgEquiv.ofInjective (Algebra.ofId K A) D.injective).apply_symm_apply _)

/-- The antipode of the form. -/
noncomputable def anti : S.form →ₗ[K] S.form :=
  (((HopfAlgebra.antipode A (A := B)).restrictScalars K).comp S.incl).codRestrict
    (Subalgebra.toSubmodule S.form) fun x => by
      change S.σ _ = _
      change S.σ (HopfAlgebra.antipode A (x : B)) = _
      rw [S.antipode, S.mem_form.mp x.2]; rfl

theorem anti_apply (x : S.form) : ((S.anti x : S.form) : B) = HopfAlgebra.antipode A (x : B) := rfl

/-- The inclusion of `H ⊗ (H ⊗ H)`. -/
theorem isBaseChange₃ : IsBaseChange A (tens (A := A) S.incl (tens (A := A) S.incl S.incl)) :=
  isBaseChange_tens S.isBaseChange S.isBaseChange₂

theorem tens_assoc (s : S.form ⊗[K] S.form) (y : S.form) :
    tens (A := A) S.incl (tens (A := A) S.incl S.incl) (TensorProduct.assoc K _ _ _ (s ⊗ₜ[K] y)) =
      TensorProduct.assoc A B B B (S.incl₂ s ⊗ₜ[A] (y : B)) := by
  induction s using TensorProduct.inductionOn with
  | tmul a b => rw [incl₂_tmul]; rfl
  | add s t hs ht => simp only [add_tmul, map_add, hs, ht]

theorem smul_coe (k : K) (x : S.form) : ((k • x : S.form) : B) = algebraMap K A k • (x : B) :=
  (algebraMap_smul A k (x : B)).symm

/-- The form is a bialgebra over `K`. -/
noncomputable instance bialgebra : Bialgebra K S.form :=
  Bialgebra.ofAlgHom S.comulHom S.counitHom
    (by
      refine AlgHom.ext fun x => injective_of_isBaseChange D S.isBaseChange₃ ?_
      have h1 : ∀ t : S.form ⊗[K] S.form, tens (A := A) S.incl (tens (A := A) S.incl S.incl)
          (TensorProduct.assoc K _ _ _ (S.comulHom.toLinearMap.rTensor _ t)) =
          TensorProduct.assoc A B B B ((Coalgebra.comul (R := A) (A := B)).rTensor B (S.incl₂ t)) := fun t => by
        induction t using TensorProduct.inductionOn with
        | tmul a b =>
          rw [LinearMap.rTensor_tmul, tens_assoc, incl₂_tmul, LinearMap.rTensor_tmul, ← S.incl₂_comul]; rfl
        | add s t hs ht => simp only [map_add, hs, ht]
      have h2 : ∀ t : S.form ⊗[K] S.form, tens (A := A) S.incl (tens (A := A) S.incl S.incl)
          (S.comulHom.toLinearMap.lTensor _ t) =
          (Coalgebra.comul (R := A) (A := B)).lTensor B (S.incl₂ t) := fun t => by
        induction t using TensorProduct.inductionOn with
        | tmul a b =>
          rw [LinearMap.lTensor_tmul, incl₂_tmul, LinearMap.lTensor_tmul, ← S.incl₂_comul, tens_tmul, incl₂_eq]; rfl
        | add s t hs ht => simp only [map_add, hs, ht]
      refine (h1 (S.comulHom x)).trans (Eq.trans ?_ (h2 (S.comulHom x)).symm)
      rw [incl₂_comul]
      exact Coalgebra.coassoc_apply (R := A) (x : B))
    (by
      refine AlgHom.ext fun x => (TensorProduct.lid K S.form).injective (Subtype.ext ?_)
      have h1 : ∀ t : S.form ⊗[K] S.form, ((TensorProduct.lid K S.form
          (S.counitHom.toLinearMap.rTensor _ t) : S.form) : B) =
          TensorProduct.lid A B ((Coalgebra.counit (R := A) (A := B)).rTensor B (S.incl₂ t)) := fun t => by
        induction t using TensorProduct.inductionOn with
        | tmul a b =>
          rw [LinearMap.rTensor_tmul, TensorProduct.lid_tmul, incl₂_tmul, LinearMap.rTensor_tmul,
            TensorProduct.lid_tmul, smul_coe, ← algebraMap_counit]; rfl
        | add s t hs ht => simp only [map_add, hs, ht, Subalgebra.coe_add]
      refine (h1 (S.comulHom x)).trans ?_
      rw [incl₂_comul, Coalgebra.rTensor_counit_comul, TensorProduct.lid_tmul, one_smul]
      change (x : B) = ((TensorProduct.lid K S.form ((1 : K) ⊗ₜ x) : S.form) : B)
      rw [TensorProduct.lid_tmul, one_smul])
    (by
      refine AlgHom.ext fun x => (TensorProduct.rid K S.form).injective (Subtype.ext ?_)
      have h1 : ∀ t : S.form ⊗[K] S.form, ((TensorProduct.rid K S.form
          (S.counitHom.toLinearMap.lTensor _ t) : S.form) : B) =
          TensorProduct.rid A B ((Coalgebra.counit (R := A) (A := B)).lTensor B (S.incl₂ t)) := fun t => by
        induction t using TensorProduct.inductionOn with
        | tmul a b =>
          rw [LinearMap.lTensor_tmul, TensorProduct.rid_tmul, incl₂_tmul, LinearMap.lTensor_tmul,
            TensorProduct.rid_tmul, smul_coe, ← algebraMap_counit]; rfl
        | add s t hs ht => simp only [map_add, hs, ht, Subalgebra.coe_add]
      refine (h1 (S.comulHom x)).trans ?_
      rw [incl₂_comul, Coalgebra.lTensor_counit_comul, TensorProduct.rid_tmul, one_smul]
      change (x : B) = ((TensorProduct.rid K S.form (x ⊗ₜ (1 : K)) : S.form) : B)
      rw [TensorProduct.rid_tmul, one_smul])

theorem incl₂_comul' (x : S.form) :
    S.incl₂ (Coalgebra.comul (R := K) x) = Coalgebra.comul (R := A) (x : B) := S.incl₂_comul x

theorem algebraMap_counit' (x : S.form) :
    algebraMap K A (Coalgebra.counit (R := K) x) = Coalgebra.counit (R := A) (x : B) := S.algebraMap_counit x

/-- **The form is a Hopf algebra over `K`.** -/
noncomputable instance hopfAlgebra : HopfAlgebra K S.form where
  antipode := S.anti
  mul_antipode_rTensor_comul := by
    refine LinearMap.ext fun x => Subtype.ext ?_
    have h1 : ∀ t : S.form ⊗[K] S.form, ((LinearMap.mul' K S.form (S.anti.rTensor _ t) : S.form) : B) =
        LinearMap.mul' A B ((HopfAlgebra.antipode A).rTensor B (S.incl₂ t)) := fun t => by
      induction t using TensorProduct.inductionOn with
      | tmul a b => rw [incl₂_tmul]; rfl
      | add s t hs ht => simp only [map_add, hs, ht, Subalgebra.coe_add]
    refine (h1 _).trans ?_
    rw [incl₂_comul', HopfAlgebra.mul_antipode_rTensor_comul_apply, ← algebraMap_counit',
      ← IsScalarTower.algebraMap_apply]
    rfl
  mul_antipode_lTensor_comul := by
    refine LinearMap.ext fun x => Subtype.ext ?_
    have h1 : ∀ t : S.form ⊗[K] S.form, ((LinearMap.mul' K S.form (S.anti.lTensor _ t) : S.form) : B) =
        LinearMap.mul' A B ((HopfAlgebra.antipode A).lTensor B (S.incl₂ t)) := fun t => by
      induction t using TensorProduct.inductionOn with
      | tmul a b => rw [incl₂_tmul]; rfl
      | add s t hs ht => simp only [map_add, hs, ht, Subalgebra.coe_add]
    refine (h1 _).trans ?_
    rw [incl₂_comul', HopfAlgebra.mul_antipode_lTensor_comul_apply, ← algebraMap_counit',
      ← IsScalarTower.algebraMap_apply]
    rfl

/-- The map `A ⊗ H → B`, `a ⊗ h ↦ a h`. -/
noncomputable def toAlgHom : A ⊗[K] S.form →ₐ[A] B :=
  Algebra.TensorProduct.lift (Algebra.ofId A B) S.form.val fun a _ => Algebra.commutes a _

theorem toAlgHom_tmul (a : A) (x : S.form) : S.toAlgHom (a ⊗ₜ x) = a • (x : B) :=
  (Algebra.TensorProduct.lift_tmul _ _ _ a x).trans (Algebra.smul_def a (x : B)).symm

/-- Scalars in `A` times fixed elements give every element, in one way. -/
theorem toAlgHom_bijective : Function.Bijective S.toAlgHom := by
  have h : ∀ t, S.toAlgHom t = S.isBaseChange.equiv t := fun t => by
    induction t using TensorProduct.inductionOn with
    | tmul a x => rw [toAlgHom_tmul, IsBaseChange.equiv_tmul]; rfl
    | add s t hs ht => rw [map_add, map_add, hs, ht]
  rw [show ⇑S.toAlgHom = S.isBaseChange.equiv from funext h]
  exact S.isBaseChange.equiv.bijective

/-- **Adding `q` to the form gives back the Hopf algebra over `A`**, as bialgebras. -/
noncomputable def baseChangeEquiv : A ⊗[K] S.form ≃ₐc[A] B :=
  BialgEquiv.ofBijective (BialgHom.ofAlgHom S.toAlgHom
    (Algebra.TensorProduct.ext (by ext) (AlgHom.ext fun x => by
      change Coalgebra.counit (R := A) (S.toAlgHom (1 ⊗ₜ x)) = Coalgebra.counit (R := A) ((1 : A) ⊗ₜ[K] x)
      rw [toAlgHom_tmul, one_smul, ← algebraMap_counit', TensorProduct.counit_tmul]
      simp [Algebra.smul_def]))
    (Algebra.TensorProduct.ext (by ext) (AlgHom.ext fun x => by
      change Algebra.TensorProduct.map S.toAlgHom S.toAlgHom (Coalgebra.comul (R := A) ((1 : A) ⊗ₜ[K] x)) =
        Coalgebra.comul (R := A) (S.toAlgHom (1 ⊗ₜ x))
      rw [toAlgHom_tmul, one_smul, ← incl₂_comul', TensorProduct.comul_tmul]
      generalize Coalgebra.comul (R := K) x = t
      induction t using TensorProduct.inductionOn with
      | tmul a b => simp [toAlgHom_tmul, incl₂_tmul]
      | add s t hs ht => simp only [tmul_add, map_add, hs, ht]))) S.toAlgHom_bijective

theorem baseChangeEquiv_tmul (a : A) (x : S.form) : S.baseChangeEquiv (a ⊗ₜ x) = a • (x : B) := S.toAlgHom_tmul a x

/-- **Descent for comodules.** If a coaction on `M` commutes with the involutions, the form `P` of `M` is a comodule of
the form over `K`. -/
theorem exists_coaction {M P : Type*} [AddCommGroup M] [Module K M] [Module A M] [IsScalarTower K A M]
    [AddCommGroup P] [Module K P] {f : P →ₗ[K] M} (hf : IsBaseChange A f) {σ : M →+ M}
    (hσ : ∀ (a : A) m, σ (a • m) = D.bar a • σ m) (h1 : ∀ p, σ (f p) = f p) (ρ : M →ₗ[A] M ⊗[A] B)
    (hρ : ∀ m, twMap D σ hσ S.σ.toAddMonoidHom S.map_smul (ρ m) = ρ (σ m))
    (hco : ∀ m, TensorProduct.assoc A M B B (ρ.rTensor B (ρ m)) =
      (Coalgebra.comul (R := A) (A := B)).lTensor M (ρ m))
    (hcu : ∀ m, TensorProduct.rid A M ((Coalgebra.counit (R := A) (A := B)).lTensor M (ρ m)) = m) :
    ∃ ψ : P →ₗ[K] P ⊗[K] S.form, (∀ p, tens (A := A) f S.incl (ψ p) = ρ (f p)) ∧
      (∀ p, TensorProduct.assoc K P S.form S.form (ψ.rTensor _ (ψ p)) =
        (Coalgebra.comul (R := K) (A := S.form)).lTensor P (ψ p)) ∧
      ∀ p, TensorProduct.rid K P ((Coalgebra.counit (R := K) (A := S.form)).lTensor P (ψ p)) = p := by
  obtain ⟨ψ, hψ⟩ := exists_restrict (D := D) (f := f) (isBaseChange_tens hf S.isBaseChange) (σ := σ)
    (twMap_smul σ hσ S.σ.toAddMonoidHom S.map_smul) h1 (fun t => by
      induction t using TensorProduct.inductionOn with
      | tmul x y => rw [tens_tmul, twMap_tmul, h1]; exact congrArg _ y.2
      | add s t hs ht => rw [map_add, map_add, hs, ht]) ρ hρ
  refine ⟨ψ, hψ, fun p => ?_, fun p => injective_of_isBaseChange D hf ?_⟩
  · refine injective_of_isBaseChange D (isBaseChange_tens hf S.isBaseChange₂) ?_
    have h3 : ∀ (s : P ⊗[K] S.form) (y : S.form), tens (A := A) f (tens (A := A) S.incl S.incl)
        (TensorProduct.assoc K _ _ _ (s ⊗ₜ[K] y)) =
        TensorProduct.assoc A M B B (tens (A := A) f S.incl s ⊗ₜ[A] (y : B)) := fun s y => by
      induction s using TensorProduct.inductionOn with
      | tmul a b => rfl
      | add s t hs ht => simp only [add_tmul, map_add, hs, ht]
    have h4 : ∀ t : P ⊗[K] S.form, tens (A := A) f (tens (A := A) S.incl S.incl)
        (TensorProduct.assoc K _ _ _ (ψ.rTensor _ t)) =
        TensorProduct.assoc A M B B (ρ.rTensor B (tens (A := A) f S.incl t)) := fun t => by
      induction t using TensorProduct.inductionOn with
      | tmul a b => rw [LinearMap.rTensor_tmul, h3, hψ]; rfl
      | add s t hs ht => simp only [map_add, hs, ht]
    have h5 : ∀ t : P ⊗[K] S.form, tens (A := A) f (tens (A := A) S.incl S.incl)
        ((Coalgebra.comul (R := K) (A := S.form)).lTensor P t) =
        (Coalgebra.comul (R := A) (A := B)).lTensor M (tens (A := A) f S.incl t) := fun t => by
      induction t using TensorProduct.inductionOn with
      | tmul a b =>
        rw [LinearMap.lTensor_tmul, tens_tmul, ← incl₂_eq, incl₂_comul', tens_tmul, LinearMap.lTensor_tmul]; rfl
      | add s t hs ht => simp only [map_add, hs, ht]
    rw [h4, h5, hψ, hco]
  · have h3 : ∀ t : P ⊗[K] S.form, f (TensorProduct.rid K P ((Coalgebra.counit (R := K) (A := S.form)).lTensor P t)) =
        TensorProduct.rid A M ((Coalgebra.counit (R := A) (A := B)).lTensor M (tens (A := A) f S.incl t)) :=
      fun t => by
        induction t using TensorProduct.inductionOn with
        | tmul a b =>
          rw [LinearMap.lTensor_tmul, TensorProduct.rid_tmul, _root_.map_smul, tens_tmul, LinearMap.lTensor_tmul,
            TensorProduct.rid_tmul, incl_apply, ← algebraMap_counit', algebraMap_smul]
        | add s t hs ht => simp only [map_add, hs, ht]
    rw [h3, hψ, hcu]

end HopfDatum

end Hopf

end MathlibExt.QuadraticDescent

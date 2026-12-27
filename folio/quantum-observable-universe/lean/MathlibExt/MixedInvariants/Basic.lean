/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.Alternating.Basic

/-!
# Invariant forms on vectors and covectors

Let `R` be a commutative ring and `V = R^ι`. A form in the vectors `v k`, `k : α`, and the covectors `φ l`, `l : β`, is given by its
coefficients `t : Coeff R ι α β`, and it has a value `value S t v φ` over every commutative `R`-algebra `S`. It is *invariant* if
`value S t (g v) (φ g⁻¹) = value S t v φ` for every `S` and every automorphism `g` of `S^ι` with determinant one.

The product of two invariant forms is invariant (`Invariant.mul`). The pairing of a vector with a covector (`invariant_pairing`), the
determinant of `ι` vectors (`invariant_vol`) and the determinant of `ι` covectors (`invariant_covol`) are invariant.
-/

set_option autoImplicit false

namespace MathlibExt.MixedInvariants

universe u

variable {R : Type u} [CommRing R] {ι : Type} [Fintype ι] [DecidableEq ι]
variable {α β α' β' : Type} [Fintype α] [Fintype β] [Fintype α'] [Fintype β']
variable [DecidableEq α] [DecidableEq β] [DecidableEq α'] [DecidableEq β']

variable (R ι) in
/-- The coefficients of a form in the vectors `α` and the covectors `β`. -/
abbrev Coeff (α β : Type) : Type u := (α → ι) → (β → ι) → R

/-- The value of a form over an algebra. -/
def value (S : Type u) [CommRing S] [Algebra R S] (t : Coeff R ι α β) (v : α → ι → S) (φ : β → (ι → S) →ₗ[S] S) : S :=
  ∑ i, ∑ j, algebraMap R S (t i j) * ((∏ k, v k (i k)) * ∏ l, φ l (Pi.single (j l) 1))

/-- A form is invariant if its value does not change under automorphisms of determinant one, over every algebra. -/
def Invariant (t : Coeff R ι α β) : Prop :=
  ∀ (S : Type u) [CommRing S] [Algebra R S] (g : (ι → S) ≃ₗ[S] (ι → S)), LinearMap.det (g : (ι → S) →ₗ[S] ι → S) = 1 →
    ∀ v φ, value S t (fun k => g (v k)) (fun l => φ l ∘ₗ (g.symm : (ι → S) →ₗ[S] ι → S)) = value S t v φ

/-- The product of two forms. -/
def mul (t : Coeff R ι α β) (t' : Coeff R ι α' β') : Coeff R ι (α ⊕ α') (β ⊕ β') :=
  fun i j => t (i ∘ Sum.inl) (j ∘ Sum.inl) * t' (i ∘ Sum.inr) (j ∘ Sum.inr)

theorem value_mul (S : Type u) [CommRing S] [Algebra R S] (t : Coeff R ι α β) (t' : Coeff R ι α' β') (v : α ⊕ α' → ι → S)
    (φ : β ⊕ β' → (ι → S) →ₗ[S] S) :
    value S (mul t t') v φ = value S t (v ∘ Sum.inl) (φ ∘ Sum.inl) * value S t' (v ∘ Sum.inr) (φ ∘ Sum.inr) := by
  unfold value
  rw [← (Equiv.sumArrowEquivProdArrow α α' ι).symm.sum_comp, Fintype.sum_prod_type, Finset.sum_mul_sum]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun i' _ => ?_
  rw [← (Equiv.sumArrowEquivProdArrow β β' ι).symm.sum_comp, Fintype.sum_prod_type, Finset.sum_mul_sum]
  refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun j' _ => ?_
  rw [Fintype.prod_sum_type, Fintype.prod_sum_type]
  change algebraMap R S (t i j * t' i' j') * _ = _
  rw [map_mul]
  simp only [Function.comp_apply, Equiv.sumArrowEquivProdArrow_symm_apply_inl, Equiv.sumArrowEquivProdArrow_symm_apply_inr]
  ring

theorem Invariant.mul {t : Coeff R ι α β} {t' : Coeff R ι α' β'} (h : Invariant t) (h' : Invariant t') :
    Invariant (mul t t') := fun S _ _ g hg v φ => by
  rw [value_mul, value_mul, ← h S g hg (v ∘ Sum.inl), ← h' S g hg (v ∘ Sum.inr)]
  rfl

/-- Renaming the vectors and the covectors. -/
def rename (e : α ≃ α') (f : β ≃ β') (t : Coeff R ι α β) : Coeff R ι α' β' := fun i j => t (i ∘ e) (j ∘ f)

theorem value_rename (S : Type u) [CommRing S] [Algebra R S] (e : α ≃ α') (f : β ≃ β') (t : Coeff R ι α β) (v : α' → ι → S)
    (φ : β' → (ι → S) →ₗ[S] S) : value S (rename e f t) v φ = value S t (v ∘ e) (φ ∘ f) := by
  unfold value
  rw [← (Equiv.arrowCongr e (Equiv.refl ι)).sum_comp]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← (Equiv.arrowCongr f (Equiv.refl ι)).sum_comp]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [← e.prod_comp, ← f.prod_comp]
  simp [rename, Function.comp_def]

theorem Invariant.rename {t : Coeff R ι α β} (h : Invariant t) (e : α ≃ α') (f : β ≃ β') : Invariant (rename e f t) :=
  fun S _ _ g hg v φ => by
    rw [value_rename, value_rename, ← h S g hg (v ∘ e)]
    rfl

/-- The pairing of one vector with one covector. -/
def pairing : Coeff R ι Unit Unit := fun i j => if i () = j () then 1 else 0

theorem value_pairing (S : Type u) [CommRing S] [Algebra R S] (v : Unit → ι → S) (φ : Unit → (ι → S) →ₗ[S] S) :
    value S (pairing (R := R)) v φ = φ () (v ()) := by
  unfold value
  rw [← (Equiv.funUnique Unit ι).symm.sum_comp]
  conv_rhs => rw [LinearMap.pi_apply_eq_sum_univ (φ ()) (v ())]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← (Equiv.funUnique Unit ι).symm.sum_comp, Finset.sum_eq_single i]
  · have h : (Pi.single i 1 : ι → S) = fun j => if i = j then 1 else 0 := by
      funext j; simp [Pi.single_apply, eq_comm]
    simp [pairing, h]
  · intro j _ hj
    simp [pairing, Ne.symm hj]
  · simp

theorem invariant_pairing : Invariant (pairing (R := R) (ι := ι)) := fun S _ _ g _ v φ => by
  rw [value_pairing, value_pairing]
  simp

/-- The sign of a map if it is a permutation, and zero otherwise. -/
def sgn (i : ι → ι) : R := ∑ σ : Equiv.Perm ι, if ⇑σ = i then ((Equiv.Perm.sign σ : ℤ) : R) else 0

theorem sgn_id : sgn (R := R) (id : ι → ι) = 1 := by
  unfold sgn
  rw [Finset.sum_eq_single 1]
  · simp
  · intro σ _ h
    rw [if_neg]
    exact fun h' => h (Equiv.ext fun x => congrFun h' x)
  · simp

theorem sum_sgn (S : Type u) [CommRing S] [Algebra R S] (F : (ι → ι) → S) :
    ∑ i, algebraMap R S (sgn i) * F i = ∑ σ : Equiv.Perm ι, ((Equiv.Perm.sign σ : ℤ) : S) * F σ := by
  simp only [sgn, map_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun σ _ => ?_
  rw [Finset.sum_eq_single (⇑σ)]
  · simp
  · intro i _ h
    simp [Ne.symm h]
  · simp

variable (ι) in
/-- The alternating sum of the products of coordinates. -/
def alt (S : Type u) [CommRing S] : (ι → S) [⋀^ι]→ₗ[S] S :=
  MultilinearMap.alternatization ((MultilinearMap.mkPiAlgebra S ι S).compLinearMap fun k => LinearMap.proj k)

theorem alt_apply (S : Type u) [CommRing S] (v : ι → ι → S) :
    alt ι S v = ∑ σ : Equiv.Perm ι, ((Equiv.Perm.sign σ : ℤ) : S) * ∏ k, v (σ k) k := by
  rw [alt, MultilinearMap.alternatization_apply]
  refine Finset.sum_congr rfl fun σ _ => ?_
  simp [Units.smul_def]

/-- An endomorphism multiplies the alternating sum by its determinant. -/
theorem alt_comp (S : Type u) [CommRing S] (f : (ι → S) →ₗ[S] ι → S) (v : ι → ι → S) :
    alt ι S (fun k => f (v k)) = LinearMap.det f * alt ι S v := by
  have h := (alt ι S).eq_smul_basis_det (Pi.basisFun S ι)
  rw [h, AlternatingMap.smul_apply, AlternatingMap.smul_apply]
  have h2 := (Pi.basisFun S ι).det_comp f v
  rw [show (fun k => f (v k)) = f ∘ v from rfl, h2, smul_eq_mul, smul_eq_mul]
  ring

/-- The determinant of `ι` vectors. -/
def vol : Coeff R ι ι Empty := fun i _ => sgn i

theorem value_vol (S : Type u) [CommRing S] [Algebra R S] (v : ι → ι → S) (φ : Empty → (ι → S) →ₗ[S] S) :
    value S (vol (R := R)) v φ = alt ι S v := by
  unfold value vol
  simp only [Finset.univ_unique, Finset.sum_singleton, Finset.univ_eq_empty, Finset.prod_empty, mul_one]
  rw [sum_sgn, alt_apply, ← Equiv.sum_comp (Equiv.inv (Equiv.Perm ι))]
  refine Finset.sum_congr rfl fun σ _ => ?_
  rw [Equiv.inv_apply, Equiv.Perm.sign_inv]
  congr 1
  exact Fintype.prod_equiv σ.symm _ _ fun k => by
    rw [Equiv.apply_symm_apply]; rfl

theorem invariant_vol : Invariant (vol (R := R) (ι := ι)) := fun S _ _ g hg v φ => by
  rw [value_vol, value_vol]
  exact (alt_comp S (g : (ι → S) →ₗ[S] ι → S) v).trans (by rw [hg, one_mul])

/-- The determinant of `ι` covectors. -/
def covol : Coeff R ι Empty ι := fun _ j => sgn j

theorem value_covol (S : Type u) [CommRing S] [Algebra R S] (v : Empty → ι → S) (φ : ι → (ι → S) →ₗ[S] S) :
    value S (covol (R := R)) v φ = LinearMap.det (LinearMap.pi φ) * alt ι S (fun k => Pi.single k 1) := by
  rw [← alt_comp, alt_apply]
  unfold value covol
  simp only [Finset.univ_unique, Finset.sum_singleton, Finset.univ_eq_empty, Finset.prod_empty, one_mul]
  rw [sum_sgn]
  rfl

theorem invariant_covol : Invariant (covol (R := R) (ι := ι)) := fun S _ _ g hg v φ => by
  rw [value_covol, value_covol]
  have h1 : LinearMap.det (g.symm : (ι → S) →ₗ[S] ι → S) = 1 := by
    have h := LinearMap.det_comp (g : (ι → S) →ₗ[S] ι → S) (g.symm : (ι → S) →ₗ[S] ι → S)
    rw [LinearEquiv.comp_coe, LinearEquiv.symm_trans_self, LinearEquiv.refl_toLinearMap, LinearMap.det_id, hg, one_mul] at h
    exact h.symm
  have h2 : LinearMap.pi (fun l => φ l ∘ₗ (g.symm : (ι → S) →ₗ[S] ι → S)) = LinearMap.pi φ ∘ₗ (g.symm : (ι → S) →ₗ[S] ι → S) := rfl
  rw [h2, LinearMap.det_comp, h1, mul_one]

end MathlibExt.MixedInvariants

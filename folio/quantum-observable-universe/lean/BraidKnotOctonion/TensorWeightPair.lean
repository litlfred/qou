import BraidKnotOctonion.QuantumTensorWeightModule
import BraidKnotOctonion.GhostContent
import BraidKnotOctonion.GlSubmodule
import BraidKnotOctonion.GlCasimir
import MathlibExt.QuantumCasimir.QuasiR

set_option backward.isDefEq.respectTransparency false

/-!
# The two actions on `(A^{r+1})^{⊗(n+1)}`

* `vecX`: the action of `𝔤𝔩_{r+1}` on `(A^{r+1})^{⊗(n+1)}`: `x_{ab}` takes `e_b` to `e_a` at one of the sites, summed over the sites.
* `tensUp r q n`: the action of `U_q(𝔰𝔩_{r+1})` on `(A^{r+1})^{⊗n}` with `e_0` of highest weight. It is `tens` with `E_i` and `F_i` exchanged.

The words of content `c` have the weight `c_i − c_{i+1}` for both (`mem_weightSpace_vecX`, `tensUp_P`). The operators that keep the content commute with the
weight projections (`commute_tensUp_P`), and Jimbo's braidings commute with `U_q(𝔰𝔩_{r+1})` (`rhoGL_commute_tensUp_E`, `rhoGL_commute_tensUp_F`).

Base ring: any commutative ring; for `mem_weightSpace_vecX` a domain of characteristic zero.
-/

set_option autoImplicit false

namespace QuantumWeight.QWt

open QOU.SchurWeyl QOU.SchurWeyl.QuantumGL QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.MatrixFock QOU.SchurWeyl.GlCasimir QOU.SchurWeyl.SymPowerModel
  QOU.SchurWeyl.SiteRMatrix QOU.BraidsAndKnots.CasimirFlatness KZHolonomy.Cabling QOU.Mass.KohnoAssemblyGL QOU.SchurWeyl.GhostStrands

variable {A : Type*} [CommRing A] {r n : ℕ}

/-- The action of `𝔤𝔩_{r+1}` on `(A^{r+1})^{⊗n}`. -/
def vecX (A : Type*) [CommRing A] (r n : ℕ) (a b : Fin (r + 1)) : Module.End A (Tensor A (r + 1) n) := tot n b a

theorem vecX_relations : GLRelations (vecX A r n) := fun i j k l => by
  rw [sub_eq_iff_eq_add']
  exact isGl_tot (R := A) (id : Fin (r + 1) → Fin (r + 1)) Function.injective_id n i j k l

/-- The action of `U_q(𝔰𝔩_{r+1})` on `(A^{r+1})^{⊗n}` with `e_0` of highest weight. -/
noncomputable def tensUp (r : ℕ) (q : Aˣ) (n : ℕ) : QWt q (cartanA r) (fun _ => 1) (Module.End A (Tensor A (r + 1) n)) := (tens r q n).flip

theorem tensUp_P (q : Aˣ) (ν : Fin r → ℤ) (v : Tensor A (r + 1) n) (a : Fin n → Fin (r + 1)) :
    (tensUp r q n).P ν v a = if slWt (QOU.SchurWeyl.QuantumGL.content a) = -ν then v a else 0 := tens_P q n (-ν) v a

theorem vecX_diag (u : Fin (r + 1)) (v : Tensor A (r + 1) n) (a : Fin n → Fin (r + 1)) :
    vecX A r n u u v a = (QOU.SchurWeyl.QuantumGL.content a u : A) * v a := by
  change (∑ x, mv x u u : Module.End A (Tensor A (r + 1) n)) v a = _
  rw [LinearMap.sum_apply, Finset.sum_apply, QOU.SchurWeyl.QuantumGL.content, Finset.card_filter, Nat.cast_sum, Finset.sum_mul]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [mv_apply]
  split_ifs with h
  · rw [← h, Function.update_eq_self, Nat.cast_one, one_mul]
  · rw [Nat.cast_zero, zero_mul]

theorem mem_weightSpace_vecX [IsDomain A] [CharZero A] (q : Aˣ) (μ : Fin r → ℤ) (v : Tensor A (r + 1) n) :
    v ∈ weightSpace (vecX A r n) μ ↔ (tensUp r q n).P μ v = v := by
  rw [mem_weightSpace, funext_iff]
  have h1 : ∀ i a, cartanH (vecX A r n) i v a = ((-slWt (QOU.SchurWeyl.QuantumGL.content a) i : ℤ) : A) * v a := fun i a => by
    rw [cartanH, LinearMap.sub_apply, Pi.sub_apply, vecX_diag, vecX_diag, slWt]
    push_cast; ring
  constructor
  · intro h a
    rw [tensUp_P]
    split_ifs with e
    · rfl
    by_contra hv
    refine e (funext fun i => ?_)
    have h2 := congrFun (h i) a
    rw [h1, Pi.smul_apply, smul_eq_mul] at h2
    have h3 := Int.cast_injective (mul_right_cancel₀ (Ne.symm hv) h2)
    rw [Pi.neg_apply, ← h3, neg_neg]
  · intro h i
    funext a
    have h2 := h a
    rw [tensUp_P] at h2
    rw [h1, Pi.smul_apply, smul_eq_mul]
    split_ifs at h2 with e
    · rw [e, Pi.neg_apply, neg_neg]
    · rw [← h2, mul_zero, mul_zero]

theorem commute_tensUp_P (q : Aˣ) (μ : Fin r → ℤ) {X : MatW A (r + 1) (n + 1)} (hX : X ∈ contentAlg A (r + 1) n) :
    Commute (endOf A (r + 1) (n + 1) X) ((tensUp r q (n + 1)).P μ) := by
  have hc : ∀ a : Fin (n + 1) → Fin (r + 1), KZHolonomy.Cabling.content a = QOU.SchurWeyl.QuantumGL.content a := fun a => funext fun x => by
    rw [KZHolonomy.Cabling.content, QOU.SchurWeyl.QuantumGL.content, Finset.card_filter]
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [Module.End.mul_apply, Module.End.mul_apply, tensUp_P, endOf_apply, endOf_apply]
  have hs : ∀ (p : Prop) [Decidable p] (f : (Fin (n + 1) → Fin (r + 1)) → A), (if p then ∑ b, f b else 0) = ∑ b, if p then f b else 0 := fun p _ f => by
    split_ifs <;> simp
  rw [hs]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [tensUp_P]
  by_cases h : KZHolonomy.Cabling.content a = KZHolonomy.Cabling.content b
  · rw [hc, hc] at h
    rw [h]; split_ifs <;> simp
  · rw [hX a b h, zero_mul, zero_mul, ite_self]

variable (q : Aˣ) (h : (q : A) * ((q⁻¹ : Aˣ) : A) = 1) (t : Hecke A (q : A) ((q⁻¹ : Aˣ) : A) n)

theorem rhoGL_commute_tensUp_P (μ : Fin r → ℤ) : Commute (rhoGL (d := r + 1) (q : A) ((q⁻¹ : Aˣ) : A) h n t) ((tensUp r q (n + 1)).P μ) :=
  rhoGL_commute_of _ _ h n _ (fun a => (commute_tensUp_P q μ (strandBraid_mem_contentAlg _ _ a)).eq) t

theorem rhoGL_commute_tensUp_F (i : Fin r) : Commute (rhoGL (d := r + 1) (q : A) ((q⁻¹ : Aˣ) : A) h n t) ((tensUp r q (n + 1)).F i) := by
  change Commute _ ((tens r q (n + 1)).E i)
  rw [tens_E]
  exact rhoGL_commute_raise _ _ h n (by simp) t

theorem rhoGL_commute_tensUp_E (i : Fin r) : Commute (rhoGL (d := r + 1) (q : A) ((q⁻¹ : Aˣ) : A) h n t) ((tensUp r q (n + 1)).E i) := by
  change Commute _ ((tens r q (n + 1)).F i)
  rw [tens_F]
  refine Commute.smul_right (Commute.mul_right (rhoGL_commute_lower _ _ h n (by simp) t) ?_) _
  refine Commute.sum_right _ _ _ fun μ _ => Commute.smul_right ?_ _
  have := rhoGL_commute_tensUp_P q h t (-μ)
  rwa [show (tensUp r q (n + 1)).P (-μ) = (tens r q (n + 1)).P μ from congrArg (tens r q (n + 1)).P (neg_neg μ)] at this

end QuantumWeight.QWt

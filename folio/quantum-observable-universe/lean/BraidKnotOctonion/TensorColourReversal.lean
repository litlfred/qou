import BraidKnotOctonion.TensorWeightPair
import MathlibExt.QuantumWeightRelabel

/-!
# Tensor space with the order of the colours reversed

`revL` exchanges the letters `u` and `r − u` in every word. Jimbo's braiding depends on the order of the letters, so `revL` turns it into the braiding for the
opposite order. `tensRev r q n` is the action of `U_q(𝔰𝔩_{r+1})` on `(A^{r+1})^{⊗n}` that commutes with the opposite braiding. In it `e_0` has the highest
weight, and the coproduct is `Δ(E) = E ⊗ K + 1 ⊗ E`.

* `tensRev_P`: the weights are those of `tensUp`.
* `rhoRev_commute_E`, `rhoRev_commute_F`, `rhoRev_commute_P`: the opposite braidings commute with `U_q(𝔰𝔩_{r+1})`.

Base ring: any commutative ring.
-/

set_option autoImplicit false

namespace QuantumWeight.QWt

open QOU.SchurWeyl QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.QuantumGL

variable {A : Type*} [CommRing A] {r n : ℕ}

/-- The letters in the opposite order. -/
def revL (A : Type*) [CommRing A] (r n : ℕ) : Tensor A (r + 1) n ≃ₗ[A] Tensor A (r + 1) n :=
  LinearEquiv.funCongrLeft A A ((Equiv.refl (Fin n)).arrowCongr Fin.revPerm)

theorem revL_apply (v : Tensor A (r + 1) n) (a : Fin n → Fin (r + 1)) : revL A r n v a = v fun x => (a x).rev := rfl

theorem revL_symm : (revL A r n).symm = revL A r n := rfl

theorem cartanA_rev (i j : Fin r) : cartanA r (Fin.revPerm i) (Fin.revPerm j) = cartanA r i j := by
  have hi := i.isLt
  have hj := j.isLt
  simp only [cartanA, Fin.revPerm_apply, Fin.val_rev]
  refine if_congr (by omega) rfl (if_congr (by omega) rfl rfl)

/-- The action of `U_q(𝔰𝔩_{r+1})` with the letters in the opposite order. -/
noncomputable def tensRev (r : ℕ) (q : Aˣ) (n : ℕ) : QWt q (cartanA r) (fun _ => 1) (Module.End A (Tensor A (r + 1) n)) :=
  ((tens r q n).relabel Fin.revPerm cartanA_rev fun _ => rfl).transport (revL A r n)

theorem tensRev_P (q : Aˣ) (μ : Fin r → ℤ) (w : Tensor A (r + 1) n) : (tensRev r q n).P μ w = (tensUp r q n).P μ w := funext fun a => by
  change (tens r q n).P (μ ∘ Fin.revPerm.symm) ((revL A r n).symm w) (fun x => (a x).rev) = _
  rw [tens_P, tensUp_P, revL_symm, revL_apply]
  have hc : ∀ u, content (fun x => (a x).rev) u = content a u.rev := fun u => by
    simp only [content, Fin.rev_eq_iff]
  have hs : ∀ i : Fin r, slWt (content fun x => (a x).rev) i.rev = -slWt (content a) i := fun i => by
    rw [slWt, slWt, hc, hc, ← Fin.rev_castSucc, Fin.rev_rev, ← Fin.rev_succ, Fin.rev_rev, neg_sub]
  simp only [Fin.rev_rev]
  refine if_congr ⟨fun h => funext fun i => ?_, fun h => funext fun i => ?_⟩ rfl rfl
  · have := congrFun h i.rev
    rw [hs, Function.comp_apply, Fin.revPerm_symm, Fin.revPerm_apply, Fin.rev_rev] at this
    rw [Pi.neg_apply, ← this, neg_neg]
  · have := congrFun h i.rev
    rw [← neg_inj, ← hs, Fin.rev_rev, Pi.neg_apply, neg_neg] at this
    exact this

variable (q : Aˣ) (h : (q : A) * ((q⁻¹ : Aˣ) : A) = 1) (t : Hecke A (q : A) ((q⁻¹ : Aˣ) : A) n)

/-- The Hecke algebra acting by the opposite braidings. -/
noncomputable def rhoRev : Hecke A (q : A) ((q⁻¹ : Aˣ) : A) n →ₐ[A] Module.End A (Tensor A (r + 1) (n + 1)) :=
  ((revL A r (n + 1)).conjAlgEquiv A).toAlgHom.comp (rhoGL (q : A) ((q⁻¹ : Aˣ) : A) h n)

theorem rhoRev_apply (v : Tensor A (r + 1) (n + 1)) : rhoRev (r := r) q h t (revL A r (n + 1) v) = revL A r (n + 1) (rhoGL (q : A) ((q⁻¹ : Aˣ) : A) h n t v) :=
  congrArg (fun x => revL A r (n + 1) (rhoGL (q : A) ((q⁻¹ : Aˣ) : A) h n t x)) ((revL A r (n + 1)).symm_apply_apply v)

theorem rhoRev_commute_E (i : Fin r) : Commute (rhoRev (r := r) q h t) ((tensRev r q (n + 1)).E i) :=
  (rhoGL_commute_tensUp_F q h t i.rev).map (revL A r (n + 1)).conjRingEquiv

theorem rhoRev_commute_F (i : Fin r) : Commute (rhoRev (r := r) q h t) ((tensRev r q (n + 1)).F i) :=
  (rhoGL_commute_tensUp_E q h t i.rev).map (revL A r (n + 1)).conjRingEquiv

theorem rhoRev_commute_P (μ : Fin r → ℤ) : Commute (rhoRev (r := r) q h t) ((tensRev r q (n + 1)).P μ) := by
  have h1 := (rhoGL_commute_tensUp_P q h t (-(μ ∘ Fin.revPerm.symm))).map (revL A r (n + 1)).conjRingEquiv
  rwa [show (tensUp r q (n + 1)).P (-(μ ∘ Fin.revPerm.symm)) = (tens r q (n + 1)).P (μ ∘ Fin.revPerm.symm) from congrArg (tens r q (n + 1)).P (neg_neg _)] at h1

/-- The exchange of the letters commutes with the permutations of the factors. -/
theorem revL_permE (π : Equiv.Perm (Fin n)) : Commute (revL A r n : Module.End A (Tensor A (r + 1) n)) (GhostStrands.permE A (r + 1) π) := rfl

end QuantumWeight.QWt

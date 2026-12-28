import BraidKnotOctonion.TorusKnotColouredJones.LaurentTrace
import BraidKnotOctonion.TorusKnotColouredJones.Transport
import BraidKnotOctonion.TorusKnotColouredJones.WeightTraces

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Torus braids are maps of modules, and their weight traces are Laurent polynomials

* `exists_hom`: the operator of `(σ_0 ⋯ σ_{n-1})^t` on `V_d^{⊗(n+1)}` is a map of modules `G`, and `G^{n+1}` is `t` full twists.
* **`trace_word`**: `tr (G P_c)` is the sum of the diagonal entries of the braid at the words of weight `c`.
* **`trace_laurent`**: this is the image of the Laurent polynomial `τ_c = ∑_w b_{ww}`, over the words of weight `-c`, where `b` is the
  operator of the braid for the crossing of Murakami–Murakami, with entries in `ℤ[T^{±1}]`.

The two crossings differ by the change of basis `v_k ↦ g(d - k) v_{d-k}`, which reverses the weights and does not change diagonal
sums.
-/

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 200000

namespace QOU.Mass.QuantumSl2.Alg

open Quasitriangular Finset LaurentPolynomial QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance MathlibExt.KashaevJones
open Finsupp (single mapDomain linearCombination)
open QOU.Mass.QuantumSl2.StateSumHolonomic
open scoped TensorProduct

universe u

/-! ### Maps of modules -/

theorem upM_hom {d n : ℕ} {f : Module.End Qs (pwQ d n).M} (hf : IsWtHom (pwQ d n).rep (pwQ d n).rep f) :
    IsWtHom (pwQ d (n + 1)).rep (pwQ d (n + 1)).rep (upM f) := hf.tmap gen_sq (IsWtHom.id _)

theorem lastX_hom (d n : ℕ) : IsWtHom (pwQ d (n + 2)).rep (pwQ d (n + 2)).rep (lastX sq_mul_inv d n) :=
  (isWtHom_assoc gen_sq _ _ _).symm.comp (((IsWtHom.id _).tmap gen_sq (Rc_E gen_sq _ _)).comp (isWtHom_assoc gen_sq _ _ _))

theorem exists_hom_sg (d : ℕ) : ∀ n i, ∃ G : Module.End Qs (pwQ d n).M, IsWtHom (pwQ d n).rep (pwQ d n).rep G ∧
    op d n G = (rp d n (sg n i)).1
  | 0, i => ⟨1, IsWtHom.id _, by rw [map_one, sg, dif_neg (Nat.not_lt_zero i), map_one]; rfl⟩
  | n + 1, i => by
    by_cases h : i < n
    · obtain ⟨G, h1, h2⟩ := exists_hom_sg d n i
      exact ⟨upM G, upM_hom h1, by rw [op_up, h2, ← incl_sg h, rp_incl]⟩
    by_cases h' : i = n
    · subst h'
      rcases i with _ | m
      · exact ⟨(Rc (irrepWt sq_mul_inv d) (irrepWt sq_mul_inv d)).toLinearMap, Rc_E gen_sq _ _, by rw [op_Rc, rp_sg_last]⟩
      · exact ⟨lastX sq_mul_inv d m, lastX_hom d m, by rw [op_lastX, rp_sg_last]⟩
    · exact ⟨1, IsWtHom.id _, by rw [map_one, sg, dif_neg (by omega), map_one]; rfl⟩

theorem exists_hom_cox (d n : ℕ) : ∀ k, ∃ G : Module.End Qs (pwQ d n).M, IsWtHom (pwQ d n).rep (pwQ d n).rep G ∧
    op d n G = (rp d n (cox n k)).1
  | 0 => ⟨1, IsWtHom.id _, by rw [map_one, cox, map_one]; rfl⟩
  | k + 1 => by
    obtain ⟨G, h1, h2⟩ := exists_hom_cox d n k
    obtain ⟨H, h3, h4⟩ := exists_hom_sg d n k
    exact ⟨G * H, h1.comp h3, by rw [map_mul, h2, h4, cox, map_mul, Units.val_mul]⟩

/-- **The torus braid is a map of modules** whose `(n+1)`-st power is `t` full twists. -/
theorem exists_hom (d n t : ℕ) : ∃ G : Module.End Qs (pwQ d n).M, IsWtHom (pwQ d n).rep (pwQ d n).rep G ∧
    op d n G = (rp d n (torusBraid n t)).1 ∧ G ^ (n + 1) = full sq_mul_inv d n ^ t := by
  obtain ⟨G, h1, h2⟩ := exists_hom_cox d n n
  have h3 : op d n (G ^ t) = (rp d n (torusBraid n t)).1 := by
    rw [map_pow, h2, torusBraid, map_pow, Units.val_pow_eq_pow_val]
  refine ⟨G ^ t, isWtHom_pow h1 t, h3, (op d n).injective ?_⟩
  rw [map_pow, h3, map_pow, op_full, ← Units.val_pow_eq_pow_val, ← Units.val_pow_eq_pow_val, ← map_pow, ← map_pow, torusBraid_pow]

/-! ### Weights of words -/


theorem P_ot {R : Type u} [CommRing R] {s si : R} {hsi : s * si = 1} {M N : Type u} [AddCommGroup M] [Module R M] [AddCommGroup N]
    [Module R N]
    (ρ : WtRep hsi (Module.End R M)) (σ : WtRep hsi (Module.End R N)) {e f : ℤ} {m : M} {v : N} (hm : ∀ c, ρ.P c m = if e = c then m else 0)
    (hv : ∀ c, σ.P c v = if f = c then v else 0) (c : ℤ) : (ρ.ot σ).P c (m ⊗ₜ[R] v) = if e + f = c then m ⊗ₜ[R] v else 0 := by
  have h0 : (ρ.ot σ).P c (m ⊗ₜ[R] v) = ∑ x ∈ ρ.S, ρ.P x m ⊗ₜ[R] σ.P (c - x) v := by
    change endTensor M N (∑ x ∈ ρ.S, ρ.P x ⊗ₜ[R] σ.P (c - x)) (m ⊗ₜ[R] v) = _
    rw [map_sum, LinearMap.sum_apply]; rfl
  have h1 : ∀ x ∈ ρ.S, ρ.P x m ⊗ₜ[R] σ.P (c - x) v = if e = x then (if e + f = c then m ⊗ₜ[R] v else 0) else 0 := fun x _ => by
    rw [hm, hv]
    by_cases hx : e = x
    · subst hx
      rw [if_pos rfl, if_pos rfl]
      by_cases h : e + f = c
      · rw [if_pos h, if_pos (by omega)]
      · rw [if_neg h, if_neg (by omega), TensorProduct.tmul_zero]
    · rw [if_neg hx, if_neg hx, TensorProduct.zero_tmul]
  rw [h0, sum_congr rfl h1, sum_ite_eq]
  split_ifs with h2 h3
  · rfl
  · rfl
  · have h4 : m = 0 := by have := hm e; rwa [if_pos rfl, ρ.P_eq_zero h2, LinearMap.zero_apply, eq_comm] at this
    rw [h4, TensorProduct.zero_tmul]
  · rfl

theorem P_vb (d : ℕ) (x : Fin (d + 1)) (c : ℤ) : (irrepWt (R := Qs) sq_mul_inv d).P c (vb d x) = if lw d x = c then vb d x else 0 :=
  opOn_vb d _ x

/-- The weight of a word. -/
theorem P_wb (d : ℕ) : ∀ (n : ℕ) (w : Wrd d n) (c : ℤ), (pwQ d n).rep.P c (wb d n w) = if wts (lw d) (n + 1) w = c then wb d n w else 0
  | 0, (u, x), c => by
    rw [wb_zero, wts, wts, zero_add]; exact P_vb d x c
  | n + 1, (a, x), c => by
    rw [wb_succ, wts]; exact P_ot _ _ (P_wb d n a) (P_vb d x) c

/-! ### Traces in the basis of words -/

theorem trace_wb (d n : ℕ) (f : Module.End Qs (pwQ d n).M) : LinearMap.trace Qs (pwQ d n).M f = ∑ w, op d n f (single w 1) w := by
  have h1 : f = ∑ w, ((wb d n).coord w).smulRight (f (wb d n w)) := by
    refine (wb d n).ext fun v => ?_
    rw [LinearMap.sum_apply]
    conv_lhs => rw [← (wb d n).sum_repr (wb d n v), map_sum]
    exact sum_congr rfl fun w _ => map_smul f _ _
  conv_lhs => rw [h1]
  rw [map_sum]
  exact sum_congr rfl fun w _ => by rw [trace_rankOne, op_single]; rfl

/-- **The weight trace** as a sum over words. -/
theorem trace_word (d n : ℕ) (G : Module.End Qs (pwQ d n).M) (c : ℤ) :
    LinearMap.trace Qs (pwQ d n).M (G * (pwQ d n).rep.P c) = ∑ w, if wts (lw d) (n + 1) w = c then op d n G (single w 1) w else 0 := by
  rw [trace_wb]
  refine sum_congr rfl fun w _ => ?_
  rw [op_single, Module.End.mul_apply, P_wb]
  split_ifs
  · rw [op_single]
  · rw [map_zero, map_zero]; rfl

end QOU.Mass.QuantumSl2.Alg

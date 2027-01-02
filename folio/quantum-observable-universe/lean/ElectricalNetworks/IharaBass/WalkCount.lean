/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import ElectricalNetworks.IharaBass.Basic

/-!
# Traces of the Hashimoto operator count closed non-backtracking walks

For a graph `G` (directed edges `E`, start/end maps, reversal), an edge `f` may *follow* `e` when
`s f = t e` and `f ≠ rev e`. A closed non-backtracking walk of length `n` is a tuple
`w : Fin (n+1) → E` with `w 0 = w n` in which each edge may follow the previous one; because the
last edge is `w 0` again, the turn from `w (n-1)` back to `w 0` is non-backtracking too, so for
`n ≥ 1` such walks are exactly the based *tailless* closed non-backtracking walks.

`trace_hashimoto_pow`: `tr(Bⁿ) = #{closed non-backtracking walks of length n}`, over any commutative
ring. With `ihara_exp` (`ExpForm.lean`) and `ihara_euler_product` (`EulerProduct.lean`) this ties `det(1 − uB)` to the walk counts and to the
primitive walks that define the Ihara zeta function.
-/

namespace IharaBass

variable {R : Type*} [CommRing R] {V E : Type*} [Fintype V] [DecidableEq V] [Fintype E]
  [DecidableEq E]

namespace Graph

variable (G : Graph V E)

/-- `f` may follow `e` in a non-backtracking walk. -/
def Follows (e f : E) : Prop := G.s f = G.t e ∧ f ≠ G.rev e

instance (e f : E) : Decidable (G.Follows e f) := by unfold Follows; infer_instance

/-- `w` is a non-backtracking walk of length `n`. -/
def IsNBWalk {n : ℕ} (w : Fin (n + 1) → E) : Prop :=
  ∀ i : Fin n, G.Follows (w i.castSucc) (w i.succ)

instance {n : ℕ} (w : Fin (n + 1) → E) : Decidable (G.IsNBWalk w) := by
  unfold IsNBWalk; infer_instance

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] in
theorem isNBWalk_cons {n : ℕ} (e : E) (w : Fin (n + 1) → E) :
    G.IsNBWalk (Fin.cons e w : Fin (n + 2) → E) ↔ G.Follows e (w 0) ∧ G.IsNBWalk w := by
  unfold IsNBWalk
  rw [Fin.forall_fin_succ]
  simp only [Fin.castSucc_zero, Fin.cons_zero, Fin.succ_zero_eq_one, Fin.cons_one,
    ← Fin.succ_castSucc, Fin.cons_succ]

omit [Fintype V] in
theorem hashimoto_apply_ite (x : E → R) (e : E) :
    G.hashimoto R x e = ∑ f, if G.Follows e f then x f else 0 := by
  rw [hashimoto_apply, Finset.sum_filter]; rfl

omit [Fintype V] in
/-- Powers of the Hashimoto operator sum over non-backtracking walks. -/
theorem hashimoto_pow_apply (n : ℕ) (x : E → R) (e : E) :
    (G.hashimoto R ^ n) x e =
      ∑ w : Fin n → E, if G.IsNBWalk (Fin.cons e w : Fin (n + 1) → E)
        then x ((Fin.cons e w : Fin (n + 1) → E) (Fin.last n)) else 0 := by
  induction n generalizing e with
  | zero =>
    simp [IsNBWalk]
  | succ n ih =>
    rw [pow_succ', Module.End.mul_apply, hashimoto_apply_ite,
      ← (Fin.consEquiv fun _ : Fin (n + 1) => E).sum_comp, Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun f _ => ?_
    rw [ih]
    have hc : ∀ w : Fin n → E, (Fin.consEquiv fun _ : Fin (n + 1) => E) (f, w) = Fin.cons f w :=
      fun _ => rfl
    have hl : ∀ w : Fin n → E, (Fin.cons e (Fin.cons f w : Fin (n + 1) → E) : Fin (n + 2) → E)
        (Fin.last (n + 1)) = (Fin.cons f w : Fin (n + 1) → E) (Fin.last n) := by
      intro w; rw [← Fin.succ_last, Fin.cons_succ]
    simp only [hc, hl, isNBWalk_cons, Fin.cons_zero]
    by_cases hf : G.Follows e f
    · simp only [hf, if_true, true_and]
    · simp only [hf, if_false, false_and, Finset.sum_const_zero]

omit [Fintype V] in
/-- **Trace of `Bⁿ` = number of closed non-backtracking walks of length `n`.** -/
theorem trace_hashimoto_pow (n : ℕ) :
    LinearMap.trace R (E → R) (G.hashimoto R ^ n) =
      ((Finset.univ.filter fun w : Fin (n + 1) → E =>
        w 0 = w (Fin.last n) ∧ G.IsNBWalk w).card : R) := by
  rw [trace_eq_sum_diag]
  simp only [hashimoto_pow_apply, Pi.single_apply]
  rw [Finset.cast_card, Finset.sum_filter]
  rw [← (Fin.consEquiv fun _ : Fin (n + 1) => E).sum_comp, Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro e _
  apply Finset.sum_congr rfl
  intro w _
  have hc : (Fin.consEquiv fun _ : Fin (n + 1) => E) (e, w) = Fin.cons e w := rfl
  simp only [hc, Fin.cons_zero]
  by_cases h1 : G.IsNBWalk (Fin.cons e w : Fin (n + 1) → E) <;>
    by_cases h2 : (Fin.cons e w : Fin (n + 1) → E) (Fin.last n) = e
  · simp [h1, h2]
  · have h2' : e ≠ (Fin.cons e w : Fin (n + 1) → E) (Fin.last n) := fun h => h2 h.symm
    simp [h1, h2, h2']
  · simp [h1, h2]
  · simp [h1]

end Graph

end IharaBass

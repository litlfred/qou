import QOU.StandardModel.WilsonAxisExchange

set_option autoImplicit false

/-!
# Plaquette weights do not see the exchange of two axes (S6, `qou-f2xg`)

`TorusPlaquetteCharge.weight f` is a product over all plaquettes. If `f a⁻¹ = f a`, it is unchanged
when the axes `0` and `1` are exchanged (`weight_relabel`): the exchange permutes the plaquettes and
reverses those in the plane `(0, 1)`.
-/

namespace QOU.StandardModel.WilsonAxisExchange

open Finset QOU.StandardModel.TorusPlaquetteCharge

variable {L : ℕ} {G : Type*} [Group G]

theorem plaq_relabel (U : Link L → G) (y : Site L) (i j : Fin 4) :
    plaq (fun l => U (relabel l)) y i j = plaq U (ex y) (τ i) (τ j) := by
  simp only [plaq, relabel_apply, ex_add, ex_e]

theorem plaq_swap (U : Link L → G) (y : Site L) (i j : Fin 4) :
    plaq U y j i = (plaq U y i j)⁻¹ := by
  simp only [plaq, mul_inv_rev, inv_inv, mul_assoc]

/-- The exchange on planes. -/
def plane : Equiv.Perm (Fin 3 × Bool) :=
  (Equiv.swap (1, true) (2, false)).trans (Equiv.swap (2, true) (1, false))

theorem weight_relabel [NeZero L] {f : G → ℝ} (hf : ∀ a, f a⁻¹ = f a) (U : Link L → G) :
    weight f (fun l => U (relabel l)) = weight f U := by
  refine Fintype.prod_equiv (ex.prodCongr plane) _ _ fun p => ?_
  obtain ⟨y, n, b⟩ := p
  have h0 : τ 0 = 1 := by decide
  have h1 : τ 1 = 0 := by decide
  have h2 : τ 2 = 2 := by decide
  have h3 : τ 3 = 3 := by decide
  fin_cases n <;> cases b
  · have a1 : plane (0, false) = (0, false) := by decide
    have a2 : pl (fun l => U (relabel l)) (y, 0, false) = plaq (fun l => U (relabel l)) y 2 3 := rfl
    have a3 : pl U ((ex y), 0, false) = plaq U (ex y) 2 3 := rfl
    change f (pl (fun l => U (relabel l)) (y, 0, false)) = f (pl U (ex y, plane (0, false)))
    rw [a1, a2, a3, plaq_relabel, h2, h3]
  · have a1 : plane (0, true) = (0, true) := by decide
    have a2 : pl (fun l => U (relabel l)) (y, 0, true) = plaq (fun l => U (relabel l)) y 0 1 := rfl
    have a3 : pl U ((ex y), 0, true) = plaq U (ex y) 0 1 := rfl
    change f (pl (fun l => U (relabel l)) (y, 0, true)) = f (pl U (ex y, plane (0, true)))
    rw [a1, a2, a3, plaq_relabel, h0, h1, plaq_swap, hf]
  · have a1 : plane (1, false) = (2, true) := by decide
    have a2 : pl (fun l => U (relabel l)) (y, 1, false) = plaq (fun l => U (relabel l)) y 1 3 := rfl
    have a3 : pl U ((ex y), 2, true) = plaq U (ex y) 0 3 := rfl
    change f (pl (fun l => U (relabel l)) (y, 1, false)) = f (pl U (ex y, plane (1, false)))
    rw [a1, a2, a3, plaq_relabel, h1, h3]
  · have a1 : plane (1, true) = (2, false) := by decide
    have a2 : pl (fun l => U (relabel l)) (y, 1, true) = plaq (fun l => U (relabel l)) y 0 2 := rfl
    have a3 : pl U ((ex y), 2, false) = plaq U (ex y) 1 2 := rfl
    change f (pl (fun l => U (relabel l)) (y, 1, true)) = f (pl U (ex y, plane (1, true)))
    rw [a1, a2, a3, plaq_relabel, h0, h2]
  · have a1 : plane (2, false) = (1, true) := by decide
    have a2 : pl (fun l => U (relabel l)) (y, 2, false) = plaq (fun l => U (relabel l)) y 1 2 := rfl
    have a3 : pl U ((ex y), 1, true) = plaq U (ex y) 0 2 := rfl
    change f (pl (fun l => U (relabel l)) (y, 2, false)) = f (pl U (ex y, plane (2, false)))
    rw [a1, a2, a3, plaq_relabel, h1, h2]
  · have a1 : plane (2, true) = (1, false) := by decide
    have a2 : pl (fun l => U (relabel l)) (y, 2, true) = plaq (fun l => U (relabel l)) y 0 3 := rfl
    have a3 : pl U ((ex y), 1, false) = plaq U (ex y) 1 3 := rfl
    change f (pl (fun l => U (relabel l)) (y, 2, true)) = f (pl U (ex y, plane (2, true)))
    rw [a1, a2, a3, plaq_relabel, h0, h3]

end QOU.StandardModel.WilsonAxisExchange

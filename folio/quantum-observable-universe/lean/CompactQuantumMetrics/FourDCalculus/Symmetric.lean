import CompactQuantumMetrics.FourDCalculus.LeviCivita

set_option autoImplicit false

/-!
# The compatibility condition of Bhowmick and Mukhopadhyay
-/

namespace QOU.FourDCalculus

open Finset

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "p" => ((q⁻¹ : Rˣ) : R)

/-- Bhowmick and Mukhopadhyay's condition: `(g ⊗ 1) (1 ⊗ σ) (1 ⊗ ∇) t = 0` for every symmetric
tensor `t`, i.e. `σ t = t`. -/
def BM (g : (V × V → R) →ₗ[R] R) (nab : (V → R) →ₗ[R] (V × V → R)) : Prop :=
  ∀ (t : V × V → R), sig q t = t →
    ∀ y : V, g (fun x => sig q (nab (fun w => t (x.1, w))) (x.2, y)) = 0

variable {q} in
/-- Symmetric tensors in the separated frame. -/
theorem sym_frame (hq : Generic q) {s : P × P → R} (hs : pairs q 0 p (q : R) 1 s = 0) :
    ∃ k : R, (∀ x, s ((𝟏, 𝟎), x) = p * s ((𝟎, 𝟏), x) + k * cup q x) ∧
      ∀ x, s (x, (𝟏, 𝟎)) = p * s (x, (𝟎, 𝟏)) + k * cup q x := by
  have h : (q : R) * p = 1 := q.mul_inv
  have e : ∀ x, pairs q (0 : R) 1 (-1) 0 s x = 0 := by
    intro x
    refine hq.two ?_
    have h1 := congrFun (congrArg (pairs q (0 : R) (-q) p 0) hs) x
    rw [map_zero, pairs_comp] at h1
    simp only [pairs_apply, Pi.zero_apply] at h1 ⊢
    grind
  refine ⟨s ((𝟏, 𝟎), (𝟎, 𝟏)) - p * s ((𝟎, 𝟏), (𝟎, 𝟏)), ?_, ?_⟩
  · rintro ⟨a, b⟩
    have h1 := e ((𝟎, 𝟏), (a, b)); have h2 := e ((𝟎, 𝟏), (𝟎, 𝟏))
    cases a <;> cases b <;> simp [pairs_apply, cup] at h1 h2 ⊢ <;> grind
  · rintro ⟨a, b⟩
    have h1 := e ((a, b), (𝟎, 𝟏)); have h2 := e ((𝟎, 𝟏), (𝟎, 𝟏))
    cases a <;> cases b <;> simp [pairs_apply, cup] at h1 h2 ⊢ <;> grind

theorem bm_eq1 {A B C D : R} (hb : BM q (capcap q) (conn q (tau q A B C D))) :
    A + D - p * B - q * C + (q - p) ^ 2 = 0 := by
  have h : (q : R) * p = 1 := q.mul_inv
  have h1 := hb (mid q (q : R) (sg ((𝟏, 𝟏), (𝟎, 𝟎)))) (by
    rw [sig_fix_iff, mid_mid']; funext x; simp [pairs_apply, sg]) (𝟏, 𝟎)
  rw [capcap_table, sig_eq] at h1
  simp [conn_apply, thL_apply, thR_apply, tau, pairs_apply, mid_apply, cup, sg] at h1
  grind

theorem bm_eq2 {B D : R}
    (hb : BM q (capcap q) (conn q (tau q ((q + p) * B - 1) B B D))) (hq : Generic q) :
    (q ^ 2 + p ^ 2) * B = q ^ 3 + p ^ 3 ∧ D = 1 - (q - p) ^ 2 := by
  have h : (q : R) * p = 1 := q.mul_inv
  have h0 := bm_eq1 q hb
  have hD : D = 1 - (q - p) ^ 2 := by linear_combination h0
  subst hD
  refine ⟨?_, rfl⟩
  have h1 := hb (ginv q) (by
    rw [sig_fix_iff, ginv, mid_mid']
    funext ⟨⟨a, b⟩, ⟨c, d⟩⟩
    cases a <;> cases b <;> cases c <;> cases d <;> simp [pairs_apply, cc, cup] <;> grind) (𝟎, 𝟏)
  rw [capcap_table, sig_eq] at h1
  simp [conn_apply, thL_apply, thR_apply, tau, pairs_apply, mid_apply, cup, ginv, cc] at h1
  refine sub_eq_zero.1 (hq.two (hq.two ?_))
  grind

end QOU.FourDCalculus

import CompactQuantumMetrics.FourDCalculus.Symmetric

set_option autoImplicit false

/-!
# The solution of the Bhowmick–Mukhopadhyay condition
-/

namespace QOU.FourDCalculus

open Finset

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "p" => ((q⁻¹ : Rˣ) : R)

theorem bm_of00 {B k : R} (hB : (q ^ 2 + p ^ 2) * B = q ^ 3 + p ^ 3) {s : P × P → R}
    (h1 : ∀ x, s ((𝟏, 𝟎), x) = p * s ((𝟎, 𝟏), x) + k * cup q x)
    (h2 : ∀ x, s (x, (𝟏, 𝟎)) = p * s (x, (𝟎, 𝟏)) + k * cup q x) :
    capcap q (fun x => sig q (conn q (tau q ((q + p) * B - 1) B B (1 - (q - p) ^ 2))
      (fun w => mid q (q : R) s (x.1, w))) (x.2, (𝟎, 𝟎))) = 0 := by
  have h : (q : R) * p = 1 := q.mul_inv
  have e := h2 (𝟎, 𝟎)
  rw [capcap_table, sig_eq]
  simp [conn_apply, thL_apply, thR_apply, tau, pairs_apply, mid_apply, cup, h1] at e ⊢
  simp only [e]
  grind

theorem bm_of01 {B k : R} (hB : (q ^ 2 + p ^ 2) * B = q ^ 3 + p ^ 3) {s : P × P → R}
    (h1 : ∀ x, s ((𝟏, 𝟎), x) = p * s ((𝟎, 𝟏), x) + k * cup q x)
    (h2 : ∀ x, s (x, (𝟏, 𝟎)) = p * s (x, (𝟎, 𝟏)) + k * cup q x) :
    capcap q (fun x => sig q (conn q (tau q ((q + p) * B - 1) B B (1 - (q - p) ^ 2))
      (fun w => mid q (q : R) s (x.1, w))) (x.2, (𝟎, 𝟏))) = 0 := by
  have h : (q : R) * p = 1 := q.mul_inv
  have e := h2 (𝟎, 𝟏)
  rw [capcap_table, sig_eq]
  simp [conn_apply, thL_apply, thR_apply, tau, pairs_apply, mid_apply, cup, h1] at e ⊢
  simp only [e]
  grind

theorem bm_of10 {B k : R} (hB : (q ^ 2 + p ^ 2) * B = q ^ 3 + p ^ 3) {s : P × P → R}
    (h1 : ∀ x, s ((𝟏, 𝟎), x) = p * s ((𝟎, 𝟏), x) + k * cup q x)
    (h2 : ∀ x, s (x, (𝟏, 𝟎)) = p * s (x, (𝟎, 𝟏)) + k * cup q x) :
    capcap q (fun x => sig q (conn q (tau q ((q + p) * B - 1) B B (1 - (q - p) ^ 2))
      (fun w => mid q (q : R) s (x.1, w))) (x.2, (𝟏, 𝟎))) = 0 := by
  have h : (q : R) * p = 1 := q.mul_inv
  have e := h2 (𝟎, 𝟏)
  rw [capcap_table, sig_eq]
  simp [conn_apply, thL_apply, thR_apply, tau, pairs_apply, mid_apply, cup, h1] at e ⊢
  simp only [e]
  grind

theorem bm_of11 {B k : R} (hB : (q ^ 2 + p ^ 2) * B = q ^ 3 + p ^ 3) {s : P × P → R}
    (h1 : ∀ x, s ((𝟏, 𝟎), x) = p * s ((𝟎, 𝟏), x) + k * cup q x)
    (h2 : ∀ x, s (x, (𝟏, 𝟎)) = p * s (x, (𝟎, 𝟏)) + k * cup q x) :
    capcap q (fun x => sig q (conn q (tau q ((q + p) * B - 1) B B (1 - (q - p) ^ 2))
      (fun w => mid q (q : R) s (x.1, w))) (x.2, (𝟏, 𝟏))) = 0 := by
  have h : (q : R) * p = 1 := q.mul_inv
  have e := h2 (𝟏, 𝟏)
  rw [capcap_table, sig_eq]
  simp [conn_apply, thL_apply, thR_apply, tau, pairs_apply, mid_apply, cup, h1] at e ⊢
  simp only [e]
  grind

variable {q} in
attribute [local irreducible] sig mid tau conn capcap in
theorem bm_of (hq : Generic q) {B : R} (hB : (q ^ 2 + p ^ 2) * B = q ^ 3 + p ^ 3) :
    BM q (capcap q) (conn q (tau q ((q + p) * B - 1) B B (1 - (q - p) ^ 2))) := by
  intro t ht
  obtain ⟨k, h1, h2⟩ := sym_frame hq ((sig_fix_iff q t).1 ht)
  have ht' : t = mid q (q : R) (mid q p t) := (mid_mid q t).symm
  generalize mid q p t = s at *
  subst ht'
  rintro ⟨a, b⟩
  cases a <;> cases b
  exacts [bm_of00 q hB h1 h2, bm_of01 q hB h1 h2, bm_of10 q hB h1 h2, bm_of11 q hB h1 h2]

end QOU.FourDCalculus

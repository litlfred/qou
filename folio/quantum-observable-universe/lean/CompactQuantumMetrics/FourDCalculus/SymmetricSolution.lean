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
  generalize ((q⁻¹ : Rˣ) : R) = p' at *
  generalize (q : R) = q' at *
  generalize s ((𝟏, 𝟏), 𝟎, 𝟎) = a at *
  generalize s ((𝟎, 𝟏), 𝟎, 𝟏) = b at *
  generalize s ((𝟎, 𝟎), 𝟏, 𝟏) = c₀ at *
  linear_combination (B * p'^8 * q'^2 * b + B * p'^7 * q'^4 * c₀ - 2 * B * p'^7 * q'^3 * b + B * p'^7 * q'^2 * c₀ + B * p'^7 * q'^2 * k - 2 * B * p'^6 * q'^5 * c₀ + B * p'^6 * q'^4 * b - B * p'^6 * q'^3 * c₀ - 3 * B * p'^6 * q'^3 * k + B * p'^6 * q'^2 * b + 2 * B * p'^5 * q'^6 * c₀ + B * p'^5 * q'^5 * b + 3 * B * p'^5 * q'^4 * k - 4 * B * p'^5 * q'^3 * b - B * p'^5 * q'^2 * a + B * p'^5 * q'^2 * k - B * p'^4 * q'^7 * c₀ - B * p'^4 * q'^6 * b - B * p'^4 * q'^5 * c₀ + 2 * B * p'^4 * q'^4 * b + B * p'^4 * q'^3 * a + B * p'^4 * q'^3 * c₀ - 4 * B * p'^4 * q'^3 * k - 2 * B * p'^4 * q'^2 * b + B * p'^3 * q'^6 * c₀ - B * p'^3 * q'^6 * k + B * p'^3 * q'^5 * b - B * p'^3 * q'^4 * c₀ + 3 * B * p'^3 * q'^4 * k - B * p'^3 * q'^3 * b - 3 * B * p'^3 * q'^2 * k + B * p'^2 * q'^3 * k - B * p'^2 * q' * k - B * p' * q'^4 * k - B * q'^3 * k + p'^11 * q'^2 * b + 2 * p'^10 * q'^4 * c₀ - 5 * p'^10 * q'^3 * b + p'^10 * q'^2 * c₀ + p'^10 * q'^2 * k - 7 * p'^9 * q'^5 * c₀ + 10 * p'^9 * q'^4 * b - 2 * p'^9 * q'^3 * c₀ - 6 * p'^9 * q'^3 * k + 9 * p'^8 * q'^6 * c₀ - 10 * p'^8 * q'^5 * b - 2 * p'^8 * q'^4 * c₀ + 15 * p'^8 * q'^4 * k - 3 * p'^8 * q'^3 * b - p'^8 * q'^2 * a - p'^8 * q'^2 * c₀ - 5 * p'^7 * q'^7 * c₀ + 5 * p'^7 * q'^6 * b + 5 * p'^7 * q'^5 * c₀ - 20 * p'^7 * q'^5 * k + 10 * p'^7 * q'^4 * b + 4 * p'^7 * q'^3 * a - 2 * p'^7 * q'^3 * k - 2 * p'^7 * q'^2 * b + p'^6 * q'^8 * c₀ - p'^6 * q'^7 * b - 2 * p'^6 * q'^6 * c₀ + 15 * p'^6 * q'^6 * k - 12 * p'^6 * q'^5 * b - 6 * p'^6 * q'^4 * a + 2 * p'^6 * q'^4 * c₀ + 7 * p'^6 * q'^4 * k + 7 * p'^6 * q'^3 * b + p'^6 * q'^2 * a + p'^6 * q'^2 * c₀ - 3 * p'^6 * q'^2 * k + p'^6 * q' * b - 6 * p'^5 * q'^7 * k + 6 * p'^5 * q'^6 * b + 4 * p'^5 * q'^5 * a - 2 * p'^5 * q'^5 * c₀ - 9 * p'^5 * q'^5 * k - 8 * p'^5 * q'^4 * b - 2 * p'^5 * q'^3 * a + 10 * p'^5 * q'^3 * k - p'^5 * q'^2 * b - p'^5 * q' * a + p'^5 * q' * k - p'^5 * b + p'^4 * q'^8 * k - p'^4 * q'^7 * b - p'^4 * q'^6 * a + p'^4 * q'^6 * c₀ + 5 * p'^4 * q'^6 * k + 3 * p'^4 * q'^5 * b + p'^4 * q'^4 * a - p'^4 * q'^4 * c₀ - 11 * p'^4 * q'^4 * k + 2 * p'^4 * q'^2 * a + p'^4 * q' * b - p'^4 * k - p'^3 * q'^7 * k + 4 * p'^3 * q'^5 * k - p'^3 * q'^3 * a - p'^3 * q'^3 * c₀ - 2 * p'^3 * q'^3 * k + p'^3 * q'^2 * b + p'^3 * q' * a + 2 * p'^3 * q' * k + p'^2 * q'^4 * c₀ + p'^2 * q'^3 * b - p'^2 * q'^2 * k + q'^4 * k) * h + (-q'*k) * hB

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

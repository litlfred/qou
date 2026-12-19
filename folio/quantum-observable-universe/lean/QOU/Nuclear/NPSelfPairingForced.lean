import Mathlib.Tactic

/-!
# Self-pairing vs Galois pairing of the generator's jet tower (2026-12-18)

Preregistration: `PREREGISTRATION.md` (same folder). Mathlib-only, ring-first (explicit inverse `qi`,
`q * qi = 1`; no `Field`, no `field_simp`). No measured value.

* `involution_trivial_of_nonneg_norm`: in a linearly ordered commutative ring, an additive involution
  `*` with `0 ≤ a * a*` for every `a` is the identity. So a positive pairing over real scalars is bilinear.
* `bar_norm_neg`, `bar_pairing_indefinite`: the bar involution `q ↦ q⁻¹` fails that test on `a = q − 1`.
* `diag_nonneg`: the bilinear jet diagonal `D(c,c) = Σ c_n² ħ^{2n}` is `≥ 0`.
* `galois_norm_hbar`, `galois_norm_q_sub_one`: the Galois self-weight `D(f, f̄)` of the jet step is `−ħ²`.
* `galois_pairing_q`: `D(q, q̄) = 1 − ħ²` (degree 2); `self_pairing_unit_iff`: `D(q, y)` has unit weight at
  every level iff `y` has the unit tower, i.e. `y = q`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.NPSelfPairingForced

open Finset

section Order
variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Positivity forces a trivial scalar involution.** -/
theorem involution_trivial_of_nonneg_norm (s : R → R)
    (hsub : ∀ a b, s (a - b) = s a - s b) (hinv : ∀ a, s (s a) = a)
    (hpos : ∀ a, 0 ≤ a * s a) (a : R) : s a = a := by
  set b := a - s a with hb
  have hsb : s b = -b := by rw [hb, hsub, hinv]; ring
  have h1 : 0 ≤ b * s b := hpos b
  rw [hsb] at h1
  have h2 : 0 ≤ b * b := mul_self_nonneg b
  have h3 : b * b = 0 := by nlinarith
  have h4 : b = 0 := mul_self_eq_zero.mp h3
  have : a - s a = 0 := h4
  linear_combination -this

/-- The bar norm of the step `q − 1` is `(q − 1)(q⁻¹ − 1) < 0` at any real `q > 0`, `q ≠ 1`. -/
theorem bar_norm_neg {q qi : R} (hq : q * qi = 1) (hpos : 0 < q) (hne : q ≠ 1) :
    (q - 1) * (qi - 1) < 0 := by
  have hqi : 0 < qi := by
    by_contra h; push_neg at h; nlinarith
  have hsq : 0 < (q - 1) ^ 2 := by
    have : q - 1 ≠ 0 := sub_ne_zero.mpr hne
    positivity
  have hid : (q - 1) * (qi - 1) = -((q - 1) ^ 2 * qi) := by linear_combination (q - 1) * hq
  rw [hid]; have := mul_pos hsq hqi; linarith

/-- **A bar-sesquilinear pairing is indefinite**: if a state `v` has norm `hv > 0`, the state
`(q − 1)v` has bar-twisted norm `(q − 1)(q⁻¹ − 1)·hv < 0`. -/
theorem bar_pairing_indefinite {q qi hv : R} (hq : q * qi = 1) (hpos : 0 < q) (hne : q ≠ 1)
    (hv0 : 0 < hv) : (q - 1) * (qi - 1) * hv < 0 :=
  mul_neg_of_neg_of_pos (bar_norm_neg hq hpos hne) hv0

/-- A bilinear pairing never changes sign under scaling: `a·a·hv ≥ 0`. -/
theorem bilinear_scaled_nonneg (a hv : R) (hv0 : 0 ≤ hv) : 0 ≤ a * a * hv :=
  mul_nonneg (mul_self_nonneg a) hv0

end Order

section Jet
variable {R : Type*} [CommRing R]

/-- Truncated jet diagonal `D_N(c, d) = Σ_{n<N} c_n d_n ħ^{2n}`. -/
def diag (N : ℕ) (c d : ℕ → R) (H : R) : R := ∑ n ∈ range N, c n * d n * H ^ (2 * n)

/-- Jet coefficients: `ħ` is `δ₁`; `q` is all ones; `q̄ = 1 − ħ`; `ħ̄ = −qħ = −Σ_{n≥1} ħⁿ`. -/
def cH : ℕ → R := fun n => if n = 1 then 1 else 0
def cQ : ℕ → R := fun _ => 1
def cQbar : ℕ → R := fun n => if n = 0 then 1 else if n = 1 then -1 else 0
def cHbar : ℕ → R := fun n => if n = 0 then 0 else -1
def cQm1 : ℕ → R := fun n => if n = 0 then 0 else 1

/-- `ħ̄ = −qħ` (bar of `ħ = 1 − q⁻¹` is `1 − q`). -/
theorem hbar_bar {q qi : R} (hq : q * qi = 1) : (1 - q) = -(q * (1 - qi)) := by
  linear_combination (-1 : R) * hq

/-- **Galois self-weight of the jet step `ħ`** is `−ħ²`. -/
theorem galois_norm_hbar (H : R) (N : ℕ) (hN : 2 ≤ N) : diag N cH cHbar H = -H ^ 2 := by
  obtain ⟨k, rfl⟩ : ∃ k, N = k + 2 := ⟨N - 2, by omega⟩
  unfold diag
  rw [Finset.sum_eq_single 1]
  · simp [cH, cHbar]
  · intro b _ hb; simp [cH, hb]
  · intro h; simp at h

/-- **Galois self-weight of `q − 1`** (`bar(q − 1) = −ħ`) is `−ħ²`. -/
theorem galois_norm_q_sub_one (H : R) (N : ℕ) (hN : 2 ≤ N) : diag N cQm1 (fun n => -cH n) H = -H ^ 2 := by
  obtain ⟨k, rfl⟩ : ∃ k, N = k + 2 := ⟨N - 2, by omega⟩
  unfold diag
  rw [Finset.sum_eq_single 1]
  · simp [cH, cQm1]
  · intro b _ hb; simp [cH, hb]
  · intro h; simp at h

/-- **The Galois pairing `D(q, q̄) = 1 − ħ²`**, for every truncation `N ≥ 2` (a degree-2 polynomial). -/
theorem galois_pairing_q (H : R) (N : ℕ) (hN : 2 ≤ N) : diag N cQ cQbar H = 1 - H ^ 2 := by
  obtain ⟨k, rfl⟩ : ∃ k, N = k + 2 := ⟨N - 2, by omega⟩
  unfold diag
  rw [Finset.sum_range_succ', Finset.sum_range_succ']
  have : ∑ i ∈ range k, cQ (i + 1 + 1) * cQbar (i + 1 + 1) * H ^ (2 * (i + 1 + 1)) = (0 : R) := by
    apply Finset.sum_eq_zero; intro i _; simp [cQbar]
  rw [this]; simp [cQ, cQbar]; ring

/-- **Unit weight at every level iff the partner is `q`.** -/
theorem self_pairing_unit_iff (d : ℕ → R) : (∀ n, cQ n * d n = 1) ↔ d = cQ := by
  constructor
  · intro h; funext n; simpa [cQ] using h n
  · rintro rfl n; simp [cQ]

end Jet

section JetOrder
variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **The bilinear self-pairing is a sum of squares**: `D_N(c, c) ≥ 0`. -/
theorem diag_nonneg (N : ℕ) (c : ℕ → R) (H : R) : 0 ≤ diag N c c H := by
  unfold diag
  apply Finset.sum_nonneg; intro n _
  have : c n * c n * H ^ (2 * n) = (c n * H ^ n) ^ 2 := by rw [pow_mul']; ring
  rw [this]; positivity

/-- The Galois self-weight of the jet step is strictly negative whenever `ħ ≠ 0`. -/
theorem galois_norm_neg (H : R) (hH : H ≠ 0) (N : ℕ) (hN : 2 ≤ N) : diag N cH cHbar H < 0 := by
  rw [galois_norm_hbar H N hN]
  have : 0 < H ^ 2 := by positivity
  linarith

end JetOrder

end QOU.Nuclear.NPSelfPairingForced

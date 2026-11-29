import Mathlib.Tactic

/-!
# A slot word is a combination of the two slot projectors

Bean `qou-n93b`. Pure algebra; no physical reading.

Let `s` satisfy the Hecke relation `s² = (q − q⁻¹) s + 1` in an algebra over a field, with
`q + q⁻¹ ≠ 0`. Put `P₊ = (s + q⁻¹)/(q + q⁻¹)` and `P₋ = (q − s)/(q + q⁻¹)`.

* `proj_sum`, `proj_plus_idem`, `proj_minus_idem`, `proj_orth`: `P₊ + P₋ = 1`, both are
  idempotent and `P₊ P₋ = 0`.
* `slot_decomp`: `a s + b·1 = (a q + b) P₊ + (b − a q⁻¹) P₋`.
* `trace_slot_decomp`: for any linear functional `τ`,
  `τ(a s + b) = (a q + b) τ(P₊) + (b − a q⁻¹) τ(P₋)`.

So the per-generator value `V̂_i = τ(W_i)` of a slot word `W_i = a_i σ_i + b_i` is the expectation
of the local operator `λ₊ P₊ + λ₋ P₋` at slot `i`, whose coefficients are the two eigenvalues of
`W_i`. Each slot carries one such two-term operator, and the coefficients are fixed by the word,
not fitted.
-/

namespace QOU.Brings.LocalSlot

variable {K A : Type*} [Field K] [Ring A] [Algebra K A]

/-- The symmetric slot projector. -/
noncomputable def Pp (q : K) (s : A) : A := (q + q⁻¹)⁻¹ • (s + q⁻¹ • (1 : A))

/-- The antisymmetric slot projector. -/
noncomputable def Pm (q : K) (s : A) : A := (q + q⁻¹)⁻¹ • (q • (1 : A) - s)

variable (q : K) (s : A)

theorem proj_sum (hd : q + q⁻¹ ≠ 0) : Pp q s + Pm q s = 1 := by
  unfold Pp Pm
  rw [← smul_add, show s + q⁻¹ • (1 : A) + (q • (1 : A) - s) = (q + q⁻¹) • (1 : A) by
    rw [add_smul]; abel, smul_smul, inv_mul_cancel₀ hd, one_smul]

/-- `s` itself in the two projectors. -/
theorem s_decomp (hd : q + q⁻¹ ≠ 0) :
    s = q • Pp q s + (-q⁻¹) • Pm q s := by
  unfold Pp Pm
  have hq : q ≠ 0 := by rintro rfl; simp at hd
  have e : q • ((q + q⁻¹)⁻¹ • (s + q⁻¹ • (1 : A))) + (-q⁻¹) • ((q + q⁻¹)⁻¹ • (q • (1 : A) - s))
      = ((q + q⁻¹)⁻¹ * (q + q⁻¹)) • s + ((q + q⁻¹)⁻¹ * (q * q⁻¹ - q⁻¹ * q)) • (1 : A) := by
    module
  rw [e, inv_mul_cancel₀ hd, one_smul, mul_comm q q⁻¹, sub_self, mul_zero, zero_smul, add_zero]

/-- **The slot word in the projectors.** -/
theorem slot_decomp (hd : q + q⁻¹ ≠ 0) (a b : K) :
    a • s + b • (1 : A) = (a * q + b) • Pp q s + (b - a * q⁻¹) • Pm q s := by
  have hs := s_decomp q s hd
  have h1 := proj_sum q s hd
  conv_lhs => rw [hs, ← h1]
  module

/-- **The trace of a slot word is the expectation of its local projector operator.** -/
theorem trace_slot_decomp (hd : q + q⁻¹ ≠ 0) (τ : A →ₗ[K] K) (a b : K) :
    τ (a • s + b • (1 : A)) = (a * q + b) * τ (Pp q s) + (b - a * q⁻¹) * τ (Pm q s) := by
  rw [slot_decomp q s hd a b, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]

theorem proj_orth (hd : q + q⁻¹ ≠ 0) (hrel : s * s = (q - q⁻¹) • s + 1) :
    Pp q s * Pm q s = 0 := by
  have hq : q ≠ 0 := by rintro rfl; simp at hd
  unfold Pp Pm
  rw [smul_mul_smul_comm]
  have e : (s + q⁻¹ • (1 : A)) * (q • (1 : A) - s) = 0 := by
    have : (s + q⁻¹ • (1 : A)) * (q • (1 : A) - s) =
        q • s - s * s + (q⁻¹ * q) • (1 : A) - q⁻¹ • s := by
      simp only [add_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
      module
    rw [this, hrel, inv_mul_cancel₀ hq]
    module
  rw [e, smul_zero]

theorem proj_plus_idem (hd : q + q⁻¹ ≠ 0) (hrel : s * s = (q - q⁻¹) • s + 1) :
    Pp q s * Pp q s = Pp q s := by
  have h1 := proj_sum q s hd
  have h2 := proj_orth q s hd hrel
  calc Pp q s * Pp q s = Pp q s * (Pp q s + Pm q s) := by rw [mul_add, h2, add_zero]
    _ = Pp q s := by rw [h1, mul_one]

theorem proj_minus_idem (hd : q + q⁻¹ ≠ 0) (hrel : s * s = (q - q⁻¹) • s + 1) :
    Pm q s * Pm q s = Pm q s := by
  have h1 := proj_sum q s hd
  have hc : Pm q s * Pp q s = 0 := by
    have e : Pm q s = 1 - Pp q s := by rw [← h1]; abel
    have hpp := proj_plus_idem q s hd hrel
    rw [e, sub_mul, one_mul, hpp, sub_self]
  calc Pm q s * Pm q s = Pm q s * (Pp q s + Pm q s) := by rw [mul_add, hc, zero_add]
    _ = Pm q s := by rw [h1, mul_one]

end QOU.Brings.LocalSlot


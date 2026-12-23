import CompactQuantumMetrics.OqSU2Coassoc
import CompactQuantumMetrics.OqSU2Star
import CompactQuantumMetrics.OqSU2PBW

/-!
# The Haar weights of `O_q(SU(2))` at spin one half

Let `h` be a functional on `O_q(SU(2))` over a commutative ring that is invariant on the left,
`(h ⊗ id) Δ x = h(x) 1`. Then

* `(1 + q ^ 2) h(β γ) = -q h(1)` (`leftInvariant_beta_gamma`), and
* `(1 + q ^ 2) h(γ* γ) = h(1)` and `h(α* α) + h(γ* γ) = h(1)` (`leftInvariant_weights`), which are
  the Gibbs weights at the inverse parameter (`haar_weights`).

No condition on `q` or on the ring is needed: only the coproduct of `β γ` and the linear
independence of `1`, `β α`, `β γ` and `δ γ` are used. The functional need not exist; at a root of
unity the relations restrict it.

-- Ref: [woronowicz1987]
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqSU2

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- The coefficient of `β γ` in a product. -/
noncomputable def coeffBG : OqSU2 R q →ₗ[R] R :=
  zeroWeightFunctional q fun n => if n = 1 then 1 else 0

theorem coeffBG_values : coeffBG q (1 : OqSU2 R q) = 0 ∧ coeffBG q (β q * γ q) = 1 ∧
    coeffBG q (β q * α q) = 0 ∧ coeffBG q (δ q * γ q) = 0 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [coeffBG, zeroWeightFunctional_one]; rfl
  · rw [coeffBG, zeroWeightFunctional_beta_gamma]; rfl
  · simp [coeffBG, zeroWeightFunctional_apply, monoRep, mA_e_nonneg]
  · simp [coeffBG, zeroWeightFunctional_apply, monoRep, mD_e_nonpos]

/-- **The value of an invariant functional on `β γ`.** -/
theorem leftInvariant_beta_gamma (h : OqSU2 R q →ₗ[R] R)
    (hinv : ∀ x, leftConv q h x = h x • 1) :
    (1 + (q : R) ^ 2) * h (β q * γ q) = -(q : R) * h 1 := by
  have h1 := congrArg (coeffBG q) (hinv (β q * γ q))
  obtain ⟨c1, c2, c3, c4⟩ := coeffBG_values q
  have hAD : h (α q * δ q) - (q : R) * h (β q * γ q) = h 1 := by
    have := congr_arg h (rel_det_left (R := R) q)
    simpa [map_sub, map_smul, smul_eq_mul] using this
  have hDA : coeffBG q (δ q * α q) = ((q⁻¹ : Rˣ) : R) := by
    have := congr_arg (coeffBG q) (rel_det_right (R := R) q)
    rw [map_sub, map_smul, c1, c2, smul_eq_mul, mul_one] at this
    linear_combination this
  rw [leftConv_apply, map_mul, coprod_beta, coprod_gamma] at h1
  simp only [add_mul, mul_add, Algebra.TensorProduct.tmul_mul_tmul, map_add, convL_tmul, map_smul,
    c1, c2, c3, c4, hDA, smul_eq_mul, mul_zero, mul_one, add_zero, zero_add] at h1
  have hqi : (((q⁻¹ : Rˣ) : R)) * (q : R) = 1 := Units.inv_mul q
  linear_combination (q : R) * h1 - (q : R) * hAD - h (β q * γ q) * hqi

/-- **The Haar weights at spin one half.** For an invariant functional `h` the weights of the first
column `(α, γ)` of the fundamental matrix are fixed by `h(1)`. -/
theorem leftInvariant_weights (h : OqSU2 R q →ₗ[R] R)
    (hinv : ∀ x, leftConv q h x = h x • 1) :
    (1 + (q : R) ^ 2) * h (compactStar q (γ q) * γ q) = h 1 ∧
      h (compactStar q (α q) * α q) + h (compactStar q (γ q) * γ q) = h 1 := by
  have hbg := leftInvariant_beta_gamma q h hinv
  have hqi : (((q⁻¹ : Rˣ) : R)) * (q : R) = 1 := Units.inv_mul q
  have hDA : h (δ q * α q) - (((q⁻¹ : Rˣ) : R)) * h (β q * γ q) = h 1 := by
    have := congr_arg h (rel_det_right (R := R) q)
    simpa [map_sub, map_smul, smul_eq_mul] using this
  rw [compactStar_gamma, compactStar_alpha, smul_mul_assoc, map_smul, smul_eq_mul]
  constructor
  · linear_combination (-(((q⁻¹ : Rˣ) : R))) * hbg + h 1 * hqi
  · linear_combination hDA

/-- **The Haar weights are the Gibbs weights at the inverse parameter.** If `h(1) = 1` and
`si` is an inverse of `q⁻¹ + q`, then `h(γ* γ) = q⁻¹ si` and `h(α* α) = q si`. With `Q = q⁻¹` these
are the weights `Q / (Q + Q⁻¹)` and `Q⁻¹ / (Q + Q⁻¹)` of the state `tr(K ·)/[2]`, `K = diag(Q, Q⁻¹)`,
on the doublet. -/
theorem haar_weights (h : OqSU2 R q →ₗ[R] R) (hinv : ∀ x, leftConv q h x = h x • 1)
    (h1 : h 1 = 1) (si : R) (hsi : (((q⁻¹ : Rˣ) : R) + q) * si = 1) :
    h (compactStar q (γ q) * γ q) = ((q⁻¹ : Rˣ) : R) * si ∧
      h (compactStar q (α q) * α q) = (q : R) * si := by
  obtain ⟨hb, hab⟩ := leftInvariant_weights q h hinv
  rw [h1] at hb hab
  have hqi : (((q⁻¹ : Rˣ) : R)) * (q : R) = 1 := Units.inv_mul q
  have e : h (compactStar q (γ q) * γ q) = ((q⁻¹ : Rˣ) : R) * si := by
    linear_combination ((q⁻¹ : Rˣ) : R) * si * hb - h (compactStar q (γ q) * γ q) * hsi -
      h (compactStar q (γ q) * γ q) * (q : R) * si * hqi
  exact ⟨e, by linear_combination hab - e - hsi⟩

end QOU.AlgebraicSubstrate.OqSU2

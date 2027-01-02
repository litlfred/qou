import Mathlib.Tactic
import QOU.Core.WeakSpectralCompleteness
import QOU.StandardModel.ElectroweakConditionalDischarge

/-!
# `QOU.StandardModel.ElectroweakCarrierBarParts` — bar-odd and bar-even parts of a carrier word

For a Hecke generator `σ` (`σ² = hσ + 1`, `h = q − q⁻¹`) the inverse is `σ⁻¹ = σ − h`, and the
carrier word `σ^{2k}` splits into a bar-even and a bar-odd part:

* `σ^{2k} + σ^{−2k} = q^{2k} + q^{−2k}` (a scalar);
* `[2]_q (σ^{2k} − σ^{−2k}) = (q^{2k} − q^{−2k}) (2σ − h)`, and `(2σ − h)² = [2]_q²`.

So `ε = (2σ − h)/[2]_q` is the sign involution of the two eigenspaces (`ε² = 1`) and the bar-odd
part of the carrier word is `h · [2k]_q · ε`. This is a braid origin of the quantum integer
`[2k]_q` in the electroweak tree term that needs no choice of trace. Everything is stated over a
commutative ring, division-free (ring-first).
-/

set_option autoImplicit false

namespace QOU.StandardModel.ElectroweakCarrierBarParts

open QOU.Conjectures (HeckeScalars IsHeckeGen heckeCoeff heckeCoeff_closed pow_eq_heckeCoeff)

variable {R : Type*} [CommRing R]

/-- The Hecke data with `q` and `q⁻¹` exchanged: the scalars of the inverse generator. -/
def swapScalars (h : HeckeScalars R) : HeckeScalars R where
  q := h.qi
  qi := h.q
  d := h.d
  q_mul_qi := by rw [mul_comm]; exact h.q_mul_qi
  d_mul_two := by rw [add_comm]; exact h.d_mul_two

/-- `σ⁻¹ = σ − h` is a Hecke generator for the exchanged scalars: `t² = −h t + 1`. -/
theorem inv_isHeckeGen (h : HeckeScalars R) {s : R} (hs : IsHeckeGen h s) :
    IsHeckeGen (swapScalars h) (s - (h.q - h.qi)) := by
  unfold IsHeckeGen at hs ⊢
  simp only [Algebra.algebraMap_self_apply, swapScalars] at hs ⊢
  linear_combination hs

/-- `σ (σ − h) = 1`: the inverse generator. -/
theorem mul_inv_gen (h : HeckeScalars R) {s : R} (hs : IsHeckeGen h s) :
    s * (s - (h.q - h.qi)) = 1 := by
  unfold IsHeckeGen at hs
  simp only [Algebra.algebraMap_self_apply] at hs
  linear_combination hs

/-- The sign involution squares to `[2]_q²`: `(2σ − h)² = (q + q⁻¹)²`. -/
theorem sign_sq (h : HeckeScalars R) {s : R} (hs : IsHeckeGen h s) :
    (2 * s - (h.q - h.qi)) ^ 2 = (h.q + h.qi) ^ 2 := by
  unfold IsHeckeGen at hs
  simp only [Algebra.algebraMap_self_apply] at hs
  linear_combination 4 * hs - 4 * h.q_mul_qi

/-- **Bar parts of the carrier word `σ^{2k}`** (division-free):
bar-odd `[2]_q (σ^{2k} − σ^{−2k}) = (q^{2k} − q^{−2k})(2σ − h)` and
bar-even `[2]_q (σ^{2k} + σ^{−2k}) = [2]_q (q^{2k} + q^{−2k})`. -/
theorem carrier_bar_parts (h : HeckeScalars R) {s : R} (hs : IsHeckeGen h s) (k : ℕ) :
    (h.q + h.qi) * (s ^ (2 * k) - (s - (h.q - h.qi)) ^ (2 * k)) =
        (h.q ^ (2 * k) - h.qi ^ (2 * k)) * (2 * s - (h.q - h.qi)) ∧
      (h.q + h.qi) * (s ^ (2 * k) + (s - (h.q - h.qi)) ^ (2 * k)) =
        (h.q + h.qi) * (h.q ^ (2 * k) + h.qi ^ (2 * k)) := by
  have P1 := pow_eq_heckeCoeff h hs (2 * k)
  have P2 := pow_eq_heckeCoeff (swapScalars h) (inv_isHeckeGen h hs) (2 * k)
  simp only [smul_eq_mul, mul_one] at P1 P2
  obtain ⟨e1, e2⟩ := heckeCoeff_closed h (2 * k)
  obtain ⟨e3, e4⟩ := heckeCoeff_closed (swapScalars h) (2 * k)
  have sq : (swapScalars h).q = h.qi := rfl
  have sqi : (swapScalars h).qi = h.q := rfl
  rw [sq, sqi] at e3 e4
  have n1 : (-h.qi) ^ (2 * k) = h.qi ^ (2 * k) := by rw [pow_mul, pow_mul, neg_sq]
  have n2 : (-h.q) ^ (2 * k) = h.q ^ (2 * k) := by rw [pow_mul, pow_mul, neg_sq]
  rw [n1] at e1 e2
  rw [n2] at e3 e4
  constructor
  · rw [P1, P2]
    linear_combination s * e1 + e2 - (s - (h.q - h.qi)) * e3 - e4
  · rw [P1, P2]
    linear_combination s * e1 + e2 + (s - (h.q - h.qi)) * e3 + e4

/-- The three electroweak carrier words `σ₁⁴, σ₃⁶, σ₅⁸`: the product of their bar-odd parts is
`(q⁴ − q⁻⁴)(q⁶ − q⁻⁶)(q⁸ − q⁻⁸)` times the product of the three sign involutions, up to `[2]_q³`. -/
theorem carrier_triple_bar_odd (h : HeckeScalars R) {s₁ s₃ s₅ : R}
    (h₁ : IsHeckeGen h s₁) (h₃ : IsHeckeGen h s₃) (h₅ : IsHeckeGen h s₅) :
    (h.q + h.qi) ^ 3 *
        ((s₁ ^ 4 - (s₁ - (h.q - h.qi)) ^ 4) * (s₃ ^ 6 - (s₃ - (h.q - h.qi)) ^ 6) *
          (s₅ ^ 8 - (s₅ - (h.q - h.qi)) ^ 8)) =
      (h.q ^ 4 - h.qi ^ 4) * (h.q ^ 6 - h.qi ^ 6) * (h.q ^ 8 - h.qi ^ 8) *
        ((2 * s₁ - (h.q - h.qi)) * (2 * s₃ - (h.q - h.qi)) * (2 * s₅ - (h.q - h.qi))) := by
  have c1 : (h.q + h.qi) * (s₁ ^ 4 - (s₁ - (h.q - h.qi)) ^ 4) =
      (h.q ^ 4 - h.qi ^ 4) * (2 * s₁ - (h.q - h.qi)) := by
    simpa using (carrier_bar_parts h h₁ 2).1
  have c3 : (h.q + h.qi) * (s₃ ^ 6 - (s₃ - (h.q - h.qi)) ^ 6) =
      (h.q ^ 6 - h.qi ^ 6) * (2 * s₃ - (h.q - h.qi)) := by
    simpa using (carrier_bar_parts h h₃ 3).1
  have c5 : (h.q + h.qi) * (s₅ ^ 8 - (s₅ - (h.q - h.qi)) ^ 8) =
      (h.q ^ 8 - h.qi ^ 8) * (2 * s₅ - (h.q - h.qi)) := by
    simpa using (carrier_bar_parts h h₅ 4).1
  generalize s₁ ^ 4 - (s₁ - (h.q - h.qi)) ^ 4 = D1 at c1 ⊢
  generalize s₃ ^ 6 - (s₃ - (h.q - h.qi)) ^ 6 = D3 at c3 ⊢
  generalize s₅ ^ 8 - (s₅ - (h.q - h.qi)) ^ 8 = D5 at c5 ⊢
  generalize h.q ^ 4 - h.qi ^ 4 = b at c1 ⊢
  generalize h.q ^ 6 - h.qi ^ 6 = c at c3 ⊢
  generalize h.q ^ 8 - h.qi ^ 8 = d at c5 ⊢
  generalize 2 * s₁ - (h.q - h.qi) = y at c1 ⊢
  generalize 2 * s₃ - (h.q - h.qi) = z at c3 ⊢
  generalize 2 * s₅ - (h.q - h.qi) = w at c5 ⊢
  generalize h.q + h.qi = t at c1 c3 c5 ⊢
  linear_combination c1 * (t * D3) * (t * D5) + c3 * (b * y) * (t * D5) + c5 * (b * y) * (c * z)

/-! ## Ribbon-twist reading of the tree

On two strands the full twist is `Δ₂² = σ²`, acting by `θ = q²` on the symmetric channel and
`q⁻²` on the alternating one, so the carrier word `σ^{2k}` is `k` full twists. Two consequences:

* the prefactor `q[2]_q = 1 + q² = 1 + θ` is the eigenvalue of the unnormalised `q`-symmetriser
  `1 + qσ` on the symmetric channel (`qSymmetriser_on_sym`);
* the dressed tree `q([2]/2)[4][6][8]` is `(q/2)·[2][4][6][8]`, the four carriers `σ²,σ⁴,σ⁶,σ⁸`
  (the first closes to the Hopf link); with an even number of carriers the product of the
  twist differences is the same on both channels (`four_carrier_channel_independent`). -/

/-- The `q`-symmetriser `1 + qσ` acts on the symmetric idempotent's image by `q[2]_q = 1 + q²`. -/
theorem qSymmetriser_on_sym (h : HeckeScalars R) {s : R} (hs : IsHeckeGen h s) :
    (1 + h.q * s) * (s + h.qi) = h.q * (h.q + h.qi) * (s + h.qi) := by
  unfold IsHeckeGen at hs
  simp only [Algebra.algebraMap_self_apply] at hs
  linear_combination h.q * hs - (s + h.qi + h.q) * h.q_mul_qi

/-- With four carriers the product of the twist differences `λ^{2k} − λ^{-2k}` is the same at
the symmetric eigenvalue `λ = q` and the alternating eigenvalue `λ = −q⁻¹`. -/
theorem four_carrier_channel_independent (q qi : R) :
    (q ^ 2 - qi ^ 2) * (q ^ 4 - qi ^ 4) * (q ^ 6 - qi ^ 6) * (q ^ 8 - qi ^ 8) =
      ((-qi) ^ 2 - (-q) ^ 2) * ((-qi) ^ 4 - (-q) ^ 4) * ((-qi) ^ 6 - (-q) ^ 6) *
        ((-qi) ^ 8 - (-q) ^ 8) := by
  ring

/-- Four carriers `σ²,σ⁴,σ⁶,σ⁸`: product of the bar-odd parts. -/
theorem carrier_quad_bar_odd (h : HeckeScalars R) {s₀ s₁ s₃ s₅ : R}
    (h₀ : IsHeckeGen h s₀) (h₁ : IsHeckeGen h s₁) (h₃ : IsHeckeGen h s₃) (h₅ : IsHeckeGen h s₅) :
    (h.q + h.qi) ^ 4 *
        ((s₀ ^ 2 - (s₀ - (h.q - h.qi)) ^ 2) * (s₁ ^ 4 - (s₁ - (h.q - h.qi)) ^ 4) *
          (s₃ ^ 6 - (s₃ - (h.q - h.qi)) ^ 6) * (s₅ ^ 8 - (s₅ - (h.q - h.qi)) ^ 8)) =
      (h.q ^ 2 - h.qi ^ 2) * (h.q ^ 4 - h.qi ^ 4) * (h.q ^ 6 - h.qi ^ 6) * (h.q ^ 8 - h.qi ^ 8) *
        ((2 * s₀ - (h.q - h.qi)) * (2 * s₁ - (h.q - h.qi)) * (2 * s₃ - (h.q - h.qi)) *
          (2 * s₅ - (h.q - h.qi))) := by
  have c0 : (h.q + h.qi) * (s₀ ^ 2 - (s₀ - (h.q - h.qi)) ^ 2) =
      (h.q ^ 2 - h.qi ^ 2) * (2 * s₀ - (h.q - h.qi)) := by
    simpa using (carrier_bar_parts h h₀ 1).1
  have c1 : (h.q + h.qi) * (s₁ ^ 4 - (s₁ - (h.q - h.qi)) ^ 4) =
      (h.q ^ 4 - h.qi ^ 4) * (2 * s₁ - (h.q - h.qi)) := by
    simpa using (carrier_bar_parts h h₁ 2).1
  have c3 : (h.q + h.qi) * (s₃ ^ 6 - (s₃ - (h.q - h.qi)) ^ 6) =
      (h.q ^ 6 - h.qi ^ 6) * (2 * s₃ - (h.q - h.qi)) := by
    simpa using (carrier_bar_parts h h₃ 3).1
  have c5 : (h.q + h.qi) * (s₅ ^ 8 - (s₅ - (h.q - h.qi)) ^ 8) =
      (h.q ^ 8 - h.qi ^ 8) * (2 * s₅ - (h.q - h.qi)) := by
    simpa using (carrier_bar_parts h h₅ 4).1
  generalize s₀ ^ 2 - (s₀ - (h.q - h.qi)) ^ 2 = D0 at c0 ⊢
  generalize s₁ ^ 4 - (s₁ - (h.q - h.qi)) ^ 4 = D1 at c1 ⊢
  generalize s₃ ^ 6 - (s₃ - (h.q - h.qi)) ^ 6 = D3 at c3 ⊢
  generalize s₅ ^ 8 - (s₅ - (h.q - h.qi)) ^ 8 = D5 at c5 ⊢
  generalize h.q ^ 2 - h.qi ^ 2 = a at c0 ⊢
  generalize h.q ^ 4 - h.qi ^ 4 = b at c1 ⊢
  generalize h.q ^ 6 - h.qi ^ 6 = c at c3 ⊢
  generalize h.q ^ 8 - h.qi ^ 8 = d at c5 ⊢
  generalize 2 * s₀ - (h.q - h.qi) = x at c0 ⊢
  generalize 2 * s₁ - (h.q - h.qi) = y at c1 ⊢
  generalize 2 * s₃ - (h.q - h.qi) = z at c3 ⊢
  generalize 2 * s₅ - (h.q - h.qi) = w at c5 ⊢
  generalize h.q + h.qi = t at c0 c1 c3 c5 ⊢
  linear_combination c0 * (t * D1) * (t * D3) * (t * D5) + c1 * (a * x) * (t * D3) * (t * D5) +
    c3 * (a * x) * (b * y) * (t * D5) + c5 * (a * x) * (b * y) * (c * z)

/-- **No twist gives the `1/2`.** Every braid and twist quantity of the tree (`σ`, `σ⁻¹`, the full
twist `q^{2κ}`, `[2k]_q`) lives in a ring with the specialisation `q ↦ 1` to `ℤ` (for example
`ℤ[q, q⁻¹]` or the Hecke algebra over it, via the augmentation). In any such ring `2` is not a
unit, so the factor `1/2` of the tree prefactor `q/2` cannot be a braid or twist quantity. -/
theorem two_not_isUnit_of_hom_int {A : Type*} [CommRing A] (f : A →+* ℤ) :
    ¬ IsUnit (2 : A) := by
  intro h
  have h2 := h.map f
  rw [map_ofNat] at h2
  exact absurd (Int.isUnit_iff.mp h2) (by norm_num)

/-! ## The `2` of the prefactor is the number of vacuum channels

`ew_carrier_product_clebsch_gordan` (proved) decomposes `V₁ ⊗ V₃ ⊗ V₅ ⊗ V₇` with vacuum term
`2 [1]_q`: the trivial object occurs twice, `dim Hom(𝟙, V₁ ⊗ V₃ ⊗ V₅ ⊗ V₇) = 2`. Hence the tree
`q ([2]/2) [4][6][8] = q · qdim X / dim Hom(𝟙, X)` for `X = V₁ ⊗ V₃ ⊗ V₅ ⊗ V₇`, the inverse of the
Plancherel weight of the vacuum channel times the half twist `q`. Without the Hopf carrier `V₁`
there is no vacuum channel at all (`three_carrier_no_vacuum`). -/

open QOU.StandardModel.ElectroweakConditionalDischarge (chebB qBalU)

/-- `V₃ ⊗ V₅ ⊗ V₇ ≅ 2V₁ ⊕ 3V₃ ⊕ 4V₅ ⊕ 4V₇ ⊕ 4V₉ ⊕ 3V₁₁ ⊕ 2V₁₃ ⊕ V₁₅`: every summand has odd
highest weight, so the trivial object `V₀` (`[1]_q`) does not occur. -/
theorem three_carrier_no_vacuum (q : Rˣ) :
    qBalU q 4 * qBalU q 6 * qBalU q 8 =
      qBalU q 16 + 2 * qBalU q 14 + 3 * qBalU q 12 + 4 * qBalU q 10 +
      4 * qBalU q 8 + 4 * qBalU q 6 + 3 * qBalU q 4 + 2 * qBalU q 2 := by
  set x : R := (q : R) + (↑q⁻¹ : R)
  have u0 : chebB x 0 = 0 := rfl
  have u1 : chebB x 1 = 1 := rfl
  have u2 : chebB x 2 = x := by rw [chebB, u1, u0]; ring
  have u3 : chebB x 3 = x ^ 2 - 1 := by rw [chebB, u2, u1]; ring
  have u4 : chebB x 4 = x ^ 3 - 2 * x := by rw [chebB, u3, u2]; ring
  have u5 : chebB x 5 = x ^ 4 - 3 * x ^ 2 + 1 := by rw [chebB, u4, u3]; ring
  have u6 : chebB x 6 = x ^ 5 - 4 * x ^ 3 + 3 * x := by rw [chebB, u5, u4]; ring
  have u7 : chebB x 7 = x ^ 6 - 5 * x ^ 4 + 6 * x ^ 2 - 1 := by rw [chebB, u6, u5]; ring
  have u8 : chebB x 8 = x ^ 7 - 6 * x ^ 5 + 10 * x ^ 3 - 4 * x := by rw [chebB, u7, u6]; ring
  have u9 : chebB x 9 = x ^ 8 - 7 * x ^ 6 + 15 * x ^ 4 - 10 * x ^ 2 + 1 := by
    rw [chebB, u8, u7]; ring
  have u10 : chebB x 10 = x ^ 9 - 8 * x ^ 7 + 21 * x ^ 5 - 20 * x ^ 3 + 5 * x := by
    rw [chebB, u9, u8]; ring
  have u11 : chebB x 11 = x ^ 10 - 9 * x ^ 8 + 28 * x ^ 6 - 35 * x ^ 4 + 15 * x ^ 2 - 1 := by
    rw [chebB, u10, u9]; ring
  have u12 : chebB x 12 = x ^ 11 - 10 * x ^ 9 + 36 * x ^ 7 - 56 * x ^ 5 + 35 * x ^ 3 - 6 * x := by
    rw [chebB, u11, u10]; ring
  have u13 : chebB x 13 =
      x ^ 12 - 11 * x ^ 10 + 45 * x ^ 8 - 84 * x ^ 6 + 70 * x ^ 4 - 21 * x ^ 2 + 1 := by
    rw [chebB, u12, u11]; ring
  have u14 : chebB x 14 =
      x ^ 13 - 12 * x ^ 11 + 55 * x ^ 9 - 120 * x ^ 7 + 126 * x ^ 5 - 56 * x ^ 3 + 7 * x := by
    rw [chebB, u13, u12]; ring
  have u15 : chebB x 15 =
      x ^ 14 - 13 * x ^ 12 + 66 * x ^ 10 - 165 * x ^ 8 + 210 * x ^ 6 - 126 * x ^ 4 +
        28 * x ^ 2 - 1 := by
    rw [chebB, u14, u13]; ring
  have u16 : chebB x 16 =
      x ^ 15 - 14 * x ^ 13 + 78 * x ^ 11 - 220 * x ^ 9 + 330 * x ^ 7 - 252 * x ^ 5 +
        84 * x ^ 3 - 8 * x := by
    rw [chebB, u15, u14]; ring
  change chebB x 4 * chebB x 6 * chebB x 8 =
    chebB x 16 + 2 * chebB x 14 + 3 * chebB x 12 + 4 * chebB x 10 +
    4 * chebB x 8 + 4 * chebB x 6 + 3 * chebB x 4 + 2 * chebB x 2
  rw [u2, u4, u6, u8, u10, u12, u14, u16]
  ring

/-- The tree times the vacuum multiplicity `2` is `q · qdim(V₁ ⊗ V₃ ⊗ V₅ ⊗ V₇)`, and that
quantum dimension is the proved nine-channel sum whose vacuum term is `2 [1]_q`. -/
theorem tree_times_vacuum_multiplicity (q : Rˣ) (T : R)
    (hT : 2 * T = (q : R) * (qBalU q 2 * qBalU q 4 * qBalU q 6 * qBalU q 8)) :
    2 * T = (q : R) * (qBalU q 17 + 3 * qBalU q 15 + 5 * qBalU q 13 + 7 * qBalU q 11 +
      8 * qBalU q 9 + 8 * qBalU q 7 + 7 * qBalU q 5 + 5 * qBalU q 3 + 2 * qBalU q 1) := by
  rw [hT, QOU.StandardModel.ElectroweakConditionalDischarge.ew_carrier_product_clebsch_gordan]

/-! ## The closure as a Dyson equation on the vacuum weight

With the proved single-period ratio `8 H = [2]_q · Z` (`habiroNormP_div_ewBringZeroModeP`), the
fixed point `1 = α (T + Z − α H (1 − c α))` is the statement that the coupling `α` is the bare
coupling `1/T` (the half-twisted vacuum weight `q⁻¹ μ_X(V₀)`) dressed by one self-energy that is
a single multiple of the zero mode `Z`: `8 (1 − α T) = α Z (8 − α [2]_q (1 − c α))`. -/

/-- Cleared Dyson form of the electroweak fixed point (division-free). -/
theorem fixedPoint_dyson_vacuum (T Z H x c α : R) (hH : x * Z = 8 * H)
    (hfp : 1 = α * (T + Z - α * H * (1 - c * α))) :
    8 * (1 - α * T) = α * Z * (8 - α * x * (1 - c * α)) := by
  linear_combination 8 * hfp + α ^ 2 * (1 - c * α) * hH

/-- **The dressed coupling is not a braid quantity.** If the coupling `α`, the tree `T`, the loop
value `x = [2]_q` and `c` all lie in a subring `S` (for example the ring generated by `q^{±1}` and
the inverses of the quantum integers, where every braid and twist value lies), and the Dyson
denominator `α (8 − α x (1 − c α))` has an inverse `u` in `S`, then the zero mode `Z` lies in `S`.
Contrapositive: since the zero mode `1/p` carries the Bring period, a coupling solving the fixed
point leaves the braid ring. Division-free, over a commutative ring. -/
theorem zeroMode_mem_of_coupling_mem {K : Type*} [CommRing K] (S : Subring K)
    (T Z H x c α u : K) (hH : x * Z = 8 * H)
    (hfp : 1 = α * (T + Z - α * H * (1 - c * α)))
    (hu : α * (8 - α * x * (1 - c * α)) * u = 1) (huS : u ∈ S)
    (hT : T ∈ S) (hx : x ∈ S) (hc : c ∈ S) (hα : α ∈ S) : Z ∈ S := by
  have hd := fixedPoint_dyson_vacuum T Z H x c α hH hfp
  have hZ : Z = 8 * (1 - α * T) * u := by
    linear_combination (-u) * hd - Z * hu
  rw [hZ]
  have h8 : (8 : K) ∈ S := by
    have : ((8 : ℕ) : K) ∈ S := natCast_mem S 8
    simpa using this
  exact S.mul_mem (S.mul_mem h8 (S.sub_mem S.one_mem (S.mul_mem hα hT))) huS

/-! ## Ribbon count of the zero-mode numerator

Seifert's algorithm builds the surface of a closed braid from ribbons: one disc per strand and one
twisted band per crossing, so its Euler characteristic is `strands − crossings`. -/

/-- Euler characteristic of the ribbon (Seifert) surface of a closed braid. -/
def ribbonEuler (strands crossings : ℤ) : ℤ := strands - crossings

/-- The carriers `σ⁴, σ⁶, σ⁸` (2 strands each) have `18` bands and `6` discs: bands − discs `= 12`,
which is `2 G_EW` and twice `|χ(Σ₄)|`. The Hopf carrier `σ²` adds nothing. -/
theorem carrier_ribbon_count :
    -(ribbonEuler 2 4 + ribbonEuler 2 6 + ribbonEuler 2 8) = 12 ∧
      -(ribbonEuler 2 4 + ribbonEuler 2 6 + ribbonEuler 2 8) =
        2 * (QOU.StandardModel.ewSeifertGenusSum : ℤ) ∧
      -(ribbonEuler 2 4 + ribbonEuler 2 6 + ribbonEuler 2 8) =
        2 * -QOU.Archimedean.bringTilingEuler ∧
      ribbonEuler 2 2 = 0 := by
  refine ⟨by decide, ?_, ?_, by decide⟩
  · rw [QOU.StandardModel.ewSeifertGenusSum_eq_six]; decide
  · rw [QOU.Archimedean.bringTilingEuler_eq]; decide

end QOU.StandardModel.ElectroweakCarrierBarParts

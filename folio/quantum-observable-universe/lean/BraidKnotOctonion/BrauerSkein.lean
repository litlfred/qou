import BraidKnotOctonion.BrauerTwoStrandSpectral
import BraidKnotOctonion.BMWReduction

/-!
# The skein relation for the braid generator of a Brauer pair

Let `P, K` be a Brauer pair with projections `e_S, e_A, e₀`, and let `q q' = 1`, `r r' = 1`,
`z = q - q'`, `z δ = z + r' - r`. The element

  `T = q e_S - q' e_A + r e₀`

satisfies the relations of one strand pair of the BMW algebra with tangle generator `E = δ e₀`:
`T² = 1 + z T - z r E`, `T E = E T = r E`, `E² = δ E`.

If `K = 1 - P` (so `ε = -1`, `N = 2`, the case of `sp(2)`), then `e_A = 0` and
`T = q + (r - q) e₀`.
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.BrauerSpectral

variable {k R : Type*} [CommRing k] [Ring R] [Algebra k R]
variable {P K : R} {ε nN i2 iN q q' r r' z δ : k}

/-- The braid generator `q e_S - q' e_A + r e₀`. -/
def braidGen (P K : R) (ε i2 iN q q' r : k) : R :=
  q • eS P K ε i2 iN - q' • eA P K ε i2 iN + r • e0 K iN

theorem braidGen_mul_e0 (h : BrauerPair P K ε nN i2 iN) :
    braidGen P K ε i2 iN q q' r * e0 K iN = r • e0 K iN := by
  have a := fam_mul h 0 2
  have b := fam_mul h 1 2
  simp [fam] at a b
  simp only [braidGen, add_mul, sub_mul, smul_mul_assoc, a, b, e0_mul_e0 h, smul_zero, sub_zero,
    zero_add]

theorem e0_mul_braidGen (h : BrauerPair P K ε nN i2 iN) :
    e0 K iN * braidGen P K ε i2 iN q q' r = r • e0 K iN := by
  have a := fam_mul h 2 0
  have b := fam_mul h 2 1
  simp [fam] at a b
  simp only [braidGen, mul_add, mul_sub, mul_smul_comm, a, b, e0_mul_e0 h, smul_zero, sub_zero,
    zero_add]

/-- **The skein relation.** -/
theorem braidGen_mul_self (h : BrauerPair P K ε nN i2 iN) (qq : q * q' = 1) (rr : r * r' = 1)
    (hz : z = q - q') (loop : z * δ = z + r' - r) :
    braidGen P K ε i2 iN q q' r * braidGen P K ε i2 iN q q' r =
      1 + z • braidGen P K ε i2 iN q q' r - (z * r) • (δ • e0 K iN) := by
  have a := fam_mul h 0 0
  have b := fam_mul h 0 1
  have c := fam_mul h 1 0
  have d := fam_mul h 1 1
  have s := fam_sum (P := P) (K := K) (ε := ε) (i2 := i2) (iN := iN)
  simp [fam, Fin.sum_univ_three] at a b c d s
  have l : braidGen P K ε i2 iN q q' r * braidGen P K ε i2 iN q q' r =
      (q * q) • eS P K ε i2 iN + (q' * q') • eA P K ε i2 iN + (r * r) • e0 K iN := by
    conv_lhs => rw [braidGen.eq_1 P K ε i2 iN q q' r]
    have e : (q • eS P K ε i2 iN - q' • eA P K ε i2 iN) * (r • e0 K iN) = 0 := by
      have := braidGen_mul_e0 (q := q) (q' := q') (r := 0) h
      simp only [braidGen, zero_smul, add_zero] at this
      rw [mul_smul_comm, this, smul_zero]
    have e' : (r • e0 K iN) * (q • eS P K ε i2 iN - q' • eA P K ε i2 iN) = 0 := by
      have := e0_mul_braidGen (q := q) (q' := q') (r := 0) h
      simp only [braidGen, zero_smul, add_zero] at this
      rw [smul_mul_assoc, this, smul_zero]
    rw [add_mul, mul_add, mul_add, e, e', smul_mul_smul_comm, e0_mul_e0 h, add_zero, zero_add]
    simp only [mul_sub, sub_mul, smul_mul_smul_comm, a, b, c, d, smul_zero, sub_zero, zero_sub,
      sub_neg_eq_add]
  rw [l, braidGen]
  conv_rhs => rw [← s]
  subst hz
  match_scalars
  · linear_combination qq
  · linear_combination qq
  · linear_combination r * loop + rr

/-- For `K = 1 - P` the braid generator is `q + (r - q) e₀`. -/
theorem braidGen_eq_of_eq_one_sub (h2 : 2 * i2 = 1) (hN : iN = i2) (hε : ε = -1) (hK : K = 1 - P) :
    braidGen P K ε i2 iN q q' r = algebraMap k R q + (r - q) • e0 K iN := by
  subst hN hε hK
  rw [Algebra.algebraMap_eq_smul_one]
  simp only [braidGen, eS, eA, e0, pS, cS]
  match_scalars <;> grind

/-- **The two-strand relations under a conjugation**, in the form used on three strands: `g` moves
the first pair of strands to standard form, `d` moves the first pair to the second one. -/
theorem threeStrand_of_conj (h : BrauerPair P K ε nN i2 iN) (qq : q * q' = 1) (rr : r * r' = 1)
    (hz : z = q - q') (loop : z * δ = z + r' - r) (hu : IsUnit (z * r)) (g d : Rˣ) {t₁ t₂ : R}
    (ht₁ : t₁ = g * braidGen P K ε i2 iN q q' r * (g⁻¹ : Rˣ)) (ht₂ : t₂ = d * t₁ * (d⁻¹ : Rˣ))
    (braid : t₁ * t₂ * t₁ = t₂ * t₁ * t₂) :
    ThreeStrand z r r' δ t₁ t₂ (g * (δ • e0 K iN) * (g⁻¹ : Rˣ))
      (d * (g * (δ • e0 K iN) * (g⁻¹ : Rˣ)) * (d⁻¹ : Rˣ)) := by
  have cc (u : Rˣ) (x y : R) :
      (u * x * (u⁻¹ : Rˣ)) * (u * y * (u⁻¹ : Rˣ)) = u * (x * y) * (u⁻¹ : Rˣ) := by
    simp only [mul_assoc, Units.inv_mul_cancel_left]
  have cs (u : Rˣ) (c : k) (x : R) : u * (c • x) * (u⁻¹ : Rˣ) = c • (u * x * (u⁻¹ : Rˣ)) := by
    rw [mul_smul_comm, smul_mul_assoc]
  have sk (u : Rˣ) (x y : R) (hx : x * x = 1 + z • x - (z * r) • y) :
      (u * x * (u⁻¹ : Rˣ)) * (u * x * (u⁻¹ : Rˣ)) =
        1 + z • (u * x * (u⁻¹ : Rˣ)) - (z * r) • (u * y * (u⁻¹ : Rˣ)) := by
    rw [cc, hx, mul_sub, mul_add, sub_mul, add_mul, cs, cs, mul_one, Units.mul_inv]
  have a1 := sk g _ _ (braidGen_mul_self (δ := δ) h qq rr hz loop)
  have te : braidGen P K ε i2 iN q q' r * (δ • e0 K iN) = r • (δ • e0 K iN) := by
    rw [mul_smul_comm, braidGen_mul_e0 h, smul_comm]
  have et : (δ • e0 K iN) * braidGen P K ε i2 iN q q' r = r • (δ • e0 K iN) := by
    rw [smul_mul_assoc, e0_mul_braidGen h, smul_comm]
  have ee : (δ • e0 K iN) * (δ • e0 K iN) = δ • (δ • e0 K iN) := by
    rw [smul_mul_smul_comm, e0_mul_e0 h, smul_smul]
  subst ht₁ ht₂
  refine ThreeStrand.of_braid hu rr loop braid a1 (sk d _ _ a1) ?_ ?_ ?_ ?_ ?_ ?_
  · rw [cc, te, cs]
  · rw [cc, cc, te, cs, cs]
  · rw [cc, et, cs]
  · rw [cc, cc, et, cs, cs]
  · rw [cc, ee, cs]
  · rw [cc, cc, ee, cs, cs]

theorem e0_one : e0 (1 : R) (1 : k) = 1 := by rw [e0, one_smul]

/-- For `K = P = 1`, the case of `so(1)`, the braid generator is `r`. -/
theorem braidGen_one : braidGen (1 : R) 1 (1 : k) i2 1 q q' r = r • (1 : R) := by
  simp only [braidGen, eS, eA, e0, pS, cS]
  match_scalars
  ring

end QOU.KohnoBCD.BrauerSpectral

namespace QOU.KohnoBCD

/-- The condition on the parameters, for the transposition `T` and the contraction `E` of two
strands: the generic case, `sp(2)`, and `so(1)`. -/
def Admissible {k R : Type*} [CommRing k] [Ring R] (T E : R) (ε nN : k) : Prop :=
  (nN ≠ ε ∧ ε * nN + 2 ≠ 0) ∨ (ε = -1 ∧ nN = 2 ∧ E = 1 - T) ∨
    (ε = 1 ∧ nN = 1 ∧ E = 1 ∧ T = 1)

lemma Admissible.map {k R S : Type*} [CommRing k] [Ring R] [Ring S] {T E : R} {ε nN : k}
    (h : Admissible T E ε nN) (f : R →+* S) : Admissible (f T) (f E) ε nN := by
  rcases h with h | ⟨h1, h2, rfl⟩ | ⟨h1, h2, rfl, rfl⟩
  · exact .inl h
  · exact .inr (.inl ⟨h1, h2, by rw [map_sub, map_one]⟩)
  · exact .inr (.inr ⟨h1, h2, map_one f, map_one f⟩)

end QOU.KohnoBCD

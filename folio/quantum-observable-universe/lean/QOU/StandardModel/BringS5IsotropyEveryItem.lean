import QOU.StandardModel.BringS5HyperplaneSchurQuadraticIsotropyN64
import QOU.StandardModel.LatticeGreensPoleAndCorrelationLengthN65

/-!
# Invariant quadratic forms on the zero-sum hyperplane, and the lattice Helmholtz mode

One statement for each of the two items of the page: the quadratic, cubic and quartic invariants on the
vectors of `R⁵` with coordinate sum zero, and the decaying mode of the lattice Helmholtz operator.
Everything is over a commutative ring, with an order only where an inequality is stated.
-/

namespace QOU.StandardModel.BringS5IsotropyEveryItem

open QOU.StandardModel.BringS5HyperplaneSchurQuadraticIsotropyN64
open QOU.StandardModel.LatticeGreensPoleAndCorrelationLengthN65

/-- **Item 1.** For `x` in `R⁵` with coordinate sum `0`: `2 e₂(x) = −p₂(x)`, by the identity
`p₁² = p₂ + 2 e₂`; a quadratic form whose coefficients are invariant under the transpositions is
`(c₀₀ − c₀₁) p₂` there; `x ↦ −x` preserves the hyperplane and `p₂, p₄` and changes the sign of `p₃`; an
even dispersion has cubic coefficient `0` over an ordered ring; and the sums of the second and fourth
powers of the ten differences are `5 p₂` and `5 p₄ + 3 p₂²`. -/
theorem isotropy_every_item {R : Type*} [CommRing R] :
    (∀ v : Vec5 R, sum1 v ^ 2 = sumSq2 v + 2 * elemSym2 v) ∧
    (∀ v : Vec5 R, InW4 v → 2 * elemSym2 v = -sumSq2 v) ∧
    (∀ c : Fin 5 → Fin 5 → R,
      (∀ i j u v : Fin 5, c (Equiv.swap i j u) (Equiv.swap i j v) = c u v) →
      ∀ v : Vec5 R, InW4 v → evalQuadForm5 c v = (c 0 0 - c 0 1) * sumSq2 v) ∧
    (∀ k : Vec5 R, (InW4 k → InW4 k.neg) ∧ sumSq2 k.neg = sumSq2 k ∧
      sumFourth4 k.neg = sumFourth4 k ∧ sumCube3 k.neg = -sumCube3 k) ∧
    (∀ k : Vec5 R, InW4 k → a4RootSecondMoment k = 5 * sumSq2 k ∧
      a4RootFourthMoment k = 5 * sumFourth4 k + 3 * sumSq2 k ^ 2) ∧
    ∀ {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] (m c2 c3 c4 c4' : S),
      (∀ k : Vec5 S, InW4 k →
        s5DispersionDeg4 m c2 c3 c4 c4' k.neg = s5DispersionDeg4 m c2 c3 c4 c4' k) → c3 = 0 := by
  refine ⟨five_coord_newton_polarization_identity, fun v hv => ?_, fun c hc v hv =>
    (s5_invariant_quadratic_unique_on_w4 0 0 c hc v hv).2.1, fun k => ?_, fun k hk =>
    (a4_root_lattice_quadratic_and_quartic_moments_on_w4 k).2.2.1 hk,
    parity_on_w4_forces_cubic_coeff_zero⟩
  · have e := five_coord_newton_polarization_identity v
    have h : sum1 v = 0 := hv
    rw [h] at e
    linear_combination -e
  · obtain ⟨h1, h2, h3, h4, -⟩ := parity_eliminates_cubic_s5_invariant 0 0 0 0 0 k
    exact ⟨h1, h2, h4, h3⟩

/-- **Item 2.** With `m² = (q − 1)² q⁻¹ = q + q⁻¹ − 2`: the factorisation
`(z − q)(z − q⁻¹) = z² − (2 + m²) z + 1`, which for a unit `z` is `−z` times the Helmholtz symbol
`(2 − z − z⁻¹) + m²`; the four-dimensional Laplacian of a function of one coordinate is the
one-dimensional one; the mode `G₀ q^{−|n|}` solves the Helmholtz equation away from `0`, with value
`(q − q⁻¹) G₀` at `0`; and for `q > 1` and `G₀ > 0` in an ordered ring it is positive and strictly
decreasing with ratio `q`, while `A qⁿ + B q^{−n}` with `A > 0` and `B ≥ 0` is at least
`A (1 + n (q − 1))`. -/
theorem green_every_item {R : Type*} [CommRing R] (q : Rˣ) :
    let p : R := ((q⁻¹ : Rˣ) : R)
    let m2 : R := ((q : R) - 1) ^ 2 * p
    m2 = q + p - 2 ∧
    (∀ z : R, (z - q) * (z - p) = z ^ 2 - (2 + m2) * z + 1) ∧
    (∀ z : Rˣ, ((z : R) - q) * (z - p) = -z * ((2 - z - ((z⁻¹ : Rˣ) : R)) + m2)) ∧
    (∀ (G : ℤ → R) (a b c d : ℤ),
      negLatticeLap4D (fun k _ _ _ => G k) a b c d = 2 * G a - G (a + 1) - G (a - 1)) ∧
    (∀ G0 : R, let G : ℤ → R := fun n => G0 * p ^ n.natAbs
      (∀ n : ℤ, n ≠ 0 → 2 * G n - G (n + 1) - G (n - 1) + m2 * G n = 0) ∧
      2 * G 0 - G (0 + 1) - G (0 - 1) + m2 * G 0 = (q - p) * G0) := by
  intro p m2
  have hq : (q : R) * p = 1 := q.mul_inv
  have hm : m2 = q + p - 2 := by linear_combination ((q : R) - 2) * hq
  refine ⟨hm, fun z => ?_, fun z => ?_, axis_projected_4d_laplacian_reduces_to_1d, fun G0 => ?_⟩
  · rw [hm]; linear_combination hq
  · have hz : (z : R) * ((z⁻¹ : Rˣ) : R) = 1 := z.mul_inv
    rw [hm]; linear_combination hq - hz
  · have h := lattice_greens_function_homogeneous_and_wronskian_origin hq G0
    exact ⟨h.1, h.2.1⟩

/-- **Every item of the page.** Items 1 and 2, with the order statements of item 2. -/
theorem bring_isotropy_green_every_item {R : Type*} [CommRing R] (q : Rˣ) :
    ((∀ v : Vec5 R, sum1 v ^ 2 = sumSq2 v + 2 * elemSym2 v) ∧
      (∀ v : Vec5 R, InW4 v → 2 * elemSym2 v = -sumSq2 v) ∧
      (∀ c : Fin 5 → Fin 5 → R,
        (∀ i j u v : Fin 5, c (Equiv.swap i j u) (Equiv.swap i j v) = c u v) →
        ∀ v : Vec5 R, InW4 v → evalQuadForm5 c v = (c 0 0 - c 0 1) * sumSq2 v) ∧
      (∀ k : Vec5 R, (InW4 k → InW4 k.neg) ∧ sumSq2 k.neg = sumSq2 k ∧
        sumFourth4 k.neg = sumFourth4 k ∧ sumCube3 k.neg = -sumCube3 k) ∧
      (∀ k : Vec5 R, InW4 k → a4RootSecondMoment k = 5 * sumSq2 k ∧
        a4RootFourthMoment k = 5 * sumFourth4 k + 3 * sumSq2 k ^ 2) ∧
      ∀ {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] (m c2 c3 c4 c4' : S),
        (∀ k : Vec5 S, InW4 k →
          s5DispersionDeg4 m c2 c3 c4 c4' k.neg = s5DispersionDeg4 m c2 c3 c4 c4' k) → c3 = 0) ∧
    (let p : R := ((q⁻¹ : Rˣ) : R)
      let m2 : R := ((q : R) - 1) ^ 2 * p
      m2 = q + p - 2 ∧
      (∀ z : R, (z - q) * (z - p) = z ^ 2 - (2 + m2) * z + 1) ∧
      (∀ z : Rˣ, ((z : R) - q) * (z - p) = -z * ((2 - z - ((z⁻¹ : Rˣ) : R)) + m2)) ∧
      (∀ (G : ℤ → R) (a b c d : ℤ),
        negLatticeLap4D (fun k _ _ _ => G k) a b c d = 2 * G a - G (a + 1) - G (a - 1)) ∧
      (∀ G0 : R, let G : ℤ → R := fun n => G0 * p ^ n.natAbs
        (∀ n : ℤ, n ≠ 0 → 2 * G n - G (n + 1) - G (n - 1) + m2 * G n = 0) ∧
        2 * G 0 - G (0 + 1) - G (0 - 1) + m2 * G 0 = (q - p) * G0)) ∧
    ∀ {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] (s : Sˣ) (G0 : S),
      1 < (s : S) → 0 < G0 →
      let p : S := ((s⁻¹ : Sˣ) : S)
      (∀ n : ℕ, 0 < G0 * p ^ (n + 1) ∧ G0 * p ^ (n + 1) < G0 * p ^ n ∧
        G0 * p ^ n = s * (G0 * p ^ (n + 1))) ∧
      ∀ (A B : S) (n : ℕ), 0 < A → 0 ≤ B →
        A * (1 + n * ((s : S) - 1)) ≤ A * (s : S) ^ n + B * p ^ n := by
  refine ⟨isotropy_every_item, green_every_item q, fun s G0 hs hG => ?_⟩
  obtain ⟨-, h1, h2, -⟩ := decaying_greens_mode_step_ratio_and_uniqueness s.mul_inv hs hG
  exact ⟨h1, fun A B n hA hB => le_trans (le_of_eq (by ring)) (h2 A B n hA hB)⟩

end QOU.StandardModel.BringS5IsotropyEveryItem

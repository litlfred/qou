import HeckeTemperleyLieb.TLBraidedModular

/-!
# The Gauss sum of the Temperley–Lieb tower has norm `2ℓ`: one level of the tower

Thread "Restate RH inside QOU in Lean" (2026-12-04). This file puts two facts about level `ℓ = k + 2`
of the Temperley–Lieb tower side by side.

Fix `ω ∈ Rˣ`, a primitive `4ℓ`-th root of unity in a commutative domain `R`. Let
`G(ω) = Σ_{c<2ℓ} ω^{c²}` be the quadratic Gauss sum (`TLRootOfUnity.gaussSum`).

* `gaussSum_mul_gaussSum_inv`: `G(ω) · G(ω⁻¹) = 2ℓ`. In `ℂ` with `ω = e^{πi/2ℓ}`, `ω⁻¹` is the
  complex conjugate of `ω`, so this says `|G|² = 2ℓ`, i.e. `|G| = √(2ℓ)`. The proof is purely
  algebraic: complete the square (`sum_twisted_character`), then use the vanishing of
  `Σ_{b<2ℓ} ζ^{bc}` for `ζ = ω²` and `0 < c < 2ℓ`.
* `level_functional_equation_and_modulus`: the modular relation `δ·(S T)³ = −G·S²` of
  `TLBraidedModular.braid_modular_relation` (the level-`ℓ` form of the theta functional
  equation `θ(−1/τ) = √(τ/i)·θ(τ)`, via Landsberg–Schaar), together with `G(ω)·G(ω⁻¹) = 2ℓ`.
  The scalar that appears in the functional equation has "modulus `√N`" with `N = 2ℓ`. This is
  the finite analogue of exponents on the line `Re = 1/2`.

**Scope (honest remark).** These are statements about one level of the cyclotomic tower. They say
nothing about the zeros of the Riemann zeta function. Passing from the level-wise functional
equation to `ζ` needs an archimedean step (a Mellin transform of `θ`), and no level-wise modulus
statement constrains where the zeros of `ζ` lie. RH is open. See
`folio/speculative-open-problems/riemann-hypothesis-framing/`.

No empirical input; no analysis; everything is over an arbitrary commutative domain.

-- Ref: [turaev1994] Quantum invariants of knots and 3-manifolds, ch. II.
-- Ref: [berndtevanswilliams1998] Berndt, Evans & Williams, *Gauss and Jacobi Sums*, Wiley (1998), ch. 1.
-/

namespace QOU.HeckeTemperleyLieb.TLGaussSumModulus

open Finset
open QOU.HeckeTemperleyLieb.TLRootOfUnity hiding gaussSum

variable {R : Type*} [CommRing R] [IsDomain R]

/-- For a nontrivial `N`-th root of unity `x` (`x ^ N = 1`, `x ≠ 1`) in a domain,
`Σ_{b<N} x^b = 0`. -/
theorem geom_sum_eq_zero_of_pow_eq_one {x : R} {N : ℕ} (hN : x ^ N = 1) (hx : x ≠ 1) :
    ∑ b ∈ range N, x ^ b = 0 := by
  have h := geom_sum_mul x N
  rw [hN, sub_self] at h
  exact (mul_eq_zero.mp h).resolve_right (sub_ne_zero.mpr hx)

/-- **Character orthogonality on `ℤ/2ℓ`.** With `ζ = ω²` a primitive `2ℓ`-th root of unity and
`c < 2ℓ`, `Σ_{b<2ℓ} ζ^{bc}` equals `2ℓ` if `c = 0` and `0` otherwise. -/
theorem sum_char_orth {ω : Rˣ} {ℓ : ℕ} (hω : IsPrimitiveRoot ω (4 * ℓ)) (c : ℕ)
    (hc : c < 2 * ℓ) :
    ∑ b ∈ range (2 * ℓ), (((ω ^ 2) ^ ((b : ℤ) * c) : Rˣ) : R) =
      if c = 0 then ((2 * ℓ : ℕ) : R) else 0 := by
  have hζ : IsPrimitiveRoot ((ω ^ 2 : Rˣ) : R) (2 * ℓ) := by
    have h2 : IsPrimitiveRoot (ω ^ 2) (4 * ℓ / 2) :=
      hω.pow (by omega) (by omega)
    rw [show 4 * ℓ / 2 = 2 * ℓ by omega] at h2
    exact IsPrimitiveRoot.coe_units_iff.mpr h2
  have hterm : ∀ b : ℕ, (((ω ^ 2) ^ ((b : ℤ) * c) : Rˣ) : R) =
      ((((ω ^ 2 : Rˣ) : R)) ^ c) ^ b := by
    intro b
    rw [show ((b : ℤ) * c) = ((c * b : ℕ) : ℤ) by push_cast; ring, zpow_natCast,
      Units.val_pow_eq_pow_val, pow_mul]
  simp_rw [hterm]
  split_ifs with h0
  · subst h0; simp
  · apply geom_sum_eq_zero_of_pow_eq_one
    · rw [← pow_mul, mul_comm, pow_mul, hζ.pow_eq_one, one_pow]
    · intro h1
      exact h0 (Nat.eq_zero_of_dvd_of_lt (hζ.dvd_of_pow_eq_one c h1) hc)

/-- **Norm of the Gauss sum.** For `ω` a primitive `4ℓ`-th root of unity,
`G(ω) · G(ω⁻¹) = 2ℓ` where `G(ω) = Σ_{c<2ℓ} ω^{c²}`. Over `ℂ` this is `|G|² = 2ℓ`. -/
theorem gaussSum_mul_gaussSum_inv {ω : Rˣ} {ℓ : ℕ} (hω : IsPrimitiveRoot ω (4 * ℓ)) :
    TLRootOfUnity.gaussSum ω (2 * ℓ) * TLRootOfUnity.gaussSum ω⁻¹ (2 * ℓ) = ((2 * ℓ : ℕ) : R) := by
  rcases Nat.eq_zero_or_pos ℓ with rfl | hℓ
  · simp [TLRootOfUnity.gaussSum]
  -- `G(ω⁻¹)·G(ω) = Σ_b ω^{−b²}·G = Σ_b Σ_c ζ^{bc} ω^{c²} = Σ_c ω^{c²} Σ_b ζ^{bc} = 2ℓ`.
  have hinv : TLRootOfUnity.gaussSum ω⁻¹ (2 * ℓ) = ∑ b ∈ range (2 * ℓ), ((ω ^ (-((b : ℤ) ^ 2)) : Rˣ) : R) := by
    unfold TLRootOfUnity.gaussSum
    apply sum_congr rfl; intro b _
    rw [inv_zpow']
  have step : TLRootOfUnity.gaussSum ω⁻¹ (2 * ℓ) * TLRootOfUnity.gaussSum ω (2 * ℓ) =
      ∑ b ∈ range (2 * ℓ), ∑ c ∈ range (2 * ℓ),
        (((ω ^ 2) ^ ((b : ℤ) * c) : Rˣ) : R) * ((ω ^ ((c : ℤ) ^ 2) : Rˣ) : R) := by
    rw [hinv, sum_mul]
    apply sum_congr rfl; intro b _
    rw [sum_twisted_character hω (b : ℤ)]
  rw [mul_comm, step, sum_comm]
  simp_rw [← sum_mul]
  rw [sum_eq_single 0]
  · rw [sum_char_orth hω 0 (by omega)]
    simp
  · intro c hc hc0
    rw [sum_char_orth hω c (mem_range.mp hc), if_neg hc0, zero_mul]
  · intro h0
    exact absurd (mem_range.mpr (by omega)) h0

/-- **One level of the tower: functional equation and modulus together.** At level `ℓ = k + 2`
with `ω` a primitive `4ℓ`-th root of unity and any Markov tower with `δε = 1`:
1. the braid-derived modular relation `δ·(S T)³ = −G·S²` holds (the level-`ℓ` functional
   equation), and
2. the scalar `G` in it satisfies `G(ω)·G(ω⁻¹) = 2ℓ` (modulus `√(2ℓ)` over `ℂ`).

Nothing here concerns the zeros of `ζ`. -/
theorem level_functional_equation_and_modulus {K : Type*} [Field K] (ω : Kˣ) (k : ℕ)
    (hω : IsPrimitiveRoot ω (4 * (k + 2))) {ε : K}
    (T : QOU.MathlibExt.TemperleyLiebMarkov.MarkovTower
      (((ω ^ 2 : Kˣ) : K) + (((ω ^ 2)⁻¹ : Kˣ) : K)) ε)
    (hε : (((ω ^ 2 : Kˣ) : K) + (((ω ^ 2)⁻¹ : Kˣ) : K)) * ε = 1) :
    qDelta (ω ^ 2) • (TLBraidedModular.braidS (ω : K) T k * tMatrix ω k) ^ 3 =
        (-TLRootOfUnity.gaussSum ω (2 * (k + 2))) •
          (TLBraidedModular.braidS (ω : K) T k * TLBraidedModular.braidS (ω : K) T k) ∧
      TLRootOfUnity.gaussSum ω (2 * (k + 2)) * TLRootOfUnity.gaussSum ω⁻¹ (2 * (k + 2)) = ((2 * (k + 2) : ℕ) : K) :=
  ⟨TLBraidedModular.braid_modular_relation ω k hω T hε, gaussSum_mul_gaussSum_inv hω⟩

/-- **Non-vacuity.** Over `𝔽₁₇` with `ω = 2` (a primitive `8`-th root, level `ℓ = 2`), the norm
identity reads `G(2)·G(2⁻¹) = 4`. -/
example : TLRootOfUnity.gaussSum two17 (2 * 2) * TLRootOfUnity.gaussSum two17⁻¹ (2 * 2) = ((2 * 2 : ℕ) : ZMod 17) :=
  gaussSum_mul_gaussSum_inv (IsPrimitiveRoot.coe_units_iff.mp (by
    simpa [two17] using two_isPrimitiveRoot_eight_zmod17))

end QOU.HeckeTemperleyLieb.TLGaussSumModulus

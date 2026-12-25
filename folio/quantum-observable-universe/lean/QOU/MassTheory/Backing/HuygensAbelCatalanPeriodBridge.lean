import QOU.Core.HuygensTautochroneAndAbelCatalanBridge
import Mathlib.Algebra.Polynomial.Laurent

/-!
# Huygens–Abel–Catalan bridge: the italic theorem, all three parts

Backs `thm:huygens-abel-catalan-period-bridge` (the italic Parts 1–3; the analytic series at
`X = 1/16` are outside the italic claim and are not formalised).  Over any commutative ring
`R`:

1. on `R[z, z⁻¹]` the constant term kills every Euler derivative `ϑ_z f = z ∂_z f`, and
   `CT(z⁻ⁿ(1+z)²ⁿ) = C(2n,n)`, `CT(z⁻ⁿ(1-z)(1+z)²ⁿ) = Cₙ`, with `(n+1)Cₙ = C(2n,n)` and
   `C(2n+2,n+1) + 2Cₙ = 4C(2n,n)`;
2. `(1-4X)B = 1-2XC`, `B(1-2XC) = 1`, `(1-4X)B² = 1` in `R[[X]]`; `A_{1/2} = B·` is an
   `R`-linear automorphism with inverse `(1-2XC)·`, `(1-4X)A_{1/2}(A_{1/2} f) = f`, and
   `(1-4X)A_{1/2}(f) = T₀ ↔ f = T₀B`;
3. for the algebraic cycloid with `c² + s² = 1`: `s_bot² = 8R₀h` (`h = 2R₀ - y`, with the
   half-angle law), the cleared curvature radius `ρ² = |P'|⁶/W² = (4R₀ s_h)²`, Whewell's
   `s² + ρ² = 16R₀²` for `s = 4R₀c_h`, `ρ = 4R₀s_h`, and the evolute is the cycloid shifted by
   `(πR₀, -2R₀)` (`π` any element of `R`, as the identity is polynomial).

Part 1 is new here; Parts 2–3 reuse `QOU.Core.HuygensTautochroneAndAbelCatalanBridge`.

-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/huygens-abel-catalan-period-bridge.md
-/

namespace QOU.MassTheory.Backing.HuygensAbelCatalanPeriodBridge

open LaurentPolynomial Polynomial QOU.Core.HuygensTautochroneAndAbelCatalanBridge

variable {R : Type*} [CommRing R]

/-! ### Part 1 — constant terms on Laurent polynomials -/

/-- The constant-term functional `CT_z(Σ a_k z^k) = a_0`. -/
def CT (f : R[T;T⁻¹]) : R := f.coeff 0

theorem ct_T_neg_mul (n : ℕ) (p : R[X]) : CT (T (-(n:ℤ)) * toLaurent p : R[T;T⁻¹]) = p.coeff n := by
  unfold CT T
  rw [AddMonoidAlgebra.coeff_single_mul_apply, one_mul]
  simp only [neg_neg, add_zero, LaurentPolynomial.coeff_toLaurent]
  exact Finsupp.mapDomain_apply_of_injective Nat.castEmbedding.injective _ n

/-- The Euler derivative `ϑ_z(Σ a_k z^k) = Σ k a_k z^k`. -/
noncomputable def euler (f : R[T;T⁻¹]) : R[T;T⁻¹] :=
  AddMonoidAlgebra.ofCoeff <| Finsupp.ofSupportFinite (fun k => (k : R) * f.coeff k) (by
    apply (f.coeff.support.finite_toSet).subset
    intro k hk; by_contra h; simp_all)

theorem euler_apply (f : R[T;T⁻¹]) (k : ℤ) : (euler f).coeff k = (k : R) * f.coeff k := by
  simp [euler, AddMonoidAlgebra.coeff_ofCoeff, Finsupp.ofSupportFinite_coe]

theorem ct_euler (f : R[T;T⁻¹]) : CT (euler f) = 0 := by
  simp [CT, euler_apply]

theorem succ_mul_catalan (n : ℕ) : (n + 1) * catalan n = n.centralBinom := by
  rw [catalan_eq_centralBinom_div]
  exact Nat.mul_div_cancel' (Nat.succ_dvd_centralBinom n)

theorem catalan_add_choose (m : ℕ) :
    catalan (m + 1) + (2 * (m + 1)).choose m = (m + 1).centralBinom := by
  have h1 := Nat.choose_succ_right_eq (2 * (m + 1)) m
  have h2 := succ_mul_catalan (m + 1)
  have hcb : (m + 1).centralBinom = (2 * (m + 1)).choose (m + 1) := Nat.centralBinom_eq_two_mul_choose _
  have h3 : 2 * (m + 1) - m = m + 2 := by omega
  rw [h3, ← hcb] at h1
  apply Nat.eq_of_mul_eq_mul_left (show 0 < m + 2 by omega)
  nlinarith [h1, h2]

theorem one_add_T_pow (k : ℕ) : ((1 + T 1 : R[T;T⁻¹]) ^ k) = toLaurent ((X + 1) ^ k) := by
  simp [map_pow, add_comm]

theorem ct_balanced (n : ℕ) :
    CT (T (-(n:ℤ)) * (1 + T 1 : R[T;T⁻¹]) ^ (2 * n)) = (n.centralBinom : R) := by
  rw [one_add_T_pow, ct_T_neg_mul, Polynomial.coeff_X_add_one_pow, Nat.centralBinom_eq_two_mul_choose]

theorem ct_ballot (n : ℕ) :
    CT (T (-(n:ℤ)) * ((1 - T 1) * (1 + T 1 : R[T;T⁻¹]) ^ (2 * n))) = (catalan n : R) := by
  have : ((1 - T 1) * (1 + T 1 : R[T;T⁻¹]) ^ (2 * n)) = toLaurent ((1 - X) * (X + 1) ^ (2 * n)) := by
    simp [map_pow, add_comm]
  rw [this, ct_T_neg_mul, sub_mul, one_mul, Polynomial.coeff_sub, Polynomial.coeff_X_add_one_pow]
  rcases n with _ | m
  · simp
  · rw [Polynomial.coeff_X_mul, Polynomial.coeff_X_add_one_pow, sub_eq_iff_eq_add,
      ← Nat.centralBinom_eq_two_mul_choose, ← catalan_add_choose m]
    push_cast; ring

/-- **Theorem (`thm:huygens-abel-catalan-period-bridge`), Parts 1–3.** -/
theorem huygens_abel_catalan_period_bridge :
    -- Part 1
    ((∀ f : R[T;T⁻¹], CT (euler f) = 0)
      ∧ (∀ n : ℕ, CT (T (-(n : ℤ)) * (1 + T 1 : R[T;T⁻¹]) ^ (2 * n)) = (n.centralBinom : R))
      ∧ (∀ n : ℕ, CT (T (-(n : ℤ)) * ((1 - T 1) * (1 + T 1 : R[T;T⁻¹]) ^ (2 * n)))
          = (catalan n : R))
      ∧ (∀ n : ℕ, (n + 1) * catalan n = n.centralBinom)
      ∧ (∀ n : ℕ, (n + 1).centralBinom + 2 * catalan n = 4 * n.centralBinom))
    -- Part 2
    ∧ ((1 - 4 * PowerSeries.X) * (centralBinomSeries : PowerSeries R)
          = 1 - 2 * PowerSeries.X * catalanSeries
      ∧ (centralBinomSeries : PowerSeries R) * (1 - 2 * PowerSeries.X * catalanSeries) = 1
      ∧ (1 - 4 * PowerSeries.X) * (centralBinomSeries : PowerSeries R) ^ 2 = 1
      ∧ (∀ f : PowerSeries R, (abel_half_integral_equiv (R := R)) f = abelHalfIntegral f
          ∧ (abel_half_integral_equiv (R := R)).symm f = abelHalfDerivative f)
      ∧ (∀ f : PowerSeries R,
          (1 - 4 * PowerSeries.X : PowerSeries R) * abelHalfIntegral (abelHalfIntegral f) = f)
      ∧ (∀ (T₀ : R) (f : PowerSeries R),
          (1 - 4 * PowerSeries.X : PowerSeries R) * abelHalfIntegral f = PowerSeries.C T₀
            ↔ f = PowerSeries.C T₀ * centralBinomSeries))
    -- Part 3
    ∧ (∀ rad θ c s ch sh piSym : R, c ^ 2 + s ^ 2 = 1 → ch ^ 2 + sh ^ 2 = 1 →
        c = ch ^ 2 - sh ^ 2 →
        (-4 * rad * ch) ^ 2 = 8 * rad * (2 * rad - (cycloidPoint rad θ c s).2)
        ∧ ((cycloidVel rad c s).1 ^ 2 + (cycloidVel rad c s).2 ^ 2) ^ 3
            = (4 * rad * sh) ^ 2 * (cycloidSignedWronskian rad c s) ^ 2
        ∧ (whewellArc rad ch) ^ 2 + (whewellCurvatureRadius rad sh) ^ 2 = 16 * rad ^ 2
        ∧ cycloidEvolute rad θ c s
            = ((cycloidPoint rad (θ - piSym) (-c) (-s)).1 + piSym * rad,
               (cycloidPoint rad (θ - piSym) (-c) (-s)).2 - 2 * rad)) := by
  refine ⟨⟨ct_euler, ct_balanced, ct_ballot, succ_mul_catalan,
      centralBinom_succ_add_two_mul_catalan⟩,
    ⟨one_sub_four_X_mul_centralBinomSeries_eq_one_sub_two_X_catalanSeries,
      centralBinomSeries_mul_one_sub_two_X_catalanSeries_eq_one,
      one_sub_four_X_mul_centralBinomSeries_sq, fun f => ⟨rfl, rfl⟩,
      abel_half_integral_involutive_step, fun T₀ f => (tautochrone_jet_unique_iff T₀ f).1⟩, ?_⟩
  intro rad θ c s ch sh piSym hcs hh hc
  obtain ⟨-, h2, h3⟩ := cycloid_arc_speed_sq (rad := rad) (θ := θ) hcs hh hc
  obtain ⟨-, -, hρ⟩ := cycloid_curvature_radius_cleared (rad := rad) (θ := θ) hcs
  obtain ⟨-, -, -, h4, h5, -⟩ := cycloid_evolute_is_shifted_cycloid (rad := rad) (θ := θ) piSym hcs
  refine ⟨h3, by rw [hρ, ← h2], (whewell_cycloid_evolute_self_duality (rad := rad)
    (by linear_combination hh : sh ^ 2 + ch ^ 2 = 1)).1, ?_⟩
  exact Prod.ext h4 h5

end QOU.MassTheory.Backing.HuygensAbelCatalanPeriodBridge

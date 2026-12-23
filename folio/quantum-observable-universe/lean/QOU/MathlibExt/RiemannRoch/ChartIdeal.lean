import Mathlib.RingTheory.DedekindDomain.Factorization
import Mathlib.LinearAlgebra.Dimension.Finrank

/-!
# Riemann–Roch, chart by chart: the fractional ideal of a divisor

For a Dedekind domain `R` with fraction field `K`, the divisor `E` on `Spec R` gives the
fractional ideal `chartIdeal E = ∏ v ^ (-E v)`. Raising `E` at one prime `v` by one enlarges
the ideal by a copy of the residue field `R ⧸ v`.
-/

set_option autoImplicit false

open IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

variable {R K : Type*} [CommRing R] [IsDedekindDomain R] [Field K] [Algebra R K]
  [IsFractionRing R K]

/-- The fractional ideal of the functions with poles bounded by `E` on `Spec R`. -/
noncomputable def chartIdeal (E : HeightOneSpectrum R →₀ ℤ) : FractionalIdeal R⁰ K :=
  E.prod fun v n => (v.asIdeal : FractionalIdeal R⁰ K) ^ (-n)

omit [IsDedekindDomain R] in
theorem coeIdeal_ne_zero (v : HeightOneSpectrum R) :
    (v.asIdeal : FractionalIdeal R⁰ K) ≠ 0 := by
  rw [Ne, FractionalIdeal.coeIdeal_eq_zero]; exact v.ne_bot

theorem chartIdeal_add (E E' : HeightOneSpectrum R →₀ ℤ) :
    chartIdeal (K := K) (E + E') = chartIdeal E * chartIdeal E' := by
  unfold chartIdeal
  refine Finsupp.prod_add_index' (fun v => by simp) (fun v a b => ?_)
  rw [neg_add, zpow_add₀ (coeIdeal_ne_zero v)]

theorem chartIdeal_single (v : HeightOneSpectrum R) (n : ℤ) :
    chartIdeal (K := K) (Finsupp.single v n) = (v.asIdeal : FractionalIdeal R⁰ K) ^ (-n) := by
  unfold chartIdeal
  exact Finsupp.prod_single_index (by simp)

theorem chartIdeal_ne_zero (E : HeightOneSpectrum R →₀ ℤ) : chartIdeal (K := K) E ≠ 0 := by
  unfold chartIdeal Finsupp.prod
  exact Finset.prod_ne_zero_iff.2 fun v _ => zpow_ne_zero _ (coeIdeal_ne_zero v)

theorem chartIdeal_eq_mul (E : HeightOneSpectrum R →₀ ℤ) (v : HeightOneSpectrum R) :
    chartIdeal (K := K) E = (v.asIdeal : FractionalIdeal R⁰ K) *
      chartIdeal (E + Finsupp.single v 1) := by
  rw [chartIdeal_add, chartIdeal_single, mul_left_comm, ← mul_assoc, zpow_neg_one,
    mul_assoc, mul_inv_cancel₀ (coeIdeal_ne_zero v), mul_one]

theorem chartIdeal_le (E : HeightOneSpectrum R →₀ ℤ) (v : HeightOneSpectrum R) :
    chartIdeal (K := K) E ≤ chartIdeal (E + Finsupp.single v 1) := by
  rw [chartIdeal_eq_mul E v]
  calc (v.asIdeal : FractionalIdeal R⁰ K) * chartIdeal (E + Finsupp.single v 1)
      ≤ 1 * chartIdeal (E + Finsupp.single v 1) := mul_le_mul_right' FractionalIdeal.coeIdeal_le_one _
    _ = _ := one_mul _

/-- Raising `E` at `v` by one adds a copy of `R ⧸ v` (as `R`-modules). -/
noncomputable def chartQuotientEquiv (E : HeightOneSpectrum R →₀ ℤ) (v : HeightOneSpectrum R) :
    (chartIdeal (K := K) (E + Finsupp.single v 1) ⧸
      (chartIdeal (K := K) E).coeToSubmodule.comap
        (chartIdeal (K := K) (E + Finsupp.single v 1)).coeToSubmodule.subtype) ≃ₗ[R]
      ((1 : FractionalIdeal R⁰ K) ⧸ (v.asIdeal : FractionalIdeal R⁰ K).coeToSubmodule.comap
        (1 : FractionalIdeal R⁰ K).coeToSubmodule.subtype) :=
  FractionalIdeal.quotientEquiv _ _ _ _
    (by rw [one_mul, chartIdeal_eq_mul E v, mul_comm])
    (chartIdeal_le E v) FractionalIdeal.coeIdeal_le_one (coeIdeal_ne_zero v)
    (chartIdeal_ne_zero _)

/-- `R` is the fractional ideal `1`. -/
noncomputable def oneEquiv : R ≃ₗ[R] ((1 : FractionalIdeal R⁰ K) : Submodule R K) :=
  LinearEquiv.ofBijective
    ((Algebra.linearMap R K).codRestrict _ fun r => by
      rw [FractionalIdeal.coe_one]; exact Submodule.mem_one.2 ⟨r, rfl⟩)
    ⟨fun a b h => IsFractionRing.injective R K (congrArg Subtype.val h), fun ⟨x, hx⟩ => by
      rw [FractionalIdeal.coe_one] at hx
      obtain ⟨r, rfl⟩ := Submodule.mem_one.1 hx
      exact ⟨r, rfl⟩⟩

/-- The quotient `1 / v` of fractional ideals is the residue ring `R ⧸ v`. -/
noncomputable def residueEquiv (v : HeightOneSpectrum R) :
    (R ⧸ v.asIdeal) ≃ₗ[R] ((1 : FractionalIdeal R⁰ K) ⧸
      (v.asIdeal : FractionalIdeal R⁰ K).coeToSubmodule.comap
        (1 : FractionalIdeal R⁰ K).coeToSubmodule.subtype) :=
  Submodule.Quotient.equiv _ _ oneEquiv (by
    ext ⟨x, hx⟩
    simp only [Submodule.mem_map, Submodule.mem_comap, Submodule.subtype_apply,
      FractionalIdeal.coe_coeIdeal]
    constructor
    · rintro ⟨r, hr, h⟩
      have : algebraMap R K r = x := congrArg Subtype.val h
      exact ⟨r, hr, this⟩
    · rintro ⟨r, hr, h⟩
      exact ⟨r, hr, Subtype.ext h⟩)

variable (k : Type*) [Field k] [Algebra k R] [Algebra k K] [IsScalarTower k R K]

/-- The degree of a prime: the dimension of its residue ring over `k`. -/
noncomputable def primeDeg (v : HeightOneSpectrum R) : ℕ :=
  Module.finrank k (R ⧸ v.asIdeal)

theorem finrank_chartQuotient (E : HeightOneSpectrum R →₀ ℤ) (v : HeightOneSpectrum R) :
    Module.finrank k (chartIdeal (K := K) (E + Finsupp.single v 1) ⧸
      (chartIdeal (K := K) E).coeToSubmodule.comap
        (chartIdeal (K := K) (E + Finsupp.single v 1)).coeToSubmodule.subtype) =
      primeDeg k v :=
  ((chartQuotientEquiv E v).trans (residueEquiv v).symm).restrictScalars k |>.finrank_eq

end RiemannRoch

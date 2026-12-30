import QOU.Transcendental.MassTheory.CrewPartialTheta.Corollary15
import BraidKnotOctonion.HabiroElementOfKnot

/-!
# The conjecture of Costin and Garoufalidis for all torus knots

`costin_garoufalidis_torus_knot` takes an element of the Habiro ring with the values of the coloured Jones polynomials of `T(s,t)`.
By `exists_habiro_element` such an element exists for every knot, so the statement holds without a hypothesis on the knot.

-- Ref: [crew2023] S. Crew, V. Fantini, A. Goswami, R. Osburn, C. Wheeler, *Resurgence, Habiro
-- elements and strange identities*, arXiv:2304.07001v3, Conjecture 1.1 and Corollary 1.5; [habiro2008] Section 6.2, formula (6.5).

Archimedean step: T2 costin_garoufalidis_all_torus_knots
-/

set_option autoImplicit false

open Finset MathlibExt.TorusJones MathlibExt.PartialTheta MathlibExt.MedianSum QOU.BraidKnot.QHabiro
open Complex Filter Topology MathlibExt.KashaevJones QOU.Mass.QuantumSl2.Alg QOU.BraidKnot.HabiroEveryKnot
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

/-- **The conjecture of Costin and Garoufalidis for every torus knot** `T(s,t)`, `1 < s < t` coprime. There is an element `Φ` of the
Habiro ring with the following properties. For every unit `r` of a commutative ring with `r^{4N} = 1` its value at `r⁴` is the value at `r`
of the coloured Jones polynomial of dimension `N` of the closure of the braid `(σ_0 ⋯ σ_{s-2})^t`. Let
`F = kashaevSeries Φ c` be the series `e^{-c/x} Φ(e^{-1/x})`, with `c = (st-s-t)²/(4st) - (s-1)(t-1)/2`.
1. The Borel transform of `F` is resurgent; its singular points are `π² l²/(st)` with `l > 0` divisible neither by `s` nor by `t`.
2. The median resummation `S` of `F` is analytic for `Re x > 0`, it has radial limits at the points of `(1/2πi) ℚ`, and it does not
   continue analytically to any point of the imaginary axis.
3. For a rational number `α ≠ 0`, the limit of `S` at `-1/(2πiα)` is `e^{2πiαc} Φ(e^{2πiα})`. -/
theorem costin_garoufalidis_all_torus_knots {n t : ℕ} (h1 : 1 < n + 1) (h2 : n + 1 < t) (h3 : (n + 1).Coprime t) :
    ∃ Φ : Habiro, (∀ (R : Type) [CommRing R] (d : ℕ) (r : Rˣ) (hr : ((r ^ 4 : Rˣ) : R) ^ (d + 1) = 1),
        atRoot Φ d.succ_pos hr = colouredJones (d + 1) r ⟨n, torusBraid n t⟩) ∧
      (∃ G : ℂ → ℂ, HasGerm (borelSeries (kashaevSeries Φ (preExp (n + 1) t 0))) G ∧
        IsResurgentGerm G {p | ∃ l : ℕ, 0 < l ∧ ¬ (n + 1) ∣ l ∧ ¬ t ∣ l ∧ p = π ^ 2 * l ^ 2 / (((n + 1 : ℕ) : ℂ) * t)}) ∧
      ∃ S : ℂ → ℂ,
        (∀ x : ℂ, 0 < x.re → IsMedianResummation (kashaevSeries Φ (preExp (n + 1) t 0)) x (S x)) ∧
        AnalyticOnNhd ℂ S {x | 0 < x.re} ∧
        (∀ r : ℚ, ∃ L, HasRadialLimit S (r / (2 * π * I)) L) ∧
        (∀ x₀ : ℂ, x₀.re = 0 → ∀ E : ℂ → ℂ, AnalyticAt ℂ E x₀ →
          ¬ ∀ᶠ x in 𝓝 x₀, 0 < x.re → E x = S x) ∧
        ∀ α : ℚ, α ≠ 0 → HasRadialLimit S (-1 / (2 * π * I * α))
          (exp (2 * π * I * α * ((preExp (n + 1) t 0 : ℚ) : ℂ)) *
            atRoot Φ α.den_pos (isPrimitiveRoot_rat α).pow_eq_one) := by
  obtain ⟨J, hJ⟩ := exists_isColoured (knotBraid_torus h3.symm)
  obtain ⟨Φ, h⟩ := exists_habiro_element (knotBraid_torus h3.symm)
  have hT : IsColoured (torusBraid n t) (torusJones (n + 1) t) := fun d =>
    (jonesPoly_eq_torusJones ⟨h1, h2, h3⟩ d n t (.inl ⟨rfl, rfl⟩)).symm
  have hΦ : IsKashaevInvariant ℂ (n + 1) t Φ 0 := fun N hN z hz => by
    rw [zpow_zero, Units.val_one, one_mul]
    exact h _ hT ℂ N hN z hz.pow_eq_one
  refine ⟨Φ, fun R _ d r hr => ?_, costin_garoufalidis_torus_knot h1 h2 h3 hΦ⟩
  rw [h _ hT R (d + 1) d.succ_pos (r ^ 4) hr, ← spec_qT4, hT]; rfl

end QOU.MassTheory.CrewPartialTheta

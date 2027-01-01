import QOU.Transcendental.MassTheory.CrewPartialTheta.Corollary15.SingularSetEq

/-!
# Resurgence of partial theta series: Corollary 1.5

-- Ref: [crew2023] S. Crew, V. Fantini, A. Goswami, R. Osburn, C. Wheeler, *Resurgence, Habiro
-- elements and strange identities*, arXiv:2304.07001v3, Corollary 1.5.

Archimedean step: T2 costin_garoufalidis_torus_knot
-/

set_option autoImplicit false

open Finset MathlibExt.TorusJones MathlibExt.PartialTheta MathlibExt.MedianSum QOU.BraidKnot.QHabiro
open Complex Filter Topology
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {s t : ℕ}

/-- **Corollary 1.5** of S. Crew, V. Fantini, A. Goswami, R. Osburn, C. Wheeler, *Resurgence,
Habiro elements and strange identities*: the conjecture of Costin and Garoufalidis holds for the
    torus knots
`T(2,2u+1)` and `T(3,2^k)`. Here it is proved for all coprime `1 < s < t`.

`J_N = torusJones s t N` is the coloured Jones polynomial, by the formula of Rosso-Jones and Morton.
`Φ` is the Kashaev invariant, an element of the Habiro ring with the values `J_N` at the roots of
unity of order `N`, up to the prefactor `q ^ e`. `F = kashaevSeries Φ c` is the series
`e^{-c/x} Φ(e^{-1/x})`, with `c = (st-s-t)²/(4st) + e - (s-1)(t-1)/2`; this is the normalisation of
the source, and `c = 1/24` for the trefoil knot with `e = 1`.

1. The Borel transform of `F` is resurgent; its singular points are `π² l²/(st)` with `l` divisible
   neither by `s` nor by `t`.
2. The median resummation `S` of `F` is analytic for `Re x > 0`, it has radial limits at the points
   of `(1/2πi) ℚ`, and it does not continue analytically to any point of the imaginary axis.
3. For a rational number `α ≠ 0`, the limit of `S` at `-1/(2πiα)` is `e^{2πiαc} Φ(e^{2πiα})`.

Cited result: arxiv-2304.07001v3#corollary:1.5 -/
theorem costin_garoufalidis_torus_knot (h1 : 1 < s) (h2 : s < t) (hst : s.Coprime t) {Φ : Habiro}
    {e : ℤ} (hΦ : IsKashaevInvariant ℂ s t Φ e) :
    (∃ G : ℂ → ℂ, HasGerm (borelSeries (kashaevSeries Φ (preExp s t e))) G ∧
      IsResurgentGerm G {p | ∃ l : ℕ, 0 < l ∧ ¬ s ∣ l ∧ ¬ t ∣ l ∧ p = π ^ 2 * l ^ 2 / (s * t)}) ∧
    ∃ S : ℂ → ℂ,
      (∀ x : ℂ, 0 < x.re → IsMedianResummation (kashaevSeries Φ (preExp s t e)) x (S x)) ∧
      AnalyticOnNhd ℂ S {x | 0 < x.re} ∧
      (∀ r : ℚ, ∃ L, HasRadialLimit S (r / (2 * π * I)) L) ∧
      (∀ x₀ : ℂ, x₀.re = 0 → ∀ E : ℂ → ℂ, AnalyticAt ℂ E x₀ →
        ¬ ∀ᶠ x in 𝓝 x₀, 0 < x.re → E x = S x) ∧
      ∀ α : ℚ, α ≠ 0 → HasRadialLimit S (-1 / (2 * π * I * α))
        (exp (2 * π * I * α * ((preExp s t e : ℚ) : ℂ)) *
          atRoot Φ α.den_pos (isPrimitiveRoot_rat α).pow_eq_one) := by
  have h : Good s t := ⟨h1, h2, hst⟩
  have hf : EvenPeriodic (2 * s * t) (halfChi s t) :=
    evenPeriodic_ggen h.res₁_pos h.res_lt h.res₂_lt
  have hb : 0 < 4 * s * t := by exact_mod_cast h.st_pos
  have hF := formalSeries_eq h Φ e (toExp_jet_torus h Φ e fun N hN P hP =>
    hΦ.dvd hN (z := Units.mk0 _ (exp_ne_zero (2 * π * I / N))) (isPrimitiveRoot_exp N hN.ne') hP)
  have hval : ∀ α : ℚ, α ≠ 0 → HasRadialLimit
      (fun x => partialTheta (halfChi s t) (toUpper (4 * s * t) x)) (-1 / (2 * π * I * α))
        (exp (2 * π * I * α * ((preExp s t e : ℚ) : ℂ)) *
          atRoot Φ α.den_pos (isPrimitiveRoot_rat α).pow_eq_one) := fun α hα => by
    have h3 := value_eq h α (z := Units.mk0 _ (exp_ne_zero (2 * π * I * α))) rfl
    have h4 : ((Units.mk0 _ (exp_ne_zero (2 * π * I * α)) ^ e : ℂˣ) : ℂ) =
        exp (e * (2 * π * I * α)) := by
      rw [Units.val_zpow_eq_zpow_val, Units.val_mk0, ← exp_int_mul]
    rw [← hΦ α.den α.den_pos _ (isPrimitiveRoot_rat α), h4, ← mul_assoc, ← exp_add] at h3
    convert radial_of_vertical hf hb hα h3 using 3
    all_goals first | rfl | (rw [preExp, preExp]; push_cast; ring)
  refine ⟨⟨borelFn (2 * s * t) (4 * s * t) (halfChi s t), ?_, ?_⟩,
    fun x => partialTheta (halfChi s t) (toUpper (4 * s * t) x), fun x hx => ?_,
    hf.analytic_right hb, fun r => ?_, fun x₀ hx₀ E hE => ?_, hval⟩
  · rw [hF]; exact hasGerm_borelFn hf.pos hb _
  · rw [← singularSet_eq h]; exact isResurgentGerm_borelFn hf.pos hb _
  · rw [hF]; exact hf.isMedianResummation hb hx
  · rcases eq_or_ne r 0 with rfl | hr
    · exact ⟨0, by simpa using hf.radialLimit_zero hb⟩
    · have hrc : (r : ℂ) ≠ 0 := by exact_mod_cast hr
      obtain ⟨L, hL⟩ : ∃ L, HasRadialLimit _ _ L := ⟨_, hval (-1 / r) (div_ne_zero
        (by norm_num) hr)⟩
      refine ⟨L, ?_⟩
      convert hL using 1
      push_cast; field_simp
  · exact hf.natural_boundary ⟨res₁ s t, ggen_ne_zero (by norm_num)⟩ hb hx₀ hE

end QOU.MassTheory.CrewPartialTheta

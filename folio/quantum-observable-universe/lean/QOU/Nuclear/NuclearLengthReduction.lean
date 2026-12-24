import Mathlib.Tactic
import QOU.MassTheory.MTower.ProtonTowerBound

/-!
# The nuclear length: one length, no tower length, and the Planck-step reading

Audit `docs/audits/2026-12-07-nuclear-length-from-q0.md` (structural gap 3 of the 2026-12-07
structural-gap audit). No measured value appears in this file: the comparison with measured masses is
in the audit only.

* `strong_ratio_scale_free`, `one_length_ruled` (proved, any commutative ring): the ruled nuclear
  lengths are the FCC spacing `d = (3/2)ℓ` and the strand-pair range `2a = ℓ`, so `3a = d` at every
  scale. The strong part reads lengths only through `a/d`, so it carries no length; every other
  nuclear length is a fixed multiple of the one length `ℓ`. Gap 3 is therefore one dimensionless datum.
* `tower_compton_lower_bound` (proved, strict ordered commutative ring): the reduced Compton length
  `ℓ = ħc/m` of any rest mass of the ruled mass tower obeys `ħc·q²(q²−1) ≤ ℓ·m_e·B(q)` with
  `B(q) = ([2]² − 1)(q⁴ + 1)`, from `ProtonTowerBound.mass_ratio_le`. So the ruled tower cannot supply a
  length shorter than `λ̄_e·q²(q²−1)/B(q)`; the audit evaluates this at the proton pin.
* `PlanckStepNuclearLength` (class, **no instance**): the candidate reading that the FCC spacing
  `d = (3/2)ℓ` is one discrete Planck step `t_P(q) = 1/ħ_q` of proton Compton lengths,
  `d·m_p·ħ_q = ħc`, with `ℓ` the pion length `ℓ·m_π = ħc`.
  `PlanckStepNuclearLength.pion_mass` (proved under the class, integral domain): `2·m_π = 3·ħ_q·m_p`.
  Found after looking at the measured masses (selection hazard, audit §4); it is a conjecture.
-/

namespace QOU.Nuclear.NuclearLengthReduction

section OneLength

variable {K : Type*} [CommRing K]

/-- The ruled lengths: FCC spacing `2d = 3ℓ` and strand-pair range `2a = ℓ`. Then `3a = d`. -/
theorem one_length_ruled (ℓ d a : K) (hd : 2 * d = 3 * ℓ) (ha : 2 * a = ℓ) :
    2 * (3 * a) = 2 * d := by
  rw [hd, ← ha]; ring

/-- Rescaling the one length by `t` rescales the spacing and the range alike, so the ratio the strong
part reads (`3a = d`) is unchanged: the strong part is scale-free. -/
theorem strong_ratio_scale_free (t d a : K) (h : 3 * a = d) : 3 * (t * a) = t * d := by
  rw [← h]; ring

end OneLength

section TowerLength

open QOU.MassTheory.MTower.ProtonTowerBound QOU.MTower.ColourTailBound

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **No tower nuclear length.** If `m` is a rest mass of the ruled tower (hypotheses of
`mass_ratio_le`) and `ℓ ≥ 0` its reduced Compton length, `ℓ·m = ħc`, then
`ħc·q²(q² − 1) ≤ ℓ·m_e·([2]² − 1)(q⁴ + 1)`. -/
theorem tower_compton_lower_bound {q C U me m ℓ hc : K} (hq : 1 < q) (hu : IsUnit q)
    (hm : IsUnit (q ^ 2 - 1)) (hp : IsUnit (q ^ 2 + 1)) (hC1 : C ≤ 1) (s : ℕ → K)
    (hlo : ∀ k, -C ≤ s k) (hhi : ∀ k, s k ≤ 0) (n : ℕ) (hU0 : 0 ≤ U)
    (hU : U * (q ^ 2 * (q ^ 2 - 1)) = me * (q ^ 4 + 1))
    (hmass : m = U * |∑ k ∈ Finset.range n, tau q (k + 1) * s (k + 1)|)
    (hℓ : 0 ≤ ℓ) (hcompton : ℓ * m = hc) :
    hc * (q ^ 2 * (q ^ 2 - 1)) ≤ ℓ * (me * (((q + Ring.inverse q) ^ 2 - 1) * (q ^ 4 + 1))) := by
  have h := mass_ratio_le hq hu hm hp hC1 s hlo hhi n hU0 hU hmass
  calc hc * (q ^ 2 * (q ^ 2 - 1)) = ℓ * (m * (q ^ 2 * (q ^ 2 - 1))) := by rw [← hcompton]; ring
    _ ≤ ℓ * (me * (((q + Ring.inverse q) ^ 2 - 1) * (q ^ 4 + 1))) :=
        mul_le_mul_of_nonneg_left h hℓ

end TowerLength

section PlanckStep

/-- **Conjecture (no instance).** The FCC spacing `d` of the ruled nuclear lattice (`2d = 3ℓ`, with
`ℓ` the pion length, `ℓ·m_π = ħc`) is one discrete Planck step `t_P(q) = 1/ħ_q` of proton Compton
lengths: `d·m_p·ħ_q = ħc`. Here `hq` stands for `ħ_q = 1 − q⁻¹`. -/
class PlanckStepNuclearLength (K : Type*) [CommRing K] (hc ℓ d mp mpi hq : K) : Prop where
  pion_length : ℓ * mpi = hc
  ruled_spacing : 2 * d = 3 * ℓ
  planck_step : d * mp * hq = hc

/-- Under the conjecture, with `ℓ ≠ 0`, the pion mass is fixed by the proton mass and `q`:
`2·m_π = 3·ħ_q·m_p`. The third calibration then leaves the nuclear model. -/
theorem PlanckStepNuclearLength.pion_mass {K : Type*} [CommRing K] [IsDomain K]
    {hc ℓ d mp mpi hq : K} [h : PlanckStepNuclearLength K hc ℓ d mp mpi hq] (hℓ : ℓ ≠ 0) :
    2 * mpi = 3 * (hq * mp) := by
  have key : ℓ * (2 * mpi - 3 * (hq * mp)) = 0 := by
    linear_combination 2 * h.pion_length - 2 * h.planck_step + (mp * hq) * h.ruled_spacing
  have := (mul_eq_zero.mp key).resolve_left hℓ
  linear_combination this

end PlanckStep

section AetherShunt

variable {K : Type*} [CommRing K]

/-- On a chain with unit hop weight and shunt `m²`, the source-free equation
`(2 + m²)·g(n+1) = g(n) + g(n+2)` read on a geometric profile `g(n) = tⁿ` factors through
`t² − (2 + m²)t + 1`. -/
theorem chain_geometric (m2 t : K) (n : ℕ) :
    t ^ n + t ^ (n + 2) - (2 + m2) * t ^ (n + 1) = t ^ n * (t ^ 2 - (2 + m2) * t + 1) := by
  ring

/-- **Shunt and decay per hop determine each other.** For a unit `t` with inverse `u`, the geometric
profile solves the chain equation iff `m² = t + t⁻¹ − 2`. With `t = q` this is the colour-ladder shunt
`[2]_q − 2` (`MassiveKenyonChain.mass_sq`). -/
theorem shunt_iff_decay (m2 t u : K) (htu : t * u = 1) :
    t ^ 2 - (2 + m2) * t + 1 = 0 ↔ m2 = t + u - 2 := by
  constructor
  · intro h
    linear_combination (-u) * h + (t - 2 - m2) * htu
  · intro h
    linear_combination (-t) * h - htu

/-- The same Perron-value rule on the `sl₃` fusion graph gives the shunt `[3]_q − 3 = (q − q⁻¹)²`. -/
theorem sl3_shunt (q u : K) (hqu : q * u = 1) : (q ^ 2 + 1 + u ^ 2) - 3 = (q - u) ^ 2 := by
  linear_combination 2 * hqu

end AetherShunt

end QOU.Nuclear.NuclearLengthReduction

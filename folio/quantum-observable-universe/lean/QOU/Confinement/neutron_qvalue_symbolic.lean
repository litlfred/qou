import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import HeckeTemperleyLieb.MarkovTraceOnHecke

/-!
# QOU.ParticleInteractions.neutron_qvalue_symbolic

**Proposition** for content block
[`prop:neutron-qvalue-symbolic`](../../../quantum-observable-universe/nuclear-interactions/neutron-qvalue-symbolic.md):
*Symbolic $Q$-value of free neutron $\beta^-$-decay*, the Markov trace at
`z_D = q³/(q²+1)` with the tower-summed `E₀ = m_e / (q(q−1)(1−ħ_q²))`,
`ħ_q = 1 − q⁻¹`:

  `Q_β = |tr_M(n − p)| · E₀ = m_e (q+1)(q⁴+1) / (2q(q²+1)(2q−1))`.

The conditional inputs are explicit: the typed-crossing single-wrap
elements `NF(p) = σ₀(σ₁ − h/2)`, `NF(n) = (σ₀ − h/2)(σ₁ − h)` in any algebra
`A`, and a linear trace with `tr 1 = 1`, `tr σᵢ = z_D`. It is stated over any
linearly ordered commutative ring (§7c ring first): `q⁻¹`, `1/2`, `z_D` and
`E₀` enter as named elements satisfying their defining equations, and the
closed form is stated with its denominator cleared. The character form of
the same difference (only the trivial channel survives) is
`QOU.MassTheory.NucleonCharacterChannels`.

-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/neutron-qvalue-symbolic.md
-/

namespace QOU.ParticleInteractions

/-! ### The `z_D` form (`prop:neutron-qvalue-symbolic`) -/

section ZD

/-- **Cleared-denominator core (any commutative ring, `q` a unit).** With
    `q · qi = 1`, `h = q − qi` and `z (q² + 1) = q³` (the `z_D` trace value),
    `q² (q² + 1) (h² − 2 h z) = −(q² − 1)(q⁴ + 1)`; i.e.
    `2 tr_M(Δ) = −(q² − 1)(q⁴ + 1) / (q²(q² + 1))`. -/
theorem neutron_trace_delta_cleared {R : Type*} [CommRing R] (q qi z : R)
    (hqi : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 2 * (q ^ 2 + 1) * ((q - qi) ^ 2 - 2 * (q - qi) * z)
      = -((q ^ 2 - 1) * (q ^ 4 + 1)) := by
  linear_combination (-2 * q ^ 2 * (q - qi)) * hz + (2 + (q * qi - 1) * (q ^ 2 + 1)) * hqi

/-- **The neutron − proton difference (any algebra over a commutative ring).**
    Writing the mixed-crossing shift as `h₂` and the `dd` shift as `2 h₂`
    (`h₂ = h/2`), `NF(n) − NF(p) = (σ₀ − h₂)(σ₁ − 2h₂) − σ₀(σ₁ − h₂)
    = 2h₂² − h₂ σ₀ − h₂ σ₁`: the `L₊ = σ₀σ₁` terms cancel. -/
theorem neutron_nf_delta {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (s0 s1 : A) (h2 : R) :
    (s0 - h2 • (1 : A)) * (s1 - (2 * h2) • (1 : A)) - s0 * (s1 - h2 • (1 : A))
      = (2 * h2 * h2) • (1 : A) - h2 • s0 - h2 • s1 := by
  simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
  module

/-- **Proposition `prop:neutron-qvalue-symbolic` (`z_D` form)**, over any
    linearly ordered commutative ring `R`.

    Conditional inputs, all explicit: the single-wrap typed-crossing elements
    `NF(p) = σ₀(σ₁ − h/2)` and `NF(n) = (σ₀ − h/2)(σ₁ − h)` with
    `h = q − q⁻¹` (`def:borromean-quark`), in any `R`-algebra `A`; a linear
    trace `tr : A → R` with `tr 1 = 1`, `tr σᵢ = z_D`; and the decay functional
    `Q_β = |tr_M(NF(n) − NF(p))| · E₀`. Ring form (§7c): `q⁻¹` is a unit
    inverse `qi`, `1/2` is `t` with `2t = 1`, `z_D = q³/(q²+1)` is
    `z (q² + 1) = q³`, and the tower-summed scale `E₀ = m_e/(q(q−1)(1−ħ_q²))`,
    `ħ_q = 1 − q⁻¹`, is `E₀ · q(q−1)(1−ħ_q²) = m_e`. Then for `q > 1`

      `Q_β · 2q(q² + 1)(2q − 1) = m_e (q + 1)(q⁴ + 1)`,

    i.e. `Q_β = m_e (q + 1)(q⁴ + 1) / (2q(q² + 1)(2q − 1))` over a field. -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/neutron-qvalue-symbolic.md
theorem neutron_qvalue_symbolic {R A : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] [Ring A] [Algebra R A]
    (tr : A →ₗ[R] R) (s0 s1 : A) (q qi z t m_e E₀ : R) (hq : 1 < q)
    (hqi : q * qi = 1) (hzD : z * (q ^ 2 + 1) = q ^ 3) (ht : 2 * t = 1)
    (hE : E₀ * (q * (q - 1) * (1 - (1 - qi) ^ 2)) = m_e)
    (htr_one : tr 1 = 1) (htr0 : tr s0 = z) (htr1 : tr s1 = z) :
    |tr ((s0 - (t * (q - qi)) • (1 : A)) * (s1 - (q - qi) • (1 : A))
          - s0 * (s1 - (t * (q - qi)) • (1 : A)))| * E₀
        * (2 * q * (q ^ 2 + 1) * (2 * q - 1))
      = m_e * (q + 1) * (q ^ 4 + 1) := by
  have hd := neutron_nf_delta (R := R) s0 s1 (t * (q - qi))
  rw [show (2 : R) * (t * (q - qi)) = q - qi by linear_combination (q - qi) * ht] at hd
  rw [hd, map_sub, map_sub, map_smul, map_smul, map_smul, htr_one, htr0, htr1]
  simp only [smul_eq_mul, mul_one]
  set X := (q - qi) ^ 2 - 2 * (q - qi) * z with hXdef
  have hX : q ^ 2 * (q ^ 2 + 1) * X = -((q ^ 2 - 1) * (q ^ 4 + 1)) :=
    neutron_trace_delta_cleared q qi z hqi hzD
  have htrΔ : (q - qi) * (t * (q - qi)) - t * (q - qi) * z - t * (q - qi) * z = t * X := by
    rw [hXdef]; ring
  rw [htrΔ]
  have hq0 : 0 < q := by linarith
  have ht0 : 0 < t := by linarith
  have hXneg : X < 0 := by
    have hpos : 0 < q ^ 2 * (q ^ 2 + 1) := by positivity
    have hrhs : -((q ^ 2 - 1) * (q ^ 4 + 1)) < 0 := by
      have : 0 < q ^ 2 - 1 := by nlinarith
      have : 0 < (q ^ 2 - 1) * (q ^ 4 + 1) := by positivity
      linarith
    by_contra hge; push_neg at hge
    have : 0 ≤ q ^ 2 * (q ^ 2 + 1) * X := mul_nonneg hpos.le hge
    linarith
  rw [abs_of_neg (mul_neg_of_pos_of_neg ht0 hXneg)]
  have hb : (1 - (1 - qi) ^ 2) * q ^ 2 = 2 * q - 1 := by
    linear_combination (2 * q - q * qi - 1) * hqi
  have key : (-(t * X) * E₀ * (2 * q * (q ^ 2 + 1) * (2 * q - 1))
      - m_e * (q + 1) * (q ^ 4 + 1)) * ((q - 1) * q ^ 2) = 0 := by
    linear_combination (-X * E₀ * q * (q ^ 2 + 1) * (2 * q - 1) * (q - 1) * q ^ 2) * ht
      + (-E₀ * q * (2 * q - 1) * (q - 1)) * hX
      + ((q ^ 2 - 1) * (q ^ 4 + 1) * q ^ 2) * hE
      + (-(q ^ 2 - 1) * (q ^ 4 + 1) * E₀ * q * (q - 1)) * hb
  have hne : (q - 1) * q ^ 2 ≠ 0 := by
    have : 0 < q - 1 := by linarith
    positivity
  have := (mul_eq_zero.mp key).resolve_right hne
  linear_combination this

end ZD

/-! ### `def:borromean-quark` inputs (i)–(ii) as a typed statement over `H₃(q)`

The class `BorromeanQuark` above takes the single-wrap NF nets `net_p`, `net_n`
as free real fields with the defining equations as class axioms, so any `q > 1`
inhabits it. This section states inputs (i) and (ii) over the corpus objects
instead: the NF free module of `H₃(q)`, its product `QOU.Machinery.H3.mulNF`,
and the Markov trace `QOU.Machinery.H3.trM` at `z = 1` (Form A). The
statement holds, by ring algebra, whenever `2t = 1`; so the two "conjectural
inputs" are derived, and the conjectural content left in the class is the
energy-scale ansatz `qvalue_ansatz` alone. Ring form (§7c): `1/2` is `t`. -/

section NetH3

open QOU.Machinery.H3

variable {R : Type*} [CommRing R]

/-- The identity `γ` of `H₃(q)` on the NF basis `[γ, σ₀, σ₁, L₊, L₋, e⁻]`. -/
def nfOne : Fin 6 → R := ![1, 0, 0, 0, 0, 0]

/-- The generator `σ₀` on the NF basis. -/
def nfσ₀ : Fin 6 → R := ![0, 1, 0, 0, 0, 0]

/-- The generator `σ₁` on the NF basis. -/
def nfσ₁ : Fin 6 → R := ![0, 0, 1, 0, 0, 0]

/-- Proton single-wrap element `NF(p) = σ₀ (σ₁ − (h/2))`, with `1/2 = t`. -/
def nfProton (h t : R) : Fin 6 → R := mulNF h nfσ₀ (nfσ₁ - (t * h) • nfOne)

/-- Neutron single-wrap element `NF(n) = (σ₀ − h/2)(σ₁ − h)`, with `1/2 = t`. -/
def nfNeutron (h t : R) : Fin 6 → R :=
  mulNF h (nfσ₀ - (t * h) • nfOne) (nfσ₁ - h • nfOne)

/-- **Typed inputs (i)–(ii) of `def:borromean-quark`.** The Form A nets of the
    proton and neutron single-wrap elements, read with the corpus Markov trace
    of `H₃(q)` at `z = 1`, are `1 − h/2` and `1 − 3h/2 + h²/2`. -/
def BorromeanNetStatement (h t : R) : Prop :=
  trM 1 h (nfProton h t) = 1 - t * h ∧
    trM 1 h (nfNeutron h t) = 1 - 3 * t * h + t * h ^ 2

/-- The statement holds for every `h` once `2t = 1`: inputs (i)–(ii) are
    derived from `H₃(q)`, not assumed. -/
theorem borromeanNetStatement_holds (h t : R) (ht : 2 * t = 1) :
    BorromeanNetStatement h t := by
  refine ⟨?_, ?_⟩ <;>
    simp [trM, nfProton, nfNeutron, mulNF, mulσ₀, mulσ₁, TRM, nfOne, nfσ₀, nfσ₁,
      Fin.sum_univ_six, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
  · ring
  · linear_combination h * ht

/-- **Non-vacuity.** Without `2t = 1` the statement can fail: at `h = 1`,
    `t = 0` over `ℚ` the neutron net is `0`, not `1`. -/
theorem not_borromeanNetStatement_one_zero : ¬ BorromeanNetStatement (1 : ℚ) 0 := by
  rintro ⟨-, hn⟩
  simp [trM, nfNeutron, mulNF, mulσ₀, mulσ₁, TRM, nfOne, nfσ₀, nfσ₁,
    Fin.sum_univ_six] at hn

/-- The derived difference matches `neutron_delta_net`:
    `net(n) − net(p) = t (h² − 2h)`. -/
theorem borromeanNet_delta (h t : R) (ht : 2 * t = 1) :
    trM 1 h (nfNeutron h t) - trM 1 h (nfProton h t) = t * (h ^ 2 - 2 * h) := by
  obtain ⟨hp, hn⟩ := borromeanNetStatement_holds h t ht
  rw [hp, hn]; ring

end NetH3

end QOU.ParticleInteractions

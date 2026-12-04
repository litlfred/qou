import QOU.Nuclear.FlavourWeightSplit

/-!
# The `K`-twisted weight-space trace is the stationary exclusion measure at `ρ_D`

Markov-lens probes, beans `qou-jm0v` (flavour C1) and `qou-8pt8` (E₀), issue #11249.
Preregistration and exact sympy probe: `computations/probes/markov_lens/`.

## Setting

In the ASEP gauge of the Hecke crossing (`docs/audits/2026-11-30-asep-hecke-exploration.md`)
the Markov property forces the site fugacity `q²`, so the stationary product measure on three
sites is Bernoulli with density `ρ_D = q²/(1+q²)`. The two nucleon weight spaces of
`FlavourWeightSplit` are the one-particle and two-particle sectors: `K^{⊗3}` acts by `q⁻¹` on
the neutron-type space and by `q` on the proton-type space.

## What is proved (generic `[Field R]`, hypotheses `q ≠ 0`, `q² + 1 ≠ 0`)

1. `bernoulli_neutron_weight`, `bernoulli_proton_weight`: the Bernoulli(`ρ_D`) probability of a
   single one-particle (resp. two-particle) configuration equals the `K`-twisted normalisation
   `q⁻¹/[2]³` (resp. `q/[2]³`) that `FlavourWeightSplit` uses.
2. `epsN_sub_epsP_eq_bernoulli`: hence for any two weight-space operators
   `ε_n(M_n) − ε_p(M_p)` is the `2T₃`-weighted Bernoulli(`ρ_D`) average of the diagonal (return)
   amplitudes: `+1` on one-particle, `−1` on two-particle configurations.
3. `epsFlavourV3_eq_bernoulli`: the same for the γγ base `V³`.

So the `K^{⊗3}/[2]³` factor in the C1 functional is not an extra ingredient: it is the
stationary law of the exclusion process the Hecke crossing already is. The `p ↔ n`-odd
insertion is the sign `2T₃`.

## E₀ side (closed form from the probe)

4. `perBondCurrent_eq`: the ASEP per-bond stationary current at `ρ_D` with hop rates
   `1` and `q⁻²` is `(q² − 1)/(q² + 1)²`.
5. `fluxElectron_not_multiple`: the closed form `J_e(q) = (q²−1)(3q²+1)/(q²(q²+1)²)` that the
   probe returns for the stationary displacement current of `σ₀σ₁σ₀` (stochastic gauge `σ/q`)
   is not a constant multiple of `e_E = q(q−1)` on `q > 1`.

## What is NOT claimed

* Item 5 takes `J_e` as a closed form. That it is the flux of `σ₀σ₁σ₀` is an exact sympy
  computation (`markov_lens_probe.py`, check E1), not a Lean theorem.
* Items 1–3 give C1 a stochastic reading; they do not close C1. The two other preregistered
  functionals (fugacity susceptibility, `2T₃`-weighted flux) are NOT multiples of `ε` (probe,
  checks C1b and C1c): scope (a) negatives.
* No numerical value enters.
-/

namespace QOU.QBeta.MarkovLensBernoulliTwist

open Matrix
open QOU.QBeta.FlavourWeightSplit

section Generic

variable {R : Type*} [Field R]

/-- The stationary density forced by the Markov property: `ρ_D = q²/(1+q²)`. -/
def rhoD (q : R) : R := q ^ 2 / (1 + q ^ 2)

theorem bernoulli_neutron_weight (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    rhoD q * (1 - rhoD q) ^ 2 = q⁻¹ / qd2 q ^ 3 := by
  have h1 : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  unfold rhoD qd2
  field_simp
  ring

theorem bernoulli_proton_weight (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    rhoD q ^ 2 * (1 - rhoD q) = q / qd2 q ^ 3 := by
  have h1 : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  unfold rhoD qd2
  field_simp
  ring

/-- The flavour functional is the `2T₃`-weighted Bernoulli(`ρ_D`) return amplitude. -/
theorem epsN_sub_epsP_eq_bernoulli (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
    (Mn Mp : Matrix (Fin 3) (Fin 3) R) :
    epsN q Mn - epsP q Mp =
      rhoD q * (1 - rhoD q) ^ 2 * trace Mn - rhoD q ^ 2 * (1 - rhoD q) * trace Mp := by
  rw [bernoulli_neutron_weight q hq hq2, bernoulli_proton_weight q hq hq2]
  unfold epsN epsP
  ring

theorem epsFlavourV3_eq_bernoulli (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    epsFlavourV3 q =
      rhoD q * (1 - rhoD q) ^ 2 * trace (QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm.borromeanV3B q)
        - rhoD q ^ 2 * (1 - rhoD q) *
          trace (QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm.borromeanV3A q) :=
  epsN_sub_epsP_eq_bernoulli q hq hq2 _ _

/-- ASEP per-bond stationary current at density `ρ`, right rate `1`, left rate `q⁻²`. -/
def perBondCurrent (q : R) : R := rhoD q * (1 - rhoD q) * (1 - q⁻¹ ^ 2)

theorem perBondCurrent_eq (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    perBondCurrent q = (q ^ 2 - 1) / (q ^ 2 + 1) ^ 2 := by
  have h1 : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  unfold perBondCurrent rhoD
  field_simp
  ring

/-- Closed form of the stationary displacement current of `σ₀σ₁σ₀` (sympy, probe check E1). -/
def fluxElectron (q : R) : R := (q ^ 2 - 1) * (3 * q ^ 2 + 1) / (q ^ 2 * (q ^ 2 + 1) ^ 2)

end Generic

/-- `J_e` is not a constant multiple of the CAL-1 target weight `q(q−1)` on `q > 1`. -/
theorem fluxElectron_not_multiple :
    ¬ ∃ k : ℝ, ∀ q : ℝ, 1 < q → fluxElectron q = k * (q * (q - 1)) := by
  rintro ⟨k, hk⟩
  have h2 := hk 2 (by norm_num)
  have h3 := hk 3 (by norm_num)
  unfold fluxElectron at h2 h3
  norm_num at h2 h3
  linarith

end QOU.QBeta.MarkovLensBernoulliTwist

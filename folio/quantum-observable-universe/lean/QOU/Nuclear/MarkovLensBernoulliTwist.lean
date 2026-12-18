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

## What is proved (generic `[CommRing R]`, hypotheses `q` and `q² + 1` units; `q⁻¹` and `x / y`
read as `Ring.inverse q` and `x * Ring.inverse y`, the field forms over a field)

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

## Probe D (`[E,F]` as the `U_q(sl₂)` symmetry of the exclusion process)

6. `fullEF_eq_neg_eps_add_extreme`: the full-space functional `Tr(K^{⊗3}Δ³[E,F]·M)/[2]³`
   equals `−ε_flavour` plus `(q³ − q⁻³)[3]_q·χ_(3)/[2]³`. On the nucleon weight spaces `[E,F]`
   is exactly the isospin sign `±1`, so it carries no `q`-dependence there; the open part of C1
   is the restriction to `|T₃| = ½`, not the commutator.

## Round 3: transfer matrix to Markov chain (`mass-theory/transfer-matrix-operator.md`)

7. `tpp_doob_stationary`: the Doob transform of the p-p crossing transfer matrix is a
   two-state chain whose stationary law is Bernoulli(`ρ_D`), the convention-D density again.
8. `tnn_diag_neg`: the n-n (and mixed) matrices cannot be Doob-transformed to a stochastic
   matrix (negative diagonal, invariant under diagonal similarity). Scope (b) for the Doob route.
9. `tpp_gap_not_multiple`: the chain's gap `1 − q⁻²` is not `k·q(q−1)`; scope (a) for E₀.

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

variable {R : Type*} [CommRing R]

/-- `Ring.inverse a = b` from `a * b = 1`. -/
private theorem inverse_eq_of_mul_eq_one {a b : R} (h : a * b = 1) : Ring.inverse a = b := by
  have ha : IsUnit a := IsUnit.of_mul_eq_one (a := a) b h
  calc Ring.inverse a = Ring.inverse a * (a * b) := by rw [h, mul_one]
    _ = b := by rw [← mul_assoc, Ring.inverse_mul_cancel a ha, one_mul]

/-- The stationary density forced by the Markov property: `ρ_D = q²/(1+q²)`. -/
noncomputable def rhoD (q : R) : R := q ^ 2 * Ring.inverse (1 + q ^ 2)

/-- `[2]_q⁻³ = q³ (q²+1)⁻³`. -/
private theorem inv_qd2_cube (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    Ring.inverse (qd2 q ^ 3) = q ^ 3 * Ring.inverse (1 + q ^ 2) ^ 3 := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ (add_comm (q ^ 2) 1 ▸ hq2)
  unfold qd2
  apply inverse_eq_of_mul_eq_one
  · linear_combination (-q^8*Ring.inverse q^2*Ring.inverse (1
      + q ^ 2)^3 - q^7*Ring.inverse q*Ring.inverse (1
      + q ^ 2)^3 - 3*q^6*Ring.inverse q^2*Ring.inverse (1 + q ^ 2)^3 - q^6*Ring.inverse (1
      + q ^ 2)^3 - 3*q^5*Ring.inverse q*Ring.inverse (1
      + q ^ 2)^3 - 3*q^4*Ring.inverse q^2*Ring.inverse (1 + q ^ 2)^3 + q^2*Ring.inverse q^2
      + q*Ring.inverse q + 1) * e + (q^3*Ring.inverse q^3*(q^4*Ring.inverse (1 + q ^ 2)^2
      + 2*q^2*Ring.inverse (1 + q ^ 2)^2 + q^2*Ring.inverse (1 + q ^ 2) + Ring.inverse (1
      + q ^ 2)^2 + Ring.inverse (1 + q ^ 2) + 1)) * e2

private theorem bernoulli_neutron_weight_aux (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    rhoD q * (1 - rhoD q) ^ 2 = Ring.inverse q * (q ^ 3 * Ring.inverse (1 + q ^ 2) ^ 3) := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ (add_comm (q ^ 2) 1 ▸ hq2)
  unfold rhoD
  · linear_combination (-q^2*Ring.inverse (1 + q ^ 2)*(q^2*Ring.inverse (1 + q ^ 2) - 1)^2) * e
      + (q^3*Ring.inverse q*Ring.inverse (1 + q ^ 2)*(q^2*Ring.inverse (1
      + q ^ 2) - Ring.inverse (1 + q ^ 2) - 1)) * e2

theorem bernoulli_neutron_weight (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    rhoD q * (1 - rhoD q) ^ 2 = Ring.inverse q * Ring.inverse (qd2 q ^ 3) := by
  rw [inv_qd2_cube q hq hq2, bernoulli_neutron_weight_aux q hq hq2]

private theorem bernoulli_proton_weight_aux (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    rhoD q ^ 2 * (1 - rhoD q) = q * (q ^ 3 * Ring.inverse (1 + q ^ 2) ^ 3) := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ (add_comm (q ^ 2) 1 ▸ hq2)
  unfold rhoD
  · linear_combination (-q^4*Ring.inverse (1 + q ^ 2)^2) * e2

theorem bernoulli_proton_weight (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    rhoD q ^ 2 * (1 - rhoD q) = q * Ring.inverse (qd2 q ^ 3) := by
  rw [inv_qd2_cube q hq hq2, bernoulli_proton_weight_aux q hq hq2]

/-- The flavour functional is the `2T₃`-weighted Bernoulli(`ρ_D`) return amplitude. -/
theorem epsN_sub_epsP_eq_bernoulli (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1))
    (Mn Mp : Matrix (Fin 3) (Fin 3) R) :
    epsN q Mn - epsP q Mp =
      rhoD q * (1 - rhoD q) ^ 2 * trace Mn - rhoD q ^ 2 * (1 - rhoD q) * trace Mp := by
  rw [bernoulli_neutron_weight q hq hq2, bernoulli_proton_weight q hq hq2]
  unfold epsN epsP
  ring

theorem epsFlavourV3_eq_bernoulli (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    epsFlavourV3 q =
      rhoD q * (1 - rhoD q) ^ 2 * trace (QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm.borromeanV3B q)
        - rhoD q ^ 2 * (1 - rhoD q) *
          trace (QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm.borromeanV3A q) :=
  epsN_sub_epsP_eq_bernoulli q hq hq2 _ _


/-! ### Probe D: `[E,F]` as the exclusion process's `U_q(sl₂)` symmetry

On three sites `Δ³[E,F] = (K^{⊗3} − K^{−⊗3})/(q − q⁻¹)` acts on the `N`-particle sector by
`[2N−3]_q`. With sector traces `t₀ … t₃` (`t₀ = t₃ = χ_(3)` by Schur–Weyl, probe check D1) the
full-space functional `Tr(K^{⊗3}Δ³[E,F]·M)/[2]³` is `fullEF`. -/

/-- Balanced q-integer `[m]_q = (q^m − q^{−m})/(q − q⁻¹)`, as a polynomial for `m = 1, 3`. -/
noncomputable def qint3 (q : R) : R := q ^ 2 + 1 + Ring.inverse q ^ 2

/-- `Σ_N μ_{ρ_D}(N)[2N−3]_q t_N`, with `μ_{ρ_D}(N) = q^{2N−3}/[2]³` (sector weights). -/
noncomputable def fullEF (q t₀ t₁ t₂ t₃ : R) : R :=
  (Ring.inverse q ^ 3 * (-qint3 q) * t₀ + Ring.inverse q * (-1) * t₁ + q * 1 * t₂ +
    q ^ 3 * qint3 q * t₃) * Ring.inverse (qd2 q ^ 3)

/-- On the nucleon sectors (`2T₃ = ±1`) the symmetry `[E,F]` is the isospin sign, so the full
`U_q` functional is `−ε` plus an extreme-weight (`|T₃| = 3/2`) term carried by `χ_(3)` alone. -/
theorem fullEF_eq_neg_eps_add_extreme (q t₀ t₁ t₂ : R) :
    fullEF q t₀ t₁ t₂ t₀ =
      -((Ring.inverse q * t₁ - q * t₂) * Ring.inverse (qd2 q ^ 3)) +
        (q ^ 3 - Ring.inverse q ^ 3) * qint3 q * t₀ * Ring.inverse (qd2 q ^ 3) := by
  unfold fullEF
  ring

/-- `qint3` is `[3]_q`. -/
theorem qint3_eq (q : R) (hq : IsUnit q) (hq1 : IsUnit (q - Ring.inverse q)) :
    qint3 q = (q ^ 3 - Ring.inverse q ^ 3) * Ring.inverse (q - Ring.inverse q) := by
  have e := Ring.mul_inverse_cancel q hq
  have e1 := Ring.mul_inverse_cancel _ hq1
  unfold qint3
  · linear_combination (q^5*Ring.inverse q^2*Ring.inverse (q - Ring.inverse q)
      - q^4*Ring.inverse q^3*Ring.inverse (q - Ring.inverse q) - q^4*Ring.inverse q^2
      + q^4*Ring.inverse q*Ring.inverse (q - Ring.inverse q)
      + q^3*Ring.inverse q^4*Ring.inverse (q - Ring.inverse q) - q^3*Ring.inverse q
      + q^3*Ring.inverse (q - Ring.inverse q) - q^2*Ring.inverse q^5*Ring.inverse (q
      - Ring.inverse q) - q^2*Ring.inverse q^4 - q^2*Ring.inverse q^2 - q^2
      - q*Ring.inverse q^4*Ring.inverse (q - Ring.inverse q) - q*Ring.inverse q^3
      - q*Ring.inverse q - Ring.inverse q^3*Ring.inverse (q - Ring.inverse q) - Ring.inverse q^2
      - 1) * e + (-q^3*Ring.inverse q^3*(q^2 + Ring.inverse q^2 + 1)) * e1


/-! ### Round 3: the p-p crossing transfer matrix as a Markov chain

`T_pp = [[h, 1], [1, 0]]`, `h = q − q⁻¹` (`mass-theory/transfer-matrix-operator.md`). Its Perron
vector is `(q, 1)` with eigenvalue `q`; the Doob transform `P = D⁻¹ T D / q`, `D = diag(q, 1)`,
has entries `P₁₁ = 1 − q⁻²`, `P₁₂ = q⁻²`, `P₂₁ = 1`, `P₂₂ = 0`. -/

theorem tpp_perron (q : R) (hq : IsUnit q) :
    (q - Ring.inverse q) * q + 1 * 1 = q * q ∧ 1 * q + 0 * 1 = q * 1 := by
  have e := Ring.mul_inverse_cancel q hq
  refine ⟨?_, by ring⟩
  linear_combination (-1 : R) * e

private theorem tpp_doob_stationary_two (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    rhoD q * (1 - Ring.inverse q ^ 2) + (1 - rhoD q) * 1 = rhoD q := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ (add_comm (q ^ 2) 1 ▸ hq2)
  unfold rhoD
  · linear_combination ((q*Ring.inverse q + 1)*(q^2*Ring.inverse (1 + q ^ 2) - 1)) * e
      + (-q^2*Ring.inverse q^2) * e2

private theorem tpp_doob_stationary_three (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    rhoD q * Ring.inverse q ^ 2 + (1 - rhoD q) * 0 = 1 - rhoD q := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ (add_comm (q ^ 2) 1 ▸ hq2)
  unfold rhoD
  · linear_combination (-(q*Ring.inverse q + 1)*(q^2*Ring.inverse (1 + q ^ 2) - 1)) * e
      + (q^2*Ring.inverse q^2) * e2

/-- The Doob-transformed p-p chain is stochastic and its stationary law is Bernoulli(`ρ_D`):
`π P = π` for `π = (ρ_D, 1 − ρ_D)`. -/
theorem tpp_doob_stationary (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    (1 - Ring.inverse q ^ 2) + Ring.inverse q ^ 2 = 1 ∧
    rhoD q * (1 - Ring.inverse q ^ 2) + (1 - rhoD q) * 1 = rhoD q ∧
    rhoD q * Ring.inverse q ^ 2 + (1 - rhoD q) * 0 = 1 - rhoD q :=
  ⟨by ring, tpp_doob_stationary_two q hq hq2, tpp_doob_stationary_three q hq hq2⟩

/-- ASEP per-bond stationary current at density `ρ`, right rate `1`, left rate `q⁻²`. -/
noncomputable def perBondCurrent (q : R) : R :=
  rhoD q * (1 - rhoD q) * (1 - Ring.inverse q ^ 2)

theorem perBondCurrent_eq (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    perBondCurrent q = (q ^ 2 - 1) * Ring.inverse ((q ^ 2 + 1) ^ 2) := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ (add_comm (q ^ 2) 1 ▸ hq2)
  have e3 := Ring.mul_inverse_cancel _ hq2
  unfold perBondCurrent rhoD
  rw [← Ring.inverse_pow]
  · linear_combination (-(q*Ring.inverse q + 1)*(q^6*Ring.inverse q^2*Ring.inverse (1
      + q ^ 2)^2*Ring.inverse (q ^ 2 + 1)^2 + 2*q^4*Ring.inverse q^2*Ring.inverse (1
      + q ^ 2)^2*Ring.inverse (q ^ 2 + 1)^2 + q^4*Ring.inverse q^2*Ring.inverse (1
      + q ^ 2)^2 - q^4*Ring.inverse (1 + q ^ 2)^2 + q^2*Ring.inverse q^2*Ring.inverse (1
      + q ^ 2)^2*Ring.inverse (q ^ 2 + 1)^2 - q^2*Ring.inverse q^2*Ring.inverse (1 + q ^ 2)
      + q^2*Ring.inverse (1 + q ^ 2) - q^2*Ring.inverse (q ^ 2 + 1)^2 + Ring.inverse (q ^ 2
      + 1)^2)) * e + (q^2*Ring.inverse q^2*(q^10*Ring.inverse q^2*Ring.inverse (1
      + q ^ 2)^3*Ring.inverse (q ^ 2 + 1)^2 - q^10*Ring.inverse (1 + q ^ 2)^3*Ring.inverse (q ^ 2
      + 1)^2 + 3*q^8*Ring.inverse q^2*Ring.inverse (1 + q ^ 2)^3*Ring.inverse (q ^ 2
      + 1)^2 - 3*q^8*Ring.inverse (1 + q ^ 2)^3*Ring.inverse (q ^ 2 + 1)^2
      + 3*q^6*Ring.inverse q^2*Ring.inverse (1 + q ^ 2)^3*Ring.inverse (q ^ 2
      + 1)^2 - q^6*Ring.inverse q^2*Ring.inverse (1
      + q ^ 2)^3 - q^6*Ring.inverse q^2*Ring.inverse (1 + q ^ 2)^2*Ring.inverse (q ^ 2
      + 1)^2 - 3*q^6*Ring.inverse (1 + q ^ 2)^3*Ring.inverse (q ^ 2 + 1)^2 + q^6*Ring.inverse (1
      + q ^ 2)^3 + q^6*Ring.inverse (1 + q ^ 2)^2*Ring.inverse (q ^ 2 + 1)^2
      + q^4*Ring.inverse q^2*Ring.inverse (1 + q ^ 2)^3*Ring.inverse (q ^ 2
      + 1)^2 - q^4*Ring.inverse q^2*Ring.inverse (1
      + q ^ 2)^3 - 2*q^4*Ring.inverse q^2*Ring.inverse (1 + q ^ 2)^2*Ring.inverse (q ^ 2
      + 1)^2 - q^4*Ring.inverse (1 + q ^ 2)^3*Ring.inverse (q ^ 2 + 1)^2 + q^4*Ring.inverse (1
      + q ^ 2)^3 + 2*q^4*Ring.inverse (1 + q ^ 2)^2*Ring.inverse (q ^ 2 + 1)^2
      + q^4*Ring.inverse (1 + q ^ 2)*Ring.inverse (q ^ 2
      + 1)^2 - q^2*Ring.inverse q^2*Ring.inverse (1 + q ^ 2)^2*Ring.inverse (q ^ 2 + 1)^2
      + q^2*Ring.inverse q^2*Ring.inverse (1 + q ^ 2)^2 + q^2*Ring.inverse q^2*Ring.inverse (1
      + q ^ 2) + q^2*Ring.inverse (1 + q ^ 2)^2*Ring.inverse (q ^ 2 + 1)^2 - q^2*Ring.inverse (1
      + q ^ 2)^2 - q^2*Ring.inverse (1 + q ^ 2) + q^2*Ring.inverse (q ^ 2
      + 1)^2 - Ring.inverse (1 + q ^ 2)*Ring.inverse (q ^ 2 + 1)^2 - Ring.inverse (q ^ 2
      + 1)^2)) * e2 + (-q^4*Ring.inverse q^2*Ring.inverse (1 + q ^ 2)^3*(q^2
      + 1)^2*(Ring.inverse q - 1)*(Ring.inverse q + 1)*(q^2*Ring.inverse (1
      + q ^ 2) - 1)*(q^2*Ring.inverse (q ^ 2 + 1) + Ring.inverse (q ^ 2 + 1) + 1)) * e3

/-- Closed form of the stationary displacement current of `σ₀σ₁σ₀` (sympy, probe check E1). -/
noncomputable def fluxElectron (q : R) : R :=
  (q ^ 2 - 1) * (3 * q ^ 2 + 1) * Ring.inverse (q ^ 2 * (q ^ 2 + 1) ^ 2)

end Generic

/-- The n-n crossing matrix `[[0, 1], [1, −h]]` has diagonal entry `−h < 0` for `q > 1`.
A diagonal similarity `D⁻¹ T D` fixes every diagonal entry, so no Doob transform of it is a
stochastic matrix (the mixed crossing, diagonal `−h/2`, likewise). -/
theorem tnn_diag_neg {q : ℝ} (hq : 1 < q) : -(q - q⁻¹) < 0 := by
  have : q⁻¹ < q := by
    have h0 : 0 < q := by linarith
    calc q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
      _ < q := hq
  linarith

/-- The spectral gap `1 − q⁻²` of the p-p chain is not a constant multiple of `q(q−1)`. -/
theorem tpp_gap_not_multiple :
    ¬ ∃ k : ℝ, ∀ q : ℝ, 1 < q → 1 - q⁻¹ ^ 2 = k * (q * (q - 1)) := by
  rintro ⟨k, hk⟩
  have h2 := hk 2 (by norm_num)
  have h3 := hk 3 (by norm_num)
  norm_num at h2 h3
  linarith

/-- `J_e` is not a constant multiple of the CAL-1 target weight `q(q−1)` on `q > 1`. -/
theorem fluxElectron_not_multiple :
    ¬ ∃ k : ℝ, ∀ q : ℝ, 1 < q → fluxElectron q = k * (q * (q - 1)) := by
  rintro ⟨k, hk⟩
  have h2 := hk 2 (by norm_num)
  have h3 := hk 3 (by norm_num)
  unfold fluxElectron at h2 h3
  simp only [Ring.inverse_eq_inv'] at h2 h3
  norm_num at h2 h3
  linarith

/-! ## Round 4: the stationary measure is the normalised pivotal trace

Categorical reading (`rem:stationary-measure-is-pivotal-trace`). On `V^{⊗n}`, `V` the
two-dimensional object with basis hole/particle, the pivotal element `K` acts diagonally by
`q⁻¹` on a hole and `q` on a particle, and `qdim V = [2] = q + q⁻¹`. The normalised pivotal
trace `Tr(K^{⊗n} · M)/[2]^n` of any operator `M` is the expected diagonal entry of `M` under the
Bernoulli(`ρ_D`) product measure. Generic `[CommRing R]`, every `n`. -/

section Pivotal

variable {R : Type*} [CommRing R]

/-- Pivotal weight of one site: `q⁻¹` on a hole (`false`), `q` on a particle (`true`). -/
noncomputable def kWeight (q : R) : Bool → R
  | false => Ring.inverse q
  | true => q

/-- Bernoulli(`ρ_D`) law of one site. -/
noncomputable def siteLaw (q : R) : Bool → R
  | false => 1 - rhoD q
  | true => rhoD q

private theorem inv_qd2 (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    Ring.inverse (qd2 q) = q * Ring.inverse (1 + q ^ 2) := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ (add_comm (q ^ 2) 1 ▸ hq2)
  unfold qd2
  apply inverse_eq_of_mul_eq_one
  · linear_combination (-q^2*Ring.inverse (1 + q ^ 2) + 1) * e + (q*Ring.inverse q) * e2

private theorem siteLaw_eq_aux (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) (b : Bool) :
    siteLaw q b = kWeight q b * (q * Ring.inverse (1 + q ^ 2)) := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ (add_comm (q ^ 2) 1 ▸ hq2)
  cases b <;> simp only [siteLaw, kWeight, rhoD]
  · linear_combination (q^2*Ring.inverse (1 + q ^ 2) - 1) * e + (-q*Ring.inverse q) * e2
  · ring

/-- One site: the Bernoulli(`ρ_D`) law is the pivotal weight divided by `qdim V = [2]`. -/
theorem siteLaw_eq_kWeight_div (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) (b : Bool) :
    siteLaw q b = kWeight q b * Ring.inverse (qd2 q) := by
  rw [inv_qd2 q hq hq2, siteLaw_eq_aux q hq hq2 b]

/-- `n` sites: the product measure of a configuration is its `K^{⊗n}` weight over `[2]^n`. -/
theorem configLaw_eq_pivotal (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) {n : ℕ}
    (c : Fin n → Bool) :
    ∏ i, siteLaw q (c i) = (∏ i, kWeight q (c i)) * Ring.inverse (qd2 q ^ n) := by
  have hpow : Ring.inverse (qd2 q ^ n) = ∏ _i : Fin n, Ring.inverse (qd2 q) := by
    rw [Finset.prod_const, Finset.card_univ, Fintype.card_fin, Ring.inverse_pow]
  rw [hpow, ← Finset.prod_mul_distrib]
  exact Finset.prod_congr rfl (fun i _ => siteLaw_eq_kWeight_div q hq hq2 (c i))

/-- The pivotal trace of the identity on `V^{⊗n}` is `qdim(V)^n = [2]^n`. -/
theorem pivotalTrace_one (q : R) (n : ℕ) :
    ∑ c : Fin n → Bool, ∏ i, kWeight q (c i) = qd2 q ^ n := by
  rw [← Fintype.prod_sum (fun (_ : Fin n) (b : Bool) => kWeight q b)]
  simp [kWeight, qd2, add_comm]

/-- The pivotal trace `Tr(K^{⊗n} · M)` on `V^{⊗n}` (`K^{⊗n}` is diagonal). -/
noncomputable def pivotalTrace (q : R) {n : ℕ} (M : Matrix (Fin n → Bool) (Fin n → Bool) R) : R :=
  ∑ c, (∏ i, kWeight q (c i)) * M c c

/-- **Stationary measure = normalised pivotal trace.** For every operator `M` on `V^{⊗n}`,
`Tr(K^{⊗n} M)/[2]^n` is the Bernoulli(`ρ_D`) expectation of the diagonal entry of `M`. -/
theorem pivotalTrace_div_eq_expectation (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1))
    {n : ℕ} (M : Matrix (Fin n → Bool) (Fin n → Bool) R) :
    pivotalTrace q M * Ring.inverse (qd2 q ^ n) = ∑ c, (∏ i, siteLaw q (c i)) * M c c := by
  unfold pivotalTrace
  rw [Finset.sum_mul]
  refine Finset.sum_congr rfl (fun c _ => ?_)
  rw [configLaw_eq_pivotal q hq hq2 c]
  ring

/-- The measure is a probability measure: total mass `1`. -/
theorem configLaw_total (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) (hd : IsUnit (qd2 q))
    (n : ℕ) :
    ∑ c : Fin n → Bool, ∏ i, siteLaw q (c i) = 1 := by
  simp_rw [configLaw_eq_pivotal q hq hq2]
  rw [← Finset.sum_mul, pivotalTrace_one]
  exact Ring.mul_inverse_cancel _ (hd.pow n)

/-- The case asked for: `V^{⊗3}`. -/
theorem pivotalTrace_div_eq_expectation_three (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1))
    (M : Matrix (Fin 3 → Bool) (Fin 3 → Bool) R) :
    pivotalTrace q M * Ring.inverse (qd2 q ^ 3) = ∑ c, (∏ i, siteLaw q (c i)) * M c c :=
  pivotalTrace_div_eq_expectation q hq hq2 M

end Pivotal

end QOU.QBeta.MarkovLensBernoulliTwist

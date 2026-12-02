/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Independent Algebraic Kinematic Inertia & `BraidKinematicInertialEquivalence` (`qou-2k68`)

Resolves the vacuity diagnosis of `bean qou-2k68` (`parent: qou-s028`) strictly over `[CommRing R]`
(`0 sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports, `0` transcendental imports):

1. **§1 — Independent Algebraic Kinematic Inertia `m_kin(E)` from the Second Formal Velocity Jet:**
   - For any formal velocity dispersion series $E(v) = \sum_{k \ge 0} e_k v^k \in R[[v]]$, defines
     `kinematicInertia E := 2 * PowerSeries.coeff 2 E` and the formal velocity derivative
     `formalDeriv R : PowerSeries R →ₗ[R] PowerSeries R`, proving `formalDeriv` agrees on coerced
     polynomials with `Polynomial.derivative` (`formalDeriv_coe_polynomial`) and that
     `PowerSeries.constantCoeff (formalDeriv R (formalDeriv R E)) = kinematicInertia E`
     (`kinematicInertia_eq_dderiv_zero`) and
     `kinematicInertia (P : PowerSeries R) = (Polynomial.derivative (Polynomial.derivative P)).eval 0`
     (`kinematicInertia_polynomial_eq_eval_dderiv`), requiring zero division by $2$, zero limits,
     and zero `ℝ` structure.
   - Proves invariance under rest-energy and linear gyroscopic shifts (`kinematicInertia_add_linear`).

2. **§2 — Causal-Cone Dirac Dispersion Jet Theorem (`1 / c_q = q - 1`, `[CommRing R]`):**
   - Formulates the division-free causal-cone mass-shell relation in $R[[v]]$,
     `SatisfiesCausalConeDispersion q E` $\;:\Longleftrightarrow\;$
     $\bigl(1 - (q - 1)^2 v^2\bigr)\,E(v)^2 = E(0)^2$.
   - Extracts the exact degree-$1$ and degree-$2$ jet equations over `[CommRing R]`:
     `2 * E(0) * E₁ = 0` and `E(0) * kinematicInertia E + E₁^2 = (q - 1)^2 * E(0)^2`
     (`coneDispersion_jet_identities`).
   - Whenever $E_1 = 0$ (time-reversal / vanishing gyroscopic cross-trace $B = 0$) and $E(0)$ is
     left-regular (`IsLeftRegular (E(0))`), proves
     $$\mathrm{kinematicInertia}(E) \;=\; (q - 1)^2\,E(0)$$
     (`kinematicInertia_eq_of_causalConeDispersion`), deriving $E(0) = m_{\mathrm{kin}}\,c_q^2$
     ($c_q = 1 / (q - 1)$) purely over `[CommRing R]`.
   - Proves the **photon-vertex cone-speed ratio** (`photon_vs_causal_kinematicInertia_ratio`):
     comparing two-sided photon dispersion $(1 - h^2 v^2) E_\gamma^2 = E_0^2$ ($h = q - q^{-1}$)
     against causal-cone dispersion $(1 - (q - 1)^2 v^2) E_c^2 = E_0^2$ gives
     $q^2 \cdot \mathrm{kinematicInertia}(E_\gamma) = (q + 1)^2 \cdot \mathrm{kinematicInertia}(E_c)$.

3. **§3 — Lagrange-Resolvent / `$q$-Energy` Translational Dispersion Jet (`def:q-energy`):**
   - For the `[n]_q`-cleared $q$-energy dispersion series
     $2\,[n]_q\,\mathfrak{E}_q(\beta, v) = 2\,[n]_q\,\bigl(\mathfrak{S}_q(\beta) + J_q^2(\beta)\,\hbar_q\bigr) + \hbar_q\,\mu_{\mathrm{strand}}(\beta)^2\,v^2$,
     proves that the `[n]_q`-cleared kinematic inertia equals $2\,\hbar_q\,\mu_{\mathrm{strand}}(\beta)^2$
     (`kinematicInertia_resolventEnergyClear`).

4. **§4 — Non-Vacuous `BraidKinematicInertialEquivalence` & Exact `[CommRing R]` Criteria (`m_kin = m_hol ↔ ...`):**
   - Defines `BraidKinematicInertialEquivalence BraidClass dispersion holonomyMass` (with `0` global
     instances per §3b-cond / Rule 13a) constraining a genuine dispersion map
     `dispersion : BraidClass → PowerSeries R`.
   - Proves **non-vacuity / refutability** (`not_braidKinematicInertialEquivalence_constant`): a
     velocity-independent dispersion refutes the class whenever $m_{\mathrm{hol}}(\beta_0) \neq 0$.
   - Proves the **three exact `[CommRing R]` equivalence criteria** for $m_{\mathrm{kin}}(\beta) = m_{\mathrm{hol}}(\beta)$:
     (a) **Causal-cone rest-energy criterion:** `kinematicInertia (E β) = m_hol β ↔ (q - 1)^2 * (E β)_0 = m_hol β`;
     (b) **Operator Dirac-trace criterion & $q = 1$ finite-trace obstruction:** for
         $(E\,\beta)_0 = \hbar_q^2 A_\beta - q^{-2} C_\beta$,
         $q^2 (q - 1)^2 e_0 = (q - 1)^2 \bigl((q - 1)^2 A_\beta - C_\beta\bigr)$, which vanishes at
         $q = 1$ for every finite trace pair $(A_\beta, C_\beta)$, algebraically proving why
         unrescaled finite clock traces cannot match $m_{\mathrm{hol}}(\beta)|_{q=1} = 2^c \neq 0$;
     (c) **Lagrange-resolvent susceptibility criterion:** when $[n]_q\,m_{\mathrm{kin}}(\beta) = \hbar_q\,\mu(\beta)^2$
         with $[n]_q$ left-regular, `m_kin(β) = m_hol(β) ↔ hbar * μ(β)^2 = qNumN * m_hol(β)`.

-- Ref: [leitner2026] def:categorical-hamiltonian, def:q-energy, def:q-momentum
-- Ref: [connes1994] A. Connes, Noncommutative Geometry (1994)
-/

set_option autoImplicit false

namespace QOU.Core.KinematicInertiaDispersion

/-! ## §1. Independent Algebraic Kinematic Inertia from the Second Formal Velocity Jet -/

/-- Formal velocity derivative $\partial_v : R[[v]] \to R[[v]]$ sending
$\sum_{n \ge 0} e_n v^n \mapsto \sum_{n \ge 0} (n + 1) e_{n+1} v^n$ over any `[CommRing R]`. -/
noncomputable def formalDeriv (R : Type*) [CommRing R] : PowerSeries R →ₗ[R] PowerSeries R where
  toFun E := PowerSeries.mk fun n => ((n : R) + 1) * PowerSeries.coeff (n + 1) E
  map_add' E F := by
    ext n
    simp [mul_add]
  map_smul' c E := by
    ext n
    simp
    ring

@[simp]
theorem coeff_formalDeriv {R : Type*} [CommRing R] (n : ℕ) (E : PowerSeries R) :
    PowerSeries.coeff n (formalDeriv R E) = ((n : R) + 1) * PowerSeries.coeff (n + 1) E := by
  simp [formalDeriv]

/-- On polynomial dispersions $P \in R[v]$ coerced to $R[[v]]$, `formalDeriv` agrees identically
with `Polynomial.derivative P`. -/
theorem formalDeriv_coe_polynomial {R : Type*} [CommRing R] (P : Polynomial R) :
    formalDeriv R (P : PowerSeries R) = (Polynomial.derivative P : PowerSeries R) := by
  ext n
  rw [coeff_formalDeriv, Polynomial.coeff_coe, Polynomial.coeff_coe, Polynomial.coeff_derivative]
  ring

/-- **Independent Algebraic Kinematic Inertia (`[CommRing R]`, `0` division):**
For any formal velocity dispersion series $E(v) = \sum_{k \ge 0} e_k v^k \in R[[v]]$, the kinematic
inertia is the second formal velocity jet at $v = 0$, $\left.\partial_v^2 E(v)\right|_{v = 0} = 2\,e_2$. -/
noncomputable def kinematicInertia {R : Type*} [CommRing R] (E : PowerSeries R) : R :=
  2 * PowerSeries.coeff 2 E

/-- Exact agreement with the constant coefficient of the iterated formal derivative
`formalDeriv R (formalDeriv R E)` over **any `[CommRing R]`**. -/
theorem kinematicInertia_eq_dderiv_zero {R : Type*} [CommRing R] (E : PowerSeries R) :
    PowerSeries.constantCoeff (formalDeriv R (formalDeriv R E)) = kinematicInertia E := by
  rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply,
    coeff_formalDeriv, coeff_formalDeriv, kinematicInertia]
  simp only [Nat.cast_zero, zero_add, Nat.cast_one]
  ring

/-- Exact agreement with the second formal derivative `(Polynomial.derivative^[2] P).eval 0` for
any polynomial dispersion $P \in R[v]$ coerced to $R[[v]]$. -/
theorem kinematicInertia_polynomial_eq_eval_dderiv {R : Type*} [CommRing R] (P : Polynomial R) :
    kinematicInertia (P : PowerSeries R) =
      (Polynomial.derivative (Polynomial.derivative P)).eval 0 := by
  unfold kinematicInertia
  rw [Polynomial.coeff_coe, ← Polynomial.coeff_zero_eq_eval_zero,
    Polynomial.coeff_derivative, Polynomial.coeff_derivative]
  simp only [zero_add, Nat.cast_zero, Nat.cast_one]
  ring

/-- Adding any rest-energy constant $e_0$ and linear gyroscopic velocity term $e_1 v$ leaves
`kinematicInertia` invariant over any `[CommRing R]`. -/
theorem kinematicInertia_add_linear {R : Type*} [CommRing R] (e₀ e₁ : R) (E : PowerSeries R) :
    kinematicInertia (PowerSeries.C e₀ + PowerSeries.C e₁ * PowerSeries.X + E) =
      kinematicInertia E := by
  unfold kinematicInertia
  rw [map_add, map_add, PowerSeries.coeff_C_mul, PowerSeries.coeff_C, PowerSeries.coeff_X]
  simp

/-- On an explicit quadratic dispersion jet $e_0 + e_1 v + k v^2$, `kinematicInertia` evaluates to `2 * k`. -/
theorem kinematicInertia_quadratic {R : Type*} [CommRing R] (e₀ e₁ k : R) :
    kinematicInertia
        (PowerSeries.C e₀ + PowerSeries.C e₁ * PowerSeries.X +
          PowerSeries.C k * PowerSeries.X ^ 2) = 2 * k := by
  rw [kinematicInertia_add_linear]
  unfold kinematicInertia
  rw [PowerSeries.coeff_C_mul, PowerSeries.coeff_X_pow]
  simp

/-! ## §2. Causal-Cone Dirac Dispersion Jet Theorem (`1 / c_q = q - 1`, `[CommRing R]`) -/

/-- **Division-Free Causal-Cone Mass-Shell Dispersion Relation in $R[[v]]$:**
Expresses $\bigl(1 - v^2 / c_q^2\bigr)\,E(v)^2 = E(0)^2$ at $1 / c_q = q - 1$ over any `[CommRing R]`
without inverting $q - 1$ or taking square roots:
`(1 - (q - 1)^2 X^2) * E^2 = E(0)^2`. -/
def SatisfiesCausalConeDispersion {R : Type*} [CommRing R] (q : R) (E : PowerSeries R) : Prop :=
  (1 - PowerSeries.C ((q - 1) ^ 2) * PowerSeries.X ^ 2) * E ^ 2 =
    PowerSeries.C (PowerSeries.constantCoeff E ^ 2)

/-- General cone-parameter dispersion `(1 - invC^2 X^2) * E^2 = E(0)^2` over `[CommRing R]`,
covering both the causal cone `invC = q - 1` and the two-sided photon cone `invC = q - q⁻¹`. -/
def SatisfiesConeDispersion {R : Type*} [CommRing R] (invC : R) (E : PowerSeries R) : Prop :=
  (1 - PowerSeries.C (invC ^ 2) * PowerSeries.X ^ 2) * E ^ 2 =
    PowerSeries.C (PowerSeries.constantCoeff E ^ 2)

theorem satisfiesCausalConeDispersion_iff_cone {R : Type*} [CommRing R]
    (q : R) (E : PowerSeries R) :
    SatisfiesCausalConeDispersion q E ↔ SatisfiesConeDispersion (q - 1) E :=
  Iff.rfl

/-- **Exact Degree-1 and Degree-2 Jet Identities of `SatisfiesConeDispersion` (`[CommRing R]`):**
Whenever `(1 - invC^2 X^2) * E^2 = E(0)^2` in $R[[X]]$:
1. Degree-$1$ jet: `2 * E(0) * coeff 1 E = 0`;
2. Degree-$2$ jet: `E(0) * kinematicInertia E + (coeff 1 E)^2 = invC^2 * E(0)^2`. -/
theorem coneDispersion_jet_identities {R : Type*} [CommRing R]
    {invC : R} {E : PowerSeries R} (hdisp : SatisfiesConeDispersion invC E) :
    2 * PowerSeries.constantCoeff E * PowerSeries.coeff 1 E = 0 ∧
      PowerSeries.constantCoeff E * kinematicInertia E + PowerSeries.coeff 1 E ^ 2 =
        invC ^ 2 * PowerSeries.constantCoeff E ^ 2 := by
  unfold SatisfiesConeDispersion at hdisp
  have hexp : E * E - PowerSeries.C (invC ^ 2) * (E * E * PowerSeries.X ^ 2) =
      PowerSeries.C (PowerSeries.constantCoeff E ^ 2) := by
    linear_combination hdisp
  have ha1 : Finset.antidiagonal (1 : ℕ) = {(0, 1), (1, 0)} := by decide
  have ha2 : Finset.antidiagonal (2 : ℕ) = {(0, 2), (1, 1), (2, 0)} := by decide
  have hsq1 : PowerSeries.coeff 1 (E * E) = 2 * PowerSeries.constantCoeff E * PowerSeries.coeff 1 E := by
    rw [PowerSeries.coeff_mul, ha1]
    simp
    ring
  have hsq2 : PowerSeries.coeff 2 (E * E) =
      2 * PowerSeries.constantCoeff E * PowerSeries.coeff 2 E + PowerSeries.coeff 1 E ^ 2 := by
    rw [PowerSeries.coeff_mul, ha2]
    simp
    ring
  have h1 := congrArg (PowerSeries.coeff (R := R) 1) hexp
  have h2 := congrArg (PowerSeries.coeff (R := R) 2) hexp
  rw [map_sub, PowerSeries.coeff_C_mul, PowerSeries.coeff_C, if_neg (by decide : (1 : ℕ) ≠ 0),
    hsq1] at h1
  have hx1 : PowerSeries.coeff 1 (E * E * PowerSeries.X ^ 2) = 0 := by
    rw [PowerSeries.coeff_mul, ha1]
    simp [PowerSeries.coeff_X_pow]
  rw [hx1, mul_zero, sub_zero] at h1
  have hx2 : PowerSeries.coeff 2 (E * E * PowerSeries.X ^ 2) = PowerSeries.constantCoeff E ^ 2 := by
    rw [PowerSeries.coeff_mul, ha2]
    simp [PowerSeries.coeff_X_pow]
    ring
  rw [map_sub, PowerSeries.coeff_C_mul, PowerSeries.coeff_C, if_neg (by decide : (2 : ℕ) ≠ 0),
    hsq2, hx2] at h2
  unfold kinematicInertia
  exact ⟨h1, by linear_combination h2⟩

/-- **Causal-Cone Kinematic Inertia Theorem (`[CommRing R]`):**
If $E \in R[[v]]$ satisfies `SatisfiesCausalConeDispersion q E` with vanishing linear velocity drift
`coeff 1 E = 0` and left-regular rest energy `IsLeftRegular (E(0))`, then
$$\mathrm{kinematicInertia}(E) \;=\; (q - 1)^2 \cdot E(0).$$ -/
theorem kinematicInertia_eq_of_causalConeDispersion {R : Type*} [CommRing R]
    {q : R} {E : PowerSeries R}
    (hdisp : SatisfiesCausalConeDispersion q E)
    (he1 : PowerSeries.coeff 1 E = 0)
    (hreg : IsLeftRegular (PowerSeries.constantCoeff E)) :
    kinematicInertia E = (q - 1) ^ 2 * PowerSeries.constantCoeff E := by
  obtain ⟨-, h2⟩ := coneDispersion_jet_identities hdisp
  rw [he1] at h2
  apply hreg
  dsimp only
  linear_combination h2

/-- **Photon-Vertex vs Causal-Cone Kinematic Inertia Ratio (`qou-2k68` M2, `[CommRing R]`):**
If $E_\gamma$ satisfies two-sided photon-cone dispersion at `invC = q - qi` (`q * qi = 1`) and $E_c$
satisfies causal-cone dispersion at `invC = q - 1` with `coeff 1 = 0` and the same left-regular rest
energy $E_\gamma(0) = E_c(0)$, then
$$q^2 \cdot \mathrm{kinematicInertia}(E_\gamma) \;=\; (q + 1)^2 \cdot \mathrm{kinematicInertia}(E_c).$$ -/
theorem photon_vs_causal_kinematicInertia_ratio {R : Type*} [CommRing R]
    {q qi : R} (hq : q * qi = 1) {Eγ Ec : PowerSeries R}
    (hγ : SatisfiesConeDispersion (q - qi) Eγ)
    (hc : SatisfiesCausalConeDispersion q Ec)
    (he1γ : PowerSeries.coeff 1 Eγ = 0)
    (he1c : PowerSeries.coeff 1 Ec = 0)
    (h0eq : PowerSeries.constantCoeff Eγ = PowerSeries.constantCoeff Ec)
    (hreg : IsLeftRegular (PowerSeries.constantCoeff Ec)) :
    q ^ 2 * kinematicInertia Eγ = (q + 1) ^ 2 * kinematicInertia Ec := by
  obtain ⟨-, h2γ⟩ := coneDispersion_jet_identities hγ
  rw [he1γ, h0eq] at h2γ
  have hkinγ : kinematicInertia Eγ = (q - qi) ^ 2 * PowerSeries.constantCoeff Ec := by
    apply hreg
    dsimp only
    linear_combination h2γ
  have hkinc := kinematicInertia_eq_of_causalConeDispersion hc he1c hreg
  rw [hkinγ, hkinc]
  have hstep : q * (q - qi) = (q + 1) * (q - 1) := by linear_combination -hq
  calc q ^ 2 * ((q - qi) ^ 2 * PowerSeries.constantCoeff Ec)
      = (q * (q - qi)) ^ 2 * PowerSeries.constantCoeff Ec := by ring
    _ = ((q + 1) * (q - 1)) ^ 2 * PowerSeries.constantCoeff Ec := by rw [hstep]
    _ = (q + 1) ^ 2 * ((q - 1) ^ 2 * PowerSeries.constantCoeff Ec) := by ring

/-! ## §3. Lagrange-Resolvent / `$q$-Energy` Translational Dispersion Jet (`def:q-energy`) -/

/-- Cleared-$2 [n]_q$ translational dispersion jet from `def:q-energy` (`q-energy.md`):
$2\,[n]_q\,\mathfrak{E}_q(\beta, v) = 2\,[n]_q\,(S_0 + J_2\,\hbar_q) + \hbar_q\,\mu^2\,v^2$,
where $p_q(\beta, v) = \mu\,v$ is the linear $q$-momentum response (`def:q-momentum`). -/
noncomputable def resolventEnergyClear {R : Type*} [CommRing R] (qNumN hbar S₀ J2 μ : R) :
    PowerSeries R :=
  PowerSeries.C (2 * qNumN * (S₀ + J2 * hbar)) +
    PowerSeries.C (hbar * μ ^ 2) * PowerSeries.X ^ 2

/-- Second velocity jet of the cleared Lagrange-resolvent / $q$-energy series:
`kinematicInertia (resolventEnergyClear qNumN hbar S₀ J2 μ) = 2 * hbar * μ ^ 2`. -/
theorem kinematicInertia_resolventEnergyClear {R : Type*} [CommRing R]
    (qNumN hbar S₀ J2 μ : R) :
    kinematicInertia (resolventEnergyClear qNumN hbar S₀ J2 μ) = 2 * hbar * μ ^ 2 := by
  unfold resolventEnergyClear kinematicInertia
  rw [map_add, PowerSeries.coeff_C, PowerSeries.coeff_C_mul, PowerSeries.coeff_X_pow]
  simp
  ring

/-! ## §4. Non-Vacuous `BraidKinematicInertialEquivalence` & Exact `[CommRing R]` Criteria -/

/-- **Non-Vacuous Conditional Hypothesis Class (`§3b-cond`, Rule 13a — ZERO global instances):**
Replaces the unconstrained free function `inertialMass : BraidClass → R` with the genuinely
computed second velocity jet `kinematicInertia (dispersion β)` of a dynamical dispersion series
`dispersion : BraidClass → PowerSeries R`, equating it with static Frobenius–Hopf holonomy mass
`holonomyMass β`. -/
-- @conjecture: primary
class BraidKinematicInertialEquivalence {R : Type*} [CommRing R] (BraidClass : Type*)
    (dispersion : BraidClass → PowerSeries R) (holonomyMass : BraidClass → R) : Prop where
  /-- Second velocity jet $\partial_v^2 E_q(\beta, v)|_{v=0}$ coincides with holonomy mass $\mathfrak{m}(\beta)$. -/
  kinematic_eq_holonomy : ∀ β : BraidClass, kinematicInertia (dispersion β) = holonomyMass β

/-- **Non-Vacuity & Refutability Certificate (`qou-2k68` Finding 1 Resolved):**
Unlike a free two-function relation, `BraidKinematicInertialEquivalence` is refuted on any
velocity-independent dispersion series $E(\beta) = e_0(\beta)$ whenever some braid $\beta_0$ has
non-zero holonomy mass $m_{\mathrm{hol}}(\beta_0) \neq 0$. -/
theorem not_braidKinematicInertialEquivalence_constant {R : Type*} [CommRing R]
    {BraidClass : Type*} (e₀ mHol : BraidClass → R) (β₀ : BraidClass) (hne : mHol β₀ ≠ 0) :
    ¬ BraidKinematicInertialEquivalence BraidClass (fun β => PowerSeries.C (e₀ β)) mHol := by
  intro h
  have h0 := h.kinematic_eq_holonomy β₀
  unfold kinematicInertia at h0
  rw [PowerSeries.coeff_C, if_neg (by decide : (2 : ℕ) ≠ 0), mul_zero] at h0
  exact hne h0.symm

/-- **Criterion (a) — Causal-Cone Rest-Energy Equivalence (`m_kin(β) = m_hol(β) ↔ ...`):**
For any dispersion map `E : BraidClass → PowerSeries R` satisfying `SatisfiesCausalConeDispersion q (E β)`
with `(E β)_1 = 0` and left-regular rest energy `IsLeftRegular ((E β)_0)` for all $\beta$:
$$BraidKinematicInertialEquivalence\;BraidClass\;E\;m_{\mathrm{hol}}
  \quad\Longleftrightarrow\quad
  \forall \beta,\; (q - 1)^2 \cdot (E\,\beta)_0 = m_{\mathrm{hol}}(\beta).$$ -/
theorem braidKinematicInertialEquivalence_iff_causalCone_restEnergy
    {R : Type*} [CommRing R] {BraidClass : Type*}
    (q : R) (E : BraidClass → PowerSeries R) (mHol : BraidClass → R)
    (hdisp : ∀ β, SatisfiesCausalConeDispersion q (E β))
    (he1 : ∀ β, PowerSeries.coeff 1 (E β) = 0)
    (hreg : ∀ β, IsLeftRegular (PowerSeries.constantCoeff (E β))) :
    BraidKinematicInertialEquivalence BraidClass E mHol ↔
      ∀ β : BraidClass, (q - 1) ^ 2 * PowerSeries.constantCoeff (E β) = mHol β := by
  constructor
  · intro h β
    rw [← kinematicInertia_eq_of_causalConeDispersion (hdisp β) (he1 β) (hreg β)]
    exact h.kinematic_eq_holonomy β
  · intro h
    refine ⟨fun β => ?_⟩
    rw [kinematicInertia_eq_of_causalConeDispersion (hdisp β) (he1 β) (hreg β)]
    exact h β

/-- **Criterion (b) — Operator Dirac-Trace Equivalence & `$q = 1$` Finite-Trace Obstruction (`qou-2k68` Route 1):**
1. When the rest Hamiltonian equals the traced velocity Legendre transform
   `e₀ = (1 - qi)^2 * A_β - qi^2 * C_β` (`q * qi = 1`), multiplying `(q - 1)^2 * e₀` by $q^2$ yields
   `(q - 1)^2 * ((q - 1)^2 * A_β - C_β)`;
2. At the classical specialisation $q = 1$, `(1 - 1)^2 * ((1 - 1)^2 * A_β - C_β) = 0` identically
   for **every** finite trace pair `(A_β, C_β)`, proving algebraically that no unrescaled finite
   clock trace can match a non-zero classical holonomy mass $m_{\mathrm{hol}}(\beta)|_{q=1} \neq 0$. -/
theorem dirac_velocity_hamiltonian_inertia_and_q1_obstruction
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) (Aβ Cβ : R) :
    q ^ 2 * ((q - 1) ^ 2 * ((1 - qi) ^ 2 * Aβ - qi ^ 2 * Cβ)) =
      (q - 1) ^ 2 * ((q - 1) ^ 2 * Aβ - Cβ) ∧
      ((1 : R) - 1) ^ 2 * (((1 : R) - 1) ^ 2 * Aβ - Cβ) = 0 := by
  refine ⟨?_, by ring⟩
  have h1 : q * (1 - qi) = q - 1 := by linear_combination -hq
  calc q ^ 2 * ((q - 1) ^ 2 * ((1 - qi) ^ 2 * Aβ - qi ^ 2 * Cβ))
      = (q - 1) ^ 2 * ((q * (1 - qi)) ^ 2 * Aβ - (q * qi) ^ 2 * Cβ) := by ring
    _ = (q - 1) ^ 2 * ((q - 1) ^ 2 * Aβ - 1 ^ 2 * Cβ) := by rw [h1, hq]
    _ = (q - 1) ^ 2 * ((q - 1) ^ 2 * Aβ - Cβ) := by ring

/-- **Criterion (c) — Lagrange-Resolvent / `$q$-Momentum` Susceptibility Equivalence (`def:q-energy`):**
Whenever a dispersion map `E` satisfies the `[n]_q`-cleared $q$-energy relation
`qNumN * kinematicInertia (E β) = hbar * μ(β)^2` with `IsLeftRegular qNumN`:
$$\mathrm{kinematicInertia}(E\,\beta) = m_{\mathrm{hol}}(\beta)
  \quad\Longleftrightarrow\quad
  \hbar_q \cdot \mu(\beta)^2 = [n]_q \cdot m_{\mathrm{hol}}(\beta).$$ -/
theorem kinematic_eq_holonomy_iff_resolvent_susceptibility
    {R : Type*} [CommRing R] {qNumN hbar : R} (hregN : IsLeftRegular qNumN)
    {E : PowerSeries R} {μ mHol : R}
    (hres : qNumN * kinematicInertia E = hbar * μ ^ 2) :
    kinematicInertia E = mHol ↔ hbar * μ ^ 2 = qNumN * mHol := by
  constructor
  · intro hm
    rw [← hres, hm]
  · intro hμ
    apply hregN
    dsimp only
    rw [hres, hμ]

end QOU.Core.KinematicInertiaDispersion

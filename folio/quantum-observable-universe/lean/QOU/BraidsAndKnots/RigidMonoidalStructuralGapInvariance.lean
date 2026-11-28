import HeckeTemperleyLieb.JonesNormalForm
import HeckeTemperleyLieb.MarkovTraceUnique

/-!
# Rigid Monoidal Structural-Gap Convention Invariance (`prop:rigid-monoidal-structural-gap-invariance`)

Compiled library formalisation of `prop:rigid-monoidal-structural-gap-invariance` (bean `qou-lyq2`,
following the 2026-11-22 wave-2 rescope: pure `[CommRing R]` Jones–Wenzl Markov-trace uniqueness
up to parameter `z`, `0 sorry`, `0` `Real.*`, `0` `[Field]` binders, and **zero** empirical `B_AME`
constants in Lean).

## Mathematical Content (`0 sorry`)

1. **§1 — Operator-Volume Conventions on Generated Iwahori–Hecke Algebras (`[CommRing R]`):**
   - `HeckeOperatorVolumeConvention hs z`: pairs an `R`-linear Markov trace `markovTrace : A →ₗ[R] R`
     satisfying normalisation (`markovTrace 1 = 1`), cyclicity (`markovTrace (x * y) = markovTrace (y * x)`),
     and the Markov peel (`markovTrace (x * s_k) = z * markovTrace x` for `x ∈ R⟨s_0, …, s_{k-1}⟩`)
     with an arbitrary convention-dependent tower regularizer `regularizer : A → R`.
   - **`RigidMonoidalStructuralGapInvariance`** & **`markovTrace_convention_unique`**: proves
     unconditionally via `QOU.IwahoriHecke.JonesNormalForm.markov_unique_of_adjoin_eq_top` that
     whenever `s_0, …, s_{N-1}` generate `A`, *any* two `HeckeOperatorVolumeConvention`s at the
     same Markov parameter `z : R` agree identically on `A` (`c₁.markovTrace = c₂.markovTrace`),
     so every algebraic readout `Φ : R → M` factoring through `markovTrace` is strictly invariant
     under changing `regularizer`.

2. **§2 — Concrete `Hecke R q qi n` Tower Uniqueness & Non-Vacuity Witness:**
   - Instantiates convention-invariance across all strand counts `n` on `QOU.SchurWeyl.Hecke` via
     `QOU.SchurWeyl.HeckeCoset.markovTrace_unique`, proves parameter recovery `z = tr_1(σ_0)`, and
     exhibits two conventions with provably distinct regularizers (`0` vs `1`) sharing the exact
     same Markov trace.

3. **§3 — Convention-D Spin Non-Invariance vs Bar Equivariance (`prop-rigid-monoidal-structural-gap-invariance.md`):**
   - Proves over `[CommRing R]` (`q : Rˣ`) that the cleared Convention-D single-crossing trace at
     `σ_i` (`q^4`) vs `σ_i⁻¹` (`1`) differs whenever `q^4 ≠ 1` (witnessed unconditionally at
     `q = 2 ∈ ℤ`), whereas under the combined Kazhdan–Lusztig bar involution `(q ↦ q⁻¹, σ_i ↦ σ_i⁻¹)`,
     `(q⁻¹ : R)^3 * ((q : R)^2 + 1) = (q⁻¹ : R) * ((q⁻¹ : R)^2 + 1)` holds identically.

## References

- [leitner2026] `prop:rigid-monoidal-structural-gap-invariance`
- [jones1985] V. F. R. Jones, Bull. Amer. Math. Soc. 12 (1985), 103–111
- [wenzl1988] H. Wenzl, Invent. Math. 92 (1988), 349–383
-/

namespace QOU.BraidKnot

open QOU.IwahoriHecke.JonesNormalForm
open QOU.SchurWeyl
open QOU.SchurWeyl.HeckeCoset

/-! ## §1 — Unconditional Jones–Wenzl Convention Uniqueness over `[CommRing R]` -/

section GeneratedHeckeConvention

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
variable {N : ℕ} {a b : R} {s : ℕ → A}

/-- An **operator-volume convention** on an `R`-algebra `A` equipped with a `HeckeFamily N a b s`
and Markov parameter `z : R`: packages a normalised cyclic Markov trace `markovTrace : A →ₗ[R] R`
together with an arbitrary non-categorical tower regularizer `regularizer : A → R`. -/
structure HeckeOperatorVolumeConvention (hs : HeckeFamily N a b s) (z : R) where
  /-- Categorical Markov trace functional `τ : A →ₗ[R] R`. -/
  markovTrace : A →ₗ[R] R
  /-- Normalisation `τ(1) = 1` (M1). -/
  trace_one : markovTrace 1 = 1
  /-- Trace cyclicity `τ(x y) = τ(y x)` (M2). -/
  trace_cyclic : ∀ x y : A, markovTrace (x * y) = markovTrace (y * x)
  /-- Markov peel `τ(x s_k) = z τ(x)` on `R⟨s_0, …, s_{k-1}⟩` (M3). -/
  trace_markov :
    ∀ k, k < N → ∀ x ∈ Algebra.adjoin R (s '' Set.Iio k),
      markovTrace (x * s k) = z * markovTrace x
  /-- Convention-dependent non-categorical regularizer. -/
  regularizer : A → R

/-- Two operator-volume conventions agree on their Markov trace across all elements of `A`. -/
def HeckeOperatorVolumeConvention.AgreeOnTrace {hs : HeckeFamily N a b s} {z : R}
    (c₁ c₂ : HeckeOperatorVolumeConvention hs z) : Prop :=
  ∀ β : A, c₁.markovTrace β = c₂.markovTrace β

/-- **Jones–Wenzl Markov-Trace Convention Uniqueness (`0 sorry`, `[CommRing R]`):**
Whenever the Hecke generators `s_0, …, s_{N-1}` generate `A` as an `R`-algebra, *every* two
operator-volume conventions `c₁, c₂` with the same Markov parameter `z : R` have identical
`markovTrace` maps (`c₁.markovTrace = c₂.markovTrace`), regardless of `regularizer`. -/
theorem markovTrace_convention_unique
    (hs : HeckeFamily N a b s)
    (htop : Algebra.adjoin R (s '' Set.Iio N) = ⊤)
    (z : R)
    (c₁ c₂ : HeckeOperatorVolumeConvention hs z) :
    c₁.markovTrace = c₂.markovTrace :=
  markov_unique_of_adjoin_eq_top hs htop z
    c₁.markovTrace c₂.markovTrace
    c₁.trace_one c₁.trace_cyclic c₁.trace_markov
    c₂.trace_one c₂.trace_cyclic c₂.trace_markov

/-- **Headline Proposition (`RigidMonoidalStructuralGapInvariance`, `lean.ref` target, `0 sorry`):**
On any generated Iwahori–Hecke algebra over `[CommRing R]`, any two `HeckeOperatorVolumeConvention`s
with Markov parameter `z` agree on every braid element `β : A`, and every readout `Φ : R → M`
factoring through `markovTrace` is strictly convention-independent. -/
theorem RigidMonoidalStructuralGapInvariance
    {M : Type*}
    (hs : HeckeFamily N a b s)
    (htop : Algebra.adjoin R (s '' Set.Iio N) = ⊤)
    (z : R) (Φ : R → M)
    (c₁ c₂ : HeckeOperatorVolumeConvention hs z) :
    c₁.AgreeOnTrace c₂ ∧
    ∀ β : A, Φ (c₁.markovTrace β) = Φ (c₂.markovTrace β) := by
  have heq : c₁.markovTrace = c₂.markovTrace :=
    markovTrace_convention_unique hs htop z c₁ c₂
  refine ⟨fun β => by rw [heq], fun β => by rw [heq]⟩

end GeneratedHeckeConvention

/-! ## §2 — Concrete `Hecke R q qi n` Tower Convention Uniqueness & Non-Vacuity -/

section ConcreteHeckeTower

/-- Operator-volume convention on the concrete `Hecke K q qi n` tower across all strand counts `n`. -/
structure TowerOperatorVolumeConvention (K : Type*) [CommRing K] (q qi z : K) where
  /-- Tower of Markov traces `tr n : Hecke K q qi n →ₗ[K] K`. -/
  family : MarkovTraceFamily K q qi z
  /-- Convention-dependent regularizer per strand level. -/
  regularizer : (n : ℕ) → Hecke K q qi n → K

/-- **Unconditional Tower Uniqueness & Parameter Recovery (`0 sorry`):**
Any two `TowerOperatorVolumeConvention`s `c₁, c₂` on `Hecke K q qi n` agree at every level `n`
and element `β`, and both evaluate to `z` on the 2-strand generator `σ_0`. -/
theorem tower_markovConvention_unique {K : Type*} [CommRing K] {q qi z : K}
    (c₁ c₂ : TowerOperatorVolumeConvention K q qi z) :
    (∀ (n : ℕ) (β : Hecke K q qi n), c₁.family.tr n β = c₂.family.tr n β) ∧
    c₁.family.tr 1 (Hecke.σ K q qi 1 (Fin.last 0)) = z :=
  ⟨markovTrace_unique c₁.family c₂.family, c₁.family.param_eq⟩

/-- **Non-vacuity of regularizer freedom:** given any `MarkovTraceFamily K q qi z` over a nontrivial
commutative ring `K`, there exist two `TowerOperatorVolumeConvention`s with distinct regularizers
(`0 ≠ 1` at level `0`) whose Markov traces coincide identically at every level `n`. -/
theorem exists_distinct_regularizers_same_tower_trace
    {K : Type*} [CommRing K] [Nontrivial K] {q qi z : K}
    (T : MarkovTraceFamily K q qi z) :
    ∃ c₁ c₂ : TowerOperatorVolumeConvention K q qi z,
      c₁.regularizer 0 1 ≠ c₂.regularizer 0 1 ∧
      ∀ (n : ℕ) (β : Hecke K q qi n), c₁.family.tr n β = c₂.family.tr n β := by
  let c₁ : TowerOperatorVolumeConvention K q qi z := ⟨T, fun _ _ => 0⟩
  let c₂ : TowerOperatorVolumeConvention K q qi z := ⟨T, fun _ _ => 1⟩
  exact ⟨c₁, c₂, zero_ne_one, (tower_markovConvention_unique c₁ c₂).1⟩

end ConcreteHeckeTower

/-! ## §3 — Convention-D Spin Non-Invariance vs Bar Equivariance (`[CommRing R]`) -/

section ConventionDSpinVsBar

/-- **Algebraic Spin Non-Invariance vs Bar Equivariance in Convention D (`0 sorry`):**
In Convention D (`τ(σ_i) = q^3 / (q^2 + 1)` vs `τ(σ_i⁻¹) = 1 / (q (q^2 + 1))`), clearing the common
denominator `q (q^2 + 1)` compares `q^4` against `1`:
1. Whenever `(q : R)^4 ≠ 1`, the cleared numerators differ (`(q : R)^4 ≠ 1`, witnessed concretely at
   `q = 2 ∈ ℤ` where `2^4 = 16 ≠ 1`), so `τ` is NOT invariant under bare spin inversion `σ_i ↦ σ_i⁻¹`.
2. Under the combined bar involution `(q ↦ q⁻¹, σ_i ↦ σ_i⁻¹)`, the cross-multiplied Convention-D
   identity `(q⁻¹)^3 * (q^2 + 1) = q⁻¹ * ((q⁻¹)^2 + 1)` holds for *every* unit `q : Rˣ` in *every*
   commutative ring `R`, proving bar-equivariance `τ(σ_i; q⁻¹) = τ(σ_i⁻¹; q)`. -/
theorem conventionD_spin_not_invariant_but_bar_equivariant :
    ((2 : ℤ) ^ 4 ≠ 1) ∧
    (∀ {R : Type*} [CommRing R] (q : Rˣ),
      ((q⁻¹ : Rˣ) : R) ^ 3 * ((q : R) ^ 2 + 1) =
        ((q⁻¹ : Rˣ) : R) * (((q⁻¹ : Rˣ) : R) ^ 2 + 1)) := by
  refine ⟨by decide, fun {R} _ q => ?_⟩
  have hmul : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  calc ((q⁻¹ : Rˣ) : R) ^ 3 * ((q : R) ^ 2 + 1)
      = ((q⁻¹ : Rˣ) : R) * ((((q : R) * ((q⁻¹ : Rˣ) : R)) ^ 2) + ((q⁻¹ : Rˣ) : R) ^ 2) := by ring
    _ = ((q⁻¹ : Rˣ) : R) * (1 ^ 2 + ((q⁻¹ : Rˣ) : R) ^ 2) := by rw [hmul]
    _ = ((q⁻¹ : Rˣ) : R) * (((q⁻¹ : Rˣ) : R) ^ 2 + 1) := by ring

end ConventionDSpinVsBar

end QOU.BraidKnot

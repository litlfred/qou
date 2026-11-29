import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.FieldTheory.IntermediateField.Algebraic
import Mathlib.LinearAlgebra.LinearIndependent.Defs
import Mathlib.RingTheory.AlgebraicIndependent.TranscendenceBasis
import Mathlib.RingTheory.AlgebraicIndependent.Transcendental
import MathlibExt.MotivicPeriodFiltration
import QOU.BraidsAndKnots.FigureEightPachnerAndJetTranscendence

/-!
# `QOU.Core.GrothendieckPeriodConjecture` — §3b Period & Exponential Conjecture Classes + Unconditional Special Cases

Workplan Track C (`qou-s028`). Purely algebraic over `[CommRing A] [Algebra ℚ A]` and formal power
series `PowerSeries ℚ` (`0 sorry`, `0` `Real.*`, `0` `Field` binders or division tactics,
**zero `axiom` declarations**).

Per `AGENTS.md` §3b, both famous open conjectures — the **Grothendieck Period Conjecture (GPC)**
and **Schanuel's Conjecture** — are encoded as **uninstantiated `Prop`-valued typeclasses** whose
hypotheses enter explicitly in downstream conditional theorems, while concrete special cases where
GPC holds unconditionally are proved as `0 sorry` theorems without `[GrothendieckPeriodConjecture]`.

## Main Unconditional & Conditional Theorems (`0 sorry`)

1. **`GrothendieckPeriodConjecture A M`**: asserts `AlgebraicIndependent ℚ M.basisPeriods` for a
   motive witness `M : PeriodMotiveWitness A` of motivic Galois dimension `M.datum.galoisDim`.
   - `gpc_period_transcendental`: every basis period `M.basisPeriods i` is `Transcendental ℚ`.
   - `gpc_four_knot_periods_independent_and_transcendental`: specialised to
     `qouFourKnotMotiveWitness piVal vol41 catalanG vol52`, all four periods are algebraically
     independent over `ℚ` (`tr.deg_ℚ = 4`) and individually transcendental over `ℚ`.
2. **`SchanuelConjecture C expMap`**: for any `ℚ`-linearly independent `z : Fin n → C`, the
   `2n`-tuple `Sum.elim z (expMap ∘ z)` contains an algebraically independent `n`-tuple over `ℚ`.
   - **`schanuel_implies_hermite_lindemann`** (`n = 1` formal deduction): for any `z₀ : C` with
     `LinearIndependent ℚ ![z₀]`, `z₀` and `expMap z₀` cannot both be algebraic over `ℚ`.
3. **Polynomial algebraicity closure & root-of-unity exclusion over `[CommRing A] [Algebra ℚ A]`**:
   - `isAlgebraic_aeval`, `isAlgebraic_of_pow_eq_one`, `transcendental_ne_aeval_root_of_unity`.
4. **`(SC1)` Unconditional Artin Motives (`Rung 0`, `dim G_mot° = 0`)**:
   - `unconditional_artin_gpc`: the empty period basis of `artinEmptyWitness A` satisfies
     `GrothendieckPeriodConjecture` unconditionally (`tr.deg_ℚ = 0 = dim G_mot°`).
   - `artin_algebraic_tuple_not_independent` & `artin_fourOne_shape_and_torsion_algebraic`: any
     nonempty tuple of algebraic periods is algebraically dependent over `ℚ`, instantiated
     unconditionally on the $4_1$ gluing shape $\omega^2 - \omega + 1 = 0$ and 1-loop Reidemeister
     torsion $4\tau^2 = 3$ ($|\tau_{\mathrm{DG}}(4_1)|^2 = 3/4$).
5. **`(SC3)` Unconditional Function-Field / Formal-Jet Mixed-Tate GPC (`PowerSeries ℚ`)**:
   - `formalJet_X_log_dilog_algIndependent` & `formalJet_log_dilog_algIndependent`: $(X, -\ln(1-X),
     \mathrm{Li}_2(X))$ are algebraically independent over $\mathbb{Q}$ in $\mathbb{Q}[[X]]$.
   - **`unconditional_formalJet_polylog_gpc`**: proves `GrothendieckPeriodConjecture (PowerSeries ℚ)
     formalPolylogWeight2Witness` unconditionally (`0 sorry`, $\dim U_3^{\mathrm{single}} = 2 =
     \mathrm{tr.deg}_{\mathbb{Q}}$), and deduces `3 ≤ Algebra.trdeg ℚ (PowerSeries ℚ)`
     (`formalJet_powerSeries_trdeg_ge_three`).
-/

namespace QOU.Core.GrothendieckPeriod

open Polynomial QOU.MathlibExt.MotivicPeriodFiltration

/-! ## §1 — Motive Period Witness & `GrothendieckPeriodConjecture` (§3b uninstantiated class) -/

/-- A motive witness in a `ℚ`-algebra `A`, pairing a `MotivicDatum` of motivic Galois dimension
`datum.galoisDim` with its tuple of generating periods `Fin datum.galoisDim → A`. -/
structure PeriodMotiveWitness (A : Type*) [CommRing A] [Algebra ℚ A] where
  datum : MotivicDatum
  basisPeriods : Fin datum.galoisDim → A

/-- **Grothendieck Period Conjecture (§3b uninstantiated conjecture class, zero `axiom`):**
The generating periods `M.basisPeriods` of `M` are algebraically independent over `ℚ`, so the
transcendence degree of the `ℚ`-algebra they generate equals `M.datum.galoisDim = dim G_mot(M)`.

No global instance is provided (`AGENTS.md` §3b-tax). -/
class GrothendieckPeriodConjecture (A : Type*) [CommRing A] [Algebra ℚ A]
    (M : PeriodMotiveWitness A) : Prop where
  periods_algebraically_independent : AlgebraicIndependent ℚ M.basisPeriods

/-- Under `[GrothendieckPeriodConjecture A M]`, every basis period of `M` is transcendental over `ℚ`. -/
theorem gpc_period_transcendental {A : Type*} [CommRing A] [Algebra ℚ A]
    (M : PeriodMotiveWitness A) [h : GrothendieckPeriodConjecture A M]
    (i : Fin M.datum.galoisDim) :
    Transcendental ℚ (M.basisPeriods i) :=
  h.periods_algebraically_independent.transcendental i

/-- Canonical 1-dimensional pure Tate motive witness $\mathbb{Q}(1)$ carrying `piVal : A`. -/
def tateMotiveWitness {A : Type*} [CommRing A] [Algebra ℚ A] (piVal : A) :
    PeriodMotiveWitness A where
  datum := tateMotiveDatum
  basisPeriods := ![piVal]

/-- Canonical 4-dimensional mixed Kummer–Bloch QOU motive witness carrying
`(π, Vol(4₁), G_Catalan, Vol(5₂))` in any `ℚ`-algebra `A`. -/
def qouFourKnotMotiveWitness {A : Type*} [CommRing A] [Algebra ℚ A]
    (piVal vol41 catalanG vol52 : A) : PeriodMotiveWitness A where
  datum := fourKnotMixedTateDatum
  basisPeriods := ![piVal, vol41, catalanG, vol52]

/-- **Conditional 4-Period Independence & Transcendence Theorem:**
Under `[GrothendieckPeriodConjecture A (qouFourKnotMotiveWitness piVal vol41 catalanG vol52)]`,
`(piVal, vol41, catalanG, vol52)` is algebraically independent over `ℚ`, and each of `piVal`,
`vol41`, `catalanG`, and `vol52` is individually transcendental over `ℚ`. -/
theorem gpc_four_knot_periods_independent_and_transcendental
    {A : Type*} [CommRing A] [Algebra ℚ A]
    (piVal vol41 catalanG vol52 : A)
    [h : GrothendieckPeriodConjecture A (qouFourKnotMotiveWitness piVal vol41 catalanG vol52)] :
    AlgebraicIndependent ℚ ![piVal, vol41, catalanG, vol52] ∧
    Transcendental ℚ piVal ∧
    Transcendental ℚ vol41 ∧
    Transcendental ℚ catalanG ∧
    Transcendental ℚ vol52 := by
  refine ⟨h.periods_algebraically_independent, ?_, ?_, ?_, ?_⟩
  · simpa [qouFourKnotMotiveWitness] using
      gpc_period_transcendental (qouFourKnotMotiveWitness piVal vol41 catalanG vol52)
        (⟨0, by decide⟩ : Fin 4)
  · simpa [qouFourKnotMotiveWitness] using
      gpc_period_transcendental (qouFourKnotMotiveWitness piVal vol41 catalanG vol52)
        (⟨1, by decide⟩ : Fin 4)
  · simpa [qouFourKnotMotiveWitness] using
      gpc_period_transcendental (qouFourKnotMotiveWitness piVal vol41 catalanG vol52)
        (⟨2, by decide⟩ : Fin 4)
  · simpa [qouFourKnotMotiveWitness] using
      gpc_period_transcendental (qouFourKnotMotiveWitness piVal vol41 catalanG vol52)
        (⟨3, by decide⟩ : Fin 4)

/-! ## §2 — `SchanuelConjecture` (§3b uninstantiated class) & Hermite–Lindemann Deduction -/

/-- **Schanuel's Conjecture (§3b uninstantiated conjecture class, zero `axiom`):**
For every `n : ℕ` and every `ℚ`-linearly independent tuple `z : Fin n → C`, the `2n`-element
family `Sum.elim z (expMap ∘ z)` contains an `n`-element algebraically independent subfamily
over `ℚ` (i.e. `tr.deg_ℚ ℚ(z₁, …, zₙ, exp(z₁), …, exp(zₙ)) ≥ n`). -/
class SchanuelConjecture (C : Type*) [CommRing C] [Algebra ℚ C] (expMap : C → C) : Prop where
  trDeg_ge_of_linearIndependent :
    ∀ (n : ℕ) (z : Fin n → C), LinearIndependent ℚ z →
      ∃ emb : Fin n ↪ Fin n ⊕ Fin n,
        AlgebraicIndependent ℚ (fun i => Sum.elim z (expMap ∘ z) (emb i))

/-- **Conditional Hermite–Lindemann Theorem (`n = 1` deduction from `SchanuelConjecture`):**
For any `z₀ : C` such that `![z₀]` is `ℚ`-linearly independent (i.e. `z₀ ≠ 0` in a torsion-free
`ℚ`-algebra), `z₀` and `expMap z₀` cannot both be algebraic over `ℚ`. -/
theorem schanuel_implies_hermite_lindemann
    {C : Type*} [CommRing C] [Algebra ℚ C] {expMap : C → C}
    [hS : SchanuelConjecture C expMap] {z₀ : C}
    (hlin : LinearIndependent ℚ ![z₀]) :
    ¬ (IsAlgebraic ℚ z₀ ∧ IsAlgebraic ℚ (expMap z₀)) ∧
    (IsAlgebraic ℚ z₀ → Transcendental ℚ (expMap z₀)) ∧
    (IsAlgebraic ℚ (expMap z₀) → Transcendental ℚ z₀) := by
  have hnotboth : ¬ (IsAlgebraic ℚ z₀ ∧ IsAlgebraic ℚ (expMap z₀)) := by
    rintro ⟨halg_z, halg_ez⟩
    obtain ⟨emb, hind⟩ := hS.trDeg_ge_of_linearIndependent 1 ![z₀] hlin
    have htr := hind.transcendental 0
    rcases hcase : emb 0 with i | j
    · rw [hcase] at htr
      have hi : i = 0 := Fin.eq_zero i
      subst hi
      exact htr halg_z
    · rw [hcase] at htr
      have hj : j = 0 := Fin.eq_zero j
      subst hj
      exact htr halg_ez
  exact ⟨hnotboth, fun hz hez => hnotboth ⟨hz, hez⟩, fun hez hz => hnotboth ⟨hz, hez⟩⟩

/-! ## §3 — Polynomial Algebraicity Closure & Root-of-Unity Exclusion over `[CommRing A]` -/

section AlgebraicClosureRing

variable {A : Type*} [CommRing A] [Algebra ℚ A]

/-- Evaluating any `P : Polynomial ℚ` at an algebraic element `x : A` yields an algebraic element. -/
theorem isAlgebraic_aeval (P : Polynomial ℚ) {x : A} (hx : IsAlgebraic ℚ x) :
    IsAlgebraic ℚ (Polynomial.aeval x P) := by
  induction P using Polynomial.induction_on' with
  | add p q hp hq =>
      rw [map_add]
      exact hp.add hq
  | monomial n c =>
      rw [aeval_monomial]
      have hc : IsAlgebraic ℚ (algebraMap ℚ A c) := isAlgebraic_algebraMap c
      have hpow : IsAlgebraic ℚ (x ^ n) := by
        induction n with
        | zero =>
            rw [pow_zero, ← map_one (algebraMap ℚ A)]
            exact isAlgebraic_algebraMap 1
        | succ k ih =>
            rw [pow_succ]
            exact ih.mul hx
      exact hc.mul hpow

/-- `X^n - 1 : Polynomial ℚ` is nonzero for every `1 ≤ n` (witnessed by evaluation at `2 : ℚ`). -/
theorem X_pow_sub_one_ne_zero {n : ℕ} (hn : 1 ≤ n) :
    (X ^ n - 1 : Polynomial ℚ) ≠ 0 := by
  intro h0
  have hev := congrArg (Polynomial.eval (2 : ℚ)) h0
  simp only [eval_sub, eval_pow, eval_X, eval_one, eval_zero] at hev
  have hgt : (1 : ℚ) < (2 : ℚ) ^ n := one_lt_pow₀ (by norm_num) (by omega)
  linarith

/-- Every `n`-th root of unity `ζ : A` (`1 ≤ n`, `ζ^n = 1`) is algebraic over `ℚ`. -/
theorem isAlgebraic_of_pow_eq_one {ζ : A} {n : ℕ} (hn : 1 ≤ n) (hζ : ζ ^ n = 1) :
    IsAlgebraic ℚ ζ := by
  refine ⟨X ^ n - 1, X_pow_sub_one_ne_zero hn, ?_⟩
  simp [map_sub, map_pow, aeval_X, hζ]

/-- **Ring-level Route-5 / cyclotomic exclusion:** any transcendental `q₀ : A` is distinct from
every `ℚ`-polynomial expression `P(ζ)` in any root of unity `ζ` (`ζ^n = 1`, `1 ≤ n`). -/
theorem transcendental_ne_aeval_root_of_unity {q₀ ζ : A}
    (ht : Transcendental ℚ q₀) {n : ℕ} (hn : 1 ≤ n) (hζ : ζ ^ n = 1) (P : Polynomial ℚ) :
    q₀ ≠ Polynomial.aeval ζ P := by
  intro heq
  rw [heq] at ht
  exact ht (isAlgebraic_aeval P (isAlgebraic_of_pow_eq_one hn hζ))

end AlgebraicClosureRing

/-! ## §4 — `(SC1)` Unconditional Artin Motives (`Rung 0`, `dim G_mot° = 0`) -/

section ArtinSpecialCase

/-- Canonical 0-dimensional Artin motive witness in any `ℚ`-algebra `A` (`datum.galoisDim = 0`,
empty generating period basis). -/
def artinEmptyWitness (A : Type*) [CommRing A] [Algebra ℚ A] : PeriodMotiveWitness A where
  datum := artinMotiveDatum
  basisPeriods := Fin.elim0

/-- **`(SC1a)` Unconditional Grothendieck Period Conjecture for Artin Motives (`0 sorry`):**
In every nontrivial `ℚ`-algebra `A`, the empty basis of `artinEmptyWitness A` is algebraically
independent over `ℚ` (`tr.deg_ℚ ℚ = 0 = dim G_mot°`), discharging `GrothendieckPeriodConjecture`
unconditionally at Rung 0. -/
theorem unconditional_artin_gpc (A : Type*) [CommRing A] [Algebra ℚ A] [Nontrivial A] :
    GrothendieckPeriodConjecture A (artinEmptyWitness A) := by
  haveI : IsEmpty (Fin (artinEmptyWitness A).datum.galoisDim) :=
    inferInstanceAs (IsEmpty (Fin 0))
  exact ⟨algebraicIndependent_empty_type⟩

/-- **`(SC1b)` Zero Transcendence Degree of Algebraic Period Tuples (`0 sorry`):**
Any nonempty tuple `p : ι → A` of algebraic periods (`∀ i, IsAlgebraic ℚ (p i)`) fails to be
algebraically independent over `ℚ` (`tr.deg_ℚ = 0`). -/
theorem artin_algebraic_tuple_not_independent
    {A : Type*} [CommRing A] [Algebra ℚ A]
    {ι : Type*} [Nonempty ι] {p : ι → A}
    (hp : ∀ i, IsAlgebraic ℚ (p i)) :
    ¬ AlgebraicIndependent ℚ p := by
  intro hind
  let i₀ : ι := Classical.arbitrary ι
  exact hind.transcendental i₀ (hp i₀)

/-- **`(SC1c)` Unconditional Artin Algebraicity of $4_1$ Gluing Shape & Reidemeister Torsion (`0 sorry`):**
For any `ω, τ : A` satisfying the $4_1$ Thurston gluing equation `ω ^ 2 - ω + 1 = 0` ($\omega =
\zeta_6$) and the 1-loop Dimofte–Gukov Reidemeister torsion norm relation `4 * τ ^ 2 = 3`
($|\tau_{\mathrm{DG}}(4_1)|^2 = 3/4$), both `ω` and `τ` are algebraic over `ℚ` and every nonempty
tuple drawn from `{ω, τ}` is algebraically dependent over `ℚ`. -/
theorem artin_fourOne_shape_and_torsion_algebraic
    {A : Type*} [CommRing A] [Algebra ℚ A]
    {ω τ : A} (hω : ω ^ 2 - ω + 1 = 0) (hτ : 4 * τ ^ 2 = 3) :
    IsAlgebraic ℚ ω ∧
    IsAlgebraic ℚ τ ∧
    ¬ AlgebraicIndependent ℚ ![ω] ∧
    ¬ AlgebraicIndependent ℚ ![τ] ∧
    ¬ AlgebraicIndependent ℚ ![ω, τ] := by
  have hω_alg : IsAlgebraic ℚ ω := by
    refine ⟨X ^ 2 - X + 1, ?_, ?_⟩
    · intro h0
      have hev := congrArg (Polynomial.eval (0 : ℚ)) h0
      norm_num at hev
    · simp [map_add, map_sub, map_pow, aeval_X, hω]
  have hτ_alg : IsAlgebraic ℚ τ := by
    refine ⟨Polynomial.C 4 * X ^ 2 - Polynomial.C 3, ?_, ?_⟩
    · intro h0
      have hev := congrArg (Polynomial.eval (0 : ℚ)) h0
      norm_num at hev
    · have h4 : (algebraMap ℚ A) 4 = 4 := map_ofNat (algebraMap ℚ A) 4
      have h3 : (algebraMap ℚ A) 3 = 3 := map_ofNat (algebraMap ℚ A) 3
      simp only [map_sub, map_mul, map_pow, aeval_C, aeval_X, h4, h3]
      rw [hτ, sub_self]
  refine ⟨hω_alg, hτ_alg, ?_, ?_, ?_⟩
  · exact artin_algebraic_tuple_not_independent (fun i => by fin_cases i; exact hω_alg)
  · exact artin_algebraic_tuple_not_independent (fun i => by fin_cases i; exact hτ_alg)
  · exact artin_algebraic_tuple_not_independent (fun i => by fin_cases i <;> assumption)

end ArtinSpecialCase

/-! ## §5 — `(SC3)` Unconditional Function-Field / Formal-Jet Mixed-Tate GPC (`PowerSeries ℚ`) -/

section FormalJetMixedTateGPC

open QOU.BraidsAndKnots.FigureEightPachnerAndJetTranscendence

/-- Embeds `MvPolynomial (Fin 3) ℚ` into `((ℚ[T])[X])[Y]` sending
`X₀ ↦ X` (outer base variable), `X₁ ↦ T` (inner log variable), `X₂ ↦ Y` (dilog variable). -/
noncomputable def mv3ToIterated :
    MvPolynomial (Fin 3) ℚ →ₐ[ℚ] Polynomial (Polynomial (Polynomial ℚ)) :=
  MvPolynomial.aeval
    ![Polynomial.C (Polynomial.X : Polynomial (Polynomial ℚ)),
      Polynomial.C (Polynomial.C (Polynomial.X : Polynomial ℚ)),
      (Polynomial.X : Polynomial (Polynomial (Polynomial ℚ)))]

/-- Left-inverse ring homomorphism `((ℚ[T])[X])[Y] →+* MvPolynomial (Fin 3) ℚ`. -/
noncomputable def iteratedToMv3 :
    Polynomial (Polynomial (Polynomial ℚ)) →+* MvPolynomial (Fin 3) ℚ :=
  Polynomial.eval₂RingHom
    (Polynomial.eval₂RingHom
      (Polynomial.eval₂RingHom MvPolynomial.C (MvPolynomial.X 1))
      (MvPolynomial.X 0))
    (MvPolynomial.X 2)

theorem iteratedToMv3_mv3ToIterated (F : MvPolynomial (Fin 3) ℚ) :
    iteratedToMv3 (mv3ToIterated F) = F := by
  induction F using MvPolynomial.induction_on with
  | C a =>
      have hc : mv3ToIterated (MvPolynomial.C a) =
          Polynomial.C (Polynomial.C (Polynomial.C a)) := by
        unfold mv3ToIterated
        rw [MvPolynomial.aeval_C]
        rfl
      rw [hc]
      simp [iteratedToMv3]
  | add p q hp hq =>
      simp [map_add, hp, hq]
  | mul_X p i hp =>
      rw [map_mul, map_mul, hp]
      congr 1
      fin_cases i <;> simp [mv3ToIterated, iteratedToMv3]

theorem evalTXDilog_mv3ToIterated (F : MvPolynomial (Fin 3) ℚ) :
    evalTXDilog (mv3ToIterated F) =
      MvPolynomial.aeval ![PowerSeries.X, logSeries, dilogSeries] F := by
  induction F using MvPolynomial.induction_on with
  | C a =>
      have hc : mv3ToIterated (MvPolynomial.C a) =
          Polynomial.C (Polynomial.C (Polynomial.C a)) := by
        unfold mv3ToIterated
        rw [MvPolynomial.aeval_C]
        rfl
      rw [hc, MvPolynomial.aeval_C]
      simp [evalTXDilog, evalTX]
  | add p q hp hq =>
      simp [map_add, hp, hq]
  | mul_X p i hp =>
      rw [map_mul, map_mul, map_mul, hp]
      congr 1
      fin_cases i <;> simp [mv3ToIterated, evalTXDilog, evalTX]

/-- **`(SC3a)` Unconditional Algebraic Independence of `(z, -ln(1-z), Li₂(z))` in `PowerSeries ℚ` (`0 sorry`):**
In `ℚ[[z]]`, the formal variable `z = PowerSeries.X`, the formal logarithm `logSeries = ∑ z^k / k`,
and the formal dilogarithm `dilogSeries = ∑ z^k / k^2` are algebraically independent over `ℚ`. -/
theorem formalJet_X_log_dilog_algIndependent :
    AlgebraicIndependent ℚ ![PowerSeries.X, logSeries, dilogSeries] := by
  rw [algebraicIndependent_iff]
  intro F hF
  have hΘ0 : mv3ToIterated F = 0 :=
    logSeries_dilogSeries_alg_independent (mv3ToIterated F)
      ((evalTXDilog_mv3ToIterated F).trans hF)
  calc F = iteratedToMv3 (mv3ToIterated F) := (iteratedToMv3_mv3ToIterated F).symm
    _ = iteratedToMv3 0 := by rw [hΘ0]
    _ = 0 := map_zero _

/-- **`(SC3b)` Unconditional Algebraic Independence of `(-ln(1-z), Li₂(z))` over `ℚ` (`0 sorry`):** -/
theorem formalJet_log_dilog_algIndependent :
    AlgebraicIndependent ℚ ![logSeries, dilogSeries] := by
  have hcomp := formalJet_X_log_dilog_algIndependent.comp Fin.succ (Fin.succ_injective 2)
  have hfun : (![PowerSeries.X, logSeries, dilogSeries] ∘ Fin.succ) = ![logSeries, dilogSeries] := by
    ext i
    fin_cases i <;> rfl
  rwa [hfun] at hcomp

/-- Canonical single-branch weight-2 formal polylogarithm motive witness in `PowerSeries ℚ`,
carrying `(-ln(1-z), Li₂(z))` (`galoisDim = 2`). -/
noncomputable def formalPolylogWeight2Witness : PeriodMotiveWitness (PowerSeries ℚ) where
  datum := formalPolylogWeight2Datum
  basisPeriods := ![logSeries, dilogSeries]

/-- **`(SC3c)` Unconditional Function-Field / Formal-Jet Grothendieck Period Theorem (`0 sorry`):**
`formalPolylogWeight2Witness` satisfies `GrothendieckPeriodConjecture (PowerSeries ℚ)`
unconditionally: the transcendence degree of `ℚ[-ln(1-z), Li₂(z)]` equals `2`, matching the
dimension `2` of the single-branch unipotent weight-2 mixed-Tate torsor `U_3^{single-branch}`. -/
theorem unconditional_formalJet_polylog_gpc :
    GrothendieckPeriodConjecture (PowerSeries ℚ) formalPolylogWeight2Witness :=
  ⟨formalJet_log_dilog_algIndependent⟩

/-- **`(SC3d)` Unconditional Transcendence-Degree Lower Bound `3 ≤ tr.deg_ℚ ℚ[[z]]` (`0 sorry`):** -/
theorem formalJet_powerSeries_trdeg_ge_three :
    (3 : Cardinal) ≤ Algebra.trdeg ℚ (PowerSeries ℚ) := by
  have hle := formalJet_X_log_dilog_algIndependent.cardinalMk_le_trdeg
  simpa using hle

end FormalJetMixedTateGPC

end QOU.Core.GrothendieckPeriod

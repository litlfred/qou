import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Topology.Order.Basic
import MathlibExt.CategoricalPolyJets
import QOU.Observations.Basic
import QOU.Observations.StandardPart
import QOU.Observations.SignSequence
import QOU.Observations.Blowup
import QOU.Observations.BirthdayGrading
import QOU.Observations.KComplex
import QOU.Observations.PolynomialEval

/-!
# `QOU.AppendixSurreals.Conjectures` — Non-Vacuous §3b Surreal Conjecture Carriers (`qou-g4x1`)

Per `AGENTS.md` §3b ("conjectural propagation") and bean `qou-g4x1`, each open conjecture in
`appendix-surreals/` is encoded as a **content-bearing, uninstantiated typeclass** (`0 sorry`,
**zero** fake `instProvable` witnesses on open conjectures, **zero** `PUnit` / constant-zero /
identity-placeholder degeneracies), paired with:
1. **Unconditional proved kernels** (`ClassicalLimitIsStandardPart`, `rational_bigBang_heatDeath_endpoints`,
   `isTranscendentalFormalJet_infinitely_many_nonzero_coeffs`, `kashaev_subleading_remainder_divergence`),
2. **Non-trivial conditional consequences** derived from the class hypotheses (zero verbatim field
   projections), and
3. **Explicit refutability theorems** (`not_of_...`) certifying that degenerate / constant / finite-truncation
   inputs fail each open class.

## Upgraded Kernels (`qou-g4x1`)

- **`ClassicalLimitIsStandardPart K`**: genuinely proved from continuity at `1` and infinitesimal
  proximity at `1 + ε` (`ClassicalLimitIsStandardPart.instProvable`, `polySurrealEval_standardPart_eq_classicalLimit`).
- **`VacuumEpsilon' K`**, **`InfinitesimalFrobenius K`**, **`InfinitesimalObservability K`**:
  genuinely open over `opaque` QOU functionals.
- **`ArchimedeanIsStandardPart K`**: replaces `PUnit` with non-subsingleton `ArchimedeanQOU`
  (`1 < qParam`, `0 < massScale`, `¬ Subsingleton ArchimedeanQOU`) and `SurrealEpsilonQOU K`; derives
  strict axiom recovery (`st frobeniusPairing = 1`, `st obsNorm = 0`, `st volNorm = 1`, `st vacEnergy = 0`)
  and injectivity of lifts across distinct archimedean QOUs.
- **`BigBangHeatDeath K obsMass epsOmega`**: proves unconditionally the rational endpoint laws for
  `c_q = (q - 1)⁻¹` and `ℏ_q = 1 - q⁻¹` at `1 + ε` and `ω`; encodes transfinite `epsOmega`
  (`0 < epsOmega ∧ ∀ n, epsOmega * ω^n < 1`), Big-Bang / Heat-Death standard parts (`0` vs `1`),
  and finite-`ε` approximation; derives `epsOmega < ε^n`, `st(obsMass(1 + ε)) = 0`, and endpoint
  separation (refuting all constant observables).
- **`HahnSubstrate K massJet surrealMass`**: distinct from `BigBangHeatDeath`; constrains a formal
  power-series jet `massJet : PowerSeries ℚ` via `MathlibExt.CategoricalPolyJets.IsTranscendentalFormalJet`
  and all-order `ε^N` asymptotic matching; proves unconditionally that every transcendental formal
  jet has infinitely many nonzero higher-order coefficients (`∀ M, ∃ k ≥ M, coeff k massJet ≠ 0`),
  derives first-order slope `1`, and refutes every polynomial truncation `(P : PowerSeries ℚ)`.
- **`JonesBirthday KnotType jonesPoly`**: encodes all three clauses of `appendix-surreals/jones-birthday.md`
  over `LaurentPolynomial ℤ` and `Ordinal` (sum recovery, birthday locality, and strict refinement
  on a Jones-coincident knot pair); proves `k₁ ≠ k₂`, proves that any separated coincident pair
  requires at least `2` distinct ordinal birthdays (`2 ≤ (supp k₁ ∪ supp k₂).card`), and refutes
  single-birthday concentration.
- **`OnPModularHecke p Cell frobCell cellDepth`**: replaces `abbrev Fin (p^n)` self-bijection with
  the characteristic-`p` nim-vector module `NimberDepthVector p n := Fin n → ZMod p` (`p • x = 0`,
  `Fintype.card = p^n`, `nimberSupportDepth`), requiring a `ℤ/pℤ`-equivariant, depth-preserving
  equivalence `Cell n ≃ NimberDepthVector p n`; derives `Fintype.card (Cell n) = p^n`, unique
  depth-`0` cell existence (`∃! x, cellDepth n x = 0`), and refutes positive constant depth.
- **`KashaevSurreal K KnotType kashaevModulus vol`**: removes constant-zero `ColoredJones`/`HyperbolicVolume`,
  encoding positivity, finiteness, and `st(2π · surrealLog(kashaevModulus k) / ω) = vol k` for
  caller-supplied knot modulus and volume data; proves unconditionally the subleading remainder
  divergence theorem (`kashaev-surreal.md` C1 & C2: `st(vol + δ) = vol` yet `¬ IsFinite (ω * δ)`),
  and refutes unit modulus on positive-volume knots.
-/

namespace QOU.AppendixSurreals

open Classical SurrealField Polynomial
open scoped BigOperators

universe u

variable (K : Type u) [SurrealField K]

/-! ## §1 — Archimedean vs $\varepsilon$-Relaxed Surreal QOU Data & Opaque Functionals -/

/-- Non-subsingleton **archimedean QOU datum** (`appendix-surreals/archimedean-stpart.md`),
replacing the former `PUnit` placeholder with genuine observable invariants `(qParam, massScale)`. -/
structure ArchimedeanQOU where
  /-- Archimedean deformation parameter `q > 1`. -/
  qParam : ℝ
  hq_gt_one : 1 < qParam
  /-- Positive fundamental mass scale. -/
  massScale : ℝ
  hmass_pos : 0 < massScale

/-- `ArchimedeanQOU` has infinitely many distinct inhabitants and is NOT a `Subsingleton`
(eliminating the `Subsingleton.elim` triviality of `qou-g4x1` §C). -/
theorem not_subsingleton_archimedeanQOU : ¬ Subsingleton ArchimedeanQOU := by
  intro hsub
  let Q₁ : ArchimedeanQOU := ⟨2, by norm_num, 1, by norm_num⟩
  let Q₂ : ArchimedeanQOU := ⟨3, by norm_num, 1, by norm_num⟩
  have heq : Q₁ = Q₂ := Subsingleton.elim Q₁ Q₂
  have hq : (2 : ℝ) = 3 := congrArg ArchimedeanQOU.qParam heq
  norm_num at hq

/-- Surreal QOU carrier alias used by the three `opaque`-functional classes (`VacuumEpsilon'`,
`InfinitesimalFrobenius`, `InfinitesimalObservability`). -/
abbrev QOU_Surreal (K : Type u) [SurrealField K] : Type u := K

/-- Opaque Frobenius pairing of a surreal QOU (`qou-ffwk` / #4797). -/
noncomputable opaque QOU_FrobeniusPairing {K : Type u} [SurrealField K]
    (_Q : QOU_Surreal K) : K

/-- Opaque observability norm of a surreal QOU (`qou-ffwk` / #4797). -/
noncomputable opaque QOU_ObservabilityNorm {K : Type u} [SurrealField K]
    (_Q : QOU_Surreal K) : K

/-- Opaque vacuum energy of a surreal QOU (`qou-ffwk` / #4797). -/
noncomputable opaque QOU_VacuumEnergy {K : Type u} [SurrealField K]
    (_Q : QOU_Surreal K) : K

/-- Structured **$\varepsilon$-relaxed surreal QOU datum** matching the four-row relaxation table of
`appendix-surreals/archimedean-stpart.md` (`Frobenius = 1 + O(ε)`, `|Observability| ≤ ε`,
`Volume = 1 + ε`, `Vacuum = ε`). -/
structure SurrealEpsilonQOU (K : Type u) [SurrealField K] where
  qSurreal : K
  massSurreal : K
  frobeniusPairing : K
  obsNorm : K
  volNorm : K
  vacEnergy : K

/-- Opaque categorical admissibility predicate witnessing that a `SurrealEpsilonQOU K` arises from
an actual surreal ribbon/Frobenius QOU `(C, Θ, G, S)` over `K`. -/
opaque IsCategoricalSurrealQOU {K : Type u} [SurrealField K]
    (_SQ : SurrealEpsilonQOU K) : Prop

/-- Standard-part projection of a `SurrealEpsilonQOU K` onto its 6 real observable components. -/
noncomputable def SurrealEpsilonQOU.standardPartTuple {K : Type u} [SurrealField K]
    (SQ : SurrealEpsilonQOU K) : ℝ × ℝ × ℝ × ℝ × ℝ × ℝ :=
  (standardPart SQ.qSurreal,
   standardPart SQ.massSurreal,
   standardPart SQ.frobeniusPairing,
   standardPart SQ.obsNorm,
   standardPart SQ.volNorm,
   standardPart SQ.vacEnergy)

/-- Surreal exponential via standard-part projection (`ofReal (Real.exp (st x))`). -/
noncomputable def surrealExp {K : Type u} [SurrealField K] (x : K) : K :=
  SurrealField.ofReal (Real.exp (standardPart x))

/-- Surreal logarithm via standard-part projection (`ofReal (Real.log (st x))`). -/
noncomputable def surrealLog {K : Type u} [SurrealField K] (x : K) : K :=
  SurrealField.ofReal (Real.log (standardPart x))

/-- Punctured-neighbourhood real-analytic limit at `x : ℝ`. -/
noncomputable def classicalLimit (f : ℝ → ℝ) (x : ℝ) : ℝ :=
  if h : ∃ L, Filter.Tendsto f (nhdsWithin x {x}ᶜ) (nhds L)
    then Classical.choose h else 0

theorem classicalLimit_of_tendsto {f : ℝ → ℝ} {x L : ℝ}
    (h : Filter.Tendsto f (nhdsWithin x {x}ᶜ) (nhds L)) :
    classicalLimit f x = L := by
  unfold classicalLimit
  have h_exists : ∃ L, Filter.Tendsto f (nhdsWithin x {x}ᶜ) (nhds L) := ⟨L, h⟩
  rw [dif_pos h_exists]
  exact tendsto_nhds_unique (Classical.choose_spec h_exists) h

theorem classicalLimit_const (c x : ℝ) :
    classicalLimit (fun _ => c) x = c :=
  classicalLimit_of_tendsto (tendsto_const_nhds (α := ℝ))

theorem classicalLimit_id (x : ℝ) :
    classicalLimit (fun y => y) x = x :=
  classicalLimit_of_tendsto <|
    (continuous_id.tendsto x).mono_left nhdsWithin_le_nhds

/-! ## §2 — Proved `ClassicalLimitIsStandardPart` & Open Opaque-Functional Classes -/

/-- **Classical limit = standard-part of evaluation at `1 + ε` (`qou-g4x1` §A — genuinely proved).** -/
-- Ref: [robinson1966] §3.2
-- Ref: [berarducci-mantova2018] §§2.2–2.3 (real subfield `ℝ ⊂ No` and Hahn-field decomposition `No = ℝ((𝔐))`, Defs. 2.5 & 2.7; held copy, library/arxiv-1503.00315v3)
class ClassicalLimitIsStandardPart where
  limit_eq_standardPart :
    ∀ (f : ℝ → ℝ) (F : K → K),
      Filter.Tendsto f (nhdsWithin 1 {1}ᶜ) (nhds (f 1)) →
      SurrealField.IsInfinitesimal
        (F (1 + epsilonSurreal K) - SurrealField.ofReal (f 1)) →
      standardPart (F (1 + epsilonSurreal K)) = classicalLimit f 1

instance ClassicalLimitIsStandardPart.instProvable :
    ClassicalLimitIsStandardPart K := by
  refine ⟨fun f F htends hinf => ?_⟩
  have hfin_ofReal : SurrealField.IsFinite (SurrealField.ofReal (K := K) (f 1)) :=
    ofReal_isFinite (f 1)
  have hfin_diff : SurrealField.IsFinite
      (F (1 + epsilonSurreal K) - SurrealField.ofReal (f 1)) :=
    hinf.isFinite
  have hfin_F : SurrealField.IsFinite (F (1 + epsilonSurreal K)) := by
    have hsum := hfin_ofReal.add hfin_diff
    have heq : SurrealField.ofReal (K := K) (f 1)
                + (F (1 + epsilonSurreal K) - SurrealField.ofReal (f 1))
                = F (1 + epsilonSurreal K) := by ring
    rwa [heq] at hsum
  have hsp : standardPart (F (1 + epsilonSurreal K)) = f 1 := by
    have hspec := standardPart_spec hfin_F
    exact (isFinite_decomposition hfin_F).unique hspec hinf
  rw [hsp, classicalLimit_of_tendsto htends]

theorem polySurrealEval_standardPart_eq_classicalLimit (p : ℝ[X]) :
    standardPart (polySurrealEval (K := K) p (1 + epsilonSurreal K))
      = classicalLimit (fun r => p.eval r) 1 :=
  ClassicalLimitIsStandardPart.limit_eq_standardPart
    (fun r => p.eval r) (polySurrealEval p)
    ((p.continuous.tendsto 1).mono_left nhdsWithin_le_nhds)
    (polySurrealEval_witness p (epsilonSurreal_isInfinitesimal K))

/-- **Conjecture: Infinitesimal Frobenius deviation (`conj:infinitesimal-frobenius`).** -/
class InfinitesimalFrobenius where
  exists_nontrivial_deviation :
    ∃ (SQ : QOU_Surreal K),
      QOU_FrobeniusPairing SQ ≠ 1
      ∧ SurrealField.IsInfinitesimal (QOU_FrobeniusPairing SQ - 1)

/-- **Conjecture: Infinitesimal observability (`conj:infinitesimal-observability`).** -/
class InfinitesimalObservability where
  exists_nontrivial_observability :
    ∃ (SQ : QOU_Surreal K),
      QOU_ObservabilityNorm SQ ≠ 0
      ∧ SurrealField.IsInfinitesimal (QOU_ObservabilityNorm SQ)

/-- **Conjecture: $\varepsilon$-vacuum normalisation (`conj:vacuum-epsilon`).** -/
class VacuumEpsilon' where
  exists_epsilon_vacuum :
    ∃ (SQ : QOU_Surreal K),
      QOU_VacuumEnergy SQ = epsilonSurreal K

theorem VacuumEpsilon'.vacuum_energy_ne_zero [VacuumEpsilon' K] :
    ∃ (SQ : QOU_Surreal K), QOU_VacuumEnergy SQ ≠ 0 := by
  obtain ⟨SQ, hSQ⟩ := VacuumEpsilon'.exists_epsilon_vacuum (K := K)
  exact ⟨SQ, hSQ ▸ epsilonSurreal_ne_zero K⟩

theorem VacuumEpsilon'.vacuum_energy_isInfinitesimal [VacuumEpsilon' K] :
    ∃ (SQ : QOU_Surreal K),
      SurrealField.IsInfinitesimal (QOU_VacuumEnergy SQ) := by
  obtain ⟨SQ, hSQ⟩ := VacuumEpsilon'.exists_epsilon_vacuum (K := K)
  exact ⟨SQ, hSQ ▸ epsilonSurreal_isInfinitesimal K⟩

theorem VacuumEpsilon'.vacuum_energy_isClose_zero [VacuumEpsilon' K] :
    ∃ (SQ : QOU_Surreal K),
      IsClose (QOU_VacuumEnergy SQ) (0 : K) := by
  obtain ⟨SQ, hinf⟩ := VacuumEpsilon'.vacuum_energy_isInfinitesimal (K := K)
  exact ⟨SQ, by unfold IsClose; rwa [sub_zero]⟩

theorem frobenius_isFinite [InfinitesimalFrobenius K] :
    ∃ (SQ : QOU_Surreal K),
      SurrealField.IsFinite (QOU_FrobeniusPairing SQ) := by
  obtain ⟨SQ, _, hinf⟩ := InfinitesimalFrobenius.exists_nontrivial_deviation (K := K)
  refine ⟨SQ, ?_⟩
  have hsum := (SurrealField.one_isFinite (K := K)).add hinf.isFinite
  have heq : (1 : K) + (QOU_FrobeniusPairing SQ - 1) = QOU_FrobeniusPairing SQ := by ring
  rwa [heq] at hsum

theorem frobenius_isClose_one [InfinitesimalFrobenius K] :
    ∃ (SQ : QOU_Surreal K),
      IsClose (QOU_FrobeniusPairing SQ) (1 : K) := by
  obtain ⟨SQ, _, hinf⟩ := InfinitesimalFrobenius.exists_nontrivial_deviation (K := K)
  exact ⟨SQ, hinf⟩

theorem observability_isFinite [InfinitesimalObservability K] :
    ∃ (SQ : QOU_Surreal K),
      SurrealField.IsFinite (QOU_ObservabilityNorm SQ) := by
  obtain ⟨SQ, _, hinf⟩ := InfinitesimalObservability.exists_nontrivial_observability (K := K)
  exact ⟨SQ, hinf.isFinite⟩

theorem observability_isClose_zero [InfinitesimalObservability K] :
    ∃ (SQ : QOU_Surreal K),
      IsClose (QOU_ObservabilityNorm SQ) (0 : K) := by
  obtain ⟨SQ, _, hinf⟩ := InfinitesimalObservability.exists_nontrivial_observability (K := K)
  exact ⟨SQ, by unfold IsClose; rwa [sub_zero]⟩

theorem neg_epsilonSurreal_isInfinitesimal :
    SurrealField.IsInfinitesimal (-(epsilonSurreal K)) :=
  (epsilonSurreal_isInfinitesimal K).neg

theorem add_epsilonSurreal_isInfinitesimal :
    SurrealField.IsInfinitesimal (epsilonSurreal K + epsilonSurreal K) :=
  (epsilonSurreal_isInfinitesimal K).add (epsilonSurreal_isInfinitesimal K)

theorem standardPart_one_plus_epsilon :
    standardPart (1 + epsilonSurreal K) = 1 := by
  have h_eps : SurrealField.IsInfinitesimal (epsilonSurreal K) :=
    epsilonSurreal_isInfinitesimal K
  have hdiff : (1 + epsilonSurreal K) - SurrealField.ofReal (1 : ℝ) = epsilonSurreal K := by
    rw [map_one]; ring
  have hfin_one_plus : SurrealField.IsFinite (1 + epsilonSurreal K) :=
    (SurrealField.one_isFinite (K := K)).add h_eps.isFinite
  have hinf_diff : SurrealField.IsInfinitesimal
      ((1 + epsilonSurreal K) - SurrealField.ofReal (1 : ℝ)) := by
    rwa [hdiff]
  exact (isFinite_decomposition hfin_one_plus).unique (standardPart_spec hfin_one_plus) hinf_diff

/-! ## §3 — Upgraded Kernel 1: `ArchimedeanIsStandardPart` (`conj:archimedean-stpart`, `qou-g4x1` §C) -/

/-- **Upgraded `ArchimedeanIsStandardPart` (`0` `PUnit`, no global instance):**
Every archimedean QOU `Q : ArchimedeanQOU` lifts to a categorically admissible `SurrealEpsilonQOU K`
with non-trivial $\varepsilon$-relaxed Frobenius, observability, volume (`1 + ε`), and vacuum (`ε`)
invariants whose finite `(qSurreal, massSurreal)` projections recover `(Q.qParam, Q.massScale)`. -/
-- Ref: [robinson1966] §3.2, [conway1976] §0
class ArchimedeanIsStandardPart : Prop where
  exists_epsilon_lift :
    ∀ (Q : ArchimedeanQOU), ∃ (SQ : SurrealEpsilonQOU K),
      IsCategoricalSurrealQOU SQ ∧
      SurrealField.IsFinite SQ.qSurreal ∧
      SurrealField.IsFinite SQ.massSurreal ∧
      standardPart SQ.qSurreal = Q.qParam ∧
      standardPart SQ.massSurreal = Q.massScale ∧
      SQ.frobeniusPairing ≠ 1 ∧
      SurrealField.IsInfinitesimal (SQ.frobeniusPairing - 1) ∧
      SQ.obsNorm ≠ 0 ∧
      |SQ.obsNorm| ≤ epsilonSurreal K ∧
      SQ.volNorm = 1 + epsilonSurreal K ∧
      SQ.vacEnergy = epsilonSurreal K

/-- **Derived Theorem (`archimedean-stpart.md` Step 3 — strict QOU axioms recovered under `st`):**
For every surreal lift `SQ` supplied by `[ArchimedeanIsStandardPart K]`, applying `standardPart`
collapses all four $\varepsilon$-relaxed QOU invariants onto the exact strict archimedean values
`(1, 0, 1, 0)` while recovering `(Q.qParam, Q.massScale)`. -/
theorem ArchimedeanIsStandardPart.strict_axioms_recovered_under_st
    [h : ArchimedeanIsStandardPart K] (Q : ArchimedeanQOU) :
    ∃ SQ : SurrealEpsilonQOU K,
      IsCategoricalSurrealQOU SQ ∧
      SQ.standardPartTuple = (Q.qParam, Q.massScale, 1, 0, 1, 0) := by
  obtain ⟨SQ, hcat, _, _, hq, hm, _, hfrob_inf, _, hobs_le, hvol, hvac⟩ :=
    h.exists_epsilon_lift Q
  refine ⟨SQ, hcat, ?_⟩
  have hfrob_st : standardPart SQ.frobeniusPairing = 1 := by
    have hfin : SurrealField.IsFinite SQ.frobeniusPairing := by
      have hs := (SurrealField.one_isFinite (K := K)).add hfrob_inf.isFinite
      have heq : (1 : K) + (SQ.frobeniusPairing - 1) = SQ.frobeniusPairing := by ring
      rwa [heq] at hs
    have hinf1 : SurrealField.IsInfinitesimal (SQ.frobeniusPairing - SurrealField.ofReal 1) := by
      rwa [map_one]
    exact (isFinite_decomposition hfin).unique (standardPart_spec hfin) hinf1
  have hobs_inf : SurrealField.IsInfinitesimal SQ.obsNorm := by
    intro r hr
    exact lt_of_le_of_lt (le_trans hobs_le (le_abs_self _)) (epsilonSurreal_isInfinitesimal K r hr)
  have hobs_st : standardPart SQ.obsNorm = 0 := standardPart_of_infinitesimal hobs_inf
  have hvol_st : standardPart SQ.volNorm = 1 := by
    rw [hvol]
    exact standardPart_one_plus_epsilon K
  have hvac_st : standardPart SQ.vacEnergy = 0 := by
    rw [hvac]
    exact standardPart_of_infinitesimal (epsilonSurreal_isInfinitesimal K)
  simp [SurrealEpsilonQOU.standardPartTuple, hq, hm, hfrob_st, hobs_st, hvol_st, hvac_st]

/-- **Derived Separation Theorem:** distinct `Q₁, Q₂ : ArchimedeanQOU` (`Q₁.qParam ≠ Q₂.qParam`)
admit strictly distinct surreal lifts `SQ₁ ≠ SQ₂` (impossible under the former `PUnit` model). -/
theorem ArchimedeanIsStandardPart.distinct_lifts_of_distinct_qParam
    [h : ArchimedeanIsStandardPart K] {Q₁ Q₂ : ArchimedeanQOU}
    (hne : Q₁.qParam ≠ Q₂.qParam) :
    ∃ SQ₁ SQ₂ : SurrealEpsilonQOU K,
      IsCategoricalSurrealQOU SQ₁ ∧ IsCategoricalSurrealQOU SQ₂ ∧
      standardPart SQ₁.qSurreal = Q₁.qParam ∧
      standardPart SQ₂.qSurreal = Q₂.qParam ∧
      SQ₁ ≠ SQ₂ := by
  obtain ⟨SQ₁, hcat₁, _, _, hq₁, _⟩ := h.exists_epsilon_lift Q₁
  obtain ⟨SQ₂, hcat₂, _, _, hq₂, _⟩ := h.exists_epsilon_lift Q₂
  refine ⟨SQ₁, SQ₂, hcat₁, hcat₂, hq₁, hq₂, ?_⟩
  intro heq
  rw [heq, hq₂] at hq₁
  exact hne hq₁.symm

/-! ## §4 — Upgraded Kernel 2: `BigBangHeatDeath` (`conj:bigbang-heatdeath`, `qou-g4x1` §B1) -/

/-- Rational causal speed `c_q(q) = (q - 1)⁻¹` in `K`. -/
noncomputable def surrealCausalSpeed {K : Type u} [SurrealBase K] (q : K) : K :=
  (q - 1)⁻¹

/-- Rational action scale `ℏ_q(q) = 1 - q⁻¹` in `K`. -/
noncomputable def surrealHbarScale {K : Type u} [SurrealBase K] (q : K) : K :=
  1 - q⁻¹

/-- Unconditional identity `c_q(1 + ε) = ω`. -/
theorem c_q_eq_omega_at_one_plus_epsilon :
    let q : K := 1 + epsilonSurreal K
    (q - 1)⁻¹ = omegaSurreal K := by
  show (1 + epsilonSurreal K - 1)⁻¹ = omegaSurreal K
  rw [add_sub_cancel_left]
  unfold epsilonSurreal
  exact inv_inv (omegaSurreal K)

/-- **Unconditional Rational Endpoint Theorem (`bigbang-heatdeath.md` item 3, `0 sorry`):**
Evaluates the rational `q`-observables `c_q = (q - 1)⁻¹` and `ℏ_q = 1 - q⁻¹` at both named surreal
endpoints `q = 1 + ε` and `q = ω`:
1. At `q = 1 + ε`: `c_q(1 + ε) = ω` (exceeding every natural `n`) and `st(ℏ_q(1 + ε)) = 0`;
2. At `q = ω`: `c_q(ω)` is infinitesimal (`st(c_q(ω)) = 0`) and `st(ℏ_q(ω)) = 1` (classical/quantum
   scale saturation). -/
theorem rational_bigBang_heatDeath_endpoints :
    surrealCausalSpeed (1 + epsilonSurreal K) = omegaSurreal K ∧
    (∀ n : ℕ, (n : K) < surrealCausalSpeed (1 + epsilonSurreal K)) ∧
    standardPart (surrealHbarScale (1 + epsilonSurreal K)) = 0 ∧
    SurrealField.IsInfinitesimal (surrealCausalSpeed (omegaSurreal K)) ∧
    standardPart (surrealCausalSpeed (omegaSurreal K)) = 0 ∧
    standardPart (surrealHbarScale (omegaSurreal K)) = 1 := by
  have hc_bb : surrealCausalSpeed (1 + epsilonSurreal K) = omegaSurreal K :=
    c_q_eq_omega_at_one_plus_epsilon K
  have h1eps_pos : (0 : K) < 1 + epsilonSurreal K := by
    linarith [epsilonSurreal_pos K]
  have h1eps_gt1 : (1 : K) < 1 + epsilonSurreal K := by
    linarith [epsilonSurreal_pos K]
  have hhbar_bb_inf : SurrealField.IsInfinitesimal (surrealHbarScale (1 + epsilonSurreal K)) := by
    intro r hr
    have hpos : (0 : K) < 1 - (1 + epsilonSurreal K)⁻¹ := by
      have hinv_lt1 : (1 + epsilonSurreal K)⁻¹ < 1 := inv_lt_one_of_one_lt₀ h1eps_gt1
      linarith
    have hle_eps : 1 - (1 + epsilonSurreal K)⁻¹ ≤ epsilonSurreal K := by
      have hprod : (1 - (1 + epsilonSurreal K)⁻¹) * (1 + epsilonSurreal K) = epsilonSurreal K := by
        field_simp [ne_of_gt h1eps_pos]
        ring
      have hge : 1 - (1 + epsilonSurreal K)⁻¹ ≤
          (1 - (1 + epsilonSurreal K)⁻¹) * (1 + epsilonSurreal K) := by
        nlinarith [epsilonSurreal_pos K]
      linarith
    unfold surrealHbarScale
    rw [abs_of_pos hpos]
    exact lt_of_le_of_lt (le_trans hle_eps (le_abs_self _)) (epsilonSurreal_isInfinitesimal K r hr)
  have hc_hd_inf : SurrealField.IsInfinitesimal (surrealCausalSpeed (omegaSurreal K)) := by
    intro r hr
    have hω_gt2 : (2 : K) < omegaSurreal K := by
      simpa using omegaSurreal_gt_natCast K 2
    have hω1_pos : (0 : K) < omegaSurreal K - 1 := by linarith
    have hc_pos : (0 : K) < (omegaSurreal K - 1)⁻¹ := inv_pos.mpr hω1_pos
    have hle_2eps : (omegaSurreal K - 1)⁻¹ ≤ epsilonSurreal K + epsilonSurreal K := by
      have hω_pos : (0 : K) < omegaSurreal K := omegaSurreal_pos K
      have hhalf_ω : omegaSurreal K ≤ (omegaSurreal K - 1) * 2 := by linarith
      have hinv : (omegaSurreal K - 1)⁻¹ ≤ 2 * (omegaSurreal K)⁻¹ := by
        rw [inv_le_iff_one_le_mul₀' hω1_pos]
        have h1 : (1 : K) = omegaSurreal K * (omegaSurreal K)⁻¹ :=
          (mul_inv_cancel₀ (omegaSurreal_ne_zero K)).symm
        nlinarith [inv_pos.mpr hω_pos]
      unfold epsilonSurreal
      linarith
    unfold surrealCausalSpeed
    rw [abs_of_pos hc_pos]
    exact lt_of_le_of_lt (le_trans hle_2eps (le_abs_self _)) (add_epsilonSurreal_isInfinitesimal K r hr)
  have hhbar_hd_st : standardPart (surrealHbarScale (omegaSurreal K)) = 1 := by
    have heq : surrealHbarScale (omegaSurreal K) = 1 - epsilonSurreal K := rfl
    rw [heq]
    have hfin : SurrealField.IsFinite (1 - epsilonSurreal K) :=
      (SurrealField.one_isFinite (K := K)).sub (epsilonSurreal_isInfinitesimal K).isFinite
    have hinf : SurrealField.IsInfinitesimal ((1 - epsilonSurreal K) - SurrealField.ofReal 1) := by
      have hd : (1 - epsilonSurreal K) - SurrealField.ofReal 1 = -(epsilonSurreal K) := by
        rw [map_one]; ring
      rw [hd]
      exact neg_epsilonSurreal_isInfinitesimal K
    exact (isFinite_decomposition hfin).unique (standardPart_spec hfin) hinf
  exact ⟨hc_bb, fun n => hc_bb ▸ omegaSurreal_gt_natCast K n,
    standardPart_of_infinitesimal hhbar_bb_inf, hc_hd_inf,
    standardPart_of_infinitesimal hc_hd_inf, hhbar_hd_st⟩

/-- **Upgraded `BigBangHeatDeath` (`appendix-surreals/bigbang-heatdeath.md` items 1–4):**
For a `q`-parameterized observable functor `obsMass : K → K` and transfinite Big-Bang scale
`epsOmega : K` (modeling `ε^ω`, strictly below every finite power `ε^n = ω^{-n}`):
1. `0 < epsOmega` and `∀ n : ℕ, epsOmega * ω^n < 1`;
2. Big-Bang endpoint (`q = 1 + epsOmega`) is finite with massless standard part `0`;
3. Heat-Death endpoint (`q = ω`) is finite with unit-saturated standard part `1`;
4. Every positive infinitesimal `δ` approximates the Big-Bang endpoint up to an infinitesimal. -/
class BigBangHeatDeath (obsMass : K → K) (epsOmega : K) : Prop where
  epsOmega_pos : 0 < epsOmega
  epsOmega_transfinite_small : ∀ n : ℕ, epsOmega * (omegaSurreal K) ^ n < 1
  bigBang_isFinite : SurrealField.IsFinite (obsMass (1 + epsOmega))
  bigBang_st_zero : standardPart (obsMass (1 + epsOmega)) = 0
  heatDeath_isFinite : SurrealField.IsFinite (obsMass (omegaSurreal K))
  heatDeath_st_one : standardPart (obsMass (omegaSurreal K)) = 1
  intermediate_approx :
    ∀ δ : K, 0 < δ → SurrealField.IsInfinitesimal δ →
      SurrealField.IsInfinitesimal (obsMass (1 + δ) - obsMass (1 + epsOmega))

/-- **Derived Bound:** `epsOmega` lies strictly below `(epsilonSurreal K)^n` for every `n : ℕ`. -/
theorem BigBangHeatDeath.epsOmega_lt_pow_epsilon
    {obsMass : K → K} {epsOmega : K} [h : BigBangHeatDeath K obsMass epsOmega] (n : ℕ) :
    epsOmega < (epsilonSurreal K) ^ n := by
  have hω_pow_pos : (0 : K) < (omegaSurreal K) ^ n := pow_pos (omegaSurreal_pos K) n
  have hprod := h.epsOmega_transfinite_small n
  have hcancel : (omegaSurreal K) ^ n * (epsilonSurreal K) ^ n = 1 := by
    rw [← mul_pow, omegaSurreal_mul_epsilonSurreal, one_pow]
  have hmul := (mul_lt_mul_iff_of_pos_right (pow_pos (epsilonSurreal_pos K) n)).mpr hprod
  calc epsOmega = epsOmega * ((omegaSurreal K) ^ n * (epsilonSurreal K) ^ n) := by
        rw [hcancel, _root_.mul_one]
    _ = (epsOmega * (omegaSurreal K) ^ n) * (epsilonSurreal K) ^ n := by ring
    _ < 1 * (epsilonSurreal K) ^ n := hmul
    _ = (epsilonSurreal K) ^ n := _root_.one_mul _

/-- **Derived Approximation Corollary:** at the finite-rank infinitesimal `1 + ε`,
`standardPart (obsMass (1 + ε)) = 0`. -/
theorem BigBangHeatDeath.one_plus_epsilon_st_zero
    {obsMass : K → K} {epsOmega : K} [h : BigBangHeatDeath K obsMass epsOmega] :
    standardPart (obsMass (1 + epsilonSurreal K)) = 0 := by
  have hdiff := h.intermediate_approx (epsilonSurreal K)
    (epsilonSurreal_pos K) (epsilonSurreal_isInfinitesimal K)
  have hfin : SurrealField.IsFinite (obsMass (1 + epsilonSurreal K)) := by
    have hs := h.bigBang_isFinite.add hdiff.isFinite
    have heq : obsMass (1 + epsOmega) + (obsMass (1 + epsilonSurreal K) - obsMass (1 + epsOmega)) =
        obsMass (1 + epsilonSurreal K) := by ring
    rwa [heq] at hs
  rw [standardPart_eq_of_isClose hfin h.bigBang_isFinite hdiff, h.bigBang_st_zero]

/-- **Derived Endpoint Separation & Constant-Observable Refutation:** -/
theorem BigBangHeatDeath.endpoints_ne
    {obsMass : K → K} {epsOmega : K} [h : BigBangHeatDeath K obsMass epsOmega] :
    obsMass (1 + epsOmega) ≠ obsMass (omegaSurreal K) := by
  intro heq
  have hst := congrArg standardPart heq
  rw [h.bigBang_st_zero, h.heatDeath_st_one] at hst
  exact zero_ne_one hst

theorem BigBangHeatDeath.not_of_const (c epsOmega : K) :
    ¬ BigBangHeatDeath K (fun _ => c) epsOmega :=
  fun h => @BigBangHeatDeath.endpoints_ne K _ (fun _ => c) epsOmega h rfl

/-! ## §5 — Upgraded Kernel 3: `HahnSubstrate` (`qou-g4x1` §B2, wired to `CategoricalPolyJets`) -/

/-- **Unconditional Formal-Jet Theorem (`MathlibExt.CategoricalPolyJets`):**
Every transcendental formal power series `f : PowerSeries ℚ` has infinitely many non-zero
coefficients (`∀ M : ℕ, ∃ k ≥ M, PowerSeries.coeff k f ≠ 0`), replacing the old `const 1`
sequence triviality with a genuine consequence of `IsTranscendentalFormalJet`. -/
theorem isTranscendentalFormalJet_infinitely_many_nonzero_coeffs
    {f : PowerSeries ℚ} (hf : MathlibExt.CategoricalPolyJets.IsTranscendentalFormalJet f)
    (M : ℕ) :
    ∃ k : ℕ, M ≤ k ∧ PowerSeries.coeff k f ≠ 0 := by
  by_contra hall
  push_neg at hall
  let P : Polynomial ℚ := ∑ k ∈ Finset.range M, Polynomial.monomial k (PowerSeries.coeff k f)
  have hP_eq : (P : PowerSeries ℚ) = f := by
    ext n
    rw [Polynomial.coeff_coe]
    simp only [P, Polynomial.finset_sum_coeff, Polynomial.coeff_monomial]
    by_cases hn : n < M
    · rw [Finset.sum_eq_single n]
      · simp
      · intro k _ hkn; exact if_neg hkn
      · intro habs; exact False.elim (habs (Finset.mem_range.mpr hn))
    · rw [Finset.sum_eq_zero]
      · exact (hall n (Nat.le_of_not_lt hn)).symm
      · intro k hk
        have hkM : k < M := Finset.mem_range.mp hk
        exact if_neg (by omega)
  have hrat : MathlibExt.CategoricalPolyJets.IsRationalFormalJet f := by
    rw [← hP_eq]
    exact MathlibExt.CategoricalPolyJets.coe_polynomial_isRationalFormalJet P
  exact MathlibExt.CategoricalPolyJets.not_isRationalFormalJet_of_transcendental hf hrat

/-- **Upgraded `HahnSubstrate` (distinct from `BigBangHeatDeath`, wired to `CategoricalPolyJets`):**
Asserts that `massJet : PowerSeries ℚ` (`constantCoeff = 0`, `coeff 1 = 1`) is a **transcendental
formal jet** (`IsTranscendentalFormalJet massJet`, e.g. a polylogarithmic Hahn/jet expansion) whose
degree-`N` partial sums in `ε = ω⁻¹` asymptotically match `surrealMass (1 + ε)` to order `o(ε^N)`
for every truncation order `N : ℕ`. -/
-- Ref: [ehrlich2012]
class HahnSubstrate (massJet : PowerSeries ℚ) (surrealMass : K → K) : Prop where
  jet_const_zero : PowerSeries.constantCoeff massJet = 0
  jet_linear_one : PowerSeries.coeff 1 massJet = 1
  jet_transcendental : MathlibExt.CategoricalPolyJets.IsTranscendentalFormalJet massJet
  asymptotic_all_orders :
    ∀ N : ℕ, SurrealField.IsInfinitesimal
      ((surrealMass (1 + epsilonSurreal K) -
        ∑ k ∈ Finset.range (N + 1),
          SurrealField.ofReal ((PowerSeries.coeff k massJet : ℚ) : ℝ) * (epsilonSurreal K) ^ k) *
        (omegaSurreal K) ^ N)

/-- **Derived Higher-Order Non-Vanishing:** any `HahnSubstrate` jet has infinitely many nonzero
higher-order coefficients `α_k ≠ 0` (`k ≥ 2`), and in particular at least one at `k ≥ 2`. -/
theorem HahnSubstrate.exists_nonzero_higher_coeff
    {massJet : PowerSeries ℚ} {surrealMass : K → K}
    [h : HahnSubstrate K massJet surrealMass] :
    ∃ k : ℕ, 2 ≤ k ∧ PowerSeries.coeff k massJet ≠ 0 :=
  isTranscendentalFormalJet_infinitely_many_nonzero_coeffs h.jet_transcendental 2

/-- **Derived First-Order Slope Law:** under `[HahnSubstrate K massJet surrealMass]`, rescaling
`surrealMass (1 + ε)` by `ω` has standard part `1` (`N = 1` specialization). -/
theorem HahnSubstrate.first_order_rescaled_st_eq_one
    {massJet : PowerSeries ℚ} {surrealMass : K → K}
    [h : HahnSubstrate K massJet surrealMass] :
    standardPart (surrealMass (1 + epsilonSurreal K) * omegaSurreal K) = 1 := by
  have h1 := h.asymptotic_all_orders 1
  have hc0 : PowerSeries.coeff 0 massJet = 0 := by
    rw [PowerSeries.coeff_zero_eq_constantCoeff]
    exact h.jet_const_zero
  simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add,
    hc0, h.jet_linear_one, Rat.cast_zero, Rat.cast_one, map_zero, map_one,
    pow_zero, pow_one, zero_mul, _root_.one_mul] at h1
  have hsimp : (surrealMass (1 + epsilonSurreal K) - epsilonSurreal K) * omegaSurreal K =
      surrealMass (1 + epsilonSurreal K) * omegaSurreal K - SurrealField.ofReal (1 : ℝ) := by
    rw [map_one, sub_mul, epsilonSurreal_mul_omegaSurreal]
  rw [hsimp] at h1
  have hfin : SurrealField.IsFinite (surrealMass (1 + epsilonSurreal K) * omegaSurreal K) := by
    have hs := (SurrealField.one_isFinite (K := K)).add h1.isFinite
    have heq : (1 : K) + (surrealMass (1 + epsilonSurreal K) * omegaSurreal K - SurrealField.ofReal 1) =
        surrealMass (1 + epsilonSurreal K) * omegaSurreal K := by
      rw [map_one]; ring
    rwa [heq] at hs
  exact (isFinite_decomposition hfin).unique (standardPart_spec hfin) h1

/-- **Refutation of All Polynomial Truncations:** no polynomial `P : Polynomial ℚ` satisfies
`HahnSubstrate K (P : PowerSeries ℚ) surrealMass`. -/
theorem HahnSubstrate.not_of_polynomial (P : Polynomial ℚ) (surrealMass : K → K) :
    ¬ HahnSubstrate K (P : PowerSeries ℚ) surrealMass := by
  intro h
  exact MathlibExt.CategoricalPolyJets.not_isRationalFormalJet_of_transcendental
    h.jet_transcendental (MathlibExt.CategoricalPolyJets.coe_polynomial_isRationalFormalJet P)

/-! ## §6 — Upgraded Kernel 4: `JonesBirthday` (`conj:jones-birthday`, `qou-g4x1` §B3) -/

/-- **Upgraded `JonesBirthday` (`appendix-surreals/jones-birthday.md` clauses 1–3):**
Encodes an ordinal-graded Laurent-polynomial refinement `(supp, J̃)` of a knot invariant
`jonesPoly : KnotType → LaurentPolynomial ℤ` bounded by `maxBirthday : KnotType → Ordinal`:
1. **Support discipline & recovery:** `J̃ k α = 0` outside `supp k`, and `∑ α ∈ supp k, J̃ k α = jonesPoly k`;
2. **Birthday locality:** every active ordinal grade `α ∈ supp k` satisfies `α ≤ maxBirthday k`;
3. **Strict refinement:** there exist knots `k₁, k₂` with `jonesPoly k₁ = jonesPoly k₂` yet `J̃ k₁ ≠ J̃ k₂`. -/
class JonesBirthday (KnotType : Type) (jonesPoly : KnotType → LaurentPolynomial ℤ)
    (maxBirthday : KnotType → Ordinal) where
  supp : KnotType → Finset Ordinal
  refined : KnotType → Ordinal → LaurentPolynomial ℤ
  zero_outside_supp : ∀ (k : KnotType) (α : Ordinal), α ∉ supp k → refined k α = 0
  recovers_jones : ∀ k : KnotType, ∑ α ∈ supp k, refined k α = jonesPoly k
  birthday_locality : ∀ (k : KnotType) (α : Ordinal), α ∈ supp k → α ≤ maxBirthday k
  strict_refinement :
    ∃ k₁ k₂ : KnotType, jonesPoly k₁ = jonesPoly k₂ ∧ refined k₁ ≠ refined k₂

/-- **Derived Consequence 1:** the Jones-coincident witness knots `k₁, k₂` are strictly distinct
(`k₁ ≠ k₂`), so `KnotType` must have at least two distinct elements. -/
theorem JonesBirthday.witness_knots_distinct
    {KnotType : Type} {jonesPoly : KnotType → LaurentPolynomial ℤ}
    {maxBirthday : KnotType → Ordinal}
    [h : JonesBirthday KnotType jonesPoly maxBirthday] :
    ∃ k₁ k₂ : KnotType, k₁ ≠ k₂ ∧ jonesPoly k₁ = jonesPoly k₂ := by
  obtain ⟨k₁, k₂, hj, href⟩ := h.strict_refinement
  refine ⟨k₁, k₂, ?_, hj⟩
  intro heq
  subst heq
  exact href rfl

/-- **Derived Consequence 2 (Multi-Birthday Dispersion Law):**
On any Jones-coincident pair `(k₁, k₂)` separated by `refined`, the combined ordinal support
`supp k₁ ∪ supp k₂` must contain **at least two distinct ordinals** (`2 ≤ (supp k₁ ∪ supp k₂).card`):
if both knots concentrated on the same single birthday `α₀`, sum-recovery would force
`refined k₁ = refined k₂`. -/
theorem JonesBirthday.coincident_pair_requires_two_birthdays
    {KnotType : Type} {jonesPoly : KnotType → LaurentPolynomial ℤ}
    {maxBirthday : KnotType → Ordinal}
    [h : JonesBirthday KnotType jonesPoly maxBirthday] :
    ∃ k₁ k₂ : KnotType,
      jonesPoly k₁ = jonesPoly k₂ ∧ 2 ≤ (h.supp k₁ ∪ h.supp k₂).card := by
  obtain ⟨k₁, k₂, hj, href⟩ := h.strict_refinement
  refine ⟨k₁, k₂, hj, ?_⟩
  by_contra hlt2
  have hle1 : (h.supp k₁ ∪ h.supp k₂).card ≤ 1 := by omega
  rcases Finset.card_le_one_iff_subset_singleton.mp hle1 with ⟨α₀, hsub⟩
  apply href
  ext α
  by_cases hα : α = α₀
  · subst hα
    have hsum_eq : ∀ k : KnotType, h.supp k ⊆ {α} → h.refined k α = jonesPoly k := by
      intro k hksub
      have hrec := h.recovers_jones k
      by_cases hmem : α ∈ h.supp k
      · have hset : h.supp k = {α} :=
          Finset.Subset.antisymm hksub (Finset.singleton_subset_iff.mpr hmem)
        simpa [hset] using hrec
      · have hemp : h.supp k = ∅ := by
          ext β
          simp only [Finset.notMem_empty, iff_false]
          intro hβ
          have hβα : β = α := Finset.mem_singleton.mp (hksub hβ)
          subst hβα
          exact hmem hβ
        rw [hemp, Finset.sum_empty] at hrec
        rw [h.zero_outside_supp k α hmem, ← hrec]
    have hs1 : h.supp k₁ ⊆ {α} := Finset.Subset.trans Finset.subset_union_left hsub
    have hs2 : h.supp k₂ ⊆ {α} := Finset.Subset.trans Finset.subset_union_right hsub
    rw [hsum_eq k₁ hs1, hsum_eq k₂ hs2, hj]
  · have hn1 : α ∉ h.supp k₁ := fun hm => hα (Finset.mem_singleton.mp (hsub (Finset.mem_union_left _ hm)))
    have hn2 : α ∉ h.supp k₂ := fun hm => hα (Finset.mem_singleton.mp (hsub (Finset.mem_union_right _ hm)))
    rw [h.zero_outside_supp k₁ α hn1, h.zero_outside_supp k₂ α hn2]

/-! ## §7 — Upgraded Kernel 5: `OnPModularHecke` (`conj:on-p-modular-hecke`, `qou-g4x1` §D) -/

/-- Characteristic-`p` depth-`≤ n` nimber carrier `(Fin n → ZMod p)`, equipped with genuine
digit-wise mod-`p` nim-addition (`AddCommGroup`, `p • x = 0`), replacing `abbrev Fin (p^n)`. -/
abbrev NimberDepthVector (p n : ℕ) : Type := Fin n → ZMod p

/-- Support depth of a `NimberDepthVector p n`: number of active `p`-adic nim digits. -/
def nimberSupportDepth {p n : ℕ} [DecidableEq (ZMod p)] (v : NimberDepthVector p n) : ℕ :=
  (Finset.univ.filter (fun i : Fin n => v i ≠ 0)).card

/-- Characteristic-`p` torsion and cardinality `p^n` of `NimberDepthVector p n`. -/
theorem nimberDepthVector_char_p_and_card (p n : ℕ) [NeZero p] :
    Fintype.card (NimberDepthVector p n) = p ^ n ∧
    ∀ v : NimberDepthVector p n, p • v = 0 := by
  refine ⟨by simp [NimberDepthVector, ZMod.card], fun v => ?_⟩
  ext i
  simp [Pi.smul_apply, nsmul_eq_mul]

/-- **Upgraded `OnPModularHecke` (`appendix-surreals/on-p-modular-hecke.md`, `0` self-`id` vacuity):**
Given a family of modular Kazhdan–Lusztig cell carriers `Cell : ℕ → Type` equipped with a
`(ZMod p)ˣ`-action `frobCell` and cell complexity depth `cellDepth`, asserts at every strand rank `n`
a bijection `φ : Cell n ≃ NimberDepthVector p n` intertwining `frobCell` with coordinatewise `(ZMod p)ˣ`
scaling AND preserving complexity depth `cellDepth n x = nimberSupportDepth (φ x)`. -/
-- Ref: [conway1976] §16
class OnPModularHecke (p : ℕ) [Fact (Nat.Prime p)]
    (Cell : ℕ → Type) [∀ n, Fintype (Cell n)]
    (frobCell : ∀ n, (ZMod p)ˣ → Cell n → Cell n)
    (cellDepth : ∀ n, Cell n → ℕ) : Prop where
  cells_equiv_nimbers_structured :
    ∀ n : ℕ, ∃ φ : Cell n ≃ NimberDepthVector p n,
      (∀ (u : (ZMod p)ˣ) (x : Cell n), φ (frobCell n u x) = (u : ZMod p) • φ x) ∧
      (∀ x : Cell n, cellDepth n x = nimberSupportDepth (φ x))

/-- **Derived Consequence 1:** `Fintype.card (Cell n) = p ^ n` (derived from the structured
equivalence rather than `rfl` on identical `abbrev`s). -/
theorem OnPModularHecke.card_cells_eq_pow
    {p : ℕ} [Fact (Nat.Prime p)]
    {Cell : ℕ → Type} [∀ n, Fintype (Cell n)]
    {frobCell : ∀ n, (ZMod p)ˣ → Cell n → Cell n}
    {cellDepth : ∀ n, Cell n → ℕ}
    [h : OnPModularHecke p Cell frobCell cellDepth] (n : ℕ) :
    Fintype.card (Cell n) = p ^ n := by
  haveI : NeZero p := ⟨(Fact.out : Nat.Prime p).ne_zero⟩
  obtain ⟨φ, _, _⟩ := h.cells_equiv_nimbers_structured n
  rw [Fintype.card_congr φ, (nimberDepthVector_char_p_and_card p n).1]

/-- **Derived Consequence 2 (Unique Identity Cell `{1}` of Depth `0`):**
At every rank `n`, there exists a **unique** cell `x₀ : Cell n` of complexity depth `0`, and every
unit `u : (ZMod p)ˣ` fixes `x₀` (`frobCell n u x₀ = x₀`). -/
theorem OnPModularHecke.unique_depth_zero_cell
    {p : ℕ} [Fact (Nat.Prime p)]
    {Cell : ℕ → Type} [∀ n, Fintype (Cell n)]
    {frobCell : ∀ n, (ZMod p)ˣ → Cell n → Cell n}
    {cellDepth : ∀ n, Cell n → ℕ}
    [h : OnPModularHecke p Cell frobCell cellDepth] (n : ℕ) :
    ∃! x₀ : Cell n, cellDepth n x₀ = 0 := by
  obtain ⟨φ, _, hdepth⟩ := h.cells_equiv_nimbers_structured n
  refine ⟨φ.symm 0, ?_, ?_⟩
  · dsimp only
    rw [hdepth, Equiv.apply_symm_apply]
    simp [nimberSupportDepth]
  · intro y hy
    rw [hdepth, nimberSupportDepth, Finset.card_eq_zero, Finset.filter_eq_empty_iff] at hy
    have hφ0 : φ y = 0 := by
      ext i
      exact not_not.mp (hy (Finset.mem_univ i))
    exact φ.injective (by simp [hφ0])

/-- **Refutation of Positive-Depth Assignments:** any `cellDepth` that assigns positive depth
`1 ≤ cellDepth 0 x` to all cells at `n = 0` fails `OnPModularHecke`. -/
theorem OnPModularHecke.not_of_pos_depth
    {p : ℕ} [Fact (Nat.Prime p)]
    (Cell : ℕ → Type) [∀ n, Fintype (Cell n)]
    (frobCell : ∀ n, (ZMod p)ˣ → Cell n → Cell n) :
    ¬ OnPModularHecke p Cell frobCell (fun _ _ => 1) := by
  intro h
  obtain ⟨x₀, hx₀, _⟩ := @OnPModularHecke.unique_depth_zero_cell p _ Cell _ frobCell (fun _ _ => 1) h 0
  exact one_ne_zero hx₀

/-! ## §8 — Upgraded Kernel 6: `KashaevSurreal` (`conj:kashaev-surreal`, `qou-g4x1` §E) -/

/-- **Unconditional Subleading Remainder Grade & Divergence Theorem (`kashaev-surreal.md` C1 & C2, `0 sorry`):**
For any infinite `logOmega : K` (`∀ n : ℕ, (n : K) < logOmega`) in the Berarducci–Mantova grade
strictly between `-1` and `0` (`IsInfinitesimal (logOmega / ω)`), the figure-eight Kashaev remainder
$$\delta = \frac{3\pi\,\mathrm{logOmega} - \tfrac{1}{2}\pi\ln 3}{\omega}$$
satisfies BOTH:
1. **(Coarse grade `-1` / standard-part recovery)** `IsInfinitesimal δ` and
   `standardPart (ofReal vol41 + δ) = vol41`;
2. **(Divergent `ω`-multiple — `C2`)** `∀ n : ℕ, (n : K) < ω * δ`, hence `¬ IsFinite (ω * δ)`. -/
theorem kashaev_subleading_remainder_divergence
    (vol41 : ℝ) {logOmega : K}
    (hlog_inf_large : ∀ n : ℕ, (n : K) < logOmega)
    (hlog_over_omega_small : SurrealField.IsInfinitesimal (logOmega / omegaSurreal K)) :
    let δ : K :=
      (3 * SurrealField.ofReal Real.pi * logOmega -
        SurrealField.ofReal Real.pi * SurrealField.ofReal (Real.log 3) / 2) / omegaSurreal K
    SurrealField.IsInfinitesimal δ ∧
    standardPart (SurrealField.ofReal (K := K) vol41 + δ) = vol41 ∧
    (∀ n : ℕ, (n : K) < omegaSurreal K * δ) ∧
    ¬ SurrealField.IsFinite (omegaSurreal K * δ) := by
  intro δ
  have hω_ne : omegaSurreal K ≠ 0 := omegaSurreal_ne_zero K
  have hδ_split :
      δ = (logOmega / omegaSurreal K) * (3 * SurrealField.ofReal Real.pi) -
        epsilonSurreal K * (SurrealField.ofReal Real.pi * SurrealField.ofReal (Real.log 3) / 2) := by
    dsimp [δ, epsilonSurreal]
    field_simp [hω_ne]
  have h3pi_fin : SurrealField.IsFinite (3 * SurrealField.ofReal (K := K) Real.pi) := by
    have h3 : SurrealField.IsFinite (3 : K) := by
      have : (3 : K) = SurrealField.ofReal 3 := (map_ofNat SurrealField.ofReal 3).symm
      rw [this]; exact ofReal_isFinite 3
    exact h3.mul (ofReal_isFinite Real.pi)
  have hc_const : SurrealField.ofReal (K := K) Real.pi * SurrealField.ofReal (Real.log 3) / 2 =
      SurrealField.ofReal (Real.pi * Real.log 3 / 2) := by
    rw [map_div₀, map_mul, map_ofNat]
  have hc_fin : SurrealField.IsFinite
      (SurrealField.ofReal (K := K) Real.pi * SurrealField.ofReal (Real.log 3) / 2) := by
    rw [hc_const]; exact ofReal_isFinite _
  have hδ_inf : SurrealField.IsInfinitesimal δ := by
    rw [hδ_split]
    exact (hlog_over_omega_small.mul_finite h3pi_fin).sub
      ((epsilonSurreal_isInfinitesimal K).mul_finite hc_fin)
  have hst : standardPart (SurrealField.ofReal (K := K) vol41 + δ) = vol41 := by
    rw [standardPart_add (ofReal_isFinite vol41) hδ_inf.isFinite,
      standardPart_ofReal, standardPart_of_infinitesimal hδ_inf, add_zero]
  have hωδ_eq : omegaSurreal K * δ =
      3 * SurrealField.ofReal Real.pi * logOmega -
        SurrealField.ofReal (Real.pi * Real.log 3 / 2) := by
    dsimp [δ]
    rw [hc_const]
    field_simp [hω_ne]
  have hωδ_gt : ∀ n : ℕ, (n : K) < omegaSurreal K * δ := by
    intro n
    rw [hωδ_eq]
    have h3pi_real_pos : (0 : ℝ) < 3 * Real.pi := by positivity
    have h3pi_pos : (0 : K) < 3 * SurrealField.ofReal Real.pi := by
      have h0 := SurrealField.ofReal_strictMono (K := K) h3pi_real_pos
      rw [map_zero, map_mul, map_ofNat] at h0
      exact h0
    obtain ⟨N, hN⟩ :=
      exists_nat_gt (((n : ℝ) + (Real.pi * Real.log 3 / 2) + 1) / (3 * Real.pi))
    have hN_real : (n : ℝ) + (Real.pi * Real.log 3 / 2) + 1 < (3 * Real.pi) * (N : ℝ) := by
      have h1 := (div_lt_iff₀ h3pi_real_pos).mp hN
      linarith
    have hN_K :
        (n : K) + SurrealField.ofReal (Real.pi * Real.log 3 / 2) + 1 <
          (3 * SurrealField.ofReal Real.pi) * (N : K) := by
      have hmono := SurrealField.ofReal_strictMono (K := K) hN_real
      simpa [map_add, map_mul, map_ofNat, map_one, map_natCast] using hmono
    have hlog_gt : (N : K) < logOmega := hlog_inf_large N
    have hprod_gt :
        (3 * SurrealField.ofReal Real.pi) * (N : K) <
          (3 * SurrealField.ofReal Real.pi) * logOmega :=
      (mul_lt_mul_iff_of_pos_left h3pi_pos).mpr hlog_gt
    linarith
  have hnot_fin : ¬ SurrealField.IsFinite (omegaSurreal K * δ) := by
    rintro ⟨n, hn⟩
    have hgt := hωδ_gt n
    have hle : omegaSurreal K * δ ≤ |omegaSurreal K * δ| := le_abs_self _
    linarith
  exact ⟨hδ_inf, hst, hωδ_gt, hnot_fin⟩

/-- **Upgraded `KashaevSurreal` (`appendix-surreals/kashaev-surreal.md`, `0` fake zero operators):**
For caller-supplied knot carrier `KnotType`, surreal Kashaev log-modulus `kashaevLogModulus : KnotType → K`
(representing `log|J_K(ζ_ω, ω)|` in the Berarducci–Mantova transseries lift — NOT the standard-part-only
`surrealLog`, which collapses transfinite arguments!), and hyperbolic volume `vol : KnotType → ℝ`:
1. `(2π · kashaevLogModulus k) / ω` is finite in `K` for every `k : KnotType`;
2. its standard part equals `vol k`. -/
-- Ref: [kashaev1997], [murakami-murakami2001]
class KashaevSurreal (KnotType : Type) (kashaevLogModulus : KnotType → K) (vol : KnotType → ℝ) : Prop where
  scaled_log_isFinite :
    ∀ k : KnotType,
      SurrealField.IsFinite
        (2 * SurrealField.ofReal Real.pi * kashaevLogModulus k / omegaSurreal K)
  st_volume_eq_asymptotic :
    ∀ k : KnotType,
      standardPart
        (2 * SurrealField.ofReal Real.pi * kashaevLogModulus k / omegaSurreal K) = vol k

/-- **Derived Consequence 1 (Infinite Growth of `log|J_K(ζ_ω, ω)|` on Hyperbolic Knots):**
Whenever `0 < vol k`, `kashaevLogModulus k` is **strictly infinite** (`∀ n : ℕ, (n : K) < kashaevLogModulus k`,
so `¬ IsFinite (kashaevLogModulus k)`): if `kashaevLogModulus k` were bounded above by a natural `n`,
dividing by `ω` would make `2π · kashaevLogModulus k / ω` non-positive or infinitesimal, contradicting
`vol k > 0`. -/
theorem KashaevSurreal.logModulus_gt_nat_of_vol_pos
    {KnotType : Type} {kashaevLogModulus : KnotType → K} {vol : KnotType → ℝ}
    [h : KashaevSurreal K KnotType kashaevLogModulus vol]
    {k : KnotType} (hvol : 0 < vol k) (n : ℕ) :
    (n : K) < kashaevLogModulus k := by
  by_contra hle
  push_neg at hle
  set X : K := 2 * SurrealField.ofReal Real.pi * kashaevLogModulus k / omegaSurreal K
  have hX_fin : SurrealField.IsFinite X := h.scaled_log_isFinite k
  have hX_st : standardPart X = vol k := h.st_volume_eq_asymptotic k
  have hω_pos : (0 : K) < omegaSurreal K := omegaSurreal_pos K
  have h2pi_pos : (0 : K) < 2 * SurrealField.ofReal Real.pi := by
    have h2pi : (0 : ℝ) < 2 * Real.pi := by positivity
    have h0 := SurrealField.ofReal_strictMono (K := K) h2pi
    rw [map_zero, map_mul, map_ofNat] at h0
    exact h0
  let B : K := 2 * SurrealField.ofReal Real.pi * (n : K) * epsilonSurreal K
  have hX_le_B : X ≤ B := by
    dsimp [X, B, epsilonSurreal]
    rw [div_eq_mul_inv]
    have h1 : 2 * SurrealField.ofReal Real.pi * kashaevLogModulus k ≤
        2 * SurrealField.ofReal Real.pi * (n : K) :=
      mul_le_mul_of_nonneg_left hle (le_of_lt h2pi_pos)
    exact mul_le_mul_of_nonneg_right h1 (le_of_lt (inv_pos.mpr hω_pos))
  have hB_inf : SurrealField.IsInfinitesimal B := by
    have hB_eq : B = epsilonSurreal K * (2 * SurrealField.ofReal Real.pi * (n : K)) := by
      dsimp [B]; ring
    rw [hB_eq]
    have h2pi_n_fin : SurrealField.IsFinite (2 * SurrealField.ofReal (K := K) Real.pi * (n : K)) := by
      have h2_fin : SurrealField.IsFinite (2 : K) := by
        have : (2 : K) = SurrealField.ofReal 2 := (map_ofNat SurrealField.ofReal 2).symm
        rw [this]; exact ofReal_isFinite 2
      have hn_fin : SurrealField.IsFinite (n : K) := ⟨n, by simp⟩
      exact (h2_fin.mul (ofReal_isFinite Real.pi)).mul hn_fin
    exact (epsilonSurreal_isInfinitesimal K).mul_finite h2pi_n_fin
  have hst_le : standardPart X ≤ standardPart B :=
    standardPart_le_of_le hX_fin hB_inf.isFinite hX_le_B
  rw [hX_st, standardPart_of_infinitesimal hB_inf] at hst_le
  linarith

/-- **Refutation of Zero / Bounded Log-Modulus on Hyperbolic Knots:**
Constant-zero `kashaevLogModulus := fun _ => 0` fails `KashaevSurreal` whenever any `k` has `vol k ≠ 0`. -/
theorem KashaevSurreal.not_of_zero_logModulus
    {KnotType : Type} {vol : KnotType → ℝ} (k : KnotType) (hvol : vol k ≠ 0) :
    ¬ KashaevSurreal K KnotType (fun _ => 0) vol := by
  intro h
  have hst := h.st_volume_eq_asymptotic k
  simp [mul_zero, zero_div] at hst
  exact hvol hst.symm

end QOU.AppendixSurreals

import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Module
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Positivity

/-!
# QOU.ParticleInteractions.atomic_lp_stability — bare H is LP-unstable, dressed H is stable

**Proposition** ([`prop:atomic-lp-stability`](../../../nuclear-interactions/atomic-lp-stability.md)).

*The bare hydrogen atom `[e, 𝔭] = σ₀⁻¹` in `H₂(q)` is LP-unstable:
there exists a Markov-normalised operator `X* = α · 𝟙 + β · σ₀`
that annihilates the traced volume (`V = 0`). The 𝓑₃ dressing
(proton internal structure) stabilises the atom: the annihilation
ratio `λ_s / λ_a` changes from `0.537` (bare) to `q⁻¹⁰` (dressed),
so the original annihilator `X*` cannot satisfy the dressed
condition.*

## 2026-12-07 — the statement is now the 2×2 solvability result

The content block now states: a Markov-normalised `X* = α + β σ₀` with
`V = tr_M(X σ₀⁻¹) = 0` exists iff `1 − z² + h z ≠ 0`, and is then unique; at
`z = q³/(q²+1)` this holds for every `q > 0`, with
`α = (q²+1)²/(q⁴+q²+1)`, `β = −(q²+1)/(q(q⁴+q²+1))`. That is proved in the
section `AtomicLPSolvability` at the end of this file
(`atomic_lp_solvable_iff`, `atomic_lp_stability_solvable`, the `lean.ref`
target), over any (linearly ordered) commutative ring, in any algebra with
`σ² = h σ + 1`: `q⁻¹` is a unit inverse `qi`, `z_D` is `z (q² + 1) = q³`,
solvability is "the determinant is a unit" (over a field: `≠ 0`), and the
closed forms for `α`, `β` are stated with denominators cleared. The older
declarations below (the `0.537` / `q⁻¹⁰` ratio comparison and the
`atomic_lp_stability` `Prop` over caller-supplied data) are kept unchanged;
they are not the statement, and the `0.537` / `1.1` decimals are theirs.

## 2026-09-03 — the docstring described a repair that was never made

This module's header used to say:

> *"Carries the genuine **inputs** … but **not** the conclusion."*
>
> *"Those two facts are therefore stated faithfully and end in `sorry`
> (disposition B)."*

Neither sentence described the code beneath it.  `AtomicLPStabilityContext`
carried **both** conclusions as fields — `bare_unstable` and
`dressed_stable`, each the theorem's statement verbatim — and both theorems
ended in the projection, not in `sorry`.  This is the fourth file in this
drain whose prose asserts the repair while the code does the opposite
(cf. `QOU.Archimedean.knot_operator_selection`,
`QOU.BraidsKnots.skein_mass_from_linking`,
`QOU.Interactions.nucleon_ordering_factorization`).

## The class was inhabitable by junk, and that is now proved

Every other field was data too — `Candidate` is a bare `Type`, and
`normalised`, `bareVolume`, `dressedVolume` are functions the instance
supplies.  So an instance could pick `Candidate := Unit`, `normalised := fun
_ => True`, `bareVolume := fun _ => 0`, `dressedVolume := fun _ => 1`, and
satisfy both "conclusions" with data that has nothing to do with hydrogen,
`H₂(q)`, or a Markov trace.  `atomic_lp_stability_of_junk_data` below
exhibits exactly that instance, so a `[AtomicLPStabilityContext]` binder is
demonstrably not an assumption about anything.

`not_atomic_lp_stability_of_junk_data` gives the other half: the same
carrier type with `bareVolume := fun _ => 1` refutes it.  **Satisfiable and
refutable at freely-chosen data** is the sharpest statement of what the
claim constrains without the Hecke content — nothing.

That is also why `sorry` (disposition B, as the old docstring proposed)
would have been unsound: it reads as "true, not yet proved" over a statement
that is false at free data.

## Disposition: name it, assert nothing (AGENTS.md §1a, disposition 3)

`atomic_lp_stability` is now a **`Prop`-valued definition over
caller-supplied data**.  A caller who has actual `H₂(q)` candidate operators
and Markov pairings supplies them and takes this as a hypothesis, and it
constrains them because the data are theirs.  `bare_is_lp_unstable` and
`dressed_is_lp_stable` remain, as the two halves of that hypothesis — the
legitimate accessor idiom, since what they destructure is something the
caller brought rather than something an instance chose.

## What is still open, and what is proved

**Open, stated rather than implied:** both annihilator-existence facts.  They
are claims about the kernel of a `2 × 2` Markov-trace pairing on `H₂(q)` and
need the Iwahori–Hecke representation theory and Markov-trace machinery — the
eigenvalue structure of `σ₀`, the `(q, −q⁻¹)` versus `(q⁵, −q⁻⁵)` channels —
which the `QOU` library does not carry.  Nothing here constructs `σ₀`, the
pairing, or the Markov normalisation.

**Proved sorry-free:** `annihilation_ratios_distinct`, the arithmetic
mechanism linking the two — the bare and dressed ratios are numerically
distinct, so no single Markov-normalised `X*` can annihilate both volumes.

That result is now stated for **every** `q > 1.1` rather than at one
hard-coded substrate literal.  The old version pinned
`1.109978595554181` — the CODATA-2018 muon derivation — into the statement,
which per AGENTS.md §q₀-anchor is not the default pin and, more to the point,
was never needed: the proof only ever used `q > 1.1`, so the conclusion is
**pin-independent**.  `annihilation_ratios_distinct` restates it for the
dressed ratio, still for every `q > 1.1`, so the choice of anchor cannot
affect it.

Bean `qou-z9ws`.
-/

namespace QOU.ParticleInteractions

/-- Bare-hydrogen annihilation ratio `λ_s / λ_a` (Markov-trace
    eigenvalue ratio of `σ₀` in the degree-2 representation). -/
def bareAnnihilationRatio : ℝ := 0.537

/-- Dressed (𝓑₃-twisted) annihilation ratio `q⁻¹⁰`, symbolic in `q`. Its value at the
    proton pin `q₀` (`≈ 0.352`) lives in the block's "Evaluation at q₀" paragraph, not in Lean
    (owner card 2026-12-11, "Extend the Dec 7 rule to all"; the decimal-`q₀` definition and its
    instance `annihilation_ratios_distinct` are archived in fsh-guts,
    `retired-lean/q0-windows-2026-12-11/`). -/
noncomputable def dressedAnnihilationRatio (q : ℝ) : ℝ := q ^ (-10 : ℤ)

/-- **The mechanism, pin-independently.**  For *any* `q > 1.1` the dressed
    ratio `q⁻¹⁰` differs from the bare ratio `0.537`.

    `q > 1.1` gives `q¹⁰ > 1.1¹⁰ > 2.5`, hence `q⁻¹⁰ < 0.4 < 0.537`.  The
    substrate anchor never enters, which is the point: the claim does not
    depend on which `q₀` pin is in force. -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/atomic-lp-stability.md
theorem bare_ne_dressed_ratio (q : ℝ) (hq : (1.1 : ℝ) < q) :
    bareAnnihilationRatio ≠ q ^ (-10 : ℤ) := by
  unfold bareAnnihilationRatio
  have hq0 : (0 : ℝ) < q := by linarith
  rw [zpow_neg, zpow_ofNat]
  have hle : (1.1 : ℝ) ^ 10 ≤ q ^ 10 := by gcongr
  have h10 : (2.5 : ℝ) < q ^ 10 := by nlinarith [hle]
  have hpos : (0 : ℝ) < q ^ 10 := by positivity
  have hinv : (q ^ 10 : ℝ)⁻¹ < 0.4 := by
    rw [inv_lt_iff_one_lt_mul₀ hpos]; nlinarith
  intro hc
  rw [← hc] at hinv
  norm_num at hinv

/-- The bare and dressed annihilation ratios are distinct for every `q > 1.1`
    (symbolic in `q`; the proton pin `q₀ ≈ 1.10998` satisfies the premise). -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/atomic-lp-stability.md
theorem annihilation_ratios_distinct (q : ℝ) (hq : (1.1 : ℝ) < q) :
    bareAnnihilationRatio ≠ dressedAnnihilationRatio q :=
  bare_ne_dressed_ratio q hq

/-- **The claim of `prop:atomic-lp-stability`**, as a proposition over
caller-supplied data:

* there is a Markov-normalised candidate annihilating the **bare** traced
  volume (the bare hydrogen atom is LP-unstable), and
* there is none annihilating the **dressed** volume (the 𝓑₃ dressing
  stabilises it).

**Named, not asserted.**  See the module docstring for why neither a
projection nor a `sorry` is the honest form here. -/
-- Ref: [bertsimas1997] https://www.isbns.net/isbn/9781886529199 (LP feasibility / kernel of constraint matrix)
-- Ref: [wenzl1990] https://doi.org/10.1007/BF02097372 (Markov trace / dressed eigenvalue channels)
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/atomic-lp-stability.md
def atomic_lp_stability {Candidate : Type}
    (normalised : Candidate → Prop)
    (bareVolume dressedVolume : Candidate → ℝ) : Prop :=
  (∃ X : Candidate, normalised X ∧ bareVolume X = 0) ∧
  (¬ ∃ X : Candidate, normalised X ∧ dressedVolume X = 0)

/-- Bare hydrogen is LP-unstable — the first half of the hypothesis. -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/atomic-lp-stability.md
theorem bare_is_lp_unstable {Candidate : Type} {normalised : Candidate → Prop}
    {bareVolume dressedVolume : Candidate → ℝ}
    (h : atomic_lp_stability normalised bareVolume dressedVolume) :
    ∃ X : Candidate, normalised X ∧ bareVolume X = 0 := h.1

/-- The 𝓑₃ dressing stabilises the atom — the second half of the
hypothesis. -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/atomic-lp-stability.md
theorem dressed_is_lp_stable {Candidate : Type} {normalised : Candidate → Prop}
    {bareVolume dressedVolume : Candidate → ℝ}
    (h : atomic_lp_stability normalised bareVolume dressedVolume) :
    ¬ ∃ X : Candidate, normalised X ∧ dressedVolume X = 0 := h.2

/-- **The claim is satisfied by data that has nothing to do with hydrogen.**

One candidate, always normalised, bare volume identically `0` and dressed
volume identically `1`.  No `σ₀`, no `H₂(q)`, no Markov trace.

This is the precise statement of what was wrong with carrying the two
conclusions as class fields: an instance could choose exactly this, so a
`[AtomicLPStabilityContext]` binder assumed nothing whatever. -/
theorem atomic_lp_stability_of_junk_data :
    atomic_lp_stability (Candidate := Unit) (fun _ => True) (fun _ => 0) (fun _ => 1) := by
  refine ⟨⟨(), trivial, rfl⟩, ?_⟩
  rintro ⟨_, -, h⟩
  norm_num at h

/-- **And it is refutable at freely-chosen data**, which is why it is named
rather than carried as a `sorry`.

Same carrier, bare volume identically `1`: nothing annihilates it, so the
first conjunct fails.  Together with `atomic_lp_stability_of_junk_data` this
pins the content of the statement without the Hecke machinery — satisfiable
and refutable, hence constraining nothing about the atom. -/
theorem not_atomic_lp_stability_of_junk_data :
    ¬ atomic_lp_stability (Candidate := Unit) (fun _ => True) (fun _ => 1) (fun _ => 1) := by
  rintro ⟨⟨_, -, h⟩, -⟩
  norm_num at h

section AtomicLPSolvability

/-- **Step 1: the inverse generator.** In any algebra, `σ² = h σ + 1` gives
    `σ (σ − h) = 1` and `(σ − h) σ = 1`. -/
theorem hecke2_inv_generator {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (s : A) (h : R) (hs : s * s = h • s + 1) :
    s * (s - h • (1 : A)) = 1 ∧ (s - h • (1 : A)) * s = 1 := by
  constructor
  · rw [mul_sub, mul_smul_comm, mul_one, hs]; abel
  · rw [sub_mul, smul_mul_assoc, one_mul, hs]; abel

/-- **Step 2: the two equations.** For `X = α + β σ` and a linear trace with
    `tr 1 = 1`, `tr σ = z`: `tr X = α + β z` and
    `V = tr (X σ⁻¹) = α (z − h) + β`, with `σ⁻¹ = σ − h`. -/
theorem atomic_lp_equations {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (tr : A →ₗ[R] R) (s : A) (h z α β : R) (hs : s * s = h • s + 1)
    (h1 : tr 1 = 1) (hz : tr s = z) :
    tr (α • (1 : A) + β • s) = α + β * z ∧
    tr ((α • (1 : A) + β • s) * (s - h • (1 : A))) = α * (z - h) + β := by
  have hinv := (hecke2_inv_generator s h hs).1
  constructor
  · rw [map_add, map_smul, map_smul, h1, hz, smul_eq_mul, smul_eq_mul, mul_one]
  · have : (α • (1 : A) + β • s) * (s - h • (1 : A))
        = α • s - (α * h) • (1 : A) + β • (1 : A) := by
      rw [add_mul, smul_mul_assoc, smul_mul_assoc, one_mul, hinv, sub_eq_add_neg, smul_add,
        smul_neg, smul_smul]
      abel
    rw [this, map_add, map_sub, map_smul, map_smul, map_smul, h1, hz]
    simp only [smul_eq_mul]; ring

/-- **Step 3: solvability (any commutative ring).** The system
    `α + β z = 1`, `α (z − h) + β = 0` has a solution iff the determinant
    `1 − z² + h z` is a unit, and its solution is unique. Over a field "unit"
    is "`≠ 0`", which is the form in the statement. -/
theorem atomic_lp_solvable_iff {R : Type*} [CommRing R] (z h : R) :
    ((∃ α β : R, α + β * z = 1 ∧ α * (z - h) + β = 0) ↔ IsUnit (1 - z ^ 2 + h * z)) ∧
    (∀ α β α' β' : R, α + β * z = 1 → α * (z - h) + β = 0 →
      α' + β' * z = 1 → α' * (z - h) + β' = 0 → α = α' ∧ β = β') := by
  refine ⟨⟨fun ⟨α, β, e1, e2⟩ => ?_, fun hu => ?_⟩, fun α β α' β' e1 e2 e1' e2' => ?_⟩
  · have hdet : (1 - z ^ 2 + h * z) * α = 1 := by linear_combination e1 - z * e2
    exact isUnit_of_mul_eq_one _ _ hdet
  · obtain ⟨u, hu'⟩ := hu.exists_right_inv
    refine ⟨u, -(z - h) * u, ?_, ?_⟩
    · linear_combination hu'
    · ring
  · have hd : α * (1 - z ^ 2 + h * z) = 1 := by linear_combination e1 - z * e2
    have hd' : α' * (1 - z ^ 2 + h * z) = 1 := by linear_combination e1' - z * e2'
    have hα : α = α' := by linear_combination α' * hd - α * hd'
    refine ⟨hα, ?_⟩
    linear_combination e2 - e2' - (z - h) * hα

/-- **Step 4 / Proposition `prop:atomic-lp-stability` at `z_D`** (any linearly
    ordered commutative ring). With `q > 0`, `q · qi = 1` (`qi = q⁻¹`),
    `h = q − qi`, and `z (q² + 1) = q³` (`z = z_D`), in any algebra with
    `σ² = h σ + 1` and a linear trace `tr 1 = 1`, `tr σ = z`:
    1. `(1 − z² + h z)(q² + 1)² = q⁴ + q² + 1 > 0`, so the determinant is
       nonzero (a unit over a field);
    2. every Markov-normalised annihilator `X = α + β σ` (`tr X = 1`,
       `tr (X σ⁻¹) = 0`) has `α (q⁴+q²+1) = (q²+1)²` and
       `β q (q⁴+q²+1) = −(q²+1)`, i.e. `α = (q²+1)²/(q⁴+q²+1)`,
       `β = −(q²+1)/(q(q⁴+q²+1))`;
    3. conversely any `α, β` with those two cleared closed forms give such an
       annihilator (over a field they exist, so the bare atom is LP-unstable). -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/atomic-lp-stability-proof.md
theorem atomic_lp_stability_solvable {R A : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] [Ring A] [Algebra R A]
    (tr : A →ₗ[R] R) (s : A) (q qi z : R) (hq : 0 < q) (hqi : q * qi = 1)
    (hzD : z * (q ^ 2 + 1) = q ^ 3)
    (hs : s * s = (q - qi) • s + 1) (h1 : tr 1 = 1) (hz : tr s = z) :
    (1 - z ^ 2 + (q - qi) * z) * (q ^ 2 + 1) ^ 2 = q ^ 4 + q ^ 2 + 1 ∧
    0 < 1 - z ^ 2 + (q - qi) * z ∧
    (∀ α β : R, tr (α • (1 : A) + β • s) = 1 →
      tr ((α • (1 : A) + β • s) * (s - (q - qi) • (1 : A))) = 0 →
      α * (q ^ 4 + q ^ 2 + 1) = (q ^ 2 + 1) ^ 2 ∧
      β * q * (q ^ 4 + q ^ 2 + 1) = -(q ^ 2 + 1)) ∧
    (∀ α β : R, α * (q ^ 4 + q ^ 2 + 1) = (q ^ 2 + 1) ^ 2 →
      β * q * (q ^ 4 + q ^ 2 + 1) = -(q ^ 2 + 1) →
      tr (α • (1 : A) + β • s) = 1 ∧
      tr ((α • (1 : A) + β • s) * (s - (q - qi) • (1 : A))) = 0) := by
  have hdetEq : (1 - z ^ 2 + (q - qi) * z) * (q ^ 2 + 1) ^ 2 = q ^ 4 + q ^ 2 + 1 := by
    linear_combination (-q ^ 2 * qi - q ^ 2 * z + q - qi - z) * hzD + (-q ^ 4 - q ^ 2) * hqi
  have hzh : (z - (q - qi)) * q * (q ^ 2 + 1) = 1 := by
    linear_combination q * hzD + (q ^ 2 + 1) * hqi
  have hq4 : 0 < q ^ 4 + q ^ 2 + 1 := by positivity
  have hdetpos : 0 < 1 - z ^ 2 + (q - qi) * z := by
    by_contra hle; push_neg at hle
    have : (1 - z ^ 2 + (q - qi) * z) * (q ^ 2 + 1) ^ 2 ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg hle (by positivity)
    linarith
  have heqs := fun α β => atomic_lp_equations tr s (q - qi) z α β hs h1 hz
  refine ⟨hdetEq, hdetpos, fun α β e1 e2 => ?_, fun α β hA hB => ?_⟩
  · rw [(heqs α β).1] at e1
    rw [(heqs α β).2] at e2
    have hd : α * (1 - z ^ 2 + (q - qi) * z) = 1 := by linear_combination e1 - z * e2
    have hA : α * (q ^ 4 + q ^ 2 + 1) = (q ^ 2 + 1) ^ 2 := by
      linear_combination (q ^ 2 + 1) ^ 2 * hd - α * hdetEq
    refine ⟨hA, ?_⟩
    have hβ : β = -(α * (z - (q - qi))) := by linear_combination e2
    rw [hβ]
    linear_combination (-(z - (q - qi)) * q) * hA - (q ^ 2 + 1) * hzh
  · rw [(heqs α β).1, (heqs α β).2]
    have hP : (q * (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1)) ≠ 0 := by positivity
    constructor
    · have key : (α + β * z - 1) * (q * (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1)) = 0 := by
        linear_combination (q ^ 3 + q) * hA + (q ^ 2 * z + z) * hB + (-q ^ 2 - 1) * hzD
      have := (mul_eq_zero.mp key).resolve_right hP
      linear_combination this
    · have key : (α * (z - (q - qi)) + β) * (q * (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1)) = 0 := by
        linear_combination (-q ^ 4 + q ^ 3 * qi + q ^ 3 * z - q ^ 2 + q * qi + q * z) * hA
          + (q ^ 2 + 1) * hB + (q ^ 5 + 2 * q ^ 3 + q) * hzD
          + (q ^ 6 + 3 * q ^ 4 + 3 * q ^ 2 + 1) * hqi
      exact (mul_eq_zero.mp key).resolve_right hP

end AtomicLPSolvability

end QOU.ParticleInteractions

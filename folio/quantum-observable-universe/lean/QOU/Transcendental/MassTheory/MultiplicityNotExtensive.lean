/-
# The multiplicity channel of a trace-sum binding law is sub-extensive

## Why this file exists

The binding arc's one open problem is the **super-pairwise additive extensive
object**: `B(K) = m_e · Σ_λ y_λ χ^λ Δ_λ` needs a term that grows like the
nucleon count `A` and is not a per-block reweighting.

`QOU/Hecke/BondCutSymmetry.lean` (bean `qou-qve5`) excludes one whole class of
candidates — a **positive pair-additive bond count**. Its two load-bearing
theorems both quantify over hypotheses that a *trace sum* does not satisfy:

* `bondSum` is the three-term shape `e_pp·n_pp + e_pn·n_pn + e_nn·n_nn`;
* `bondSum_nonneg` needs `0 ≤ n_pp`, `0 ≤ n_pn`, `0 ≤ n_nn` — the summands are
  **counts**.

The Frobenius pairing escapes both at once. It is a sum over *partitions*, not
over pairs, and its summands carry the proved sign
`Δ_λ = (-1)^{n(λ)}·dim V_λ`, so they are not counts. Nothing in
`BondCutSymmetry` reaches it.

This file asks whether the escape *buys* anything, and answers **no for one
sub-channel**, unconditionally.

## The decomposition

A trace sum over the partitions of `n = 3A` has two ways to be large: one
summand can be large, or there can be many summands. Write the second as the
**multiplicity surplus**

```
multiplicitySurplus T M  :=  log T  -  log M
```

with `T` the sum's amplitude and `M` its dominant summand's — the amount by
which the sum's log-amplitude exceeds its own largest term's. The triangle
inequality plus a uniform bound gives `|Σ| ≤ card · max`, hence

```
multiplicitySurplus  ≤  log (card s)         (`multiplicitySurplus_le_log_card`)
```

and **that is the whole content of the multiplicity channel**: no matter how the
signs fall, how the weights are distributed, or what the braid word is, having
`m` summands instead of one can add at most `log m` to the log-amplitude. The
bound is one-sided, which is the direction that matters — cancellation only
makes the sum smaller, and the claim under test is that multiplicity makes the
binding *bigger*.

## The verdict, and it is quantitative rather than asymptotic

Under the archimedean bridge (`QOU/Mass/ArchimedeanTraceBridge.lean`) the
binding in MeV is `E₀` times a log-amplitude, so the multiplicity channel
contributes at most `E₀ · log (card s)` MeV. For an `A`-nucleon atom word on
`3A` strands the index set is the partitions of `3A`, and

```
log p(n)  ≤  π√(2n/3)      (Hardy–Ramanujan 1918; Erdős 1942 elementary proof)
log p(3A) ≤  π√(2A)
```

so the channel is `O(√A)`. Three consequences are proved below, each stated for
an arbitrary `√`-law so that nothing depends on the constant:

1. `sqrt_lt_linear_of_sq_lt` — a `c√A` law falls strictly below any positive
   linear rate `a·A` once `A > (c/a)²`. An explicit threshold, not a limit.
2. `card_ge_exp_of_linear_le_log_card` — the contrapositive with teeth: for the
   multiplicity channel to *supply* rate `a`, the number of summands must be at
   least `exp(a·A)`, i.e. **exponential** in `A`. The partition count is
   `exp(O(√A))`, and no reading of the corpus changes that.
3. `sqrt_law_shortfall` — the **scale-free** form, and the one that decides it.
   `E₀` is not determined (`QOU/Hecke/BindingScaleCandidates.lean`, bean
   `qou-v8ct`: a uniform factor is 98.6 % of the squared log-residual and is
   undecidable against a uniform rescaling of the bond energies at fixed law),
   so any argument that turns on the *value* of `E₀` is worthless here. Instead:
   normalise the `√` law to agree with the measured binding at one mass number
   `A₁`. Then at every `A₂ > A₁` it undershoots by exactly `√(A₂/A₁)` —
   **independent of `E₀` and of `c`.** The shape is wrong, and no choice of
   scale repairs a shape.

`sqrt_per_nucleon_antitone` records the same fact per nucleon: the channel's
contribution per nucleon is non-increasing in `A`, against a measured `B/A` that
is flat to within a few per cent over `A = 12 … 238`. A decaying quantity is not
a saturating one.

## Scope

**Scope-(b) structural exclusion** in the sense of AGENTS.md §"Before declaring
refuted": the invariant cited is the triangle inequality together with the
sub-exponential growth of the partition function, so the exclusion is of an
*ingredient* — the multiplicity of the partition sum — and not merely of one
construction's magnitude. What is excluded is that channel **alone**; the
theorems say nothing against a law in which multiplicity appears beside
something else.

**What this does NOT exclude, and it is the live remainder.** The dominant
summand's own log-weight `log |y_λ χ^λ(β_A)|` is untouched. The atom word on
`3A` strands has word length `Θ(A)`, so a single character's log *can* grow
linearly — that channel has the right growth class and is where the extensive
term must live if the trace sum carries one at all. This is an independent,
unconditional reason for the concentration that
`QOU/BraidKnot/BindingConcentration.lean` argues from LP sparsity: there,
concentration is a property of the chosen linear program; here it is forced by
counting, whatever program is written.

## What is proved and what is hypothesis

Everything below is proved. Everything in *this* file is over `ℝ`, because
`Real.log` and `Real.sqrt` are archimedean constructs; the counting bound the
whole argument rests on needs no ordering beyond a linearly ordered ring and
lives in the sibling `QOU/Mass/MultiplicityCountingBound.lean` per §7c — the
same split as `BondCutSymmetry` / `BondCutSymmetryLogBound`. The
Hardy–Ramanujan bound is **not** proved here —
it enters `hardyRamanujan_gives_sqrt_law` as an explicit hypothesis, named and
citable, in the `_of_` style of AGENTS.md §"Conditional-proved ≠
premise-established". No nuclear datum appears in any statement; `A₁`, `A₂`,
`B₁` are universally quantified.

Producer: `computations/brng_multiplicity_channel_bound_probe.py`.
Bean `qou-brng`. Companion exclusions that this one does not overlap:
`QOU/Hecke/BondCutSymmetry.lean`, `QOU/Mass/CoordinationSaturation.lean`,
`QOU/MassTheory/ChainBondOrderDependence.lean`,
`QOU/MassTheory/BodyOrderRecurrenceDepth.lean`,
`QOU/MassTheory/MayerThreeBodySign.lean`,
`QOU/Mass/BrunnianTripleExhaustion.lean`.

-- Ref: [macdonald1995] https://doi.org/10.1093/oso/9780198534891.001.0001
-/

import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import QOU.MassTheory.MultiplicityCountingBound
import QOU.Core.MultiplicityNotExtensiveCuts

namespace QOU.Mass.MultiplicityNotExtensive

open QOU.Mass.MultiplicityCountingBound

/-! ## Part 1 — the counting bound

`MultiplicityCountingBound.abs_sum_le_card_mul` supplies `|Σ a| ≤ card · M`
over a generic linearly ordered ring: the whole multiplicity channel, for
arbitrary signs. Everything in this file turns that into an archimedean
statement about growth in `A`. -/

/-! ## Part 2 — the log form: the multiplicity surplus -/

/-- The **multiplicity surplus**: how much the sum's log-amplitude exceeds the
log-amplitude of its own largest summand. Under the archimedean bridge
(`ArchimedeanTraceBridge`) binding is `E₀` times a log-amplitude, so this is the
part of the binding that multiplicity — as opposed to any single partition's
weight — could be responsible for. -/
noncomputable def multiplicitySurplus (T M : ℝ) : ℝ :=
  Real.log T - Real.log M

/-! The bounds `0 ≤ multiplicitySurplus T M ≤ log m` (for `M ≤ T ≤ m·M`) are stated on cuts in
`QOU/Core/MultiplicityNotExtensiveCuts.lean` (`applyMono_logCut_le`,
`multiplicitySurplus_le_log_card_cut`); their `ℝ` forms were retired to fsh-guts by the
per-theorem strangler (shard S2, 2026-12-05). -/

/-! ## Part 3 — a `√` law is not a linear law, with an explicit threshold

`sqrt_lt_linear_of_sq_lt` (`c·s < a·A` for a square root `s` of `A` once `c² < a²A`) holds in
any ordered commutative ring and lives in `QOU/Core/MultiplicityNotExtensiveCuts.lean`. -/

/-- **The contrapositive with teeth.** If the multiplicity channel is to supply
a term linear in `A` at rate `a`, the number of summands must be at least
`exp (a·A)` — exponential in the nucleon count. The partitions of `3A` number
`exp(O(√A))`, so this is not a bound that a larger search could meet; it is a
bound on the index set itself. -/
theorem card_ge_exp_of_linear_le_log_card {m a A : ℝ} (hm : 0 < m)
    (h : a * A ≤ Real.log m) :
    Real.exp (a * A) ≤ m := by
  have h2 := Real.exp_le_exp.mpr h
  rwa [Real.exp_log hm] at h2

/-! ## Part 4 — the scale-free shape statement

`E₀` is undetermined (`BindingScaleCandidates`, bean `qou-v8ct`), so the
exclusion must not turn on its value. Normalise instead: let the `√` law agree
with the measured binding at one mass number, and read off what it does
everywhere else. The three statements (`sqrt_law_shortfall`, `sqrt_law_undershoots`,
`sqrt_per_nucleon_antitone`) hold for any square root `s` in an ordered commutative ring and
live in `QOU/Core/MultiplicityNotExtensiveCuts.lean`; `√` is an algebraic extension. -/

/-! ## Part 5 — the applied corollary, with Hardy–Ramanujan named

The growth bound on the partition function is classical and is **not** proved
here. It is carried as an explicit hypothesis so that the conditional is visibly
a conditional, per AGENTS.md §"Conditional-proved ≠ premise-established". -/

/-- **Hardy–Ramanujan gives the `√` law.** If the number of summands `m` of the
`A`-nucleon trace sum obeys `log m ≤ c·√A` — which the partition count `p(3A)`
does, with `c = π√2`, by Hardy–Ramanujan — then the multiplicity surplus obeys
the same bound, and hence (`sqrt_lt_linear_of_sq_lt`) is strictly below any
positive linear rate beyond an explicit threshold. -/
theorem hardyRamanujan_gives_sqrt_law {T M m c A : ℝ}
    (hT : 0 < T) (hM : 0 < M) (hm : 0 < m) (h : T ≤ m * M)
    (hHR : Real.log m ≤ c * Real.sqrt A) :
    multiplicitySurplus T M ≤ c * Real.sqrt A := by
  have hcard : multiplicitySurplus T M ≤ Real.log m := by
    have hlog : Real.log T ≤ Real.log (m * M) := Real.log_le_log hT h
    rw [Real.log_mul (ne_of_gt hm) (ne_of_gt hM)] at hlog
    unfold multiplicitySurplus
    linarith
  exact le_trans hcard hHR

/-- **The exclusion, assembled.** Under a Hardy–Ramanujan-type bound on the
number of summands, the multiplicity surplus is strictly less than the extensive
term `a·A` for every `A` past the exhibited threshold `(c/a)²`. So the
multiplicity channel of a trace-sum binding law cannot be the extensive term —
on any graph, at any scale, with any signs, for any braid word. -/
theorem multiplicity_not_extensive {T M m a c A : ℝ}
    (hT : 0 < T) (hM : 0 < M) (hm : 0 < m) (h : T ≤ m * M)
    (hHR : Real.log m ≤ c * Real.sqrt A)
    (ha : 0 < a) (hc : 0 ≤ c) (hA : (c / a) ^ 2 < A) :
    multiplicitySurplus T M < a * A := by
  have hApos : 0 < A := lt_of_le_of_lt (by positivity) hA
  have hA' : c ^ 2 < a ^ 2 * A := by
    rw [div_pow, div_lt_iff₀ (by positivity)] at hA
    linarith
  exact lt_of_le_of_lt (hardyRamanujan_gives_sqrt_law hT hM hm h hHR)
    (sqrt_lt_linear_of_sq_lt ha hc (Real.sqrt_nonneg A) (Real.mul_self_sqrt hApos.le) hA')

/-- **The exclusion has content: a witness that the hypotheses are satisfiable.**
Not a vacuous conditional — at `T = M = m = 1`, `c = 0`, `a = A = 1` the
antecedents hold and the conclusion is a genuine strict inequality. Guards
against the failure mode of AGENTS.md §"No trivial trues". -/
example : multiplicitySurplus 1 1 < (1 : ℝ) * 1 := by
  refine multiplicity_not_extensive (T := 1) (M := 1) (m := 1) (a := 1) (c := 0)
    (A := 1) one_pos one_pos one_pos (by norm_num) ?_ one_pos le_rfl (by norm_num)
  simp

end QOU.Mass.MultiplicityNotExtensive

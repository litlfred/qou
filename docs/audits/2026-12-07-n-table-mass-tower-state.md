# N-table: the mass tower and the Markov state (N13, N18, N20, N24), 2026-12-07

Milestone `qou-nt00` ("N-table to zero"), epics `qou-nt05` (N13) and `qou-nt06` (N18, N20, N24). Owner, on
the project timeline: "keep draining stability... put all the narrative proof fixes as part of stability.
what open gaps still?" This note takes the four rows of the named-choice register
(`folio/quantum-observable-universe/introduction/intro-named-choices.md`) that this group owns. For each it
asks whether the choice is (a) derivable, (b) a gauge or normalisation, (c) reducible to or mergeable with
another choice, or (d) a premise. No register row, block, number, `q₀` or scored row is changed here; any
retirement or rewording waits for the owner's card. No measured value enters any statement below.

Builds on: [`2026-12-04-mass-tower-unknowns-ledger.md`](2026-12-04-mass-tower-unknowns-ledger.md),
[`2026-12-05-states-and-electroweak-attack-N13-N12-N15.md`](2026-12-05-states-and-electroweak-attack-N13-N12-N15.md)
(strand removal, `StrandRemovalForcesQuantumTrace`),
[`2026-12-05-mass-tower-choices-n18-n20-n25-attack.md`](2026-12-05-mass-tower-choices-n18-n20-n25-attack.md),
[`2026-12-07-n-table-dependency-pass.md`](2026-12-07-n-table-dependency-pass.md), and the 2026-12-07
mass-tower notes (cable cut, cluster locality, chain recursion, filtered locality). The model of a
retirement is N17 (merged into N18 through `QOU.MassTheory.SlotLogTiedFugacity.tied_eq_smul_log`) and
N25 (derived from N20 through `QOU.MTower.SlotTotality.totality_iff`): a Lean statement that turns the
row into a consequence of a row that stays, then an owner card.

## Lean added (both new files, standard axioms only)

| File | Declarations |
|---|---|
| [`QOU/MassTheory/TowerStateMarkovFromStabilisation.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/TowerStateMarkovFromStabilisation.lean) | `compatible_rowCap_weights`, `compatible_rowCap_exists`, `markov_defect`, `markov_iff_defect_zero`, `markov_forces_z`, `classical_defect`, `product_state_compatible`, `product_markov_point`, `quantum_point_markov`, `unknot_invariance_gives_markov`, `unknot_invariance_forces_defect_zero` (namespace `QOU.MassTheory.TowerStateMarkov`) |
| [`QOU/MassTheory/VacuumFormSignOrder.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/VacuumFormSignOrder.lean) | `tower_nonpos`, `tower_nonneg`, `sign_iff_vacuum_top`, `sign_not_gauge` (namespace `QOU.MassTheory.VacuumFormSign`) |

Both are stated over a commutative ring (the first) or a strictly ordered commutative ring (the second);
the only field-type steps (cancel `[2]`, cancel a nonzero weight) are named hypotheses. Checked with
`lean`-direct against the warm workspace at `/tmp/leanws` (toolchain v4.24.0):
`LEAN_PATH=<mathlib, batteries, aesop, Qq, proofwidgets, plausible, LeanSearchClient, importGraph lib dirs> LEAN_NUM_THREADS=1 nice -n 19 lean <file> -o <scratch>.olean`,
exit 0 for both, and `#print axioms` on the main declarations gives `propext, Classical.choice, Quot.sound`
only (no `sorryAx`). They were not built through `lake build`, and no `.ts` block references them yet.

## N13: the centre state of the mass channel is Markov

**Literature.** Markov traces on the Hecke tower: Ocneanu, and Jones, *Hecke algebra representations of
braid groups and link polynomials* (Ann. Math. 1987), §5–6. For each `z` there is exactly one, and the
family gives HOMFLY. On Temperley–Lieb at generic `q` the Markov trace is unique, with the index fixing
the parameter (Jones, *Index for subfactors*, Invent. Math. 1983; Goodman–de la Harpe–Jones 1989).
Compatible traces that need not be Markov, i.e. harmonic functions on the Bratteli diagram, are a much
larger set. At `q = 1` the extremal ones on the two-row Young graph are the Thoma characters with
`α₁ + α₂ = 1` (Thoma 1964; Vershik–Kerov 1981), and the graph does not depend on generic `q` (Wenzl 1988).
Markov's theorem says that conjugation and stabilisation generate equivalence of closures (Markov 1936;
Birman, *Braids, Links and Mapping Class Groups*, 1974, Thm 2.3). The quantum trace of a ribbon category is
Markov (Reshetikhin–Turaev 1990; Turaev 1994). In the corpus: `prop:markov-trace-frobenius-selection`
(row cap plus faithfulness plus M1–M3 force `z = q³/(q²+1)`); `StrandRemovalForcesQuantumTrace`
(a bimodular strand removal that keeps TL closed forces `Tr_q`); `SpectralDualityTransfer.markov_weights_eq_qdim`;
and the ledger's §"N13: the trace property is now forced".

**What the row says, and a defect in its wording.** The row reads "Markov: its weights on the channel
blocks are compatible with the inclusion of each strand count in the next". Those are two different
conditions, and the first does not imply the second:

- *Compatible with the inclusion* (restriction of `τ_{n+1}` to `H_n` is `τ_n`). With the derived row cap
  (rank two) and normalisation, the level-3 traces are exactly `(y₃, y₂₁, y₁₁₁) = (1 − 2b, b, 0)` with
  `b` free (`compatible_rowCap_weights`, `compatible_rowCap_exists`; the only hypothesis is that `[2]` is
  not a zero divisor, which holds in `ℤ[q, q⁻¹]`).
- *Markov* (M3, `τ(xσ_n) = z τ(x)`). On that family the level-3 Markov equation has defect
  `τ₃(σ₁σ₂) − τ₂(σ₁)² = b(1 − [2]²b)` (`markov_defect`, `markov_iff_defect_zero`). Faithfulness then
  gives `[2]²b = 1` and `z[2] = q²` (`markov_forces_z`), which is the existing selection theorem reached
  from the compatible family.
- The classical post-transcription state `Tr((½)^{⊗n}·)` is compatible and not Markov: its defect is
  `−(q − q⁻¹)²d⁴` with `2d = 1` (`classical_defect`). It vanishes only at `q² = 1`.
- Among the product states `Tr(D^{⊗n}·)`, `D = diag(d₁, d₂)`, `d₁ + d₂ = 1` (these are the
  `q`-analogue of the Thoma family: block weight `s_λ(d₁, d₂)`, `b = d₁d₂`; `product_state_compatible`),
  the faithful Markov ones are `d₁ ∈ {q/[2], q⁻¹/[2]}` (`product_markov_point`, `quantum_point_markov`).
  That is `D = K/[2]`, the quantum trace; its Weyl flip gives the same symmetric weights. The Markov trace
  is the Thoma point `(α₁, α₂) = (q², 1)/(q² + 1)`, and `y_(n−k,k) = s_(n−k,k)(q/[2], q⁻¹/[2]) = [n−2k+1]/[2]ⁿ`.

**Stabilisation is the content.** The words `1 ∈ B₁`, `σ₁ ∈ B₂` and `σ₁σ₂ ∈ B₃` all close to the unknot,
with writhe 0, 1 and 2. Suppose a normalisation with one factor per strand and one per crossing,
`F(β) = λⁿθ^{−e(β)}τ(β)`, gives them the same value. Then `τ₂(σ) = θλ⁻¹ =: z` and `τ₃(σ₁σ₂) = z²`
(`unknot_invariance_gives_markov`), so the defect is zero (`unknot_invariance_forces_defect_zero`). So
at level three, given rank two (derived) and faithfulness, **N13 is equivalent to: the centre state, up to
a per-strand and per-crossing normalisation, takes the same value on braids with the same closure**. By
Markov's theorem and Ocneanu–Jones uniqueness (cited, not formalised) this holds at every level.

**Is it already in the axioms? No.** The model distinguishes words that have the same closure. The meson
`σ₀²` and the electron `σ₀σ₁σ₀` both close to the Hopf link and are different particles (model ruling). The
centre chart `R̂^Z` is a conjugacy invariant, not a Markov invariant (ledger, stabilisation probe). So
"the mass reads the closed link" is not a premise of the paper, and N13 cannot be derived from it. What N13
asks for is narrower: the **state** `τ` reads closures, even though the chart built from it and from `E_Z`
does not. This is the same content as the 2026-12-05 hypotheses A1 (the removed strand is a spectator) and
A2 (strand removal keeps the braid algebra): the conditional expectation `E_n` with `E_n(xσ_n) = z x` is
the Markov property.

**Verdict: (d) premise, with a reformulation (c).** Confidence high that it is not derivable from the
present axioms. Compatibility alone leaves `b` free (proved), and the paper does not adopt closure
invariance of the mass. It is not a gauge: `b` changes every block weight `w_k = τ(P_k)`.

**What the owner would be asked.**
1. Reword N13 so the two conditions are not run together: "the centre state is invariant under Markov
   stabilisation (with one normalisation factor per strand and per crossing); compatibility with the
   inclusion alone leaves a free weight (`TowerStateMarkov.compatible_rowCap_weights`)". This changes the
   wording only.
2. Optionally move it to a cited premise, "the state is a Markov trace (Ocneanu–Jones)", since its whole
   content is then the textbook M3 property and the rest is derived. The count is unchanged either way.

## N18: extensivity over the pieces of the canonical decomposition

**Literature.** Unique decomposition: Schubert 1949 (knots), Hashizume 1958 (non-split links). Markov
traces are multiplicative over far-commuting pieces and under `#` (Jones 1987), so the logarithm of a
normalised trace is additive. In the corpus this is `AtomWordCutTrace.chain_tr`, and over one-row or
one-column cables it is `CableSymmetriser.colour_cable_chain` and
`ColourWeightFromTrace.laurent_colour_cable_cut`. Cluster decomposition as a physical principle:
Wichmann–Crichton, *Phys. Rev.* 132 (1963) 2788; Weinberg, *The Quantum Theory of Fields* I (1995), ch. 4.
Additive functions of a multiplicative quantity are logarithms: Aczél 1966, and for formal groups
Hazewinkel 1978 §1.6. Free energy of independent modes is additive because the partition function of a
product is the product (Gibbs; any statistical-mechanics text, e.g. Landau–Lifshitz, *Statistical Physics*,
§§ 52–56).

**The question asked: is extensivity forced because the observable is a trace on a tensor or disjoint-union
decomposition?** For the trace layer, yes, and this is already proved: tr is multiplicative on `⊔`, on `#`,
and across one-row or one-column cable cuts, so `log tr` is additive there. For the mass, no. The mass is
`Σ_k w_k (f(x_k) − f(1))`, with `x_k` a fidelity built from `E_Z` and `f` the slot function. Neither half
is multiplicative or logarithmic:
- `f` is bounded and not a logarithm of its argument, so no law `g(xy) = g(x) + g(y)` holds for
  `g = f − f(1)` on `(0, 1]` (`no_additive_slot_law`), and a bounded function that is nonzero somewhere
  on a product-closed set is not additive there (`ClusterLocality.not_additive_of_bounded`);
- the centre chart is strictly sub-multiplicative under `#` (ledger, connected-sum probe), and fails the
  scalar cut on mixed-shape cables (`CentreChartVsTrace.scalar_cut_fails_mixed`).
So the trace's multiplicativity does not reach the mass. N18 is the rule that the mass is assembled
piece by piece.

**What would derive it.** Either (i) a mass that is a logarithm of a trace-built invariant. Then N18 is the
cable-chain theorem, but the ledger's monomial search found no such chart that keeps the fidelity bound.
Or (ii) the cluster hypothesis of `ClusterLocality.PieceComposition.additive`: the cross term tends to 0 as
pieces are pulled apart. On the split part, (ii) is the Wichmann–Crichton cluster decomposition principle,
a standard premise of physics that could be cited. On prime pieces under `#`, "pulled apart" means
lengthening the band. That is the paper's own extension, and the literature does not cover it. On the
levels of a slot, (ii) does not apply (levels cannot be separated). There the content is that a slot's
cost is a function of its joint factor (the slot partition function), and then the logarithm is forced
(`tied_eq_smul_log`): the thermodynamic statement that the cost is a free energy.

**Verdict: (d) premise.** Confidence high, given the two no-gos above. No new Lean: the obstruction is
already formal.

**What the owner would be asked.** Whether to split N18's justification into a cited premise and a
residual choice, without changing the count. The cited premise would be cluster decomposition on split
pieces (Wichmann–Crichton). The residual choice would cover two things: band-locality on `#` and
mixed-shape cables, and "slot cost is a function of the slot partition function" on levels.

## N20: totality

**Literature.** Euler's two `q`-exponentials: the exclusion product `Π(1 + x q^{−(2m+1)})` is entire in
`x`, and the bosonic `Π(1 − x q^{−(2m+1)})^{−1}` has poles at `x = q^{2m+1}` (Gasper–Rahman, *Basic
Hypergeometric Series*, 2nd ed. 2004, §1.3; Andrews–Askey–Roy 1999, ch. 10). In physics this is the
statement that the ideal Fermi gas is defined at every fugacity, while the Bose gas needs `μ < ε₀`
(Landau–Lifshitz §§ 54–56). In the corpus: `QOU.MTower.SlotTotality.totality_iff` (N25 derived from
N20); `HeckeSignChannelIsFermi.sign_iff` and `exclusion_product_eq_sum_subsets` (the route through N35
and I1); `boson_pole_ge_one`, `boson_slot_factor_pos` (the realised range `x ≤ 1` never reaches a pole).

**Analysis.** N20 has two readings. In the base ring it is `t`-adic convergence of the slot series at
every fugacity in `ℤ[q, q⁻¹]`. In the reals it is a mass defined at every `x ≥ 0` and every `q > 1`. It
selects the exclusion statistic and, through `totality_iff`, the fidelity orientation (former N25). It is
not a gauge, because the bosonic slot is a different function with different values on `(0, 1]`. The one
open route to a merge is through the matter strands' Fermi channel (N35/N36): if slot level `m` were a
one-strand label carrying the Jimbo braiding, `sign_iff` would give the exclusion statistic. The
2026-12-05 attack found that identification I1 false as stated (`v_m ⊗ v_m` is an `R`-eigenvector only
at `m = 0`), and I did not find a repair. Totality in `q` (the archimedean half, which is what derives
N25) has no counterpart in N35/N36 at all.

**Verdict: (d) premise. A (c) merge with N35/N36 is possible only for the statistic half, and only if I1
is repaired.** Confidence medium-high. No new Lean.

**What the owner would be asked.** Nothing new this pass. If a card is wanted, the honest one is to keep
N20 and cite it as "the slot gas is defined at every chemical potential" (the Fermi-gas statement), with
the I1 route recorded as the open lead.

## N24: the vacuum form

**Literature.** Two parts. The subtraction of `f(1)` is the unit of `⊔`: a mass additive under `⊔` with an
idempotent unit vanishes on the unit (`NamedChoiceReductions.unknot_mass_zero`). The sign: the binding
energy of a bound state is positive by definition of "bound" (any nuclear-physics text). Nothing in the
literature fixes the sign of a model term from the model alone. F12e
(`2026-12-01-mtower-f12e-stokes-orientation-s2.md`) shows that the orientation acts as `f ↦ Θ − f`.

**Analysis.**
- Subtraction: derived from N18 (already proved; the register's rests-on column records it).
- Sign: on the averaged chart `x_k ∈ (0, 1]` and `f` is increasing, so every bracket `f(x_k) − f(1) ≤ 0`.
  Then for any word that is not the vacuum (some `w_k > 0` with `f(x_k) < f(1)`), `s = +1` holds **if and
  only if** the word's tower term is strictly below the vacuum's (`VacuumFormSign.sign_iff_vacuum_top`).
  So N24 is equivalent to the order statement "linking lowers the tower term: the vacuum is its maximum",
  i.e. the tower interaction is attractive. With N25 now derived from N20, this is the same bit as the
  stretch criterion (former N22): the ledger's caveat stands, and retiring N24 would only move the bit
  into a restored N22.
- Not a gauge: no change of the (positive) energy unit carries the `+` form to the `−` form unless the
  term is zero (`VacuumFormSign.sign_not_gauge`). Every binding changes sign under `s ↦ −s`.

**Verdict: (d), one sign bit, restatable (c).** It can be restated as "the tower term is attractive", the
single premise behind both the sign of the vacuum form and the stretch criterion. Confidence high. It is
not a normalisation. Deriving it would need a model-internal principle that orders a linked word below
its unlinked pieces. A variational "vacuum is the ground state" principle would pick the opposite sign
(`s = −1` makes the vacuum the minimum), so that route does not give the production sign. Fixing the sign
from the measured deuteron binding would be a fit, which the rules forbid.

**What the owner would be asked.** Whether to restate N24 as "the tower interaction is attractive (vacuum
is the maximum of the tower term; `VacuumFormSign.sign_iff_vacuum_top`)", noting that it is the one
premise behind the stretch criterion. The count is unchanged.

## Summary

| Row | Verdict | Confidence | Lean | Owner question |
|---|---|---|---|---|
| N13 | (d) premise; equivalent, given rank two and faithfulness, to stabilisation invariance of the state (M3); compatibility alone leaves `b` free | high | `TowerStateMarkov.*` (new) | reword (compatible ≠ Markov); optionally cite as "Markov trace (Ocneanu–Jones)" |
| N18 | (d) premise; trace layer additive (proved), mass not (proved no-gos) | high | existing | split into cited cluster decomposition (split part) + residual choice |
| N20 | (d) premise; statistic half mergeable with N35/N36 only if I1 is repaired | medium-high | existing | none new |
| N24 | (d) one sign bit = "the tower term is attractive"; not a gauge | high | `VacuumFormSign.*` (new) | restate; same bit as the stretch criterion |

No count change is proposed. The register stays at its current count. The new results are one wording
defect (N13 runs compatibility and Markov together), the exact equivalence of N13 with stabilisation,
and the exact order reading of N24.

## Not done

- N13 at levels above three is cited (Ocneanu–Jones uniqueness, Markov's theorem), not formalised. The
  Schur-function identification of the product-state weights is stated in prose and checked at levels
  two and three only.
- The I1 repair for N20 was not attempted.
- No `.ts` block cites the new declarations. Wiring them waits on the owner's card.

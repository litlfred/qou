# N18 and N20: extensivity, totality, and Gentile statistics (2026-12-13)

Scope: (a), Conditional where stated. No measured value enters any statement. Nothing is wired, no
register row or content block is changed here; register edits are proposals for the owner.
Lean: [`QOU/MassTheory/MTower/GentileSlotTotality.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/GentileSlotTotality.lean).

Builds on: [`2026-12-05-mass-tower-choices-n18-n20-n25-attack.md`](2026-12-05-mass-tower-choices-n18-n20-n25-attack.md),
[`2026-12-07-n-table-mass-tower-state.md`](2026-12-07-n-table-mass-tower-state.md) (§N18, §N20),
[`2026-12-12-n51-n34-n18-closure-attempts.md`](2026-12-12-n51-n34-n18-closure-attempts.md),
and open PR #13647 (`TransferDetCharacter`, N18 mixed-shape clause narrowed to locality).

## Literature first

- **Intermediate statistics.** G. Gentile, *Osservazioni sopra le statistiche intermedie*, Nuovo
  Cimento 17 (1940) 493: a level holds at most `r` quanta; the grand partition factor is
  `Σ_{n≤r} (x p)^n`, Fermi at `r = 1`, Bose at `r = ∞`. Parastatistics: Greenberg 1964
  (`greenberg1964`), Green 1953. Not in the library; cited as standard.
- **Fermi entire, Bose pole.** Gasper–Rahman 2004 §1.3 (`gasper-rahman-2004`): the exclusion
  product is entire in `x`, the bosonic one has poles. Every truncated (Gentile) factor is a
  polynomial in `x`, so also entire.
- **Exterior algebras of quantum-group modules.** Jimbo 1986 (`jimbo1986`): on `V^{⊗n}` of the
  `gl_N` fundamental, `R̂(v_i ⊗ v_i) = q v_i ⊗ v_i`, so equal labels never lie in the `−q⁻¹`
  channel. Berenstein–Zwicknagl, *Braided symmetric and exterior algebras*, Trans. AMS 360 (2008)
  3429: braided exterior algebras are flat (classical dimensions) for the fundamentals but not for
  general modules; this is the literature form of the corpus's I1 obstruction (`v_m ⊗ v_m` is an
  `R`-eigenvector of the Verma module only at `m = 0`).
- **Corpus.** `SlotTotality.totality_iff`, `SlotExclusionLevels`, `SlotLogTiedFugacity`,
  `ClusterLocality`, `CentreChartVsTrace.scalar_cut_fails_mixed`, PR #13647. A corpus grep for
  "Gentile", "parastatistic" and "intermediate statistic" across `folio/`, `docs/audits/` and the
  Lean tree finds only the Greenberg colour citation in `borromean-decuplet-derivation.md`; no prior
  treatment of the slot alphabet.

## Preregistration

Written before the Lean was checked: `/mnt/project-files/n18-n20-extensivity/preregistration.md`
(project files), questions Q1–Q4 below with the predicted answers.

## Results

| Q | Question | Result |
|---|---|---|
| Q1 | Does totality in the fugacity select exclusion once Gentile orders are allowed? | **No** (prediction confirmed). `gentile_fugacityTotal`: every finite order `r` passes. `gentileFactor_two_ne_exclusion`: order 2 is a different slot. `boson_fails_gentile_passes`: only unbounded occupation fails. |
| Q2 | Does the cited exclusion principle give `r = 1` without I1? | **No.** The principle is about matter-strand pairs (`sign_iff`). It reaches the slot only if slot levels are labels of matter-strand states (I1). With I1 on a Jimbo `gl` weight basis (flat by Berenstein–Zwicknagl), `sign_channel_same_level_vanishes` gives at most one quantum per level, hence `r = 1`, and the fugacity direction of N20 becomes a theorem. With I1 on the Verma `M(−ρ)` it fails (2026-12-05). |
| Q3 | Under I1, is the levels clause of N18 the split (tensor-factor) clause? | **Partly.** The slot partition function of a disjoint union of levels is the product of the two (`Finset.prod_union` on `exclusion_product_eq_sum_subsets`); that is trace multiplicativity on a tensor factor. That the cost is a function of that partition function is still a premise; given it, the logarithm is forced (`tied_eq_smul_log`). No count change. |
| Q4 | Anything new on the mixed-shape cable clause? | Nothing from this thread. PR #13647 (open, another project) proves the form of a gluing-multiplicative cost is `ψ ∘ det`, leaving only locality chosen. Not duplicated here. |

## What this changes

1. **A wording defect.** `rem:mtower-assumed-principles` item 5 says slot totality "selects the
   exclusion statistic", and `SlotTotality.totality_iff` proves that inside a two-letter alphabet.
   With the alphabet widened, totality excludes only unbounded occupation. The base-ring form has the
   same gap: at `x = q` the Gentile level-`m` factor is `Σ_{n≤r} t^{2mn}`, which converges `t`-adically
   for every finite `r` (argued, not in Lean). So the exclusion slot rests on one of two inputs that
   the register does not name: the restriction of the alphabet to `{exclusion, boson}`, or I1 together
   with the cited exclusion principle.
2. **What N20 then carries.** If I1 (on a weight basis with Jimbo braiding) is adopted, N20's
   fugacity half is a theorem and N20 narrows to its `q` half, which is what derives the fidelity
   orientation (former N25). If I1 is not adopted, N20 must also state the alphabet. Either way the
   count stays one.
3. **N18.** Unchanged in count. Its three clauses stand as worded in the register; Q3 shows the
   levels clause and the split clause share one form (additivity over tensor factors) once I1 is
   granted, which supports reading N18 as one principle rather than three.

**Verdict.** N18: (d) premise, no change. N20: (d) premise, with a scope correction: its statistic
selection is conditional on an unnamed alphabet restriction or on I1. Clean negative for "totality
selects exclusion" outside the two-letter alphabet.

## Proposed register edits (for the owner; not applied)

- N20 row: after "Totality", add: "Within the alphabet {exclusion, boson}; over Gentile's
  intermediate statistics, totality in the fugacity excludes only unbounded occupation
  (`GentileSlotTotality.gentile_fugacityTotal`), and the exclusion slot needs either that alphabet or
  the identification of slot levels with matter-strand labels (then the cited exclusion principle
  gives it)."
- `rem:mtower-assumed-principles` item 5: "This selects the exclusion statistic" → "Between the
  exclusion and bosonic statistics this selects the exclusion statistic; finite-order intermediate
  statistics also pass."

Default if nothing is decided: the register keeps its current wording, and this audit plus the Lean
file record the scope.

## Follow-up: aligning Verma and Jimbo (owner request 2026-12-13 19:19Z, "try... and can we align w/ Verma and Jimbo?")

Lean: [`QOU/MassTheory/MTower/VermaJimboSlotAlignment.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/VermaJimboSlotAlignment.lean).

The 2026-12-05 reading I1 asked the Verma module `M(−ρ)` to do two jobs: supply the level weights `q^{−(2m+1)}` and supply the braiding. It fails at the second (its `R`-matrix has `v_m ⊗ v_m` as an eigenvector only at `m = 0`). The alignment splits the jobs:

- **Weights from Verma.** The `K`-weights of `M(−ρ)` act on pair states as the diagonal grading `D ⊗ D` (`vermaWeight`, `gradePair`).
- **Braiding from Jimbo.** The levels are labels of the `gl_n` fundamental with Jimbo's braiding (`HeckeSignChannelIsFermi.braid`).
- `braid_gradePair`: the grading commutes with the braiding, for any weights, over any commutative ring. So both channels are preserved (`gradePair_isSign`, `gradePair_isSym`).
- `verma_graded_sign_same_level_vanishes`: with the Verma weights and the cited exclusion principle (`−q⁻¹` channel), no two strands share a level. `verma_exclusion_slot`: the graded count of allowed occupations is the exclusion slot `Π(1 + x q^{−(2m+1)})`.

All four: lean-direct exit 0 with `-DautoImplicit=false`; `#print axioms` = `propext, Classical.choice, Quot.sound`.

**Reading.** The two structures are compatible: the Verma weights are a symmetry of Jimbo's pair channels, so the exclusion slot with the Verma weights follows from the cited exclusion principle once the slot levels are a weight basis of a matter strand's space (I1′). Only the Verma module's `K`-weights are used, not its `E`, `F` action or its own `R`-matrix; those do not align (finite `gl_n` fundamental against an infinite Verma). I1′ remains an identification, so the count is unchanged; if adopted, N20's fugacity half is a theorem and N20 narrows to its `q` half (the orientation). Finitely many levels; the infinite slot is the `t`-adic limit (not in Lean).

## Follow-up 2: slot levels from the horizontal/vertical split of the frame coaction (owner question 2026-12-13 19:53Z)

Lean: [`QOU/MassTheory/MTower/FramingLevelNotExclusive.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/FramingLevelNotExclusive.lean).

Corpus: `prop:mtower-verma-origin` derives the weights `K_m = q^{−(2m+1)}` as the de-framing of a one-strand framing `m`; `rem:dirac-operator-origin` splits the frame coaction into a vertical part (fibre, Jackson dilation, framing) and a horizontal part (`T_q = q^{−1}π_H + π_V`). The question: does that split make slot levels into strand states, so that the exclusion principle gives one quantum per level?

Result (scope (a), negative for one-per-level). Reading framing as vertical makes it a **central grading** on a strand's space `V`, not a label of `V`'s basis. Two strands at the same framing level carry one common scalar, and the braiding still acts on `V`'s own labels. For the derived rank two, the `−q⁻¹` channel of `V ⊗ V` is one-dimensional and nonzero (`wedge_isSign`, `wedge_ne_zero`), and grading both strands by the same level weight keeps it there (`sameLevel_pair_isSign`, `sameLevel_pair_ne_zero`). So two strands may share a framing level: the vertical reading gives up to `rank V = 2` quanta per level, a spin-doubled exclusion slot (classical character `(1 + xK_m)²`), not the one-quantum factor `1 + xK_m` of the current chart.

What the split does give: the horizontal/vertical separation is the reason the Verma weights and Jimbo's braiding commute (`braid_gradePair`: vertical grading, horizontal braiding). To get one quantum per level from it, the strand's internal state must also be fixed (one state of `V` per level, a polarisation). That is a further choice, not a consequence of the split. lean-direct exit 0; axioms standard.

## Follow-up 3: polarisation from the sign or photon choices (owner question 2026-12-13 20:03Z)

Lean: `FramingLevelNotExclusive.polarised_sign_eq_zero`: if both strands at a level are in one fixed weight state of `V`, the `−q⁻¹` channel is zero there, so polarisation plus the cited exclusion principle gives one quantum per level. lean-direct exit 0, standard axioms.

- **Sign (orientation) bit: yes, for a uniform polarisation.** The mirror `q ↦ q⁻¹` acts on strand labels as index reversal (`HeckeSignChannelIsFermi.sign_mirror_iff_rev`), i.e. it swaps the two weight states `q`, `q⁻¹` of rank-two `V`. A polarisation that is the same at every level is therefore one bit, the same kind of bit as the existing `q`-versus-`q⁻¹` orientation bit (N5, N24). Which state matches the slot: the offset `−1` in `q^{−(2m+1)}` is `−ρ` (`prop:mtower-radial-trace-log`, item 2), and for `sl₂` `ρ` is the fundamental weight, so `q^{−1}` is the lower weight state of `V`; reading `K_m = q^{−1}·q^{−2m}` (lower state times the framing step) reproduces the slot. That factorisation is a reading, checked here only at the level of weights.
- **Not shown:** that the orientation bit and the polarisation bit are one bit (tied by a theorem) rather than two bits that happen to have the same shape; and that the polarisation is the same at every level (a level-dependent polarisation is not excluded by anything here).
- **Photon basis choice: no direct route.** The photon weights `±q^{±1}h` are coefficients of an element of `H₃`; they act on strand pairs and do not pick a weight state of `V`. The photon reaches the polarisation only through the orientation bit (its chiral vertex `σ₀σ₁⁻¹` flips under the mirror).

## Follow-up 4: the polarisation is forced, uniform, and is the orientation bit (owner request 2026-12-13, "lean prove")

`QOU/MassTheory/MTower/PolarisationFromVermaWeights.lean`, in any commutative group (the units of the base ring) with `q² ≠ 1`, sorry-free,
axioms `propext, Classical.choice, Quot.sound` only, lean-direct exit 0 with `-DautoImplicit=false`.

Reading, stated as a hypothesis in the file: a slot level `m` is one strand of the rank-two space `V` in
a weight state `s m` (weight `q` or `q⁻¹`) at framing step `m`, so its weight is
`stateWeight q (s m) · q^(−2m)`.

| Theorem | Statement |
|---|---|
| `polarisation_forced` | the slot weights equal the derived `M(−ρ)` weights `q^(−(2m+1))` at every level iff every level is in the lower state `q⁻¹` |
| `mirror_polarisation_forced` | for the mirror tower (`q ↦ q⁻¹`) every level is forced into the upper state `q` |
| `polarisation_eq_orientation` | no polarisation fits both towers, so the polarisation bit is the orientation bit |

So, given the reading, the polarisation is not a choice per level and not a separate bit: the derived
level weights fix it, the same at every level, and the mirror flips it. With
`FramingLevelNotExclusive.polarised_sign_eq_zero` and the cited exclusion principle this gives one
quantum per level. What stays assumed: the reading itself (slot level = strand state × framing step).
The count of named choices does not change; the reading replaces "slot level = strand label" (I1), which
failed for the Verma module.

## Follow-up 5: strong form of the polarisation result, and the mixed-cable factorisation (owner "work closable", 2026-12-13 21:19Z)

**Polarisation, strong form.** `PolarisationFromVermaWeights.lean` (commutative group, pre-transcription
stage T0) adds an orientation `o : Fin 2` and proves: `fits_iff` (in orientation `o` the only fitting
polarisation is the constant `Fin.rev o`), `fits_unique_orientation` (a polarisation fits at most one
orientation), `fits_mirror` (the tower at `q⁻¹` in orientation `o` is the tower at `q` in orientation
`Fin.rev o` with every state swapped). So the polarisation is a mirror-equivariant bijective function
of the orientation bit: one bit, tied by a theorem. Still under the reading "slot level = strand state ×
framing step".

**Mixed-cable factorisation.** Preregistered as Q5 (`/mnt/project-files/n18-n20-extensivity/
preregistration.md`) before the Lean. Setting: two pieces glued along a cable that splits into simple
channels `i` with weights `w_i`, each piece acting in channel `i` by the scalar `a_i` (resp. `b_i`), so
the glued trace is `Σ w_i a_i b_i`. `MixedCableCovariance.lean` (sorry-free, standard axioms):

| Theorem | Statement |
|---|---|
| `two_mul_defect_eq` | `2·[(Σw)(Σwab) − (Σwa)(Σwb)] = Σ_{i,j} w_i w_j (a_i − a_j)(b_i − b_j)` over any commutative ring (Lagrange's identity) |
| `defect_eq_zero_iff` | the gluing is multiplicative iff that weighted covariance vanishes |
| `glued_mul_of_const` | a piece constant across the channels glues multiplicatively; the simple cable is the one-channel case |
| `two_channel_counterexample` | two equal-weight channels with `a = b = (1, 0)`: not multiplicative (the Lean counterexample the 2026-12-12 audit listed as not shown) |
| `glued_ge_of_similarly_ordered` | nonnegative weights and similarly ordered profiles: glued trace ≥ product (Chebyshev's sum inequality), so the log cost is superadditive across such a cable |

Literature: Chebyshev's sum inequality (Hardy–Littlewood–Pólya, *Inequalities*, §2.17).

Verdict, scope (a) for the general clause. Mixed-cable additivity is exactly the vanishing of the
channel covariance of the two pieces. It holds automatically only when one piece is channel-constant
(which includes the simple cable already proved). Otherwise it fails, and for similarly ordered pieces
it fails in a fixed direction: gluing binds (glued trace above the product). So the mixed-shape clause of
N18 is not derivable from the trace. With PR #13647 (a gluing-multiplicative cost is a function of
`det`), the clause now reads: *the form of a multiplicative cost is a theorem; whether the trace is
multiplicative across a mixed cable is the covariance condition above, a choice when it is nonzero.*
Count unchanged. Scope limit: the channel-scalar case. A piece acting by a matrix on a channel
multiplicity space is not covered.

## Follow-up 6: the categorical lift (owner "try to work on braided monoidal for many... it is clearer/cleaner", then "go", 2026-12-13)

**Cable gluing from the categorical trace.** `MixedCableTrace.lean`, in any preadditive pivotal monoidal
category with finite biproducts, using only the right trace `MathlibExt.qTrRight`:
`qTrRight_biproduct_map` (the trace is additive over a direct-sum cable), `biproduct_map_comp` (gluing is
channel-wise composition), `qTrRight_glued_scalars` (pieces acting on channel `i` by closed diagrams `aᵢ`,
`bᵢ` give glued trace `Σ dᵢ aᵢ bᵢ` with `dᵢ = tr(𝟙_{Fᵢ})`), `cable_two_mul_defect` (twice the gluing
defect is the channel covariance with the channel dimensions as weights). So the formula assumed in
follow-up 5 is now derived. No braiding is used.

**Twists form a torsor.** `TwistTorsor.lean`, in any braided monoidal category with two balancing twists
`θ`, `θ'` (`MathlibExt.BalancedCategory`): the ratio `ψ_X = θ'_X θ_X⁻¹` is natural with `ψ_𝟙 = 𝟙`
(`ratio_naturality`, `ratio_unit`), monoidal, `ψ_{X⊗Y} = ψ_X ⊗ ψ_Y` (`ratio_tensor`), and, when both are
ribbon, duality-compatible, `ψ_{Xᘁ} = (ψ_X)ᘁ` (`ratio_dual`). Literature: Snyder–Tingley 2009 (Thm 5.11)
classify the ribbon elements of `U_q(g)` as `s(φ)X⁻²` with `φ` a character of `P/Q` of order at most 2:
two for `sl₂`, one for `sl₃` (cited, not re-proved). **Not shown:** that the slot-level orientation bit of
follow-ups 4–5 is this ribbon bit. The ribbon bit acts by a sign on odd weights; the orientation bit is the
mirror `q ↦ q⁻¹`. These are different operations, and identifying them would need an argument not given here.

**Resolved the same day (owner "go", 22:07Z): they are different bits.** `TwistTorsor.inv_twist_tensor_rev`:
the inverse twist `θ⁻¹` (what the mirror produces) is a balancing twist for the *reversed* braiding
`β_{Y,X}⁻¹`. `doubleBraiding_sq_of_inv_balanced`: if `θ⁻¹` were balancing for the *same* braiding, every
double braiding would square to the identity. For `U_q(sl₂)` at `q` not a root of unity the double braiding on `V ⊗ V` has eigenvalues `q` and `q⁻³` (`θ_{V_λ}/θ_V²`), so its square has `q²`, `q⁻⁶`, not `1`, so the mirror is not a ratio
of twists. Verdict: the orientation bit chooses the braiding (`β` or its reverse); the ribbon bit
(Snyder–Tingley's `ℤ/2`) chooses the twist for a fixed braiding. They are independent, giving four
combinations, and the polarisation of follow-ups 4–5 is tied to the orientation (braiding) bit, not to the
ribbon bit. The count of named choices does not change.

All three files: lean-direct exit 0 with `-DautoImplicit=false`; axioms `propext, Classical.choice,
Quot.sound`; strangler ratchet diff clean.

## Not shown

The `t`-adic Gentile statement in Lean; a derivation of I1 on any module; a proof that the cost is a
function of the slot partition function.

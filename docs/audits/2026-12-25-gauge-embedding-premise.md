# The gauge-embedding premise of ρ = 1: two models, one named input (bean qou-huev, 2026-12-25)

- **Bean:** `qou-huev`. Follows [`2026-12-25-chiral-probe-split.md`](2026-12-25-chiral-probe-split.md)
  (copied onto this branch from `claude/chiral-probe-split-2026-12-25`, head `224d92086999`, with its Lean file
  `ChiralProbeSplitReduction.lean`, which this branch imports and builds on) and
  [`2026-12-25-huev-rho-custodial.md`](2026-12-25-huev-rho-custodial.md).
- **Branch:** `claude/gauge-embedding-premise-2026-12-25`. Lean and audit only; no content-block change, no PR
  (owner card: "Open PR, Lean and audit only"; the PR is the coordinator's step).
- **Named choice (added later on this branch):** owner card tap 2026-12-25 21:45:33Z, option "PR plus a named-choice row".
  The embedding `HiggsRealifiedDoubletEmbedding` is registered as N71 in `intro-named-choices.md` (Electroweak group,
  rests on N12), and `def:higgs-bidoublet-vacuum` gains one paragraph pointing at it. That is restatement (ii) of
  "Precise extra content" below; the Lean and the verdicts of this audit are unchanged.
- **Lean:** [`QOU/StandardModel/HiggsGaugeEmbeddingPremise.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/HiggsGaugeEmbeddingPremise.lean)
  and [`QOU/StandardModel/ChiralProbeSplitReduction.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/ChiralProbeSplitReduction.lean)
  (both imported in `lean/QOU.lean`). Each checked with `lean -DautoImplicit=false -s 65536` (toolchain v4.24.0,
  scratch oleans for the three `Higgs*`/`ChiralProbeSplit*` imports, deleted afterwards): exit 0, no warnings.
  `#print axioms` on the headline theorems: `propext`, `Quot.sound`, and `Classical.choice` (from `simp` on
  quaternions); `natural_equivariant_zero` uses only `propext`, `Quot.sound`. No `sorry`, no new axiom, no matrix
  type, no bundled linear map (plain maps with additivity and homogeneity fields), no field, no fraction, no ℝ/ℚ.
  Every statement holds over an arbitrary `[CommRing R]`, except the witnesses, which are over `ℤ`. No measured
  value, no fit, no probe run. Quaternion products keep their order throughout; nothing is commuted.

## Task 1: the independence result with both models as terms of one interface

`HiggsGaugeAction R` is a structure: the action of the `su(2)_L` letters `ℓ` (imaginary quaternions `g W·σ`) by
`TL ℓ`, and of the hypercharge field `b = g' B` by `TY b`, on the **same** `X_H = ℍ[R]` (real form of `End V` at the
classical shadow). Its fields are the axioms the core states for any gauge action:

| Field | Content |
|---|---|
| `TL_add`, `TL_smul`, `TY_add`, `TY_smul` | additive, `R`-homogeneous (plain maps) |
| `TL_letter_add`, `TY_field_add` | additive in the letter / field |
| `TL_bracket` | `su(2)_L` bracket: `[TL ℓ, TL m] = TL (ℓm − mℓ)` |
| `TY_comm` | hypercharge commutes with `su(2)_L` |
| `TL_skew`, `TY_skew` | invariance of the pivotal `ε_L ⊗ ε_R` (determinant) pairing |
| `TL_custodial` | custodial covariance `u (TL ℓ Φ) u⋆ = TL (uℓu⋆) (uΦu⋆)` |

These are **shared definitions**, the same for every action: the vacuum `vacuum φ = φ·1` (η), the copoint
`copoint = 2 re` (ε, the trace pairing) with closure `copoint_vacuum : ε(η) = 2 = [2]_1`, the `ε_L ⊗ ε_R`
closure `epsLR_vacuum : 2 normSq (φ·1) = 2φ²`, and `vacuum_custodial_invariant` (η is `SU(2)_V`-fixed). The
closures of the `ε_L`, `ε_R` loops on `V` alone are data of `V`. They do not depend on the action on `X_H`, so
both models share them by construction.

Two terms:

| | `naturalAction` (tensor action on `A ⊗ A*`) | `realifiedAction` (realified doublet) |
|---|---|---|
| `TL ℓ Φ` | `ℓΦ − Φℓ` (`naturalAction_TL_is_tensor`) | `ℓΦ` |
| `TY b Φ` | `0` (`y − y`, cf. `natural_hypercharge_zero`) | `Φ · (b k)` |
| word on η | `0` (`naturalAction_vacuum_word`) | `covWord` (`realified_word_eq_covWord`) |
| masses | all zero (`naturalAction_massless`); ε is a morphism (`naturalAction_copoint_invariant`) | `φ²(g²W₁² + g²W₂² + (gW₃ − g'B)²)` (`realified_kinetic_word`); vertex words and `ρ = 1` (`realified_rho_eq_one`) |
| `GaugeEmbedding` | fails (`natural_not_gaugeEmbedding`, over ℤ: `[i,k] = −2j ≠ 0`) | holds (`realified_gaugeEmbedding`) |

`GaugeEmbedding A` is the premise written as symmetry conditions, the same as `RealifiedDoubletGauge`, uniformly in
the letter: `TL ℓ` is `J`-linear (`J = R_k`) and commutes with the `ε`-conjugation `H ↦ H̃ = R_j`; `TY b` commutes
with left multiplications and with `J`. `GaugeEmbedding.toRealifiedDoubletGauge` and
`GaugeEmbedding.toChiralProbeSplit` (with `2` cancellable) connect it to the two earlier premises.

**`gauge_embedding_independent`** (over ℤ): both models are terms of `HiggsGaugeAction ℤ`, so both satisfy every
interface axiom. `GaugeEmbedding` holds for the realified model and fails for the natural one. The natural model is
massless for all letters, and the realified mass form at `W₁ = B = g = g' = φ = 1` is `2`. So the premise is
independent of the interface axioms, and the vacuity check passes over ℤ.

## Task 2: does a named row already give the premise?

### Verdict

**No named row implies it.** The premise reduces to **one** named input,
`HiggsRealifiedDoubletEmbedding A` (Conditional class, no instance). It says that `X_H`, with the gauge action `A`,
is the realification of N12's doublet `H`. Concretely, there is an additive, `R`-homogeneous, norm-preserving map
`ι : H → X_H` with these two properties:

- `ι` intertwines the doublet action on `H` (`n12Doublet`) with `A`;
- `ι` sends N12's adopted vacuum vector `v₀ = 1 ∈ H` to the bidoublet vacuum `η = 1`.

From this input alone, for **every** action `A` in the interface, the kinetic word on the vacuum is the electroweak
mass form (`embedding_kinetic_word`), and the vertex words satisfy `ρ = 1` (`embedding_rho_eq_one`). The input is
consistent: `realifiedEmbeddingWitness` (ι = id) is a `def`, not an instance. It also has real content:
`natural_no_embedding` shows it fails for the natural model over any nontrivial ring, and `embedding_nonvacuous`
checks all of this over ℤ.

### The question about N12 and `A^{(H)*}`

The question was whether N12 already rules out the natural action, since `A^{(H)*}` carries hypercharge `−y_H`, so
that the right factor is `H̃` and not a dual with the opposite gauge action. It does not. The reasoning runs the
other way.

1. N12 is about `H = A^{(H)}`: `H ∈ V ⊂ 5` with `y_H = 3y_Q ≠ 0`, together with "once a non-zero doublet vacuum in
   `V` is adopted" (a vacuum **vector** `v₀ ∈ V`, whose stabiliser is the photon). Both models share `H`.
   `n12_doublet_clifford` (the doublet relation `ℓ² = −|ℓ|²`) and `n12_photon_stabilizer` (`T₃ + Y/2` fixes `v₀`)
   are statements about `H` alone. Neither mentions the action on `X_H`.
2. Take N12's charges on `A^{(H)}`. Then `A^{(H)*}` carries the contragredient `su(2)` action and hypercharge `−y_H`,
   and the tensor action on `A ⊗ A*` is exactly `naturalAction`: the word is `ℓΦ − Φℓ`, and hypercharge acts by
   `y − y = 0`. So N12 together with the monoidal structure *produces* the natural model. The `−y_H` on the dual is
   precisely why hypercharge drops out.
3. `H̃ = εH*` also carries `−y_H`. As a gauge module `H̃ ≅ A*`, since `Λ²V ≅ 𝟙` identifies `V*` with `V`. So "the
   right factor is `H̃`" does not separate the models, as long as the right factor is a *module* tensored on.
   The realified model uses `H̃` differently. In `Φ = (H̃, H)` the right index is a **label** carrying `∓y_H`:
   after complexification `X_H ≅ H ⊕ H̃ = V ⊗ (𝟙_{+y} ⊕ 𝟙_{−y})`, while the natural model gives
   `A ⊗ A* = V ⊗ V* ⊗ 𝟙_0 = 𝟙 ⊕ 𝟑`. These are different representations: `natural_not_doublet` shows that the
   Clifford relation fails on the natural `X_H`.
4. **Schur obstruction** (`natural_equivariant_zero`, ring form, no division). Let `ι : H → X_H` be additive and
   intertwine the doublet action of `i, j, k` with the natural action. Then `ι = 0`: the letter `i` kills `re` and
   `imI`, `j` kills `imJ`, and `k` kills `imK`. So under the natural action N12's vacuum vector `v₀` maps to `0`,
   never to `η`. N12 adopts a vacuum in `V`, and `def:higgs-bidoublet-vacuum` adopts `η` in `X_H`. Saying these are
   the same vacuum is the extra content.

### The other candidates

| Candidate | Why it does not give the premise |
|---|---|
| Hypercharge Witt class (`hypercharge-glue-witt-class`, `HyperchargeWittClass.lean`) | It constrains the charges of `A` (the `ℤ/6` glue, `Y_Q ≡ ±1/6`) and is blind to the sign of `Y`. Both models have the same `A`. The glue holds for `X_H` in both: the natural `X_H` is centre-neutral, and the realified `H ⊕ H̃` carries the charges of `H` and its conjugate. |
| N37 sign bits (chirality bit = hypercharge sign bit up to inner Weyl) | A global charge-conjugation convention. The `V_L ↔ V_R` swap exchanges the left and right letters and preserves the kinetic word (`star_covWordGen`, `star_covWordGen_normSq` in `ChiralProbeSplitReduction`). It labels the factors and does not decide whether gauge letters act on one factor. |
| N12 | See above: it fixes `H` and adopts `v₀ ∈ V`, but not the identification of `X_H` with the realification of `H`. |
| Matter convention `1 ⊕ 10 ⊕ 5̄` (N37) | Concerns fermions in `Λ^even 5`. The Higgs object is not in it. |
| `Λ•K⁵` labels | Place `H` in `V ⊂ 5` (the N12 content). They do not act on `X_H`. |
| `cartanHypercharge` (`ElectroweakVevCustodialClosure`) | Already the realified reading (`Y = T₃ᴿ` on `V_R = (H̃, H)`). It enters only inside the Conditional `VevLoopOverCustodialRDoublet` (no instance). It is the same input, not a derivation of it. |

### Precise extra content

`HiggsRealifiedDoubletEmbedding` = the Higgs object `X_H` of `def:higgs-bidoublet-vacuum` is `Res A^{(H)}`
(restriction of scalars of N12's doublet to the real form), as a gauge module. The bidoublet vacuum `η` is the
image of N12's adopted vacuum vector. With that reading, η is a morphism only for the custodial diagonal
(`vacuum_custodial_invariant`), and not for `SU(2)_L × U(1)_Y`, as spontaneous breaking requires. That conflicts
with fact 1 of `def:higgs-bidoublet-vacuum` *if* that fact is read as "η is a gauge morphism". Two restatements
are available for an owner card: (i) fact 1 holds for the custodial `SU(2)_V`; or (ii) the embedding is recorded as
a named choice. This branch changes no content.

## Literature checked

- Library scan: `library-question-scan.ts "Higgs bidoublet realification doublet gauge action left right
  multiplication quaternion hypercharge custodial"`. Top hits: Furey–Hughes 2022, CCM 2007 (arXiv hep-th/0610241),
  Logan 2014, Plantey–Solberg 2024, Furey 2025, Chamseddine–Connes "Why the Standard Model" (arXiv 0706.3688).
- **Chamseddine, Connes & Marcolli (2007)**, Adv. Theor. Math. Phys. 11, 991–1089 (`library/arxiv-hep-th-0610241v1/`,
  sec. 3.5 reread). Prop. 3.5 gives the Higgs as the quaternion `H = φ₁ + φ₂ j` from the inner fluctuations
  `a[D_F, a′]`, with `H̃ = jH`. In their proof `a` and `a′` come from *different* summands of `A_F = ℂ ⊕ ℍ ⊕ M₃(ℂ)`
  (`λ ∈ ℂ` against the quaternion part). The Higgs is therefore a ℂ–ℍ bimodule element: `SU(2)` acts through `ℍ`
  on one side and `U(1)` through `ℂ` on the other. This is prior art for the realified embedding, and there it is
  an input, through the choice of algebra and its representation. It is not derived from a tensor action of one
  group on `A ⊗ A*`. (Held reference marked HUMAN-REVIEW unreviewed.)
- **Chamseddine & Connes (2007)**, "Why the Standard Model", arXiv 0706.3688. Only the front matter is held as
  text. The algebra `ℍ ⊕ ℂ` is the same choice. Not reread beyond the front matter.
- **Furey & Hughes (2022)**, Phys. Lett. B 831, 137186. Complex structure as a left/right multiplication operator
  on a division algebra. Same mechanism as `J = R_k` (read in the parent audit, §2.2).
- Logan (2014), Plantey–Solberg (2024), Sikivie–Susskind–Voloshin–Zakharov (1980): the custodial bidoublet
  `Φ = (H̃, H)` with `SU(2)_L × SU(2)_R` acting by `L Φ R†`. There `V_L` and `V_R` carry *independent* groups,
  which is the realified model. Reference records only; not reread this session.
- Schur's lemma, and `Hom(𝟙, A ⊗ A*) ≅ End A`: Etingof–Gelaki–Nikshych–Ostrik (2015), as already cited by
  `def:higgs-bidoublet-vacuum`.
- Nothing in the held library derives the realified embedding from a braided-category vacuum morphism. Within the
  library searched, the tension in "Precise extra content" was not found addressed.

## Checks

See the branch commit message and the report: `scripts/kg-update-check.sh --check` and
`scripts/strangler-ratchet-diff.py --base origin/main` were run on this branch.

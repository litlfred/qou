# N18 mixed-cable defect: bridge to SpinHalfHook, frame coaction, hook-block wording

Date: 2026-12-19. Bean `qou-n18r`. Follow-up to
[`2026-12-17-n18-mixed-cable-recoupling-defect.md`](2026-12-17-n18-mixed-cable-recoupling-defect.md).
N18 stays counted. No axiom, compute, table row or count changes.

## 1. Bridge lemmas (Lean, section `Bridge` of `QOU/StandardModel/N18MixedCableRecouplingDefect.lean`)

| Lemma | Statement |
|---|---|
| `isTLPair_recoupling_weights` | for any `IsTLPair δ e₁ e₂`, `e₁ (δ − e₂) e₁ = (δ² − 1) e₁` (from `IsTLPair.mul_compl_mul`) |
| `recoupling_eq_hookF_gauge` | the cleared `F = [[−1, [3]], [1, 1]]` is `diag(−1,1) · hookF · diag(1,−1)`; squared weights unchanged |
| `trace_piece_mul_eq_gluedTrace` | `Tr(A B)` of the two cleared pieces, as endomorphisms of the hook module `R × R`, is `gluedTrace (δ² − 1)` |
| `mixed_cable_defect_trace` | `Tr 1 · Tr(A B) − Tr A · Tr B = −(δ² − 2)(a₀ − a₁)(b₀ − b₁)` with genuine traces |
| `defect_coefficient_qInt_four` | `δ (δ² − 2) = [4]`: the defect coefficient is `[4]/[2]` |
| `hook_commutant_scalar` | an endomorphism of the hook module commuting with both generators is a scalar (no hypothesis on `δ`) |
| `commuting_piece_no_defect` | such a piece has `Tr 1 · Tr(z Y) = Tr z · Tr Y` for every `Y` |

Verified with `scripts/lean-verify-cone.sh` (lean-direct, `autoImplicit false`): exit 0, no `sorry`,
`#print axioms` shows only `propext`, `Classical.choice`, `Quot.sound`. Ring-first (generic
`CommRing R`), no `ℝ`.

## 2. Is the reaction coefficient β the frame coaction? No.

The convolution action `act_X` of the frame coaction is natural in `X`
(`prop:transcription-naturality-tannakian-comparison`, statement 2). So its transcription commutes
with the image of every morphism, in particular both Temperley–Lieb generators on three strands. By
`hook_commutant_scalar` it is a scalar on the hook, and by `commuting_piece_no_defect` it passes
through the `(2,1)` cable with zero defect. The reaction coefficient β of `reaction_defect` is the
coefficient of one crossing in a two-strand piece `α + βσ`; it commutes with one generator, not both.
So β is not the frame coaction, and a piece with nonzero defect is never a frame-coaction piece.

Scope: the step "natural ⇒ commutes with `hookE₁`, `hookE₂`" is prose, not Lean.

## 3. "sl₂ cables carry only one-row pieces" versus the hook block

`KaroubiTLDecomp` proves that every simple object of the Karoubi envelope of Temperley–Lieb is a
Jones–Wenzl projector (a one-row colour) with `End = R`. A cable carrying a projector is therefore
scalar. An uncoloured three-strand cable is `S 3 ⊕ S 1 ⊕ S 1`; the hook `(2,1)` block is the `2 × 2`
matrix algebra of the repeated `S 1`. The two statements concern different cables and do not
conflict. The parenthesis in `CableOctetCut.lean` that read "sl₂ cables only carry one-row pieces"
is reworded to say this.

## Still open on `qou-n18r`

- Census gaps: eightfold octet baryon masses, lepton generation rows, T1/T2 coupler brief.
- `translations/introduction.pot/.po` not refreshed for the N18 row.

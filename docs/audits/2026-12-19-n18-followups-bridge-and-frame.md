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

## 4. Census of the three untraced sites (read-only, 2026-12-19)

The 2026-12-17 census left three sites untraced. None cuts a trace through a `(2,1)` cable with a
non-scalar piece.

| Site | What it uses | Verdict |
|---|---|---|
| Eightfold octet baryon masses (`eightfold-way/baryon-octet-decomposition.md`, Gell-Mann–Okubo, decuplet spacing) | functions of the weight `(2I₃, Y)` | no cable cut; no N18 mixed-cable use |
| Hyperfine (`eightfold-way/cottingham-charge-sq-and-jucys-murphy-hyperfine.md`) | the central sums `J₂ + J₃`, `J₂J₃` | act on the hook as `(q² + q⁻²) I₂` and `I₂`: scalar, so zero defect (`central_piece_balanced`, `hook_commutant_scalar`) |
| Lepton generation rows (`three-generations-even-ladder.md`, `T(2,2g)`) | two-strand words | no three-strand hook |
| T1/T2 (`2026-12-01-mtower-f17w-tractability.md`, κ_k) | colour-`k` slots through the projector `P_k` | one-row projector cable, scalar |

This is "not found with these reads", not a proof of absence. The mixed-cable clause of N18 still
has no consumer.

## 5. Translation files

`translations/introduction.pot` still carries the 2026-12-17 N18 row (the mixed-cable sentence),
not the current 2026-12-19 one-slot-premise wording. That is not specific to N18: by an exact
cell-versus-`msgid` comparison, 85 of the 253 table cells of `intro-named-choices.md` have no
matching `msgid`, from several sibling edits on 2026-12-18/19. The refresh is a chapter-wide
extraction and retranslation into five languages, so it is left to one translation pass rather than
patched row by row here.

## Still open on `qou-n18r`

- Chapter-wide `introduction.pot/.po` refresh (section 5).

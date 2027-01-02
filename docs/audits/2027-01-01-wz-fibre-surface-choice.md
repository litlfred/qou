# The W and Z fibre-surface choice (selected choice #35): independent of S0–S2

**Date:** 2027-01-01. **Block:** `def:wz-carrier-fibre-surface-mass` (renamed from
`conj:wz-carrier-fibre-surface-mass`). **Bean:** qou-3run (the bean of the earlier rounds).
**Lean:** `QOU/StandardModel/WZFibreSurfaceChoiceIndependence.lean`.
Research only: no page, row or label is changed here.

## Verdict

**Independent.** The axioms S0–S2 of `def:standard-model` (Lean `QOU.StandardModel.Axioms`) and the
other counted choices do not fix the choice. The part that is left free, with everything else held
fixed, is the framing shift `f` of rule 2 (how many extra full twists the carrier word is read
with). The shown reading is `f = 1`; the leptons' bit is `f = 0`. Two models with the same axioms
proof, the same weight, the same scale and the same `q`, one at `f = 1` and one at `f = 0`, give
different `M_Z/M_W` whenever `c·D·h ≠ 0`. This is proved in Lean. Nothing was decided by comparison
with measured masses.

## 1. What is still Selected about this row

The block is a definition (owner card 2027-01-01 19:55:52Z, "Yes, all twelve"): a choice of the
model with three rules.

1. `CarrierMassOnFibreSurface`: weight `D^{-χ(F_k)} = D^{2k-2}`, `D = [2]_q/2`.
2. `StepFromHeckeTrace`: trace factor `2P_k(h)`, the W/Z-only orientation bit `CarrierMirrorWord`,
   equal to `τ₀(g^{2k}·g²)`: one extra full twist (owner tap "Name premise, show both", 2026-12-26).
3. `MassLinear`: `m_k = c · 2P_k(h) · D^{2k-2}`, one scale.

Earlier rounds (Dec 18–26) reduced the exponent `e = 2` to TQFT sewing plus two stated
normalisations, and proved that the ribbon balancing axiom holds for every framing shift
(`twist_channels_pow`, PR 20137). The assignment `W ↔ k = 2`, `Z ↔ k = 3` sits in
`ident:electroweak-higgs-torus-link-triplet`, a separate block.

Versions listed today:

| Reading | Trace factor | `M_Z/M_W` | Where it is listed |
|---|---|---|---|
| `f = 1` (rule 2, shown) | `2P_k` | `(P₃/P₂)D²` | page and ACCURACY row, ŝ²(M_Z) `0.231250` |
| `f = 0` (leptons' bit) | `2P_{k-1}` | `(P₂/P₁)D²` | page only, ŝ² `0.17928` |
| spin-one channel | `q^{2k}` | `q²D²` | page only, no number |

**Discrepancy found.** The owner's tap of 2026-12-26 16:37:47Z ("Name premise, show both") asked
for "a footnote shows the shared-bit reading 0.17928 beside 0.2312497". The page does this. Footnote
[14] of `ACCURACY.md` on main (`0e8dc5c9de`) does not mention `0.17928`; no generator script on main
contains it.

ACCURACY rows citing the block (main `0e8dc5c9de`):

- line 811, the row itself: `| Electroweak mixing $\sin^2\theta_W(M_Z)_{\overline{\mathrm{MS}}}$
  (on-shell $M_W/M_Z$ + full-SM $\hat\kappa$) | `0.231250` | not computed | `0.23129 ± 0.00004` |
  `1.729 × 10⁻² %` | `-1.7417 × 10⁻² %` | **`-1.01σ`** | **[Selected](…)** [14] |`
- footnote [14] (line 856), which names the three rules and `QOU.StandardModel.CarrierFibreSurfaceMassRatio`.
- line 455 and footnote [20]: the precision `M_W` row (External formula) uses the two-stage `M_Z`
  resting on the choice.
- `F22` (line 407), and the witness table lines 1479 and 1582.

In `computations/scorecard_epistemic_status.py` the row `sin2_thetaw_msbar_kappa_hat` rests on
`def:wz-carrier-fibre-surface-mass` and `ident:electroweak-higgs-torus-link-triplet`.

## 2. Test against S0–S2

S0 gives three strands, a common `q` for the crossings of `V` and `W`, with `[2]_q` (and for `W`
also `[3]_q`) units, carriers, exterior powers and duals. S1 gives one generation (the Furey grid and
charges `3x + 2y = 0`), S2 gives three. The Lean structure `Axioms a b L L' V V' W W' x y nGen
generations` takes no mass, trace factor or weight argument. The audit
`docs/audits/2027-01-01-sm-annex-and-eightfold-conjectures.md` §7 already listed this block under
"Nothing beyond the strands themselves". What was missing was a proof that the free part cannot be
fixed once the axioms and the other two rules are held fixed. It is now proved.

What S0 does give: the `q` of the weak strand, and that `[2]_q = q + q⁻¹` is a unit, so `D ≠ 0`.
It does not give `q² ≠ 1`. That holds in the model of `axioms_hold` (`q = s⁶`, `s` not a root of
unity). Where `h = q − q⁻¹ = 0` all readings coincide.

## 3. The family and the proof

Put `t^f_k = 2P_{k+f−1}(h)` (`framedTrace`), `w_k = D^{2k−2}`, `m^f_k = c · t^f_k · w_k`.

- Every `f` meets rules 1 and 3 with the same `w` and `c` (`framed_fibre_surface`,
  `framed_mass_linear`). Balancing holds for every `f` (PR 20137).
- `f = 1` meets all three rules (`framed_one_is_choice`). `f = 0` is the leptons' bit
  (`framedTrace_zero`) and fails rule 2 when `h² ≠ 0` (`framed_zero_not_step`).
- Cassini's identity for the recursion `2P_{n+2} = (2 + h²)·2P_{n+1} − 2P_n`:
  `2P_{n+2}·2P_n − (2P_{n+1})² = h²` for all `n` (`plancherelTwoP_cassini`). The recursion has
  trace `2 + h²` and determinant 1, so the determinant of consecutive pairs does not change.
- So for neighbouring shifts the cross difference of the masses is exactly
  `m^{f+1}_3 m^f_2 − m^f_3 m^{f+1}_2 = c²D⁶h²` (`framed_cross`). Each shift has its own ratio
  `m^f_3 · 2P_{f+1} = m^f_2 · 2P_{f+2} · D²` (`framed_ratio`).
- In a domain, with `q·q⁻¹ = 1`, `[2]_q` a unit (S0), `q² ≠ 1` and `c ≠ 0`, neighbouring shifts give
  different `M_Z/M_W` (`readings_differ_of_S0_data`).
- `wz_choice_independent`: for every proposition `P` with a proof there are two readouts with the
  same `w`, scale and `q`. One meets `WZCarrierFibreSurfaceMass`; the other meets rules 1 and 3 but
  not rule 2. Their ratios differ. To reach S0–S2, take `P := Axioms …` and its proof from
  `axioms_hold`. This one-line instantiation is not in the file: `StandardModelComplete` imports
  `MathlibContrib` (v4.35 fork), which this environment did not have (see §6).

**A natural rule not in the axioms.** `f = 0` is the trace factor read on the same closed word whose
fibre surface gives the weight, with the standard symmetrising form `τ₀` of the Hecke algebra
(`τ₀(T_w) = δ_{w,1}`). `f = 1` reads the trace of `σ^{2k+2}` (the closure `T(2,2k+2)`) against the
fibre surface of `T(2,2k)`: `τ₀(g^{2k}·g²) = τ₀(g^{2k+2})`. A rule "both factors are read on one
word with `τ₀`" would fix `f = 0`. No axiom or counted choice states that rule. The owner named `f = 1`
on 2026-12-26 knowing this. Adopting the rule would move ŝ² from `0.231250` to `0.17928` and move
the two-stage `M_Z` and everything that reads it. Rules 1 and 3 stay choices either way, so the row
stays Selected in every option.

**Rule 3** (mass linear, not mass squared) is equally outside the axioms: nothing in the signature
of `Axioms` carries a mass. It is not re-proved here. The exponent argument is on the page.

## 4. Rows that would change

- Option A below: footnote [14] only (add the `f = 0` member `0.17928`, the independence theorem
  `QOU.StandardModel.WZFibreSurfaceChoiceIndependence.wz_choice_independent`, and "the framing shift
  is free"). The value `0.231250` and the label Selected stay.
- Option B: line 811 value column `0.231250` becomes the listed pair `0.17928; 0.231250`
  (`selected = none`, like the k_H row). The label stays Selected; the σ column becomes `—`.
- Option C: line 811 becomes `0.17928`; the two-stage `M_Z`, footnote [20], row 455, `F22` and every
  probe that reads the paper's `M_Z` move. Those numbers have not been computed here.

## 5. Card options (recommended first)

1. **Name f free, show both (recommended).** Keep `f = 1` as the named premise shown in the value
   column. Footnote [14] lists `f = 0` (`0.17928`), as the 2026-12-26 tap already asked, and cites the
   Lean independence. One small math PR (Lean file, page note, footnote). No number changes.
2. **Show the family.** As with k_H today: the row shows both members, `selected = none`, no single
   value scored. The label stays Selected.
3. **Adopt the one-word rule (`f = 0`).** The trace factor is read on the same word as the weight.
   This is a canonical object, but it is a new rule the axioms do not give. The numbers move far
   (ŝ² `0.17928`); this option must not be taken or refused by distance to data.

## 6. Compile status

Main pins Lean v4.35. Only v4.24 was available, so the file was compiled with the Mathlib in
`/home/claude/qou/.lake/packages`, after compiling its two imports
(`BosonLadderWeinbergBarGradingAndPlancherelN12`, `CarrierFibreSurfaceMassRatio`) the same way. Result:
no errors, no warnings. `#print axioms wz_choice_independent` shows only `propext`,
`Classical.choice`, `Quot.sound`. There is no `sorry`, no `classical` tactic, no Matrix or LinearMap,
no division and no new axiom.

## Literature checked

- Witten, *Quantum field theory and the Jones polynomial*, CMP 121 (1989), held as
  `library/witten1989-cmp-jones`: a framing must be specified, and a framing shift changes the
  invariant by a twist factor. This fits the finding that nothing fixes `f` without an extra rule.
- Reshetikhin–Turaev (held, `library/reshetikhin-turaev`) and Turaev 1994 (cited on the page): the
  balancing axiom, already used in PR 20137.
- Cassini's identity for second-order recursions with determinant 1: standard (Mason–Handscomb,
  *Chebyshev Polynomials*, 2003, ch. 1). Cited, not claimed as new.
- The library grep for "framing dependence / framing correction / framing anomaly" also hit
  `arxiv-1504.05069v3` and the Lee–van der Veen coloured-Jones notes. Neither reads masses from
  Seifert surfaces. No source on point for W/Z masses from fibre surfaces was found.
  `library-question-scan.ts` is not in this checkout, so it was not run.

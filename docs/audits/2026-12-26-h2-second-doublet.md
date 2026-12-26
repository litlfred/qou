# H₂: where the heavy second doublet sits, given one doublet in the carrier budget (2026-12-26)

Branch `claude/h2-second-doublet-research-2026-12-26`. Research only: no content block, named-choice
row, baseline or status changes. Follows the F18 audit
(`docs/audits/2026-12-26-f18-higgs-doublet-count.md`, branch `claude/f18-higgs-doublet-count-2026-12-26`),
which found that under N12's carrier reading (W = T(2,4), Z = T(2,6), H = T(2,8); two-component rule;
genus total 6; g ≤ 3) there is exactly one Higgs doublet, and flagged the corpus's heavy second
doublet H₂ as a tension. Owner card 2026-12-26 16:40:18Z: "Research first".

## Preregistration (committed before the findings below)

Written after a label-only grep that located the files mentioning `M_{H_2}` / "(2,1)-hook" (file
names and first lines only); no block body, Lean proof or probe was read in detail before this
section was committed.

| Q | Expected verdict | What would refute it |
|---|---|---|
| 1a. Definition | H₂ is introduced as the (2,1)-hook isotypic component of H₃(q) (the 2-dim mixed-symmetry irrep, Hecke idempotent e_(2,1)), on 3 strands, with **no closed-link carrier word** (no torus link, no genus). | A block assigning H₂ a braid word / closure / genus. |
| 1b. Mass | M_{H₂}^{(k_H)} = M_Z(q₀)(q₀² − 1)^{−k_H}; the step k_H = 2 (≈ 1.69 TeV) is **selected, not derived** (chosen from a range k_H ∈ {0,1,2,3,…} by its fit to running observables such as m̄_b or sin²θ_W, or by a phenomenological bound such as b → sγ). | A theorem singling out k_H = 2 from model structure alone, with no observable in the selection. |
| 2a. Two-component torus link inside the budget | **No**: the budget is full (1+2+3 = 6), a fourth carrier needs genus ≥ 1. | — (proved in F18 audit, `no_fourth_carrier`). |
| 2b. Non-carrier state (Hecke isotypic doublet) | **Yes, consistent**: the hook (2,1) is a 2-dim irrep of H₃, not a closed link; the carrier budget counts closed-link carriers only, so it does not see H₂. It must then also not be counted in N12's "one doublet". | A corpus use requiring H₂ to be a carrier (a knot, genus, mass from a carrier trace). |
| 2c. Carrier above a threshold where g ≤ 3 lapses | **Not supported**: no block states a threshold-dependent window; the window is a statement about sub-saturating links, not an energy. Expected "no corpus basis; would be new math". | A block deriving a scale-dependent genus window. |
| 3. Conflicts on main | **Yes, at least one**: F18 row and/or the d ≤ 4 / beta-slope blocks use N_H = 2 below the threshold (the "N_H = 2 infrared (2,1)-hook Higgs doublets" running, the k_H = 0 "pure two-doublet endpoint") — i.e. counting H₂ as an electroweak doublet active at M_Z. The d>4 UV text (dimension-six matching) is expected **not** to conflict (H₂ integrated out). | No block uses N_H = 2 at or below the electroweak scale. |
| 4. Wording | (A) touches the H₂ definition/row-28 blocks, F18, F21 and the two-stage/three-stage running blocks (state "UV, non-carrier"); (C) additionally retires the beyond-SM running results and the Lean bridges that take M_{H₂} as input. | — |

Expected recommendation: (A), with the explicit statement "H₂ is a Hecke isotypic (2,1)-hook state, not
a closed-link carrier; it is not counted in N_H at d ≤ 4", and the k_H selection flagged as a choice.

---

## Findings (after the preregistration commit `13980a14e4d`)

### Verdict

**H₂ is not a carrier. On main it is the central (2,1)-hook idempotent of H₃(q), assigned to row 28 by a
table lookup. Its "doublet" label and its hypercharge are physical readings, not derived. Its mass
rung k_H = 2 (≈ 1.691 TeV) was picked against data.** Read as reading 2(b) (a non-carrier Hecke
isotypic state), H₂ is consistent with N12 and the F18 corollary. Readings 2(a) and 2(c) fail. One
block family on main does conflict with "one electroweak doublet": the two-stage Weinberg
conjecture and its comparison remark run N_H = 2 down to M_Z and call *both* doublets "the
two-channel (2,1)-hook doublet". Every preregistered verdict hit. The two unexpected findings are listed under Q3 (items 5 and 6).

| Q | Preregistered | Result |
|---|---|---|
| 1a definition | hook idempotent, 3 strands, no carrier word | **hit** |
| 1b mass | k_H = 2 selected, not derived | **hit** |
| 2a carrier inside budget | no | **hit** |
| 2b non-carrier Hecke state | yes, consistent | **hit**, with a caveat about multiplicity (below) |
| 2c carrier above a threshold | no corpus basis | **hit** |
| 3 conflicts | yes: IR N_H = 2 running; UV d>4 text fine | **hit**, plus two unexpected wording findings |
| 4 wording | lists for (A) and (C) | given below |

### Literature checked

- **2HDM.** Branco, Ferreira, Lavoura, Rebelo, Sher, Silva, *Phys. Rep.* 516 (2012) 1. N_H is free.
  A second doublet has its own mass parameter, and the decoupling limit (Gunion–Haber, *Phys. Rev. D*
  67 (2003) 075019) sends M₂ → ∞ with one light SM-like doublet. This is exactly the EFT reading the
  corpus uses above M_{H₂}: the one-loop slopes jump by (Δb₁, Δb₂) = (1/10, 1/6), i.e. (+3, +5) in
  30× units, for one (1,2)_{1/2} scalar. The inert-doublet model (Deshpande–Ma, *Phys. Rev. D* 18
  (1978) 2574) is the standard case of a second doublet that plays no part in electroweak breaking.
  That is the field-theory analogue of reading (A).
- **Schur–Weyl / Jimbo duality.** Jimbo, *Lett. Math. Phys.* 11 (1986) 247: V^{⊗n} is a
  (U_q(sl₂), H_n(q)) bimodule, V^{⊗n} ≅ ⊕_λ L(λ) ⊗ S^λ over two-row λ (rank-2 V, i.e. convention D,
  `2026-12-06-weak-doublet-rank-derivation.md`). For n = 3:
  V^{⊗3} ≅ L(3) ⊗ S^{(3)} ⊕ L(1) ⊗ S^{(2,1)}, with dimensions 8 = 4·1 + 2·2. **The (2,1)-hook block of
  V^{⊗3} is a weak doublet L(1) = V with multiplicity dim S^{(2,1)} = 2.** Irreps of H₃(q) for generic q: Dipper–James,
  *Proc. LMS* 52 (1986) 20; Mathas, *Iwahori–Hecke algebras and Schur algebras of the symmetric group*
  (AMS ULS 15, 1999). The hook idempotent is the central block idempotent of the 2-dim irrep.
- **Torus-link genus and carriers:** as in the F18 audit (Milnor 1968; Rolfsen 1976).
- **Library (`library/*/sections`).** No 2HDM review is held. Hits are incidental (a left–right symmetric models
  introduction, `library/9305356`; flipped-generation SM extension, `arxiv-1807.01453v2`). The Hecke/hook hits
  are general representation theory, and none of them ties a hook block to a Higgs doublet. `scripts/library-question-scan.py`
  named in `corpus-grep-checklist` is not in this checkout. The grep was done by hand instead.
- **Prior audits on main:** `2026-12-17-stage-t2-fit-audit.md` (k_H = 2 classed SELECTED-INGREDIENT:
  witness m_b pulls k_H = 0: −12.3σ, 1: −8.1σ, **2: −1.03σ**, 3: +5.3σ, 7: +25.6σ, 14: +25.5σ; the
  scorecard generator reads rung 2), `2026-12-12-sm36-completeness-argument.md` §9 ("selecting the discrete
  threshold index k_H because it reproduces the b-quark mass is selection against the target") and §10
  (no corpus map from a Warsaw operator class to a Hecke block).

### Q1. Where H₂ is defined, and from what

- **Content.** `prop:qou-full-tower-uv-and-curved-incompleteness-of-sm27`, item 1, Row 28
  `H[(2,1); 0]`. *Mathematical:* "H₃(q) (2,1)-hook idempotent kinetic and Sweedler threshold".
  *Physical:* "second scalar doublet (D_μH₂)†(D^μH₂) − M_{H₂}² H₂†H₂ at M_{H₂}". Row 29 `H[(2,1); mix]` is
  its "cross-doublet equipartition portal". The proved content of Row 28 is only the slope identity
  T(B(3, N_H)) − T(B(3, 1)) = −1320(N_H − 1). The same rows appear in `prose:sm-operator-comparison-tables`
  (row 28 status "Slope shift proved; threshold conditional"). That table's own preamble says that
  the assignment of each family to a braid relation is "a structural reading, not a proved
  correspondence".
- **Lean.** `QOU/StandardModel/Sm36HookIdempotent.lean`: `row28_hook : rowHook D
  .typeBSecondHiggsKineticAndMass = some (hook D) := rfl`. `hook D = P P' − P'·Sym − P·Alt` is the
  fraction-free central idempotent of the 2-dim block of H₃(q) (`hook_sq`, `hook_comm_a/b`). The file
  itself says that `K ≠ 0` is **not proved** (the witness is parked in fsh-guts `retired-lean/sm36-hook-two-dim`),
  and that rows 28 and 29 get the *same* K.
- **Strand count:** 3 (H₃). **Young diagram:** (2,1). **Carrier word:** none. K is a central element
  of the algebra, not a braid word. Its closure is a Markov-trace value, not a link, and no block
  gives H₂ a knot type or a Seifert genus.
- **"Doublet".** No block or Lean derives that the H₃ hook carries a (1,2)_{1/2}. The slope jump
  (+3, +5, 0) is the standard value for one Y = ½ SU(2) doublet scalar, and it is put in by hand. By Jimbo duality the
  hook block of V^{⊗3} is indeed a weak doublet, **but with multiplicity 2**. Read that way, "the
  hook doublet" is naturally *two* doublets. This matches the two-stage conjecture's "two-channel (2,1)-hook Higgs
  doublet (N_H = 2)", and it does not match row 28's "second doublet H₂" (one extra copy).
  Hypercharge is not addressed anywhere.
- **Mass.** M_{H₂}^{(k_H)} = M_Z(q₀)(q₀² − 1)^{−k_H}. The rung k_H is **selected, not derived**:
  - `conj:miyazawa-mec-twostage-mb-and-cat6-pion-scales-conjecture` item 2 allows 1 ≤ k_H ≤ 6 and says that the "Sweedler
    decoupling integer k_H … remain[s a] conditional hypothes[is]".
  - The comparison remarks scan k_H ∈ {0,…,7,14}. k_H = 2 is the one rung where m̄_b(m̄_b) is within ~1σ.
  - In Lean, k_H = 2 is a hypothesis (`hStep2 : MH2 * (sweedlerStep q)^2 = MZ` in
    `F18NonCircularFlatEftSelectionBridge`; `s0^2 * MH2 = MZ` in `N12WZCarrierMassAndF18CurvedQBridge`).
    The docstring of the latter's Theorem 8 gives the reason as "k_H = 2 clears Type-II b → sγ while k_H = 1 is
    excluded". That is a measured bound. The theorem itself proves only 4·M_{H₂}^{(1)} < M_{H₂}^{(2)}.
  - The Lean files disagree in the third digit: 1.691 TeV in the content and in N12WZ…, against 1.693 TeV in
    `ElectroweakVacuumStabilityAndH2PortalBridge` and `F18FcncMesonMixingAndLfvSuppressionBridge`.
  - So 1.691 TeV is a selection against the target under `calibration-and-fitting` ("choosing an object …
    a branch … because it reproduces the measured value"). It is not CAL-1/2/3.

### Q2. Can H₂ be a carrier reading consistent with N12?

- **(a) Two-component torus link inside the genus budget: no.** The budget is full: 1 + 2 + 3 = 6. A
  fourth carrier, or a second T(2,8), costs at least genus 1 (F18 audit `no_fourth_carrier`,
  `multiplicities_all_one`). A four-component T(4,4) carrying both doublets is excluded by the two-component
  rule (`two_component_forces_one`). In any case nothing on main gives H₂ a link.
- **(b) Non-carrier state: yes, consistent, and it matches main.** Main already *defines* H₂ as an
  H₃(q) block idempotent on 3 strands, with no closure. The N12 budget counts closed-link carriers
  (Seifert surfaces tiling Σ₄), so it does not see a central idempotent. Under the 2026-12-26 ruling
  (T(2,8) carries the doublet H; h is its A₊ part) the light doublet is the T(2,8) carrier, and H₂ is a
  different kind of object. No contradiction arises, provided that:
  1. H₂ is not counted in N_H at or below the electroweak scale (it is a decoupled UV state, as in a
     2HDM decoupling limit), and
  2. the corpus stops calling the hook "two-channel" for the *pair* (H, H₂). Under the ruling the
     light doublet is not a hook state.

  **Caveat.** By Jimbo duality the hook block carries V twice. "One heavy doublet from the hook" therefore needs a
  further statement: which copy, or a reason why the two copies count as one. The corpus has none.
  The hypercharge of H₂ is also unstated. Both are open; neither conflicts with N12.
- **(c) Carrier above a threshold where g ≤ 3 lapses: no corpus basis.** The window g ≤ 3 is
  topological (null-homologous components in Σ₄, N5/N12). No block makes it depend on energy, and a grep for
  scale-dependent, running or threshold genus windows found nothing. It would be new math, and it would
  also need H₂ to get a link, which it does not have.

### Q3. Uses on main that conflict with "one electroweak Higgs doublet"

1. **Conflict: `ident:two-stage-weinberg-chiral-threshold-rg`**
   (`appendix-standard-model/two-stage-weinberg-chiral-threshold-conjecture.md`, item 1): "infrared running from
   M_R(q) to M_Z(q) carries the two-channel (2,1)-hook Higgs doublet (N_H = 2)". Two doublets are active
   down to M_Z, and the light doublet is identified with a hook channel. This contradicts both the
   one-doublet electroweak sector and the 2026-12-26 ruling.
2. **Conflict: `rem:two-stage-weinberg-chiral-threshold-comparison`** item 1 ("promoting the
   infrared Higgs sector from N_H = 1 to the two-channel (2,1)-hook doublet N_H = 2"), and its headline bullet ("N_H = 2
   infrared (2,1)-hook Higgs doublets" between M_R and M_Z).
3. **Minor: the k_H = 0 "pure two-doublet endpoint"** (M_{H₂} = M_Z) in
   `rem:coupled-qou-beyond-sm-predictive-system-comparison` and
   `rem:miyazawa-mec-twostage-mb-and-cat6-pion-scales-comparison`. It is reported side by side as a scan point,
   not claimed, but it puts two doublets at M_Z.
4. **No conflict.**
   - The F18 row, which already places H₂ "strictly in the ultraviolet threshold sector (rows 28–29
     above M_{H₂})".
   - The d > 4 UV matching (`F18UVDimensionSixMicroscopicMatching`, which integrates H₂ out at M₂).
   - The beta-slope identity: N_H in B(N_g, N_H) is the number of doublets active in a stage, and N_H = 2
     only above M_{H₂}.
   - `thm:coupled-qou-beyond-sm-predictive-system` item 1 (the jump N_H : 1 → 2 at the threshold).
   - The physics-SM branch conjectures ("below M_{H₂}").
   - The vacuum-stability, FCNC and N63 Lean bridges, which take M_{H₂} > M_Z as a hypothesis.
5. **Unexpected: the d ≤ 4 slice is single-doublet by definition.** `prop:qou-flat-d4-operator-exhaustion` and
   `tbl:intro-sm-26-parameters` define 𝒪^{(flat,1H,d≤4)}, with "1H" in the label. Row 28 is a d ≤ 4 operator
   (kinetic plus mass) that lies outside this slice only because of the "1H" filter. This is not a conflict, but
   it is the circular step F18 was flagged for. Under the F18 corollary, "1H" can be read as "the N12 carrier
   sector".
6. **Unexpected: F21 scope wording.** The F21 row says "Second Higgs doublet with CP-odd neutral
   A = h·1: retired as algebraically excluded". Its object is the C⊗H (Furey–Hughes) analogy, not
   the hook H₂, which has a CP-odd A through λ₅ in `F18UVDimensionSixMicroscopicMatching`. A reader can take F21 as
   excluding H₂. Wording only.
7. **Fitting, not count:** the accuracy-dashboard rows "m̄_b two-stage Sweedler M_{H₂}^{(k_H=2)}" and "Coupled 3-stage
   M_{H₂}^{(k_H=2)} + …" are headlined "within 3σ" on a selected rung (already flagged by the 2026-12-17 audit).

### Q4. Blocks that would need wording

**Option (A): H₂ is a UV non-carrier state** (the H₃(q) hook block, outside the closed-link electroweak
carriers, decoupled below M_{H₂}, not counted in N_H at the electroweak scale):

| Block | Change |
|---|---|
| `prop:qou-full-tower-uv-and-curved-incompleteness-of-sm27` (Row 28, Row 29 physical reading) | state that H₂ is the H₃ hook block and not an N12 carrier; mark "doublet" and Y = ½ as the physical reading (conditional) |
| `prose:sm-operator-comparison-tables`, `prose:sm-operator-ledger-tables` (rows 28–29; dictionary row) | same; mark the 1.691 TeV cell as a selected rung |
| `ident:two-stage-weinberg-chiral-threshold-rg` (conjecture item 1) | replace "IR running M_R → M_Z carries the two-channel hook doublet (N_H = 2)" with N_H = 1 below M_{H₂} and N_H = 2 above it |
| `rem:two-stage-weinberg-chiral-threshold-comparison` (item 1 and headline) | same; drop "two-channel", or say what the two channels are |
| `rem:coupled-qou-beyond-sm-predictive-system-comparison`, `rem:miyazawa-mec-twostage-mb-and-cat6-pion-scales-comparison` | label k_H = 0 as outside the model (two doublets at M_Z); state that k_H is selected |
| `conj:miyazawa-mec-twostage-mb-and-cat6-pion-scales-conjecture` item 2 | already says k_H is a conditional hypothesis; add that H₂ is a non-carrier state |
| `sec:introduction-named-choices`: F18 row (and F21 row scope) | F18: "H₂ is not an electroweak carrier, so it does not enter the N12 count"; F21: name its object (the C⊗H second doublet) |
| `prop:qou-flat-d4-operator-exhaustion`, `tbl:intro-sm-26-parameters` (the "1H" slice) | gloss "1H" as the N12 carrier sector (optional; ties in with the F18 corollary PR) |
| `prose:accuracy-dashboard` (2 rows) | flag k_H = 2 as a selection (separate fitting card; already flagged 2026-12-17) |
| Lean docstrings: `N12WZCarrierMassAndF18CurvedQBridge` (Theorem 8 rationale), `ElectroweakVacuumStabilityAndH2PortalBridge`, `F18FcncMesonMixingAndLfvSuppressionBridge` (1.693 vs 1.691) | docstring only; no theorem changes |

About 10 content blocks and 3 Lean docstrings. No theorem statement changes, because every Lean theorem
already treats M_{H₂} as a hypothesis.

**Option (C): retire H₂ to the bin.** Everything in (A), plus:
- Rows 28–29 leave the 35-class active catalog. The "8 active beyond-SM terms" in
  `prop:qou-full-tower-…`, `prop:qou-flat-d4-operator-exhaustion`, `tbl:intro-sm-26-parameters`,
  `prose:intro-sm-completeness-synopsis` and `prose:sm-fc-beyond-sm-intro` become 7, or 6 if Row 29 goes as well.
  Row 29's muon equipartition result (`thm:type-b-muon-equipartition-discharge`) is derived and independent of H₂, so it would need a new physical reading.
- The three-stage results in `thm:coupled-qou-beyond-sm-predictive-system` item 1 and in
  `ident:/thm:two-stage-weinberg-chiral-threshold-rg` lose their UV stage. The algebra can stay as generic
  N_H identities.
- The comparison remarks (coupled, miyazawa, two-stage) and both dashboard rows are retired.
- The physics-SM branch conjectures (`conj:physics-sm-completeness-against-qou` and both branches)
  need a new IR cut, since they are now stated "below M_{H₂}".
- Lean files to fsh-guts or to rewording, with an import chain to check:
  `F18UVDimensionSixMicroscopicMatching` (pillar 1), `ElectroweakVacuumStabilityAndH2PortalBridge`,
  `F18N63HeavyDoubletDecouplingAndPalatiniXiBridge`, `F18FcncMesonMixingAndLfvSuppressionBridge`,
  `N12WZCarrierMassAndF18CurvedQBridge` (pillar 4), `F18NonCircularFlatEftSelectionBridge` (threshold ladder),
  `Sm36HookIdempotent` (`row28_hook`), and the `typeBSecondHiggsKineticAndMass` operator class in
  `StandardModelCompletenessAndObstructions`. The F18 row's d > 4 text item (i) goes as well.

That is about 18 blocks plus 8 Lean files. Most of the retired material is generic 2HDM algebra, which
would still be true.

### Recommendation

**(A), stated as reading 2(b):** "H₂ is the (2,1) block of H₃(q), a non-carrier state outside the
closed-link electroweak carrier budget, decoupled below M_{H₂} and not counted in N_H at the
electroweak scale." It agrees with what main already defines (Lean `row28_hook`), it fits the F18
corollary and the 2026-12-26 ruling, and it needs no theorem changes. Fix the two two-stage Weinberg blocks
(the real conflict) in the same PR. Keep the k_H = 2 selection visible: it is a separate fitting issue, and
(A) does not make the 1.691 TeV a prediction. Two questions stay open (beans, not this PR): which copy of
V in the hook block V ⊗ S^{(2,1)} is H₂, and what fixes its hypercharge.

### Suggested card options

1. **(A) H₂ is a UV non-carrier hook state; fix the IR N_H = 2 text; mark k_H = 2 as selected.** About 10
   blocks plus 3 Lean docstrings, wording only. *(recommended)*
2. **(A) without the k_H flag.** Doublet status only. Leave the 1.691 TeV and the dashboard rows to a later fitting card.
3. **(C) Retire H₂ to the bin.** About 18 blocks plus 8 Lean files to fsh-guts. The generic N_H slope identities stay.
   The beyond-SM count drops from 8.
4. **Research the hook multiplicity first.** Settle which copy of V in V ⊗ S^{(2,1)} is H₂ (or whether the
   hook gives two heavy doublets), and its hypercharge, before any wording.

### Checks

Research only: one audit doc, no Lean, no probe, no content change. So no Lean build, no
`kg-update-check` and no strangler diff were needed: no block, `.jsonld` or `.lean` file changed. Every Lean
statement above was read from source on `origin/main` at `9fd9c3583a0`.

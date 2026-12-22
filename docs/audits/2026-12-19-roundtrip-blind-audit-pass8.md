# Round-trip blind audit, pass 8 (2026-12-19)

Bean `qou-da6d` (RT-3, epic `qou-ncxf`). Previous pass:
[pass 7](2026-12-19-roundtrip-blind-audit-pass7.md); method in
[pass 4](2026-12-19-roundtrip-blind-audit-pass4.md) §1.

This pass **records findings and fixes no block.** Restatements, kind changes
and disclosures in §4 are owner decisions.

## 1. Sample

`scripts/roundtrip-blind-sample.py 30 --offset 120` (population 849), run with
the sampler fixes of PR #16054 (bracket-nested `:=`, dotted names, `where`
instances), minus the 147 labels audited in passes 1 to 7: the first **20** of
23 remaining (P01 to P20). No label was skipped. No packet defect was seen.

## 2. Lean proof class (leg B)

| Class | Blocks |
|---|---|
| G | P01, P04, P05, P08, P10, P11, P18 |
| A | P02 (`AnnulusHypotheses` fields), P16 (`hmark`, `hsq`), P17 (`BraidedTower` class), P20 (`GrothendieckPeriodConjecture` instance) |
| T | P07, P13 |
| W | P03, P06, P09, P12, P14, P15, P19 |

## 3. Per-block findings

**verified** = checked against the files by this session; **agent** = blind-leg
finding not yet checked by hand.

| # | Label | Lean | Findings |
|---|---|---|---|
| P01 | prop:ramified-disc-fusion | G | Self-contained; "agrees with its action" clause vacuous; 3-cycle sign convention unstated (agent). |
| P02 | prop:annulus-index-classification | A | Each case is one `AnnulusHypotheses` field; k = 0 (unlink) falls in no case; "index" undefined (agent). |
| P03 | thm:ontological-transcription-counting-ring | W | About 15 bundled claims; width claims may project `StagedCut` fields (agent). |
| P04 | lem:crossing-application-chains | G | Order ≺_c undefined in the statement (agent). |
| P05 | thm:flat-tetrahedron-zero-volume | G | Narrative uses the Lobachevsky-sum form, valid only for Im z > 0, on real x with "1/0 = 0"; continuity of D repairs it (agent). |
| P06 | prop:toroidal-harmonics-delta-lambda | W | Two unrelated blocks bundled; "bar-invariant ⇒ function of q² + q⁻²" false in general (true here) (agent). |
| P07 | prop:symmetric-block-domain-weight | T | Two conjuncts are literal reflexivities, `q·q·q = q·q·q` and `q·q = q·q`; two more are library facts; the only content is q² = (q − q⁻¹)q + 1 (verified). |
| P08 | prop:knot-eigenbasis-detection | G | "y_λ a nonzero multiple of [λ₁ − λ₂ + 1]" holds for at most two rows only; Markov parameter not fixed (agent). |
| P09 | prop:vdw-pskew-isolation | W | Pure `ring` identity; bar-even/odd naming unsupported since `qi = q⁻¹` is never assumed (agent). |
| P10 | prop:colour-singlet-flavour-generator | G | Rests on about 12 unshown lemmas; narrative defers the R-matrix checks (agent). |
| P11 | prop:wedderburn-as-noncomm-fourier | G | `.md` statement "operates identically to the inverse Fourier transform" is not a checkable claim (agent). |
| P12 | prop:spectral-loop-current-scale-bridge | W | Bundled algebra under physics names. Narrative item 2 imposes λ_k = λ₀ + kΔ and z − λ_k = Γ₀ for all k, forcing Δ = 0; D′₂ notation ambiguous (agent). |
| P13 | prop:aether-radial-coordinate | T | Proof is `ctx.claim_reeb_rotation Z`, the class field restated as the conclusion: a self-assuming projection (verified). Sign slip: Z ↦ e^{−it}Z has generator −J (agent). |
| P14 | prop:deuteron-fusion-frame | W | Bond slope z = [2]_v⁻¹ with v = √q₀, i.e. z = √q/(q + 1), the convention-C value (verified); the statement says it is not the Markov parameter (verified), and leg D reports later text calling it the canonical Markov parameter (agent). The identities hold for any v ≠ 0, so q₀ is unnecessary; "verified by Gauss integration" and B ≈ 5g·E_unit are physical claims inside the proposition (agent). |
| P15 | thm:nilsson-deformed-shell-and-oddodd-pairing | W | Several conjuncts restate hypotheses `hnp_pos`, `hnp_lt`, `hw`, `hasym`; context definitions unused (agent). |
| P16 | prop:mtower-markov-moves | A | Ratios carried by `hmark` (convention-D Markov property) and `hsq`; unrelated topics bundled; last conjunct a ring tautology; narrative items (2), (3) unproved (agent). |
| P17 | prop:block-multiplicativity-v-free | A | Block factorisation is what the `BraidedTower` class supplies; narrative sketch has index slips (agent). |
| P18 | prop:mass-identity-kz-every-coupling | G | Lean claims the limit for *some* representing word, not every word (agent). Narrative: claims every κ including roots of unity, but anchors at κ = 0 (q = 1, itself a root of unity); continuity in κ across resonances asserted (agent). |
| P19 | thm:adiabatic-confinement-gap-stability | W | Weak duality genuine; last two items restate hypotheses (agent). |
| P20 | thm:grothendieck-period-proton-pin-bridge | A | `vol41`, `catalanG`, `vol52` are universally quantified free reals, never the actual Vol(4₁), Catalan's G or Vol(5₂) (verified); transcendence comes from the conjecture instance on those variables. Presents Hermite–Lindemann as Schanuel-conditional; assumes r_p rational (an empirical premise); the Kummer–Bloch motive is unstated (agent). |

## 4. Owner decisions raised (not applied)

1. **P13:** the theorem is a projection of its own class field. Demote to a
   conjecture, or derive the rotation law from narrower hypotheses.
2. **P07:** drop the reflexive conjuncts.
3. **P14:** the bond slope is the convention-C value √q/(q + 1). Decide
   whether it stays as a separately named quantity and how the text names it.
4. **P20:** tie `vol41`, `catalanG`, `vol52` to the actual constants, or state
   that the theorem is about arbitrary reals; correct the Hermite–Lindemann
   attribution; remove the rationality of r_p.
5. **P18:** scope "every coupling" to the semisimple locus or prove the
   resonant case.
6. **A and W blocks P02, P03, P06, P09, P12, P15, P16, P17, P19:** restate,
   narrow, or split.

## 5. Running total

Passes 1 to 8 have audited **167** of 849 eligible blocks. Three blocks of the
offset-120 draw remain for pass 9.

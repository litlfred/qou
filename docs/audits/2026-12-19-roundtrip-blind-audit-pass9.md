# Round-trip blind audit, pass 9 (2026-12-19)

Bean `qou-da6d` (RT-3, epic `qou-ncxf`). Previous pass:
[pass 8](2026-12-19-roundtrip-blind-audit-pass8.md); method in
[pass 4](2026-12-19-roundtrip-blind-audit-pass4.md) §1.

This pass **records findings and fixes no block.** Restatements, kind changes
and disclosures in §4 are owner decisions.

## 1. Sample

The 3 blocks left from the offset-120 draw plus `scripts/roundtrip-blind-sample.py
30 --offset 150` (population 849, sampler with the PR #16054 fixes), minus the
167 labels audited in passes 1 to 8: the first **20** (P01 to P20). No label
was skipped and no packet defect was seen.

Legs C and D were also told the photon ruling (fourth term σ₀σ₁⁻¹) and to flag
convention-C Markov parameters. Both screens came back clean: no photon uses
σ₀σ₁, and every z that appears is q³/(q²+1).

## 2. Lean proof class (leg B)

| Class | Blocks |
|---|---|
| G | P03, P04, P06, P08, P11, P12, P13, P15, P16, P18, P20 |
| A | P14 (`hne`) |
| T | P05 |
| W | P01, P02, P07, P09, P10, P17, P19 |

P04, P06, P11, P15 and P16 are one-line calls to lemmas not in the packet.

## 3. Per-block findings

**verified** = checked against the files by this session; **agent** = blind-leg
finding not yet checked by hand.

| # | Label | Lean | Findings |
|---|---|---|---|
| P01 | prop:torus-link-t2n-genus | W | Bundle of trivial facts including `2 − 8 = 2 − 6 − 2`; orientation unstated (agent). |
| P02 | prop:skein-crossing-asymmetry | W | Ring identity named "Coulomb correction"; the skein relation qL₊ − q⁻¹L₋ = (q^{1/2} − q^{−1/2})L₀ is not the house convention σ − σ⁻¹ = q − q⁻¹ (agent). |
| P03 | prop:tl-bratteli-walk | G | Genuine Borel–Cantelli argument; carries a stray `1² + 2² = catalan 3`; item 4 needs a monotonicity lemma; Markov weights need z = q³/(q²+1) stated (agent). |
| P04 | thm:aether-parameter-exists | G | Thin glue; free variable `lp = q` redundant; normalisation needs a square root in End(𝟙) (agent). |
| P05 | prop:baryon-octet-decomposition | T | For any f, assumes wΛ = (0,0) and wΣ = (0,0) and concludes f wΛ = f wΣ, closed by `rfl` (verified). Says nothing about Λ, Σ or the octet. The `.md` statement carries measured masses (1115.7, 1192.6 MeV) and is conditional on N = 3 (agent). |
| P06 | prop:heisenberg-commutator | G | At q = 1 the momentum operator is identically zero, which "classical limit" hides (agent). |
| P07 | prop:kelvin-dispersion-derivation | W | Class `KelvinDispersionContext` carries the dispersion relations as fields and is unused; the q-derivative is applied on the unit circle where qz leaves it; decay is singly, not doubly, exponential in k (agent). |
| P08 | prop:brings-smoothness-resolution | G | Cubic hypothesis `hp3` unused; needs characteristic ≠ 2, 3, 5 (agent). |
| P09 | prop:gen3-meson-phi-hecke-seifert | W | Third conjunct is the product of the other two; 1 − ½ − 1/n is the base orbifold Euler characteristic, not the Euler number; "Seifert volume" redefined; exponent 2 chosen by "two quarks"; selection/numerology risk (agent). |
| P10 | thm:bring-s5-isotropy-and-lattice-greens-pole | W | The last conjunct is its own antecedent multiplied by 60 and squared (verified). The Lean quartic term is 5Σk⁴ + 3(Σk²)² (verified); leg C reports the narrative proof drops the (Σk²)² term (agent). |
| P11 | prop:fivetwo-trace-field | G | Stray claim that 161 is not a square (agent). |
| P12 | prop:q-exponential-exists | G | D_q(1) = 0 and the q-Pascal rule not named (agent). |
| P13 | prop:atomic-lp-stability | G | Context hard-codes `bareAnnihilationRatio := 0.537`, unused (agent). |
| P14 | prop:photon-vertex-class | A | Content sits in `hne`; whether the Hecke relations force τV = τ1 (making it vacuous) is undecided from the packet. Photon form correct (σ₀σ₁⁻¹, mirror σ₁σ₀⁻¹). Narrative drops a minus sign: −2(q³ − q⁻³)φ₀₁(φ₀ − φ₁) (agent). |
| P15 | thm:odd-dirac-square-laplacian | G | No finding. |
| P16 | prop:confinement-phase-stratification | G | Needs continuity of the optimal dual and slack in q, which is the real content and unproved; classes `HasRealAxisData`, `StrictSDPOpenAxisModel` unused (agent). |
| P17 | prop:uqsu4-casimir-from-full-twist | W | The class field is the defining equation of `casimirGL4`; uniqueness is injectivity of powers; Hecke normalisation and ρ convention unstated (agent). |
| P18 | prop:markov-trace-axiomatic-closed-form | G | Genuine trace of σ₀⁷σ₁⁴; "proton" is a label; one padding evaluation at q² = −1, which the main formula excludes (agent). |
| P19 | prop:facet-stellar-area-split | W | Eight bundled identities; the "Kennelly q-barycentre" is the orthocentre, outside an obtuse triangle, so child areas can be negative (agent). |
| P20 | prop:qbeta-delta-tau-surrogate-taylor-coefficients | G | Exact Taylor identity on hard-coded coefficients. Leg D: the "(q² − 1) factor survives" claim is false for the given numerator, which has only a (q − 1) factor; the two-frame agreement rests on a conjecture (agent). |

## 4. Owner decisions raised (not applied)

1. **P05:** the Lean theorem is vacuous. Restate it to say something about the
   octet weights, or demote.
2. **P10:** drop the conjunct that restates its hypothesis.
3. **P17:** the "instance" holds by definition; derive the Casimir from the
   full-twist action or say it is a definition.
4. **P20:** check the "(q² − 1) factor survives" claim; leg D finds only (q − 1).
5. **P02, P09:** skein convention, and the Seifert terminology and exponent.
6. **W blocks P01, P07, P19:** restate, narrow, or split.

## 5. Running total

Passes 1 to 9 have audited **187** of 849 eligible blocks. Ten blocks of the
offset-150 draw remain for pass 10.

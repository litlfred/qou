# Round-trip blind audit, pass 20 (2026-12-22)

Bean `qou-da6d` (RT-3, epic `qou-ncxf`). Previous pass:
[pass 19](2026-12-22-roundtrip-blind-audit-pass19.md); method in
[pass 4](2026-12-19-roundtrip-blind-audit-pass4.md) §1.

This pass **records findings and fixes no block.** Restatements, kind changes
and disclosures in §4 are owner decisions.

## 1. Sample

`scripts/roundtrip-blind-sample.py 60 --offset 370` (population **864**), minus
the labels audited in passes 1 to 19 (pass 19's labels taken from its packet
key, as it was not yet on `main`): 54 fresh, the first **20** taken (P01 to
P20). Cumulative: 405 of 864 audited.

Packet defects (sampler, not block): leg A could not elaborate P03 (no module
instances on `M`, `K` declared twice); P16 has `omit [Fintype ι] in` before a
statement that uses `∑`; P19's context is truncated; seven packets (P04, P06,
P08, P09, P14, P17, P18) cite definitions the packet omits.

Legs C and D were told that ħ_q normally means 1 − q⁻¹ and to flag the old
photon word and convention-C Markov parameters. No packet uses the photon
element or a convention-C parameter. Several packets use h = q − q⁻¹ as the
Hecke parameter (P05, P10, P15, P20) and say so.

## 2. Lean proof class (leg B)

| Class | Count | Blocks |
|---|---|---|
| G | 16 | P01, P02, P03, P05, P07, P08, P09, P11, P12, P13, P14, P15, P16, P17, P18, P20 |
| A | 2 | P04, P10 |
| T | 0 | — |
| W | 2 | P06, P19 |

P04 uses `decide` for one integer evaluation. No `sorry`, `axiom` or
`native_decide` in the proof terms shown.

## 3. Per-block findings

**verified** = checked against the files by this session; **agent** = blind-leg
finding not yet checked by hand.

| # | Label | Lean | Findings |
|---|---|---|---|
| P01 | prop:q-resolvent-unique | G | No flags (legs C, D). |
| P02 | prop:torus-knot-generators | G | **False as worded (verified):** "any T_{m,n} whose Seifert genus exceeds 4 cannot embed" in the genus-4 surface confuses the genus of a surface the knot *bounds* with the genus of a surface it *lies on*. Every torus knot lies on a torus, hence on a genus-4 surface; T_{2,11} (Seifert genus 5) is an example. The enumeration (six coprime pairs with (m−1)(n−1) ≤ 8, seven with the unknot) is correct (verified). "the Seifert genus-g surface" and "g(A) = 4" are undefined; T_{1,0} breaks the stated m < n (agent). |
| P03 | prop:q-jacobiator | G | q ∈ K^× and q ≠ 1 used but not stated (agent). |
| P04 | thm:aomega-fourone-dt-count | A | **Conditional (verified):** Stokes = DT = BPS is carried by the fields of the class `StokesDTBPSBridge` (`QOU/Nuclear/StokesDTBPSBridge.lean`), which has no instance on `main`, plus a hypothesis `hGGM`. The only computation is `sandwich 0 1 = −6`. Leg C reads the narrative as conditional too; the statement should say so if it does not already (agent). |
| P05 | prop:mtower-framed-colour-tower | G | Leg C called the last proof sentence ("the two letters give different weights when q⁴ ≠ 1") a non sequitur for k > 1. **Not a defect (verified):** the statement scopes that sentence to k = 1, where the weights are q^{±2}; the proof should repeat "at k = 1". Several cabling steps are asserted, not derived (agent). |
| P06 | prop:skein-transseries-grade-and-counting-decision-barrier | W | Lean: the last conjunct restates its hypotheses `VanC ∧ ¬VanR`; the P-vs-NP items are statements inside a user-defined `CountingDecisionWorld`, not about complexity classes (agent). Narrative proof: clause 1 sets ℓ_n = 3n and assumes ℓ(P_n) = n in one sentence; clause 4 appeals to q₀ "in the ambient patch" (possible fixed numerical anchor) (agent, leg C: NOT-A-PROOF). |
| P07 | prop:deuteron-binding-dressing-proton-net | G | Dropping an absolute value needs q > 1 (or an ordered ring), not stated (agent). |
| P08 | prop:nuclear-chamber-groebner-basis | G | **Wrong label (verified):** item 3 calls x_{⁸Be} → x_α² "endothermic", but the same sentence's inequality 2c_α < c_{⁸Be} with c = −B says the reaction lowers the cost, i.e. releases energy. The eleven binomials, cost inequalities and listed reductions check (agent, leg D). Leg C: the Hoyle cost drops are asserted positive without support (agent). |
| P09 | prop:quantum-weyl-colour-swap-is-lusztig | G | Which coproduct is used is not said; "the corrected swap" is construction-history wording (agent). |
| P10 | prop:borromean-diquark-quadrupole-split | A | **Wrong intermediate value (verified by hand in the Hecke basis (1, σ₀, σ₁, σ₀σ₁, σ₁σ₀, σ₀σ₁σ₀)):** the proof gives J₂J₃ = J₃J₂ = (1, h, h, 0, 0, h + h³); the product is (1, h, h, h², h², h + h³), since σ₀²σ₁σ₀ = σ₁σ₀ + hσ₀σ₁σ₀. Commutation and everything downstream still hold. Lean: the mass-split conclusion is carried by hypotheses `hStrong`, `hQuad`, `hNet` (agent). |
| P11 | thm:spacetime-aw3-unimodular-td-pachner | G | Second Zhedanov relation asserted by symmetry (agent); interpretive labels on ring identities (agent). |
| P12 | prop:upstream-mathlib-additions | G | `tsum` of Σ zᵏ/k² equals Li₂ only for abs z ≤ 1 (Mathlib returns 0 off the summable region), so it is not the continued dilogarithm (agent). |
| P13 | cor:closed-diagram-frame-coinvariant | G | No flags. |
| P14 | thm:state-integral-residue-holomorphic-blocks | G | **Swapped attribution (verified against the standard series):** the Hahn–Exton q-Bessel function J_ν^{(3)}(x; q) has summand (−1)^k q^{k(k+1)/2} x^{2k}/((q^{ν+1}; q)_k (q; q)_k); at ν = 0, x = 1 this is (−1)^k q^{k(k+1)/2}/(q; q)_k², the form the block calls the Garoufalidis–Kashaev summand, not q^{m(m+1)}/(q; q)_m². The algebra is right; the names are not (statement item 2, remark, proof). Items 1–2 divide by (q; q)_m, not a unit in a general ring (agent). |
| P15 | prop:braid-stiffness-damping | G | "Critical damping" presupposes an ordered field (agent). |
| P16 | prop:q-resolvent-exists | G | Remark refers to "the sum below" with no sum below (agent). |
| P17 | prop:transcription-fibre-rank-two | G | Positive-definiteness of (GGᵀ)⁻¹ holds for every invertible G and uses nothing from the loop equation (agent). |
| P18 | prop:vertex-operator-path-action | G | L₀ not defined in the statement; q² + 1 must be invertible (agent). |
| P19 | thm:graded-observational-completeness-and-inner-outer-ca | W | Completeness over a finite admissible set with Bool evaluation; "consistency" is ¬ProvableOn ⊥ on finite models; the fixed point is the trivial recursive section. Content elementary next to its Gödel/Lawvere framing (agent, legs B, D). |
| P20 | prop:symbolic-character-table-pairs | G | Uses h = q − q⁻¹ (agent). |

## 4. Owner decisions surfaced

1. **P02**: the genus bound is about the surface the knot bounds, not the one
   it lies on. Restate the selection rule (for example "Seifert genus at most
   4") without "cannot embed".
2. **P14**: swap the names: q^{m(m+1)}/(q; q)_m² is not the ν = 0 Hahn–Exton
   summand; (−1)^m q^{m(m+1)/2}/(q; q)_m² is.
3. **P08**: "endothermic" → "exothermic" (or drop the word).
4. **P10**: correct the displayed J₂J₃ vector.
5. **P04**: confirm the statement discloses that it is conditional on
   `StokesDTBPSBridge`.
6. **P06, P19**: the framing outruns the Lean; relabel or restate.

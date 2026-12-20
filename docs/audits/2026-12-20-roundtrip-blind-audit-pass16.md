# Round-trip blind audit, pass 16 (2026-12-20)

Bean `qou-da6d` (RT-3, epic `qou-ncxf`). Previous pass:
[pass 15](2026-12-20-roundtrip-blind-audit-pass15.md); method in
[pass 4](2026-12-19-roundtrip-blind-audit-pass4.md) §1.

This pass **records findings and fixes no block.** Restatements, kind changes
and disclosures in §4 are owner decisions.

## 1. Sample

`scripts/roundtrip-blind-sample.py 22 --offset 290` (population 849), minus the
labels audited in passes 1 to 15: **18** fresh packets (P01 to P18). This
finishes the offset-270 draw that pass 15 began. Cumulative: 325 of 849.

Packet defects (sampler, not block): P01's context has four conflicting `K`
variable lines and a dangling `omit … in`; P04's context is empty; P08
(`Agree`), P13 (`nTait`) and P17 (the Network API) use names the packet does
not define.

Legs C and D were told the photon ruling (fourth term σ₀σ₁⁻¹) and to flag
convention-C Markov parameters. No item uses the photon element. Both pinned
Markov parameters (P10, P15) are z = q³/(q²+1). The one measured value is P03's
mass ratio r = m_μ/m_e, the declared CAL calibration input (see §3).

## 2. Lean proof class (leg B)

| Class | Count | Blocks |
|---|---|---|
| G | 14 | all others |
| A | 0 | (P10 and P13 lean partly on named hypotheses or fields) |
| T | 1 | P02 |
| W | 3 | P12, P13, P18 |

No `sorry`, `axiom`, `native_decide`, `decide` or explicit `Classical` in the
proof terms shown. Most G verdicts rest on cited lemmas the packets do not show.

## 3. Per-block findings

**verified** = checked against the files by this session; **agent** = blind-leg
finding not yet checked by hand.

| # | Label | Lean | Findings |
|---|---|---|---|
| P01 | prop:tarski-sign-decision-depth | G | "Holds over an arbitrary ordered field" conflicts with item 3, which needs an Archimedean field (agent). Item 2 shows a certificate suffices but not that one exists at a finite stage; the example table rests on generated certificates (agent). The 14 Kashaev floors and the stated polynomials check (agent, leg D). |
| P02 | prop:shell-closure-stability | T | Item 1 plugs an obvious feasible witness into the optimality hypothesis; item 2 is four `linarith` steps; the `ShellClosureMonotone` context is unused (agent). The statement leaves level ℓ = 2, μ, n_target and the max/min sense of the dual undefined; the proof's u_λ ≥ 0 terms can only tighten the dual constraint (agent). |
| P03 | prop:local-aether-q | G | The root count and closed form check (agent). r = m_μ/m_e is the CAL calibration input and the proof says so (verified); the proposition states as a fact about "the observable universe" what is a calibration definition (agent). **Φ₁ tension (verified):** P03's proof sets Φ₁(4₁) = τ_arch(Vol_q(4₁)) while the calibration equation uses Vol(4₁); P15 states τ_arch(Vol_q(β)) = ln\|Vol_{q₀}(β)\|. Read together, the mass identity at 4₁ would need ln\|Vol_{q₀}(4₁)\| = Vol(4₁), a logarithm the calibration equation does not have. |
| P04 | prop:delta-lambda-dt-index-unification | G | The value leg is tautological (G_λ is defined so it holds); the Springer input is only cited; gr_k and n are undefined in the statement (agent). |
| P05 | prop:kron-groebner-elimination | G | Y–Δ algebra and the Kennelly value check (agent, legs C and D). The Hecke Gröbner–Shirshov "therefore" and the analogy table do not follow from items 1 to 4 (agent). |
| P06 | prop:three-generations-even-ladder | G | The genus bound is right: two separating, non-null-homotopic boundary curves force caps of genus ≥ 1 each, so (k−1) + 2 ≤ 4 and k ≤ 3 (verified by hand). That argument uses only genus 4, so Bring's surface and S₅ play no role; the S₅ order match {2, 4, 6} is a coincidence the Lean also treats as two finite sets (verified). "Exactly three generations" rests on the physical premise in the "if" clause (agent). |
| P07 | thm:mtower-jacobi-triple-product-rothe | G | The Rothe identities and the divisibility claim check for N = 0..4 (agent, leg D). Proof gap in item 3 (verified): it drops terms with \|k\| > d because C(k+1, 2) > d, but for k < 0 this is C(\|k\|, 2), which equals d at d = 1, k = −2 (and 0 at d = 0, k = −1). The truncation needs a larger horizon or a sharper bound there. |
| P08 | prop:q-difference-rational-obstruction-and-hypertranscendence | G | Titled "hypertranscendence" but shows only non-rationality (agent). Item 2 mixes q and u; item 4's "Agree" and "stage family" are undefined (agent). |
| P09 | prop:transfer-commutes-q-laplacian | G | R Δ = Δ^op R for the truncated R-matrix is stated without proof (agent). "Covers every open-chain transfer matrix" overclaims: Sklyanin transfer matrices need K-matrices and spectral parameters (agent). |
| P10 | prop:hecke-satisfies-blitvic-hypothesis | G | Trace formulas and −357/250 at q = 2 check (agent, legs C and D). The negative conclusion rests on the paraphrase of Blitvić's Condition 2(1) as φ(b_i b_i) = 0; check it against the source (agent). The label says "satisfies" while the statement proves the hypothesis fails (verified). "H₁(q)" contains σ, usually H₂ (agent). |
| P11 | prop:hecke-baer-star-generic | G | Properness of the anti-involution (x*x = 0 ⇒ x = 0) on H_n(q) at \|q\| = 1 is assumed, not checked; hypothesis (S) is redundant given (P) (agent). |
| P12 | prop:torus-knot-delta-q-writhe | W | The Lean proves q^w − q^{−w} = h[w] at w = (m−1)p, with nothing about torus knots (agent). The statement's "(w − m) mod 2 agrees across both presentations" understates: (m−1)p − m = (p−1)m − p = mp − m − p exactly (verified). |
| P13 | prop:alpha-cluster-dumbbell-and-halo-geometry | W | The "touching" 2α dumb-bell 𝒯_α ∪ (𝒯_α + (3,1,0)) has no contact edge: the closest cross pair has squared distance 4, not 2, which is why E = 12 = 6 + 6 (verified). The greedy-radial counts reproduce only around (½,½,½) with suitable tie-breaks, and the centre is not stated (agent). The census counts are finite checks; items 2 to 4 recombine hypothesised physics relations by `ring` (agent). Observed widths and binding energies enter only as ring variables (agent). |
| P14 | cor:jet-prolongation-C | G | "The metric g_M induced by g on the base M" is not defined by a fibre metric; P′/S′ are mixed up and Θ̃ is undefined (agent). |
| P15 | prop:topological-mass-formula-algebraic | G | Item 2 is m·ħ² = Φ₁ ⇔ m = Φ₁·ħ⁻², unit algebra (agent). See P03 for the ln\|Vol\| tension (verified). |
| P16 | prop:q-beta-bar-even-kernel-invariant | G | Item 2's difference −b²ħ⁴(q⁴ − 1) is right: ħ(q⁻¹)⁴ = q⁴ħ(q)⁴ (verified). Leg C's "q ≠ 1 is not enough" is a blind-leg misread: the statement already says q⁴ ≠ 1 (verified). It also needs [3]_q ≠ 0 for b ≠ 0 (agent). |
| P17 | prop:kron-reduction | G | Standard; "Liouville network" undefined; the noncommutative-pivot paragraph is a sketch (agent). |
| P18 | thm:higgs-plancherel-and-spectral-quartic | W | Every conjunct is a `ring` identity or a direct consequence of the hypotheses (item 3 is Lagrange's identity with weights 3, 3, 1); the Higgs, top-colour and SU(5) names carry no content and `HiggsPlancherelAndCriticalityClass` is unused (agent). |

## 4. Owner decisions surfaced

1. **P03 / P15**: Φ₁ is τ_arch(Vol_q) = ln\|Vol_{q₀}\| in P15 but the CAL
   equation uses Vol(4₁) with no logarithm. Say which is meant.
2. **P07**: tighten the truncation step (the C(k+1, 2) > d bound fails for small
   negative k).
3. **P13**: the 2α dumb-bell is not touching on the lattice; restate or move it.
4. **P10**: check the Blitvić Condition 2(1) paraphrase against the paper, and
   rename the label (it proves the hypothesis fails).
5. **P02, P12, P18**: relabel as conditional or split the bundles; the physics
   names on ring identities overclaim.
6. **P06**: Bring's surface and S₅ are not used by the argument; say so or drop
   the S₅ coincidence from the statement.

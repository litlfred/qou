# Round-trip blind audit, pass 21 (2026-12-22)

Bean `qou-da6d` (RT-3, epic `qou-ncxf`). Previous pass:
[pass 20](2026-12-22-roundtrip-blind-audit-pass20.md); method in
[pass 4](2026-12-19-roundtrip-blind-audit-pass4.md) §1.

This pass **records findings and fixes no block.** Restatements, kind changes
and disclosures in §4 are owner decisions.

## 1. Sample

`scripts/roundtrip-blind-sample.py 60 --offset 420`, minus the labels audited
in passes 1 to 20: the first **20** fresh packets (P01 to P20). The eligible
population has grown to **881**, so the sha256 order shifted again; only fresh
labels were taken. Cumulative: 425 of 881 audited.

Packet defects (sampler, not block): P06 and P20 have truncated context (P06
also declares `BraidLetter3` twice); P02, P07, P09, P15 and P18 cite
definitions the packet omits; P19's context carries unused stub definitions.

Legs C and D were told ħ_q = 1 − q⁻¹ and h = q − q⁻¹, the photon ruling and the
Markov-trace convention. No packet uses the photon element or convention C. P05
and P17 use ħ_q; P06 and P20 use h.

## 2. Lean proof class (leg B)

| Class | Count | Blocks |
|---|---|---|
| G | 11 | P02, P05, P06, P07, P09, P10, P11, P12, P15, P18, P19 |
| A | 2 | P01, P17 |
| T | 5 | P03, P04, P08, P14, P16 |
| W | 2 | P13, P20 |

No `sorry`, `axiom` or `native_decide` in the proof terms shown.

## 3. Per-block findings

**verified** = checked against the files by this session; **agent** = blind-leg
finding not yet checked by hand.

| # | Label | Lean | Findings |
|---|---|---|---|
| P01 | thm:motivic-perpetual-obstruction | A | The trace bound `h_bound` carries the conclusion (agent, legs A, B); the step from F_p ≠ 1 to a non-trivial local character is not given (agent). |
| P02 | thm:rivin-concavity-one-tetrahedron | G | No flags. |
| P03 | prop:p-shell-term-ratio | T | Conjunction of ring identities and one integer check (agent). "𝓡 = 3/2 for every pair" fails when F₂ = 0; only the cleared form holds (agent). 354294/16796160 = 27/1280 checks (agent). |
| P04 | prop:s4-s3-half-symmetric-projection | T | **Ambiguous as stated (verified):** the 2/5 share depends on which member of each conjugate pair is taken. With (4), (3,1) and half of (2,2) the weighted dimension is 1 + 3 + 1 = 5 and the S₃-trivial multiplicity 1 + 1 + 0 = 2; with (1⁴), (2,1,1) and half of (2,2) it is again 5 but the multiplicity is 0. The statement should name the members. Lean evaluates a hand-chosen table (agent). |
| P05 | thm:divided-power-exp-log | G | No flags. |
| P06 | thm:feynman-history-vs-spectral-collapse | G | Folded-walk commutation with ρ₍₃₎, ρ₍₂,₁₎ asserted; leg C rebuilt the matrices and every stated product, eigenvalue, det C = [3]_q and trace checks (agent). |
| P07 | prop:cl3-zeta5-pslq-independence | G | **Wrong term (verified):** the commentary calls L(3, χ₅) a "depth-3 period"; a Dirichlet L-value at s = 3 has weight 3 and depth 1. The proposition itself is unaffected. The quoted 0.9557231435… is X = (√5/2)·L(3, χ₅) (agent, checked to 25 digits). |
| P08 | thm:shaped-tetrahedra-qsc-and-nonabelian-stokes | T | **Notation error (verified):** at t = 0 the equation (1 − qt)W_{qt} = q_a(1 − q_a q_b t)W_t reads W₀ = q_a W₀, not "W₀ = q_a W_t" as statement and proof write; likewise at ∞. Either W_t is a fixed value that should be named, or the specialisation is degenerate. The context's `rotate` cites the result's own structure field (agent). |
| P09 | prop:higgs-frobenius-nakayama | G | q^{±2}, 1 called "quantum dimensions"; they are Nakayama weights (agent). |
| P10 | thm:aether-self-duality | G | d and H undefined in the Serre-type remark (agent). |
| P11 | prop:spin-isospin-edge-channel-split | G | No flags. |
| P12 | prop:gravity-trace-equation-dim3 | G | No flags. |
| P13 | thm:weight-decomposition-exists | W | Proves only that a degree-0 projection and its complement are orthogonal idempotents; the torus machinery is not connected (agent). |
| P14 | prop:energy-momentum-relation | T | E² − p²c² = m²c⁴ is algebra from the hypothesis that defines γ (agent). |
| P15 | prop:molien-weight-probability | G | The normalisation identity is cited, not proved in the narrative; it checks for n = 2..7 (agent). |
| P16 | prop:skein-bar-antisymmetry | T | **Proof is one line (verified):** "Direct substitution gives both equalities above", with no computation shown; the corollary that follows is informal. L_± and L₀ are skein diagrams, not elements of H_n(q) (agent). Lean is the negation of the skein hypothesis (agent). |
| P17 | prop:dq-squared | A | Carried by the `ContactOperators` structure fields; no instance shown (agent). The identity holds for any scalars a, b (agent). |
| P18 | prop:pairing-gauge-fluctuation-massless | G | No flags. |
| P19 | prop:graded-trace-residue-split | G | The split holds for every q, not only "generic q" (agent); changing a lift also moves deeper graded terms (agent). |
| P20 | prop:qou-full-tower-uv-and-curved-incompleteness-of-sm27 | W | Conjuncts are mostly trivial ((q⁷)² = q¹⁴, positivity of products); "forbids a fourth generation" and "θ̄ = 0" outrun them (agent, legs B, C, D). y_b/y_τ is called the "top-Yukawa" slope (agent). |

## 4. Owner decisions surfaced

1. **P08**: correct "W₀ = q_a W_t" (and the ∞ case) or name the fixed W_t.
2. **P04**: name the conjugate-pair members the 2/5 share uses.
3. **P07**: "depth-3 period" → "weight-3 period".
4. **P16**: write out the substitution in the proof.
5. **P03, P14, P16, P20, P13**: tautological or padded; candidates for the
   relabel decision already on a card.

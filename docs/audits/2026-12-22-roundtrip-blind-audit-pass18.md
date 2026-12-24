# Round-trip blind audit, pass 18 (2026-12-22)

Bean `qou-da6d` (RT-3, epic `qou-ncxf`). Previous pass:
[pass 17](2026-12-20-roundtrip-blind-audit-pass17.md); method in
[pass 4](2026-12-19-roundtrip-blind-audit-pass4.md) §1.

This pass **records findings and fixes no block.** Restatements, kind changes
and disclosures in §4 are owner decisions.

## 1. Sample

`scripts/roundtrip-blind-sample.py 26 --offset 330`, minus the labels audited
in passes 1 to 17: the first **20** fresh packets (P01 to P20). The eligible
population has grown from 849 to **864** since pass 17, so the sha256 order
shifted; only fresh labels were taken. Cumulative: 365 audited.

Packet defects (sampler, not block): leg A found undefined names or truncated
context in 13 packets; P13's context declares `A` as a bare type with no module
structure; P10, P11 and P14 carry stray docstring text.

Legs C and D were told the photon ruling (fourth term σ₀σ₁⁻¹) and to flag
convention-C Markov parameters. No item uses the photon element (P07 uses
σ₁σ₂⁻¹ only as a Burau matrix). The one pinned Markov parameter (P03) is
z = q³/(q²+1).

## 2. Lean proof class (leg B)

| Class | Count | Blocks |
|---|---|---|
| G | 10 | P02, P05, P09, P10, P11, P13, P17, P18, P19, P20 |
| A | 2 | P08, P16 |
| T | 1 | P06 |
| W | 7 | P01, P03, P04, P07, P12, P14, P15 |

`decide` appears in P01 (two list evaluations) and P10 (one integer
computation). No `sorry`, `axiom`, `native_decide` or explicit `Classical` in
the proof terms shown. Most verdicts rest on cited lemmas the packets do not
show.

## 3. Per-block findings

**verified** = checked against the files by this session; **agent** = blind-leg
finding not yet checked by hand.

| # | Label | Lean | Findings |
|---|---|---|---|
| P01 | prop:framing-spin-orbit-shell-and-yukawa-mirror-coulomb | W | The Mayer–Jensen ladder to 184 has **29** subshells, not 30 (verified by listing 1s½ … 1j15/2; the degeneracies sum to 184). P01 defines ħ_q := q − q⁻¹ locally, which clashes with the aether ħ_q = 1 − q⁻¹ used elsewhere (verified; see P07). A large bundle of ring rewrites under physics names (agent). |
| P02 | prop:categorical-action-unique | G | "Lagrangian endomorphism" is undefined; the proof works for any Φ (agent). |
| P03 | prop:skein-finiteness-bound | W | Two of three conjuncts near-definitional (agent). The boxed inequality holds exactly for A ≥ 5 at q > 1 (agent, legs A and D). |
| P04 | prop:knot-particle-correspondence | W | **Proof gap (verified):** the closures of σ₁ᵏ plus n − 2 trivial strands are T(2,k) ⊔ (n − 2) unknots. For n ≥ 3 these links are split, so every determinant is 0 and "determinants are k" does not separate them. Another invariant is needed (agent: e.g. the Jones polynomial). The second Lean clause is a generic finite-type fact (agent). |
| P05 | thm:staged-surreal-lawvere-cuts | G | Norms 13, 27, 2096, 1332731 recompute (agent, legs C and D). No-morphism step W₀ → W₂ hand-waved; "spanning 2N grades" should be 2N + 1 (agent). |
| P06 | lem:pn-crossing-trace-average | T | Linearity of the trace applied to `hm`; the stand-in for σ⁻¹ is the inverse only under the Hecke relation with q·qi = 1, which is not assumed (agent). |
| P07 | prop:relational-quantum-pressure-gradient | W | Item (f) "2 − [2]_q = −q ħ_q²" holds with the aether ħ_q = 1 − q⁻¹ (−q(1 − q⁻¹)² = −(q − 1)²/q) and is **false** with ħ_q = q − q⁻¹, the meaning P01 gives ħ_q (verified). The block does not define ħ_q. Bundle of 2×2 identities under physics names (agent). |
| P08 | thm:em-spectral-completeness | A | Rests on the `TwoStrand` structure fields; needs q − q⁻¹ a unit (agent). |
| P09 | cor:commutative-chirality-vanishes | G | Trivial once hypothesis (H) is granted (agent). |
| P10 | prop:winding-lattice-norm-form | G | **False sub-claim (verified):** with x = 2m + ℓ, y = ℓ, x and y have equal parity, while x² − 3y² = 1 forces opposite parity. So the Pell level set has no lattice points (m, ℓ), and the units (2 + √3)ⁿ are not lattice geodesics. The bracket is 2(2m² + 2mℓ − ℓ²), the disc-12 form only on an index-2 sublattice (agent). The slope window and the values +4, −2 check (agent). |
| P11 | prop:parity-violation-skein | G | The Lean encodes invariance as proportionality and drops the (q^{½} − q^{−½}) L₀ term; with L₀ kept, the comparison forces c = 1 or q = 1, so the conclusion stands but the derivation is incomplete (agent). |
| P12 | prop:alpha-em-habiro-bar-involution | W | The Lean is a symmetric Laurent polynomial in T with α a free ring element (agent). If α is the measured fine-structure constant, a real α does not give the integral coefficients a Habiro element needs; "Habiro element" overclaims (agent). |
| P13 | cor:finite-connes-forces-trivial-kernel | G | The narrative proof treats φ − ψ as real and ordered; on a complex *-algebra it needs real parts. The commentary states an equivalence of which one direction is proved (agent). |
| P14 | prop:n-equals-1-vacuous-magic | W | Vacuous: no list of two or more positive naturals sums to 1 (agent, legs A, B, D). The block title says so. |
| P15 | prop:sw-classical-jet-exactness | W | `hres` forces the period to 0, so the conclusion says 0 ≠ I(m)/m; `twoPiI` is an arbitrary complex number (agent). |
| P16 | prop:collision-no-metastability | A | Under `IsBottom`, metastability reduces to being a global minimum; reversible moves and E ≥ 0 are used but not stated (agent). |
| P17 | prop:atom-word-unique | G | "Braids with equal Hecke images can close to non-isotopic links" is unsupported: mutants show HOMFLY-PT is not complete, not that B_n → H_n(q) is unfaithful (agent). |
| P18 | prop:integer-stability | G | Closed-form optimum checks (agent). a_C, a_A positivity unstated; "binding energy" names an energy cost (agent). |
| P19 | prop:tritium-qvalue-symbolic | G | Closed form checks (agent). Q = (Σ + δ)·m_e is a declared modelling input; m_e is a free symbol in the statement (agent). |
| P20 | prop:kennelly-stellar-exact | G | Fibre size ≤ 2 asserted (agent). |

## 4. Owner decisions surfaced

1. **ħ_q notation (P01, P07)**: one symbol carries two meanings, q − q⁻¹ and
   1 − q⁻¹; P07's identity is right only for the second. Fix the local
   definition in P01 or rename it.
2. **P10**: the Pell level set has no lattice points; restate the geodesic
   claim in (x, y) coordinates or drop it.
3. **P01**: 30 → 29 subshells.
4. **P04**: replace the determinant argument for distinctness.
5. **P12**: say whether α is a formal parameter; if it is the measured value,
   the "Habiro element" label does not apply.
6. **P14, P15, P06**: vacuous or tautological; relabel as remarks.

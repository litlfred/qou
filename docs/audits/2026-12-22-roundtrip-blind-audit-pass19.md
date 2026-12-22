# Round-trip blind audit, pass 19 (2026-12-22)

Bean `qou-da6d` (RT-3, epic `qou-ncxf`). Previous pass:
[pass 18](2026-12-22-roundtrip-blind-audit-pass18.md); method in
[pass 4](2026-12-19-roundtrip-blind-audit-pass4.md) §1.

This pass **records findings and fixes no block.** Restatements, kind changes
and disclosures in §4 are owner decisions.

## 1. Sample

`scripts/roundtrip-blind-sample.py 28 --offset 350` (population 864), minus the
labels audited in passes 1 to 18: the first **20** fresh packets (P01 to P20).
Cumulative: 385 audited.

Packet defects (sampler, not block): leg A found undefined names in 11 packets;
P10's context is unrelated to its statement; P11's context declares `R` eight
times.

Legs C and D were told the photon ruling (fourth term σ₀σ₁⁻¹), the canonical
z = q³/(q²+1), and that ħ_q normally means 1 − q⁻¹. No item uses the photon
element; every pinned Markov parameter (P06, P11, P12, P19) is canonical.

## 2. Lean proof class (leg B)

| Class | Count | Blocks |
|---|---|---|
| G | 9 | P02, P05, P06, P07, P08, P11, P16, P18, P20 |
| A | 4 | P03, P04, P12, P19 |
| T | 2 | P13, P17 |
| W | 5 | P01, P09, P10, P14, P15 |

`decide` appears only in P02 (four non-zero coordinate checks). No `sorry`,
`axiom`, `native_decide` or explicit `Classical` in the proof terms shown.

## 3. Per-block findings

**verified** = checked against the files by this session; **agent** = blind-leg
finding not yet checked by hand.

| # | Label | Lean | Findings |
|---|---|---|---|
| P01 | lem:vhat-pair-commutation-trace | W | Commutativity of a polynomial ring, linearity and tr 1 = 1 (agent, legs A and B). The proof cites tr_M(σᵢσⱼ) = z² as an "all-pairs" identity; it fails for i = j, where tr(σᵢ²) = hz + 1 (verified), so "all pairs" must mean i ≠ j. |
| P02 | thm:toric-diophantine-stoichiometry | G | Reaction vectors and the ℤ-basis check (agent, leg D). |
| P03 | prop:cyclotomic-orbit-sum-all-depths | A | The ζ and Glaisher values come from an abstract `DirichletEval` whose field `map_dilate` carries the key step; the zero functional satisfies every field; `_hn : 2 ≤ n` is unused (agent). N unquantified; Clausen convention unstated (agent). |
| P04 | prop:plancherel-weight-boundedness | A | "Absolutely convergent for any bounded \|α_k\|" does not follow from bounded stratum sums; it needs finitely many k or summable α_k; conditional on the unified-mass conjecture (agent). Needs split semisimple (agent). |
| P05 | prop:q-laplacian-diagonal-by-degree | G | Twisted Leibniz rule for E, F not stated; spanning shown, independence not (agent). |
| P06 | prop:confinement-lp | G | The sign element has trace 0 at canonical z (agent, legs C and D). |
| P07 | prop:ordering-jet-compatibility | G | Applies Ω¹ (a commutative construction) to a Hecke jet tower; ordering unspecified (agent). |
| P08 | prop:hecke-generator-poly-reduction | G | "Removing the n! wall" overclaims: the chain sum still has f^λ terms (agent). |
| P09 | thm:radial-star-self-consistent-qalpha-and-prolate-wkb | W | Elementary ring identities under physics names; `ProlateFccQuadrupoleWkbClass` unused; the proof is a Lean-like chain with undefined objects (agent). The identities check (agent, legs C and D). |
| P10 | prop:variational-equations | W | Third conjunct restates `hB.Nondegenerate`; "any characteristic" fails in characteristic 2 for a first variation (agent). |
| P11 | prop:branching-identity-isospin-weights | G | "The radical is invisible to every trace" holds only for traces with y₍₁³₎ = 0, that is at the canonical z, not for every Markov trace on H₃ (verified from the block's own text, which derives it from y₍₁³₎ = 0). y₍₂,₁₎ = 1/[2]² checks (agent). |
| P12 | prop:knot-factor-spectral-form | A | Mirror β* undefined; d_λ must be invertible; the closure of β = 1 is an unlink (agent). |
| P13 | prop:chirality-dual-space-derivation | T | The per-crossing factor 1 + s(τ(σ) − τ(σ⁻¹)) is assumed, which makes multiplicativity trivial; crossing patterns come from a table (agent). |
| P14 | prop:lr-coefficient-hecke | W | The branching check compares a hand-entered character table for H₃ ↓ H₂ ⊗ H₁ (agent). |
| P15 | prop:collision-augmented-dirichlet-separation | W | LP duality padded with ℚ arithmetic; weights summing to 1 and ρ_min unstated (agent). |
| P16 | prop:proton-identity-second-mass-functional | G | The proof is mostly Lean lemma names; P₀ = −12 m_e is a declared fitted input and v = Vol(4₁) ≥ 2 a numeric premise (agent). |
| P17 | prop:categorical-connection-exists | T | Kähler differentials need A commutative, unstated (agent). |
| P18 | prop:physical-units-gap-linear | G | Reuses h for q − 1, clashing with h = q − q⁻¹; assumes q ≠ 1 then speaks of q = 1 (agent). |
| P19 | prop:flavor-dressed-mass-from-aether-split | A | **Inconsistent wording (verified):** "exactly determined by" is followed by "+ O((Δm/M_N)²)", and Δm is undefined. "The CODATA neutron–proton mass difference is no longer an input" holds only under the pending flavour-split identification the proof names (agent). M_N is the physical nucleon mass, a scale outside the identity (agent). |
| P20 | prop:moduli-symmetry-d4 | G | The octet is the root set of z⁸ − 7z⁴ + 1; orbit labels garbled (agent). |

## 4. Owner decisions surfaced

1. **P19**: drop "exactly" or the O-term, define Δm, and qualify the CODATA
   sentence by the identification it rests on.
2. **P11**: say "every trace at the canonical z" instead of "every trace".
3. **P04**: the convergence consequence needs summable α_k.
4. **P03, P13**: the content sits in an assumed field or factor; mark them
   conditional.
5. **P01, P09, P10, P14, P15, P17**: tautological or padded; relabel.

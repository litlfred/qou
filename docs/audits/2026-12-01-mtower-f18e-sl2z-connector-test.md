# F18e: the SL₂(ℤ) connector test for τ — it separates the two T(2,6) words, but only by a non-Markov observable

2026-12-01. Owner-chosen lead task, the "SL₂(ℤ) connector test". Owner rule (#10604): formalise first,
no new fitting.
- Lean: `computations/probes/mtower/f18e_sl2z_connector.lean`. lean-direct exit 0, no sorry, standard
  axioms only.
- Its `B₃` and ρ are copied verbatim from `QOU/Observations/ConnectorVol41Chain.lean`.

Probe only. Nothing adopted.

## (1) The lead's numbers, all Lean-verified

Here ρ is σ₀ ↦ R = [[1,1],[0,1]], σ₁ ↦ L⁻¹ = [[1,0],[−1,1]], which is the corpus map.

| Word | ρ | trace | Lean |
|---|---|---|---|
| e = σ₀σ₁σ₀ | [[0,1],[−1,0]] | 0 | `coe_ρ_e` (also corpus) |
| μ = σ₀⁴σ₁⁻¹ | [[5,4],[1,1]] | 6 | `coe_ρ_μ` (also corpus) |
| μe⁻¹ (the connector g) | [[4,−5],[1,−1]] | **3**, conjugate to the cat map RL | `coe_ρ_mu_einv`; corpus `rho_g_isConj_RL` |
| μe | [[−4,5],[−1,1]] = −ρ(μe⁻¹) | **−3** | `coe_ρ_mu_e`, `trace_ρ_mu_e` |
| e² | −I | −2 | `rho_e_sq` |
| K₅ = σ₀⁶σ₁⁻¹; K₅e⁻¹ | [[6,−7],[1,−1]] | **5** (Anosov), not conjugate to RL | `coe_ρ_K5_einv`, `K5_einv_not_isConj_RL` |
| K₇ = σ₀⁵σ₁σ₀; K₇e⁻¹ = σ₀⁴ in B₃ | R⁴ = [[1,4],[0,1]] | 2 (parabolic) | `K7_einv_eq`, `coe_ρ_K7_einv` |
| K₅μ⁻¹ = σ₀² in B₃ | R² | 2 (parabolic) | `K5_muinv_eq` |
| K₇μ⁻¹ | [[−5,21],[−1,4]] | −1 (elliptic) | `trace_ρ_K7_muinv` |

## (2) What the corpus says

- **Lepton words** (owner ruling 2026-11-28): e = σ₀σ₁σ₀ and μ = σ₀⁴σ₁⁻¹.
- **τ ruling** (2026-11-29, "τ is the T(2,6) link class"): τ is the T(2,6) link class. Its two lk-3
  words are exactly σ₀⁶σ₁⁻¹ (= K₅) and σ₀⁵σ₁σ₀ (= K₇).
  - They are stabilisations of σ₀⁶ ∈ B₂ and lie in one Markov class.
  - The Markov-invariant mass takes one value on both.
  - This superseded C0 = σ₀²σ₁⁻¹σ₀σ₁⁻¹. `ConnectorVol41Chain.lean` still carries C0 as `τ`: its C0e⁻¹
    has trace 2 and C0μ⁻¹ has trace 1.
- **Connector rule:** `rem:vol41-from-connector` states the connector as g = μe⁻¹, with e⁻¹ on the
  right. It also proves that e⁻¹μ is conjugate to g, so left versus right does not matter.

## (3) What is and is not implied

- **The map is not "B₃ mod centre".** Two quotients are relevant (standard, cited):
  - The map ρ : B₃ → SL₂(ℤ) is onto, with kernel ⟨Δ⁴⟩ = ⟨e⁴⟩. So SL₂(ℤ) ≅ B₃/⟨Δ⁴⟩ ≅ MCG(T₁,₁), the
    mapping class group of the once-punctured torus.
  - B₃ modulo its whole centre ⟨Δ²⟩ is PSL₂(ℤ). That quotient forgets the sign.
- **The sign matters for which manifold, not for its volume.**
  - ρ(e²) = −I is central, so μe = μe⁻¹·e² maps to −ρ(g), with trace −3.
  - Trace +3 is the class of RL, whose bundle is the figure-eight complement (m004).
  - Trace −3 is −RL, whose bundle is the figure-eight sister (m003, cited). It has the same volume
    2.0299 but is not 4₁.
  - So "e⁻¹ on the right" is what makes the connector land on 4₁ rather than its sister. The left/right
    placement is irrelevant; the inverse is not.
- **The dictionary is cited, not proved.** That ρ is the Birman–Hilden map (braid → punctured-torus
  mapping class) stays cited, as in the corpus.

## (4) Does the test select a τ candidate?

- **The arithmetic separates them.** K₅e⁻¹ is Anosov (trace 5, so its bundle is hyperbolic, cited) and
  not the 4₁ class. K₇e⁻¹ = σ₀⁴ is parabolic (non-hyperbolic bundle, volume 0 under the corpus's C4
  convention). So a rule like "the τ connector must be hyperbolic" would pick K₅.
- **The test does not respect the τ ruling.** K₅ and K₇ are one Markov class, the owner's τ ruling is a
  link class, and the stabilisation ruling (2026-11-30) requires Markov-invariant observables.
  - The conjugacy class of ρ(τe⁻¹) is a B₃-conjugation invariant.
  - It is not invariant under stabilisation: it tells apart two words with the same closure.
  - Under the existing rulings, the connector bundle is therefore not an admissible τ selector.
- **Neither word reproduces the μ pattern.** Neither τe⁻¹ is conjugate to RL (traces 5 and 2, against
  3), and neither τμ⁻¹ is hyperbolic (traces 2 and −1).
- **Verdict:**
  - The test selects K₅ only if a non-Markov observable is admitted, which would be a new choice that
    conflicts with the stabilisation ruling.
  - As things stand it selects nothing, and it shows that the connector picture is word-level, not
    link-level.
  - The same caveat applies to the 4₁ connector itself, whose μ word is fixed by the least-crossing
    ruling.

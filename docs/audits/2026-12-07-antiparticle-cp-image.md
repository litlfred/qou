# The antiparticle as the CP image: what happens to N32, 2026-12-07

Owner card 2026-12-07 16:31Z: the antineutrino is the CP image of the neutrino, dual weights plus mirror. So N8's antineutrino stays `σ₁⁻¹` (framing `−1`), and `def:antiparticle` is to be restated as the CP image. This note answers three questions that ruling raises.

1. Under the CP image (mirror word and dual weights), does every antiparticle still have its particle's mass? In other words, does N32 stay derived?
2. Which blocks cite `#def:antiparticle` or use the Route A "same word" reasoning, and what would each need?
3. A draft of the restated `def:antiparticle`.

**Nothing in any block, the register, any number or `q₀` is changed here.** Every change proposed below needs the owner's card. No measured value enters any statement or proof.

## Short answer

**N32 does not stay derived. It needs its named premise back.** The CP image acts on the mass as the bar involution `q ↦ q⁻¹`, exactly:

$$\mathfrak m(\overline\beta)(q) = \mathfrak m(\beta)(q^{-1})\quad\text{for every three-strand word } \beta,$$

(`AntiparticleCPImageMass.massCP_eq_bar`). The dual weights do not compensate the mirror. On the scalar mass they do nothing (`trace_dual_weight`), so the CP image reads exactly like the mirror. So a particle and its CP image have the same mass if and only if the mass is bar-invariant. That fails on every ledger word whose closure is a chiral oriented link:

- electron: ratio `q⁶`;
- meson: ratio `q⁶`;
- muon and tau: ratios that are not powers of `q`.

At any real `q₀ ≠ ±1` the masses differ. The difference has no other real root. "Every antiparticle has its particle's mass" is then exactly the 2026-12-04 readout rule ("Yes, antiparticles read at 1/q"), which is still in Lean as `InvariantsBeyondMassTrace.AntiparticleReadout` / `antiparticle_mass_eq`. That class applies verbatim to the CP image, because the dual weights are inert on the mass. CPT from physics does not supply it: CPT at fixed `q` is refuted in-corpus (`MarkovTraceSymmetries.cpt_not_trace_preserving`), and the corpus's qCPT (`qcpt_law`) is the same `q ↦ q⁻¹` premise.

## Literature first

- **Mirror image and the link polynomials.** For the mirror image `L*` of an oriented link, the Jones polynomial satisfies `V_{L*}(t) = V_L(t⁻¹)` and the HOMFLY polynomial has `a ↦ a⁻¹` (in some conventions also `z ↦ −z`). Both come from the Hecke-algebra/Ocneanu-trace construction, where the mirror sends `σᵢ ↦ σᵢ⁻¹`, `q ↦ q⁻¹`, and rescales the trace parameter. Sources: Jones, *Hecke algebra representations of braid groups and link polynomials*, Ann. Math. 126 (1987), §4–6; Lickorish, *An Introduction to Knot Theory*, GTM 175 (1997), Prop. 3.7 and Ch. 16; Kassel–Turaev, *Braid Groups*, GTM 247 (2008), §4–5. In-corpus this is `HeckeTemperleyLieb/MarkovTraceSymmetries.lean`: `mirror_law` (the mirror is the parameter change `(a, z) ↦ (−a, z − a)`), `normalised_mirror_law` (`(a, μ) ↦ (−a, μ⁻¹)`), `mirror_not_trace_preserving`, `cpt_not_trace_preserving`, and `qcpt_law`. (The 2026-12-05 attack audit's `mirror_law` exists. It is in `HeckeTemperleyLieb`, not `QOU/MassTheory`.)
- **Chirality.** A link invariant at fixed `q` can separate a chiral link from its mirror. The positive and negative Hopf links have `V = −t^{1/2} − t^{5/2}` and `−t^{−1/2} − t^{−5/2}`. The torus link `T(2,4)` is chiral even unoriented: its Jones polynomial is not symmetric up to a monomial. Sources: Murasugi, *Knot Theory and its Applications* (1996), Ch. 11; Lickorish, Ch. 3.
- **Reshetikhin–Turaev and duals.** In a ribbon category, reversing a component's orientation is the same as colouring it by the dual object. The mirror uses the reversed braiding `c⁻¹`, which for `U_q(sl₂)` is `q ↦ q⁻¹`. Sources: Reshetikhin–Turaev, Comm. Math. Phys. 127 (1990); Turaev, *Quantum Invariants of Knots and 3-Manifolds* (1994), I.2. The dual has the same twist, `θ_{V*} = θ_V` (Bakalov–Kirillov, *Lectures on Tensor Categories and Modular Functors* (2001), Ch. 2). In anyon language: an antiparticle that is only the dual (C) has the particle's topological spin. A parity or time-reversal image is the complex-conjugate, or reverse, theory, with `θ ↦ θ̄` (Kitaev, Ann. Phys. 321 (2006), App. E). This is the literature form of the result below: C (dual weights) is inert on the trace, and P (mirror) is the bar.
- **Bar involution.** The bar involution `q ↦ q⁻¹` of `U_q` and of the Hecke algebra (`T_w ↦ T_{w⁻¹}⁻¹`) is a ring automorphism, not a symmetry at a fixed real `q`. Sources: Lusztig, *Introduction to Quantum Groups* (1993), §1.1 and §4.1; Kazhdan–Lusztig, Invent. Math. 53 (1979).
- **CPT.** Equal particle and antiparticle masses follow from the CPT theorem for a local, Lorentz-covariant Wightman QFT. Sources: Lüders 1954; Pauli 1955; Jost 1957; Streater–Wightman, *PCT, Spin and Statistics, and All That* (1964), §4.3; Weinberg, *The Quantum Theory of Fields* I, §5.8; Greenberg, PRL 89 (2002) 231602. None of those hypotheses are available for a braid-word mass at a real `q`. So in this paper CPT cannot be cited as a theorem for mass equality. It must be proved or named.

## Q1. The mass under the mirror, the dual weights, and both

**Setting.** This is the production mass of `def:mass-identity` on three strands: the framing-corrected weighted trace

$$\mathfrak m(\beta) = q^{-2w(\beta)}\,\mathrm{tr}\big(K^{\otimes 3}\rho(\beta)\big),\qquad K = \mathrm{diag}(q, q^{-1}),$$

where `ρ` is the Jimbo check-`R` representation on `V^{⊗3}` and `w` is the writhe. It agrees with `InvariantsBeyondMassTrace.mass3` (`mass3_spin_split`: `[4]q^{−w} + [2]q^{−2w} tr ρ₍₂,₁₎`). The sympy check below reproduces `mass3_electron`.

### What each operation does (Lean, over any commutative ring with `q·qi = 1`)

`folio/quantum-observable-universe/lean/QOU/StandardModel/AntiparticleCPImageMass.lean`. Let `J` reverse every weight line (index `↦ 7 − index`).

| Operation | Weighted trace | Mass | Lean |
|---|---|---|---|
| dual weights only (Route A) | unchanged | unchanged | `trace_dual_weight` (existing), `mass_dual_eq` |
| mirror only | bar image | bar image | `trace_mirror_bar`, `mass_mirror_eq_bar` (no hypothesis on `q`) |
| **both (CP image)** | **bar image** | **bar image** | `trace_cp_bar`, `massCP_eq_bar` |
| CP image, sector `k` | sector `3 − k` of the CP image = bar image of the particle's sector `3 − k` | | `trace_cp_sector_bar` |
| criterion | | `m(CP β) = m(β)` ⟺ `m(β)` bar-invariant | `massCP_eq_iff` |

*Proof idea.* `J ρ_q(σᵢ⁻¹) J = ρ_{q⁻¹}(σᵢ)` and `J K_q J = K_{q⁻¹}`, checked entry by entry (`cj_g0inv`, `cj_g1inv`, `cj_Kp`). So the weighted trace of the mirror word is the same polynomial in `(q, qi)` with `q` and `qi` exchanged. That is the bar involution. The mirror also negates the writhe, so the framing factor `q^{−2w}` goes to its bar. The dual weights change nothing (`trace_dual_weight`), so they cannot undo the bar. On the sector traces the dual weights do act, sending `k ↦ 3 − k`, but the same line reversal `J` that makes the bar also sends `k ↦ 3 − k`, so the two only relabel sectors.

**Is the mass bar-invariant at real `q₀`?** Not in general. The mass is a Laurent polynomial, and `m(q₀) = m(q₀⁻¹)` holds identically only when the closure's invariant is symmetric. That is the case for amphichiral closures. It fails for chiral oriented ones.

### The ledger words (exact, sympy over `ℚ(q)`)

Here `m` is the particle's mass, `m_CP` the CP image's mass (mirror word, its own framing correction, dual weights), and `bar` is `q ↦ q⁻¹`.

| Word | `m(β)` | `m_CP` | `m_CP = bar m`? | `m_CP = m`? | Real roots of the numerator of `m_CP − m` |
|---|---|---|---|---|---|
| neutrino `σ₁ ∈ B₂` | `(q²+1)/q` | same | yes | **yes** | — |
| meson `σ₀² ∈ B₂` | `(q²+1)(q⁴+1)/q⁶` | `(q²+1)(q⁴+1)` | yes | **no**, ratio `q⁶` | `±1` |
| meson `σ₀² ∈ B₃` | `(q²+1)²(q⁴+1)/q⁷` | `(q²+1)²(q⁴+1)/q` | yes | **no**, ratio `q⁶` | `±1` |
| electron `σ₀σ₁σ₀` | `(q²+1)(q⁴+1)/q⁶` | `(q²+1)(q⁴+1)` | yes | **no**, ratio `q⁶` | `±1` |
| muon `σ₀⁴σ₁⁻¹` | `(q²+1)(q⁸+q⁴−q²+1)/q¹²` | `q²(q²+1)(q⁸−q⁶+q⁴+1)` | yes | **no**, ratio `q¹⁴(q⁸−q⁶+q⁴+1)/(q⁸+q⁴−q²+1)` | `±1` |
| tau `σ₀⁶σ₁⁻¹` | `(q²+1)(q⁴+1)(q⁸−q²+1)/q¹⁸` | `q⁴(q²+1)(q⁴+1)(q⁸−q⁶+1)` | yes | **no**, ratio `q²²(q⁸−q⁶+1)/(q⁸−q²+1)` | `±1` |
| tau′ `σ₀⁵σ₁σ₀` | same as tau | same as tau | yes | **no** | `±1` |
| photon vertex `σ₀σ₁⁻¹` | `(q²+1)/q` | same | yes | **yes** | — |
| photon terms `σ₀`, `σ₁`, `1` | `[2]²`, `[2]²`, `[2]³` | same | yes | **yes** | — |
| Borromean `(σ₀σ₁⁻¹)³` | `−(q²+1)(q¹²−3q¹⁰+2q⁸−4q⁶+2q⁴−3q²+1)/q⁷` | same | yes | **yes** | — |
| `4₁ = (σ₀σ₁⁻¹)²` | `(q²+1)(q⁸−q⁶+q⁴−q²+1)/q⁵` | same | yes | **yes** | — |

In Lean:

- `electron_cp_ratio`: `m_CP(e) = q⁶ m(e)`.
- `electron_cp_ne`: in a domain, with the named field hypotheses `q⁶ ≠ 1` and `m(e) ≠ 0`, `m_CP(e) ≠ m(e)`.
- `muon_cp_values`: the two closed forms of the muon row.

The muon's ratio is not a monomial, so the mismatch is not a framing artefact: no normalisation `c^{w}` removes it. The electron's ratio `q⁶` alone could be absorbed by a writhe factor, but only by one that breaks Markov invariance.

**The photon `1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹`.** Every term closes to an amphichiral link: the three-component unlink, the two-component unlink, or the unknot. So, term by term, the CP image of the photon has the photon's mass, provided the coefficients `φ` are untouched by CP or are themselves bar-invariant. This agrees with `vertex_isConj_mirror` (`PhotonVertexConjugacyGauge`): the photon is its own antiparticle. The proton pin `q₀` is unaffected, because the Borromean word is bar-invariant.

**Can the mass be bar-invariant at `q₀` by accident?** No. For every chiral row, the numerator of `m_CP − m` has only `±1` as real roots, so equality fails at every real `q₀ ≠ ±1`, whatever `q₀` is. That is the regime the corpus uses (`q₀ > 1`). On the unit circle `|q| = 1`, the bar is complex conjugation and `|m|` would agree. That would change the `q` regime, which is not on the table.

### Verdict on Q1

- **Derived (theorem):** the CP image acts on the mass as the bar involution (`massCP_eq_bar`), for every three-strand word, as an identity over `ℤ[q, q⁻¹]`. The CP image of an amphichiral word (neutrino, photon terms, vertex, Borromean proton, `4₁`) has the particle's mass outright.
- **Not derivable:** "every antiparticle has its particle's mass" at a fixed real `q₀`. The exact obstruction is chirality of the closure. The electron, meson, muon and tau closures are chiral oriented links, so `m(β)(q₀⁻¹) ≠ m(β)(q₀)` (`electron_cp_ne`, `muon_cp_values`). The dual weights cannot help, because they are inert on the mass (`mass_dual_eq`).
- **What is needed:** the readout of the antiparticle at `q⁻¹`, which is N32 as the owner tapped it on 2026-12-04 (`AntiparticleReadout`). With it, `m_obs(CP β) = m(CP β)(q₀⁻¹) = m(β)(q₀)` by the bar law, and pair creation at `2m_e` holds. CPT cannot stand in for it (see the literature section and `cpt_not_trace_preserving`).

**Owner question (for a card).**

- **(A) Reinstate N32 as a named readout rule** (register 20 → 21). The Lean class `AntiparticleReadout` applies as it is: its `mirror` is the word part of the CP image, and `mass3` does not see the weights. **Recommended:** it states the premise where it is used, and the owner has already approved its content (2026-12-04).
- **(B) Put the `q⁻¹` readout inside `def:antiparticle`.** The antiparticle would be the full bar image (mirror word, dual weights, and the value read at `q⁻¹`), the qCPT of `qcpt_law`. The register count stays at 20, but the premise only moves into a definition. Critical distance: this is a relabelling, not a derivation, and the register text would have to say so.

If nothing is decided, the register and `def:antiparticle-mass-readout` keep claiming "N32 derived". After the CP restatement that claim is false.

## Q2. Sites (do not edit; proposals only)

**Counts.** 34 `.md` blocks cite `#def:antiparticle`; 12 `.ts` blocks list `def:antiparticle` in `uses` (all among the 34 or the definition itself). The same-word or Route A reasoning also appears in 5 non-citing content blocks. A grep found 21 non-citing hits; the other 16 are an unrelated "Route A" or a literal "same word". There are also 3 Lean sites.

Of the 34 citing blocks:

- 3 need no change;
- 5 need a wording-only change;
- **26 need a real change**: the claim "the antiparticle keeps the word / closure / chirality" is false under the CP image, or the mass and energy reading moves.

### Citing blocks (34)

| # | Block | Change? | Proposed one-line change |
|---|---|---|---|
| 1 | `appendix-knot-periodic-table/particle-nf-table` | **real** | `e⁺` row = mirror NF `σ₀⁻¹σ₁⁻¹σ₀⁻¹` with dual weights. The `e⁻_T` row is the positron's word, not a separate particle. |
| 2 | `appendix-mass-binding-algorithms/tm-notation-table3-data` | **real** | The mirror-closure column is the antiparticle's closure (with dual weights). Drop "the antiparticle keeps the closure". |
| 3 | `appendix-standard-model/lepton-word-gauge-ledger` | **real** | The antilepton is the mirror word with dual weights. Its mass at fixed `q` is `bar M(τ)`, and equality is N32. |
| 4 | `braids-and-knots/knot-notation-convention` | **real** | Mirror reflection sends a lepton to its antilepton's word (P part of CP). The time-reversal reading of the mirror is retired. |
| 5 | `introduction/intro-named-choices` | **real** | N32 row: "Derived" → named readout (option A) or a clause of `def:antiparticle` (option B). Remove "former N32 … no choice" from the derived list. N9 row: "crossing reversal is time reversal" → "the antiparticle is the CP image". |
| 6 | `knots-particles-confinement/categorical-meson` | **real** | `π⁻ = σ₀⁻²` with weights `(d, ū)`. Delete "the mirror word `σ₀⁻²` is the time reversal, not the other charge". |
| 7 | `knots-particles-confinement/categorical-proton` | wording | "The antiproton is the mirror word with dual weights; the Borromean word is conjugate to its mirror (`borromean_isConj_mirror`), so its class is the proton's." |
| 8 | `knots-particles-confinement/knot-particle-dictionary` | wording | "Reversing crossings is time reversal" → "is the P part of the antiparticle map". A quark strand has no self-crossing, so the dual weight is the whole difference. |
| 9 | `knots-particles-confinement/lepton` | none | "Or the antiparticle of one of these" is definition-agnostic. Side issue: the neutrino is written as "the empty word on one strand" while N8 has `σ₁ ∈ B₂`. |
| 10 | `knots-particles-confinement/pion` | **real** | `π⁻` is `σ₀⁻²` with dual weights, linking number `−1`. Delete "time-reversed pion". |
| 11 | `knots-particles-confinement/up-quark-properties` | **real** | "Two markers": crossing orientation marks handedness (P), not the direction of time. The antiparticle mirrors the orientation and dualises the whole weight. |
| 12 | `knots-particles-confinement/up-quark` | none | One strand: the dual weight is the antiquark, and "crossing signs fixed by the word" still holds. |
| 13 | `knots-particles-confinement/w-boson` | **real** | `W⁻ = σ₀⁻⁴` with dual weights. Delete "time-reversed `W⁺`". |
| 14 | `mass-endomorphism/antiparticle-mass-readout` | **real** | Restore the readout as named (A) or definitional (B). Replace "under Route A it is derived" with the bar law `massCP_eq_bar`. |
| 15 | `mass-theory/breit-wheeler-vertex` | **real** | The positron's word is the mirror word. The Hecke computation must supply both `σ₀σ₁σ₀` and its mirror, and the weights decide the charges. |
| 16 | `notation/definition-index` | none | Only the Lean ref, if `Particles.antiparticle` is renamed or changed. |
| 17 | `nuclear-interactions/intro-pair-production-anyon` | **real** | The bar conjugate `σ₀⁻¹σ₁⁻¹σ₀⁻¹` is now the positron's word. What stays open is only whether the fixed point produces the dual weights. |
| 18 | `nuclear-interactions/p-from-braid-mirror` | **real** | "It is not parity" is false under CP: the mirror is the P part. This resolves open item 2 of the Route A sweep in favour of P. Keep the `q ↦ q⁻¹` caveat (`mirror_law`). |
| 19 | `nuclear-interactions/two-photon-pair-production` | **real** (favourable) | The bar-paired step gives `e⁻ ⊔ (mirror word)`, which is `e⁻e⁺` up to the weights. The pair has writhe `3 − 3 = 0`, matching the writhe-0 source. The Route A "writhe +6" problem goes away. |
| 20 | `observations/breit-wheeler-pair-creation-intro` | **real** | "One braid word carried twice" → a word and its mirror, positive and negative Hopf link, with dual weights. |
| 21 | `observations/building-block-knots` | **real** | Table 4: the mirror column is the antiparticle's knot again. Drop "adds no new knot". |
| 22 | `observations/complex-chirality-rotation` | **real** | `θ` again separates a particle from its antiparticle (modulo weights). Remove the parenthesis. |
| 23 | `observations/cp-violation-spectral-form` | wording | Crossing reversal is the word part of CP. The `δ_CP` algebra compares a word with its CP image again. |
| 24 | `observations/pair-creation-energy` | **real** | At fixed `q`, `E_cross(e⁺) = −3/q` (the mirror). Equality with `e⁻` needs the N32 readout, and the threshold sentence must cite it. |
| 25 | `predicted-spectra/antineutrino-knot` | wording | "Keeps the word" → the antineutrino is the mirror `σ₁⁻¹` (framing `−1`) with dual weight. Its mass equals the neutrino's because the unknot is amphichiral. |
| 26 | `predicted-spectra/antiparticle-crossing-reversal-proof` | **real** | Item 3 stands. Restate the final sentence: the antiparticle map is the mirror plus dual weights, not a separate operation from the mirror. |
| 27 | `predicted-spectra/antiparticle-crossing-reversal` | **real** | The proposition's title claim holds again for the word part. Rewrite "the mirror word is the time-reversed electron" → "the positron's word". |
| 28 | `predicted-spectra/beta-decay-skein-properties` | **real** | `Z/2` table: the involution sends `e⁻`'s word to `e⁺`'s word, and the dual weights complete C. |
| 29 | `predicted-spectra/breit-wheeler-pair-production` | **real** | `e⁺ = (σ₀⁻¹σ₁⁻¹σ₀⁻¹; −λ)`, closure the negative Hopf link. Redo the lepton channel of `γ(φ)γ(ψ)` for the mirror word. |
| 30 | `predicted-spectra/chirality-trefoil-electron-positron` | **real** | The positron has the opposite chirality (negative Hopf link, writhe `−3`, `lk = −1`). The block's original reading returns. |
| 31 | `predicted-spectra/lepton-number-categorical-properties` | **real** | "The antiparticle does not move the word" is false. The word now separates `ℓ` from `ℓ̄` via orientation. The separate `L = sign(w)` refutation still stands. |
| 32 | `predicted-spectra/linking-relations-table` | wording | A global crossing change is the word part of the antiparticle (P), not time reversal. |
| 33 | `predicted-spectra/parity-violation-skein-interpretation` | **real** | The involution plus the dual weights is CP by definition. "Needs the weight dualisation added by hand" → "the dual weights are the C part of `def:antiparticle`". |
| 34 | `predicted-spectra/positron-knot` | **real** | Definition: `e⁺ = (σ₀⁻¹σ₁⁻¹σ₀⁻¹; dual weights)`, closure the negative Hopf link. Its mass equals the electron's only via N32. |

### Non-citing blocks with the same-word reasoning (5)

| Block | Change? | Proposed change |
|---|---|---|
| `knots-particles-confinement/antiparticle` | **real** | The restatement in Q3. Separately, the current `.md` has its first and second sentences duplicated in two versions, a merge artefact: lines 1–2 and 8–9. |
| `appendix-knot-periodic-table/particle-nf-table-table-data` | **real** | `e⁺` row: word `σ₀⁻¹σ₁⁻¹σ₀⁻¹` (dual weights) and the mirror NF values. |
| `appendix-knot-periodic-table/hecke-operations-table1-data` | **real** | Relabel "time-reversed electron" → "positron word (with dual weights)". |
| `observations/building-block-knots-table4-data` | wording | `p`/`n` rows unchanged (conjugate to mirror); lepton rows: the mirror is the antiparticle. |
| `knots-particles-confinement/down-quark` | none | One strand, "antiquark carries the dual weight" is still right. |

### Lean sites

- `QOU/StandardModel/Particles/Words.lean`: `antiparticle` keeps the word. Under CP it should be `⟨crossingReversal x.word, fun i => -x.weight i⟩`. Then `writhe_antiparticle` becomes `= −writhe`, and `components_antiparticle` survives only as "same number of components". Both are false as stated.
- `QOU/StandardModel/AntiparticleDualWeightTrace.lean`: its theorems stay true. Its "Consequence for the register" paragraph (N32 retired) does not hold for the CP image.
- The PR #11788 renames (`electronTimeReversed` in seven files): the mirror word is again the positron's word, with dual weights. The names would mislead.

## Q3. Draft restatement of `def:antiparticle` (for the owner; not applied)

> The **antiparticle** of a particle word $w \in B_n$ whose strands carry weights $\lambda_1, \dots, \lambda_n$ of the fibre $V$ is its CP image: the mirror word $w^{\sigma}$, obtained by reversing every crossing, $\sigma_i^{\varepsilon} \mapsto \sigma_i^{-\varepsilon}$ with the letters kept in order, with every strand weight replaced by its dual, $\lambda_i \mapsto -\lambda_i$. Here $\lambda_i$ is the whole weight of the strand, so $T_3$, the baryon number $B$ and the hypercharge $Y$ all change sign:
>
> $$\overline{(w;\, \lambda_1, \dots, \lambda_n)} = (w^{\sigma};\, -\lambda_1, \dots, -\lambda_n).$$
>
> The map is an involution. The dual weights are charge conjugation: charge, which is read from the strand weights, changes sign. The mirror is parity. It negates the writhe and the framing of every closure component, so the antineutrino is $\sigma_1^{-1}$ with framing $-1$ ([named choices](#sec:introduction-named-choices), N8), and the sign of the framing is the helicity. Time reversal is the reversal of the word, which leaves every Markov trace unchanged. A word whose closure is chiral has an antiparticle with the mirror closure: the [positron](#def:positron-knot) is $\sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1}$ with the dual weights, and it closes to the negative Hopf link. A word conjugate to its mirror keeps its class. The [Borromean word](#def:categorical-proton) $(\sigma_0\sigma_1^{-1})^3$ and the photon vertex $\sigma_0\sigma_1^{-1}$ are such words, so the antiproton differs from the proton only by its weights.
>
> On the mass the antiparticle acts as $q \mapsto q^{-1}$: $\mathfrak m(\bar\beta)(q) = \mathfrak m(\beta)(q^{-1})$ for every three-strand word, and the dual weights leave the mass unchanged. That an antiparticle has its particle's mass is therefore the [antiparticle mass readout](#def:antiparticle-mass-readout), not a consequence of this definition.

The proposed `lean.ref` is a CP version of `QOU.StandardModel.Particles.antiparticle` (see Lean sites). The last paragraph would cite `QOU.StandardModel.AntiparticleCPImageMass.massCP_eq_bar`. Under option (B) above, its last sentence would instead read: "the antiparticle's value is read at $q^{-1}$, so it has its particle's mass".

## Reproduction

The Lean file was compiled lean-direct against the restored `qou-v4-24-0` oleans in `/tmp/leanws/root`. `AntiparticleDualWeightTrace` was compiled first into a private output directory `<out>`:

```
cd folio/quantum-observable-universe/lean
LEAN_NUM_THREADS=1 LEAN_PATH=<out>:<packages>/*/.lake/build/lib/lean nice -n 19 lean -j1 \
  QOU/StandardModel/AntiparticleDualWeightTrace.lean -o <out>/QOU/StandardModel/AntiparticleDualWeightTrace.olean   # exit 0
LEAN_NUM_THREADS=1 LEAN_PATH=<out>:<packages>/*/.lake/build/lib/lean nice -n 19 lean -j1 \
  QOU/StandardModel/AntiparticleCPImageMass.lean -o <out>/QOU/StandardModel/AntiparticleCPImageMass.olean          # exit 0
```

The second command exits 0, with linter warnings only. `#print axioms` on `massCP_eq_bar`, `trace_cp_sector_bar`, `electron_cp_ne` and `muon_cp_values` gives `[propext, Classical.choice, Quot.sound]`. There is no `sorry` and no `axiom`.

Exact sympy check (sympy 1.14, rationals only), whose output is the Q1 table:

```python
import sympy as sp
q = sp.symbols('q', positive=True); qi = 1/q
def kron(*ms):
    r = ms[0]
    for m in ms[1:]: r = sp.kronecker_product(r, m)
    return r
I2 = sp.eye(2)
c = sp.Matrix([[q,0,0,0],[0,0,1,0],[0,1,q-qi,0],[0,0,0,q]])   # Jimbo check-R (Kassel VIII.1)
ci = sp.simplify(c.inv()); K = sp.diag(q, qi)
def rho(n, w):
    M = sp.eye(2**n)
    for i, b in w:
        f = [I2]*i + [c if b else ci] + [I2]*(n-2-i)
        M = M * (kron(*f) if n > 2 else f[0])
    return M
def mass(n, w, dual=False):
    Kn = kron(*[K.inv() if dual else K]*n) if n > 1 else K
    wr = sum(1 if b else -1 for _, b in w)
    return sp.factor(sp.simplify(q**(-2*wr) * (Kn*rho(n, w)).trace()))
mirror = lambda w: [(i, not b) for i, b in w]
bar = lambda e: sp.factor(e.subs(q, 1/q))
e = [(0,True),(1,True),(0,True)]
m, mcp = mass(3, e), mass(3, mirror(e), dual=True)
assert sp.simplify(mcp - bar(m)) == 0 and sp.simplify(mcp/m - q**6) == 0
```

## Side findings

- `MarkovTraceSymmetries` already reads the mirror as P and word reversal as T (`markov_reverse`, proved trace-preserving). That is the reading the CP image needs. The Route A corpus reads the mirror as T, so those sentences (rows 4, 8, 11, 18, 32 above) must move to P together.
- Under the CP image, the pair `e⁻e⁺` has writhe `0`, which matches the photon source (row 19). That removes the main defect the Route A sweep found in `two-photon-pair-production`.
- The ledger framing pattern (`muon_restrict_12`, `tau_restrict_12` carry `σ₁⁻¹`) now reads as "the muon and tau words contain an antineutrino-word component". That needs its own sentence in N5.

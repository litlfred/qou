# The integer 12 in the proton identity: what is known and what is missing

Gap 13 in the pipeline-gap ranking of 2026-12-24. Status: **not derived**. Nothing in the paper changes here, and no number moves.

The identity, from `conj:proton-borromean-assembly`, is

    m_p / m_e = 2 · Vol(4_1) · F_Bor(q) / ħ_q²  −  12,     F_Bor(q) = |tr_M(β_Bor)| · [3]_q! / q³,

with β_Bor = V³ and V = σ₁σ₂⁻¹. This identity is the q₀ calibration. The constant 12 is labelled *Selected* in `prop:proton-identity-second-mass-functional`.

## 1. Four readings, and all four give 12 on β_Bor

| Reading | Formula | Value on β_Bor |
|---|---|---|
| Assembly law (the stated hypothesis) | dim V_(2,1) · \|S₃\| | 2 · 6 |
| Classical limit of the trace factor | 2 · F_Bor(1) | 2 · [3]₁! · tr(identity) = 2 · 6 |
| Word length | 2 · (number of crossings of V³) | 2 · 6 |
| Ideal tetrahedra | N_tet of the mapping torus of β_Bor (the closure with its braid axis) | 12 |

F_Bor(1) = 6 because (s₁s₂)³ = 1 in S₃, so the trace at q = 1 is that of the identity.

**Checked with SnapPy 3.3.2 on 2026-12-24.**
- The closure of V³ together with its axis is `otet12_00009` (also `L12n2208`). It has 4 cusps and volume 12.1792992770 = 12 v₃ = 6 · Vol(4_1).
- SnapPy triangulates it with 12 tetrahedra, every one with the regular shape e^{iπ/3}.
- Volume 12 v₃ forces at least 12 ideal tetrahedra, so the regular decomposition is minimal.
- The axis manifold of V alone is `m203` (also `6^2_2`): 4 regular tetrahedra. `otet12_00009` is a 3-fold cyclic cover of `m203`.
- Neither one covers the figure-eight complement `m004`: SnapPy finds no cover of degree 2 or 6.

On the tetrahedra reading the identity is the same as

    m_p / m_e = N_tet · ( v₃ · F_Bor(q) / (3 ħ_q²) − 1 ),     N_tet = 12,

an exact rewriting, since Vol(4_1) = 2 v₃. Each regular tetrahedron would then carry the same term, and the "−1" would be one electron vacuum for each tetrahedron. This is a reading, not a derivation.

## 2. Why the proton cannot decide between them

All four readings agree on the one word that is calibrated. A shift of the integer moves q₀ (d ln α⁻¹ / d ln q ≈ 6.84 at q₀), so the proton row cannot test the constant. That is already recorded in the block.

## 3. The muon test: each reading, applied uniformly, fails

The lepton relation m_μ/m_e = Vol(4_1) / ħ_q² has **no** constant, and it already misses CODATA 2022 by only 211 ppb at the proton pin. If any of the readings is applied to the figure-eight knot in the same way, it predicts a constant of order one:

- **Tetrahedra:** the complement of 4_1 is 2 regular ideal tetrahedra, giving −2.
- **Classical trace:** a single-word trace with value 1 at q = 1 gives −1 or −2.
- **Word length:** the figure-eight is the closure of (σ₁σ₂⁻¹)² (4 crossings), giving −8. (The closure of σ₁σ₂⁻¹ alone is the unknot.)

Each of these is a shift of 0.5 % to 4 % in m_μ/m_e, about 10⁴ times the measured miss. So every reading needs a rule for which words get the constant. The only such rule on record ("braid words with an axis") is stated without derivation.

## 4. What a derivation would need

1. **A derived assembly law.** The linear law m_p = dim V_(2,1) · (m_μ F_Bor − |S₃| m_e) is the hypothesis of the conjecture. Deriving it would derive the 12.
2. **Or a state-sum mass functional on the ideal triangulation.** It must give each regular ideal tetrahedron of a braid-axis mapping torus a constant −m_e, and give the figure-eight complement none. That second requirement is the hard part: both manifolds are built from the same regular tetrahedron. A candidate must explain the difference, for example through the axis cusp or the fibration over S¹ by a disk with 3 punctures.
3. **A second calibrated word on which the readings differ.** Words of the form Vⁿ separate them: N_tet = 4n, there are 2n crossings, and the trace at q = 1 is that of a 3-cycle unless 3 divides n. No such word is a measured particle in the paper today.

Until one of these exists, the 12 remains a Selected integer, and it should stay labelled as one.

## 5. Literature checked

The tetrahedra and covering facts come from SnapPy (Culler, Dunfield, Goerner, Weeks) and its census, and the volume bound from the maximality of the regular ideal tetrahedron (Haagerup–Munkholm). The corpus readings are in `prop:proton-identity-second-mass-functional`, `conj:proton-borromean-assembly`, `observations/mu-p-residual-two-readings.md` and `observations/epistemic-status-of-calibrations.md`.

To reproduce:

    python3 -c "import snappy; M=snappy.Manifold('Braid:[1,-2,1,-2,1,-2]'); print(M.identify(), M.volume(), M.num_tetrahedra(), set(M.tetrahedra_shapes('rect')))"

## 6. Follow-up (2026-12-24): the q-analogue route is ruled out

A preregistered probe is in `computations/proton_twelve/` (prereg, probe, witness and result). It asks which constant c\* would make the proton identity and the lepton relation hold together. With the CODATA 2022 ratios, **c\* = 11.999552 ± 0.000047**.

- Every O(ħ_q²) deformation of 12 that was tried, namely 2[3]_q!, 2[3]_q!/q³, 2F_Bor(q) and 4[3]_q, misses c\* by between 3,700 and 65,000 σ.
- The constant is therefore an exact integer to 37 ppm. A derivation has to count something (a group order, crossings or tetrahedra); a quantum dimension is ruled out.
- 12 itself sits 9.5 σ above c\*. That is the known muon-side residual, so it belongs to the pole term or to the lepton relation, not to the constant.

## 7. The counting route cannot be closed by search

Integer invariants, from SnapPy 3.3.2:

| Manifold | Cusps | Regular tetrahedra | H₁ | Symmetry group order |
|---|---|---|---|---|
| figure-eight complement `m004` (muon) | 1 | 2 | Z | 8 |
| Borromean braid with its axis `otet12_00009` (proton) | 4 | 12 | Z⁴ | 48 |

Only two values are fixed: the constant is 12 for the proton and 0 for the muon. Many simple combinations of these invariants give that pair, for example N_tet·(cusps − 1)/3. Picking one would be a fit to two numbers, which the calibration rule forbids. So the counting route needs a structural derivation of the assembly law, m_p = dim V_(2,1)·(m_μ F_Bor − |S₃| m_e): a reason why a three-strand Hecke trace carries a vacuum of |S₃| electron masses while the figure-eight term carries none. An enumeration cannot supply that reason. That derivation is the open item that remains.

## 8. Toward a structural derivation: one obstruction and one candidate premise

> **Guesswork, not a derivation.** litlfred, 2026-12-24 07:39 UTC: "I don't understand where you are guessing terms from. This all seems haphazard of looking for where to fix terms, finding new ones etc. Rather this all should be derived. You are not starting from first principles." Sections 8 and 9 searched for a term that gives 12 instead of deriving one from the postulates. They are kept as a record of what was tried. Nothing in them is a result, and κ is not a premise of the paper. The derivation from first principles is the subject of the first-principles chain; on the mass link, the paper's trace definition of mass is regular at q = 1, and the action definition has a double pole only if the rest momentum vanishes to exactly order ħ², which nothing fixes.

Facts used (SnapPy 3.3.2, Rolfsen, Kassel–Turaev):
- The figure-eight knot is the closure of the 3-braid (σ₁σ₂⁻¹)², with 1 component (`m004`).
- The Borromean rings are the closure of the pure 3-braid (σ₁σ₂⁻¹)³, with 3 components (`L6a4`).
- Both have braid index 3.
- β_Bor lies in the pure braid group P₃ = ker(B₃ → S₃), as `borromean-pure-braid-uniqueness-and-neutron-orientation` records.

**Obstruction 1 (strand-count readings).** A vacuum term that depends on the word only through its braid index n, or through the algebra H_n(q) it lives in, cannot separate the two words. Such terms include |S_n| = n!, dim H_n = n!, [n]_q! and n. Both braid indices are 3, so any such term gives the muon's minimal braid the same value as the proton's. The lepton relation has no constant, and it misses by only 211 ppb (§3). So strand-count readings are ruled out, whatever the q-dependence.

**Obstruction 2 (q-deformed readings).** By §6, the constant is q-independent to 37 ppm. The vacuum therefore cannot be a trace evaluated in H_3(q) at generic q. It has to depend on β only through a q = 1 shadow, that is, through the image of β in S₃.

**Candidate premise (the regular character of the permutation).** The q = 1 shadow of β is its permutation π_β ∈ S₃. Take the character of the regular representation of S_n at that permutation:

    κ(β) = χ_reg(π_β) = n! if π_β = 1 (the closure has n components), and 0 otherwise.

- It is an exact, q-independent integer.
- For β_Bor, which is pure, κ = |S₃| = 6, and dim V_(2,1) · κ = 12.
- For the figure-eight, every braid presentation on n ≥ 2 strands has a one-component closure. So π_β is an n-cycle, never 1, and κ = 0 in every presentation. The muon gets no constant, as the lepton relation requires.
- On these two words it is the |S₃| reading of the assembly law, together with a rule for which words get it, and that rule now comes from the algebra rather than from "has a braid axis".

**What is still missing, stated exactly.**
1. *A derivation that the electron vacuum of a closed braid is m_e · χ_reg(π_β).* That is, the vacuum is the regular trace of the classical (q = 1) image of the braid, while the volume term carries the q-dressed Markov trace. Nothing in the present premises produces a regular-representation trace in the mass functional. This is the open premise.
2. *Markov invariance.* κ is not invariant under Markov stabilisation. Stabilising the Borromean braid to four strands makes π_β a non-identity permutation and gives κ = 0. So κ must be evaluated at the braid index, or replaced by a link invariant that agrees with it there; for example n! · [the closure has n = braid-index components]. A derivation has to say which one, and why.
3. *No second test.* κ is fixed by the same two words that define the gap. It becomes a prediction only on a third particle word that is a closed braid: zero for any knot, and n! for a pure braid on n strands at its braid index.

Until premise 1 is derived, κ is a stated hypothesis, and the 12 stays Selected. Putting κ into the paper needs an owner card.

## 9. Checks of κ = χ_reg(π_β) on words other than the proton and the muon

> **Guesswork, continued.** This section tests the guessed κ of section 8; the label above applies here too.

Particle words are the paper's own (`particles-defined/`, `knot-particle-dictionary`, `lepton-ladder-relation`). κ counts n! when the word's permutation is the identity, and 0 otherwise.

| Particle | Word | Permutation | κ | Mass law in the paper | Consistent? |
|---|---|---|---|---|---|
| electron | σ₀σ₁σ₀ ∈ B₃ | transposition | 0 | the unit | yes |
| muon (ladder word) | σ₀⁴σ₁⁻¹ ∈ B₃ | transposition | 0 | no constant | yes |
| tau | σ₀⁶σ₁⁻¹ ∈ B₃ | transposition | 0 | Koide resolvent, no constant | yes |
| proton, neutron | pure cubes (σ₀σ₁^{∓1})³ ∈ B₃ | identity | 6 | −12 = −2·6 (proton); the neutron uses the same cube | yes for the proton; the neutron prediction is the same constant |
| W⁺, Z | σ₀⁴, σ₀⁶ ∈ B₂ | identity | 2 | electroweak; no braid constant | predicts a shift of order 2 m_e · dim, about 2 × 10⁻⁵ relative, below the present W and Z uncertainties |
| π⁺, K⁺ | σ₀² ∈ B₂ | identity | 2 | scale not derived (Vol = 0, `meson-scale-independence`) | no test: the meson scale is a calibration input |

**Result.** No word in the paper contradicts κ. Every lepton word is non-pure and its law has no constant, which is the pattern κ predicts. The leptons are not independent of the muon, though, because the same rule covers all three. The first independent tests are the two-strand pure words W and Z. There κ predicts a constant about 10× smaller than the present measurement uncertainty, so it is untestable today.

**What fixes the evaluation.** The paper treats the word, not the link, as the particle's data. W⁺ = σ₀⁴ ∈ B₂ and μ⁻ = σ₀⁴σ₁⁻¹ ∈ B₃ have the same closure T(2,4) and differ by one Markov stabilisation (`knot-particle-dictionary`: "the class alone does not decide the particle"). So κ evaluated at the dictionary word is consistent with how the paper already distinguishes particles. In particular it assigns W a vacuum and the muon none. This answers the question of where κ is evaluated, though it does not derive κ. Note that the muon's dictionary word is σ₀⁴σ₁⁻¹; the figure-eight enters only through Vol(4_1). Both readings of the muon give κ = 0.

**Derivation attempt: obstruction 3.** The mass functional uses the Markov trace tr_M with z = q³/(q² + 1), and z → 1/2 at q = 1. At q = 1 the Markov trace of a permutation with c cycles on n strands is z^{n−c}. That is never zero, so no specialisation of the paper's trace equals the regular character, which vanishes off the identity. For example, [3]_1! · tr_M at q = 1 for a word whose permutation is a 3-cycle is 6 · z² = 3/2, while κ = 0. The regular character therefore cannot come from the trace that already appears in the identity, at q = 1 or anywhere else. A second trace is needed: the regular, symmetrising trace of S_n (or of H_n at q = 1). The present premises do not supply one. **This is the missing premise, stated exactly:** the mass functional must contain a vacuum term m_e · Tr_reg(π_β), and nothing in the premises puts a regular trace there. To derive it, one would have to show that the electron vacuum couples to the strand permutation through the regular representation. One candidate source is the coregular comodule of the Hopf-algebraic structure, which the paper uses elsewhere. That has not been checked.

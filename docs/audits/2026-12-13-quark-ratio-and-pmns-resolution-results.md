# Results: light quark ratios, quantum pressure, PMNS subgroup, θ₁₃, M_R

Preregistration: `2026-12-13-quark-ratio-and-pmns-resolution-preregistration.md`. Bean `qou-osvc`.

## P1. PMNS residual subgroup from the colour/weak split (ran first)

Probe: `computations/standard_model/pmns_subgroup_from_colour_weak_split_probe.py`. Witness:
`pmns-subgroup-colour-weak-split.witness.json`. Exact sympy. The probe assumes the 5 = W ⊕ V
strand split (N34) and the generation group Stab(i) (N55).

| generation strand i | split-preserving part of Stab(i) | outcome |
|---|---|---|
| colour strand (i ∈ W) | Klein four ⟨(w w′), (v v′)⟩, three distinct characters | every Z₃ ⊂ Stab(i) gives **tri-bimaximal**; Z₄ gives bimaximal or one-angle-zero |
| weak strand (i ∈ V) | S₃, not a Klein group | no neutrino Klein group is forced; the route does not apply |

The decision rule asked whether the stabilisers come out as Z₃ plus a Klein group with distinct
characters, with the loci fixed by the corpus. The outcome is **partial, not derived**:

- **What the geometry fixes.** If the generation strand is a colour strand, the colour/weak split
  forces the neutrino Klein group. That removes the democratic pattern, because the normal Klein
  group is never the split stabiliser. It also makes the choice of Z₃ irrelevant, since every Z₃
  gives tri-bimaximal mixing.
- **What is still assumed.**
  (a) The generation strand lies in W. This is new: N55 currently says only "a point stabiliser".
  (b) The neutrino residual group is the split stabiliser. This is the residual-symmetry premise
  of the method.
  (c) G_e has order 3, not 4.
- **Consequence for N56.** It narrows from a choice among four patterns to the three premises
  (a)–(c). θ₁₃ = 0 still holds on this route, so N57 is untouched by P1.

No paper change has been made. Rewording N55 or N56 waits for an owner card.

## P2. θ₁₃ from the Hecke deformation

Probe: `computations/standard_model/pmns_theta13_hecke_deformation_probe.py`; witness
`pmns-theta13-hecke-deformation.witness.json`. Setup: the (3,1) representation of H₄(q) in Young's
orthogonal form; the neutrino Klein group from P1, lifted to the commuting pair (σ₁, σ₃); each
order-3 permutation lifted to T_w along its reduced word; proton-pinned q₀; 50 dps.

| Z₃ (fixed strand) | reduced word | reactor entry at q₀ |
|---|---|---|
| fixes 1 or 4 (two-letter words) | σ₂σ₃, σ₃σ₂, σ₁σ₂, σ₂σ₁ | 0 (below 10⁻¹⁰⁰) |
| fixes 3 or 2 (four-letter words) | e.g. σ₁σ₂σ₃σ₂ | 0.0025978, 0.0039381 |

**Verdict: no derived θ₁₃.** The deformation adds no parameter, but its output depends on which
Z₃ lift is used. Through the strand order of the Hecke lift, that is a choice. The preregistered
rule requires one knob-free value, so N57 stays a named choice. Scope (a): this deformation route
only.
*Comparison (boundary only, not used above):* PDG sin²θ₁₃ ≈ 0.0220. The nonzero values fall short
by a factor of about 6–8.

## P3. M_R from a frame-coaction reflection

Not posable. The corpus frame coaction δ_X : X → A ⊗ X (`dirac-operator-origin-remark`,
`pre-transcription-functor-boundary-spine`) maps each object to itself; its first-order part is
the connection. The only conjugation in the coordinate Hopf object is the antipode S, which relates
δ_X to δ_{X*}, and an antipode carries no scale. For the hypercharge-neutral ν_R (Y = 0, self-dual),
a Majorana-type pairing could sit in δ_{ν_R} composed with S. Its size would still need a grading,
which is the tower level k again. **k = 14 stays a choice.** Scope (a).

## Q1. Light quark ratio from CAL-3 plus chirality

With the corpus kaon/pion core m_K/m_π = √([3]_q[4]_q), the leading-order chiral relation
m_s/m̂ = 2(m_K/m_π)² − 1 becomes the closed form **m_s/m̂ = 2[3]_q[4]_q − 1**, which is 23 at
q = 1 and 24.0173 at q₀.
**Status: Selected**, because it inherits N40 (the (3,4) channel). It also uses leading-order
chiral perturbation theory, which is a literature identification (Weinberg 1977; Gasser–Leutwyler
1982).
*Comparison (boundary only):* Weinberg's leading-order value from physical meson masses is 25.9.
FLAG 2024 gives 27.42(12). The −12 % gap to FLAG is the expected size of NLO chiral corrections;
it is not a framework miss. m_u/m_d still needs the EM split ε_EM, a choice (Kaplan–Manohar), so it
is not derived.

## Q2. Quantum pressure

Not posable. No corpus block assigns quark flavours or generations to vertices of a tower
induction graph (searched `fluid-dynamics/`, `tower-quantum-pressure*`, `Gen1QuarkRays.lean`, which
maps quark labels into the Hopf cone, not into a tower graph). So no quantum-pressure value can be
read off for a quark without a choice made after the fact. Scope (a); nothing was fitted.

## Summary

| test | outcome | named choice after the test |
|---|---|---|
| P1 subgroup | partial: the colour/weak split forces the Klein group, and every Z₃ then gives TBM | N56 narrows to: generation strand in W; neutrino group = split stabiliser; G_e of order 3 |
| P2 θ₁₃ | no single value (0, 0.0026, 0.0039, by lift) | N57 stays |
| P3 M_R | not posable | k = 14 stays |
| Q1 m_s/m̂ | 2[3]_q[4]_q − 1 = 24.02, Selected via N40 | N40 |
| Q2 pressure | not posable | — |

## P2b — the R-matrix / vertex-operator lift (preregistered 17:10Z, run afterwards)

Probe: `computations/standard_model/pmns_theta13_rmatrix_lift_probe.py`. Witness: `pmns-theta13-rmatrix-lift.witness.json`.

**Result. The lift degenerates, so it cannot produce θ₁₃.** With the only data-free spectral parameter, the Jucys–Murphy ratio $u = q^{-2(c_{i+1}-c_i)}$, the Baxterised R-matrix $\check R_i(u) = \sigma_i - (q-q^{-1})/(1-u)$ is $\sigma_i$ minus its diagonal in Young's seminormal form. This is the affine-Hecke intertwiner. On the generation module (3,1) two things follow:

- **$\check R_1 = 0$ exactly.** Strands 1 and 2 always sit in the first row, so $s_1$ never takes a standard tableau to a standard one. Both the diagonal and the off-diagonal part vanish.
- **Every order-3 lift is nilpotent.** The witness checks this exactly: $L^3 = 0$ for all eight, with no eigenvalue solve. A nilpotent lift has no eigenbasis, so there is no mixing table to read. The "smallest entries" tabulated in the witness are eigenvectors of zero matrices, which is rounding noise and carries no information.

Normalising the intertwiner (arm N) changes none of this. The outcome rule for question 1 fails for a structural reason, so **N57 stays**.

**The vertex-operator form adds nothing beyond this.** By `def:vertex-operator`, $Y(a,z)$ is an R-matrix insertion followed by the conditional expectation $E_n$. Its modes satisfy $a_{m+2} = (q-q^{-1})a_{m+1} + a_m$, so they are spanned by $a_0$ and $a_1$, which carry the same $\sigma_n$ already tested here and in P2. The formal variable $z$ would supply a spectral parameter only if a point of $\mathcal S_p$ were chosen, and no Bring or A₄ datum fixes that point. Choosing one would be a knob, so it was excluded in the preregistration.

**Pattern across P2 and P2b (a reading, not proved).** Three ways to carry the S₄ residual group into $H_4(q)$ have now been seen:

| lift | outcome |
|---|---|
| bare $T_w$ (P2) | breaks the group law; θ₁₃ depends on the lift: 0, 0.0026 or 0.0039 |
| R-matrix / intertwiner (P2b) | degenerate (nilpotent), no table at all |
| an abstract isomorphism $H_4(q)\cong\mathbb C S_4$ at generic $q$ (Lusztig) | not run: it would reproduce the $q=1$ tables, so θ₁₃ = 0 by construction |

If this trichotomy holds, a residual-symmetry θ₁₃ cannot come from the $q$-deformation alone. It would need a second ingredient, for example an explicitly broken residual group, as in the TM₁/TM₂ literature on trimaximal mixing. Stating and proving the trichotomy in Lean is open.

## P4 — the trimaximal angle when the generation strand is weak (preregistered 17:40Z)

Probe: `computations/standard_model/pmns_trimaximal_gt_basis_probe.py`. Witness: `pmns-trimaximal-gt-basis.witness.json`.

- **The structural expectation holds.** $\sigma_1$ has eigenvalue multiplicities (1,2) at q₀ and is exactly diagonal in the seminormal basis (largest off-diagonal entry 0). So the Hecke eigenvalues leave the trimaximal angle free, and only the Gelfand–Tsetlin basis fixes it.
- **Question 1 fails: the result still depends on the Z₃ lift.** The eight lifts give six reactor values at q₀: 0, 0.00260, 0.00394, 0.0844, 0.108 and 0.147. At $q\to1$ they fall into three patterns:

| G_e (the strand it fixes) | pattern at q→1 | reactor entry at q₀ |
|---|---|---|
| colour 3-cycle, fixes the weak strand 4 | block diagonal, 1/2–1/2 | 0 at every q |
| fixes colour strand 3 | (0, 8/9, 1/9) first row | 0.00260 / 0.00394 (the same values as P2) |
| fixes colour strand 1 or 2 | (2/3, 2/9, 1/9) first row | 0.108 / 0.147 / 0.0844 |

Comparison only, after the verdict: PDG sin²θ₁₃ ≈ 0.022 matches no row. **N57 stays.**

**What P2, P2b and P4 localise.** The ambiguity sits in the **charged-lepton Z₃ lift**, not in the neutrino group. The rows that fix strand 3 reproduce P2's two values exactly, even though the neutrino side changed from a Hecke Klein pair to a GT basis. The only Z₃ that respects the colour/weak split is the colour 3-cycle that fixes the weak strand, and it gives θ₁₃ = 0 at every q. So the split cannot be the extra ingredient. Any nonzero θ₁₃ from this machinery needs a Z₃ that mixes colour and weak strands, and nothing in Bring or A₄ data picks one; picking one is a named premise. This sharpens N57: what remains to derive is now the charged-lepton residual generator, not "θ₁₃" in general.

## P5 — residual-symmetry equivariance for the charged-lepton Z₃ (preregistered 17:55Z)

Probe: `computations/standard_model/pmns_charged_lepton_z3_equivariance_probe.py`. Witness: `pmns-charged-lepton-z3-equivariance.witness.json`. The permutation arithmetic is exact.

- **Question 1 passes. The subgroup is derived from the premises.** Of the four Z₃ subgroups of S₄, two are invariant under (12): the colour 3-cycle that fixes the weak strand, and ⟨(1 2 4)⟩ = ⟨(1 4 2)⟩, which fixes colour strand 3. Exactly one of the two mixes colour and weak strands, and it is the one that fixes the colour strand not moved by G_ν. Given the colour/weak split, a weak generation strand and G_ν = ⟨(12)⟩, the charged-lepton subgroup is forced.
- **Question 2 fails. The orientation of the generator is left open.** The two generators lift along different reduced words, [1,2,3,2] and [2,3,2,1], and give sin²θ₁₃ = 0.00259780717170629 and 0.00393805102301673 at q₀. Both values come from the q-deformation alone: at q → 1 the entry is exactly 0, and the pattern there is (0, 8/9, 1/9) in the first row, which is not TBM. The orientation is a named premise. Chirality may be the place to derive it, since the corpus fixes one braid orientation for the photon, but that is not tested here.

Comparison only, after the verdict: PDG sin²θ₁₃ ≈ 0.0220. Both orientations fall short, by a factor of 8.5 and of 5.6. **N57 narrows to the orientation of the charged-lepton generator, and neither orientation reaches the measured size.** So the q-deformation is not the main source of θ₁₃ in this setting. Any premise that fixes the orientation still leaves the size unexplained.

## P6 — the photon sign rule and the orientation of the generator (preregistered 18:20Z)

Probe: `computations/standard_model/pmns_z3_orientation_photon_sign_probe.py`. Witness: `pmns-z3-orientation-photon-sign.witness.json`. A convention check confirms that the word-to-permutation map agrees with P2's `reduced_word` on all 24 permutations. The first run failed that check, and its numbers were discarded.

- **Question 1 fails.** Both generators of ⟨(1 2 4)⟩ have shortest γγ words of the same length, three vertices each: $g=(2,4,3,1)$ is $V_1V_2V_2$ and $g^{-1}$ is $V_2V_1V_1$. Each word is the mirror of the other, so the photon sign rule with minimal length does not pick an orientation. **N57 stays an orientation premise.**
- **Question 2 passes.** Each generator has a unique shortest γγ word, so its Hecke lift is well defined.
- **Values (reported, not selected).** sin²θ₁₃ at q₀ is 0.00232845513265001 for $V_1V_2V_2$ and 0.445641069247143 for $V_2V_1V_1$. Both are exactly 0 at q → 1, with the same (0, 8/9, 1/9) pattern as P5. The γγ lift changes the value but not the zero at q = 1.

Comparison, after the verdict: PDG sin²θ₁₃ ≈ 0.022. Neither orientation matches; one is about 10x too small and the other about 20x too large.

**What could still orient it.** Reading A has a second ruled bit: the side, i.e. right-hand closure, under which a bond enters the newer strand. If that bit is restated as a rule on γγ words (for example "the last vertex touches the newest strand"), it could separate $V_1V_2V_2$ (last vertex $V_2$, which touches strand 4) from $V_2V_1V_1$ (last vertex $V_1$, which does not). That restatement is a reading, not yet on record, so it was not tested here. It is the natural next test if the owner confirms the reading.

## P7 — θ₁₃ from a charged-lepton correction (preregistered 18:35Z)

Probe: `computations/standard_model/pmns_theta13_charged_lepton_correction_probe.py`. Witness: `pmns-theta13-charged-lepton-correction.witness.json`. All inputs come from the model.

| arm | θ₁₂ᵉ | sin²θ₁₃ |
|---|---|---|
| (a) GJ: s_C/3, model Cabibbo 0.20357 | 0.06834 | **0.00233123** |
| (b) lepton masses: √(m_e/m_μ) = ℏ_q/√Vol(4₁) | 0.06960 | **0.00241817** = ℏ_q²/(2 Vol(4₁)) |

Comparison, after the verdict: PDG sin²θ₁₃ ≈ 0.0220. Both arms are about 9× short, as the literature recorded before the run predicts: GJ-type charged-lepton corrections give θ₁₃ ≈ 3°. **This is a scope-(a) negative for the correction route on its own.** Arm (b) is the cleanest closed form in this audit, since it depends only on CAL-2.

**A near-coincidence, flagged and not promoted.** The P6 γγ lift (0.00232846) and arm (a) (0.00233123) agree to 0.1 %. They come from unrelated constructions, a Hecke eigenbasis and the Cayley Cabibbo weight, and nothing on record links them. Read it as a coincidence until a mechanism is written down. Even if the two contributions added coherently, the combined sin²θ₁₃ ≈ 4 × 0.0023 ≈ 0.0093 would still be 2.4× short. That combination is not run as a test, because choosing how to combine them would be selection.

**Where P2–P7 leave θ₁₃.** Every data-free source tried gives sin²θ₁₃ of order 0.002–0.004: the q-deformation, the γγ orientation and the charged-lepton corrections. The measured value is about 10× larger. In the flavour literature this gap is closed by giving up exact TBM, through TM₁/TM₂ with a free angle or a modular τ near, not at, a fixed point. In this model the free-angle version corresponds to N57 as an angle premise. That is where the derivation stops.

## P8 — the q-hyperbolic (involutive) lift (preregistered 18:50Z)

Probe: `computations/standard_model/pmns_theta13_qhyperbolic_lift_probe.py`. Witness: `pmns-theta13-qhyperbolic-lift.witness.json`.

Checks at q₀: t_i² = 1 (defect 3e-51); t₁ and t₃ commute exactly; the lift of an order-3 element is *not* of order 3 (L³ − 1 has norm 0.024–0.048). Each such L has an eigenvalue 1 exactly and a complex pair of unit modulus, rotated slightly off ω.

**The result reverses P2.**

1. **Question 1 passes. The reactor entry is 0 for all eight Z₃ lifts, at every q tested.** At q₀ it is below 1e-101, which is the arithmetic floor. The nonzero θ₁₃ values of P2–P6 (0.0026, 0.0039, 0.0023) are **artefacts of the non-involutive σ_i normalisation**. A Hecke-lifted reflection with eigenvalues (q, −q⁻¹) is not a reflection, and the deformation leaked into the reactor entry through that.
2. **Question 2 passes. The orientation premise is removed.** g and g⁻¹ give the same table: their lifts are inverse matrices, as expected for products of involutions.
3. **What the q-hyperbolic lift does deform: the solar angle, not θ₁₃.** In setting (i) the μ–τ entries stay exactly ½ and θ₁₃ stays exactly 0, while the TBM ⅓ moves. For example, with the lift of g = (2,4,3,1), the second column of the first row is 0.33815 against ⅓; with (1,3,4,2) the corresponding entry is 0.32855. So it is again lift-dependent, now in θ₁₂.

Comparison, after the verdict: PDG sin²θ₁₂ ≈ 0.307, sin²θ₁₃ ≈ 0.022. Neither solar value matches, and θ₁₃ = 0 is the clean prediction of this lift.

**What this means for θ₁₃ (a reading).** With the q-hyperbolic normalisation, the residual Klein group stays exact and keeps μ–τ symmetry. Exact μ–τ symmetry forces θ₁₃ = 0 and θ₂₃ = 45°, whatever q. So q-deformation of the residual symmetry *cannot* produce θ₁₃ when it is done with involutions; θ₁₃ ≠ 0 needs μ–τ breaking. This sharpens N57 from "an angle premise" to "a μ–τ breaking premise". It also explains why every earlier nonzero value was small: each came from a normalisation artefact, not from physics. A sorry-free Lean statement of "involutive Klein lift ⇒ reactor entry 0" is the natural next formal step.

## P9 — a separate weak braid parameter does not break μ–τ (preregistered, commit 51e36aad4)

Probe: `computations/standard_model/pmns_mutau_weak_parameter_probe.py`. Witness: `pmns-mutau-weak-parameter.witness.json`. mpmath 50 dps, proton q₀.

Checks: in all three arms t_i² = 1 (defect ≤ 3e-51) and t₁, t₃ commute exactly. The commutation is structural: σ₁ is a scalar on the span that σ₃ mixes, so any pair of parameters keeps the Klein pair.

**Result: the reactor entry stays at the arithmetic floor (≤ 7e-102) and the μ–τ asymmetry stays ≤ 5e-51 in every arm**, for the Klein setting (i) and for the admissible lifts of setting (ii). Admissible means the lifts whose q → 1 reactor is 0: G_e fixing strand 3 (the P5 group) and the two colour-only lifts fixing strand 4. Arm W (weak = q₀^{1/3}) and arm C (colour = q₀³) both give 0, like the control. For every one of these lifts H3 holds (the eigenvalue-1 vector of M is a t₁-eigenvector to 5e-51), so the Lean lemma `reactor_entry_vanishes` applies and explains the zero.

**Reading.** Splitting the colour and weak braid parameters (N30) cannot produce θ₁₃ while the lifts stay involutive and self-adjoint. This is a scope-(a) negative for this source. Per the lemma, μ–τ breaking needs one of: a non-involutive ν generator (H1), a ν generator that is not self-adjoint for the form, i.e. a complex or CP-twisted lift (H2), or a charged-lepton lift that moves the common vector (H3). The data-free H3 arms of P7 fall about 9× short.

**Correction to P8 wording.** P8 says the reactor entry is 0 "for all eight Z₃ lifts". That is true in setting (i). In setting (ii) the four lifts fixing strand 1 or 2 have reactor 1/9 already at q = 1 (0.10794 at q₀); P5 had already excluded them, because (12)-invariance forces G_e to fix strand 3. All lifts that are admissible stay at 0. Nothing downstream used the four excluded rows.

## Lean coverage of the assertions above (owner: "lean prove all assertions")

All sorry-free, lean-direct exit 0, standard axioms only (two of them use no axioms at all).

| assertion | where | Lean |
|---|---|---|
| vertex-operator modes satisfy a_{m+2} = h a_{m+1} + a_m | P2b | `QOU.StandardModel.FlavourMuTau.hecke_mode_recursion` |
| at u = q^{-2d} the Baxterised R-matrix is σ minus its seminormal diagonal | P2b | `…FlavourMuTau.baxter_diagonal_vanishes` |
| (12)-invariance plus moving the weak strand forces G_e to fix colour strand 3 | P5 | `…FlavourMuTau.forced_charged_lepton_subgroup` (finite check in S₄) |
| the q-hyperbolic lift is an involution | P8 | `QOU.StandardModel.QHyperbolicKlein.qHyperbolic_sq` |
| g and g⁻¹ give the same table: the reversed word of involutions is the inverse | P8 | `…FlavourMuTau.reverse_word_inverse` |
| involutive, self-adjoint Klein lift + fixed common vector ⇒ reactor entry 0 | P8/P9 | `…QHyperbolicKlein.reactor_entry_vanishes` |
| a μ–τ-odd vector has zero electron entry | P8/P9 | `…FlavourMuTau.mutau_odd_first_entry_zero` |
| t₁, t₃ commute for any colour and weak parameters | P9 | `…FlavourMuTau.commute_of_scalar_on_blocks` |

**Not restated in Lean, and why.** (1) The numbers sin²θ₁₃ ≈ 0.0023–0.0039 (P2–P7) and the deformed solar entries (P8) are values of specific 3×3 matrices at q₀; proving them would need certified interval arithmetic, which this corpus does not have. (2) "Every order-3 R-matrix lift is nilpotent" (P2b) and "H3 holds for the admissible lifts" (P9) are checked exactly in the witnesses but not proved symbolically. Both would need the explicit seminormal (3,1) matrices, which use square roots; that is an archimedean statement (§7c) and is left for a follow-up. (3) The readings marked "a reading" stay readings.

## P10 — CP twist with X = t₃ or t₁ (preregistered, commit 740b996a4)

Probe: `computations/standard_model/pmns_mutau_reflection_probe.py` (no arguments). Witness: `pmns-mutau-reflection.witness.json`.

**Result: negative for this twist.** Arm A cannot reach any θ₁₃ (its rotation stays inside a column pair that leaves the reactor entry at 0). Arm B reaches the whole grid, but μ–τ is broken (max ||U_μi|² − |U_τi|²| = 0.20–0.47), sin δ = 0 to the arithmetic floor, and θ₂₃ moves (sin²θ₂₃ 0.26–0.40 or 0.60–0.74). The reason, found after the run: X = t₁ or t₃ does not satisfy the generalised-CP consistency condition with the charged-lepton lift. A twist must map G_e to itself under conjugation, and these do not. This is a scope-(a) negative about the inconsistent twist, not about μ–τ reflection.

## P10b — consistent CP (X = 1) gives exact μ–τ reflection (preregistered, commit fd11b5036)

Probe: same script with arguments `A' B'`. Witness: `pmns-mutau-reflection-consistent-cp.witness.json`. mpmath 50 dps, proton q₀.

**Structural checks pass.** With the plain generator t₃ and CP = plain conjugation (arm B′), every admissible lift on the whole grid gives max ||U_μi|² − |U_τi|²| ≤ 3e-51, sin²θ₂₃ = ½ exactly, and |sin δ| = 1 (sign +1 for one orientation of g, −1 for the other). Arm A′ (plain t₁) cannot reach θ₁₃: its rotation pair leaves the reactor column untouched. At q → 1, arm B′ reproduces the classical TM₁ sum rule sin²θ₁₂ = 1 − 2/(3cos²θ₁₃) to all printed digits.

**The data-free output: a q₀-deformed TM₁ sum rule.** At q₀ the rule shifts by a nearly constant amount, with opposite signs for the two kinds of charged-lepton lift:

| sin²θ₁₃ | classical TM₁ | G_e fixes weak strand 4 | G_e fixes colour strand 3 (the P5 group) |
|---|---|---|---|
| 0.005 | 0.32998 | 0.32517 | 0.33483 |
| 0.010 | 0.32660 | 0.32176 | 0.33147 |
| 0.015 | 0.32318 | 0.31832 | 0.32808 |
| 0.020 | 0.31973 | 0.31484 | 0.32465 |
| 0.025 | 0.31624 | 0.31133 | 0.32118 |
| 0.030 | 0.31271 | 0.30778 | 0.31769 |

The shift is −0.0049 for the strand-4 lifts and +0.0049 for the strand-3 lifts.

**What is derived and what is not.** Given CP = plain conjugation and t₃ as the plain residual generator, the following are forced: θ₂₃ = 45°, |sin δ| = 1, and one sin²θ₁₂ for each sin²θ₁₃. θ₁₃ itself is the rotation angle, which no residual symmetry fixes, so it stays a named angle. N57 therefore narrows again, to **one real angle**, with δ, θ₂₃ and the θ₁₂–θ₁₃ correlation following. Two choices stay named: the plain generator (t₃, not t₁; t₁ gives no θ₁₃) and which charged-lepton lift. P5 forced the strand-3 group in the Gelfand–Tsetlin setting; in this Klein setting both kinds are admissible.

**Comparison, after the verdict (no arm chosen by it).** PDG: sin²θ₁₂ ≈ 0.307 ± 0.013, sin²θ₁₃ ≈ 0.022, sin²θ₂₃ ≈ 0.55 ± 0.02, δ near −90° but not settled. Interpolating to sin²θ₁₃ = 0.022: classical TM₁ 0.3183 (0.9σ); strand-4 lifts 0.3134 (0.5σ); strand-3 lifts 0.3233 (1.2σ). θ₂₃ = 45° is about 2σ from the current central value, which sits in the upper octant; that is the usual tension of μ–τ reflection.

**Lean.** `QOU.StandardModel.MuTauReflection.conj_eigenvector`, `tau_entry_eq_star_mu_entry` and `mu_tau_moduli_equal` (`QOU/StandardModel/MuTauReflectionRows.lean`, sorry-free, stage T2): conjugation carries the ω-row to the ω̄-row, and for a real neutrino column the μ and τ moduli agree. The δ and θ₂₃ consequences and the deformed sum rule are numerical here.

## P11 — the corpus CP image gives the P10b twist (preregistered, commit 7757706db)

Probe: `computations/standard_model/pmns_cp_image_bar_lift_probe.py`. Witness: `pmns-cp-image-bar-lift.witness.json`.

**All three checks pass at q₀, 1.5, 2 and 0.8, for i = 1, 2, 3:** σ_i(q⁻¹) = σ_i(q)⁻¹ in the seminormal (3,1) module, and t_i(q⁻¹) = t_i(q), both to ≤ 4e-51. The contrast check: σ_i(q⁻¹) − σ_i(q) has norm exactly |q − q⁻¹| = h, so the plain Hecke lift is not bar-invariant.

**Result.** The corpus CP image is the bar involution (`massCP_eq_bar`, N32). On the q-hyperbolic lift it acts as the identity, because t = (σ − sinh λ)/cosh λ is bar-even. So the twist X = 1 of P10b is not a new choice: it is the corpus CP image restricted to the lift. Two consequences:

- The q-hyperbolic normalisation is singled out a second way. It is the involutive lift (P8) and the bar-even lift (P11), and these are the same normalisation.
- It also explains P10. A twist by t₁ or t₃ is not what the CP image does to the lift.

**What stays an identification.** The CP image is semilinear: on the unit circle q⁻¹ = q̄, so the bar involution there is complex conjugation. At real q₀ the reading "the CP image acts on the mixing-matrix coefficients by complex conjugation" is the antilinear part of CP and is an identification, not derived here. With that reading, P10b's μ–τ reflection (θ₂₃ = 45°, |sin δ| = 1, the deformed TM₁ rule) follows from the corpus CP image with no further twist choice. The remaining named choices are the plain residual generator (t₃; t₁ gives no θ₁₃), the charged-lepton lift kind, and the angle θ₁₃.

**Lean.** `QOU.StandardModel.QHyperbolicKlein.hecke_inverse` (σ(σ − h) = 1) and `qHyperbolic_bar_invariant` (the lift is unchanged under σ ↦ σ − h, sinh ↦ −sinh), sorry-free, stage T2. That the seminormal matrices satisfy σ(q⁻¹) = σ(q)⁻¹ entrywise is checked numerically, not restated.

## P12 — the remaining named choices (preregistered, commit 966c687b5)

Probe: `pmns_mutau_reflection_probe.py B' --p12`. Witness: `pmns-mutau-reflection-p12-lifts.witness.json`. Lean: `QOU.StandardModel.FlavourMuTau.only_sigma3_moves_weak_strand`, `forced_charged_lepton_subgroup_t3` (finite S₄ checks, sorry-free).

**(a) Plain generator.** Of σ₁, σ₂, σ₃ only σ₃ moves the weak strand (Lean). Under the reading "the colourless neutrino sector's residual symmetry acts through the weak strand", the plain generator is t₃. That matches the only plain generator that can reach θ₁₃ (P10b arm B′). The reading stays a reading.

**(b) Charged-lepton Z₃: a negative, and a sharp one.** The P5 premise applied with G_ν = ⟨(34)⟩ forces G_e to fix colour strand 1 or 2 (Lean). With exactly those four lifts, the CP rotation **cannot reach any θ₁₃** on the grid, at q₀ or q → 1. The reactor entry stays at 1e-101 or below. Together with P10b arm A′ (plain t₁, where the P5 premise selects the strand-3 lifts, also unreachable): **for either plain generator, the P5 equivariance premise and θ₁₃ ≠ 0 are incompatible in this setup.** So the lift kinds that do give θ₁₃ in P10b (fixing strand 3 or 4, with plain t₃) are exactly the ones where G_e is *not* normalised by the plain neutrino generator. This matches the literature: in S₄ trimaximal models G_e = ⟨T⟩ and G_ν = ⟨S⟩ do not normalise each other. Reading: P5's equivariance premise has to be dropped for θ₁₃ ≠ 0, and with it P5's derivation of G_e. The choice between the strand-3 and strand-4 lifts (sum-rule shift +0.0049 or −0.0049) stays named.

**(c) Size of θ₁₃.** Not tested, as preregistered: no mechanism on record. Stays a named angle.

**(d) Antilinear part of CP.** Unchanged: an identification at real q₀.

**Net state of N57 after P8–P12.** Derived: θ₂₃ = 45°, |sin δ| = 1 and a deformed TM₁ sum rule, from the corpus CP image (P11) and plain t₃. Named: the size of θ₁₃; the G_e lift kind (strand 3 or 4); the weak-strand reading for t₃; the antilinear identification. Also found: the P5 premise cannot coexist with θ₁₃ ≠ 0.

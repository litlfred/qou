# Preregistration: light quark ratios, quantum pressure, PMNS subgroup, θ₁₃, M_R

Thread "Derive CKM and PMNS texture parameters". Owner cards 2026-12-13:
"Also test quantum pressure" (16:48Z) and "Both PMNS tests + M_R" (16:49Z).
Written before any probe in this file has run. Bean `qou-osvc`.
Probes are scoped as audit plus witness. Any change to paper content waits for an owner card.

## Literature first

| topic | held source | what it settles |
|---|---|---|
| light quark ratios from chiral symmetry | `weinberg1977-quark-masses`, `gasser-leutwyler1982`, `kaplan-manohar1986` | At leading order, m_s/m̂ = 2 m_K²/m_π² − 1 and m_u/m_d come from meson masses plus a Dashen EM term. Kaplan–Manohar: chiral symmetry alone leaves one direction (m_u → m_u + α m_d m_s) unfixed. |
| residual symmetry from geometry | `feruglio2017-modular-neutrinos`, `novichkov-penedo-petcov-titov2019-modular-a5`, `altarelli-feruglio2006`, `harrison2002` | In modular flavour models the residual group of a sector is the stabiliser of the point (modulus value) where that sector is evaluated. Z₃ arises at τ = ω and Z₂ at τ = i. Small departures from the fixed point generate θ₁₃. |
| quantum pressure | corpus `prop:discrete-quantum-pressure`, `tower-quantum-pressure` | It is defined on tower induction graphs. No held source links it to quark masses (corpus grep of 2026-12-13: none). |
| Majorana scale | corpus `conj:bring-a4-seesaw-pmns-weinberg-lock` | M_R is read at tower level k = 14. No corpus source links it to frame coaction or to a reflection term (grep for "backscatter" and for "coaction" together with M_R: none). |

## Tests and decision rules (fixed now)

**Q1. Light quark ratios from CAL-3 plus chirality.** Compute m_s/m̂ at leading order and the
Leutwyler ellipse, using m_π (CAL-3) and the corpus m_K/m_π. List every input by status
(Calibration / Selected N40 / choice).
*Rule:* the ratio is reported as **Selected** if it uses N40. It is reported as **Derived**
only if every input is CAL-1/2/3 or Derived. m_u/m_d is never called derived while the EM split
ε_EM is a choice.

**Q2. Quantum pressure.** First, look for a data-free assignment, already in the corpus, of
quark flavours or generations to vertices of a tower graph.
*Rule:* if no such assignment exists, the test is **not posable**. That is a scope-(a)
negative for this route, and nothing is fitted. If an assignment exists, compute the
discrete quantum pressure values at those vertices and report their ratios once. The comparison
is boundary only, and no vertex is chosen after seeing the comparison.

**P1. PMNS residual subgroup from Bring geometry.** On Bring's curve with Aut = S₅, take the
loci the corpus already assigns to the charged-lepton sector and the neutrino sector. Compute
their point stabilisers inside the generation S₄ (N55).
*Rule:* N56 becomes **derived** iff the stabilisers are Z₃ and a Klein group with three
distinct characters, with the loci fixed by the corpus and not by data. If the corpus assigns no
loci, P1 is not posable and N56 stays a named choice.

**P2. θ₁₃ from the q-deformation.** Deform the residual generators by the corpus q-deformation
(h = q − q⁻¹, or a [n]_q factor already in the Lean) with no added parameter. Compute
sin²θ₁₃ in closed form at q₀.
*Rule:* N57 becomes **derived** only if the deformation is fixed before evaluation and contains
no knob. Banned: sin θ₁₃ = λ_C/√2 and any form chosen for its match.

**P3. M_R from a frame-coaction reflection.** Look in the corpus frame coaction for a component
that maps a chirality to its conjugate (ν_R → ν_R^c), and read off its scale.
*Rule:* if such a component exists and its scale is set by CAL-1/2/3 alone, compare with
M_R^(k=14) and report the corresponding k. If no reflection component exists, the test is not
posable and the level k = 14 stays a choice.

## Out of scope

Heavy quarks (Georgi–Jarlskog and Pendleton–Ross, handled in PR 14089). No scorecard rescore
without an owner card.

## P2b — the R-matrix / vertex-operator lift (added 2026-12-13 17:10Z, before any run)

The owner asked whether vertex operators or the R-matrix could fix θ₁₃ ("keep pushing this direction", "can we check on vertex operators? or R matrix?"). In the corpus, the vertex operator is defined as an R-matrix insertion: `def:vertex-operator` gives the modes $a_m(x) = E_n(a\,\sigma_n^m\,\iota(x))$, and `vertex-operator-dictionary-table-data` reads $Y(a,z)$ as "$R$-matrix insertion at $z$". So both questions become one test: lift the S₄ residual generators by the spectral-parameter (Baxterised) R-matrix in place of the bare $\sigma_i$ used in P2.

**Lift.** $\check R_i(u) = \sigma_i - \dfrac{q-q^{-1}}{1-u}$, which is the affine-Hecke (Cherednik) intertwiner. The spectral parameter is the only data-free choice available: the Jucys–Murphy eigenvalue ratio $u = q^{-2(c_{i+1}-c_i)}$, read off from each standard tableau of shape (3,1). A single constant $u$ would be a free knob, and is **excluded**. The intertwiner is applied once with no normalisation (arm U) and once divided by its off-diagonal scalar (arm N). The Klein pair is lifted as $(\check R_1,\check R_3)$; each order-3 element is lifted along its reduced word, as in P2. The readout is the same as P2.

**Questions, fixed in advance.**
1. Is the reactor entry the same for all eight order-3 lifts? (P2 failed this.)
2. Does it depend on $q$?
3. If it is single-valued and nonzero, what is its value at the proton $q_0$? It is reported, not compared for selection.

**Outcome rules.** If question 1 fails, the R-matrix lift does not resolve the lift dependence, and N57 stays. If it passes but does not depend on $q$, then the R-matrix lift carries no $q$-information about θ₁₃, and N57 stays. Only a single-valued, $q$-dependent, nonzero value is reported as a candidate, and even that stays Conditional until it has a Lean statement. sin θ₁₃ = λ_C/√2 remains banned.

## P4 — the trimaximal angle when the generation strand is weak (added 2026-12-13 17:40Z, before any run)

P1 found that if the generation strand is in V, the split-preserving stabiliser is the colour S₃ (order 6), not a Klein group. A Majorana residual group must be abelian and made of involutions, so inside S₃ the choice is G_ν = Z₂, a colour transposition. The literature calls this trimaximal mixing (TM₁/TM₂; Albright–Rodejohann 2009, King–Luhn 2013 review). There one column of TBM survives and θ₁₃ is a free angle inside the doubly degenerate eigenspace of the Z₂ generator.

**Structural expectation (stated before the run).** The Hecke lift $\sigma_1$ satisfies $(\sigma_1-q)(\sigma_1+q^{-1})=0$. On the 3-dim generation module its eigenvalue multiplicities are (2,1) for every $q$: the trace is continuous and the eigenvalues can only be $q$ and $-q^{-1}$. So **the Hecke eigenvalues alone cannot fix the trimaximal angle.**

**The only data-free way to resolve the degeneracy.** The colour/weak split fixes the strand order 1,2,3 = colour and 4 = weak. With G_ν = ⟨(12)⟩ it then fixes the full Gelfand–Tsetlin chain S₁ ⊂ S₂ ⊂ S₃ ⊂ S₄. The Gelfand–Tsetlin basis is Young's seminormal basis, which diagonalises $\sigma_1$ and every Jucys–Murphy element. So take U_ν = the seminormal basis, and lift G_e = Z₃ by $T_w$ along its reduced word, as in P2. The readout is the same as P2; the reactor entry is the smallest entry at $q\to1$.

**Questions, fixed in advance.**
1. Is the reactor entry single-valued over the eight Z₃ lifts?
2. Is it nonzero at q₀, and does it depend on $q$?
3. Its value at q₀, reported and not selected. The comparison column, PDG sin²θ₁₃ ≈ 0.022, is filled in after the verdict and plays no part in it.

**Outcome rules.** If question 1 fails, the lift dependence stays and N57 stays. If the readout is single-valued and $q$-dependent, report a candidate that stays Conditional on the GT-chain premise; it needs a Lean statement before any further status.

## P5 — does the symmetry left after the premises single out the charged-lepton Z₃? (added 2026-12-13 17:55Z, before any run)

Setting as in P4: strands 1,2,3 are colour, 4 is weak, and G_ν = ⟨(12)⟩. The symmetry that survives these choices is the centraliser of (12) inside the colour S₃, which is {e, (12)}. A data-free choice of G_e must be invariant under it. The frame coaction offers no further constraint here: its antipode sends g to g⁻¹ and so fixes subgroups, not generators.

**Questions, fixed in advance.**
1. Among the Z₃ subgroups of S₄, which are invariant under conjugation by (12)? Is exactly one of them a subgroup that mixes colour and weak strands?
2. If exactly one, do its two Hecke generator lifts, $T_w(g)$ and $T_w(g^{-1})$, give the same reactor entry at q₀?
3. Report both values. The PDG comparison is filled in only after the verdict.

**Outcome rules.** If question 1 yields a unique mixing subgroup, the subgroup choice in N57 is derived from the premises. If question 2 then fails, what remains is the orientation of the generator, which is recorded as a named premise. If question 1 fails, N57 stays as it is.

## P6 — does the photon sign rule fix the orientation of the generator? (added 2026-12-13 18:20Z, before any run)

Owner, 17:13Z, on the orientation left open by P5: *"the allowed choices of sign. all sign choices follow from that"*. The allowed signs are those of the ruled photon vertex: reading A (owner ruling 2026-11-22), with $V_i = \sigma_i\sigma_{i+1}^{-1}$ at strands $(i,i+1)$. The γγ rule (bean `qou-ales`; `GammaGammaWordSelection.lean`) says canonical braid words are products of these vertices.

**Lift.** Each generator $g$ of the P5 subgroup ⟨(1 2 4)⟩ is lifted to the Hecke image of the **shortest** γγ word whose underlying permutation is $g$. "Shortest" reads the minimal-cost clause of `SDPSelected` with crossing count as the cost. That is a reading, and it is stated as such. The readout is the same as P4/P5.

**Questions, fixed in advance.**
1. Do $g$ and $g^{-1}$ have different shortest γγ lengths? If one is strictly shorter, the photon sign rule picks the orientation.
2. Do all shortest γγ words for the chosen generator give the same Hecke element?
3. What is the reactor entry at q₀ for that lift? The comparison with PDG comes after the verdict.

**Outcome rules.** If question 1 shows the lengths equal, the sign rule does not orient the generator and N57 stays. If question 2 fails, report the spread. A single value is reported as a candidate, Conditional on the premises listed in P5 plus the minimal-length reading.

## P7 — θ₁₃ from a charged-lepton correction (added 2026-12-13 18:35Z, before any run)

Owner, 17:20Z: *"keep exploring"*. P2–P6 show that neither the q-deformation nor the sign rules give θ₁₃ its size. The standard second source in the literature is a **charged-lepton correction** to a tri-bimaximal neutrino matrix. If the charged-lepton matrix has a small 1–2 angle θ₁₂ᵉ, then sin θ₁₃ ≈ θ₁₂ᵉ/√2 (King 2005, hep-ph/0506297; Antusch–King 2005, hep-ph/0508044; Masina 2005, hep-ph/0508031). With a Georgi–Jarlskog texture, θ₁₂ᵉ ≈ θ₁₂ᵈ/3 ≈ θ_C/3, and that literature already notes the result is θ₁₃ ≈ 3°. Since Daya Bay this is known to be too small. That expectation is recorded here before the run.

**Arms. Every input comes from the model; no measured value enters.**
- **(a) GJ arm.** θ₁₂ᵉ = s_C/3, using the model Cabibbo s_C = |V_us|_pred = 0.20357… (Cayley weight, row `v_ud_cayley`, Conditional), so sin²θ₁₃ = s_C²/18.
- **(b) Lepton-mass arm** (Gatto–Sartori–Tonin form for leptons). θ₁₂ᵉ = √(m_e/m_μ), and the CAL-2 relation gives m_μ/m_e = Vol(4₁)/ℏ_q². So sin²θ₁₃ = ℏ_q²/(2 Vol(4₁)) at the proton q₀.

**Outcome rule.** Report both values. The PDG comparison comes after the verdict. A match within 10 % would be reported as a Conditional candidate. Otherwise the correction route is recorded as a scope-(a) negative.

**Banned, as before:** sin θ₁₃ = λ_C/√2 with the measured λ_C.

## P8 — the q-hyperbolic (involutive) lift (added 2026-12-13 18:50Z, before any run)

Owner, 17:23Z: *"are we using q-hylberolics apporcipatey?"*. P2–P6 lift a transposition to the bare σ_i, whose eigenvalues are q and −q⁻¹. With λ = ln q, the q-hyperbolic normalisation used in the corpus is

  t_i = (σ_i − sinh λ)/cosh λ,

and the Hecke relation gives t_i² = 1. Checked at q₀: t_i is symmetric; t₁t₃ = t₃t₁; (t₁t₂)³ ≠ 1 (1-norm 0.019); the braid relation fails (0.026). It lives in the tanh coordinate o = tanh λ of the FGL audit (PR 12505).

**Lift.** Each transposition becomes t_i, and each Z₃ generator the product of t's along its reduced word. Neutrino side: (i) the Klein pair (t₁, t₃), as in P2; (ii) the P4/P5 Gelfand–Tsetlin basis with G_ν = ⟨(12)⟩. Readout as before.

**Structural expectation, stated before the run.** Products of involutions satisfy lift(reverse word) = lift(word)⁻¹. The reduced word of g⁻¹ is the reverse of the word for g ([1,2,3,2] and [2,3,2,1] for the P5 pair), so the two lifts are inverse matrices with the same eigenvectors. **So the orientation ambiguity of P5 should disappear.**

**Questions, fixed in advance.**
1. In setting (i), is the reactor entry single-valued over the eight Z₃ lifts?
2. In setting (ii), do g and g⁻¹ give the same value?
3. The value at q₀, reported; the PDG comparison comes after the verdict.

**Outcome rules.** If question 2 passes, the orientation premise is removed and the value is reported as a candidate, Conditional on the P5 premises plus the q-hyperbolic lift. If question 1 fails, the subgroup choice still needs the P5 premises.

## P9 — μ–τ breaking from a separate weak braid parameter (preregistered 2026-12-13, before any run)

**Owner prompt:** "work μ–τ". P8 plus the Lean lemma `QOU.StandardModel.QHyperbolicKlein.reactor_entry_vanishes` show the reactor entry is zero whenever (H1) the ν generator is an involution, (H2) it is self-adjoint for the form, and (H3) the charged-lepton lift fixes the common +1 vector. So μ–τ breaking needs one of H1–H3 to fail. This test looks at the one corpus source that is not a convention: the weak braid parameter, which the corpus leaves unstated (N30: colour braid parameter q = t³, weak parameter unstated).

**Setup.** As P8 setting (ii) (Gelfand–Tsetlin basis, G_ν = ⟨(12)⟩ lifted by t₁) and setting (i) (Klein pair t₁, t₃). Generators σ₁, σ₂ act on colour strands (1,2,3); σ₃ joins colour strand 3 to weak strand 4. Arms:

| arm | σ₁, σ₂ at | σ₃ at | meaning |
|---|---|---|---|
| control | q₀ | q₀ | must reproduce P8 (reactor 0) |
| W | q₀ | q₀^{1/3} | q₀ is the colour parameter t³; weak is t |
| C | q₀³ | q₀ | q₀ is the weak t; colour is t³ |

Same eight order-3 G_e lifts as P8. Lifts t_i built with each generator's own parameter. Not a Hecke representation once parameters differ; that is recorded, not hidden.

**Reported for every arm and lift:** reactor entry |U_e3|², the μ–τ asymmetry |U_μ3|² − |U_τ3|², whether t₁t₃ commute, whether H3 holds (‖M u − u‖).

**No pass/fail against data.** Nothing is selected by agreement with PDG; all arms and lifts are reported. If W or C gives a nonzero reactor, it is a candidate source conditional on N30 (a named choice), not a derivation. mpmath 50 dps, proton q₀.

## P10 — CP-twisted Klein lift (μ–τ reflection) (preregistered 2026-12-13, before any run)

**Owner:** "go" on route 2 (a ν generator that is not self-adjoint, i.e. CP-twisted).

**Literature first.** μ–τ reflection symmetry, a residual Z₂ combined with complex conjugation: Harrison & Scott, Phys. Lett. B 547 (2002) 219; Grimus & Lavoura, Phys. Lett. B 579 (2004) 113; review Xing & Zhou, arXiv:1512.04207. Known consequences: |U_μi| = |U_τi| for every i, so θ₂₃ = 45° and δ = ±90°, while θ₁₃ is free. With one Klein generator plain and the other CP-twisted, the result is trimaximal mixing (TM₁ or TM₂) with δ = ±90°, and with the classical sum rule sin²θ₁₂ = 1/(3cos²θ₁₃) (TM₂) or 1 − 2/(3cos²θ₁₃) (TM₁). None of these papers is in `library/` (grepped INDEX.md and sections).

**Setup.** Setting (i) of P8: q-hyperbolic Klein pair t₁, t₃ (q₀, proton pin) and their common eigenbasis e_{±±}. In the (3,1) module t₁ and t₃ each have a 2-dimensional +1 eigenspace. Two arms:

| arm | plain generator | CP-twisted generator | ν columns |
|---|---|---|---|
| A | t₁ | t₃·K | the t₁-odd vector, plus cos θ·e + i sin θ·e′ rotations inside the t₁ +1 eigenspace |
| B | t₃ | t₁·K | same with t₁ ↔ t₃ |

K is complex conjugation. The real angle θ is not fixed by the residual symmetry; that is the content of the twist, and it is reported, not chosen. G_e lifts: the P8 admissible lifts (fixed strand 3, both orientations; fixed strand 4).

**Measured, for a fixed grid sin²θ₁₃ ∈ {0.005, 0.010, 0.015, 0.020, 0.025, 0.030} (grid set here, not tuned):**
1. max_i ||U_μi|² − |U_τi|²| (prediction: arithmetic floor at every θ);
2. sin δ from the Jarlskog invariant (prediction: ±1);
3. sin²θ₁₂ at each grid point, i.e. the q₀-deformed sum rule, with the q → 1 control reproducing the classical TM₁/TM₂ rule.

**What would count.** Items 1–2 are structural checks of the twist. Item 3 is the only data-free prediction: a correlation between θ₁₂ and θ₁₃, not a value of θ₁₃. θ₁₃ itself stays a named angle (N57 becomes "one real angle; δ and θ₂₃ derived"). Comparison with PDG (sin²θ₁₂ ≈ 0.307, sin²θ₁₃ ≈ 0.022, δ) is made only after the run, and no arm is preferred by it.

## P10b — CP twist consistent with G_e (preregistered after P10 ran, before P10b ran)

**Why a second test.** P10's twist X = t₃ (or t₁) does not satisfy the generalised-CP consistency condition X ρ(g)* X⁻¹ ∈ G_e for the charged-lepton generator (Feruglio–Hagedorn–Ziegler, JHEP 07 (2013) 027, arXiv:1211.5560; Holthausen–Lindner–Schmidt, JHEP 04 (2013) 122, arXiv:1211.6953). Here the G_e lifts are real matrices, so the consistent choice is X = 1: the CP is plain complex conjugation K. K maps the ω-eigenvector of M to the ω̄-eigenvector, i.e. it swaps the μ and τ rows. Same literature caveat: none of these papers is in `library/`.

**Setup.** G_ν = Z₂ × CP with the plain generator t₁ (arm A′) or t₃ (arm B′) and CP = K. CP-invariant ν columns are real, so the freedom is a real rotation cos θ·e + sin θ·e′ inside the plain generator's +1 eigenspace; the third column is its −1 vector. Same G_e lifts, same grid and same reported quantities as P10, at q₀ and q → 1.

**Predictions (from the literature, to be checked):** ||U_μi|² − |U_τi|²| at the arithmetic floor; |sin δ| = 1; at q → 1 the classical TM sum rule. The q₀ sum rule is the data-free output. PDG comparison only after the run.

## P11 — does the corpus CP image fix the P10b twist? (preregistered 2026-12-13, before any run)

**Owner:** "keep going". **Corpus first.** The CP image is on record as the bar involution: mirror word plus dual weights, acting on the mass as q ↦ q⁻¹ (`AntiparticleCPImageMass.massCP_eq_bar`; owner card 2026-12-07, N32 reinstated as the 1/q readout; `docs/audits/2026-12-07-antiparticle-cp-image.md`). The Kazhdan–Lusztig bar involution sends σ_i ↦ σ_i⁻¹ and q ↦ q⁻¹.

**Question.** P10b took CP = plain complex conjugation (twist X = 1) because it is the twist consistent with the real G_e lifts. Is X = 1 what the corpus CP image gives on the involutive lift, or is it a further choice?

**Checks (exact up to arithmetic, at q₀ and three other q):**
1. In the seminormal (3,1) module, σ_i(q⁻¹) = σ_i(q)⁻¹ for i = 1, 2, 3.
2. The q-hyperbolic lift is bar-invariant: t_i(q⁻¹) = t_i(q).
3. Hence every lifted G_e and G_ν element is bar-invariant, so the bar part of the CP image acts on the lift as X = 1.
4. Contrast: the plain Hecke lift is not bar-invariant; report ‖σ_i(q⁻¹) − σ_i(q)‖ = h.

**Outcome rule.** If 1–3 hold, the twist X = 1 used in P10b is the corpus CP image restricted to the lift, not a new choice. What remains an identification is the antilinear part: that the CP image acts on the coefficients of the mixing matrix by complex conjugation (it coincides with q ↦ q⁻¹ only on the unit circle). If 2 fails, X = 1 stays a named choice. No data enter.

## P12 — the remaining named choices of the μ–τ reflection setup (preregistered 2026-12-13, before any run)

**Owner:** "work these" — the plain generator, the charged-lepton Z₃, the size of θ₁₃, and the antilinear part of CP.

**(a) Plain generator.** Strands 1–3 are colour, strand 4 is weak. Of σ₁, σ₂, σ₃ only σ₃ moves strand 4. Reading tested: *a residual symmetry of the colourless neutrino sector acts through the weak strand.* Under it, the plain neutrino generator is t₃. This is a reading, not a derivation; the structural fact (only σ₃ moves strand 4) is a finite check.

**(b) Charged-lepton Z₃.** P5 used one premise: the Z₃ subgroup is invariant (up to inversion) under the neutrino generator and mixes colour and weak strands. P10b used lifts fixing strand 3 or 4, which were chosen by P8's admissibility, not by that premise. Applying the P5 premise consistently with G_ν = ⟨(34)⟩: compute, by finite check, which Z₃ subgroups of S₄ are (34)-invariant and move strand 4. Expected by hand: ⟨(2 3 4)⟩ and ⟨(1 3 4)⟩ (fixing colour strand 1 or 2).

Then rerun the P10b construction (plain t₃, CP = K, real rotation in the t₃ +1 eigenspace) with exactly those lifts, on the same grid, reporting reachability, μ–τ equality, sin δ, sin²θ₂₃ and the q₀ sum rule, with q → 1 control. **Outcome rule:** if those lifts reach θ₁₃ with exact μ–τ reflection, the lift kind is fixed by the same premise as P5 and the result replaces P10b's two-kind table. If they cannot reach θ₁₃, the P5 premise and the t₃ reading are incompatible, and that is reported as a negative.

**(c) Size of θ₁₃.** No mechanism on record fixes the rotation angle. Several q₀ expressions lie near 0.022 (h²/2, 2tanh²λ, …); none is tested, because picking one would be selection. Stays a named angle.

**(d) Antilinear part of CP.** Not computable here. Recorded: the bar involution is semilinear over q ↦ q⁻¹; on |q| = 1 that is complex conjugation. At real q₀ the reading "CP conjugates the mixing coefficients" stays an identification.

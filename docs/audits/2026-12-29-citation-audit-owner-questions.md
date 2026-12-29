# Citation audit of the QOU and Speculations papers: questions for the owner

**Date:** 2026-12-29. **Branch:** `claude/citation-audit-1798537797`.

The audit checked 4,453 citations in the two papers (`folio/quantum-observable-universe/`
and `folio/speculative-open-problems/`) against the sources they cite. 3,571 were
correct as written. The safe fixes (wrong locators, wrong attributions with an
obvious right one, bibliography metadata) are applied on PR #21524. The items
below were not applied, because the only correct fix would change a number, a
mathematical or physical statement, a status word, a bibliography key, or would
retire an entry. Each needs your decision. Every path is relative to `folio/`.
Reply by number, for example "Q6 yes, Q9 keep, Q52 to Q65 keep".

Unless a line says otherwise, nothing in the block has been changed: the text
still says what the item describes.

Counts: 16 in group 1, 35 in group 2, 22 in group 3, 61 missing sources in group 4 (134 in all, after merging duplicates).

## 1. Measured values and numbers

**Q1.** `quantum-observable-universe/appendix-knot-periodic-table/recursive-atom-atlas-registry.md`.
The audit already changed the muon-to-electron mass ratio in a note from 206.768 2830(46)
to 206.768 2827(46). The first is the CODATA 2018 value; the second is CODATA 2022
(Rev. Mod. Phys. 97, 025002, and the held library copy). **Recommended:** confirm the
CODATA 2022 value, which matches the standing ruling that the muon pin is CODATA 2022.

**Q2.** `quantum-observable-universe/observations/cabibbo-flavor-breaking-and-exchange-moment-comparison.md`.
The text quotes CODATA 2022 as μp/μn = −1.45989804(34). CODATA 2022 gives
−1.459 898 02(34); the last digit was mistranscribed. **Recommended:** change it to
−1.45989802(34) and recompute any residual taken against it.

**Q3.** `quantum-observable-universe/mass-theory/three-calibration-inputs-proof.md`.
The text gives the electron mass a CODATA relative uncertainty of 2.9 × 10⁻¹⁰.
CODATA 2022 gives m_e = 9.109 383 7139(28) × 10⁻³¹ kg, relative uncertainty
3.1 × 10⁻¹⁰. **Recommended:** use 3.1 × 10⁻¹⁰.

**Q4.** `quantum-observable-universe/observations/hadron-half-life-verification-table6-data.md`.
The table gives G_F as (1.16638 ± 0.00001) × 10⁻¹¹ MeV⁻² citing CODATA 2022; that
uncertainty is about 17 times CODATA's. CODATA 2022 gives 1.166 3787(6) × 10⁻⁵ GeV⁻².
**Recommended:** quote 1.1663787(6) × 10⁻¹¹ MeV⁻².

**Q5.** `quantum-observable-universe/appendix-standard-model/sm-params-gauge-couplings.md`.
The prose says the residuals are taken against the caesium-recoil determination of
α⁻¹ "(CODATA 2018)", kept "as a deliberate choice", but the number fed in is
137.035999177, the CODATA 2022 recommended value. CODATA 2018 is 137.035999084(21);
the caesium-recoil value is 137.035999046(27). The label and the number disagree.
**Recommended:** relabel and cite as CODATA 2022 (the number already used), and drop the
caesium-recoil wording; say instead if the caesium-recoil value was really meant.

**Q6.** The weak mixing angle sin²θ_W(M_Z) in the MS-bar scheme is quoted as 0.23122(4)
citing PDG 2024 in four blocks:
`quantum-observable-universe/observations/electroweak-unitarity-triangle-comparison.md`,
`quantum-observable-universe/appendix-standard-model/left-right-one-coupling-comparison.md`,
`quantum-observable-universe/appendix-standard-model/two-stage-weinberg-chiral-threshold-comparison.md`,
`quantum-observable-universe/introduction/intro-sm-26-parameters.md`.
0.23122 is the earlier (PDG 2020/2022) value; PDG 2024 gives 0.23129(4), which other
blocks in the corpus already quote. The held PDG 2024 tables do not contain this
entry, so this rests on the PDG 2024 review rather than a held copy. **Recommended:**
use 0.23129(4) everywhere and redo the dependent residuals.

**Q7.** The Z mass is quoted as 91.1876 GeV citing PDG 2024 in
`quantum-observable-universe/observations/electroweak-unitarity-triangle-comparison.md`
(the on-shell ratio 0.223203 is computed from it) and
`quantum-observable-universe/observations/lepton-seifert-cutoff-and-boson-bar-plancherel-order-comparison.md`.
The held PDG 2024 table gives 91.1880 ± 0.0020 GeV (the W and Higgs values match).
**Recommended:** use 91.1880 GeV and recompute the on-shell ratio and the comparisons.

**Q8.** |V_ud| is compared against 0.97373(31) in
`quantum-observable-universe/observations/electroweak-unitarity-triangle-comparison.md`
and `quantum-observable-universe/observations/electroweak-unitarity-triangle-conjecture.md`,
under a field labelled "against PDG 2024". 0.97373(31) is the Hardy–Towner 2020 value
(now cited to them); PDG 2024 lists 0.97367(32) (not checked against a held copy).
**Recommended:** keep 0.97373(31), cited to Hardy–Towner 2020, and rename the label so
it does not say PDG 2024.

**Q9.** The superallowed average Ft = 3072.27(72) s is cited to Hardy–Towner 2020 in
`quantum-observable-universe/observations/electroweak-unitarity-triangle-comparison.md`,
`quantum-observable-universe/observations/fcc-gamow-teller-halflife-benchmarks.md` and
`quantum-observable-universe/observations/inner-gamma-w-radiative-box-beta-shift-conjecture.md`.
Hardy–Towner 2020 (Phys. Rev. C 102, 045501) gives 3072.24(57) s statistical and
3072.24(1.85) s with theory errors; 3072.27(72) s is their 2015 survey (Phys. Rev. C 91,
025501), which has no bibliography key. **Recommended:** quote the 2020 value
3072.24(1.85) s and redo the pulls in all three blocks.

**Q10.** `quantum-observable-universe/observations/coupled-qou-beyond-sm-predictive-system-comparison.md`.
The text compares m̄_s(2 GeV) ≈ 95.86 MeV with 93.5 ± 3.4 MeV citing PDG 2024 and
reports +0.69σ. The held PDG 2024 table gives 93.5 ± 0.8 MeV, which makes the pull
about +2.95σ. **Recommended:** use ±0.8 MeV and restate the pull as +2.95σ.

**Q11.** `quantum-observable-universe/observations/cottingham-charge-sq-and-jucys-murphy-hyperfine-comparison.md`.
The QCD part of the neutron–proton mass difference is quoted as +2.52 ± 0.17 MeV. The
source (Borsanyi et al. 2015, arXiv:1406.4088v2) gives 2.52(17)(24) MeV, so only the
statistical error was quoted. **Recommended:** quote 2.52(17)(24) MeV and add the
Borsanyi et al. citation to that sentence.

**Q12.** `quantum-observable-universe/observations/fcc-gamow-teller-halflife-benchmarks.md`.
The measured half-lives 9.490(9) × 10⁸ s for ¹³⁷Cs and 9.085(9) × 10⁸ s for ⁹⁰Sr were
cited to Mayer 1949, which does not contain them; that citation was removed, so they now
have none. NUBASE2020 (held) gives 30.04(4) y = 9.480 × 10⁸ s for ¹³⁷Cs and
28.91(3) y = 9.123 × 10⁸ s for ⁹⁰Sr. **Recommended:** switch to the NUBASE2020 values,
cite NUBASE2020, and recompute the residuals.

**Q13.** `quantum-observable-universe/observations/bec-vortex-data.md`.
The block quotes a measured Kelvin-mode frequency ω₁ = 2π × (6.2 ± 0.1) Hz from Bretin et
al. 2003 (Phys. Rev. Lett. 90, 100403). The full text is not held and the abstract gives
no such value. **Recommended:** give the figure or table in Bretin et al. where 6.2(1) Hz
appears; if you cannot, the value should be sourced elsewhere or removed.

**Q14.** `quantum-observable-universe/molecular-construction/five-layer-confinement-tower-rg.md`.
The cell says the EMC effect is a "1%–5% structure-function shift without quark
deconfinement", citing Aubert et al. 1983. Aubert et al. report iron/deuterium F₂ ratio
deviations of up to about 10–15 % and say nothing about deconfinement.
**Recommended:** replace the cell with "nuclear modification of structure functions
(EMC effect)".

**Q15.** `quantum-observable-universe/mass-archimedean-realisation/tjon-universality-external.md`.
The text assigns the 2.22 MeV deuteron input differently from Platter et al. 2005, who get
29.5 MeV for the alpha binding from the scattering length and 26.9 MeV from B_d. The
audit's correction was reverted. **Recommended:** reword the sentence so the numbers are
assigned as in Platter et al.

**Q16.** `quantum-observable-universe/nuclear-interactions/weinberg-angle-categorical.md`.
The paragraph says the model "reaches the CODATA value" for cot θ_W = 1.823; that is a
PDG MS-bar value, not a CODATA one. **Recommended:** change "CODATA" to "PDG".

## 2. Mathematical and physical statements that overstate or misstate a source

**Q17.** `quantum-observable-universe/notation/glossary-categorical-bra-ket.md`.
The block states tr(|ψ⟩⟨η|) = ⟨η|ψ⟩ in any braided monoidal category with an exact
pairing. Turaev 1994 (§I.1.5, Lemma I.1.5.1) defines the trace and proves this only in
ribbon categories (braiding plus twist). The citation was narrowed; the statement was
not. **Recommended:** narrow the statement to ribbon categories.

**Q18.** `quantum-observable-universe/quantum-universes/grothendieck-group-of-a-qou-remark.md`.
The text says dim(X ⊗ Y) = dim X · dim Y "in a rigid braided category", citing Kassel
1995. Kassel (XIV.4) defines quantum dimension and proves multiplicativity in ribbon
categories; a rigid braided category alone has no categorical dimension.
**Recommended:** change "rigid braided" to "ribbon".

**Q19.** `quantum-observable-universe/quantum-universes/tannaka-dual-remark.md`.
The text states Tannaka reconstruction C ≃ Rep(G) with G an affine group scheme over the
ring R. Saavedra Rivano 1972 and Deligne 1990 prove it over a field k (the neutral
Tannakian case). **Recommended:** state it over a field k, and mark the ring case as not
covered by the cited sources.

**Q20.** `quantum-observable-universe/appendix-surreals/algebraic-core-survives.md`.
The text says the Costin–Ehrlich–Friedman theorem rules out any translation-invariant
measure on C(No), and draws the consequence that stipulating one would contradict a
proved theorem. CEF 2015 (arXiv:1505.02478) prove a set-theoretic obstruction to
extending their surreal integral naturally beyond a restricted class of functions; they
do not prove the stronger statement. **Recommended:** restate it as the obstruction they
prove and drop "without contradicting a proved theorem".

**Q21.** `quantum-observable-universe/appendix-surreals/st-is-median-resummation.md`.
The text says that when all G_n converge with a common radius the resummed transseries is
a well-defined function, citing §2 of arXiv:2302.08363, and the identification that
follows rests on that. The source proves convergence of the partial series only for
nonlinear ODEs and calls the link to the resummed sum "closely related", a heuristic.
**Recommended:** say "is expected to converge", and mark the identification as
conditional on that convergence.

**Q22.** `quantum-observable-universe/models-of-qous/calabi-yau.md`.
The text says that because X is hyper-Kähler, the Kähler potential induces a contact form
on M, citing Boyer–Galicki 1999. Boyer–Galicki get the contact form from the potential r²
of a hyper-Kähler cone; a compact K3 has no global Kähler potential, so the step may be
false for a hypersurface in K3. **Recommended:** restrict the claim to the cone case, or
use the CR contact form (Dragomir–Tomassini) instead.

**Q23.** `quantum-observable-universe/q-geometry/brings-qou-axiom-map.md`.
The text says the Levi form is non-degenerate on the "rank-4" distribution H = ker Θ.
On a CR manifold of dimension 2n + 1, H has real rank 2n; the companion block gives
dim M = 3, so H has rank 2. Dragomir–Tomassini support only the non-degeneracy.
**Recommended:** change "rank-4" to "rank-2".

**Q24.** `quantum-observable-universe/q-geometry/brings-qou-axiom-map.md`.
The sentence "See Seiberg–Witten for the explicit symplectic form and its relation to ε"
cites Seiberg 1994 (Nucl. Phys. B 426), which has no Levi form, no map ε: Λ²V → 1 and no
symplectic form in this sense. **Recommended:** delete the sentence.

**Q25.** `quantum-observable-universe/quantum-observable-universes/categorical-reeb-brings.md`.
The text attributes dω₃ = −q⁻¹ ω₊ ∧ ω₋ to Woronowicz's structure equations. Woronowicz
1987 (Table 6, held) gives dω₀ = ν²(1 + ν²) ω₀ ∧ ω₁ and dω₁ = ν ω₀ ∧ ω₂ in the basis
ω₀, ω₁, ω₂; whether the relabelled coefficient is −q⁻¹ depends on conventions the block
does not state. **Recommended:** state the relabelling and the relation between q and ν
explicitly, then cite Table 6 with that locator.

**Q26.** `quantum-observable-universe/quantum-observable-universes/levi-generalisation.md`.
The text says the tangential CR complex has finite-dimensional cohomology, citing
Dragomir–Tomassini. This holds for compact strictly pseudoconvex CR manifolds in degrees
0 < q < n (Kohn–Rossi 1965). **Recommended:** add those hypotheses and cite Kohn–Rossi
1965 (see Q92).

**Q27.** `quantum-observable-universe/brings-surface/tetraplectic-sw-localisation-bridge.md`.
The statement says that in Seiberg–Witten theory "the masses of BPS states and the binding
matrix elements are integrals over a 4-manifold". In Seiberg–Witten (hep-th/9408099) BPS
masses are |Z|, with Z given by periods of the Seiberg–Witten differential over 1-cycles
of a Riemann surface, and "binding matrix elements" is not one of their notions. The
conjecture's analogy ("the Bring cone is a 4-manifold …") rests on this.
**Recommended:** restate the analogy as periods over 1-cycles of the Seiberg–Witten
curve, and re-examine whether the conjecture's 4-manifold analogy still holds.

**Q28.** `quantum-observable-universe/eightfold-way/klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes-scope.md`.
The text says slopes (−r, 0, +r) give a "three-parameter unipotent Stokes action", citing
Ramis–Sauloy–Zhang 2013. Their formula gives the Stokes group dimension
Σ_{i<j} r_i r_j (μ_j − μ_i), which for three rank-1 slopes −r, 0, r is 4r.
**Recommended:** change the count to 4r, or say "three Stokes blocks" if blocks were meant.

**Q29.** `quantum-observable-universe/eightfold-way/klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes.md`.
The text states Jac(Bring) ~ E₅₀ₐ³ × E₅₀ᵦ with three j-values {−25/2, −64/25, −121945/32},
citing Riera–Rodríguez 1992. They state Jac ~ E⁴ for a single curve E with j = −25/2
(period matrix diag(5τ, 5τ, 5τ, τ), the τ and 5τ curves being isogenous), so one
isogeny class; 50a and 50b are two classes. **Recommended:** check the decomposition
against LMFDB; if it holds, cite a source that proves it (see Q74), and if not, use
Riera–Rodríguez's E⁴.

**Q30.** `quantum-observable-universe/appendix-standard-model/ckm-bridge-one-no-go.md`
and its sibling `quantum-observable-universe/appendix-standard-model/ckm-hodge-dual-coupling.md`
(the same claim also appears in `quantum-observable-universe/brings-surface/bring-discrete-sunset.md`
and `quantum-observable-universe/brings-surface/bring-reflection-parity.md` and their proofs).
The text says the isometry group of Bring's surface is S₅ × ⟨c⟩. Riera–Rodríguez give
only Aut = S₅ (the conformal group); nothing cited proves the isometry statement.
**Recommended:** add a short argument in the text (the antiholomorphic reflection c
commutes with S₅) or a source for it.

**Q31.** `quantum-observable-universe/knots-particles-confinement/lepton-seifert-cutoff-and-boson-bar-plancherel-order.md`.
The text says the swapped assignment "depresses the scale-free Sirlin Higgs squared-mass
ratio", citing Sirlin 1980. Sirlin 1980 defines the on-shell weak angle
sin²θ_W = 1 − m_W²/m_Z² and has no Higgs mass ratio. **Recommended:** say which ratio is
meant; if it is m_W²/m_Z², call it the on-shell weak-angle ratio.

**Q32.** `quantum-observable-universe/lifting-and-descent/yekutieli-setting-explicit.md`.
A table row says that Kähler differentials being finitely generated projective "is formal
smoothness" for a finitely generated algebra, citing Hartshorne. Hartshorne II.8.15 needs
a variety over an algebraically closed field and never uses the term "formal smoothness".
**Recommended:** add the field hypothesis and cite EGA IV §17 or Matsumura for formal
smoothness (see Q96).

**Q33.** `quantum-observable-universe/lifting-and-descent/yekutieli-mapping-table.md`.
The "Vacuum State" row gives "unique MC element in the pronilpotent DG Lie algebra",
citing Yekutieli. Yekutieli proves equivalences of Deligne groupoids (bijections of MC
elements up to gauge), not uniqueness. **Recommended:** change the row to "MC elements up
to gauge equivalence".

**Q34.** `quantum-observable-universe/lifting-and-descent/s1-action-and-loop-space.md`.
The text says the homotopy fixed points of the circle action give cyclic homology HC,
citing Connes. Homotopy orbits give HC; homotopy fixed points give negative cyclic
homology HC⁻. **Recommended:** change "fixed points" to "orbits" (or HC to HC⁻).

**Q35.** `quantum-observable-universe/fluid-dynamics/q-metric-contact-deformation.md`.
The text says any divergence-free, non-vanishing Euler field becomes the Reeb field of a
contact form after rescaling X ↦ X/|X|² and changing the metric, citing Cardona et al.
2021. They use the Etnyre–Ghrist correspondence: non-vanishing rotational Beltrami fields
are Reeb fields up to reparametrisation and an adapted metric, not every steady Euler
field. **Recommended:** narrow the statement to non-vanishing rotational Beltrami fields.

**Q36.** `quantum-observable-universe/information-theory/swampland-island-of-consistency.md`.
The text derives rigidity of the genus-4 hyperbolic structure from Mostow rigidity.
Mostow–Prasad rigidity holds only in dimension at least 3; hyperbolic structures on a
closed genus-4 surface form a 9-dimensional Teichmüller space. **Recommended:** derive the
rigidity from how the structure is selected (its automorphism group S₅), and keep Mostow
only as a contrast.

**Q37.** `quantum-observable-universe/stochastic-mechanics/phi-q-aj-machinery-identification-details.md`.
The text writes q̃ = e^{2πi/τ}. Garoufalidis–Wheeler (and the held arXiv:2111.04763) use
q̃ = e^{−2πi/τ} for the S-transform with q = e^{2πiτ}. **Recommended:** change the sign to
e^{−2πi/τ}.

**Q38.** `speculative-open-problems/p-vs-np-framing/qou-p-neq-np.md`.
The text says additive approximation at roots of unity of every order outside the
tractable set is BQP-complete, citing Freedman et al. 2003 and Aharonov et al. 2009. They
prove it for plat closures at roots of unity of order at least 5, with a stated
normalisation of the additive error. **Recommended:** narrow to plat closures, order at
least 5, and that normalisation.

**Q39.** `speculative-open-problems/q-geometric-langlands/quantum-langlands-dual.md`.
The text states W_{q,t}(g) = W_{t,q}(ᴸg) and then applies it under Cartan folding.
Frenkel–Reshetikhin (q-alg/9708006, introduction and §6.2) prove the duality only for
simply-laced g and say that for non-simply-laced g it fails. The folding items rely on
the case that fails. **Recommended:** restrict to simply-laced g and restate the folding
items as conjectures.

**Q40.** `speculative-open-problems/riemann-hypothesis-framing/rh-associator-gamma-relations.md`.
The text says the 2-cycle and hexagon relations without the pentagon force
z_{2k} = −B_{2k} μ^{2k} / (2 (2k)!). Enriquez (Cor. 0.4) proves this for associators,
which also satisfy the pentagon; without it the claim is checked only by exact computation
through degree 6. **Recommended:** state the general claim as a conjecture verified through
degree 6, and keep Enriquez for the associator case.

**Q41.** `speculative-open-problems/riemann-hypothesis-framing/rh-period-spectral-duality.md`.
The text calls |M(n)| = O(√n) "a strengthening of the original Mertens conjecture, which
Odlyzko and te Riele disproved". O(√n) is weaker than |M(n)| < √n, and Odlyzko–te Riele
disproved |M(n)| < √n, not the O(√n) bound. **Recommended:** reword to "a weakening of the
original Mertens conjecture |M(n)| < √n, which Odlyzko and te Riele disproved".

**Q42.** `speculative-open-problems/vol41-transcendence-framing/vol41-weight-two-requirements.md`.
The formula Li₂^m(ζ₆) = c f₂ + r (2πi)² uses f₂, which in Brown's mixed Tate motives over
Z is the image of ζ^m(2), a multiple of (2πi)²; there is no weight-two primitive there.
The generator meant is a new one over Z[ζ₆, 1/6]. **Recommended:** rename it f₂⁽⁶⁾ and
say it is a generator over Z[ζ₆, 1/6].

**Q43.** `speculative-open-problems/yang-mills-framing/ym-coamenability-and-continuum-walls.md`.
The text says a Temperley–Lieb fusion category is coamenable if and only if its
Frobenius–Perron dimension is 2, and gives growth rates 9ᵏ and 49ᵏ. Bichon–De Rijdt–Vaes
(Rem. 5.7) prove that the compact quantum group A_o(F) is coamenable iff dim F = 2:
coamenability is a property of the quantum group (a fibre functor), not of the fusion
category, and the 9ᵏ and 49ᵏ figures are in neither source. **Recommended:** restate it
for A_o(F) with dim F = 2, and source or drop the growth figures.

**Q44.** `quantum-observable-universe/gravity-spacetime/q-holography-two-regime-prior-art.md`.
The text writes q = e^{iπb}; the cited paper (Belaey et al., §2) writes q = e^{iπb²}.
**Recommended:** change it to e^{iπb²}.

**Q45.** `quantum-observable-universe/mass-habiro-plancherel/knot-cyclotomic-expansion-proof.md`.
The proof calls Kashaev's R-matrix "a twist" of the coloured-Jones one that does not
change the number by which the partly closed braid acts. Murakami–Murakami (§§3–4) show
they agree up to a change of basis and a scalar factor (compensated by framing). The text
now says "conjugate by a change of basis, up to a scalar factor". **Recommended:** confirm
the scalar does not change that number in this proof's normalisation, or add the framing
correction.

**Q46.** `quantum-observable-universe/mass-archimedean-realisation/figure-8-archimedean-illustration.md`.
The text calls the figure-eight the "smallest hyperbolic knot", citing Thurston 1978. If
smallest by volume is meant, the result is Cao–Meyerhoff 2001; if by crossing number, the
text should say so. **Recommended:** say "smallest volume" and cite Cao–Meyerhoff 2001
(see Q75).

**Q47.** `quantum-observable-universe/mass-archimedean-realisation/torus-link-simplicial-volume-zero.md`.
The text says the torus-link complement contains "a union of circles"; what makes its
simplicial volume zero (Gromov 1982) is that it is Seifert fibred. **Recommended:** say it
is Seifert fibred.

**Q48.** `quantum-observable-universe/mass-habiro-plancherel/lr-coefficient-hecke.md`.
A sentence says Wenzl's Lemma 2.1 "sums per block"; the lemma gives the seminormal
coefficients and says nothing about sums. **Recommended:** reword to the lemma's content.

**Q49.** `quantum-observable-universe/particles-defined/surface-symmetry-skin-and-alpha-quartet.md`.
The text calls P₁(f) = 1 − 6f(1 − f) and P₂(f) = −4f(1 − f)(1 − 2f) "the first two
Strutinsky polynomials", citing Strutinsky 1967. Strutinsky's smoothing uses Gauss–Hermite
curvature-correction polynomials. P₁ is the shifted Legendre polynomial of degree 2, but
P₂ is not the one of degree 3, so a simple rename is wrong. **Recommended:** call them
"the polynomials P₁ and P₂" defined in the block and drop the Strutinsky attribution.

**Q50.** `quantum-observable-universe/observations/triton-axial-mec-and-zerofit-h2o-lvap-comparison.md`.
The −(2/3)P_D D-state reduction of the triton Gamow–Teller element is labelled
"Hall–Post" in the prose and in two table arms. Hall–Post 1967 is the many-body binding
lower bound and does not treat it; the citation was removed. **Recommended:** rename it
"D-state depolarisation" (and the two arms) and cite Blin-Stoyle (see Q90).

**Q51.** `quantum-observable-universe/predicted-spectra/tilting-module-rigidity-context.md`.
The block described the Little Red Dots as "dense, dust-poor atomic-hydrogen envelopes …
lacking X-ray coronae", citing Greene et al. 2024 and Matthee et al. 2024. Both describe
dust-reddened broad-line AGN; "dust-poor" was dropped, and the dense-envelope claim, on
which the block's premise rests, now has no source. **Recommended:** keep no dust claim,
and cite a 2024–2025 JWST paper reporting Balmer breaks and X-ray weakness (see Q103), or
drop the premise.

## 3. Bibliography decisions

Keys whose year no longer matches the entry (Q52–Q65). The entry metadata has been
corrected to the published version; only the key name is out of step. Renaming a key
touches every block that cites it. **Recommended for all of Q52–Q65, unless the line
says otherwise: keep the key as it is; keys are identifiers and the year in them is not
read by anyone.**

**Q52.** `collatz1937` (`speculative-open-problems/collatz-framing/collatz-section-intro.md`): the
entry now holds Collatz 1986, J. Qufu Normal Univ. 12(3) 9–11, the only published paper; 1937 is
when he posed the problem. Keep.

**Q53.** `goulart-chen2024` (`quantum-observable-universe/appendix-mass-binding-algorithms/collision-height-sdp-certificate.md`):
now the 2026 journal version, Math. Prog. Comp. 18(4). Keep.

**Q54.** `crew2023` (`quantum-observable-universe/appendix-surreals/habiro-tail-archimedean-action.md`):
now the 2025 CNTP version with its published title. Keep.

**Q55.** `glimm1981` (`quantum-observable-universe/appendix-surreals/os-reflection-positivity-from-reeb.md`):
the DOI is the 2nd edition (1987), and the entry now says so. If the 1981 first edition is
meant, the DOI must go instead. **Recommended:** keep the key and the 1987 edition.

**Q56.** `webster-williamson-2014-markov` (`quantum-observable-universe/mass-endomorphism/markov-trace-frobenius-selection.md`):
the paper is Duke Math. J. 160 (2011). Keep.

**Q57.** `tolmachov-zhylinskyi2025` (`quantum-observable-universe/mass-endomorphism/markov-trace-gram-determinant.md`):
now published in Glasgow Math. J. 2026. Keep.

**Q58.** `koelink-stokman-2003` (`quantum-observable-universe/mass-habiro-plancherel/pair-determines-dispersion-lit.md`):
the sole author is Stokman (Springer chapter, 2005); Koelink is not an author.
**Recommended:** rename to `stokman2005`, because the key names a person who did not write it.

**Q59.** `bokut2005` (`quantum-observable-universe/notation/glossary-groebner-shirshov-basis.md`):
the year is 2008 per the DOI record. Keep.

**Q60.** `billera-gelfand-sturmfels1990` (`quantum-observable-universe/nuclear-interactions/nuclear-regimes-shadow-price-kinks-prior-art.md`):
the journal paper is J. Combin. Theory B 57 (1993). Keep.

**Q61.** `hadji-morton-2009` (`quantum-observable-universe/particles-defined/annular-particle-label.md`):
the journal version is Math. Proc. Camb. Phil. Soc. 2006. Keep.

**Q62.** `belaey2025` (`quantum-observable-universe/gravity-spacetime/q-holography-two-regime-prior-art.md`):
published in JHEP 2026. Keep.

**Q63.** `koroteev-zeitlin2022` (`speculative-open-problems/q-geometric-langlands/q-opers-intro.md`):
published in Crelle 2023. Keep.

**Q64.** `murakami2006` (`quantum-observable-universe/mass-endomorphism/volume-function-polarization-scope.md`):
published in Adv. Math. 2007. Keep.

**Q65.** `faddeev-kashaev-volkov2000` (`quantum-observable-universe/brings-surface/complexified-cartan-modular-double-hitchin.md`):
published in Commun. Math. Phys. 2001. Keep.

**Q66.** `thomas1927`. The entry mixed two papers; it now holds the Thomas precession paper
(Phil. Mag. 3, 1–22), and the Thomas–Fermi paper is a new key `thomas1927-tf`. Text that
means Thomas–Fermi still cites `thomas1927`, for example in
`quantum-observable-universe/observations/coupled-qou-beyond-sm-predictive-system-comparison.md`,
`quantum-observable-universe/observations/isobaric-perturbation-wigner-and-atomic-rearrangement-comparison.md`
and `quantum-observable-universe/nuclear-interactions/isobaric-perturbation-wigner-and-atomic-rearrangement.md`.
**Recommended:** repoint every Thomas–Fermi citation to `thomas1927-tf`.

**Q67.** `habiro2004` (cited in `quantum-observable-universe/brings-surface/poincare-sphere-ohtsuki-slope-prior-art.md`)
duplicates `habiro2008`. Retiring an entry means moving it to the fsh-guts recycle bin,
never deleting it, and needs your consent. **Recommended:** repoint the citation to
`habiro2008` and retire `habiro2004` to fsh-guts.

**Q68.** `wenzl1988c` (cited in `quantum-observable-universe/braids-and-knots/figure-eight-reeb-rotation-proof.md`)
is a placeholder whose DOI belongs to an unrelated Aschbacher 1984 paper.
**Recommended:** identify the Wenzl paper meant (likely `wenzl1988`), repoint, and retire
`wenzl1988c` to fsh-guts.

**Q69.** `kahler1962` (cited in `lean-electrical-networks/chapter-19-kahler-dirac.md` and
`quantum-observable-universe/knots-particles-confinement/knot-factorization.ts`). Two
Kähler works of 1962 fit: Abh. Math. Sem. Hamburg 25 (1962) 192–205, or Rend. Mat. Appl.
21 (1962) 425–523. **Recommended:** the Rend. Mat. Appl. paper, "Der innere
Differentialkalkül", if the Kähler–Dirac equation is meant; please confirm.

**Q70.** `verstichel-vanaggelen2009` (cited in
`quantum-observable-universe/appendix-mass-binding-algorithms/lp-sdp-bootstrap-prior-art.md` and
`quantum-observable-universe/nuclear-interactions/nuclear-regimes-shadow-price-kinks-prior-art.md`).
The entry is a hybrid: its title is Verstichel's 2012 thesis (arXiv:1203.5659), its DOI is
a Jolos–von Brentano paper, and the nearest Verstichel et al. 2009 paper is atomic
(Phys. Rev. A 80, 032508), not about angular-momentum and isospin-coupled nuclear
structure as the text says. **Recommended:** repoint to the 2012 thesis if it covers the
nuclear (J, T) case; otherwise reword the clause to the atomic work.

**Q71.** `seregin2012` (`quantum-observable-universe/fluid-dynamics/regularity-breakdown.md`).
The URL was arXiv:1101.1869, a different Seregin paper; it was changed to arXiv:1104.3615,
which matches the Commun. Math. Phys. DOI. **Recommended:** keep the change, unless the
1101.1869 paper is the one used, in which case revert and change the DOI.

**Q72.** `deligne1990` (`quantum-observable-universe/appendix-standard-model/post-landing-sm-class-discharges.md`).
The DOI now points to the 2007 reprint chapter (pp. 111–195), because the 1990 original has
no chapter DOI. **Recommended:** keep the reprint DOI and note the reprint in the entry.

**Q73.** `quantum-observable-universe/quantum-observable-universes/pawlowski-leitner-basis.md`.
The block's basis was cited to Leitner and Pawloski 2004, whose paper has no
tableau-indexed basis; the citation was dropped. The label and title also misspell the
author as "Pawlowski". **Recommended:** if the basis is your own construction, say so and
rename the block to drop the author names; otherwise cite Gelfand–Tsetlin.

## 4. Missing sources

These sentences need a source the bibliography does not hold. Items marked "(optional)"
already have an adequate citation and would only be improved. **Recommended for each:**
add the named source as a new entry and cite it at the place given, unless you prefer to
reword the sentence so it needs none.

**Q74.** Elkies 1999, *The Klein quartic in number theory*, or LMFDB, for j(E_Klein) = −3375,
conductor 49, and the j-values of Bring's Jacobian factors (50a, 50b):
`quantum-observable-universe/eightfold-way/klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes.md`,
`quantum-observable-universe/eightfold-way/klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes-scope.md`,
`quantum-observable-universe/eightfold-way/bring-genus-adams-cabling-three-generations-scope.md`.
*Status (2026-12-29 20:36Z): applied: `cremona1997` cited in the Klein–Bring block; the j = −121945/32 curve in `transcendental-accounting` relabelled 50a2 → 50a3, checked against Cremona's ecdata tables (50a3 = [1,0,1,−76,298]; 50a2 has j = −349938025/8). Follow-up (blind QA, 2026-12-29): the same curve relabelled 50a2 → 50a3 in the Lean docstrings of `MotivicPeriodFiltration` (§5 header, module note, theorem docstring) and `BringTetraplecticMotivicBridge`, and in `mathlib-ext-jets-periods-homotopy-gerbes`; the theorem name `bring_50a1_50a2_jInvariant_not_integral` is kept, with a docstring line saying it predates the relabel.*

**Q75.** Cao–Meyerhoff 2001 (minimal volume cusped hyperbolic 3-manifolds):
`quantum-observable-universe/mass-archimedean-realisation/figure-8-archimedean-illustration.md`.

**Q76.** González and Rodríguez (cited as [9] in Riera–Rodríguez 1992), uniqueness of the
genus-4 surface with S₅ symmetry: `quantum-observable-universe/brings-surface/descartes.md`,
`quantum-observable-universe/appendix-standard-model/ckm-bridge-one-no-go.md`.

**Q77.** AME2020 part II (Wang et al., Chin. Phys. C 45, 030003), if not already held:
`quantum-observable-universe/introduction/accuracy-dashboard.md` (line 25).
*Status (2026-12-29 20:36Z): applied: the triton half-life row cites `nubase2020` (3H: 12.32(2) y in the held NUBASE2020 table). Follow-up (blind QA, 2026-12-29): Lucas and Unterweger 2000 (J. Res. NIST 105, 541, doi 10.6028/jres.105.043) metadata confirmed on Crossref, but the 12.32(2) y value could not be read from the paper (NIST and PMC not reachable), so no entry was added.*

**Q78.** NIST Chemistry WebBook or CRC Handbook for water: ΔvapH = 40.66 kJ/mol and
D(O–H) = 458.9 kJ/mol: `quantum-observable-universe/introduction/accuracy-dashboard.md`
(line 26, a generated row; fix in `scripts/generate-accuracy-scorecard.py`),
`quantum-observable-universe/observations/triton-axial-mec-and-zerofit-h2o-lvap-comparison.md`.
*Status (2026-12-29 20:36Z): not applied: IAPWS-95 (computed) gives ΔvapH = 40.650 kJ/mol at 373.15 K and 43.987 at 298.15 K, so 40.657 / 40.66 does not follow from it; the CRC Handbook could not be reached and 458.9 kJ/mol was not confirmed. Text unchanged.*

**Q79.** Uzan 2011, *Varying constants, gravitation and cosmology* (Living Rev. Rel. 14, 2),
for the bound on |Δα/α|: `quantum-observable-universe/introduction/accuracy-dashboard.md`
(line 27, generated), `quantum-observable-universe/appendix-standard-model/left-right-one-coupling-comparison.md`.
*Status (2026-12-29 20:36Z): applied: the |Δα/α| row cites `uzan2011`. Follow-up (blind QA, 2026-12-29): arXiv v1 opened; the dashboard cite now carries the pinpoint Sec. 3.4 (quasar absorption spectra), and the `uzan2011` note says the paper was opened.*

**Q80.** Blanksby–Ellison 2003 (Acc. Chem. Res. 36, 255) and Pedley, *Thermochemical Data
of Organic Compounds*, for the C–C, C=C, C≡C bond energies and the CH₂ increment:
`quantum-observable-universe/introduction/accuracy-dashboard.md` (line 28, generated).
*Status (2026-12-29 20:36Z): not applied: the Blanksby–Ellison values could not be read (closed access) and the NIST WebBook check gives 960.9 kJ/mol for C≡C against 965; Pedley not reachable. The row keeps `pauling1931`.*

**Q81.** A source for three-loop quark-mass running (Chetyrkin, Phys. Lett. B 404 (1997)
161; Vermaseren–Larin–van Ritbergen, Phys. Lett. B 405 (1997) 327; or RunDec). The
present citation is four-loop α_s threshold matching:
`quantum-observable-universe/observations/coupled-qou-beyond-sm-predictive-system-comparison.md`,
`quantum-observable-universe/observations/miyazawa-mec-twostage-mb-and-cat6-pion-scales-comparison.md`.

**Q82.** Sources for the Scott (−Z²/2) and Dirac–Schwinger (Z^{5/3}) terms and the Roberts
and Tietz Thomas–Fermi constants:
`quantum-observable-universe/observations/coupled-qou-beyond-sm-predictive-system-comparison.md`,
`quantum-observable-universe/observations/isobaric-perturbation-wigner-and-atomic-rearrangement-comparison.md`.
*Status (2026-12-29 20:36Z): fallback applied: Roberts and Tietz names replaced by "the variational constants used here" (the constants were not confirmed in Roberts 1968, whose bounds are within 0.2% of the exact Thomas–Fermi energy, or in Tietz 1956). Follow-up (blind QA, 2026-12-29): the same fallback applied at the remaining sites: symbol c_TF^Rob → c_TF^var in `isobaric-perturbation-wigner-and-atomic-rearrangement-comparison`, `isobaric-qbeta-wigner-tfs-conjecture`, `inner-gamma-w-radiative-box-beta-shift-comparison` (.md, and the title and author note in .ts) and the `igw_ctf_roberts` symbol and descriptions in `folio/values/registry.ts` (key and witness path unchanged); "Roberts" dropped in `electroweak-unitarity-triangle-comparison` and `lipkin-nogami-shared-core-qbeta-qalpha-conjecture`; `coupled-qou-beyond-sm-predictive-system-comparison` reworded to name the two variational values, the Fermi-ball value and the Dirac–Schwinger coefficient. The two PREREGISTRATION files keep the old wording as preregistered records.*

**Q83.** Lipkin, Ann. Phys. 9 (1960) 272; Nogami, Phys. Rev. 134 (1964) B313;
Pradhan–Nogami–Law, Nucl. Phys. A201 (1973) 357, for Lipkin–Nogami number projection:
`quantum-observable-universe/observations/isobaric-perturbation-wigner-and-atomic-rearrangement-comparison.md`,
`quantum-observable-universe/nuclear-interactions/isobaric-perturbation-wigner-and-atomic-rearrangement.md`,
`quantum-observable-universe/nuclear-interactions/lipkin-nogami-shared-core-qbeta-qalpha.md`,
`quantum-observable-universe/nuclear-interactions/lipkin-nogami-shared-core-qbeta-qalpha-conjecture.md`.

**Q84.** A source on instabilities of Moffat's 1995 nonsymmetric gravity (Clayton,
Class. Quantum Grav. 13 (1996) 2851, or Prokopec–Valkenburg):
`quantum-observable-universe/observations/einstein-nonsymmetric-metric-comparison.md`.

**Q85.** NUBASE2020 or another evaluation for the ⁹⁰Sr and ¹³⁷Cs half-lives (see Q12):
`quantum-observable-universe/observations/fcc-gamow-teller-halflife-benchmarks.md`.

**Q86.** An NN phase-shift source for a_t = 5.419(7) fm (Dumbrajs et al., Nucl. Phys. B 216
(1983) 277) (optional):
`quantum-observable-universe/observations/miyazawa-mec-twostage-mb-and-cat6-pion-scales-comparison.md`.

**Q87.** Wodrich et al., Chem. Eur. J. 13 (2007) 7731 ("protobranching"), for the ordering
neopentane > isopentane > n-pentane:
`quantum-observable-universe/observations/organic-gb-confinement-toolbox-comparison.md`.

**Q88.** Vershik–Kerov 1977, Soviet Math. Dokl. 18, 527 (the entry holds their 1981 paper):
`quantum-observable-universe/observations/q-plancherel-asymptotic-skeleton.md`.

**Q89.** Strutinsky–Magner, Sov. J. Part. Nucl. 7 (1976) 138, or Balian–Bloch, for
periodic-orbit k² damping:
`quantum-observable-universe/observations/surface-symmetry-skin-and-alpha-quartet-comparison.md`,
`quantum-observable-universe/observations/surface-symmetry-skin-and-alpha-quartet-hypothesis.md`.

**Q90.** Blin-Stoyle, for the −(2/3)P_D reduction of the triton Gamow–Teller element (see Q50):
`quantum-observable-universe/observations/triton-axial-mec-and-zerofit-h2o-lvap-comparison.md`.

**Q91.** Wilkinson 1982 or Czarnecki–Marciano–Sirlin 2018 for the neutron phase-space factor
f = 1.6887: `quantum-observable-universe/predicted-spectra/weak-kms-neutron-lifetime-comparison.md`.

**Q92.** Kohn–Rossi 1965 (Ann. Math. 81), see Q26:
`quantum-observable-universe/quantum-observable-universes/levi-generalisation.md`.

**Q93.** A mirror-nuclei / charge-symmetry source for the ³H–³He Coulomb energy
(Nolen–Schiffer review, or Miller–Nefkens–Šlaus 1990):
`quantum-observable-universe/nuclear-interactions/branch-phase-mass-tower-witness.md`.
*Status (2026-12-29 20:36Z): applied with Q135.*

**Q94.** A paper applying variational two-body density matrices with (D, Q, G) positivity
to (J, T)-coupled nuclear structure, see Q70:
`quantum-observable-universe/appendix-mass-binding-algorithms/lp-sdp-bootstrap-prior-art.md`,
`quantum-observable-universe/nuclear-interactions/nuclear-regimes-shadow-price-kinks-prior-art.md`.

**Q95.** A weight-3 polylogarithm / Bloch group B₃ source (Goncharov or Zagier); Suslin
1991 and Bloch 2000 do not contain the statement:
`quantum-observable-universe/mass-theory/alpha-em-specht-exclusion-and-two-loop-monotone.md`,
`quantum-observable-universe/predicted-spectra/alpha-em-form-b-c-pin-sensitivity-comparison.md`.

**Q96.** EGA IV §17 or Matsumura, *Commutative Ring Theory*, for formal smoothness (see Q32):
`quantum-observable-universe/lifting-and-descent/yekutieli-setting-explicit.md`.

**Q97.** Arbarello–Cornalba–Griffiths–Harris, *Geometry of Algebraic Curves I*, Ch. III §2
(or Saint-Donat 1973), for Max Noether's theorem:
`quantum-observable-universe/lifting-and-descent/quantum-gap-collapse-serre-remark.md`.

**Q98.** A source for the Kummer filtration on HH² measuring n-divisibility of deformation
obstructions (the sentence is now uncited):
`quantum-observable-universe/lifting-and-descent/hochschild-kummer-connection.md`.
*Status (2026-12-29 20:36Z): applied: reworded as the paper's own definition.*

**Q99.** Yekutieli–Zhang 2009 (rigid dualizing complexes):
`quantum-observable-universe/lifting-and-descent/cosimplicial-intro.md`.

**Q100.** Stanley, *Differential posets*, J. AMS 1 (1988) 919–961 (optional):
`quantum-observable-universe/lifting-and-descent/tower-geometric-lower-bound-proof.md`.

**Q101.** Perelman, arXiv:math/0211159 and math/0303109 (Ricci flow with surgery); the
finite-extinction paper alone does not prove the Poincaré conjecture:
`quantum-observable-universe/fluid-dynamics/helicity-asymptotic-linking-scope.md`.

**Q102.** A source for three vortex tubes meeting at one point resolving into successive
pairwise reconnections (the illustration was reworded to what Kleckner–Irvine show):
`quantum-observable-universe/knots-particles-confinement/two-particle-sufficiency.md`.

**Q103.** A 2024–2025 JWST paper reporting Balmer breaks and X-ray weakness of Little Red
Dots (see Q51): `quantum-observable-universe/predicted-spectra/tilting-module-rigidity-context.md`.

**Q104.** Schubert, Math. Z. 61 (1954) 245–288, for crookedness equals bridge number:
`quantum-observable-universe/mass-archimedean-realisation/canonical-closure-torus-chain-proof.md`.

**Q105.** W. M. Schmidt, Acta Arith. 29 (1976) 375–379 (or Pólya–Szegő II, Part VIII), for
Eisenstein's theorem on algebraic power series:
`quantum-observable-universe/mass-archimedean-realisation/categorical-polyjets-and-q-perturbations.md`.

**Q106.** Ekholm's proof of the volume conjecture for the figure-eight knot (named in the
text without a key):
`quantum-observable-universe/mass-archimedean-realisation/figure-eight-kashaev-riemann-squeeze.md`.

**Q107.** Stanley, *Enumerative Combinatorics* Vol. 1, Ch. 3 (the entry is Vol. 2), for
Möbius inversion on the Boolean lattice:
`quantum-observable-universe/mass-archimedean-realisation/operator-multipole-and-port-completeness.md`,
`quantum-observable-universe/mass-archimedean-realisation/operator-multipole-and-port-completeness-context.md`.

**Q108.** Deligne–Mostow 1986 or Lawrence 1990 for reduced Burau as hypergeometric periods,
and for the Lauricella monodromy being Burau at roots of unity:
`quantum-observable-universe/mass-archimedean-realisation/twisted-legendre-picard-fuchs-proof.md`,
`speculative-open-problems/riemann-hypothesis-framing/rh-associator-gamma-relations.md`.

**Q109.** Stanley, Bull. AMS 1 (1979) 475–511 (or Lusztig 1977) for the graded fake-degree
multiplicity: `quantum-observable-universe/mass-habiro-plancherel/molien-weight-probability-proof.md`.

**Q110.** Abel's 1826 note on the dilogarithm (Œuvres complètes II, 189–193) for the
five-term relation: `quantum-observable-universe/mass-habiro-plancherel/q-rogers-pentagon-archimedean-proof.md`.

**Q111.** Lauridsen's thesis (optional):
`quantum-observable-universe/mass-habiro-plancherel/habiro-double-twist-kashaev.md`.

**Q112.** Sturmfels, *Gröbner Bases and Convex Polytopes* (1996), Prop. 4.11, for circuits ⊂
universal Gröbner basis ⊂ Graver basis:
`quantum-observable-universe/molecular-construction/toric-chemical-groebner-geometry.md`.

**Q113.** Kazhdan–Lusztig 1980 or Elias–Williamson 2014 for positivity of KL structure
constants, and Biggs 1997 for the weighted matrix-tree theorem:
`quantum-observable-universe/appendix-classical-results/classical-results-background.md`.
*Status (2026-12-29 20:36Z): applied: positivity of the Kazhdan–Lusztig polynomials, cited to `kazhdan-lusztig1980` (Weyl groups) and `elias-williamson2014` (all Coxeter groups). Biggs left as is.*

**Q114.** Foster 1949, "The average impedance of an electrical network", if Foster's network
theorem is meant (`foster1924` is the reactance theorem):
`quantum-observable-universe/appendix-finite-duality/canonical-exact-penalty-and-resistance-sandwich.md`.

**Q115.** Grothendieck, "Crystals and the de Rham cohomology of schemes" (1968):
`quantum-observable-universe/appendix-surreals/denominator-free-commring-formulations.md`.

**Q116.** Luxemburg 1962 or Goldblatt 1998 for the ultrapower construction:
`quantum-observable-universe/appendix-surreals/hyperreal-limit-transfer-proof.md`.

**Q117.** A source for enriched Dedekind–MacNeille completion (Willerton, or Garner):
`quantum-observable-universe/appendix-surreals/staged-surreal-lawvere-cuts.md`.

**Q118.** Berarducci–Mantova, JEMS 20 (2018), if evaluation at ω of surreals as transseries
is meant: `quantum-observable-universe/appendix-surreals/surreal-limit-transfer.md`.

**Q119.** Arnold–Gusein-Zade–Varchenko Vol. I (1985) for caustics (the entry is Vol. II):
`quantum-observable-universe/q-geometry/huygens-q-geodesic-caustic-and-belt-folding.md`,
`quantum-observable-universe/q-geometry/huygens-q-geodesic-caustic-and-belt-folding-remark.md`.

**Q120.** Garcia–Putinar (complex symmetric operators):
`quantum-observable-universe/quantum-observable-universes/spectral-duality-and-cleared-clark-saddles.md`,
`quantum-observable-universe/quantum-observable-universes/spectral-duality-clark-limit-diagram.md`.

**Q121.** A foundational causal-fermion-systems source (Finster 2016, *The Continuum Limit*):
`quantum-observable-universe/quantum-observable-universes/braiding-induced-ordering-interpretation.md`.

**Q122.** A source for Rep(SL₂) being generated by a symplectic self-dual object (Deligne
1990 has no such passage): `quantum-observable-universe/quantum-universes/fundamental-object-remark.md`.
*Status (2026-12-29 20:36Z): applied: `deligne1990` replaced by `bichon2003`.*

**Q123.** Young, *Quantitative substitutional analysis* VI, Proc. LMS (2) 34 (1932), for the
seminormal form: `quantum-observable-universe/braids-and-knots/hoefsmit-seminormal-form-proof.md`.

**Q124.** Bonahon–Wong, Invent. Math. 204 (2016) 195–243, for the Chebyshev threading
(the entry is their 2011 paper):
`quantum-observable-universe/brings-surface/bring-systole-torus-skein.md`.

**Q125.** A source for Jackson q-Bessel functions as matrix elements of SU_q(1,1)
(Kalnins–Miller–Mukherjee 1994):
`quantum-observable-universe/brings-surface/brings-q-hyperbolic-geometry.md`.
*Status (2026-12-29 20:36Z): applied: the SU_q(1,1) matrix-element clause dropped.*

**Q126.** Huybrechts, *Fourier–Mukai transforms*; Bondal–Van den Bergh, Moscow Math. J. 3
(2003); and Căldăraru (*The Mukai pairing*) or Macrì–Stellari for HH(Φ_K):
`quantum-observable-universe/brings-surface/fourier-mukai-and-orlov.md`.

**Q127.** Reisz, Commun. Math. Phys. 116 (1988) 81–126 (lattice power counting) (optional):
`quantum-observable-universe/brings-surface/lattice-weight-cut.md`.

**Q128.** Gurevich, Leningrad Math. J. 2 (1991) 801–828, for Koszulity of the quantum
symmetric algebra of an even Hecke symmetry:
`quantum-observable-universe/eightfold-way/flavoured-quantum-observable-universe.md`.

**Q129.** Rivlin, *Chebyshev Polynomials*:
`quantum-observable-universe/appendix-standard-model/post-landing-sm-class-discharges.md`.

**Q130.** Lichnerowicz 1977 (Poisson cohomology of a symplectic manifold):
`quantum-observable-universe/mechanics-of-the-aether/classical-shadow-of-the-substrate.md`.

**Q131.** Bremermann 1962 (the mc²/h limit):
`quantum-observable-universe/mechanics-of-the-aether/information-causality.md`.
*Status (2026-12-29 20:36Z): not applied: the chapter's metadata could not be confirmed (OpenAlex holds the title only, dated 2013; Crossref and zbMATH gave nothing).*

**Q132.** Frenkel–Koroteev–Sage–Zeitlin, *q-opers, QQ-systems and Bethe Ansatz*
(arXiv:2002.07344): `speculative-open-problems/q-geometric-langlands/q-opers-intro.md`.

**Q133.** Gelfond 1934 and/or Schneider 1934:
`speculative-open-problems/q-geometric-langlands/spectral-half-line.md`.

**Q134.** Hardy–Towner 2015 survey, Phys. Rev. C 91, 025501, only if you keep
3072.27(72) s in Q9.

### Added after the sources batch

**Q135.** `nuclear-interactions/branch-phase-mass-tower-witness.md` says "Removing the ≈ 0.76 MeV Coulomb energy of ³He". 0.764 MeV is the ³He–³H binding-energy difference; Nolen–Schiffer and Miller–Nefkens–Šlaus attribute only about 0.65–0.69 MeV of it to Coulomb, the rest to charge-symmetry breaking. The citations were removed because they do not support the sentence as written. Recommended: reword to "the ≈ 0.76 MeV ³He–³H binding-energy difference, mostly Coulomb \cite{nolen-schiffer1969, miller-nefkens-slaus1990}".
*Status (2026-12-29 20:36Z): applied: reworded as recommended, with both citations.*

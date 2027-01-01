# The proton 12 as the classical colour theta web (2026-12-25)

Thread "Derive the 12 in the proton mass formula". Bean qou-694w. This audit records a reading only: no paper text, Lean, q₀ or number changes. Whether to state it as a named Lean hypothesis is waiting on an owner card.

## Literature
- G. Kuperberg, *Spiders for rank 2 Lie algebras*, Comm. Math. Phys. 180 (1996) 109–151, arXiv:q-alg/9712003, A₂ web rules: a closed loop is [3], and a bigon reduces to −[2] times an edge.
- Dimofte–Garoufalidis, arXiv:1202.6268, §1.7: S₂ is defined only modulo (1/24)ℤ.
- Corpus: `ProtonConstantNoGo` ("a derivation has to supply the value at zero volume"); #18780 (the constant is an exact integer, and its q-analogues are ruled out); #19202 (census of the readings of 12); #15450 and #15492 (readings R1–R3, the muon test, and the 12 Selected).

## The reading
In the A₂ spider, the colour-singlet baryon web is the theta graph: two trivalent vertices (ε and ε̄) joined by three edges. It is a bigon closed into a loop, so

  θ_{A₂}(q) = −[2]·[3] = −[3]!   (`computations/probes/proton_twelve_colour_theta/theta_a2.py`, exact).

The [3]! inside F_Bor = |tr_M(β_Bor)|·[3]!/q³ is therefore, up to sign, the whole colour theta, not only its [3]. This is consistent with the Deligne-factor conjecture of #15575 (qou-ijqk), under which colour is a separate factor W.

As a Laurent polynomial θ has **no constant term**, so the colour factor carries no constant of its own. Its classical value is θ(1) = −6, sign included. So

  −12 = a·θ_{A₂}(1),  with a = 2 the proved cover ratio (Vol(M_V) = 2·Vol(4₁)).

## How it sits with the rest
- **Zero-volume value.** `ProtonConstantNoGo` proves that the constant is the mass at zero readout and that the pole term cannot supply it. The reading supplies it from a different source, the colour web evaluated classically, which is the kind of "rational invariant of another origin" that file leaves open.
- **Exact integer.** #18780 and #19202 show that every q-deformation of 12 is excluded, so the constant is classical. The reading uses θ at q = 1, not θ(q), which matches.
- **Muon test.** The muon is colourless and has no colour web, so the reading gives the muon law no constant, as the corpus law has. The vacuum-subtraction form of R3 (subtracting 2F_Bor at δ = 2) fails here, because F_μ(1) ≠ 0. R1 (the arithmetic index) also fails. R2 (tetrahedra) passes, but it carries no sign.
- **Sign.** Kuperberg's −[2] bigon gives the minus sign of the 12 directly. No other reading on record produces the sign.

## What it is not
It is not a derivation. Nothing yet says why the classical value θ(1), and not θ(q), multiplies m_e, or why the cover ratio a = 2 multiplies it. Those two facts are exactly what a proof has to supply. Under the owner's tap of 2026-12-18 the 12 stays **Selected**. If the owner approves, the proposed record is a Lean class with no instance (constant = a·θ_{A₂}(1)·m_e), next to `TetrahedronVacuum`, together with the proved identity θ = −[2][3] over a commutative ring.

## The unit question (2026-12-26)
Owner card 2026-12-26 11:09:05Z, *"Yes, literature then probe"*. Joint with the thread "Find a new proton mass-ratio formula" (PR 19738, Results 5–6).

**What is now settled.** V³ = (σ₀σ₁⁻¹)³ = [σ₀², σ₁²] (PR 19739, `ProtonStrandRigidity`). Its exponent sum is 0, so on any one-dimensional channel it acts as 1, and the colour-singlet reading of the proton word is θ(q) for every q (PR 19745, `singlet_reading_V_cube`). V² has exponent sum 0 too, so this channel alone does not separate proton from muon. No general principle forces a subtraction at q = 1 (unlinked normalisation, augmentation ideal, vanishing classical limit, zero modes; PR 19738 Result 6). At q = 1 the law reads

  m_p = 12·(m_μ − m_e),  because F_Bor(1) = 6 = |θ(1)|,

so the 12 in the pole and the 12 in the constant are one multiplicity, 2·|θ(1)|. The open question is why each colour unit loses one m_e while the muon's unit does not.

**Corpus.** `rem:proton-normaliser-colour-closure` already identifies [3]!/q³ with the closure of the monic singlet x₋ (and q⁻³ with the electron word Δ = σ₀σ₁σ₀ acting on x₋ by (−q⁻¹)³). `pion-mass-hyperbolic-threshold` states the dichotomy that every derived mass is either hyperbolic (Vol/ħ²) or a Hecke-ring ratio off a Vol = 0 anchor, and the two mass anchors are the two Vol = 0 particles, electron and pion. With `ProtonConstantNoGo` (constant = mass at zero readout), this gives the shape of the constant for free: a Vol = 0 colour web, so a ring element times a Vol = 0 anchor, and by PR 19738 it is read at q = 1. It does not say which anchor. The pion is itself a colour web (a q q̄ loop, [3]), so the corpus does not prefer m_e over m_π; m_e is the content of `ColourThetaVacuum`.

**Literature.** No result found in the A₂ spider, web or foam literature (Kuperberg 1996; Khovanov, *sl(3) link homology*, arXiv:math/0304375; Morrison–Nieh, arXiv:1212.2553) that attaches a classical web value to a mass unit or subtracts one per web edge. Searches recorded in the thread.

**Probe status: not run, and nothing testable.** A preregistered test needs a second law of the same shape: a hyperbolic pole minus a colour constant. The corpus has none. Every baryon is V³, mesons have Vol = 0 and m_π is a calibration (`prop:meson-scale-independence`), and leptons have no colour web. So the hypothesis "each colour unit carries one −m_e" is untestable in the corpus, as R1–R3 were on 2026-12-18. It is already recorded, with no instance, as `ColourThetaVacuum` (P₀ = 2·θ(1)·m_e). The 12 stays **Selected**. The first thing that would make it testable is a derived hyperon or excited-baryon word that is not V³.

**Photon chain (2026-12-26, γγ production, owner card 11:11:40Z).** In the paper's chain 1 → V → V² → V³ (`prop:gamma-gamma-endpoint-selection`, `prop:photon-pair-cubic`), the cubic V³ = 1 + h²V − h²V² gives the muon word coefficient −h² as an algebra element. Under a trace, with V rewritten through V², the coefficient is h⁴/(1 − h²), and that is the physical muon content. Along the chain the multiplicity at q = 1 is 0, 1, 1, 0. The electron's coefficient is 0 at every step. Every path tested passes through V² (PR 19738, Results 7–8). Two rules are missing: a mass for an unconfined intermediate word, and electron emission at a step. By owner card 2026-12-26 11:16:33Z (*"Neither, leave both open"*) both stay open, and no hypothesis is stated. The count 2 × 6 = 12 (two interior muon units times |θ(1)|) was noticed after the target was known, and it is not adopted.

**Hyperon word (2026-12-26, preregistered here before any hyperon mass is looked at).** Under owner ruling B (2026-12-05), flavour is derived: u and d are the two weights of V, and s is the generation-two down strand. Generation is not a Deligne factor, and the labelled trace is multiplicative over the factors, so it cannot tell s from d (`docs/audits/2026-12-12-e2-e3-flavour-object-and-spurion.md`). Words the paper's rules allow:
- **H1: V³ with an s label.** This is the only word the current rules derive. Every reading (R1, R2, R3, colour theta) then predicts the same constant, −12 m_e. The pole term is also identical to the proton's, so H1 cannot be a hyperon mass word. It can't test the 12.
- **H2: V³ with the s strand carrying its generation-two rung (σ₀⁴ in place of σ₀², N26/N5).** It is not derivable: it needs a d ↔ s generation-changing vertex, and the E3 audit found none (the owner's missing-vertex idea, not derived).
- Predictions per reading, fixed now for any non-V³ baryon word w: the **colour-theta reading predicts −12 m_e for every baryon**, because the colour web (ε, ε̄, three edges) does not depend on the word. R2 predicts −(number of ideal tetrahedra of M_w)·m_e and R3 predicts −2F_w(1)·m_e, both of which depend on w. R1 predicts the Bianchi index of w's cover. So a derived second baryon word would separate the colour-theta reading from R1–R3 by whether the constant moves with the word.
Verdict: the paper cannot yet derive a hyperon word that tests the 12. The missing piece is a generation-changing vertex.

**Baryons with no strangeness (2026-12-26, preregistered here, no resonance mass looked at).**
- **Δ.** The corpus gives the Δ the same word V³, in the decuplet block (`prop:borromean-decuplet`). The mass law reads the word through tr_M, which is blind to the block, so under the current rules m_Δ = m_p. A Δ law would need a block rule (the Δ reads the (3)-block character χ_(3)). Even then every reading predicts −12 m_e: the colour web, the manifold M_{V³} and its cover are unchanged, and χ_(3)(V³) = 1 at q = 1 gives 2F(1) = 12. So **the Δ cannot discriminate.**
- **Next confined word, V⁶.** In the photon chain (`prop:gamma-gamma-endpoint-selection` item 1) V⁶ is the next confined island after V³. It is a 3-strand word whose permutation is the identity, so it closes to a 3-component link, and M_{V⁶} is the 2-fold cyclic cover of M_{V³}. Predictions, written now: colour theta **−12 m_e** (the same web); R3 **−12 m_e** (tr_M at q = 1 depends only on the permutation, so F_{V⁶}(1) = 6); R2 **−24 m_e** (24 ideal tetrahedra); R1 **−24 m_e** (index doubles under the 2-fold cover). So V⁶ would split {colour theta, R3} from {R1, R2}.
- **The one missing rule.** The paper does not say which physical state V⁶ is. Reading it as the first radial excitation of the nucleon, or as a two-nucleon state, is a new identification, and choosing between them by mass would be fitting. The named hypothesis would be `ConfinedIslandExcitation`: the k-th confined island V^{3k} is the (k−1)-th radial excitation of the nucleon, with the proton law's form. It has no instance unless the owner taps.

**d ↔ s connector test (2026-12-26, preregistered in the probe header).** Main's generation-1→2 connector is conjugate to the photon vertex V (N5 row; reported by the generations/mixing thread). So a one-step hyperon candidate is V³·gVg⁻¹, and where the connector sits makes no difference, because χ is a trace. `computations/probes/proton_twelve_hyperon_connector/connector_confinement.py` (exact, root isolation) covers every reduced g of length ≤ 4. That gives 10 distinct χ_(2,1) classes, and **none is confined on 1 < q ≤ 23/20**. The control V³ is confined. So the paper's own connector gives no confined hyperon word at one step, and the 12 still has no second baryon to test it.

**Two-step connectors (owner card 2026-12-26 16:09:05Z, "Run the two-step probe"; preregistered in the probe header).** `computations/probes/proton_twelve_hyperon_connector/two_step_confinement.py`, exact:
- One connector, reduced conjugators up to length 6: 24 distinct χ_(2,1) classes, **none confined**. The one-step negative holds to length 6.
- Two connectors (Ξ-like), conjugators up to length 3: 117 classes, **41 confined** on 1 < q ≤ 23/20.
- Least crossings (the reading-3 rule of `live-blocks-audible`) does not pick out one word. At the minimum freely reduced length 10 there are 8 confined words in **2 distinct character classes** (e.g. `aBaBBaaBaB` and `aBaBaBBBaa`, a = σ₀, B = σ₁⁻¹). Both are pure braids, so they close to 3-component links.
- Predictions, fixed now: the colour-theta reading gives −12 m_e (the same web), and so does R3, because F(1) = 6 for any pure braid. R1 and R2 need the geometry of the two mapping tori, which is not computed here (no SnapPy in this environment).
So the paper's rules give confined Ξ-like words but no unique one. Colour theta and R3 agree on them, and separating R1/R2 from them needs both the geometry and a Ξ mass law accurate to under 6 MeV, which does not exist. The 12 stays Selected.

## Is the 2 in 12 = 2·6 the slope integer? (2026-12-27)
Inputs: #20087 (merged; any trace that is 1 on each colour order gives 6 on V³ and 0 on every lepton word) and #19859 (open; F_Bor is a Khovanov-type count, the muon's is 1, and a whole number v is left in the slope, v_μ = 1 and v_p = 2).

**What would count as a derivation of n (written before computing).** The hypothesis is m/m_e = n·[(Vol(4₁)/ħ²)·G − c], with c = 6 for the proton and 0 for leptons. A derivation must give (i) a rule fixed in advance that computes n from the word, its closure or its bundle, with no mass used, returning n_μ = 1 and n_p = 2; and (ii) a reason why the colour count sits inside the bracket, i.e. why it is subtracted once per unit of v. Choosing n so that the law fits does not count.

**Result.**
- (ii) cannot be tested on the corpus laws. The muon's n is not free: n multiplies its slope, so its law (m_μ/m_e = Vol(4₁)/ħ², with G = 1 by #19859) fixes n_μ = 1. What the muon cannot test is whether n also multiplies the colour count, because c_μ = 0. The proton has only one law. With 12 = 2·6 fixed, the bracketed form is an algebraic rewriting of the proton law. It holds by construction and carries no new information.
- (i) is exactly #19859's open slope integer. Its table tried eight definitions of v (torus or three-strand bundle of the word, of the letter V, and of the connector; crossings between components; rotations; the (2,1) block; pairs of components), and none gives 1 and 2. The muon connector is conjugate to V, so any rule that reads only the letter V gives the muon and proton the same n.
- So under the bracketed form, the 2 in 12 **is** the slope's 2, and deriving one derives the other. Neither is derived. The 12 is reduced to (slope integer) × (colour count 6), with the 6 now proved (#20087). It stays Selected until the slope integer is derived.

**Photon chain, missing rules (2026-12-27).** #20180 (merged) derives photon counting from the strand sum and a Poisson emission law for a prescribed current. #20294 (open) finds that no γγ word up to 14 crossings emits exactly the photon of `def:photon`, and the vertex photon 1 + xσ₀σ₁⁻¹ never appears. Neither supplies a mass for an unconfined intermediate word or a rule for electron emission at a step. #20294 is consistent with the chain's interior steps not being single-word emissions (only sums of words reach the photon). Both rules stay open, per the owner card of 2026-12-26 11:16:33Z.

**The slope integer, by class (2026-12-27).** The criterion is the one above, fixed before any comparison. The muon enters through its connector (conjugate to V, closure the unknot, one component) and the proton through V³ (the Borromean rings, three components).
- **Class A, functions of the conjugacy class of the letter.** The muon connector is conjugate to V, which is the proton's letter. So every n in this class takes the same value on both. No-go.
- **Class B, extensive in the word,** n(V^k) = k·n(V). With n(V) = 1 from the muon, n(V³) = 3, not 2. No-go. This covers #19859's bundle-of-the-word rows (3 and 6).
- **Class C, functions of the abelianisation** (exponent sum, writhe). V and V³ both have exponent sum 0. No-go.
- **Class D, functions of the image in S₃** (equivalently, of the cycle type, i.e. of the number of components c of the closure). V maps to a 3-cycle (c = 1) and V³ to the identity (c = 3). This class can separate them, but it does not select a value. ⌈c/2⌉, (c+1)/2 and |χ_(2,1)| at q = 1 (−1 on a 3-cycle, 2 on the identity) all give 1 and 2,, while c itself gives 1 and 3 and the sign character gives 1 and 1. These were found by looking at the targets, so none is adopted. A derivation in class D needs a principle fixed in advance that picks one function of the permutation. Of these, only |χ_(2,1)(w)|_{q=1} comes from the trace, being the classical value of the one block the Markov trace hears. That fits ProtonTraceNoGo (a constant can be read only at q = 1), but it is still a post-hoc candidate.
So classes A–C are ruled out. Among the classes tested, only D can separate the two words, and choosing within D would be a new premise. Rules outside these four classes are not excluded. The slope integer stays open, and the S₃ candidates are recorded as found by looking.
Cross-reference: the guessed κ = χ_reg(π_β) of `proton-identity-integer-12.md` §8 (restored and labelled guesswork by open #20215) is also a class D rule. It gives 6 on V³ and 0 on the muon connector, i.e. it reproduces the colour count of #20087, not the slope integer.

## The slope integer from the closure and its bundles (2026-12-28)
Owner, 2026-12-28 20:55Z: "They should take on all of them". [Preregistration](../../computations/probes/proton_slope_integer/PREREGISTRATION.md), [probe](../../computations/probes/proton_slope_integer/probe.py), [output](../../computations/probes/proton_slope_integer/probe.out.txt) (SnapPy, floating point, compared with integers only).

| rule | muon V² (4₁) | proton V³ (Borromean) | tau σ₀⁶σ₁⁻¹ | H1, H2 |
|---|---|---|---|---|
| R1 half the cusps of the braid-axis bundle, (c+1)/2 | 1 | 2 | 1.5 | 2, 2 |
| R2 half the first Betti number of the fibre | 1 | 2 | 2.5 | 4, 4 |
| R3 volume of the closure / Vol(4₁) | 1 | 3.610 | 0 (not hyperbolic) | 7.815, 6.393 |
| R4 half the canonical tetrahedra | 1 | 4 | — | 11, 8 |
| R5 three-strand bundle / punctured-torus bundle, of the letter V | 2 | 2 | | |

- R3 and R4 fail. The proton's own link has volume 3.61·Vol(4₁), not 2.
- R1 and R2 give 1 and 2, but both were found by looking, and they are not whole numbers on the tau. R2 is k − 1 for the homogeneous word V^k, the formula in the number of letters that #19859 called a fit. Neither follows from the premises, so neither is adopted. They disagree on the hyperon words (2 against 4), which would separate them once a hyperon mass law exists.
- The muon needs V² for any invariant of a closure, but the connector V for the count rule G. So no single choice of muon object serves both factors of the slope. This is a further obstruction to deriving v·G as one rule.
- R5 recomputes the reading behind the law. The 2 is exactly Vol(bundle of V over the three-punctured disk)/Vol(bundle of V over the punctured torus). These are the two surfaces of Birman–Hilden (B₃ is the mapping class group of both, and the torus is the double cover of the disk branched at the three punctures). **Lead, not adopted:** the proton uses the disk, where the three strands are separate cusps, and the muon uses the branched torus. If the three distinct colours of #20087 were what makes the proton's strands separate cusps, the 2 would be derived. Nothing in the paper yet says that colour turns a branch point into a cusp.

The slope integer stays open.

**Sibling hints checked (2026-12-28).**
- #20925 (merged) proves that for a fixed braid class the slope of the log-mass cannot be V/ħ² with V ≠ 0; such a slope can live only along Kashaev's sequence (colours growing). There the growth rate of a link is the volume of its own complement. For the Borromean rings that is R3 above, 3.61·Vol(4₁), not 2·Vol(4₁). So the proton law's 2·Vol(4₁) is not the Kashaev growth of the proton's link. It is the volume of the bundle of V over the three-punctured disk (R5), which is the complement of the closure of V together with the braid axis. Any derivation of the slope integer must explain why the proton's Kashaev object is that two-component link and the muon's is 4₁.
- #21190 (merged): the quaternion trace 2·Re ∏(1 + h·eₖ) of the Borromean braid is 2 − 12h² − 6h⁴. Its constant term is 2 for **every** word, the muon's included, so it cannot be the slope integer (class A). Its h² coefficient is −2 × (number of pairs of equal units): 3 + 3 pairs on the six letters of V³ give −12, and the four letters of V² give −4. This is a count of letter pairs, not a derivation of the 12 in the law, and it gives the muon a nonzero constant.
- #21017 (merged) now calls the 12 a fitted integer in `rem:proton-residual-constant-fitted`. This note's findings agree: no route derives it.

## Do the colour axioms force the proton's strands to be cusps? (2026-12-28)
Coordinator's pick (not an owner tap): look for a derivation from the colour axioms, literature first, no mass used.

**Literature: why the ratio is exactly 2.** The three-punctured disk with its outer boundary is the sphere with four punctures S₀,₄. The torus with the four 2-torsion points removed is a double cover of S₀,₄ (the hyperelliptic quotient, branched at the four punctures). It is also a 4-fold cover of the once-punctured torus T₁,₁ (multiplication by 2 has degree 4, and the preimage of 0 is the four 2-torsion points). A monodromy lifts compatibly to both covers (Birman–Hilden; B₃ is the mapping class group of both surfaces), so Vol(S₀,₄-bundle) = (4/2)·Vol(T₁,₁-bundle) = 2·Vol(T₁,₁-bundle) for **every** pseudo-Anosov word. The S₀,₄ bundles are the "Farey manifolds" of Futer–Kalfagianni–Purcell, *Cusp areas of Farey manifolds and applications to knot theory*, IMRN 2010 (arXiv:0808.2716), and of Guéritaud–Futer, *On canonical triangulations of once-punctured torus bundles and two-bridge link complements*, Geom. Topol. 10 (2006) (arXiv:math/0406242). So R5's 2 is a theorem: it is the degree ratio 4/2 of these covers, and it holds for every letter. What is not derived is which surface each particle uses.

**What main says about the three colour points.** `prop:color-elliptic` makes the three colour values the three roots of the colour cubic F(X, z). For every regular z (three distinct colours, D(z) ≠ 0), item 2 builds the elliptic curve E_z: y² = F(X, z), the double cover of the X-line **branched over the three colour roots and ∞**. The colour-tube braid group is B₃ = π₁(𝔥_reg/W), the braids of these three roots (`prop:colour-tube-monodromy-braided`). So main uses both surfaces over the same three distinct colours: the X-line with the roots removed (the disk) and E_z branched over them (the torus). Distinct colours are exactly the regular configuration, where E_z is a smooth torus. Nothing in main makes distinct colours cusps rather than branch points. If anything, the one construction main makes for distinct colours is the branched torus.

**Verdict.** Not forced. The missing premise is one rule, stated before any mass:
> *(S) A word's undressed state is the bundle over the X-line with the three colour roots removed when its closure has one component per colour (the colour count of #20087 is nonzero), and over the branched curve E_z otherwise.*

Under (S):
- the proton V³ (three components, colour count 6) takes the disk, so n = 2;
- the muon connector (one component, colour count 0) takes the torus, so n = 1;
- the electron σ₀σ₁σ₀ (two components, colour count 0) and the tau σ₀⁶σ₁⁻¹ (two components, colour count 0) take the torus, so n = 1. The electron word is periodic (its square is the central Δ²), so its bundle has no volume, which matches the electron being the unit. The tau word maps to the matrix with rows (7, 6) and (1, 1) in SL(2, ℤ), of trace 8, so it is Anosov and its torus bundle is hyperbolic. (S) gives it n = 1. That changes nothing for the tau, whose law already fails (#19859).

(S) also ties the slope integer to the colour count: both are nonzero exactly for words whose closure has one component per colour. That would explain why n multiplies the colour count in the bracketed form. But (S) is a new premise, chosen after seeing the targets 1 and 2, so it is a candidate and not a derivation. The slope integer stays open.

## The slope integer along Kashaev's sequence (2026-12-29)
Owner, 2026-12-29 08:01Z: "continue sibling follow on work". #20925 allows a Vol/ħ² slope only along Kashaev's sequence, so I restated the slope integer there: n(w) = lim (2π/N)·log|⟨L(w)⟩_N| / Vol(4₁), with L(w) fixed in advance as the closure (K1) or the closure plus the braid axis (K2) ([preregistration](../../computations/probes/proton_slope_integer/PREREGISTRATION-kashaev.md), [result](../../computations/probes/proton_slope_integer/RESULT-kashaev.md)).
- K1 gives 0 or 1 for the muon (V or V²) and 3.61 for the proton. K2 gives 2 or 4 for the muon and 6 for the proton.
- **The definition does not fix the integer.** It assigns a value to every word, but never 1 and 2 together. The pair appears only by mixing K1 for the muon with K2 on the proton's letter V instead of its word V³. That is premise (S), chosen after seeing the targets. The slope integer stays open. This line of work stops here unless a new premise appears.

**Independent agreement (2027-01-01).** #21636 and #21637 (merged 2026-12-29) reach the same reading independently: the 2 is the covering ratio of Futer–Kalfagianni–Purcell, and the choice of the axis complement for the proton and the punctured torus for the muon is not derived. F31 stays Selected. Their canonical-count reading of the 12 (12 tetrahedra in the layered triangulation of the bundle of V³) is reading R2 of this note; it removes the dependence on a triangulation but is still a premise. #21939 wires a "cusp-neutral Koszul" derivation of the −12 into Vol II/III; it has not been checked here and is not relied on.

**Review of #21939, #21636 and #21637 (2027-01-01).** Owner, 2027-01-01 15:29Z: "lots landed since you stalled out. review."
- **#21939** (`ProtonTwelveKoszulAugmentationBridge.lean`, `CuspNeutralityAndCrossSectorKoszulBridge.lean`) does not derive the 12. Its main theorem `cusp_neutral_proton_koszul_derivation` takes the 12 as a hypothesis, `hBoundary : m (σ (ε₀ b_bulk)) = 12 * mE`. The "conserved-sum" and "per-tetrahedron" forms (`conserved_sum_and_per_tetrahedron_equivalence`) are algebraic rewritings of the proton law, which is itself assumed (`hProt`). The cusp-excess rule N_sub = ((c − 1)/3)·N_tet gives 12 on the proton's bundle (c = 4, N_tet = 12) and 0 on a one-cusp bundle. The divisor 3 has no stated reason, and the rule reproduces the 12 and the 0 it was built to give, so it was chosen after seeing the target. Its concrete witness `concrete_cusp_neutral_proton_witness` uses the pair (1836, 12), and 1836 is the rounded measured m_p/m_e. So the file's own claim of "0 measured literals" does not hold for that witness.
- **#21636, #21637** prove the 2 as the covering ratio (as in the 12-28 section above) and say openly that the Rule M / Rule T assignment is not derived. Their 12 as a canonical tetrahedron count is reading R2, a premise. Neither chooses a value by the target, and neither derives one.
- So no landed PR gives a new lead on the slope integer. It stays open. The premise still missing is (S) of the 12-28 section.

# Group 2 citation drafts: four batches for owner cards

Drafted 2026-12-29 on branch `claude/citation-audit-1798537797` at `60baca37709`. Nothing in the repository is changed. Each item gives the exact text now in the block (Before) and the proposed text (After). Full source locators and reasons are in `drafts.json` beside this file.

## Batch 1: Q17 to Q26 (categories, surreals, CR geometry) (10 items)

### Q17 (cite-corpus)
File: [folio/quantum-observable-universe/notation/glossary-categorical-bra-ket.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/notation/glossary-categorical-bra-ket.md)

Before:

```text
In any :refterm[braided monoidal category]{#braided-monoidal-category} equipped with an :refterm[exact pairing]{#exact-pairing} $(\eta \colon \mathbf{1} \to Y \otimes X,\; \varepsilon \colon X \otimes Y \to \mathbf{1})$ (and in particular any :refterm[pivotal category]{#pivotal-category}), the braided categorical trace of the rank-one outer product satisfies $\operatorname{tr}_{\mathbf{C}}(\lvert\psi\rangle\langle\eta\rvert) = \langle\eta \mid \psi\rangle \in \operatorname{End}_{\mathbf{C}}(\mathbf{1})$ (for ribbon categories, \cite[Sec.~I.1.5, Lemma~I.1.5.1]{turaev1994}).
```

After:

```text
In any :refterm[braided monoidal category]{#braided-monoidal-category} equipped with an :refterm[exact pairing]{#exact-pairing} $(\eta \colon \mathbf{1} \to Y \otimes X,\; \varepsilon \colon X \otimes Y \to \mathbf{1})$, the braided categorical trace (coevaluation, then the endomorphism, then the braiding $\beta_{Y,X}$, then evaluation) of the rank-one outer product satisfies $\operatorname{tr}_{\mathbf{C}}(\lvert\psi\rangle\langle\eta\rvert) = \langle\eta \mid \psi\rangle \in \operatorname{End}_{\mathbf{C}}(\mathbf{1})$ (Lean `BraidedDualPair.braidedTrace_ketBra_eq_braKet`; for the ribbon trace of a ribbon category, \cite[Sec.~I.1.5, Lemma~I.1.5.1]{turaev1994}).
```

Reason: Corpus Lean proves the braided case, so keep the claim, cite the Lean, and keep Turaev for the ribbon trace only.

### Q18 (narrow)
File: [folio/quantum-observable-universe/quantum-universes/grothendieck-group-of-a-qou-remark.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/quantum-universes/grothendieck-group-of-a-qou-remark.md)

Before:

```text
In a rigid braided category, $\operatorname{dim}_{\mathbf{C}}(X \otimes Y) = \operatorname{dim}_{\mathbf{C}}(X)\operatorname{dim}_{\mathbf{C}}(Y)$ \cite{kassel1995}, so $\operatorname{dim}_{\mathbf{C}} \colon K_0(\mathbf{C}) \to R$ is a ring homomorphism.
```

After:

```text
In a ribbon category, $\operatorname{dim}_{\mathbf{C}}(X \otimes Y) = \operatorname{dim}_{\mathbf{C}}(X)\operatorname{dim}_{\mathbf{C}}(Y)$ \cite[§XIV.4]{kassel1995} (Lean `MathlibExt.RibbonTrace.dimR_tensor`), so $\operatorname{dim}_{\mathbf{C}} \colon K_0(\mathbf{C}) \to R$ is a ring homomorphism.
```

Reason: A rigid braided category alone has no categorical dimension (it needs a twist or pivotal structure).

### Q19 (narrow)
File: [folio/quantum-observable-universe/quantum-universes/tannaka-dual-remark.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/quantum-universes/tannaka-dual-remark.md)

Before:

```text
When $(\mathbf{C}, \tau)$ is neutral Tannakian in the algebraic Tannakian formalism of Neantro Saavedra Rivano \cite{saavedra-rivano1972} and Pierre Deligne \cite{deligne1990}, the :refterm[Tannaka dual]{#tannaka-dual} $G$ is an affine group scheme over $R$ and the reconstruction $\mathbf{C} \simeq \mathrm{Rep}(G)$ holds.
```

After:

```text
When $(\mathbf{C}, \tau)$ is neutral Tannakian over a field $k$ in the algebraic Tannakian formalism of Neantro Saavedra Rivano \cite{saavedra-rivano1972} and Pierre Deligne \cite{deligne1990}, the :refterm[Tannaka dual]{#tannaka-dual} $G$ is an affine group scheme over $k$ and the reconstruction $\mathbf{C} \simeq \mathrm{Rep}(G)$ holds; the cited sources do not cover a base ring $R$ that is not a field.
```

Reason: The block said 'over R', the paper's general commutative ring.

### Q20 (narrow)
File: [folio/quantum-observable-universe/appendix-surreals/algebraic-core-survives.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/appendix-surreals/algebraic-core-survives.md)

Before:

```text
The Costin–Ehrlich–Friedman theorem
\cite{costin-ehrlich-friedman2015} rules out any translation-
invariant measure on the full ring $C(\mathbf{No})$, so no
axiomatic stipulation could install one without contradicting a
proved theorem.
```

After:

```text
Costin, Ehrlich and Friedman
\cite{costin-ehrlich-friedman2015} construct a surreal integral with good
properties only on a restricted class of functions (semi-algebraic, analytic,
meromorphic and, more generally, Écalle–Borel transseriable ones), and prove a
set-theoretic obstruction to extending many larger families of functions
naturally to $\mathbf{No}$; they give no natural integral on the full ring
$C(\mathbf{No})$, and they do not prove that no translation-invariant measure
exists there.
```

Reason: The block claimed a theorem ruling out every translation-invariant measure on C(No) and that stipulating one would contradict a proved theorem.

### Q21 (narrow)
File: [folio/quantum-observable-universe/appendix-surreals/st-is-median-resummation.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/appendix-surreals/st-is-median-resummation.md)

Before:

```text
Reorganising by fixed power $n$ of the coupling gives the partial series $G_n(y) = \sum_{\ell} a_{n,\ell}\,y^{\ell}$; when all the $G_n$ converge with a common radius $R$, the resummed transseries is a well-defined function \cite[§2]{arxiv-2302.08363v2}. The identification above therefore uses, for a transseries $\tilde f$, this convergence of partial series in addition to one-series uniqueness.
```

After:

```text
Reorganising by fixed power $n$ of the coupling gives the partial series $G_n(y) = \sum_{\ell} a_{n,\ell}\,y^{\ell}$; when all the $G_n$ converge with a common radius $R$, the resummed transseries is expected to converge to a well-defined function, which is proved for non-linear ODEs and is otherwise a heuristic \cite[§§1--2]{arxiv-2302.08363v2}. The identification above is therefore conditional on that convergence, which it uses for a transseries $\tilde f$ in addition to one-series uniqueness.
```

Reason: The source proves partial-series convergence only for ODEs and treats the step to the resummed sum as an expectation.

### Q22 (narrow)
File: [folio/quantum-observable-universe/models-of-qous/calabi-yau.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/models-of-qous/calabi-yau.md)

Before:

```text
Because $X$ is hyper-Kähler, the Kähler potential induces a contact form $\varTheta$ on $M$ \cite{boyer-galicki1999}. The Reeb vector field $\xi$ is the restriction of the Hamiltonian vector field of the Kähler potential.
```

After:

```text
The strictly pseudoconvex CR structure on $M$ carries a contact form $\varTheta$, a pseudohermitian structure whose kernel is the CR distribution \cite{dragomir-tomassini2006}. A compact K3 surface has no global Kähler potential; only when $M$ is the link of a hyper-Kähler cone with potential $r^2$ is $\varTheta$ induced by that potential, and then the Reeb vector field $\xi$ is the restriction of the Hamiltonian vector field of $r^2$ \cite{boyer-galicki1999}.
```

Reason: The step 'X hyper-Kähler, so its Kähler potential induces a contact form' fails for a compact K3, which has no global potential.

### Q23 (narrow)
File: [folio/quantum-observable-universe/q-geometry/brings-qou-axiom-map.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/q-geometry/brings-qou-axiom-map.md)

Before:

```text
Because $L_\varTheta$ is alternating and non-degenerate on the rank-$4$ real distribution $H = \ker\varTheta$ \cite{dragomir-tomassini2006}, it furnishes the symplectic pairing that makes $V$ self-dual.
```

After:

```text
Because $L_\varTheta$ is alternating and non-degenerate on the rank-$2$ real distribution $H = \ker\varTheta$ \cite{dragomir-tomassini2006}, it furnishes the symplectic pairing that makes $V$ self-dual.
```

Reason: The companion block rem:brings-qou-4tuple gives M_S as a 3-dimensional strictly pseudoconvex CR manifold, so n = 1 and H has real rank 2.

### Q24 (narrow)
File: [folio/quantum-observable-universe/q-geometry/brings-qou-axiom-map.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/q-geometry/brings-qou-axiom-map.md)

Before:

```text
See Seiberg–Witten \cite{seiberg1994} for the explicit symplectic form and its relation to $\epsilon$.
```

After:

```text
(sentence deleted)
```

Reason: No faithful rewording exists: the source says nothing about epsilon or the Levi form.

### Q25 (narrow)
File: [folio/quantum-observable-universe/quantum-observable-universes/categorical-reeb-brings.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/quantum-observable-universes/categorical-reeb-brings.md)

Before:

```text
The contact identity $\iota_\xi d\varTheta_A = 0$ follows from the Woronowicz structure equations $d\omega_3 = -q^{-1}\omega_+ \wedge \omega_-$.
```

After:

```text
The contact identity $\iota_\xi d\varTheta_A = 0$ follows from Woronowicz's Cartan–Maurer formula $d\omega_1 = \nu\,\omega_0 \wedge \omega_2$ \cite[Table~6]{woronowicz1987-twisted-su2}: writing $\omega_3 = \omega_1$ for the diagonal form and $\omega_\pm$ for the off-diagonal forms $\omega_0, \omega_2$, $d\omega_3$ is a multiple of $\omega_+ \wedge \omega_-$, and $\omega_\pm(e_3) = 0$.
```

Reason: The coefficient -q^{-1} depends on an unstated relabelling and an unstated relation between q and nu.

### Q26 (narrow)
File: [folio/quantum-observable-universe/quantum-observable-universes/levi-generalisation.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/quantum-observable-universes/levi-generalisation.md)

Before:

```text
1. **Kohn--Rossi finite-dimensionality:** The tangential CR complex has finite-dimensional cohomology \cite{kohn-rossi1965, dragomir-tomassini2006}, securing analytic control over $q$-harmonic forms.
```

After:

```text
1. **Kohn--Rossi finite-dimensionality:** On a compact strictly pseudoconvex CR manifold of real dimension $2n+1$, the tangential CR complex has finite-dimensional cohomology in degrees $0 < j < n$ \cite{kohn-rossi1965, dragomir-tomassini2006}, securing analytic control over $q$-harmonic forms in those degrees.
```

Reason: Adds the hypotheses the theorem needs; the degree is written j to avoid a clash with the aether parameter q.

## Batch 2: Q27 to Q34 (Seiberg–Witten, Bring, Sirlin, homological algebra) (10 items)

### Q27 (narrow)
File: [folio/quantum-observable-universe/brings-surface/tetraplectic-sw-localisation-bridge.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/brings-surface/tetraplectic-sw-localisation-bridge.md)

Before:

```text
*In Seiberg–Witten theory \cite{seiberg-witten1994b} the masses of BPS states
and the binding matrix elements are integrals over a $4$-manifold, and path
integrals over :refterm[instanton]{#categorical-instanton} moduli localize \cite{nekrasov2002} at fixed points
classified by tuples of Young tableaux.
```

After:

```text
*In Seiberg–Witten theory \cite{seiberg-witten1994b} the masses of BPS states
are proportional to $|Z|$, with the central charge $Z$ given by periods of the
Seiberg–Witten differential over $1$-cycles of a Riemann surface, the
Seiberg–Witten curve, and path integrals over
:refterm[instanton]{#categorical-instanton} moduli on $\mathbb{R}^4$ localize
\cite{nekrasov2002} at fixed points classified by tuples of Young tableaux.
```

Reason: BPS masses are |Z| from periods over 1-cycles of the Seiberg-Witten curve, not integrals over a 4-manifold.

### Q28 (narrow)
File: [folio/quantum-observable-universe/eightfold-way/klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes-scope.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/eightfold-way/klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes-scope.md)

Before:

```text
Passing from a scalar rank-$1$ $q$-difference equation (single slope, trivial unipotent commutant) to the rank-$3$ companion system of the three-strand Borromean-step ($r = 2$) or figure-eight ($r = 4$) recurrence yields three distinct symmetric slopes $(-r, 0, +r)$ with a three-parameter unipotent Stokes action \cite{ramis-sauloy-zhang2013}.
```

After:

```text
Passing from a scalar rank-$1$ $q$-difference equation (single slope, trivial unipotent commutant) to the rank-$3$ companion system of the three-strand Borromean-step ($r = 2$) or figure-eight ($r = 4$) recurrence yields three distinct symmetric slopes $(-r, 0, +r)$ with a unipotent Stokes action made of one block for each of the three pairs of slopes \cite{ramis-sauloy-zhang2013}.
```

Reason: Three rank-1 slopes give three Stokes blocks (total dimension 4r), not three parameters.

### Q29 (narrow)
File: [folio/quantum-observable-universe/eightfold-way/klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/eightfold-way/klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes.md)

Before:

```text
Over $R$, the conductor-$49$ elliptic factor $E_{\mathrm{Klein}} \colon y^2 + xy = x^3 - x^2 - 2x - 1$ of Klein's genus-$3$ quartic ($\mathrm{Jac}(\Sigma_3) \sim E_{\mathrm{Klein}}^3$) \cite{klein1879, elkies1999} and the three canonical conductor-$50$ elliptic quotients of Bring's genus-$4$ curve ($\mathrm{Jac}(\Sigma_4) \sim E_{50a}^3 \times E_{50b}$) \cite{riera-rodriguez-1992} have strictly negative discriminants and negative rational $j$-invariants $j = c_4^3 / \Delta \in \mathbb{Q}_{< 0}$:
```

After:

```text
Over $R$, the conductor-$49$ elliptic factor $E_{\mathrm{Klein}} \colon y^2 + xy = x^3 - x^2 - 2x - 1$ of Klein's genus-$3$ quartic ($\mathrm{Jac}(\Sigma_3) \sim E_{\mathrm{Klein}}^3$) \cite{klein1879, elkies1999} and the conductor-$50$ elliptic curves $E_{50a,1}$, $E_{50b}$, $E_{50a,3}$ below, the first of which has the $j$-invariant $-\tfrac{25}{2}$ of the curve $E$ with $\mathrm{Jac}(\Sigma_4) \sim E^4$ over $\mathbb{C}$ for Bring's genus-$4$ curve \cite{riera-rodriguez-1992}, have strictly negative discriminants and negative rational $j$-invariants $j = c_4^3 / \Delta \in \mathbb{Q}_{< 0}$:
```

Reason: The source proves one isogeny class over C, not E50a^3 x E50b.

### Q30 (narrow)
File: [folio/quantum-observable-universe/appendix-standard-model/ckm-bridge-one-no-go.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/appendix-standard-model/ckm-bridge-one-no-go.md)

Before:

```text
The conformal automorphism group of :refterm[Bring's surface]{#brings-surface} is $S_5$ \cite{riera-rodriguez-1992}, and its isometries form $S_5 \times \langle c\rangle$.
```

After:

```text
The conformal automorphism group of :refterm[Bring's surface]{#brings-surface} is $S_5$ \cite{riera-rodriguez-1992}. Complex conjugation $c$ of its real defining equations is an anticonformal involution commuting with $S_5$, which permutes the coordinates, and every isometry of the hyperbolic metric is conformal or anticonformal, so the isometries form $S_5 \times \langle c\rangle$.
```

Reason: Riera–Rodríguez prove only Aut = S5 (conformal).

### Q30 (narrow)
File: [folio/quantum-observable-universe/appendix-standard-model/ckm-hodge-dual-coupling.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/appendix-standard-model/ckm-hodge-dual-coupling.md)

Before:

```text
Bring's automorphism group is $S_5$ \cite{braden-disney-hogg-2022}; with the complex conjugation of its real defining equations, its full isometry group is $S_5\times\mathbb{Z}/2$.
```

After:

```text
Bring's conformal automorphism group is $S_5$ \cite{braden-disney-hogg-2022}; complex conjugation of its real defining equations is an anticonformal involution commuting with $S_5$, and since every isometry of the hyperbolic metric is conformal or anticonformal, its full isometry group is $S_5\times\mathbb{Z}/2$.
```

Reason: Riera–Rodríguez prove only Aut = S5 (conformal).

### Q30 (narrow)
File: [folio/quantum-observable-universe/brings-surface/bring-reflection-parity.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/brings-surface/bring-reflection-parity.md)

Before:

```text
Since the conformal automorphism group of Bring's curve is $S_5$ \cite{riera-rodriguez-1992}, the full isometry group of the curve is this group $S_5 \times \langle c \rangle$.*
```

After:

```text
Since the conformal automorphism group of Bring's curve is $S_5$ \cite{riera-rodriguez-1992}, complex conjugation of its real equations is an anticonformal involution commuting with $S_5$, and every isometry of the hyperbolic metric is conformal or anticonformal, the full isometry group of the curve is also $S_5 \times \mathbb{Z}/2$, of order $240$.*
```

Reason: Riera–Rodríguez prove only Aut = S5 (conformal).

### Q31 (attribute)
File: [folio/quantum-observable-universe/knots-particles-confinement/lepton-seifert-cutoff-and-boson-bar-plancherel-order.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/knots-particles-confinement/lepton-seifert-cutoff-and-boson-bar-plancherel-order.md)

Before:

```text
Among all $3! = 6$ permutations $(c_W, c_Z, c_H)$ of $\{4, 6, 8\}$, $(4, 6, 8)$ is the unique monotone assignment; every $c_Z < c_W$ permutation forces $\sin^2\theta_W < 0$, while the swapped $(4, 8, 6)$ assignment reverses bare trace ordering, strictly depresses the scale-free Sirlin Higgs squared-mass ratio \cite{sirlin1980}, and forces $\sin^2\theta_W^{\mathrm{swap}} > \tfrac{3}{8}$ whenever $25 h^2 \ge 1$ \cite{georgi-quinn-weinberg1974}.
```

After:

```text
Among all $3! = 6$ permutations $(c_W, c_Z, c_H)$ of $\{4, 6, 8\}$, $(4, 6, 8)$ is the unique monotone assignment; every $c_Z < c_W$ permutation forces $\sin^2\theta_W < 0$, while the swapped $(4, 8, 6)$ assignment reverses bare trace ordering, strictly lowers the scale-free Higgs squared mass that the model derives from Sirlin's on-shell relation $m_W^2 (1 - m_W^2/m_Z^2) = \pi\alpha/(\sqrt{2}\,G_\mu (1 - \Delta r))$ \cite{sirlin1980} (Lean `zh_swap_falsification_certificate`), and forces $\sin^2\theta_W^{\mathrm{swap}} > \tfrac{3}{8}$ whenever $25 h^2 \ge 1$ \cite{georgi-quinn-weinberg1974}.
```

Reason: Sirlin 1980 has no Higgs ratio; the ratio is the model's own (Lean-proved), built on Sirlin's on-shell relation.

### Q32 (narrow)
File: [folio/quantum-observable-universe/lifting-and-descent/yekutieli-setting-explicit.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/lifting-and-descent/yekutieli-setting-explicit.md)

Before:

```text
the categorical condition is that $\Omega^{1}(A)$ be a dualisable object of constant rank, that is, Kähler differentials finitely generated projective, which for a finitely generated algebra is formal smoothness \cite[II, Thm.~8.15]{hartshorne-1977}, \cite[§17]{grothendieck1967-ega4-4}; it is the hypothesis the Hochschild–Kostant–Rosenberg theorem needs as well \cite{hkr-1962}
```

After:

```text
the categorical condition is that $\Omega^{1}(A)$ be a dualisable object of constant rank, that is, Kähler differentials finitely generated projective; for an integral finitely generated algebra over an algebraically closed field, with that rank equal to the dimension, this is non-singularity \cite[II, Thm.~8.15]{hartshorne-1977}, which is smoothness, the finite-type case of formal smoothness \cite[§17]{grothendieck1967-ega4-4}; it is the hypothesis the Hochschild–Kostant–Rosenberg theorem needs as well \cite{hkr-1962}
```

Reason: Adds the field hypothesis and the rank condition Hartshorne needs, and assigns 'formal smoothness' to EGA IV §17, which is already cited.

### Q33 (narrow)
File: [folio/quantum-observable-universe/lifting-and-descent/yekutieli-mapping-table.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/lifting-and-descent/yekutieli-mapping-table.md)

Before:

```text
Unique MC element in the pronilpotent DG Lie algebra
```

After:

```text
MC element of the pronilpotent DG Lie algebra, up to gauge equivalence
```

Reason: Yekutieli proves MC elements up to gauge equivalence, not uniqueness.

### Q34 (narrow)
File: [folio/quantum-observable-universe/lifting-and-descent/s1-action-and-loop-space.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/lifting-and-descent/s1-action-and-loop-space.md)

Before:

```text
**The operator that is the circle.** On the Hochschild complex of any algebra $A$ there is Connes's operator $B \colon HH_{n}(A) \to HH_{n+1}(A)$, of square zero, which is the algebraic form of the circle action; under the Hochschild–Kostant–Rosenberg isomorphism it becomes the de Rham differential, $B = d$, so the Hochschild complex with $B$ is a mixed complex whose homotopy-fixed points for the circle are the cyclic homology $HC_{\bullet}(A)$ \cite{connes1994}.
```

After:

```text
**The operator that is the circle.** On the Hochschild complex of any algebra $A$ there is Connes's operator $B \colon HH_{n}(A) \to HH_{n+1}(A)$, of square zero, which is the algebraic form of the circle action; under the Hochschild–Kostant–Rosenberg isomorphism it becomes the de Rham differential, $B = d$, so the Hochschild complex with $B$ is a mixed complex whose homotopy orbits for the circle are the cyclic homology $HC_{\bullet}(A)$ \cite{connes1994}, and whose homotopy fixed points are the negative cyclic homology $HC^{-}_{\bullet}(A)$ \cite[§5.1]{loday-1998}.
```

Reason: Fixed points and orbits were swapped.

## Batch 3: Q35 to Q44 (fluids, rigidity, complexity, speculations) (10 items)

### Q35 (narrow)
File: [folio/quantum-observable-universe/fluid-dynamics/q-metric-contact-deformation.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/fluid-dynamics/q-metric-contact-deformation.md)

Before:

```text
Given a divergence-free, non-vanishing Euler field $X$ on $(M^3, g)$, rescaling $X \mapsto X / |X|_g^2$ and factoring the metric maps $X$ to the Reeb vector field of a contact form on $(M^3, \tilde g)$.
```

After:

```text
Given a non-vanishing rotational Beltrami field $X$ on $(M^3, g)$, a steady Euler field with $\operatorname{curl} X = f X$ for a function $f$ without zeros, the form $g(X, \cdot)$ is contact and the rescaling $X \mapsto X / |X|_g^2$ maps $X$ to its Reeb vector field, for a metric $\tilde g$ adapted to that form; conversely every Reeb field is such a Beltrami field for an adapted metric \cite{etnyre-ghrist2000}.
```

Reason: Not every divergence-free non-vanishing steady Euler field is a reparametrised Reeb field; the correspondence covers rotational Beltrami fields.

### Q36 (cite-corpus)
File: [folio/quantum-observable-universe/information-theory/swampland-island-of-consistency.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/information-theory/swampland-island-of-consistency.md)

Before:

```text
The genus-$4$ hyperbolic structure realising this value is rigid. By Mostow rigidity \cite{mostow1968,prasad1973}, a finite-volume hyperbolic structure of dimension at least three admits no continuous deformation.
```

After:

```text
The genus-$4$ hyperbolic structure realising this value is isolated by its symmetry: hyperbolic structures on a closed genus-$4$ surface form a Teichmüller space of complex dimension $3g - 3 = 9$, and requiring a faithful $S_5$-action singles out Bring's surface ([the Descartes theorem](#thm:descartes), item 1). Mostow rigidity \cite{mostow1968,prasad1973}, by contrast, forbids continuous deformation of a finite-volume hyperbolic structure only in dimension at least three.
```

Reason: Mostow rigidity needs dimension at least 3; the genus-4 structure is pinned by the S5 selection, which the corpus proves.

### Q37 (narrow)
File: [folio/quantum-observable-universe/stochastic-mechanics/phi-q-aj-machinery-identification-details.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/stochastic-mechanics/phi-q-aj-machinery-identification-details.md)

Before:

```text
The two regimes are related by the modular $S$-transform $q \leftrightarrow \tilde{q} = e^{2\pi i / \tau}$ (cf. the $\mathrm{SL}_2(\mathbb{Z})$ cocycle relating fundamental solutions at $\tau$ and $-1/\tau$ in \cite[§1]{garoufalidis-wheeler-modular}).
```

After:

```text
The two regimes are related by the modular $S$-transform $q \leftrightarrow \tilde{q} = e^{-2\pi i / \tau}$ (cf. the $\mathrm{SL}_2(\mathbb{Z})$ cocycle relating fundamental solutions at $\tau$ and $-1/\tau$ in \cite[§1]{garoufalidis-wheeler-modular}).
```

Reason: Sign error in the exponent.

### Q38 (narrow)
File: [folio/speculative-open-problems/p-vs-np-framing/qou-p-neq-np.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/speculative-open-problems/p-vs-np-framing/qou-p-neq-np.md)

Before:

```text
For the Jones polynomial $V_L(t)$, exact evaluation is $\#\mathrm{P}$-hard outside eight roots of unity of orders $\{1, 2, 3, 4, 6\}$ \cite{jaeger1990,vertigan2005}, while additive approximation at primitive roots of unity of orders outside the tractable set is $\mathrm{BQP}$-complete \cite{freedman2003,aharonov2009}.
```

After:

```text
For the Jones polynomial $V_L(t)$, exact evaluation is $\#\mathrm{P}$-hard outside eight roots of unity of orders $\{1, 2, 3, 4, 6\}$ \cite{jaeger1990,vertigan2005}, while additive approximation of the Jones polynomial of the plat closure of a braid at a primitive root of unity $e^{2\pi i/k}$ with $k \ge 5$, $k \ne 6$, to within the additive error normalised as in \cite{aharonov2009}, is $\mathrm{BQP}$-complete \cite{freedman2003,aharonov2009}.
```

Reason: Narrows to plat closures, k >= 5 outside the tractable set, and the additive-error normalisation of the source.

### Q39 (narrow)
File: [folio/speculative-open-problems/q-geometric-langlands/quantum-langlands-dual.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/speculative-open-problems/q-geometric-langlands/quantum-langlands-dual.md)

Before:

```text
The Iwahori–Hecke algebra $H_n(q)$ admits a quantum Langlands dual $H_n(q^{-1})$ obtained by inverting the deformation parameter, in the sense of the deformed-$W$-algebra duality $W_{q,t}(\mathfrak{g}) = W_{t,q}({}^L\mathfrak{g})$ \cite{frenkel-reshetikhin1998}. Under Cartan-folding, this duality satisfies:
```

After:

```text
The Iwahori–Hecke algebra $H_n(q)$ admits a quantum Langlands dual $H_n(q^{-1})$ obtained by inverting the deformation parameter, by analogy with the deformed-$W$-algebra duality $W_{q,t}(\mathfrak{g}) \simeq W_{t,q}(\mathfrak{g})$, which holds for simply-laced $\mathfrak{g}$, where ${}^L\mathfrak{g} = \mathfrak{g}$; for non-simply-laced $\mathfrak{g}$, $W_{q,t}(\mathfrak{g})$ is not isomorphic to $W_{t,q}({}^L\mathfrak{g})$ \cite[§1, §4.1]{frenkel-reshetikhin1998}. Under Cartan-folding, we conjecture that a duality of this kind satisfies:
```

Reason: Restricts the duality to the simply-laced case and makes the folding items conjectures, since items 2 and 3 rest on the non-simply-laced case that fails.

### Q40 (narrow)
File: [folio/speculative-open-problems/riemann-hypothesis-framing/rh-associator-gamma-relations.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/speculative-open-problems/riemann-hypothesis-framing/rh-associator-gamma-relations.md)

Before:

```text
The 2-cycle and hexagon relations, without the pentagon, force the even depth-one values $z_{2k} = -B_{2k}\mu^{2k}/(2\,(2k)!)$ and leave the odd ones free, as verified in exact rational arithmetic through degree $6$ on a general group-like $\Phi$; for associators, which also satisfy the pentagon, this is \cite[Cor.~0.4]{enriquez2006}.
```

After:

```text
For associators, which satisfy the 2-cycle, hexagon and pentagon relations, the even depth-one values are $z_{2k} = -B_{2k}\mu^{2k}/(2\,(2k)!)$ \cite[Cor.~0.4]{enriquez2006} (Lean `depthOne_eq_bernoulli`, whose proof uses the pentagon only on commuting arguments). That the 2-cycle and hexagon relations alone force these values and leave the odd ones free is conjectural; it is verified in exact rational arithmetic through degree $6$ on a general group-like $\Phi$.
```

Reason: Enriquez (and the corpus Lean) cover associators, which satisfy the pentagon; the pentagon-free claim is only checked through degree 6.

### Q41 (narrow)
File: [folio/speculative-open-problems/riemann-hypothesis-framing/rh-period-spectral-duality.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/speculative-open-problems/riemann-hypothesis-framing/rh-period-spectral-duality.md)

Before:

```text
That refutes the $\varepsilon = 0$ bound $|M(n)| = O(\sqrt{n})$, a strengthening of the original Mertens conjecture, which Odlyzko and te Riele disproved \cite{odlyzko-te-riele1985}.
```

After:

```text
That refutes the $\varepsilon = 0$ bound $|M(n)| = O(\sqrt{n})$, a weakening of the original Mertens conjecture $|M(n)| < \sqrt{n}$, which Odlyzko and te Riele disproved \cite{odlyzko-te-riele1985}.
```

Reason: O(sqrt n) is weaker than |M(n)| < sqrt n, and what was disproved is the latter.

### Q42 (narrow)
File: [folio/speculative-open-problems/vol41-transcendence-framing/vol41-weight-two-requirements.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/speculative-open-problems/vol41-transcendence-framing/vol41-weight-two-requirements.md)

Before:

```text
In an $f$-alphabet in the style of Brown \cite{brown2012-mtm-over-z}, adapted to mixed Tate motives over $\mathbb{Z}[\zeta_6, 1/6]$ \cite{deligne2010}, one writes $\mathrm{Li}_2^{\mathfrak m}(\zeta_6) = c\,f_2 + r\,(2\pi i)^2$ with rational $c$, $r$.
```

After:

```text
In an $f$-alphabet in the style of Brown \cite{brown2012-mtm-over-z}, adapted to mixed Tate motives over $\mathbb{Z}[\zeta_6, 1/6]$ \cite{deligne2010}, one writes $\mathrm{Li}_2^{\mathfrak m}(\zeta_6) = c\,f_2^{(6)} + r\,(2\pi i)^2$ with rational $c$, $r$, where $f_2^{(6)}$ is a weight-two generator over $\mathbb{Z}[\zeta_6, 1/6]$; over $\mathbb{Z}$, Brown's $f_2$ is the image of $\zeta^{\mathfrak m}(2)$, a multiple of $(2\pi i)^2$.
```

Reason: Renames the generator so it is not confused with Brown's f_2.

### Q43 (narrow)
File: [folio/speculative-open-problems/yang-mills-framing/ym-coamenability-and-continuum-walls.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/speculative-open-problems/yang-mills-framing/ym-coamenability-and-continuum-walls.md)

Before:

```text
By Banica's coamenability criterion for free orthogonal quantum groups, recalled in \cite[Rem.~5.7]{bichon-derijdt-vaes2006} (cf. \cite{banica1998-quantum-subfactors}), a Temperley--Lieb fusion category $\mathrm{TL}(\delta)$ is coamenable—allowing direct dimension-matching fibre reconstruction—if and only if its classical fundamental Frobenius--Perron dimension equals $2$, selecting $\mathrm{SU}_q(2)$ uniquely (whereas rank-three $\mathrm{SO}(3)_q$ and $(G_2)_q$ fusion channels grow at exponential rates bounded below by $9^k$ and $49^k$).
```

After:

```text
By Banica's coamenability criterion for free orthogonal quantum groups, recalled in \cite[Rem.~5.7]{bichon-derijdt-vaes2006} (cf. \cite{banica1998-quantum-subfactors}), the compact quantum group $A_o(F)$, whose representation category is a Temperley--Lieb category, is coamenable if and only if $\dim F = 2$, which selects $\mathrm{SU}_q(2)$; coamenability is a property of the quantum group, that is of the fibre functor, not of the fusion category alone.
```

Reason: Moves coamenability from the fusion category to the quantum group, which is what the source proves.

### Q44 (narrow)
File: [folio/quantum-observable-universe/gravity-spacetime/q-holography-two-regime-prior-art.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/gravity-spacetime/q-holography-two-regime-prior-art.md)

Before:

```text
For $q = e^{i\pi b}$ on the unit circle it is the analytic continuation of their eq. (2.19) to non-integer weight; for $0 < q < 1$ it is a convergent infinite product.
```

After:

```text
For $q = e^{i\pi b^2}$ on the unit circle it is the analytic continuation of their eq. (2.19) to non-integer weight; for $0 < q < 1$ it is a convergent infinite product.
```

Reason: Missing square on b.

## Batch 4: Q45 to Q51 (knots, Hecke, nuclear, astrophysics) (9 items)

### Q45 (narrow)
File: [folio/quantum-observable-universe/mass-habiro-plancherel/knot-cyclotomic-expansion-proof.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/mass-habiro-plancherel/knot-cyclotomic-expansion-proof.md)

Before:

```text
*Item 3.* By the theorem of Murakami and Murakami \cite[§§3--4]{murakami-murakami2001} Kashaev's $R$-matrix is, at such an $r$, a twist of the one that defines $J_N$, and the twist does not change the number by which the partly closed braid acts. $\square$
```

After:

```text
*Item 3.* By the theorem of Murakami and Murakami \cite[§§3--4]{murakami-murakami2001} Kashaev's $R$-matrix is, at such an $r$, conjugate by a change of basis to the one that defines $J_N$, up to a scalar factor. Conjugation does not change the number by which the partly closed braid acts, and the scalar factor, raised to the writhe $w$, is removed by the framing correction $u^{-(\nu^2-1)w}$ above, so that number is unchanged. $\square$
```

Reason: Replaces 'twist', which is not the source's notion.

### Q46 (narrow)
File: [folio/quantum-observable-universe/mass-archimedean-realisation/figure-8-archimedean-illustration.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/mass-archimedean-realisation/figure-8-archimedean-illustration.md)

Before:

```text
The figure-8 knot $4_1$ is the smallest hyperbolic knot
\cite{thurston1978, cao-meyerhoff2001} and serves as the cleanest illustration of the
dual existence forced by
[Uniqueness of the archimedean realization functor (Bloch-Suslin pentagon, conditional)](#prop:archimedean-functor-uniqueness):
*algebraic / motivic in the :refterm[aether]{#aether}, transcendental in the
laboratory*.
```

After:

```text
The figure-8 knot $4_1$ is the hyperbolic knot whose complement has the smallest volume
\cite{cao-meyerhoff2001} and serves as the cleanest illustration of the
dual existence forced by
[Uniqueness of the archimedean realization functor (Bloch-Suslin pentagon, conditional)](#prop:archimedean-functor-uniqueness):
*algebraic / motivic in the :refterm[aether]{#aether}, transcendental in the
laboratory*.
```

Reason: Says 'smallest' in the sense the source proves and drops Thurston from this claim (Thurston is still cited at line 86 for the two ideal tetrahedra).

### Q47 (narrow)
File: [folio/quantum-observable-universe/mass-archimedean-realisation/torus-link-simplicial-volume-zero.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/mass-archimedean-realisation/torus-link-simplicial-volume-zero.md)

Before:

```text
The complement of a torus link is a union of circles, and Gromov showed that the simplicial volume of such spaces is zero \cite{gromov1982}.
```

After:

```text
The complement of a torus link is Seifert fibred, a union of disjoint circles fibring it over a $2$-orbifold, and Gromov showed that the simplicial volume of Seifert fibred manifolds is zero \cite{gromov1982}.
```

Reason: 'A union of circles' is not the property Gromov uses; the property is the Seifert fibration, which torus-link complements have.

### Q48 (narrow)
File: [folio/quantum-observable-universe/mass-habiro-plancherel/lr-coefficient-hecke.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/mass-habiro-plancherel/lr-coefficient-hecke.md)

Before:

```text
The operator-valued Wenzl 1988 sub-lemma 2.1 (pole order of the seminormal diagonal entry \cite[Lemma~2.1]{wenzl1988}) sums per $(\mu, \nu)$ block with multiplicity $c^\lambda_{\mu\nu}$:
```

After:

```text
By the restriction above, the character sums per $(\mu, \nu)$ block with multiplicity $c^\lambda_{\mu\nu}$, the block operators $A^\lambda_{\mu\nu}$ being built from Wenzl's seminormal coefficients, which satisfy the identities of \cite[Lemma~2.1]{wenzl1988}:
```

Reason: Wenzl Lemma 2.1 gives identities for seminormal coefficients, not sums; the block sum comes from the Lean-proved restriction.

### Q49 (attribute)
File: [folio/quantum-observable-universe/particles-defined/surface-symmetry-skin-and-alpha-quartet.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/particles-defined/surface-symmetry-skin-and-alpha-quartet.md)

Before:

```text
Finally, write $P_1(f) = 1 - 6 f(1 - f)$ and $P_2(f) = -4 f(1 - f)(1 - 2 f)$ for the first two Strutinsky polynomials \cite{strutinsky1967}, with antiderivatives $F_1(f) = f - 3 f^2 + 2 f^3$, $F_2(f) = -2 f^2 + 4 f^3 - 2 f^4$, and $F_{12}(f) = -2 f^2 + 12 f^3 - 26 f^4 + 24 f^5 - 8 f^6$.
```

After:

```text
Finally, write $P_1(f) = 1 - 6 f(1 - f)$ and $P_2(f) = -4 f(1 - f)(1 - 2 f)$, with antiderivatives $F_1(f) = f - 3 f^2 + 2 f^3$, $F_2(f) = -2 f^2 + 4 f^3 - 2 f^4$, and $F_{12}(f) = -2 f^2 + 12 f^3 - 26 f^4 + 24 f^5 - 8 f^6$.
```

Reason: P_1 is the shifted Legendre polynomial of degree 2 but P_2 is not the degree-3 one, so no rename is correct.

### Q50 (attribute)
File: [folio/quantum-observable-universe/observations/triton-axial-mec-and-zerofit-h2o-lvap-comparison.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/observations/triton-axial-mec-and-zerofit-h2o-lvap-comparison.md)

Before:

```text
Because central $Y_0$ crossed-$\Delta(1232)$ axial exchange cancels identically on $(0s)^3$ while $S \leftrightarrow D$ tensor $Y_2$ $\Delta(1232)$ exchange reinforces $M_{\mathrm{GT}}$ against Hall--Post $D$-state depolarization $-\tfrac{2}{3} P_D$ (Items 1--2) \cite{ericson-weise1988,schiavilla1998,baroni2016} (cf. the $\Delta$-mediated three-nucleon force of \cite{fujita-miyazawa1957}), the discrete $\Lambda_{\mathrm{FCC}}$ $K_3$ arms reduce the half-life residual more than ninefold, from $-3.00\%$ to $+0.326\%$ ($f_\pi = \hbar_q m_{\mathfrak{p}}$) and $+0.442\%$ ($f_\pi = m_{\mathfrak{p}}/[9]_{q_0}$):
```

After:

```text
Because central $Y_0$ crossed-$\Delta(1232)$ axial exchange cancels identically on $(0s)^3$ while $S \leftrightarrow D$ tensor $Y_2$ $\Delta(1232)$ exchange reinforces $M_{\mathrm{GT}}$ against the $D$-state depolarization $-\tfrac{2}{3} P_D$ (Items 1--2) \cite{ericson-weise1988,schiavilla1998,baroni2016} (cf. the $\Delta$-mediated three-nucleon force of \cite{fujita-miyazawa1957}), the discrete $\Lambda_{\mathrm{FCC}}$ $K_3$ arms reduce the half-life residual more than ninefold, from $-3.00\%$ to $+0.326\%$ ($f_\pi = \hbar_q m_{\mathfrak{p}}$) and $+0.442\%$ ($f_\pi = m_{\mathfrak{p}}/[9]_{q_0}$):
```

Reason: Hall-Post 1967 does not treat the D-state reduction; the name is dropped (Blin-Stoyle source pending Q90).

### Q50 (attribute)
File: [folio/quantum-observable-universe/observations/triton-axial-mec-and-zerofit-h2o-lvap-comparison.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/observations/triton-axial-mec-and-zerofit-h2o-lvap-comparison.md)

Before:

```text
A1: $\Lambda_{\mathrm{FCC}}$ $K_3$ Hall--Post + $\Delta$-MEC ($f_\pi = \hbar_q m_{\mathfrak{p}}$)
```

After:

```text
A1: $\Lambda_{\mathrm{FCC}}$ $K_3$ $D$-state depolarization + $\Delta$-MEC ($f_\pi = \hbar_q m_{\mathfrak{p}}$)
```

Reason: Table arm A1 label; numbers unchanged.

### Q50 (attribute)
File: [folio/quantum-observable-universe/observations/triton-axial-mec-and-zerofit-h2o-lvap-comparison.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/observations/triton-axial-mec-and-zerofit-h2o-lvap-comparison.md)

Before:

```text
A2: $\Lambda_{\mathrm{FCC}}$ $K_3$ Hall--Post + $\Delta$-MEC ($f_\pi = m_{\mathfrak{p}}/[9]_{q_0}$)
```

After:

```text
A2: $\Lambda_{\mathrm{FCC}}$ $K_3$ $D$-state depolarization + $\Delta$-MEC ($f_\pi = m_{\mathfrak{p}}/[9]_{q_0}$)
```

Reason: Table arm A2 label; numbers unchanged.

### Q51 (keep)
File: [folio/quantum-observable-universe/predicted-spectra/tilting-module-rigidity-context.md](https://github.com/litlfred/qou/blob/76edbcd8966/folio/quantum-observable-universe/predicted-spectra/tilting-module-rigidity-context.md)

Before:

```text
Compact luminous sources at $z \approx 4\text{--}9$ discovered in James Webb Space Telescope slitless and prism surveys by **Jorryt Matthee** et al. \cite{matthee2024} and **Jenny E. Greene** et al. \cite{greene2024} exhibit compact red continua and broad $\mathrm{H}\alpha$ emission, providing the empirical setting in which spectrahedral boundary condensation and local $q$-gradients are confronted below.
```

After:

```text
Compact luminous sources at $z \approx 4\text{--}9$ discovered in James Webb Space Telescope slitless and prism surveys by **Jorryt Matthee** et al. \cite{matthee2024} and **Jenny E. Greene** et al. \cite{greene2024} exhibit compact red continua and broad $\mathrm{H}\alpha$ emission, providing the empirical setting in which spectrahedral boundary condensation and local $q$-gradients are confronted below.
```

Reason: The sentence as it now stands (after commit 975d7c37f89) is true to both sources: it no longer claims dust-poor gas or dense envelopes.


## Added to batch 2: Q20b (knock-on of Q20)

The blind re-check of batch 1 found that `appendix-surreals/analytic-obstructions.md` and the `costin-ehrlich-friedman2015` reference note still make the stronger claim Q20 removed.

File: [folio/quantum-observable-universe/appendix-surreals/analytic-obstructions.md](https://github.com/litlfred/qou/blob/a1c32b1de98/folio/quantum-observable-universe/appendix-surreals/analytic-obstructions.md)

1. "The shortcut of axiomatising a single integration operator on $\mathbf{No}$ is mathematically closed." becomes "The shortcut of axiomatising a single integration operator on $\mathbf{No}$ has no support in the literature."
2. Negative bullet: "Set-theoretic obstructions rule out extending the integral to a translation-invariant operator on the full ring … and no measure on $C(\mathbf{No})$ can simultaneously be translation-invariant, $\sigma$-additive, and non-degenerate." becomes "Set-theoretic obstructions rule out naturally extending many larger families of functions to $\mathbf{No}$, so no integral on the full ring $C(\mathbf{No})$ of continuous surreal-valued functions is available. The order topology on $\mathbf{No}$ is totally disconnected, and $C(\mathbf{No})$ contains functions whose "support" violates well-ordering." (the measure sentence is dropped).
3. §0: "No measure on all of $C(\mathbf{No})$ is postulated. That object does not exist." becomes "No measure on all of $C(\mathbf{No})$ is postulated; none is known to exist."
4. Reference note: "proves set-theoretic obstructions ruling out a translation-invariant integration operator on the full ring" becomes "proves set-theoretic obstructions to naturally extending many larger families of functions, and gives no integral on the full ring".

Reason: CEF prove an obstruction to natural extensions, not the non-existence of every translation-invariant measure.

## Added to batch 3: Q136 (found by the batch 2 re-check)

File: [klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes.md](https://github.com/litlfred/qou/blob/15347d52bfb/folio/quantum-observable-universe/eightfold-way/klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes.md), its `-scope.md`, and the docstrings of `QOU/EightfoldWay/KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.lean` (comments only; no Lean statement or name changes).

Two curve labels are wrong (checked with PARI `ellglobalred` and `ellap`):

- The curve called $E_{50b}$, $[0,2,0,1,2]$ ($\Delta = -1600$, $j = -64/25$), has conductor **320**, not 50.
- The curve called $E_{50a,3}$, $[1,1,1,-3,1]$ ($j = -121945/32$), has conductor 50 but is **not** isogenous to 50a1 over ℚ: its $a_p$ are those of 50a1 multiplied by $(p/5)$, so it is the quadratic twist of 50a1 by ℚ(√5), in class 50b.
- Over ℚ, Braden–Disney-Hogg (Prop. 4.5) give Jac(Bring) ~ (50a)⁴, so the Lean docstring's Jac(Σ₄) ~ E_{50a}³ × E_{50b} is wrong over ℚ.

Draft: rename the three curves $E_{50a}$, $E_{320}$, $E_{50b}$ with their conductors stated; the item heading becomes "Klein's elliptic quotient and three curves related to Bring's"; the scope note's $j(E_{\mathrm{Bring}}) \in \{\dots\}$ becomes "$j(E_{\mathrm{Bring}}) = -\tfrac{25}{2}$; the other two curves have $j = -\tfrac{64}{25}$ and $-\tfrac{121945}{32}$"; Lean docstrings say the same. Every computed $c_4$, $\Delta$, $j$ stays as it is (all correct).

A **:defterm[quantum universe]{#quantum-universe}** is a ring-free pair $(\mathbf{C}, A)$ consisting of:
1. a balanced :refterm[braided monoidal category]{#braided-monoidal-category} $(\mathbf{C}, \otimes, \mathbf{1}, \beta, \theta)$ ([monoidal category](#def:rigid-monoidal-category)), equipped with a braiding $\beta_{V,W} \colon V \otimes W \xrightarrow{\sim} W \otimes V$ and a balancing twist $\theta_X \colon X \xrightarrow{\sim} X$, with no commutative ground ring, preadditivity, linearity, or kernel assumption imposed on $\mathbf{C}$ itself (\cite{lawvere1963}, \cite{toen-vaquie2009}), and
2. a distinguished Hopf--Haar aether object $A \in \mathrm{Ob}(\mathbf{C})$ carrying an associative unital multiplication $(\mu, \eta)$, a coassociative counital comultiplication $(\Delta, \varepsilon)$, an involutive braided anti-automorphic antipode $S$, and a left- and right-invariant **Haar integral** $\int_A \colon A \to \mathbf{1}$ satisfying $(\mathrm{id}_A \otimes \int_A) \circ \Delta = \eta \circ \int_A = (\int_A \otimes \mathrm{id}_A) \circ \Delta$ and normalisable, that is, $c = \int_A \circ \eta$ is invertible in $\mathrm{End}(\mathbf{1})$, so that $c^{-1} \int_A$ is a normalised Haar integral (\cite{vandaele1998}, \cite{lyubashenko1995}),

satisfying the following three axioms:
1. **(Temporal braiding)** The ordering $\prec_\beta$ induced by the braiding $\beta_{V,W} \colon V \otimes W \xrightarrow{\sim} W \otimes V$ on braid words is well-founded.
2. **(Frame coaction)** Every object $X \in \mathrm{Ob}(\mathbf{C})$ carries a **frame coaction** $\delta_X \colon X \to A \otimes X$ assembling into a natural transformation $\delta \colon \mathrm{Id}_{\mathbf{C}} \Rightarrow A \otimes \mathrm{Id}_{\mathbf{C}}$, so that $(\mathrm{id}_A \otimes f) \circ \delta_X = \delta_Y \circ f$ for every morphism $f \colon X \to Y$ (\cite{bartlett-rudolph-spekkens2007}, \cite{giacomini-castro-ruiz-brukner2019}, \cite{vanrietvelde-hohn-giroud-castro-ruiz2020}):

```tex
\begin{equation}\label{eq:qu-frame-coaction-naturality}
\begin{tikzcd}[row sep=2.5em, column sep=4em]
  X \ar[r, "\delta_X"] \ar[d, "f"']
  & A \otimes X \ar[d, "\mathrm{id}_A \otimes f"]
  \\
  Y \ar[r, "\delta_Y"']
  & A \otimes Y
\end{tikzcd}
\end{equation}
```

Contracting $\delta_X$ against the Haar evaluation pairing $\mathrm{ev}_A = \int_A \circ\, \mu \colon A \otimes A \to \mathbf{1}$ defines the dual **convolution action**
$$
  \triangleright_X \;:=\; \lambda_X \circ (\mathrm{ev}_A \otimes \mathrm{id}_X) \circ \alpha_{A,A,X}^{-1} \circ (\mathrm{id}_A \otimes \delta_X) \colon A \otimes X \longrightarrow X,
$$
which inherits naturality in $X$: $f \circ \triangleright_X = \triangleright_Y \circ (\mathrm{id}_A \otimes f)$ for every $f \colon X \to Y$.
3. **(Symmetric Frobenius truncations)** On each finite-rank Peter--Weyl subcoalgebra truncation $A_{\le J}$ carrying the coevaluation and [snake identities](#def:snake-identity) of a [Frobenius--Hopf aether](#def:frobenius-hopf-aether), the left and right categorical traces on $\mathrm{End}_{\mathbf{C}}(A_{\le J})$ coincide in $\mathrm{End}_{\mathbf{C}}(\mathbf{1})$. No global coevaluation $\mathbf{1} \to A \otimes A$ or identification $\Delta = \Delta_{\mathrm{Frob}}$ is imposed on full $A$, avoiding Pareigis's finite-projectivity collapse (\cite{pareigis1971}) so that infinite coordinate Hopf algebras such as $\mathcal{O}(\mathrm{SU}(2))$ and their braided deformations inhabit the axioms directly. (At the classical symmetric point on $\mathcal{O}(G)$ and on Cartan weight-centralizer endomorphism algebras the untwisted $\nu = \mathrm{id}$ trace equality holds directly; when a braided Haar state carries a modular Nakayama automorphism $\nu$, one has $\mathrm{tr}_L(f) = \mathrm{tr}_R(\nu \circ f)$ on $A_{\le J}$, while representation traces remain untwisted through $\theta$.)
4. **(Causal vacuum presheaf)** The well-founded order of (1) generates a distributive lattice of causal prefixes, covered by finite joins (\cite{birkhoff1937}, \cite{johnstone2002}, C2.1). The closed diagrams $\mathrm{End}_{\mathbf{C}}(\mathbf{1}_a)$ available at each prefix $a$ form a presheaf of commutative monoids on it, with restrictions $\mathrm{End}_{\mathbf{C}}(\mathbf{1}_b) \to \mathrm{End}_{\mathbf{C}}(\mathbf{1}_a)$ for $a \le b$. Its units, the multiplicative shadow of a chirality, form a presheaf of groups with inversion natural in restriction, and they glue over a join wherever the monoids do ([chirality pullback](#prop:chirality-pullback)).

**Models over a commutative ring.** Given a commutative counting ring $R$, a **model of a quantum universe** over $R$ is a triple $(\mathbf{C}, A, \tau)$ equipping a quantum universe $(\mathbf{C}, A)$ with a strong monoidal **transcription functor** (\cite{lawvere1963}, \cite{lack2004})
$$
  \tau \colon \mathbf{C} \xrightarrow{\ \tau_{\mathcal{D}}\ } \mathcal{D}_R \xrightarrow{\ F\ } R\text{-}\mathbf{Mod}
$$
factoring through an $R$-linear balanced braided monoidal category $\mathcal{D}_R$ equipped with a faithful $R$-linear strong monoidal fibre functor $F \colon \mathcal{D}_R \to R\text{-}\mathbf{Mod}$, such that on the transcribed target $\mathcal{D}_R$:
1. **(Unit simplicity)** Scalar multiplication identifies the counting ring with the transcribed vacuum endomorphisms: $R \xrightarrow{\ \sim\ } \mathrm{End}_{\mathcal{D}_R}(\mathbf{1}_R)$, $r \mapsto r \cdot \mathrm{id}_{\mathbf{1}_R}$.
2. **(Universal first-order calculus)** The transcribed multiplication $\tau_{\mathcal{D}}(\mu) \colon \tau_{\mathcal{D}}(A) \otimes \tau_{\mathcal{D}}(A) \to \tau_{\mathcal{D}}(A)$ admits a kernel $\Omega^1(\tau_{\mathcal{D}} A) = \ker \tau_{\mathcal{D}}(\mu)$ in $\mathcal{D}_R$.
3. **(Causal chirality descent)** The transcribed vacuum endomorphisms $\mathrm{End}_{\mathcal{D}_R}(\mathbf{1}_a)$ form a presheaf of commutative rings on the causal prefixes of (4) whose underlying monoid presheaf is the image of (4), and whose restrictions send the loop value $\delta_b$ to $\delta_a$; and chirality roots glue: if $u_a$ and $u_b$ solve $u^2 + \delta u + 1 = 0$ and agree on $a \wedge b$, there is exactly one root on $a \vee b$ restricting to both. Each root is a unit of (4) whose inverse is its partner root $-u - \delta$ ([chirality pullback](#prop:chirality-pullback)), so this condition refines (4) to the $\mathbb Z/2$-torsor of roots, the étale double cover $\mathrm{Spec}\, R[q]/(q^2 + \delta q + 1)$ where $\delta^2 - 4$ is a unit; it is the descent property of that torsor (\cite{milne2013}), and ring gluing implies it ([causal chirality sheaf](#prop:causal-chirality-sheaf)).

Rigidity and inner-product structures are not required here. Duals for arbitrary objects are imposed in [Quantum Observable Universes](#chap:qou), on models of a :refterm[quantum observable universe]{#quantum-observable-universe}, where they carry antiparticles and allow braid strands to close into links, and positive-definite unitarity emerges there as a theorem rather than an axiom.

**On the transcription functor and its observable quotient.** Global faithfulness of $\tau$ on raw $\mathbf{C}$ is not assumed: any strong monoidal functor $\tau \colon \mathbf{C} \to R\text{-}\mathbf{Mod}$ factors canonically as $\mathbf{C} \twoheadrightarrow \mathbf{C}_\tau \hookrightarrow R\text{-}\mathbf{Mod}$ through its faithful **observable quotient** $\mathbf{C}_\tau$ modulo $\ker \tau$, accommodating unfaithful finite-rank braid representations at four or more strands (\cite{cooper-long1997}, \cite{bigelow1999}). Moreover, $\tau$ is strong monoidal rather than braided into $(R\text{-}\mathbf{Mod}, \mathrm{flip})$: because $R\text{-}\mathbf{Mod}$ carries only the symmetric flip, the non-trivial braiding of $\mathbf{C}$ survives on the transcribed algebra $\tau(A)$ and on the endomorphism algebras $\mathrm{End}_R(\tau(X^{\otimes n}))$.

**On the counting ring.** A model $(\mathbf{C}, A, \tau)$ requires of $R$ only that it be a commutative ring, with no field assumption and no distinguished parameter carried as primitive data. Along any ring homomorphism $\varphi \colon R \to S$, scalar extension defines specialization morphisms $(R, \tau) \to (S, \tau')$ between models.

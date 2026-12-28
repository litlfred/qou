A **:defterm[quantum universe]{#quantum-universe}** is a ring-free pair $(\mathbf{C}, A)$ consisting of:
1. a balanced :refterm[braided monoidal category]{#braided-monoidal-category} $(\mathbf{C}, \otimes, \mathbf{1}, \beta, \theta)$ ([monoidal category](#def:rigid-monoidal-category)), equipped with a braiding $\beta_{V,W} \colon V \otimes W \xrightarrow{\sim} W \otimes V$ and a balancing twist $\theta_X \colon X \xrightarrow{\sim} X$, with no commutative ground ring, preadditivity, linearity, or kernel assumption imposed on $\mathbf{C}$ itself (\cite{lawvere1963}, \cite{toen-vaquie2009}), and
2. a distinguished Hopf--Haar aether object $A \in \mathrm{Ob}(\mathbf{C})$ carrying an associative unital multiplication $(\mu, \eta)$, a coassociative counital comultiplication $(\Delta, \varepsilon)$, a braided anti-automorphic antipode $S$, and a left- and right-invariant **Haar integral** $\int_A \colon A \to \mathbf{1}$ satisfying $(\mathrm{id}_A \otimes \int_A) \circ \Delta = \eta \circ \int_A = (\int_A \otimes \mathrm{id}_A) \circ \Delta$ and normalisable, that is, $c = \int_A \circ \eta$ is invertible in $\mathrm{End}(\mathbf{1})$, so that $c^{-1} \int_A$ is a normalised Haar integral (\cite{vandaele1998}, \cite{lyubashenko1995}),

satisfying the following four axioms:
1. **(Temporal braiding)** The ordering $\prec_\beta$ induced by the braiding $\beta_{V,W} \colon V \otimes W \xrightarrow{\sim} W \otimes V$ on braid words is well-founded.
2. **(Frame coaction)** Every object $X \in \mathrm{Ob}(\mathbf{C})$ carries a **frame coaction** $\delta_X \colon X \to A \otimes X$ assembling into a natural transformation $\delta \colon \mathrm{Id}_{\mathbf{C}} \Rightarrow A \otimes \mathrm{Id}_{\mathbf{C}}$, so that $(\mathrm{id}_A \otimes f) \circ \delta_X = \delta_Y \circ f$ for every morphism $f \colon X \to Y$ (\cite{bartlett-rudolph-spekkens2007}, \cite{giacomini-castro-ruiz-brukner2019}, \cite{vanrietvelde-hohn-giroud-castro-ruiz2020}). The family $\delta$ is universal: every natural family $X \to B \otimes X$ factors through $\delta$ by a unique morphism $A \to B$ (\cite{majid1998-braided-reconstruction}). Naturality is the commuting square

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
  \mathrm{act}_X \;:=\; \lambda_X \circ (\mathrm{ev}_A \otimes \mathrm{id}_X) \circ \alpha_{A,A,X}^{-1} \circ (\mathrm{id}_A \otimes \delta_X) \colon A \otimes X \longrightarrow X,
$$
which inherits naturality in $X$: $f \circ \mathrm{act}_X = \mathrm{act}_Y \circ (\mathrm{id}_A \otimes f)$ for every $f \colon X \to Y$.
3. **(Symmetric Frobenius truncations)** On each finite-rank Peter--Weyl subcoalgebra truncation $A_{\le J}$ carrying the coevaluation and [snake identities](#def:snake-identity) of a [Frobenius--Hopf aether](#def:frobenius-hopf-aether), the left and right categorical traces on $\mathrm{End}_{\mathbf{C}}(A_{\le J})$ coincide in $\mathrm{End}_{\mathbf{C}}(\mathbf{1})$. No global coevaluation $\mathbf{1} \to A \otimes A$ or identification $\Delta = \Delta_{\mathrm{Frob}}$ is imposed on full $A$, avoiding Pareigis's finite-projectivity collapse (\cite{pareigis1971}) so that infinite coordinate Hopf algebras such as $\mathcal{O}(\mathrm{SU}(2))$ and their braided deformations inhabit the axioms directly. (At the classical symmetric point on $\mathcal{O}(G)$ and on Cartan weight-centralizer endomorphism algebras the untwisted $\nu = \mathrm{id}$ trace equality holds directly; when a braided Haar state carries a modular Nakayama automorphism $\nu$, defined by $\int_A ab = \int_A b\,\nu(a)$, one has $\mathrm{tr}_L(f) = \mathrm{tr}_R(\nu^2 \circ f)$ on $A_{\le J}$, while representation traces remain untwisted through $\theta$.)
4. **(Causal vacuum presheaf)** The well-founded order of (1) generates a distributive lattice of causal prefixes, covered by finite joins (\cite{birkhoff1937}, \cite{johnstone2002}, C2.1). The closed diagrams $\mathrm{End}_{\mathbf{C}}(\mathbf{1}_a)$ available at each prefix $a$ form a presheaf of commutative monoids on it, with restrictions $\mathrm{End}_{\mathbf{C}}(\mathbf{1}_b) \to \mathrm{End}_{\mathbf{C}}(\mathbf{1}_a)$ for $a \le b$. Its units, the multiplicative shadow of a chirality, form a presheaf of groups with inversion natural in restriction, and they glue over a join wherever the monoids do ([chirality pullback](#prop:chirality-pullback)).

A quantum universe carries no counting ring and no transcription functor. Its models $(\mathbf{C}, A, \tau)$ over a commutative ring are defined separately, in [the next definition](#def:quantum-universe-model), so that results which use only $(\mathbf{C}, A)$ cite this block and results which need $\tau$ cite that one.

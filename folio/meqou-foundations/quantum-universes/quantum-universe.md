A **:defterm[quantum universe]{#quantum-universe}** is a pair $(\mathbf{C}, A)$ consisting of a :refterm[braided monoidal category]{#meqou-annexes:braided-monoidal-category} $\mathbf{C}$, with braiding $\beta_{X,Y} \colon X \otimes Y \to Y \otimes X$, and a :refterm[Hopf object]{#meqou-annexes:hopf-algebra} $A$ of $\mathbf{C}$, the :refterm[aether]{#meqou-annexes:aether}, satisfying two axioms, Time and Frame. Here $\emptystrand$ denotes the monoidal unit of $\otimes$—the empty strand, written like the empty knot—with $\emptystrand \otimes X = X = X \otimes \emptystrand$ up to the canonical unitors of $\mathbf{C}$.

1. **(Time)** $\mathbf{C}$ carries a **:defterm[time operator]{#time-operator}**: a :refterm[natural isomorphism]{#meqou-annexes:natural-isomorphism} $T_X \colon X \to X$ on $\mathrm{Id}_{\mathbf{C}}$ satisfying
$$
  T_{X \otimes Y} \;=\; M_{X,Y} \circ (T_X \otimes T_Y), \qquad M_{X,Y} \;=\; \beta_{Y,X} \circ \beta_{X,Y} .
$$
   The turn of a composite is the product of the turns of its parts together with their full double braiding $M_{X,Y}$.
2. **(Frame)** Every object $X$ is observed through the aether: $A$ carries a [universal frame](#def:universal-frame) $\delta_X \colon X \to A \otimes X$, :refterm[natural]{#meqou-annexes:natural-transformation} in $X$,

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

   and the structural operations of $A$ are those forced by this universality: $\Delta$ records looking twice, $\varepsilon$ records not looking, and $\mu$ records looking at a composite,
$$
\begin{aligned}
  (\mathrm{id}_A \otimes \delta_X) \circ \delta_X &= (\Delta \otimes \mathrm{id}_X) \circ \delta_X, \qquad (\varepsilon \otimes \mathrm{id}_X) \circ \delta_X = \mathrm{id}_X, \\
  \delta_{X \otimes Y} &= (\mu \otimes \mathrm{id}_{X \otimes Y}) \circ (\mathrm{id}_A \otimes \beta_{X,A} \otimes \mathrm{id}_Y) \circ (\delta_X \otimes \delta_Y).
\end{aligned}
$$

Here a *Hopf object* in $\mathbf{C}$ consists of an associative unital product $(\mu, \eta)$, a coassociative counital :refterm[coalgebra]{#meqou-annexes:coalgebra} structure $(\Delta, \varepsilon)$ whose coproduct and counit are multiplicative for the braided product on $A \otimes A$ (making $A$ a :refterm[bialgebra]{#meqou-annexes:bialgebra} object), and an antipode $S \colon A \to A$. In the categorical literature the time operator is called a *twist*, and the pair $(\mathbf{C}, T)$ a *balanced* braided monoidal category \cite{joyal1993}. The empty strand keeps trivial time, $T_{\emptystrand} = \mathrm{id}_{\emptystrand}$: nothing meets the empty strand ($M_{\emptystrand,\emptystrand} = \mathrm{id}$), so naturality for $\emptystrand \otimes \emptystrand \cong \emptystrand$ yields $T_{\emptystrand} = T_{\emptystrand} \circ T_{\emptystrand}$, and invertibility of $T_{\emptystrand}$ forces $T_{\emptystrand} = \mathrm{id}_{\emptystrand}$.

By universality of the frame, $\mathbf{C}$ leaves no choice in the aether $A$ or in its bialgebra operations, and it determines the cost of exchanging two factors of $A$: one turn of time. For every morphism $f \colon A \to \emptystrand$,
$$
  f \circ \mu \circ \beta_{A,A} \circ (\mathrm{id}_A \otimes T_A) \;=\; f \circ \mu . \tag{1}
$$

**Pairings and integrals.** A **pairing** of $X$ and $Y$ is any morphism $e \colon X \otimes Y \to \emptystrand$. An **:defterm[invariant integral]{#invariant-integral}** on $A$ is a morphism $\int \colon A \to \emptystrand$ satisfying
$$
  (\mathrm{id}_A \otimes \textstyle\int) \circ \Delta \;=\; \eta \circ \int \;=\; (\int \otimes\, \mathrm{id}_A) \circ \Delta .
$$
It induces the bilinear pairing $\int ab := \int \circ\, \mu \colon A \otimes A \to \emptystrand$; when the aether must be named explicitly, the integral is written $\int_A$. A quantum universe need not carry an integral. Results that use one state that hypothesis explicitly; bare observability in the following chapter demands a faithful invariant integral (axiom W1).

**Chosen frames.** Several constructions require less than universality. A pair $(\mathbf{C}, A)$ is a **:defterm[quantum universe with a chosen frame]{#chosen-frame}** if $\mathbf{C}$ carries a time operator, $A$ is a Hopf object, and the morphisms $\delta_X \colon X \to A \otimes X$ form a coassociative, counital coaction natural in $X$, without assuming universality. Every quantum universe is one.

A frame and an invariant integral together induce the **:defterm[convolution action]{#convolution-action}**
$$
  \mathrm{act}_X \;:=\; \lambda_X \circ (\textstyle\int \circ\, \mu \otimes \mathrm{id}_X) \circ \alpha_{A,A,X}^{-1} \circ (\mathrm{id}_A \otimes \delta_X) \colon A \otimes X \longrightarrow X,
$$
which is natural in $X$ by the naturality of $\delta$.

No scalar ring, linearity, kernel, integral, or duality is assumed in this definition. Models $(\mathbf{C}, A, \tau)$ over a :refterm[commutative ring]{#meqou-annexes:commutative-ring}, properties of invariant integrals, the equality of left and right traces, the translation into ordinary calculus, and the conceptual motivation for the axioms are developed separately below.

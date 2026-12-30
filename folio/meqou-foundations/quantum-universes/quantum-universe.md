A **:defterm[quantum universe]{#quantum-universe}** is a pair $(\mathbf{C}, A)$ of a :refterm[braided monoidal category]{#meqou-annexes:braided-monoidal-category} $\mathbf{C}$, with braiding $\beta_{X,Y} \colon X \otimes Y \to Y \otimes X$, and a Hopf object $A$ of $\mathbf{C}$, the :refterm[aether]{#meqou-annexes:aether}, that satisfies two axioms, Time and Frame. Here $\emptystrand$ is the unit object of $\otimes$, the empty strand, written like the empty knot, with $\emptystrand \otimes X = X = X \otimes \emptystrand$ up to the structure isomorphisms of $\mathbf{C}$.

1. **(Time)** $\mathbf{C}$ has a **time operator**: isomorphisms $T_X \colon X \to X$, natural in $X$, with
$$
  T_{X \otimes Y} \;=\; M_{X,Y} \circ (T_X \otimes T_Y), \qquad M_{X,Y} \;=\; \beta_{Y,X} \circ \beta_{X,Y} .
$$
   The time of a pair is the time of its parts and of their meeting $M_{X,Y}$.
2. **(Frame)** Every object $X$ is seen through the aether: $A$ has a [universal frame](#def:universal-frame) $\delta_X \colon X \to A \otimes X$, natural in $X$,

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

   and the operations of $A$ are the ones that the frame determines: $\Delta$ is looking twice, $\varepsilon$ is not looking, and $\mu$ is looking at a pair,
$$
\begin{aligned}
  (\mathrm{id}_A \otimes \delta_X) \circ \delta_X &= (\Delta \otimes \mathrm{id}_X) \circ \delta_X, \qquad (\varepsilon \otimes \mathrm{id}_X) \circ \delta_X = \mathrm{id}_X, \\
  \delta_{X \otimes Y} &= (\mu \otimes \mathrm{id}_{X \otimes Y}) \circ (\mathrm{id}_A \otimes \beta_{X,A} \otimes \mathrm{id}_Y) \circ (\delta_X \otimes \delta_Y).
\end{aligned}
$$
Here a *Hopf object* has an associative unital product $(\mu, \eta)$, a coassociative counital coproduct $(\Delta, \varepsilon)$ with $\Delta$ and $\varepsilon$ multiplicative for the braided product on $A \otimes A$, and an antipode $S$. In the literature the time operator is called the *twist*, and $\mathbf{C}$ with $T$ a *balanced* category \cite{joyal1993}. The empty strand has no time, $T_{\emptystrand} = \mathrm{id}$. This follows from the rule for a pair: nothing meets the empty strand, $M_{\emptystrand,\emptystrand} = \mathrm{id}$, so naturality for $\emptystrand \otimes \emptystrand \cong \emptystrand$ gives $T_{\emptystrand} = T_{\emptystrand} \circ T_{\emptystrand}$, and $T_{\emptystrand}$ is invertible.

So the category leaves [no choice in the aether or in its operations](#prop:strands-determine-aether). It also fixes what it costs to exchange two elements of $A$: one turn of time. For every map $f \colon A \to \emptystrand$,
$$
  f \circ \mu \circ \beta_{A,A} \circ (\mathrm{id}_A \otimes T_A) \;=\; f \circ \mu . \tag{1}
$$

**Pairings and integrals.** A **pairing** of $X$ and $Y$ is any map $e \colon X \otimes Y \to \emptystrand$. An **invariant integral** on $A$ is a map $\int \colon A \to \emptystrand$ with
$$
  (\mathrm{id}_A \otimes \textstyle\int) \circ \Delta \;=\; \eta \circ \int \;=\; (\int \otimes\, \mathrm{id}_A) \circ \Delta .
$$
It gives the pairing $\int ab$, that is, $\int \circ\, \mu \colon A \otimes A \to \emptystrand$. The integral is written $\int_A$ when the aether has to be named. A quantum universe need not have an integral. Results that use one say so, and [observability](#def:quantum-observable-universe) asks for one.

**Chosen frames.** Several constructions need less. A pair $(\mathbf{C}, A)$ is a **:defterm[quantum universe with a chosen frame]{#chosen-frame}** if $\mathbf{C}$ has a time operator, $A$ is a Hopf object, and the $\delta_X$ are any coassociative and counital coactions of $A$, natural in $X$ but not necessarily universal. Every quantum universe is one.

A frame and an integral together give the **convolution action**
$$
  \mathrm{act}_X \;:=\; \lambda_X \circ (\textstyle\int \circ\, \mu \otimes \mathrm{id}_X) \circ \alpha_{A,A,X}^{-1} \circ (\mathrm{id}_A \otimes \delta_X) \colon A \otimes X \longrightarrow X,
$$
which is natural in $X$ because $\delta$ is.

No ring, linearity, kernel, integral or dual is assumed. The [reasons for the axioms](#rem:quantum-universe-axiom-motivation), [facts about integrals](#prop:haar-integral-facts), [the equality of the two traces](#prop:left-trace-equals-right-trace) and the [translation into ordinary calculus](#rem:calculus-dictionary) are stated separately, and so are the [models](#def:quantum-universe-model) $(\mathbf{C}, A, \tau)$ over a commutative ring.

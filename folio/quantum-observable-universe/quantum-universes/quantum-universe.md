A **:defterm[quantum universe]{#quantum-universe}** is a pair $(\mathbf{C}, A)$ of a :refterm[braided monoidal category]{#braided-monoidal-category} $\mathbf{C}$, with braiding $\beta_{X,Y} \colon X \otimes Y \to Y \otimes X$, and a Hopf object $A$ of $\mathbf{C}$, the :refterm[aether]{#aether}, that satisfies three axioms.

1. **(Time)** $\mathbf{C}$ has a **time operator**: isomorphisms $T_X \colon X \to X$, natural in $X$, with $T_{\mathbf{1}} = \mathrm{id}$ and
$$
  T_{X \otimes Y} \;=\; M_{X,Y} \circ (T_X \otimes T_Y), \qquad M_{X,Y} \;=\; \beta_{Y,X} \circ \beta_{X,Y} .
$$
   The time of a pair is the time of its parts and of their meeting $M_{X,Y}$.
2. **(Frame)** Every object $X$ is seen through the aether: there are coassociative and counital coactions $\delta_X \colon X \to A \otimes X$, natural in $X$,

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

3. **(Haar)** $A$ has an invariant integral $\int \colon A \to \mathbf{1}$: $(\mathrm{id}_A \otimes \int) \circ \Delta = \eta \circ \int$, and $\int \circ\, \eta$ is invertible. Write $\int ab$ for the pairing $\int \circ\, \mu \colon A \otimes A \to \mathbf{1}$. Exchanging $a$ and $b$ costs one turn of time, and time may be moved from one factor to the other:
$$
  \textstyle\int \circ\, \mu \circ \beta_{A,A} \circ (T_A \otimes \mathrm{id}_A) \;=\; \int \circ\, \mu, \qquad\qquad \int (Ta)\,b \;=\; \int a\,(Tb).
$$

Here a *Hopf object* has an associative unital product $(\mu, \eta)$, a coassociative counital coproduct $(\Delta, \varepsilon)$ with $\Delta$ and $\varepsilon$ multiplicative for the braided product on $A \otimes A$, and an antipode $S$. In the literature the time operator is called the *twist*, and $\mathbf{C}$ with $T$ a *balanced* category \cite{joyal1993}. The integral is written $\int_A$ when the aether has to be named.

The frame and the pairing together give the **convolution action**
$$
  \mathrm{act}_X \;:=\; \lambda_X \circ (\textstyle\int \circ\, \mu \otimes \mathrm{id}_X) \circ \alpha_{A,A,X}^{-1} \circ (\mathrm{id}_A \otimes \delta_X) \colon A \otimes X \longrightarrow X,
$$
which is natural in $X$ because $\delta$ is.

No ring, linearity, kernel or dual is assumed. The [reasons for the axioms](#rem:quantum-universe-axiom-motivation), [what follows about the integral](#prop:haar-integral-facts), [the equality of the two traces](#prop:left-trace-equals-right-trace) and the [translation into ordinary calculus](#rem:calculus-dictionary) are stated separately, and so are the [models](#def:quantum-universe-model) $(\mathbf{C}, A, \tau)$ over a commutative ring.

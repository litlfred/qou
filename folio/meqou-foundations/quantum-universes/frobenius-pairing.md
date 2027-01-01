The Frobenius pairing renders the finite truncations of the :refterm[aether]{#meqou-annexes:aether} $A$ self-dual. The motivating instance is the Haar pairing on the algebra $\mathcal{O}(\mathrm{SU}(2))$ of regular functions on $\mathrm{SU}(2)$, worked out in the following section.

Let $(\mathbf{C}, A)$ be a [quantum universe](#def:quantum-universe) with multiplication $\mu \colon A \otimes A \to A$ and an :refterm[invariant integral]{#invariant-integral} $\int_A \colon A \to \emptystrand$. The **:defterm[Frobenius pairing]{#frobenius-pairing}** $\int ab$ is the composite:

```tex
\begin{equation}\label{eq:frobenius-pairing}
\begin{tikzcd}[column sep=2.5em]
  A \otimes A \ar[r, "\mu"]
  & A \ar[r, "\int_A"]
  & \varnothing
\end{tikzcd}
\end{equation}
```

The Frobenius pairing is *non-degenerate*, or *perfect*, on $A$ when it induces an isomorphism $A \xrightarrow{ \sim } A^{\vee}$. Equivalently, the [snake identities](#def:snake-identity) hold: there exists a coevaluation $\tilde{\eta} \colon \emptystrand \to A \otimes A$ such that the composite

$$
A \xrightarrow{\rho^{-1}} A \otimes \emptystrand
  \xrightarrow{\mathrm{id} \otimes \tilde{\eta}} A \otimes A \otimes A
  \xrightarrow{\alpha^{-1}} (A \otimes A) \otimes A
  \xrightarrow{(\int_A \circ \mu) \otimes \mathrm{id}} \emptystrand \otimes A
  \xrightarrow{\lambda_A} A
$$

and its mirror equal $\mathrm{id}_A$. The same definition applies to any subobject of $A$ by restricting the pairing. An aether of infinite rank admits no global coevaluation, and there the pairing is perfect on finite truncations. For $\mathbf{C} = \mathrm{Rep}(\mathrm{SU}(2))$ and $A = \mathcal{O}(\mathrm{SU}(2))$, this is the $L^2$ pairing of the Haar integral, under which the representative functions of the spin-$j$ :refterm[representation]{#meqou-annexes:representation} pair with weight $1/(2j+1)$, the inverse of its dimension.

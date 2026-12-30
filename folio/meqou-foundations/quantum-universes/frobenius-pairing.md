The Frobenius pairing makes the finite truncations of $A$ self-dual. The motivating instance is the Haar pairing on the coordinate ring of $\mathrm{SU}(2)$ (see [example](#ex:frobenius-pairing-su2)). 

Let $(\mathbf{C}, A)$ be a [quantum universe](#def:quantum-universe) with multiplication $\mu \colon A \otimes A \to A$ and an [invariant integral](#def:quantum-universe) $\int_A \colon A \to \emptystrand$. The **:defterm[Frobenius pairing]{#frobenius-pairing}** $\int ab$ is the composite:

```tex
\begin{equation}\label{eq:frobenius-pairing}
\begin{tikzcd}[column sep=2.5em]
  A \otimes A \ar[r, "\mu"]
  & A \ar[r, "\int_A"]
  & \varnothing
\end{tikzcd}
\end{equation}
```

The Frobenius pairing is *non-degenerate*, or *perfect*, on $A$ when it induces an isomorphism $A \xrightarrow{ \sim } A^{\vee}$. Equivalently, the snake identities hold: there exists a coevaluation $\tilde{\eta} \colon \emptystrand \to A \otimes A$ such that the composites

$$
A \xrightarrow{\rho^{-1}} A \otimes \emptystrand
  \xrightarrow{\mathrm{id} \otimes \tilde{\eta}} A \otimes A \otimes A
  \xrightarrow{\alpha^{-1}} (A \otimes A) \otimes A
  \xrightarrow{(\int_A \circ \mu) \otimes \mathrm{id}} \emptystrand \otimes A
  \xrightarrow{\lambda_A} A
$$

and its mirror equal $\mathrm{id}_A$. The same definition applies to a subobject of $A$, with the pairing restricted to it. An aether of infinite rank has no coevaluation, and there the pairing is perfect on finite truncations. For $\mathbf{C} = \mathrm{Rep}(\mathrm{SU}(2))$ and $A = \mathcal{O}(\mathrm{SU}(2))$ it is the $L^2$ pairing of the Haar integral, under which the matrix coefficients of the spin-$j$ representation pair with weight $1/(2j+1)$, the inverse of its dimension.

Let $(\mathbf{C}, A)$ be a [quantum universe](#def:quantum-universe), with associative multiplication $\mu \colon A \otimes A \to A$ and an invariant integral whose Frobenius pairing $\int ab$ is perfect on $A$. Let $\gamma \colon \emptystrand \to A \otimes A$ be the copairing of the [Frobenius pairing](#def:frobenius-pairing) (its coevaluation $\tilde{\eta}$), and let
$$
  \Delta_\mu = (\mu \otimes \mathrm{id}) \circ \alpha^{-1} \circ (\mathrm{id} \otimes \gamma) \circ \rho^{-1} \colon A \to A \otimes A
$$
be the comultiplication it defines; it is the comultiplication dual to $\mu$ under the pairing \cite{kock2004}. This compatibility makes $A$ a Frobenius algebra. The *Frobenius relation* holds; it uses only the monoidal structure of $\mathbf{C}$ and associativity of $\mu$, and in the diagram below the associators and unitors are suppressed:

```tex
\begin{equation}\label{eq:frobenius-relation}
\begin{gathered}
\begin{tikzcd}[row sep=2.5em, column sep=3.5em]
  A \otimes A
    \ar[r, "\mathrm{id} \otimes \Delta_\mu"]
    \ar[d, "\mu"']
  & A \otimes A \otimes A
    \ar[d, "\mu \otimes \mathrm{id}"]
  \\
  A \ar[r, "\Delta_\mu"']
  & A \otimes A
\end{tikzcd}
\\[-0.5em]
\text{Frobenius relation: } (\mu \otimes \mathrm{id}) \circ (\mathrm{id} \otimes \Delta_\mu) = \Delta_\mu \circ \mu
\end{gathered}
\end{equation}
```

Sliding a multiplication past a comultiplication yields the same result as composing them.

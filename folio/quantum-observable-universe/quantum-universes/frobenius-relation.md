Let $(\mathbf{C}, A, \tau)$ be a [quantum universe](#def:quantum-universe). Let $\gamma = \sum_i \gamma'_i \otimes \gamma''_i$ be the copairing of the [Frobenius pairing](#def:frobenius-pairing), and let $\Delta_\mu = (\mu \otimes \mathrm{id}) \circ (\mathrm{id} \otimes \gamma)$ be the comultiplication it defines; it is the comultiplication dual to $\mu$ under the pairing \cite{kock2004}. This compatibility makes $A$ a Frobenius algebra. The *Frobenius relation* holds:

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
\text{\small Frobenius relation: } (\mu \otimes \mathrm{id}) \circ (\mathrm{id} \otimes \Delta_\mu) = \Delta_\mu \circ \mu
\end{gathered}
\end{equation}
```

Sliding a multiplication past a comultiplication yields the same result as composing them.

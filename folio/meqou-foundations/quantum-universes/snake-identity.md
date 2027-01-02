Let $(\mathbf{C}, \otimes, \emptystrand)$ be a :refterm[monoidal category]{#meqou-annexes:monoidal-category}. Let $V$ be an object with dual $V^{\vee}$, evaluation $\mathrm{ev} \colon V \otimes V^{\vee} \to \emptystrand$, and coevaluation $\mathrm{coev} \colon \emptystrand \to V^{\vee} \otimes V$. The **snake identities** are the two equations making $(\mathrm{ev}, \mathrm{coev})$ exhibit $V^{\vee}$ as a :refterm[right dual]{#meqou-annexes:right-dual} of $V$:

```tex
\begin{equation}\label{eq:snake-identities}
\begin{gathered}
\begin{tikzcd}[row sep=2em, column sep=2.5em]
  V
    \ar[r, "\mathrm{id} \otimes \mathrm{coev}"]
    \ar[dr, "\mathrm{id}_V"']
  & V \otimes V^{\vee} \otimes V
    \ar[d, "\mathrm{ev} \otimes \mathrm{id}"]
  \\
  & V
\end{tikzcd}
\\[-0.5em]
\text{(left snake identity)}
\end{gathered}
\qquad\qquad
\begin{gathered}
\begin{tikzcd}[row sep=2em, column sep=2.5em]
  V^{\vee}
    \ar[r, "\mathrm{coev} \otimes \mathrm{id}"]
    \ar[dr, "\mathrm{id}_{V^{\vee}}"']
  & V^{\vee} \otimes V \otimes V^{\vee}
    \ar[d, "\mathrm{id} \otimes \mathrm{ev}"]
  \\
  & V^{\vee}
\end{tikzcd}
\\[-0.5em]
\text{(right snake identity)}
\end{gathered}
\end{equation}
```

Together, $(\mathrm{ev}, \mathrm{coev})$ form an :defterm[exact pairing]{#exact-pairing}.

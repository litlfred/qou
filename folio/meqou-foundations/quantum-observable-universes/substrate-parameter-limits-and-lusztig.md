In [the aether deformation parameter](#def:aether-parameter), the vertical splitting is free ring-level data. A quantum observable universe supplies a canonical one on the non-commutative de Rham complex $\Omega^\bullet(A)$: the contact projection $\pi_V = \varTheta_A \wedge \iota_\xi$ of the [Reeb generator](#def:categorical-reeb) $\xi$. The Reeb generator is defined through the maximal torus of the transcribed gauge group, so this realisation of the aether deformation parameter belongs to the transcription level, and its numerical value $q_0$ to the archimedean specialisation $\mathbb{Z}[q, q^{-1}] \to \mathbb{R}$, $q \mapsto q_0$. With the contact splitting, the family $d_q$ has two limits:

```tex
\begin{equation}\label{eq:substrate-family-diagram}
\begin{tikzcd}[row sep=2.5em, column sep=3em]
  \Omega^k(A) \ar[r, "d"] \ar[d, "\pi_V \circ d"'] \ar[dr, "d_q"]
  & \Omega^{k+1}(A) \\
  \Omega^{k+1}(A)
  & {} \ar[u, phantom, "q{=}1"' near start]
    \ar[l, phantom, "q{\to}\infty" near start]
\end{tikzcd}
\end{equation}
```

At $q = 1$, $d_q$ recovers $d$. As $q \to \infty$, $d_q$ projects fully onto the Reeb direction. When realized physically over a base space $M$, $q$ becomes a local :refterm[aether]{#meqou-annexes:aether} field $q \colon M \to k^{\times}$. Algebraically, this corresponds to the Lusztig integral form $\mathcal{U}^{\mathbb{Z}}_q(\mathfrak{su}(2))$ over $\mathbb{Z}[q, q^{-1}]$ \cite{lusztig1993}, which specialises to any commutative base ring $R$ via $q \mapsto q_0 \in R^{\times}$. Three ring-free integral constructions govern the surrounding limits: Habiro's cyclotomic completion $\widehat{\mathbb{Z}[q]} = \varprojlim_n \mathbb{Z}[q]/((q)_n)$ \cite{habiro2002-sl2,habiro2004cyclotomic} packages root-of-unity specialisations and formal $(q - 1)^k$ Taylor jets into a single integral domain without passing to an Archimedean field; Kashiwara's crystal lattices \cite{kashiwara1990,kashiwara1991} isolate the $q \to 0$ combinatorial skeleton over $\mathbb{Z}[q]$; and the Lakshmibai--Seshadri standard-monomial and Littelmann path models \cite{lakshmibai-seshadri1991,littelmann1995} construct characteristic-free integral weight bases compatible with arbitrary base change.

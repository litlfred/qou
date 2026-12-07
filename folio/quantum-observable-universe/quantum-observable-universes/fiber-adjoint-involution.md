The Frobenius form $\int_A \colon A \to \mathbf{1}$ induces an isomorphism $A \xrightarrow{ \sim } A^{\vee}$. Under this self-duality, the :refterm[projective line object]{#projective-line-object} $\mathbb{P}(V)$ embeds into the adjoint object $\mathrm{Ad}(A)$ as the coadjoint orbit of a highest-weight vector. The embedding $\sigma \colon \mathbb{P}(V) \hookrightarrow \mathrm{Ad}(A)$ and its inverse on the orbit determine each other, so $\mathbb{P}(V)$ is recovered from $\mathrm{Ad}(A)$ and conversely; the traceless part $2\sigma(\rho)$ of each rank-$1$ projector $\rho$ is an involution of $V$. If the gauge group $G$ acts irreducibly on $\mathrm{Ad}(A)$, as it does when $G = \mathrm{SU}(2)$, then by Schur's lemma the observability condition $\mathrm{Hom}(\mathbf{1}, \mathrm{Ad}(A)) = 0$ holds.

```tex
\begin{equation}\label{eq:fiber-adjoint-involution-diagram}
\begin{tikzcd}[row sep=2.5em, column sep=3em]
  \mathbb{P}(V)
    \ar[r, hook, "\sigma"]
    \ar[d, "\cong"']
  & \mathrm{Ad}(A)
    \ar[d, hook, "a \mapsto \int_A \mu(a \otimes -)"'] \\
  G/T
    \ar[r, hook, "\text{coadjoint orbit}"]
  & A^{\vee}
\end{tikzcd}
\end{equation}
```

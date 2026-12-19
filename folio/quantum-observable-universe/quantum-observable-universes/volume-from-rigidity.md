**Lemma (conditional on the [rank-naturality conjecture](#conj:fibre-rank-naturality), which the [Noetherian vacuum algebra](#def:quantum-observable-universe) (condition 3(b), former [N46](#conj:fibre-polynomial-growth)) implies through cited steps).** The forcing of $n = 2$ in item 2 rests on the rank-naturality hypothesis, the classical count of the antisymmetric channel.

Let $R$ be a commutative ring in which $2$ is invertible, let $M$ be an $R$-module (the fibre of an object $V$), and let $B \colon M \times M \to R$ be a bilinear pairing that changes sign under transposition, $B(w, v) = -B(v, w)$. This is the case for $B = \mathrm{ev}_V \circ (\mathrm{id} \otimes \phi)$ when $\phi \colon V \xrightarrow{\sim} V^{\vee}$ is a symplectic self-duality, $\phi^{\vee} = -\phi$. Then:

1. $B$ is alternating: $B(v, v) = 0$ for every $v \in M$.
2. Suppose the two channels of the braiding on the tensor square of an $n$-dimensional fibre have the ranks of a symmetry, $s + r = n^2$ and $s - r = n$ (rank-naturality), and the antisymmetric channel has rank $r = 1$, as it does when $\Lambda^2 V \cong \mathbf{1}$. Then $n = 2$.

*Remark (not part of the proved statement).* Item 1 is what lets the pairing pass to the exterior square. In an $R$-linear :refterm[rigid monoidal category]{#rigid-monoidal-category} with $V$ simple and symplectically self-dual, the alternating pairing $\mathrm{ev}_V \circ (\mathrm{id} \otimes \phi)$ factors through $\Lambda^2 V$ as an epimorphism $\epsilon \colon \Lambda^2 V \to \mathbf{1}$, and if $\epsilon$ is an isomorphism the antisymmetric channel has rank one, which is the hypothesis of item 2. That factorisation, and the identification of $n$ with the rank of $V$, are not part of the formal statement. The alternating condition alone does not fix the rank: symplectically self-dual simple objects of every even rank exist. Away from the symmetric braiding, without rank-naturality only the categorical loop dimension $\delta = \operatorname{tr}(\mathrm{id}_V)$ is fixed. The factorisation, which supplies the volume form required by the QOU axioms, is:

```tex
\begin{equation}\label{eq:volume-form-factorisation}
\begin{tikzcd}[row sep=2.5em, column sep=3em]
  V \otimes V
    \ar[r, "\mathrm{id} \otimes \phi"]
    \ar[d, "\pi"', two heads]
  & V \otimes V^{\vee}
    \ar[d, "\mathrm{ev}_V"]
  \\
  \Lambda^2 V
    \ar[r, "\epsilon"', dashed]
  & \mathbf{1}
\end{tikzcd}
\end{equation}
```

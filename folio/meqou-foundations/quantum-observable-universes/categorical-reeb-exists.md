For any :refterm[quantum observable universe]{#quantum-observable-universe} there exists a :refterm[categorical Reeb derivation]{#categorical-reeb-derivation} $(\xi, \varTheta_A)$ on $A$ satisfying the vertical-generator constraint $\mathrm{wt}_{\neq 0} \circ d = \iota_\xi d\varTheta_A$ and the normalization constraint $\varTheta_A(\xi) = \mathrm{id}_{\emptystrand}$. Uniqueness of the pair is a separate conjecture.

```tex
\begin{equation}\label{eq:reeb-exists-diagram}
\begin{tikzcd}[row sep=2.5em, column sep=3em]
  A \ar[r, "\xi"] \ar[d, "d"']
  & A \ar[d, "\varTheta_A"] \\
  \Omega^1(A) \ar[r, "\iota_\xi"']
  & A
\end{tikzcd}
\end{equation}
```

On any $\mathbb{Z}$-graded algebra $A = \bigoplus_{n \in \mathbb{Z}} A_n$ over a commutative ring $R$ (an algebraic torus coaction), the infinitesimal weight derivation $\xi_T(a) = n a$ ($a \in A_n$) exists unconditionally without Lie-manifold infrastructure, annihilates the unit, and obeys the Leibniz rule. Whenever $A$ carries a split first-order differential calculus $\Omega^1(A) = A \cdot \omega_3 \oplus \Omega^1_H(A)$ with $d a = (\xi_T a)\,\omega_3 + d_H a$ (including $\mathcal{O}_q(\mathrm{SU}(2))$ and the homogeneous algebra of Bring's surface, where $\xi = e_3$ and $\varTheta_A = \omega_3$), the pair $(\xi_T, \omega_3)$ satisfies normalization, the vertical-generator identity $\iota_\xi(\pi_V(d a)) = \xi_T a$, horizontal kernel $\ker(\iota_\xi) = \Omega^1_H(A)$, and complementary orthogonal idempotent contact projections $\pi_V, \pi_H$. What remains open for an arbitrary universe specified solely by axioms W0 and W1 is the canonical construction of such a split first-order differential calculus directly from the Hopf–Haar structure.

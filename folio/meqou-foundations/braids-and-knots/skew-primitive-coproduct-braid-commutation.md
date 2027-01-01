*Let $\mathbf{C}$ be a monoidal preadditive category, $X$ an object of $\mathbf{C}$, and $c \colon X \otimes X \to X \otimes X$ a two-strand crossing. Write $X^{\otimes m}$ for the right-nested tensor power ($X^{\otimes 0} = \mathbb{1}$, $X^{\otimes (m+1)} = X \otimes X^{\otimes m}$) and $\sigma_i$ for $c$ placed on adjacent strands $i, i + 1$ of $X^{\otimes (n+2)}$ ($0 \le i \le n$). Given endomorphisms $P, l, r \colon X \to X$, define the iterated skew-primitive coproduct with two-strand step $\Delta P = P \otimes r + l \otimes P$ by*

$$
  \Delta^{(0)} P \;=\; 0,
  \qquad
  \Delta^{(m+1)} P \;=\; P \otimes r^{\otimes m} + l \otimes \Delta^{(m)} P.
$$

*If $c$ commutes with $\Delta P$, with $l \otimes l$, and with $r \otimes r$, then every adjacent generator $\sigma_i$ ($0 \le i \le n$) commutes with $\Delta^{(n+2)} P$ for every $n \ge 0$. In particular, if $\mathbf{C}$ is a braided monoidal preadditive category and $c = \beta_{X, X}$ is the braiding, commutation with $l \otimes l$ and $r \otimes r$ holds automatically by naturality, so commutation with $\Delta P$ alone suffices.*

> **Scope.** Jimbo's generators of $U_q(\mathfrak{sl}_3)$ are skew-primitive ($E_i$ with $(l, r) = (K_i, 1)$, $F_i$ with $(1, K_i^{-1})$, and grouplikes $K_i$ with $(0, K_i)$ \cite{jimbo1986}), so the proposition reduces $n$-strand commutation to the two-strand check \cite{kassel1995}. This establishes only the equivariance half of Schur--Weyl duality; the converse double-centralizer half, that each action generates the commutant of the other, is proved separately in [quantum Schur--Weyl duality](#prop:quantum-schur-weyl-duality) when $q$ is not a root of unity.

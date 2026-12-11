In order to understand the algebraic structures involved in the positive characteristic setting, let us examine more closely the list given above for the zero characteristic setting to find their counterpart. First we must remove the notion of a local Lie group as that deals with convergence. Next, the usual Lie theory, even the $p$-Lie theory (c.f. \cite{demazuregabriel1980} II.7.2), is insufficient as there are non-commutative formal groups with abelian $p$-Lie algebras, as is the case with the formal group arising from

```tex
\[
\begin{pmatrix} 1+x & 0 & 0 \\ 0 & (1+x)^p & y \\ 0 & 0 & 1 \end{pmatrix},
\qquad
\begin{aligned}
x &\mapsto x\otimes 1 + 1\otimes x + x\otimes x,\\
y &\mapsto (1+x)^p\otimes y + y\otimes 1.
\end{aligned}
\tag{1.0.2}
\]
```

Similar remarks apply for $U\mathfrak{g}$ and its restricted version (c.f. \cite{dieudonne1973} II.2.4, \cite{jantzen2003} I.7.10).

A slightly more subtle point, which will occupy us for the rest of this work, is that we must also reconsider the use of $S\mathfrak{g}$ with the KKS-bracket, as well as the use of multiplicative Poisson structures on $\mathbb{G}_a^n$. One main problem is that in zero characteristic, up to isomorphism, there is only one commutative formal group of a fixed dimension while in positive characteristic this result is no longer true (c.f. \cite{manin1963}, \cite{lazard1975}, \cite{hazewinkel1978}, \cite{dieudonne1973}, \cite{frohlich1968}).

*Editor's check.* Multiplying two such matrices gives $(1+x)(1+x')$ in the corner and $(1+x)^p y' + y$ in the $(2,3)$ entry, which is the stated comultiplication with the left factor in the first tensor slot. Since $(1+x)^p = 1 + x^p$ in characteristic $p$, the commutator of the two coordinate subgroups starts in degree $p+1$, so the bracket on $\mathrm{Lie}(G)$ vanishes while the group is not commutative.

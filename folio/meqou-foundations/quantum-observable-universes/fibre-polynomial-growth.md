Let $(\mathbf{C}, A, \tau)$ be a model of a [quantum observable universe](#def:quantum-observable-universe) over a nonzero commutative ring $R$. Suppose its fundamental object $V$ generates a semisimple Temperley–Lieb category with simple objects $V_0 = \emptystrand$, $V_1 = V$, $V_2, \dots$ and $V \otimes V_{k+1} \cong V_k \oplus V_{k+2}$, and that $\tau(V) \cong R^n$. Since $\tau$ is additive and monoidal, the ranks $d_k = \operatorname{rank} \tau(V_k)$ satisfy
$$
  d_0 = 1, \qquad d_1 = n, \qquad d_{k+2} = n\, d_{k+1} - d_k .
$$
The :refterm[vacuum algebra]{#vacuum-algebra} has rank $d_k$ in degree $k$ \cite{zhang1998}. Axiom N0 asks that these ranks grow at most polynomially: $d_k \le c(k+1)^m$ for some $c$, $m$ and every $k$.

**Proposition.** *Let $n \ge 2$.*

1. *The ranks $d_k$ grow at most polynomially if and only if $n = 2$, and then $d_k = k + 1$.*
2. *If $n \ge 3$, then $d_k \ge 2^k$ for every $k$.*
3. *Let $C_k$ be the $k$-th Catalan number. There are $c$ and $m$ with $n^{2k} \le c(k+1)^m\, C_k$ for every $k$ if and only if $n = 2$.*

The number of invariants $\dim \operatorname{Hom}(\emptystrand, V^{\otimes 2k})$ is $C_k$ \cite{kauffman1987} \cite{goodman-delaharpe-jones1989}, so item 3 says that axiom N0 holds exactly when $\tau$ preserves the Frobenius–Perron dimension of $V$. For Banica's free orthogonal quantum groups this is coamenability \cite{kyed2008} \cite{banicavergnioux2009}. The category alone does not fix $n$: it also has [fibre functors of every rank](#prop:fibre-functors-from-forms) $n \ge 3$.

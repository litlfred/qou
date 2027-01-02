Let $K$ be a commutative ring and $\delta \in K$. Put $[1] = 1$, $[2] = \delta$ and $[k+1] = \delta\,[k] - [k-1]$. For $\delta = q + q^{-1}$ these are the quantum integers $[k] = q^{k-1} + q^{k-3} + \dots + q^{1-k}$. Let $TL_n(\delta)$ be the Temperley–Lieb algebra on $n$ strands, with generators $e_1, \dots, e_{n-1}$; the planar diagrams are a basis of it, for every $K$ and $\delta$ ([the rank of $TL_n$](#thm:jones-markov-trace)).

A $K$-algebra $A$ is *separable* if there are finitely many $x_i, y_i \in A$ with $\sum_i x_i y_i = 1$ and $\sum_i a x_i \otimes y_i = \sum_i x_i \otimes y_i a$ for all $a \in A$.

1. *If $[2], [3], \dots, [n]$ are units of $K$, then $TL_n(\delta)$ is separable.*
2. *If $TL_n(\delta)$ is separable, let $M$ be a bimodule over it, on which $K$ acts in the same way from both sides. Then every $K$-linear derivation $TL_n(\delta) \to M$ is inner, and every $K$-bilinear Hochschild 2-cocycle with values in $M$ is a coboundary: $HH^1 = HH^2 = 0$.*
3. *For every $K$ and $\delta$: $TL_2(\delta)$ is separable exactly when $[2]$ is a unit, $TL_3(\delta)$ exactly when $[3]$ is a unit, and $TL_4(\delta)$ exactly when $[3]\,[4]$ is a unit.*
4. *If $K \ne 0$ then $HH^2(TL_2(0)) \ne 0$. The deformation with the product $e_1^2 = t$, $t^2 = 0$, is not equivalent to the trivial one.* (Its cocycle is not $\Phi_0$, which has $\Phi_0(e_1, e_1) = e_1$ and is a coboundary here if $2$ is a unit.)

By part 2 a separable $TL_n(\delta)$ is rigid: to first order its multiplication cannot be changed, up to a change of basis. A change of the loop value $\delta$ is a first order change of the multiplication, given by the [loop-weight cocycle](#prop:tl-loop-weight-cocycle) $\Phi_\delta$. So when $[2], \dots, [n]$ are units, $\Phi_\delta$ is a coboundary. It can be non-trivial only at the values of $\delta$ where some $[k]$ with $2 \le k \le n$ is not a unit.

The hypothesis of part 1 is not necessary. At $\delta = 0$ we have $[2] = 0$ and $[3] = -1$, and $TL_3(0)$ is separable, but $TL_2(0)$ is not. For four strands $[4] = \delta\,(\delta^2 - 2)$, so the condition in part 3 contains $[2]$.

As for [the Hecke algebra $H_n$](#prop:hecke-separable-quantum-integers), which has $TL_n$ as a quotient, the only hypothesis is that quantum integers are units. The characteristic of $K$ enters only through them.

Over a field these results are classical. The splitting for generic $\delta$ is due to Jones \cite{jones1983}, see also \cite[Ch. 2]{goodman-delaharpe-jones1989}, and the criterion by determinants that we use for part 3 is from the theory of cellular algebras of Graham and Lehrer \cite{grahamlehrer1996}.

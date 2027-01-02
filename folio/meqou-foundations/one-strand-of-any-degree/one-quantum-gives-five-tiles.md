*Let $R$ be a commutative ring, and let $p \in R$ be a unit that has a tile $f$, as in [the theorem on the crossing](#thm:crossing-is-a-phase-times-five-tiles). Suppose that, before the phase of the charges is applied, a crossing of two strands is a sum $\sum_n c_n\, D^n \otimes D'^{\,n}$: $n$ quanta are taken out on each strand, with a weight $c_n \in R$ and $c_0 = 1$. Suppose also:*

1. *(hexagon) To cross two strands that lie side by side is to cross one after the other. Let $X$ and $Y$ be the operators that exchange one quantum with the first and with the second of them, with $YX = p\,XY$, and let the products $X^i Y^j$ be linearly independent. Then for all $N$*
$$
  c_N\,(X + Y)^N = \sum_{i + j = N} c_i\, c_j\; X^i Y^j .
$$
2. *(Leibniz rule) The states of a strand are products of quanta. The operator $D$ turns a quantum $y$ into $x$ and $x$ into $0$, and $D(ab) = D(a)\,b + \sigma(a)\,D(b)$ with a multiplicative linear map $\sigma$. Here $\sigma(y) = s\,y$, $\sigma(x) = w\,x$ and $yx = t\,xy$ with $st = p$. The same holds for $D'$, with its own quanta and factors and the same $p$.*

*Since $(1-p)\,f(1) = 1$, there is exactly one $g \in R$ with $c_1 = g\,(1-p)$.*

*Take a state with $j + n$ quanta $y$ next to each other on the first strand, and one with $r + n$ such quanta on the second. Let the other factors $u$, $v$ of each state be killed by its operator, and let $\sigma(u) = k\,u$, and $\sigma'(u') = k' u'$ on the second strand. Then the term $n$ of the crossing takes them to the states with $j$ and $r$ such quanta, with the coefficient*
$$
  (g\,k\,k')^n\,(w\,w')^{n(n-1)/2}\;\cdot\;(p)_{j+n}\,(p)_{r+n}\;f(j)\,f(r)\,f(n) .
$$

So each of the five tiles has a reason. The tile $f(n)$ comes from the hexagon. The other four come from counting: to take one quantum out of $m$ equal ones gives $1 + p + \cdots + p^{m-1}$. If $g$ and the factors $k, k', w, w'$ are units, for example powers of $q$, the rest is a phase. The ingredients are standard: the hexagon is the addition rule of the $q$-exponential, and the Leibniz rule is the action of $U_q(\mathfrak{sl}_2)$ on the quantum plane \cite{kassel1995}.

**The weight of one quantum.** That $g$ is a unit follows if the crossing of two single strands has two eigenvalues $a$ and $b$, with $a$ a unit, and $p = -b/a$. Let it take $e_1$ to $t'(c_1 e_1 + e_2)$ and $e_2$ to a multiple of $e_1$, where $e_1$, $e_2$ are independent and the phase $t'$ is a unit. Then $t' c_1 = a + b = a\,(1-p)$, so $g = a/t'$.

**A phase or a force.** If $c_1 = 0$, then $c_n = 0$ for all $n \ge 1$: no quantum passes, and the crossing is a phase. This case does occur. The plain exchange of two strands is a braiding, and over a nontrivial ring it is not a unit times the five tiles, for any $p$ that has a tile. So the axioms alone do not give a split crossing. What gives it is an exchange of quanta of one kind that obeys the hexagon and the Leibniz rule with the same $p$. Over a field these two properties leave only two cases: $c_1 = 0$, and the crossing is a phase; or $c_1 \neq 0$, and then $g$ is a unit.

**Where the two properties hold.** For $U_q(\mathfrak{sl}_2)$ the states are the monomials in $x$ and $y$ with $yx = q^{-1}xy$, $D$ is the operator $E$, which takes $y$ to $x$, and $D'$ is $F$, which takes $x$ to $y$, with the products of the second strand read in the opposite order. The two properties hold with $p = q^{-2}$, and $g = q$. In the hexagon, $X = E \otimes K$ and $Y = 1 \otimes E$. For a strand of degree $k \ge 3$ there is one kind of quantum for each pair of states of the strand. The crossing of $U_q(\mathfrak{sl}_k)$ is an ordered product over the $k(k-1)/2$ pairs, with one sum of the above form for each \cite{kirillov-reshetikhin1990,levendorskii-soibelman1990}. In a symmetric power of the strand the counting stays the same, because the other quanta are in the factors $u$ and $v$. A quantum made of two steps, $y \to z \to x$, also counts like a single one: with $[m] = 1 + p + \cdots + p^{m-1}$,
$$
  [m+1]\,[n] - p\,[m]\,[n] = [n] .
$$
So each of these sums has phases and five tiles again. [The theorem on crossings of degree $k$](#thm:degree-k-crossing-is-a-product-of-passes) gives the exact formula.

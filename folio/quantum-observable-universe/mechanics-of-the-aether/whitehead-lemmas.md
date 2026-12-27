Let $L$ be a Lie algebra over a commutative ring $R$ and let $M$ be an $L$-module. An $n$-cochain is an alternating $R$-multilinear map $f\colon L^n \to M$. Let $d$ be the Chevalley–Eilenberg differential, which takes $n$-cochains to $(n+1)$-cochains, and let $H^n(L, M)$ be the cohomology: the kernel of $d$ on $n$-cochains modulo the image of $d$.

1. (*The Casimir homotopy, over every commutative ring.*) Let $\sum_a e_a \otimes e'_a \in L \otimes L$ be an element that $L$ kills, so $\sum_a [x, e_a] \otimes e'_a + e_a \otimes [x, e'_a] = 0$ for all $x \in L$. Put $C\,m = \sum_a e_a(e'_a\, m)$ for $m \in M$, and
$$
  (hf)(v_1, \dots, v_n) = \sum_a e_a\, f(e'_a, v_1, \dots, v_n)
$$
for an $(n+1)$-cochain $f$. Then $C$ commutes with $L$, and $dh + hd = C$ on cochains. So $C$ acts as zero on every $H^n(L, M)$, and if $C$ is bijective on $M$, then $H^n(L, M) = 0$ for all $n \ge 0$.

Now let $R = K$ be a field of characteristic zero, and let $L$ be semisimple of finite dimension.

2. If $M$ is simple, of finite dimension and not trivial, then $H^n(L, M) = 0$ for all $n \ge 0$.
3. (*Whitehead's lemmas.*) If $M$ is a union of submodules of finite dimension, then $H^1(L, M) = 0$ and $H^2(L, M) = 0$.
4. (*Weyl's theorem.*) If $M$ has finite dimension, then every submodule of $M$ has a complement that is a submodule.

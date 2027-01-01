Let $R$ be a strictly linearly ordered :refterm[commutative ring]{#meqou-annexes:commutative-ring} (hereafter the ordered base :refterm[ring]{#meqou-annexes:ring} $R$). Fix reciprocal deformation elements $q, p \in R$ ([aether deformation parameter](#meqou-foundations:def:aether-parameter)), a reciprocal two-strand share element $s_4 \in R$, and threshold-square elements $h_{D,\mathrm{sq}}, h_{N,\mathrm{sq}} \in R$ satisfying $q p = 1$ and $s_4(q + p) = 1$. Define in $R$ the two-sided skein step $h := q - p$, the symmetric quantum integers $[2]_q := q + p$ and $[3]_q := q^2 + 1 + p^2$, the self-dual shift scalar $K_{W,W^*} := [2]_q - 2$, the single-step $(2, 1)$ character $\chi_{(2,1)}(V_0; q, p) := -(1 + h^2)$, the three-fold Borromean $(2, 1)$ character :refterm[polynomial]{#meqou-annexes:polynomial} $\chi_{(2,1)}(V_0^3; q, p) := 2 - 3 h^4 - h^6$ ([Borromean Markov trace closed form](#prop:borromean-markov-trace-closed-form)), and the squared unit-deficit factor $\kappa_0(p) := (1 - p)^2$. Then the following four families of algebraic and ordered-ring laws hold \cite{hoefsmit1974,jones1987,murasugi1996,polishchuk-positselski2005}:

1. *Koszul--Skein ring identities and $(2, 1)$ Borromean character factorizations.* In $R$,

   $$
   [3]_q = 3 + h^2, \qquad 1 + h^2 = [3]_q - 2, \qquad [2]_q^2 - 1 = [3]_q,
   $$

   $$
   h^2 = K_{W,W^*}([2]_q + 2), \qquad q K_{W,W^*} = (q - 1)^2, \qquad [3]_q^2 - 9 = K_{W,W^*}([2]_q + 2)([3]_q + 3),
   $$

   together with $\chi_{(2,1)}(V_0; q, p) = -([3]_q - 2)$ and the two equivalent factorizations

   $$
   \chi_{(2,1)}(V_0^3; q, p) = ([3]_q - 2)\bigl(3 - ([3]_q - 2)^2\bigr) = \bigl(1 + K_{W,W^*}([2]_q + 2)\bigr)\Bigl(3 - \bigl(1 + K_{W,W^*}([2]_q + 2)\bigr)^2\Bigr).
   $$

2. *Reciprocal $[2]_q$-share complement and linear shift-scalar identities.* In $R$ (casting the natural-number differences $2 - 2 = 0$ and $3 - 2 = 1$ into $R$),

   $$
   [2]_q^2(1 - s_4^2) = [3]_q, \qquad (2 - 2)\cdot [3]_q = 0, \qquad (3 - 2)\cdot [3]_q = [3]_q, \qquad 1 + K_{W,W^*} = [2]_q - 1.
   $$

3. *Ordered-ring $(2, 1)$ character sign equivalences and threshold reversal.* In the strictly linearly ordered commutative ring $R$, one has $0 < [3]_q - 2$ and $\chi_{(2,1)}(V_0; q, p) < 0$, together with the square-root-free sign equivalences

   $$
   0 \le \chi_{(2,1)}(V_0^3; q, p) \iff ([3]_q - 2)^2 \le 3 \iff \bigl(1 + K_{W,W^*}([2]_q + 2)\bigr)^2 \le 3,
   $$

   $$
   0 < \chi_{(2,1)}(V_0^3; q, p) \iff ([3]_q - 2)^2 < 3,
   $$

   and the strict sign reversal $3 < ([3]_q - 2)^2 \implies \chi_{(2,1)}(V_0^3; q, p) < 0$.

4. *Strict interior window $1 < q \le 5/4$ and multi-threshold regime separation.* In $R$:
   - if $1 < q$, then $0 < \kappa_0(p)$;
   - if $1 < q$ and $4 q \le 5$, then $0 < \chi_{(2,1)}(V_0^3; q, p)$, $([3]_q - 2)^2 < 3$, and $0 < [3]_q^2 - 9$;
   - if $1 < q$, $0 \le h_{D,\mathrm{sq}}$, $h_{D,\mathrm{sq}} < h_{N,\mathrm{sq}}$, and $(1 + h_{N,\mathrm{sq}})^2 = 3$, then $h_{D,\mathrm{sq}} < h^2 \le h_{N,\mathrm{sq}}$ implies $0 \le \chi_{(2,1)}(V_0^3; q, p)$ and $0 < \kappa_0(p)$, whereas $h_{N,\mathrm{sq}} < h^2$ implies $\chi_{(2,1)}(V_0^3; q, p) < 0$ and $0 < \kappa_0(p)$.

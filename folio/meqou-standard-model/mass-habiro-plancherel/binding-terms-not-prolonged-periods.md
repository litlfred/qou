*Let $q \ge 1$ be real, and let $[m]_q$ be the $q$-integer in either convention, $(q^m-1)/(q-1)$ or $(q^m-q^{-m})/(q-q^{-1})$. Consider three forms of the terms in the [binding recurrence](#prop:binding-genfun-qdifference):*

- *the normalised terms $b_m$, with $b_0 = b_1 = 1$ and $[m+2]_q\,b_{m+2} = b_{m+1} + b_m$;*
- *the unnormalised terms $f_m = [m]_q!\,b_m$, so that $f_{m+2} = f_{m+1} + [m+1]_q\,f_m$;*
- *the body terms $B_n = f_n/n$ for $n \ge 1$, in the case $q = 1$, where $f_n$ is the $n$-th involution number.*

*Then:*

1. *None of the three sequences $x$ satisfies a relation $\sum_{j=0}^{d} a_j\,x_{n+j} = 0$ for all large $n$, with real constants $a_j$ that are not all zero.*
2. *Let $V$ be a real vector space of finite dimension, $M$ an endomorphism of $V$, $v_0 \in V$, and $\varphi$ a linear functional. None of the three sequences agrees with the periods $\varphi(M^n v_0)$ for all large $n$.*
3. *If $V$ may have infinite dimension, then every sequence has the form $\varphi(M^n v_0)$.*

The [prolonged Seiberg–Witten periods](#prop:prolonged-periods-fixed-depth) are of the form in item 2, because the Gauss–Manin period space has finite rank. So the recurrence of the binding terms is not the recurrence of these periods, and its coefficients cannot be read off the prolongation operator on this space. Item 3 shows that a prolongation operator of infinite rank gives no condition by itself: an identification with the binding recurrence would need further structure that fixes the operator.

The point of the normalisation by $2\sinh(\tau/2)$ is that numerator and denominator are both odd under the bar involution $u \mapsto u^{-1}$, so their ratio is even.

*Item 1.* Replacing $u$ by $u^{-1}$ swaps the two terms of $u - u^{-1}$, which changes its sign. The same swap in $u^m - u^{-m}$ changes the sign of $d_m$; the factor $m$ is unaffected.

*Item 2.* By item 1, $s(u^{-1})\,d_m(u) = -s(u)\,d_m(u) = s(u)\,(-d_m(u)) = s(u)\,d_m(u^{-1})$. Both sides are written without division, so the statement holds in any commutative ring; where the denominators are invertible it says that $s/d_m$ takes the same value at $u$ and at $u^{-1}$.

*Item 3.* For the unshifted form take $m = 1$. The left side is $-(q-1)^2$ and the right side is $-(q^{-1}-1)^2$. They differ by $(q^{-1}-1)^2 - (q-1)^2 = -(q - q^{-1})(q + q^{-1} - 2)$, using $q q^{-1} = 1$. For $q > 1$ both factors are positive, because $q > q^{-1}$ and $q + q^{-1} > 2$. So the difference is strictly negative and the two sides are not equal: without the half-step shift, the mode is not symmetric under $q \leftrightarrow q^{-1}$.

By induction $(q - q')[k] = q^k - q'^k$ (`h_mul_qInt_eq`). Multiply part 1 by $(q - q')^2$. Then, using $qq' = 1$,

$$
(q^N - q'^N)(q^{N+1} - q'^{N+1}) - (q^{N-j} - q'^{N-j})(q^{N+1+j} - q'^{N+1+j}) = q^{2j+1} + q'^{2j+1} - q - q',
$$

and the right side is $(q^j - q'^j)(q^{j+1} - q'^{j+1})$. Since $q > 1 > q' > 0$, the factor $(q - q')^2$ is positive and cancels, which gives part 1. Each $[k]$ with $k \ge 1$ is positive when $q > 1$, so $[j][j+1] > 0$, and part 2 follows (`f7_schur_cassini_sum19_global_maximality`). $\square$

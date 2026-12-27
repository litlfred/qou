Everything follows from the telescoping identity $(q^2 - 1)\,(n)_q = q^{2n} - 1$ and from the positivity of sums of powers.

*Item 1.* At $q = \zeta$ and $n = N$ the right side is $0$. As $\zeta^2 - 1$ is not a zero divisor, $(N)_\zeta = 0$ (`root_of_unity_clearedQInt_vanishes`).

*Item 2.* For $q > 1$ each of the $n$ terms $q^{2k}$ is at least $1$, so $(n)_q \geq n$. Passing from $n$ to $n + 1$ adds the positive term $q^{2n}$ (`real_saddle_clearedQInt_strictly_positive_and_increasing`).

*Item 3.* For $r > N$ the product contains the factor with $c = N$, which is $q^{2N} - q^{2N} = 0$ (`clearedColumnCapFactor_eq_zero_of_gt`).

*Item 4.* From $q > 1$ one gets $0 < q^{-1} < 1$, so its powers are positive and strictly decreasing. The sum is geometric, and multiplication by $1 - q^{-1}$ telescopes it. The bound holds because $q^{-S}q^{-M} > 0$ (`real_saddle_exponential_action_suppression_without_hard_zero`).

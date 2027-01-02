The first half uses one property of the clock: [every morphism commutes with it](#prop:categorical-time-calculus). A wave can be handed to the parts before it runs or after it has run, and the result is the same.

*Item 1.* Insert the cut in front of the clock and move each $\pi_i$ through it:

$$
  T_X^{n} \;=\; T_X^{n} \circ \sum_i \iota_i \pi_i \;=\; \sum_i T_X^{n}\, \iota_i\, \pi_i \;=\; \sum_i \iota_i\, T_{X_i}^{n}\, \pi_i .
$$

The last step is naturality of $T^{n}$ for $\iota_i \colon X_i \to X$. Nothing else about the parts is used: they need not be simple, and the cut need not be a direct sum.

*Item 2.* Turns add up, $T_X^{m+n} = T_X^{n} \circ T_X^{m}$. Apply item 1 to $T_X^{m}$ with the first cut and to $T_X^{n}$ with the second. Between the two stand the morphisms $\pi'_j \iota_i \colon X_i \to X'_j$: what the part $i$ of the first cut sends to the part $j$ of the second. The left side does not know the cuts, so the sum does not depend on them, nor on the turn at which the second cut is made.

*Item 3.* If one turn of $X_i$ is the unit $\theta_i$, then $n$ turns are $\theta_i^{n}$, for negative $n$ as well. Put this into item 1.

For the second half, each statement compares exponents of $u$.

*Item 4.* One turn of a pair is the turn of each part and one [meeting](#def:categorical-time). For the label $a$ and a spin strand, read on the summand $a + 1$, [the meeting proposition](#prop:super-time-meeting) gives the exponent $\mathcal{D} - 1 = a$ of $q$. In powers of $u$ this is $(a+1)(a+3) = a(a+2) + 3 + 2a$.

*Item 5.* By item 4 the factor from $\theta_a$ to $\theta_{a+1}$ is $\theta_1 q^{a}$, and the factor from $\theta_{a+1}$ to $\theta_{a+2}$ is $\theta_1 q^{a+1}$. Their ratio is $q$, which is the claim after clearing the inverses. The reason is visible in the strands: the last strand meets every strand that is already there, so with one strand more it has one meeting more, and on the top summand that meeting is worth $q$. At $a = 0$ the formula reads $\theta_2 = q\, \theta_1^2$: two spin strands on the label $2$ make their own two turns and one meeting.

For the converse, $t_a$ and $t_{a+1}$ determine $t_{a+2}$, because $t_a$ is a unit. The sequence $\theta$ obeys the same rule and has the same first two terms, so the two agree by induction.

*Item 6.* The exponents of $u$ in one turn differ by $(a+1)(a+3) - (a-1)(a+1) = 4(a+1)$, which is $2(a+1)$ powers of $q$. Take the $n$-th power.

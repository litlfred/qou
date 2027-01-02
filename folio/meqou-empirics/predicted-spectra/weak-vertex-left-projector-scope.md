This remark records what [the weak vertex insertion](#meqou-standard-model:prop:weak-vertex-left-projector) does not say, and where its definition of $W$ comes from. The knot-level values below are exact symbolic computations, not proofs.

**Scope at the level of a knot.** The statement is about one crossing. It does not extend to the trace of the vertex knot $T_{3,5}$, the closure of $(\sigma_1\sigma_2)^5$ in $H_3(q)$. Under the Markov trace $\mathrm{tr}_M$ at $z = q^3/(q^2+1)$, the part of that trace on the right line of $\sigma_1$ is

$$
\mathrm{tr}_M\bigl((\sigma_1\sigma_2)^5\, P_R\bigr) \;=\; -\frac{q^2}{(q^2+1)^3} \;\neq\; 0 .
$$

At the proton-anchored $q_0$ this is $-9.33\,\%$ of $\mathrm{tr}_M\bigl((\sigma_1\sigma_2)^5\bigr)$. All of it comes from the two-dimensional block of $H_3(q)$, since $y_{(1^3)} = 0$ at $z = q^3/(q^2+1)$. For the torus words $(\sigma_1\sigma_2)^N$ the right-line part repeats with period $3$ in $N$ and is never zero.

This holds for every trace with $y_{(2,1)} \neq 0$, not only at $z = q^3/(q^2+1)$. Write a trace on $H_3(q)$ as $\tau = y_{(3)}\chi_{(3)} + y_{(2,1)}\chi_{(2,1)} + y_{(1^3)}\chi_{(1^3)}$. Assume $|q| > 1$, so that $P_R = P_-$, and $[3]_q \neq 0$. Then $\tau(x P_R) = 0$ for every $x$ if and only if $y_{(2,1)} = y_{(1^3)} = 0$. With $\tau(1) = 1$, such a trace is the augmentation $\sigma_i \mapsto q$; it already suffices that $\tau$ vanish on $P_R$ and on $\sigma_2 P_R$. Since $y_{(2,1)} = q^2/(q^2+1)^2 \neq 0$ at $z = q^3/(q^2+1)$, no word-level one-sidedness holds.

**Where the weak vertex comes from.** The definition of $W$ rests on two inputs that are chosen, not derived.

1. *The one-sided requirement.* $W$ is required to act as $\sigma^{-1}$ on one eigenline of $\sigma$ and as $\sigma$ on the other. This is an ansatz.
2. *The side.* The eigenline on which $W$ acts as $\sigma^{-1}$ is the left line, by the definition of $P_L$ above.

Given the two inputs, $W$ is unique: an element $x$ with $x P_+ = a P_+$ and $x P_- = b P_-$ equals $a P_+ + b P_-$. With $J = P_+ - P_-$ and $|q| > 1$, the two one-sided elements are

$$
\sigma^{-1} P_+ + \sigma P_- \;=\; q^{-1} J, \qquad \sigma P_+ + \sigma^{-1} P_- \;=\; q\, J .
$$

So $W = q^{-1}J$, and the element with the opposite side, $qJ$, differs from it only by the scalar $q^2$. The Proposition above follows from the inputs and is, in this sense, close to a restatement of them.

**What this does not say.** It does not identify $W$ with the physical weak coupling.

**How the knot-level values are computed.** The knot-level value is an exact symbolic computation over the three Wedderburn blocks of $H_3(q)$, with the $z = q^3/(q^2+1)$ Markov weights $y_{(3)} = (q^4+1)/(q^2+1)^2$, $y_{(2,1)} = q^2/(q^2+1)^2$, and $y_{(1^3)} = 0$. The same computation reproduces $\mathrm{tr}_M\bigl((\sigma_1\sigma_2)^5\bigr) = q^2(q^{12}+q^8-1)/(q^2+1)^2$.

For the trace characterisation, let $\sigma_1$ and $\sigma_2$ act on the two-dimensional block by explicit matrices that satisfy the Hecke and braid relations. Then $\tau(P_R) = y_{(2,1)} + y_{(1^3)}$ and $\tau(\sigma_2 P_R) = y_{(2,1)}\,q^3/(q^2+1) - y_{(1^3)}\,q^{-1}$. If both vanish, then $y_{(2,1)}(q^4+q^2+1) = 0$, so $y_{(2,1)} = y_{(1^3)} = 0$ when $[3]_q \neq 0$. Conversely, $P_R$ is zero on the trivial block, so the remaining term $y_{(3)}\chi_{(3)}(x P_R)$ vanishes for every $x$.

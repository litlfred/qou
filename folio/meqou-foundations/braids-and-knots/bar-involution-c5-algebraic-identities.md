Let $q$ be invertible, $h = q - q^{-1}$ and $[2]_q = q + q^{-1}$. The identities below hold over every commutative ring in which the elements that are inverted are units.

**Half-step factorisation.** The parameter $h$ factors into $h_{1/2} = q^{1/2} - q^{-1/2}$ and $q^{1/2} + q^{-1/2}$. The inversion $q^{1/2} \mapsto q^{-1/2}$ changes the sign of $h_{1/2}$ and fixes the second factor, so the bar-anti-symmetry of $h$ comes from $h_{1/2}$ alone.

The second factor is not $1/z$. For the Markov parameter $z = q^3/(q^2+1)$ the reciprocal is $1/z = (q^2+1)/q^3 = [2]_q/q^2$. For real $q > 0$ it equals the second factor only at $q = 1$. To see this, write the second factor as $u + u^{-1}$ with $u > 0$ and $u^2 = q$. The equation $u + u^{-1} = (u^2 + u^{-2})\,u^{-4}$ is $u^7 + u^5 - u^4 - 1 = 0$, that is

$$
(u - 1)(u^6 + u^5 + 2u^4 + u^3 + u^2 + u + 1) = 0,
$$

and the second factor is positive for $u > 0$. At $q_0$ the two values are $1.632\ldots$ and $2.0027\ldots$

**The coupling $b^2 = 1 - 1/[2]_q^2$.** In the two-dimensional representation of $H_3(q)$ let $\sigma_0$ act as $\mathrm{diag}(q, -q^{-1})$ and $\sigma_1$ as $\begin{pmatrix} a & b \\ c & d \end{pmatrix}$ with $b$ not a zero divisor. The upper right entries of the quadratic relation and of the braid relation give $a + d = h$ and $q a - q^{-1} d = -1$. So $a = -q^{-2}/[2]_q$ and $d = q^2/[2]_q$. The upper left entry of the quadratic relation then gives

$$
b\,c \;=\; 1 + h a - a^2 \;=\; 1 + a d \;=\; 1 - \frac{1}{[2]_q^2}.
$$

Conversely, these values satisfy all relations. In the symmetric form $b = c$ this is $b^2(q) = 1 - 1/[2]_q^2$.

**The closed form.** Since $[2]_q^2 = h^2 + 4$, the quantity $c_5 = -b^2 - \tfrac12$ of [the decomposition](#meqou-standard-model:prop:c5-involution-leibniz-decomposition) is

$$
c_5(q) \;=\; -\tfrac{3}{2} + \frac{1}{[2]_q^2} \;=\; -\tfrac{3}{2} + \frac{1}{h^2 + 4}.
$$

It is an even function of $h$, so the bar involution fixes it. The constant $-\tfrac32$ is the sum of the $-1$ in $-b^2$ and the $-\tfrac12$ in the definition of $c_5$. At the :refterm[classical limit]{#classical-limit-functor} $q = 1$ the value is $-\tfrac54$.

**The same quantity as a Markov weight.** At $z = q^3/(q^2+1)$ write the Markov trace of $H_3(q)$ as $y_{(3)}\chi^{(3)} + y_{(2,1)}\chi^{(2,1)} + y_{(1^3)}\chi^{(1^3)}$. Its values at $1$, $\sigma_0$ and $\sigma_0\sigma_1$ give

$$
\begin{aligned}
1 &= y_{(3)} + 2\,y_{(2,1)} + y_{(1^3)}, \\
z &= q\,y_{(3)} + h\,y_{(2,1)} - q^{-1} y_{(1^3)}, \\
z^2 &= q^2\,y_{(3)} - y_{(2,1)} + q^{-2} y_{(1^3)} .
\end{aligned}
$$

The first two equations give $y_{(2,1)} + y_{(1^3)} = (q - z)/[2]_q = 1/[2]_q^2$. The third then becomes $(q^2 + 1 + q^{-2})\,y_{(1^3)} = 0$. If $q^2 + 1 + q^{-2}$ is not a zero divisor, the weights are therefore

$$
y_{(3)} = 1 - \frac{2}{[2]_q^2}, \qquad y_{(2,1)} = \frac{1}{[2]_q^2}, \qquad y_{(1^3)} = 0 .
$$

So $1/[2]_q^2$ is the weight of $(2,1)$, which is [the isospin-singlet weight](#meqou-standard-model:prop:branching-identity-isospin-weights) $\mu_-$.

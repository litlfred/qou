Let $R$ be a commutative ring, $A$ a commutative $R$-algebra and $\sigma \colon A \to A$ an $R$-algebra endomorphism, the *step*. Let $h \in A$ not be a zero divisor, and let $D \colon A \to A$ be an $R$-linear map with

$$
  \sigma(a) = a + h\, D(a) \qquad \text{for all } a \in A .
$$

So $h D$ is the difference of the step, and $D$ is its *rate*.

1. For all $a, b \in A$, $\; D(ab) = D(a)\, b + a\, D(b) + h\, D(a)\, D(b)$.

2. Modulo $h$ the rate is a derivation, and it factors through the Kähler differentials: there is exactly one $A$-linear map $f \colon \Omega_{A/R} \to A/hA$ with $f(\mathrm{d}a) = D(a) \bmod h$ for all $a$.

The time operator is such a step after transcription when $A$ is commutative, its product satisfies the [Leibniz rule for $d_T$](#prop:time-difference-calculus), and $T_A$ is the identity modulo an $h$ that is not a zero divisor; then $d_T = hD$. The $q$-shift is another. On $R[x]$ let $\sigma(x) = qx$ and $h = q - 1$, not a zero divisor. The rate sends $x^n$ to $(1 + q + \dots + q^{n-1})\, x^n$, and modulo $q - 1$ it is $x \tfrac{d}{dx}$.

In this order the rules of the calculus of one variable are what is left of rules for steps. The [Leibniz rule](#prop:time-difference-calculus) with its extra turn becomes the product rule, [summation by parts](#prop:time-difference-by-parts) for a step that preserves the integral becomes integration by parts with its minus sign, when $h$ is a scalar in $R$ that can be cancelled there, and $\int d_T a = 0$ says that a total difference integrates to zero.

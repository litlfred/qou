Let $(\mathbf{C}, A, \tau)$ be a model of a [quantum observable universe](#def:quantum-observable-universe) over a commutative counting ring $R$ without zero divisors, with [fundamental object](#def:fundamental-object) $V_0$, volume form $\epsilon$ and coform $\eta$. Suppose the transcribed image $V = \tau(V_0)$ has rank two and carries the rank-two Drinfeld–Jimbo braiding $c_q$ of the [braiding-naturality theorem](#thm:braiding-naturality-simplicity-and-euler-divided-powers), with $q \in R^\times$.

1. *Chirality.* The two-strand chirality condition $c_q \neq c_q^{-1}$ holds if and only if $q - q^{-1} \neq 0$. In particular the symmetric points $q = \pm 1$ are not models.
2. *The transcription is a character.* There is a surjective ring homomorphism $\chi \colon \operatorname{End}_{\mathbf{C}}(V_0) \to R$ with
$$
  \tau(x) = \chi(x) \cdot \mathrm{id}_V \qquad \text{for every } x \in \operatorname{End}_{\mathbf{C}}(V_0).
$$
3. *Observable quotient.* Let $\rho$ be an $R$-valued readout on $\operatorname{End}_R(V)$ with $\rho(r \cdot \mathrm{id}_V) = r\,d$ for a non-zero $d \in R$. Then $x$ and $y$ are observationally indistinguishable, $\rho(\tau(wx)) = \rho(\tau(wy))$ for all $w$, if and only if $\chi(x) = \chi(y)$. So the [simple fundamental object](#conj:fundamental-object-simple) holds on the observable quotient $\mathbf{C}_\tau$ of the [quantum universe](#def:quantum-universe).
4. *Faithfulness.* $\operatorname{End}_{\mathbf{C}}(V_0) = R \cdot \mathrm{id}_{V_0}$ holds if and only if $\tau$ is injective on $\operatorname{End}_{\mathbf{C}}(V_0)$.
5. *From two strands to one.* If $\tau$ is injective on $\operatorname{End}_{\mathbf{C}}(V_0 \otimes V_0)$, then it is injective on $\operatorname{End}_{\mathbf{C}}(V_0)$. This uses only that $\mathbf{C}$ is monoidal, that $\tau$ is monoidal, and one snake identity of $(\epsilon, \eta)$.
6. *Faithfulness is not forced.* For every non-zero commutative ring $R$ and every $q$, the dual numbers $E = R[\varepsilon]/(\varepsilon^2)$ with $t(r + s\varepsilon) = r \cdot \mathrm{id}_V$ satisfy every hypothesis placed on $\tau$ in items 2 and 3, and $t(\varepsilon) = t(0)$ with $\varepsilon \neq 0$.

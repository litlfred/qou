The idea is to build $S$ from two maps that the relations allow, and then to compare two Markov traces, since a Markov trace is determined by its parameter.

**Item 1: existence.** Two maps are read off from the defining relations. The first is the bar involution of Kazhdan and Lusztig \cite{kazhdan-lusztig1979}, the ring homomorphism with $q \mapsto q^{-1}$ and $\sigma_i \mapsto \sigma_i^{-1}$. It exists because the elements $\sigma_i^{-1} = \sigma_i - h$ satisfy the relations of $H_n$ with $q$ and $q^{-1}$ exchanged: inverting both sides of a braid relation gives the same relation between the inverses, and the quadratic relation is the last formula of item 2. The second is the reversal $\sigma_{i_1} \cdots \sigma_{i_k} \mapsto \sigma_{i_k} \cdots \sigma_{i_1}$, which is linear over $\mathbb{Z}[q, q^{-1}]$ and reverses products. It exists because the elements $\sigma_i$ of the opposite algebra satisfy the same relations: $\sigma_i\sigma_{i+1}\sigma_i = \sigma_{i+1}\sigma_i\sigma_{i+1}$ and $\sigma_i\sigma_j = \sigma_j\sigma_i$ for $|i - j| \ge 2$ read the same backwards, and the quadratic relation involves one generator. Let $S$ be the bar involution followed by the reversal. It is additive, reverses products, satisfies $S(cx) = \bar c\,S(x)$, and sends $\sigma_i$ to the reversal of $\sigma_i - h$, which is $\sigma_i^{-1}$.

**Item 1: uniqueness.** Let $S$ and $S'$ both have the listed properties. Then $S(1) = 1$: apply $S$ to $\sigma_1 \cdot 1 = \sigma_1$ and cancel the invertible element $\sigma_1^{-1}$; likewise $S'(1) = 1$. The composite $S \circ S'$ reverses products twice and conjugates scalars twice, so it is a homomorphism of $\mathbb{Z}[q, q^{-1}]$-algebras. It sends $\sigma_i$ to $S(\sigma_i - h) = \sigma_i^{-1} + h = \sigma_i$. The $\sigma_i$ generate $H_n$, so $S \circ S'$ is the identity. With $S' = S$ this says that $S$ is an involution. For general $S'$ it gives $S(S'(x)) = x = S(S(x))$, and $S$ is injective, so $S' = S$. Finally $S(c) = \bar c\,S(1) = \bar c$ for a scalar $c$; so $S(q) = q^{-1}$ and $S(h) = q^{-1} - q = -h$.

**Item 2: why the twist is needed.** Multiply $\sigma_i^2 = h\sigma_i + 1$ by $\sigma_i^{-2}$: this gives $1 = h\sigma_i^{-1} + \sigma_i^{-2}$, that is

$$
  (\sigma_i^{-1})^2 + h\,\sigma_i^{-1} - 1 = 0 .
$$

This is the quadratic relation with $h$ replaced by $-h$, which is what a map with $S(h) = -h$ must respect. Subtracting $2h\sigma_i^{-1}$ gives $(\sigma_i^{-1})^2 - h\sigma_i^{-1} - 1 = -2h\,\sigma_i^{-1}$. A linear anti-endomorphism with $\sigma_i \mapsto \sigma_i^{-1}$ sends $1$ to $1$, as above, so it carries the relation $\sigma_i^2 - h\sigma_i - 1 = 0$ to $(\sigma_i^{-1})^2 - h\sigma_i^{-1} - 1 = 0$, and this forces $2h\,\sigma_i^{-1} = 0$. To see that this is false in $H_n$, apply the algebra homomorphism $H_n \to \mathbb{Z}[q, q^{-1}]$ with $\sigma_j \mapsto q$ for all $j$. It sends $2h\,\sigma_i^{-1}$ to $2h\,q^{-1} = 2 - 2q^{-2} \ne 0$. The same argument applies over any commutative ring in which $2(q - q^{-1}) \ne 0$.

**Item 3: the value on a generator.** The trace axioms $\mathrm{tr}_M(\sigma_i) = z$ and $\mathrm{tr}_M(1) = 1$ give $w := \mathrm{tr}_M(\sigma_i^{-1}) = z - h$. To compare $w$ with $z(q^{-1})$ without dividing, write $z$ through $(q^2+1)z = q^3$. Then

$$
  (q^2+1)\,w = q^3 - (q^2+1)(q - q^{-1}) = q^{-1} .
$$

Multiplying by $q^{-2}$ gives $(q^{-2} + 1)\,w = q^{-3}$, which is the defining equation of $z(q^{-1})$. Multiplying instead by $q^4$ gives $(q^2+1)\,q^4 w = q^3 = (q^2+1)\,z$. Since $q^2 + 1$ is a unit of the ring of values, $w = z(q^{-1}) = q^{-4}z$. It differs from $z$ because $h \neq 0$.

**Item 3: every element.** Write $\bar{\phantom{c}}$ also for the substitution $q \mapsto q^{-1}$ in $\mathbb{Z}[q^{\pm 1}, (q^2+1)^{-1}]$; it exists there because $q^{-2} + 1 = q^{-2}(q^2 + 1)$ is a unit. For $x \in H_n$ put

$$
  t(x) = \overline{\mathrm{tr}_M(S(x))} .
$$

The trace itself exists by [the Markov trace proposition](#meqou-geometry-and-mass:prop:markov-trace-hecke-functional), used over this larger ring (there the generators are numbered from $0$, and $H_m$ has $m$ of them). The claim is $t = \mathrm{tr}_M$. The map $t$ is linear, since the scalars are conjugated twice. It has $t(1) = 1$, and $t(xy) = t(yx)$ because $S$ reverses products and $\mathrm{tr}_M$ is cyclic. It is compatible with the inclusions $H_{n} \subset H_{n+1}$, because $S$ is. For the Markov property let $x \in H_n$. Then

$$
  \mathrm{tr}_M(S(x\,\sigma_n)) = \mathrm{tr}_M(\sigma_n^{-1} S(x)) = \mathrm{tr}_M(S(x)\,\sigma_n) - h\,\mathrm{tr}_M(S(x)) = (z - h)\,\mathrm{tr}_M(S(x)) ,
$$

and conjugating gives $t(x\,\sigma_n) = \overline{z - h}\;t(x) = z\,t(x)$, by the value on a generator. So $t$ is a Markov trace with parameter $z$. There is only one such trace: every element of $H_{n+1}$ is a sum of elements $a$ and $a\,\sigma_n b$ with $a, b \in H_n$, and cyclicity and the Markov property give $\mathrm{tr}_M(a\,\sigma_n b) = z\,\mathrm{tr}_M(ba)$, so the trace on $H_{n+1}$ is determined by the trace on $H_n$. Hence $t = \mathrm{tr}_M$, and conjugating once more gives $\mathrm{tr}_M(S(x)) = \overline{\mathrm{tr}_M(x)}$.

**The fixed elements.** $S$ is an involution, so $S(x + S(x)) = S(x) + x$. For $x = \sigma_i$ this is $\sigma_i + \sigma_i^{-1} = 2\sigma_i - h$, by the relation $\sigma_i^{-1} = \sigma_i - h$.

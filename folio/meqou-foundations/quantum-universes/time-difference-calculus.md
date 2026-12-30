Let $\mathbf{C}$ be as in the definition of the [time difference](#def:time-difference). Let $A$ be an object with a product $\mu \colon A \otimes A \to A$ and a two-sided unit $\eta \colon \emptystrand \to A$. Associativity is not used.

1. ***(Composition.)*** For $P \colon X \to Y$ and $Q \colon Y \to Z$, $\; d_T(Q \circ P) = Q \circ d_T(P) = d_T(Q) \circ P$.

2. ***(The vacuum.)*** $d_T(x) = 0$ for every morphism $x$ that starts or ends at $\emptystrand$.

3. ***(Side by side.)*** For $P \colon X \to X'$ and $Q \colon Y \to Y'$,

$$
  d_T(P \otimes Q) = d_T(P) \otimes Q + P \otimes d_T(Q) + d_T(P) \otimes d_T(Q) + (M_{X',Y'} - \mathrm{id}) \circ (T_{X'} P \otimes T_{Y'} Q) .
$$

4. ***(Leibniz rule.)*** For $a \colon X \to A$ and $b \colon Y \to A$ write $ab = \mu \circ (a \otimes b)$. The rule

$$
  d_T(ab) = d_T(a)\, b + T(a)\, d_T(b), \qquad T(a) = T_A \circ a,
$$

  holds for all $a$ and $b$ if and only if $\mu \circ M_{A,A} = \mu$, that is, when the product does not change if its two factors first go once around each other. It holds in particular when $A$ is braided commutative, $\mu \circ \beta_{A,A} = \mu$.

5. ***(One-forms.)*** Let $\mathrm{d}a = a \otimes 1 - 1 \otimes a$ be the universal difference $\mathrm{d} \colon A \to A \otimes A$. Then $\mu \circ \mathrm{d} = 0$, and

$$
  d_T = \mu \circ (T_A \otimes \mathrm{id}_A) \circ \mathrm{d} .
$$

By item 1, $d_T$ is not a derivation for composition: a process followed by another is differentiated once, at either place. The Leibniz rule belongs to products. By item 2 an element in the sense of a morphism $\emptystrand \to A$ has no time difference, so in item 4 the letters $a$ and $b$ stand for morphisms from arbitrary objects.

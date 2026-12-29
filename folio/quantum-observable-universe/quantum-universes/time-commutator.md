Let $\mathbf{C}$ be as in the definition of the [time difference](#def:time-difference), and let $\mu \colon A \otimes A \to A$ be a morphism, written as a product, $ab = \mu \circ (a \otimes b)$ for $a \colon X \to A$ and $b \colon Y \to A$. No unit is needed, and associativity is used only in item 2. Multiplication by $a$ is the map $L_a = \mu \circ (a \otimes \mathrm{id}_A) \colon X \otimes A \to A$, and its commutator with time is

$$
  [T, L_a] \;=\; T_A \circ L_a - L_a \circ (\mathrm{id}_X \otimes T_A) \colon X \otimes A \longrightarrow A, \qquad [T, L_a](b) = T(ab) - a\, T(b) .
$$

1. ***(Product rule.)*** For all $a$ and $b$, with no condition on $\mu$,

$$
  d_T(ab) \;=\; [T, L_a](b) + a\, d_T(b) .
$$

2. ***(The commutator is a derivation.)*** If $\mu$ is associative, then for all $a$ and $b$

$$
  [T, L_{ab}] \;=\; [T, L_a]\, L_b + L_a\, [T, L_b] ,
$$

  that is, $[T, L_{ab}](c) = [T, L_a](bc) + a\,[T, L_b](c)$ for every $c \colon Z \to A$. As morphisms $X \otimes Y \otimes A \to A$ the two terms are $[T, L_a] \circ (\mathrm{id}_X \otimes L_b)$ and $L_a \circ (\mathrm{id}_X \otimes [T, L_b])$.

3. ***(A product after one turn.)*** $T(ab) = \mu \circ M_{A,A} \circ (T(a) \otimes T(b))$, where $M_{A,A}$ is the [meeting time](#def:categorical-time).

4. ***(When the meeting is invisible.)*** The formula $[T, L_a](b) = d_T(a)\, T(b)$ holds for all $a$ and $b$ if and only if $\mu \circ M_{A,A} = \mu$. In that case item 1 reads $d_T(ab) = d_T(a)\, T(b) + a\, d_T(b)$. This is the [Leibniz rule](#prop:time-difference-calculus) for $d_T$ with the turn on the other factor.

The Leibniz rule for $d_T$ needs a condition on the product. Item 1 is what remains without it: the derivative of $a$ is replaced by the commutator of time with multiplication by $a$.

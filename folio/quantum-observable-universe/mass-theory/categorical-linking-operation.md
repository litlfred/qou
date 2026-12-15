*Let $\mathbf{C}$ be a rigid monoidal $R$-linear category with braiding $c_{X, Y}$, and let $A$ be the Frobenius-Hopf :refterm[aether]{#aether}. The **categorical linking operation** is the family of $R$-linear maps*

$$
  \mathrm{Lk}_R^{(k)}
  \;\colon\;
  \mathrm{Hom}_R(\mathbf{1}, A) \otimes_R \mathrm{Hom}_R(\mathbf{1}, A)
  \;\longrightarrow\;
  \mathrm{End}_R(A),
$$

*defined by*

$$
  \mathrm{Lk}_R^{(k)}(a, b)
  \;:=\;
  (\mathrm{id}_A \otimes \tau_R) \,\circ\,
  \bigl( c_{A, A}^{\,k} \circ (a \otimes b) \otimes \mathrm{id}_A \bigr)
  \,\circ\, \mathrm{id}_A.
$$

*This evaluates the categorical trace-cut of a 2-component link: closing one component via the trace leaves the other as a free endomorphism.*

### Formal properties

1. **Linearity (proved):** $\mathrm{Lk}_R^{(k)}$ is $R$-bilinear.
2. **Reduction at $k = 0$ (proved):** $\mathrm{Lk}_R^{(0)}(a, b) = \tau_R(b) \cdot a^*$, recovering the rank-1 dual endomorphism.
3. **Multiplicativity (pre-trace half proved; post-trace half conditional):** Before the trace, additional linkings map to pre-composition with $c_{A, A}$. After the trace the same rule fails in general: a rigid monoidal example over $\mathbb{Q} \times \mathbb{Q}$ violates it, so it is a condition on the trace, not a consequence.
4. **Trace-cut symmetry (false for bar-compatible traces):** The claim was that cutting the left component produces the $\iota$-conjugate operation, $\mathrm{Lk}_R^{(k)}(a, b) = \iota\bigl(\mathrm{Lk}_R^{(-k)}(b, a)\bigr)$. The left side is a multiple of $a^*$ and the right side a multiple of $\iota(b)^*$, so the two differ in general. Over $\mathbb{Z}$, take $A = \mathbb{Z} \times \mathbb{Z}$ with trace $(x, y) \mapsto x + y$, trivial braiding, and identity dual and bar. These data are bar-compatible, and at $k = 0$, $a = (1, 0)$, $b = (0, 1)$ the two sides are $(1, 0)$ and $(0, 1)$.
5. **Bar-involution compatibility (proved for bar-compatible traces):** $\iota(\mathrm{Lk}_R^{(k)}(a, b)) = \mathrm{Lk}_R^{(-k)}(\iota(a), \iota(b))$.

Properties 1, 2 and the pre-trace half of 3 hold in every rigid monoidal category.

**Bar-compatible traces.** Call the trace **bar-compatible** if the bar involution $\iota$ is multiplicative, is semilinear over a ring involution $r \mapsto \bar r$ of $R$ (so $\iota(r x) = \bar r\,\iota(x)$), inverts the braiding ($\iota(c_{A,A}^{\,k}) = c_{A,A}^{\,-k}$ for every integer $k$), and commutes with the trace and the dual ($\tau_R \circ \iota = \overline{\tau_R(\cdot)}$, $\iota(a^*) = \iota(a)^*$). For such a trace, property 5 follows in one line. Apply $\iota$ to $\mathrm{Lk}_R^{(k)}(a, b) = \tau_R(c^k b)\, a^*$: the scalar becomes $\overline{\tau_R(c^k b)} = \tau_R(\iota(c^k b)) = \tau_R(c^{-k}\iota(b))$, and $a^*$ becomes $\iota(a)^*$. The result is $\mathrm{Lk}_R^{(-k)}(\iota(a), \iota(b))$. The same condition does not give property 4, by the example above. In this algebra model a left trace and a right trace are the same map, so asking the trace to be spherical as well changes nothing. The post-trace half of property 3 stays open; it fails for some rigid data, so it is a condition on the trace, not a consequence.

### Significance for electroweak symmetry breaking

The Higgs mechanism lifts a gauge boson from $\mathrm{Hom}_R(\mathbf{1}, A)$ (unbroken 1-component knot) to $\mathrm{End}_R(A)$ (broken 2-component link). The linking operation $\mathrm{Lk}_R^{(1)}$ realizes this lift categorically. The post-EWSB boson mass is the resulting Markov trace evaluated on the broken endomorphism.

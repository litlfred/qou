Let $Y$ be an object of an :refterm[$R$-linear]{#meqou-annexes:r-linear-category} :refterm[monoidal category]{#meqou-annexes:monoidal-category} with unit $\emptystrand$. A **:defterm[volume form of degree $k$]{#volume-form-of-degree}** on $Y$, for $k \ge 2$, consists of
- an epimorphism $\pi \colon Y^{\otimes k} \twoheadrightarrow \Lambda^k Y$ onto the $k$-th :refterm[exterior power]{#meqou-annexes:exterior-algebra} together with an isomorphism $\Lambda^k Y \cong \emptystrand$;
- a coform $\eta \colon \emptystrand \to Y^{\otimes k}$.

In degree two, $\eta$ and the composite $\epsilon \colon Y \otimes Y \twoheadrightarrow \Lambda^2 Y \cong \emptystrand$ are required to satisfy the two [snake identities](#def:snake-identity). An object carrying a volume form of degree two is called a **:defterm[fundamental object]{#fundamental-object}**.

**Vacuum rings.** Let $\tau$ be a strong :refterm[monoidal functor]{#meqou-annexes:monoidal-functor} to $R$-modules, and write $\mathsf{T}(Y)$ for the tensor algebra of $\tau(Y)$. The **:defterm[vacuum rings]{#vacuum-ring-of-a-strand}** of $Y$ with its volume form are
- $\mathsf{T}(Y)/(\tau(c))$, for every pairing $e \colon Y \otimes Y \to \emptystrand$ and coform $c \colon \emptystrand \to Y \otimes Y$ satisfying the [snake identities](#def:snake-identity);
- $\mathsf{T}(Y)/(\partial_2\eta)$, the ring of the volume form. Here $\partial_j\eta \subseteq \tau(Y)^{\otimes j}$, for $0 \le j \le k$, is spanned by the :defterm[mixed partials]{#mixed-partials} of $\eta$ of length $j$: apply $R$-linear functionals on $\tau(Y)$ to the first $k - j$ factors of $\tau(\eta)$. The defining relations are the mixed partials of length two.

**The chain of a volume form.** Removing one strand at a time from the volume form produces, with $B = \mathsf{T}(Y)/(\partial_2\eta)$, a sequence of maps
$$
  0 \to B \otimes \partial_k\eta \to B \otimes \partial_{k-1}\eta \to \dots \to B \otimes \partial_1\eta \to B \to R \to 0 , \qquad b \otimes (y \otimes u) \mapsto b y \otimes u ,
$$
called the :defterm[chain of the volume form]{#volume-form-chain}. It is formed in the same way over any residue field of $R$ from the image of $\tau(\eta)$.

**Fundamental strands.** Let $(\mathbf{C}, A, \tau)$ be a [model of a quantum universe](#def:quantum-universe-model) over $R$, with $\tau_{\mathcal D} \colon \mathbf{C} \to \mathcal{D}_R$. An object $Y_{\mathrm f}$ of $\mathbf{C}$ with image $Y = \tau_{\mathcal D}(Y_{\mathrm f})$ is a **:defterm[fundamental strand]{#fundamental-strand}** of degree $k \ge 2$ if $Y$ carries a volume form of degree $k$ satisfying the following five axioms.

- **N0** *(Continuum)* The vacuum states of $n$ copies of $Y$ grow polynomially in $n$: over every residue field of $R$, the dimension of the degree-$n$ component of each vacuum ring of $Y$ is bounded by a polynomial in $n$.
- **N1** *(No hidden symmetry)* The symmetry seen by $Y$ has no hidden charge: $Y$ has a :refterm[dual]{#meqou-annexes:right-dual} $Y^*$, and $\mathrm{Ad}(Y) = \ker(\mathrm{ev}_Y \colon Y \otimes Y^* \to \emptystrand)$ satisfies $\mathrm{Ad}(Y) \neq 0$ and $\mathrm{Hom}(\emptystrand, \mathrm{Ad}(Y)) = 0$. Both clauses of N1 depend only on the morphism $\mathrm{ev}_Y$, so the kernel need not exist as an object: $\mathrm{ev}_Y$ is not a monomorphism, and any morphism $x \colon \emptystrand \to Y \otimes Y^*$ with $\mathrm{ev}_Y \circ x = 0$ vanishes.
- **N2** *(One volume)* Every relation of $Y$, and every syzygy among its relations, is a partial derivative of the volume form: over every residue field of $R$, the image of $\tau(\eta)$ is not zero and the chain of the volume form is exact.
- **W2** *(Antisymmetry)* One turn of $Y$ in time is a unit, $T_Y = s \cdot \mathrm{id}_Y$ with $s \in R^{\times}$, and every crossing of two neighbouring strands of $Y^{\otimes k}$ acts on $\pi$ by one scalar $c \in R$ with $(-c)^{k-1} s = 1$. For $k \ge 3$, $1 - c$ is also not a zero divisor.
- **W3** *(Chirality)* Carrying one strand once around another is not the identity: $\tau(\beta_{Y_{\mathrm f},Y_{\mathrm f}})^2 \neq \mathrm{id}$.

**The vacuum algebra.** The **:defterm[vacuum algebra]{#vacuum-algebra}** $\mathrm{Vac}(V)$ of a fundamental object $V$ is the graded algebra with degree-$k$ component
$$
  \mathrm{Vac}_k(V) = \operatorname{coker}\Big(\bigoplus_{i=0}^{k-2} V^{\otimes i} \otimes \eta \otimes V^{\otimes (k-2-i)} \colon \bigoplus_{i=0}^{k-2} V^{\otimes (k-2)} \longrightarrow V^{\otimes k}\Big)
$$
and multiplication induced by $V^{\otimes j} \otimes V^{\otimes k} = V^{\otimes (j+k)}$, in any additive completion in which these cokernels exist.

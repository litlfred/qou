Let $Y$ be an object of an $R$-linear :refterm[monoidal category]{#meqou-annexes:monoidal-category} with unit $\emptystrand$. A **:defterm[volume form of degree $k$]{#volume-form-of-degree}** on $Y$, for $k \ge 2$, consists of
- an epimorphism $\pi \colon Y^{\otimes k} \twoheadrightarrow \Lambda^k Y$ and an isomorphism $\Lambda^k Y \cong \emptystrand$;
- a coform $\eta \colon \emptystrand \to Y^{\otimes k}$.

In degree two, $\eta$ and the composite $\epsilon \colon Y \otimes Y \twoheadrightarrow \Lambda^2 Y \cong \emptystrand$ are required to satisfy the two [snake identities](#def:snake-identity). For $k \ge 3$ no relation between $\eta$ and $\pi$ is asked. An object with a volume form of degree two is called a **:defterm[fundamental object]{#fundamental-object}**.

**Vacuum rings.** Let $\tau$ be a strong monoidal functor to $R$-modules, and write $\mathsf{T}(Y)$ for the tensor algebra of $\tau(Y)$. The **:defterm[vacuum rings]{#vacuum-ring-of-a-strand}** of $Y$ with its volume form are
- $\mathsf{T}(Y)/(\tau(c))$, for every pairing $e \colon Y \otimes Y \to \emptystrand$ and coform $c \colon \emptystrand \to Y \otimes Y$ that satisfy the snake identities;
- $\mathsf{T}(Y)/(\partial_2\eta)$, the ring of the volume form. Here $\partial_j\eta \subseteq \tau(Y)^{\otimes j}$, for $0 \le j \le k$, is spanned by the :defterm[mixed partials]{#mixed-partials} of $\eta$ that have length $j$: apply functionals on $\tau(Y)$ to the first $k - j$ factors of $\tau(\eta)$. The relations are the mixed partials of length two.

In degree two $\partial_2\eta$ is spanned by $\tau(\eta)$ itself, and in degree three by its first derivatives.

**The chain of a volume form.** Take a strand away from the volume form, then another, until none is left. With $B = \mathsf{T}(Y)/(\partial_2\eta)$ this gives a sequence of maps
$$
  0 \to B \otimes \partial_k\eta \to B \otimes \partial_{k-1}\eta \to \dots \to B \otimes \partial_1\eta \to B \to R \to 0 , \qquad b \otimes (y \otimes u) \mapsto b y \otimes u ,
$$
the :defterm[chain of the volume form]{#volume-form-chain}. It is formed in the same way over a residue field of $R$, from the image of $\tau(\eta)$. When it is exact, its second map gives the relations of the ring, the next one the relations between the relations, and so on, and after $k$ steps nothing is left over.

**Fundamental strands.** Let $(\mathbf{C}, A, \tau)$ be a [model of a quantum universe](#def:quantum-universe-model) over $R$, with $\tau_{\mathcal D} \colon \mathbf{C} \to \mathcal{D}_R$. Let $Y_{\mathrm f}$ be an object of $\mathbf{C}$ with image $Y = \tau_{\mathcal D}(Y_{\mathrm f})$. It is a **:defterm[fundamental strand]{#fundamental-strand}** of degree $k$ if $Y$ carries a volume form of degree $k$ with the following five properties.

- **N0** *(Continuum)* The vacuum states of $n$ copies of $Y$ grow like a power of $n$: over every residue field of $R$, the dimension of the part of degree $n$ of each vacuum ring of $Y$ is bounded by a polynomial in $n$.
- **N1** *(No hidden symmetry)* The symmetry seen by $Y$ has no hidden charge: $Y$ has a dual $Y^*$, and $\mathrm{Ad}(Y) = \ker(\mathrm{ev}_Y \colon Y \otimes Y^* \to \varnothing)$ satisfies $\mathrm{Ad}(Y) \neq 0$ and $\mathrm{Hom}(\varnothing, \mathrm{Ad}(Y)) = 0$.
- **N2** *(One volume)* Every law of $Y$, and every identity among its laws, is a partial derivative of the volume form: over every residue field of $R$, the chain of the volume form is exact.
- **W2** *(Antisymmetry)* One turn of $Y$ in time is a unit, $T_Y = s \cdot \mathrm{id}_Y$ with $s \in R^{\times}$, and every crossing of two neighbouring strands of $Y^{\otimes k}$ acts on $\pi$ by one scalar $c \in R$ with $(-c)^{k-1} s = 1$. For $k \ge 3$, also $1 - c$ is not a zero divisor.
- **W3** *(Chirality)* One strand carried once around another is not the identity: $\tau(\beta_{Y_{\mathrm f},Y_{\mathrm f}})^2 \neq \mathrm{id}$.

In degree two, W2 reads $\pi \circ \beta_{Y,Y} = -s^{-1}\,\pi$. The volume form is counted with W2, the condition that says how crossings act on it. Every degree $k \ge 2$ is allowed.

**What N1 asks.** Both conditions are about the map $\mathrm{ev}_Y$, so the kernel need not exist as an object: $\mathrm{ev}_Y$ is not a monomorphism, and a morphism $x \colon \varnothing \to Y \otimes Y^*$ with $\mathrm{ev}_Y \circ x = 0$ is zero. By duality such an $x$ is an endomorphism of $Y$ whose closed loop has the value zero. So N1 says that an endomorphism of $Y$ with loop value zero is zero. It holds when $Y$ has only scalar endomorphisms, its loop value is not a zero divisor, and $\mathrm{ev}_Y$ is not a monomorphism.

**What N0 and N2 ask.** Many copies of a strand behave like functions on a space with finitely many directions, which is N0. The volume form accounts for the vacuum completely and in finitely many steps, which is N2. So an observer can compute with finite data. Over a field, a ring of this kind is called Artin–Schelter regular. The last term of the chain is the line of the volume form, so the regular ring and the volume form are one datum: a quadratic Koszul Gorenstein algebra of global dimension $k$ is the ring of the length-two partials of a form of degree $k$ \cite{dubois-violette2007-multilinear}.

**The vacuum algebra.** The coform of a fundamental object $V$ also gives an algebra before transcription. The **:defterm[vacuum algebra]{#vacuum-algebra}** $\mathrm{Vac}(V)$ is the graded algebra with
$$
  \mathrm{Vac}_k(V) = \operatorname{coker}\Big(\bigoplus_{i=0}^{k-2} V^{\otimes i} \otimes \eta \otimes V^{\otimes (k-2-i)} \colon \bigoplus_{i=0}^{k-2} V^{\otimes (k-2)} \longrightarrow V^{\otimes k}\Big)
$$
in degree $k$, and multiplication induced by $V^{\otimes j} \otimes V^{\otimes k} = V^{\otimes (j+k)}$, so that $\mathrm{Vac}(V)$ is the tensor algebra of $V$ modulo $\eta$ in any additive completion in which these cokernels exist. Its degree-zero piece is the unit $\emptystrand$, whose endomorphisms form the [vacuum ring](#cor:vacuum-ring) $\mathrm{End}(\emptystrand)$. A strong monoidal functor that preserves these cokernels sends it to $R\langle \tau(V)\rangle/(\tau(\eta))$, the first of the vacuum rings above.

Let $Y$ be an object of an $R$-linear :refterm[monoidal category]{#monoidal-category} with unit $\emptystrand$. A **:defterm[volume form of degree $k$]{#volume-form-of-degree}** on $Y$, for $k \ge 2$, consists of
- an epimorphism $\pi \colon Y^{\otimes k} \twoheadrightarrow \Lambda^k Y$ and an isomorphism $\Lambda^k Y \cong \emptystrand$;
- a coform $\eta \colon \emptystrand \to Y^{\otimes k}$.

In degree two, $\eta$ and the composite $\epsilon \colon Y \otimes Y \twoheadrightarrow \Lambda^2 Y \cong \emptystrand$ are required to satisfy the two [snake identities](#def:snake-identity). For $k \ge 3$ no relation between $\eta$ and $\pi$ is asked. An object with a volume form of degree two is called a **:defterm[fundamental object]{#fundamental-object}**.

**Vacuum rings.** Let $\tau$ be a strong monoidal functor to $R$-modules, and write $\mathsf{T}(Y)$ for the tensor algebra of $\tau(Y)$. The **:defterm[vacuum rings]{#vacuum-ring-of-a-strand}** of $Y$ with its volume form are
- $\mathsf{T}(Y)/(\tau(c))$, for every pairing $e \colon Y \otimes Y \to \emptystrand$ and coform $c \colon \emptystrand \to Y \otimes Y$ that satisfy the snake identities;
- $\mathsf{T}(Y)/(\partial\eta)$, where $\partial\eta \subseteq \tau(Y)^{\otimes (k-1)}$ consists of the first derivatives of $\eta$, the contractions of the first factor of $\tau(\eta)$ with the functionals on $\tau(Y)$.

**Fundamental strands.** Let $(\mathbf{C}, A, \tau)$ be a [model of a quantum universe](#def:quantum-universe-model) over $R$, with $\tau_{\mathcal D} \colon \mathbf{C} \to \mathcal{D}_R$. Let $Y_{\mathrm f}$ be an object of $\mathbf{C}$ with image $Y = \tau_{\mathcal D}(Y_{\mathrm f})$. It is a **:defterm[fundamental strand]{#fundamental-strand}** of degree $k$ if $Y$ carries a volume form of degree $k$ with the following three properties.

- **N0** *(Noether's vacuum axiom)* The vacuum rings of $Y$ are Noetherian.
- **W2** *(Antisymmetry)* One turn of $Y$ in time is a unit, $T_Y = s \cdot \mathrm{id}_Y$ with $s \in R^{\times}$, and every crossing of two neighbouring strands of $Y^{\otimes k}$ acts on $\pi$ by one scalar $c \in R$ with $(-c)^{k-1} s = 1$. For $k \ge 3$, also $1 - c$ is not a zero divisor.
- **W3** *(Chirality)* One strand carried once around another is not the identity: $\tau(\beta_{Y_{\mathrm f},Y_{\mathrm f}})^2 \neq \mathrm{id}$.

In degree two, W2 reads $\pi \circ \beta_{Y,Y} = -s^{-1}\,\pi$. The volume form is counted with W2, the condition that says how crossings act on it.

**The vacuum algebra.** The coform of a fundamental object $V$ also gives an algebra before transcription. The **:defterm[vacuum algebra]{#vacuum-algebra}** $\mathrm{Vac}(V)$ is the graded algebra with
$$
  \mathrm{Vac}_k(V) = \operatorname{coker}\Big(\bigoplus_{i=0}^{k-2} V^{\otimes i} \otimes \eta \otimes V^{\otimes (k-2-i)} \colon \bigoplus_{i=0}^{k-2} V^{\otimes (k-2)} \longrightarrow V^{\otimes k}\Big)
$$
in degree $k$, and multiplication induced by $V^{\otimes j} \otimes V^{\otimes k} = V^{\otimes (j+k)}$, so that $\mathrm{Vac}(V)$ is the tensor algebra of $V$ modulo $\eta$ in any additive completion in which these cokernels exist. Its degree-zero piece is the unit $\emptystrand$, whose endomorphisms form the [vacuum ring](#cor:vacuum-ring) $\mathrm{End}(\emptystrand)$. A strong monoidal functor that preserves these cokernels sends it to $R\langle \tau(V)\rangle/(\tau(\eta))$, the first of the vacuum rings above.

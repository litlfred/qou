A **:defterm[quantum universe]{#quantum-universe}** is a tuple $(\mathbf{C}, A, \tau)$ consisting of:
1. an $R$-linear braided [monoidal category](#def:rigid-monoidal-category) $\mathbf{C}$ over a commutative ring $R$, whose unit endomorphisms recover the ground ring: $R \xrightarrow{\ \sim\ } \mathrm{End}_{\mathbf{C}}(\mathbf{1})$, $r \mapsto r \cdot \mathrm{id}_{\mathbf{1}}$,
2. a distinguished object $A \in \mathrm{Ob}(\mathbf{C})$ equipped with a Frobenius–Hopf algebra structure, spelled out in axiom 2,
3. an $R$-linear faithful monoidal fibre functor $\tau \colon \mathbf{C} \to R\text{-}\mathbf{Mod}$, the **transcription functor**, which transcribes each object of $\mathbf{C}$ into an $R$-module,

satisfying the following four axioms:
1. **(Temporal braiding)** The ordering $\prec_c$ induced by the braiding $c_{V,W} \colon V \otimes W \xrightarrow{\sim} W \otimes V$ on the basis of $A$ indexed by braid words is well-founded.
2. **(Frobenius--Hopf)** $A$ carries compatible associative multiplication $\mu$, co-multiplication $\Delta$, unit $\eta$, co-unit $\varepsilon$, and antipode $S$. The space $A$ acts on every $V \in \mathbf{C}$ via a categorical representation $\rho_V \colon A \otimes V \to V$.
3. **(Symmetric Frobenius)** The left and right categorical traces on $\mathrm{End}(A)$ coincide. These traces are defined by the self-duality of $A$, which the snake identities for the pairing $\int_A \circ\, \mu$ supply in axiom 2. (This equality specifies the untwisted $\nu = \mathrm{id}_A$ specialization, realized on $\mathcal{O}(G)$ at the symmetric point and on weight-centralizer endomorphism algebras; when the Haar state on a quantised coordinate ring carries a non-trivial modular Nakayama automorphism $\nu$, one has $\mathrm{tr}_L(f) = \mathrm{tr}_R(f \circ \nu)$ on $\mathrm{End}(A)$, while categorical traces on representations remain untwisted via the balancing twist.)
4. **(Wedderburn semisimplicity)** $A$ is semisimple, with a finite index set $\widehat{A}$ of blocks. Each block $\lambda \in \widehat{A}$ carries a central idempotent $p_\lambda$, and these

```tex
\[
\begin{aligned}
\text{do not mix:} && p_\lambda \circ p_\mu &= 0 && (\lambda \neq \mu), \\
\text{and span:}   && \textstyle\sum_{\lambda \in \widehat{A}} p_\lambda &= \mathrm{id}_A. &&
\end{aligned}
\]
```

   Each block further carries a Frobenius weight $\int_A p_\lambda$ invertible in $R$, and a quantum dimension $\dim_q(\lambda)$ invertible in $R$.

Rigidity of $\mathbf{C}$ is not required here. It is imposed one level up, on a :refterm[quantum observable universe]{#quantum-observable-universe} ([Quantum Observable Universes](#chap:qou)), where duals carry the antiparticles.

**On the transcription functor.** Item 3 is the bridge from the :refterm[aether]{#aether} to mathematics: $\tau$ transcribes each system of $\mathbf{C}$ into an $R$-module and each process into a linear map, faithfully and compatibly with composition of systems. The other items describe the aether; this one describes how it is written down. It does not transcribe the braiding, which reappears as structure on the coend $A$ of $\tau$; why the item is there and what the choice of $\tau$ costs is explained in the remark that follows.

**On the ground ring.** $R$ is a commutative ring, not a field, and "invertible in $R$" in axiom 4 is strictly stronger than "nonzero" once $R$ has non-units. The two clauses coincide only over a field.

**On the :refterm[aether parameter]{#aether-parameter}.** The axioms ask of $R$ only that it be a commutative ring. No deformation parameter appears among the data: the balancing twist supplied by the tensor product and the braiding determines one on the defining representation, it lands in $\mathrm{End}(\mathbf{1}) \cong R$, and [Quantum Observable Universes](#chap:qou) reads it off there. The invertibility in axiom 4 is quantified over *this* universe's own blocks, so it constrains the pair $(R, \mathbf{C})$ and not $R$ alone. A ring therefore limits which decompositions it can carry rather than being admissible or not. Which rings carry the non-degenerate decompositions the later chapters use is settled in [Quantum Observable Universes](#chap:qou), once the parameter is available, and the answer is a property of a construction of a quantum universe, not an extra axiom of the definition.

The identification $R \cong \mathrm{End}_{\mathbf{C}}(\mathbf{1})$ in item 1 is a genuine hypothesis and not a consequence of $R$-linearity. Linearity supplies only the ring map $r \mapsto r \cdot \mathrm{id}_{\mathbf{1}}$; its bijectivity is the statement that $\mathbf{1}$ is simple, and it is what licenses reading the block data $\int_A p_\lambda$ and $\dim_q(\lambda)$ as elements of $R$ rather than as endomorphisms of the unit. It is stated here because the rest of the paper uses it silently — for instance in reading the aether parameter as an element of $\mathrm{End}(\mathbf{1})$.

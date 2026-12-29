The [axioms of a quantum universe](#def:quantum-universe) do not [produce](#rem:axiom-independence) an invariant integral $\int \colon A \to \emptystrand$, so its existence is a hypothesis. It is part of [axiom W1](#def:quantum-observable-universe) of a quantum observable universe, which does not ask for $\int 1$ to be invertible. An integral with $\int 1 = 1$ is called a normalised or Haar integral.

After transcription the question becomes classical. Let $A$ be a Hopf algebra over a field $k$.

- If $A$ is finite-dimensional, a nonzero left invariant functional exists, and it is unique up to scalar \cite{larson-sweedler1969}. It need not be right invariant.
- A normalised two-sided integral, $\int_A 1 = 1$, exists exactly when $A$ is cosemisimple, that is, a direct sum of simple subcoalgebras \cite{sweedler1969}. For a coordinate algebra this is the Peter–Weyl decomposition $A \cong \bigoplus_j V_j^{*} \otimes V_j$. The Haar integral is then the projection onto the summand of the trivial comodule.
- For the deformed coordinate Hopf algebras constructed in the next chapter, away from roots of unity of the deformation parameter, $A$ is cosemisimple and the Haar functional exists \cite{klimyk-schmudgen1997}.
- At a root of unity other than $\pm 1$, the deformed coordinate algebra ceases to be cosemisimple: its comodules include non-split extensions, so there is no normalised Haar integral, and the projection onto the trivial summand is undefined.

So a normalised integral is available away from roots of unity after transcription and fails at roots of unity other than $\pm 1$. Statements that need one carry this hypothesis. The rules for exchange and time need no such hypothesis: for the deformed algebras they hold over every commutative ring, [for every map $A \to \emptystrand$](#prop:oq-su2-universal-frame). The [closed-diagram coinvariance](#cor:closed-diagram-frame-coinvariant) does not use it.

The [definition of a quantum universe](#def:quantum-universe) takes the Haar integral $\int \colon A \to \mathbf{1}$ as part of the data. Nothing in the other axioms [produces one](#rem:axiom-independence). Before transcription there is no ground ring in which to ask whether a functional is normalised or invariant, so its existence is a hypothesis.

After transcription the question becomes classical. Let $A$ be a Hopf algebra over a field $k$.

- If $A$ is finite-dimensional, a nonzero integral exists, and it is unique up to scalar \cite{larson-sweedler1969}.
- A normalised two-sided integral, $\int_A 1 = 1$, exists exactly when $A$ is cosemisimple, that is, a direct sum of simple subcoalgebras \cite{sweedler1969}. For a coordinate algebra this is the Peter–Weyl decomposition $A \cong \bigoplus_j V_j^{*} \otimes V_j$. The Haar integral is then the projection onto the summand of the trivial comodule.
- For the deformed coordinate Hopf algebras constructed in the next chapter, away from roots of unity of the deformation parameter, $A$ is cosemisimple and the Haar functional exists \cite{klimyk-schmudgen1997}.
- At a root of unity, the deformed coordinate algebra ceases to be cosemisimple: its comodules include non-split extensions, so there is no normalised Haar integral, and the projection onto the trivial summand is undefined.

So the Haar integral, and the convolution action $\mathrm{act}_X$ built from it, are available away from roots of unity after transcription and fail at roots of unity. Statements that use $\int$ carry this hypothesis. The rules that tie the integral to time need no such hypothesis: for the deformed algebras they hold over every commutative ring, [for every map $A \to \mathbf{1}$](#prop:oq-su2-universal-frame). The [closed-diagram coinvariance](#cor:closed-diagram-frame-coinvariant) does not use it.

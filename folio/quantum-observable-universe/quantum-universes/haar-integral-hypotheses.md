The [definition of a quantum universe](#def:quantum-universe) takes the Haar integral $\int_A \colon A \to \mathbf{1}$ as part of the data. Nothing in the other axioms produces one. Before transcription there is no ground ring in which to ask whether a functional is normalised or invariant, so its existence is a hypothesis.

After transcription the question becomes classical. Let $A$ be a Hopf algebra over a field $k$.

- If $A$ is finite-dimensional, a nonzero integral exists, and it is unique up to scalar \cite{larson-sweedler1969}.
- A normalised two-sided integral, $\int_A 1 = 1$, exists exactly when $A$ is cosemisimple, that is, a direct sum of simple subcoalgebras \cite{sweedler1969}. For a coordinate algebra this is the Peter–Weyl decomposition $A \cong \bigoplus_j V_j^{*} \otimes V_j$. The Haar integral is then the projection onto the summand of the trivial comodule.
- For the quantum coordinate algebras $\mathcal{O}_q(G)$ with $q$ not a root of unity, $A$ is cosemisimple and the Haar functional exists \cite{klimyk-schmudgen1997}. This is the generic-$q$ case after transcription.
- At a root of unity, $\mathcal{O}_q(G)$ is not cosemisimple. Its comodules include non-split extensions, so there is no normalised Haar integral, and the projection onto the trivial summand is undefined.

So the Haar integral, and the convolution action $\triangleright_X$ built from it, are available at generic $q$ after transcription and fail at roots of unity. Statements that use $\int_A$ carry this hypothesis. The [closed-diagram coinvariance](#cor:closed-diagram-frame-coinvariant) does not use it.

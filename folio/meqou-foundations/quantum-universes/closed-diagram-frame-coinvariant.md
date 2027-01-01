Let $(\mathbf{C}, A)$ be a [quantum universe](#def:quantum-universe) with unit $\eta_A \colon \emptystrand \to A$, and suppose that

1. the frame coaction $\delta \colon \mathrm{Id}_{\mathbf{C}} \Rightarrow A \otimes \mathrm{Id}_{\mathbf{C}}$ is natural for **every** morphism of $\mathbf{C}$, including morphisms into $\emptystrand$, and
2. on the monoidal unit it is the unit coaction, $\delta_{\emptystrand} = (\eta_A \otimes \mathrm{id}_{\emptystrand}) \circ \lambda_{\emptystrand}^{-1}$.

Then for every closure $f \colon X \to \emptystrand$,
$$(\mathrm{id}_A \otimes f) \circ \delta_X \;=\; (\eta_A \otimes f) \circ \lambda_X^{-1} \colon X \longrightarrow A \otimes \emptystrand.$$
So the frame sees a closed diagram only through the unit of $A$: closed diagrams are frame-coinvariant. Both hypotheses hold for the canonical coaction of the coend $A = \int^{Y} Y^{*} \otimes Y$, written on the side its convention fixes. Its components are built from the universal dinatural family $\iota_X$ of the coend and the coevaluations, so they are natural in $X$ for all morphisms. Its component at $\emptystrand$ is $\iota_{\emptystrand}$, which is the unit of the coend \cite{lyubashenko1995, majid1995}.

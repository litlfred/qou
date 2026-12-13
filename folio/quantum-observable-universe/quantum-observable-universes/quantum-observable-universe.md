A model $(\mathbf{C}, A, \tau)$ of a :refterm[quantum universe]{#quantum-universe} over a commutative counting ring $R$, with transcribed $R$-linear category $\mathcal{D}_R$, transcribed Hopf--Haar object $A_R = \tau_{\mathcal{D}}(A)$, and transcribed image $V = \tau_{\mathcal{D}}(V_0)$ of a distinguished :refterm[fundamental object]{#fundamental-object} $V_0 \in \mathrm{Ob}(\mathbf{C})$, is a model of a **:defterm[quantum observable universe]{#quantum-observable-universe}** if the following conditions hold on the transcribed model (with no Hilbert-space, dagger, or unitarity axiom assumed):

1. *(Rigidity)* Every object $W \in \mathrm{Ob}(\mathcal{D}_R)$ has left and right duals $W^{\vee}$, with evaluation $\mathrm{ev}_W \colon W \otimes W^{\vee} \to \mathbf{1}_R$ and coevaluation $\mathrm{coev}_W \colon \mathbf{1}_R \to W^{\vee} \otimes W$ satisfying the [snake identities](#def:snake-identity).
2. *(Non-degenerate Haar integration)* The transcribed Haar pairing $\tau(\mathrm{ev}_A) \colon \tau(A) \otimes_R \tau(A) \to R$, $(a, b) \mapsto \int_{A_R} ab$, has trivial left radical ($\ker \tau(\mathrm{ev}_A)^{\flat} = 0$), inducing self-dual Frobenius isomorphisms $A_{\le J} \xrightarrow{\sim} A_{\le J}^{\vee}$ on every finite-rank truncation.
3. *(Observability)* The reduced adjoint subobject $\mathrm{Ad}(A_R) \hookrightarrow \ker \varepsilon_{A_R}$ admits no non-zero invariant states: $\mathrm{Hom}_{\mathcal{D}_R}(\mathbf{1}_R, \mathrm{Ad}(A_R)) = 0$.
4. *(Measurability)* The categorical Chern classes of the transcribed adjoint object vanish: $c_1(\mathrm{Ad}(A_R)) = 0$ and $c_2(\mathrm{Ad}(A_R)) = 0$.
5. *(Categorical volume constraint and two-strand chirality)* The exterior square of $V = \tau_{\mathcal{D}}(V_0)$ is an epimorphic quotient $\pi \colon V \otimes V \twoheadrightarrow \Lambda^2 V$ admitting an **isomorphism** $\epsilon \colon \Lambda^2 V \xrightarrow{\ \sim\ } \mathbf{1}_R$ (whence $\tau(\Lambda^2 V_0) \cong \tau(\mathbf{1}) \cong R$ by strong monoidality) preserved by all monoidal gauge automorphisms, together with local two-strand chirality $\tau(\beta_{V_0,V_0}) \neq \tau(\beta_{V_0,V_0}^{-1})$ (so $\tau(\beta_{V_0,V_0})^2 \neq \mathrm{id}$; \cite{reshetikhin-turaev1990}):

```tex
\begin{equation}\label{eq:categorical-volume-constraint}
\begin{tikzcd}[row sep=2.5em, column sep=3em]
  \Lambda^2 V \ar[r, "\Lambda^2 g_V"]
              \ar[d, "\epsilon"', two heads]
  & \Lambda^2 V \ar[d, "\epsilon", two heads]
  \\
  \mathbf{1}_R \ar[r, "g_{\mathbf{1}_R} = \mathrm{id}"']
  & \mathbf{1}_R
\end{tikzcd}
\end{equation}
```

The quotient in (5) is the **antisymmetric** one. The balancing twist acts on $V$ by a unit scalar in $R$, $\theta_V = s \cdot \mathrm{id}_V$, and the braiding acts on the quotient by $-s^{-1}$:
$$
\pi \circ \beta_{V,V} = -s^{-1}\, \pi .
$$
This is the scalar the balancing axiom allows: since $\Lambda^2 V \cong \mathbf{1}_R$ and $\theta_{\mathbf{1}_R} = \mathrm{id}$, balancing forces $s^2 c^2 = 1$ for any braiding scalar $c$ on the quotient, and the antisymmetric choice is $c = -s^{-1}$. The antisymmetry pin excludes the trivial choice $V = \mathbf{1}_R$, $\Lambda^2 V = \mathbf{1}_R \otimes \mathbf{1}_R$: there $c = s = 1$, so $\pi = -\pi$, which makes $\pi$ zero whenever $2$ is invertible in $R$.

Causal chirality descent is not an axiom here: it is condition (3) on [models of a quantum universe](#def:quantum-universe), on the causal vacuum presheaf of axiom (4) there, and a model of a quantum observable universe inherits it. It is needed because components that are disconnected at one stage and joined at a later one cannot be merged by the forward inclusions alone: a ring map from $A_1 \times A_2$ to a domain kills a factor ([component gluing](#prop:component-chirality-gluing)).

**Canonical two-layer scalar readout.** A model $(\mathbf{C}, A, \tau)$ of a quantum observable universe carries two canonical $R$-valued scalar readouts determined by the layer in which an operator lives: on closed pre-transcription diagrams $e \in \mathrm{End}_{\mathbf{C}}(\mathbf{1})$, unit coherence and unit simplicity evaluate $e$ directly in $R$ via $\mathrm{End}_{\mathbf{C}}(\mathbf{1}) \to \mathrm{End}_{\mathcal{D}_R}(\mathbf{1}_R) \xrightarrow{\sim} R$; on post-transcription module endomorphisms $T \in \mathrm{End}_R(\tau(W))$ of finite-rank free fibres $\tau(W) \cong R^n$, the standard module trace $\mathrm{tr}_R(T) \in R$ supplies the unique normalized tracial linear functional.

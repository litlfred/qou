A model $(\mathbf{C}, A, \tau)$ of a :refterm[quantum universe]{#quantum-universe} over a commutative counting ring $R$, with transcribed $R$-linear category $\mathcal{D}_R$, transcribed Hopf--Haar object $A_R = \tau_{\mathcal{D}}(A)$, and transcribed image $V = \tau_{\mathcal{D}}(V_{\mathrm f})$ of a distinguished :refterm[fundamental object]{#fundamental-object} $V_{\mathrm f} \in \mathrm{Ob}(\mathbf{C})$, is a model of a **:defterm[quantum observable universe]{#quantum-observable-universe}** if the following conditions hold on the transcribed model (with no Hilbert-space, dagger, or unitarity axiom assumed).

**Observability axioms (Wigner)**

- **W0** *(Rigidity)* Every object of $\mathcal{D}_R$ whose fibre is a finitely generated projective $R$-module has left and right duals.
- **W1** *(Haar integration)* If $\int_{A_R} ab = 0$ for every $b$, then $a = 0$.
- **W2** *(Invariant states)* The reduced adjoint subobject $\mathrm{Ad}(A_R) \hookrightarrow \ker \varepsilon_{A_R}$ has no non-zero invariant state: $\mathrm{Hom}_{\mathcal{D}_R}(\mathbf{1}_R, \mathrm{Ad}(A_R)) = 0$.
- **W3** *(Noetherian vacuum)* The transcribed :refterm[vacuum algebra]{#vacuum-algebra} $R\langle V\rangle/(\tau(\eta))$ is Noetherian, where $\tau(\eta) \in V \otimes V$ is the transcribed coform.
- **W4** *(Measurability)* The categorical Chern classes of the adjoint object vanish: $c_1(\mathrm{Ad}(A_R)) = 0$ and $c_2(\mathrm{Ad}(A_R)) = 0$.
- **W5** *(Volume and chirality)* The balancing twist acts on $V$ by a unit $s \in R$, and there is an epimorphism $\pi \colon V \otimes V \twoheadrightarrow \Lambda^2 V$ with
$$
\pi \circ \beta_{V,V} = -s^{-1}\, \pi \qquad \text{and} \qquad \Lambda^2 V \cong \mathbf{1}_R .
$$
One strand carried once around another is not the identity: $\tau(\beta_{V_{\mathrm f},V_{\mathrm f}})^2 \neq \mathrm{id}$.

**Duals (W0).** The duals $W^{\vee}$ come with an evaluation $W \otimes W^{\vee} \to \mathbf{1}_R$ and a coevaluation $\mathbf{1}_R \to W^{\vee} \otimes W$ satisfying the [snake identities](#def:snake-identity). No other object can have a dual ([objects with duals](#prop:objects-with-duals)), so the Hopf--Haar object $A_R$ may have infinite rank.

**The Haar pairing (W1).** The axiom says that the transcribed pairing $\tau(\mathrm{ev}_A) \colon \tau(A) \otimes_R \tau(A) \to R$, $(a, b) \mapsto \int_{A_R} ab$, has trivial left radical, $\ker \tau(\mathrm{ev}_A)^{\flat} = 0$. On the finite-rank truncations the snake identities of a [quantum universe](#def:quantum-universe) already give the self-dual Frobenius isomorphisms $A_{\le J} \xrightarrow{\sim} A_{\le J}^{\vee}$.

**Rank two (W3 and W5).** With $R \ne 0$ Noetherian and $\tau(\eta)$ non-degenerate, the vacuum algebra is Noetherian exactly when $\mathrm{rank}_R V \le 2$ ([rank two from a Noetherian vacuum algebra](#prop:transcription-fibre-rank-two)); over a field, in rank at least two, these are the Artin–Schelter regular algebras of global dimension two \cite{zhang1998} \cite{walton-wang2016}. So W3 bounds the fibre rank by two; with two-strand chirality (W5), which excludes rank one, it fixes the fibre rank two and the simple-object ranks $\mathrm{rank}_R\,\tau(V_k) = k + 1$ \cite{bichon2003}.

**The volume form (W5).** Write $\epsilon \colon \Lambda^2 V \xrightarrow{\ \sim\ } \mathbf{1}_R$ for the isomorphism; by strong monoidality $\tau(\Lambda^2 V_{\mathrm f}) \cong \tau(\mathbf{1}) \cong R$. Every monoidal gauge automorphism $g$ preserves it, because $\epsilon$ is a morphism of $\mathcal{D}_R$, so $g$ is natural along it, and $g_{\mathbf{1}_R} = \mathrm{id}$:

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

The scalar $-s^{-1}$ in W5 is one the balancing axiom allows: since $\Lambda^2 V \cong \mathbf{1}_R$ and $\theta_{\mathbf{1}_R} = \mathrm{id}$, balancing forces $s^2 c^2 = 1$ for any braiding scalar $c$ on the quotient, and the antisymmetric choice is $c = -s^{-1}$. The antisymmetry pin excludes the trivial choice $V = \mathbf{1}_R$, $\Lambda^2 V = \mathbf{1}_R \otimes \mathbf{1}_R$: there $c = s = 1$, so $\pi = -\pi$, which makes $\pi$ zero whenever $2$ is invertible in $R$.

**Chirality (W5).** The braiding is invertible, so the condition says the same as $\tau(\beta_{V_{\mathrm f},V_{\mathrm f}}) \neq \tau(\beta_{V_{\mathrm f},V_{\mathrm f}}^{-1})$: a crossing differs from its mirror image \cite{reshetikhin-turaev1990}.

Causal chirality descent is not an axiom here: it is condition (3) on [models of a quantum universe](#def:quantum-universe), on the causal vacuum presheaf of axiom (4) there, and a model of a quantum observable universe inherits it. It is needed because components that are disconnected at one stage and joined at a later one cannot be merged by the forward inclusions alone: a ring map from $A_1 \times A_2$ to a domain kills a factor ([component gluing](#prop:component-chirality-gluing)).

**Canonical two-layer scalar readout.** A model $(\mathbf{C}, A, \tau)$ of a quantum observable universe carries two canonical $R$-valued scalar readouts determined by the layer in which an operator lives: on closed pre-transcription diagrams $e \in \mathrm{End}_{\mathbf{C}}(\mathbf{1})$, unit coherence and unit simplicity evaluate $e$ directly in $R$ via $\mathrm{End}_{\mathbf{C}}(\mathbf{1}) \to \mathrm{End}_{\mathcal{D}_R}(\mathbf{1}_R) \xrightarrow{\sim} R$; on post-transcription module endomorphisms $T \in \mathrm{End}_R(\tau(W))$ of finite-rank free fibres $\tau(W) \cong R^n$, the standard module trace $\mathrm{tr}_R(T) \in R$ supplies the unique normalized tracial linear functional.

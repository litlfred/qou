These notes explain the axioms of a :refterm[quantum observable universe]{#quantum-observable-universe}, in the notation of the [definition](#def:quantum-observable-universe). No Hilbert space, dagger or unitarity is assumed.

**Remembering N0.** *Finitely many relations, so a small symmetry.* Every family of relations in the vacuum follows from finitely many of them. For the fundamental strand this leaves room for at most two internal states. With chirality there are exactly two, and the symmetry that preserves the volume form is then a quantum form of $\mathrm{SL}(2)$ and nothing larger. The name also recalls Noether's theorem on symmetry: every continuous symmetry of the action of a conservative system has a conservation law. That theorem says what a symmetry gives. N0 is her finiteness condition on ideals, and it says how large the symmetry can be. Neither implies the other.

**Rank two (N0 and W3).** The transcribed vacuum algebra is $R\langle V\rangle/(\tau(\eta))$, with $\tau(\eta) \in V \otimes V$ the transcribed coform. With $R \ne 0$ Noetherian and $\tau(\eta)$ non-degenerate, it is Noetherian exactly when $\mathrm{rank}_R V \le 2$ ([rank two from a Noetherian vacuum algebra](#prop:transcription-fibre-rank-two)); over a field, in rank at least two, these are the Artin–Schelter regular algebras of global dimension two \cite{zhang1998} \cite{walton-wang2016}. So N0 bounds the fibre rank by two; with two-strand chirality (W3), which excludes rank one, it fixes the fibre rank two and the simple-object ranks $\mathrm{rank}_R\,\tau(V_k) = k + 1$ \cite{bichon2003}.

**No hidden symmetry (N1).** The reduced adjoint object carries the generators of the symmetry. An invariant state in it would be a generator that every other one leaves unchanged. By the pattern of Noether's theorem it would be a conserved charge separate from the rest. N1 says that there is none. This reading is a guide, and nothing below uses it. N0 bounds the symmetry from above, and N1 leaves no part of it hidden.

**Duals (W0).** The duals $W^{\vee}$ come with an evaluation $W \otimes W^{\vee} \to \mathbf{1}_R$ and a coevaluation $\mathbf{1}_R \to W^{\vee} \otimes W$ satisfying the [snake identities](#def:snake-identity). No other object can have a dual ([objects with duals](#prop:objects-with-duals)), so the Hopf--Haar object $A_R$ may have infinite rank.

**The Haar pairing (W1).** The axiom says that the transcribed pairing $\tau(\mathrm{ev}_A) \colon \tau(A) \otimes_R \tau(A) \to R$, $(a, b) \mapsto \int_{A_R} ab$, has trivial left radical, $\ker \tau(\mathrm{ev}_A)^{\flat} = 0$. On the finite-rank truncations the snake identities of a [quantum universe](#def:quantum-universe) already give the self-dual Frobenius isomorphisms $A_{\le J} \xrightarrow{\sim} A_{\le J}^{\vee}$.

**The volume form (W2).** Write $\epsilon \colon \Lambda^2 V \xrightarrow{\ \sim\ } \mathbf{1}_R$ for the isomorphism; by strong monoidality $\tau(\Lambda^2 V_{\mathrm f}) \cong \tau(\mathbf{1}) \cong R$. Every monoidal gauge automorphism $g$ preserves it, because $\epsilon$ is a morphism of $\mathcal{D}_R$, so $g$ is natural along it, and $g_{\mathbf{1}_R} = \mathrm{id}$:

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

The scalar $-s^{-1}$ in W2 is one the balancing axiom allows: since $\Lambda^2 V \cong \mathbf{1}_R$ and $\theta_{\mathbf{1}_R} = \mathrm{id}$, balancing forces $s^2 c^2 = 1$ for any braiding scalar $c$ on the quotient, and the antisymmetric choice is $c = -s^{-1}$. The antisymmetry pin excludes the trivial choice $V = \mathbf{1}_R$, $\Lambda^2 V = \mathbf{1}_R \otimes \mathbf{1}_R$: there $c = s = 1$, so $\pi = -\pi$, which makes $\pi$ zero whenever $2$ is invertible in $R$.

W2 is a statement about any two fundamental strands. A volume form in degree two gives $\mathrm{SL}(2)$.

**Chirality (W3).** The braiding is invertible, so the condition says the same as $\tau(\beta_{V_{\mathrm f},V_{\mathrm f}}) \neq \tau(\beta_{V_{\mathrm f},V_{\mathrm f}}^{-1})$: a crossing differs from its mirror image \cite{reshetikhin-turaev1990}.

Causal chirality descent is not an axiom here: it is condition (3) on [models of a quantum universe](#def:quantum-universe), on the causal vacuum presheaf of axiom (4) there, and a model of a quantum observable universe inherits it. It is needed because components that are disconnected at one stage and joined at a later one cannot be merged by the forward inclusions alone: a ring map from $A_1 \times A_2$ to a domain kills a factor ([component gluing](#prop:component-chirality-gluing)).

**Canonical two-layer scalar readout.** A model $(\mathbf{C}, A, \tau)$ of a quantum observable universe carries two canonical $R$-valued scalar readouts determined by the layer in which an operator lives: on closed pre-transcription diagrams $e \in \mathrm{End}_{\mathbf{C}}(\mathbf{1})$, unit coherence and unit simplicity evaluate $e$ directly in $R$ via $\mathrm{End}_{\mathbf{C}}(\mathbf{1}) \to \mathrm{End}_{\mathcal{D}_R}(\mathbf{1}_R) \xrightarrow{\sim} R$; on post-transcription module endomorphisms $T \in \mathrm{End}_R(\tau(W))$ of finite-rank free fibres $\tau(W) \cong R^n$, the standard module trace $\mathrm{tr}_R(T) \in R$ supplies the unique normalized tracial linear functional.

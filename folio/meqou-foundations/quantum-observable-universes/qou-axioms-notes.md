These notes explain the axioms of a :refterm[quantum observable universe]{#quantum-observable-universe}, in the notation of the [definition](#def:quantum-observable-universe). No Hilbert space, dagger or unitarity is assumed.

**One strand and the whole aether.** N0 to N2, W2 and W3 speak of one strand at a time, and they are the conditions on a :refterm[fundamental strand]{#fundamental-strand}. W0 and W1 speak of the aether and of the whole category. The universe has at least one fundamental strand, of degree two. Any further fundamental strand obeys the same five conditions. Its degree is a separate datum, and [its rank is at most its degree](#prop:fundamental-strand-degree).

**Remembering N0 and N2.** *Few states, one form.* The vacuum states of many copies of a strand grow slowly, and all of its laws are partial derivatives of one form. For the strand $V$ of degree two this leaves exactly two internal states, and the symmetry that preserves the volume form is then a quantum form of $\mathrm{SL}(2)$ and nothing larger. The names recall Noether's theorem on symmetry \cite{noether1918}: every continuous symmetry of the action of a conservative system has a conservation law, and identities among the equations of motion come from symmetries that vary from place to place. N0 is the continuum in which such symmetries live. N2 says that the volume form plays the part of the action, and that its partial derivatives give every law and every identity. Her finiteness condition on ideals \cite{noether1921} is a different statement, and none of the axioms asks for it. This reading is a guide, and nothing below uses it.

**Rank two (N0 and N2).** The transcribed vacuum algebra is $R\langle V\rangle/(\tau(\eta))$, with $\tau(\eta) \in V \otimes V$ the transcribed coform. For a non-degenerate $\tau(\eta)$ in rank $n \ge 2$ its degree-$t$ ranks grow polynomially exactly when $n = 2$ ([rank two](#prop:transcription-fibre-rank-two)); over a field the $n = 2$ cases are the Artin–Schelter regular algebras of global dimension two \cite{zhang1998}, whereas for $n \ge 3$ they are non-Noetherian global-dimension-two regular algebras of exponential growth \cite{zhang1998,walton-wang2016}. So N0 bounds the fibre rank by two. Rank one is [excluded by N2](#prop:fundamental-strand-degree), and also by two-strand chirality (W3). This fixes the fibre rank two and the simple-object ranks $\mathrm{rank}_R\,\tau(V_k) = k + 1$ \cite{bichon2003}. Over a Noetherian ring $R$ the vacuum algebra of $V$ is then Noetherian.

**No hidden symmetry (N1).** The states of $Y \otimes Y^*$ that do not annihilate into the vacuum carry the symmetry that the strand sees. An invariant state among them would be a charge inside $Y$ that nothing else changes. By the pattern of Noether's theorem it would be a conserved charge separate from the rest. N1 says that there is a symmetry to be seen, $\mathrm{Ad}(Y) \neq 0$, and that no such charge is in it. This reading is a guide, and nothing below uses it. The condition is asked of each fundamental strand and not of the whole aether. A universe may contain a line, an object $L$ with $L \otimes L^* \cong \varnothing$, whose charge every other object leaves unchanged. A line is not a fundamental strand, and N1 does not exclude it.

**What N1 rules out: the weight model.** Give each of the two states $x$ and $y$ of $V$ a whole number, its weight: $+1$ for $x$ and $-1$ for $y$. Allow only maps that keep the weight, and let two states pick up a power of $q$ when they cross. With a finite group for the aether this [satisfies every axiom except N1](#prop:weight-model). There $V$ looks like one strand with two states, but it is two lines side by side. The map that is $+1$ on $x$ and $-1$ on $y$ keeps the weights, and its closed loop has the value $1 - 1 = 0$. So it is a hidden charge. In [quantum $\mathrm{SU}(2)$](#thm:comodule-universe) the symmetry mixes the two states, the only endomorphisms of $V$ are scalars, and N1 holds.

**Duals (W0).** The duals $W^{\vee}$ come with an evaluation $W \otimes W^{\vee} \to \emptystrand_R$ and a coevaluation $\emptystrand_R \to W^{\vee} \otimes W$ satisfying the [snake identities](#def:snake-identity). No other object can have a dual ([objects with duals](#prop:objects-with-duals)), so the Hopf--Haar object $A_R$ may have infinite rank.

**The time of an antiparticle (W0).** The rule $T_{X^{\vee}} = (T_X)^{\vee}$ says that one turn can be moved across the evaluation $\mathrm{ev} \colon X \otimes X^{\vee} \to \emptystrand$. It does not matter whether the particle or the antiparticle makes it:
$$
  \mathrm{ev} \circ (T_X \otimes \mathrm{id}_{X^{\vee}}) \;=\; \mathrm{ev} \circ (\mathrm{id}_X \otimes T_{X^{\vee}}) .
$$
The axiom asks for this in $\mathbf{C}$, where the strands and the aether live. Every pairing $e \colon X \otimes Z \to \emptystrand$ with an object $X$ that has a dual is $\mathrm{ev} \circ (\mathrm{id}_X \otimes g)$ for one map $g \colon Z \to X^{\vee}$, and $T$ is natural. So a turn can be moved across every such pairing, and in the same way when $X$ stands on the right. In particular $\int (Ta)\, b = \int a\, (Tb)$ when $a$ and $b$ lie on strands of the aether that have antiparticles, and there [a loop has one value](#prop:left-trace-equals-right-trace). In the literature a balanced category with duals and this rule is called a *ribbon* category \cite{reshetikhin-turaev1990}. The rule does not follow from the [axioms of a quantum universe](#rem:axiom-independence).

**The integral and its pairing (W1).** An integral is part of the axiom, since the [axioms of a quantum universe](#rem:haar-integral-hypotheses) do not provide one. Transcription is strong monoidal, so it carries $\int$ and $\mu$ to $A_R$. The axiom says that the transcribed pairing $\tau(\mathrm{ev}_A) \colon \tau(A) \otimes_R \tau(A) \to R$, $(a, b) \mapsto \int_{A_R} ab$, has trivial left radical, $\ker \tau(\mathrm{ev}_A)^{\flat} = 0$. On a finite truncation where $\int ab$ is perfect, the [snake identities](#def:snake-identity) give the self-dual Frobenius isomorphism $A_{\le J} \xrightarrow{\sim} A_{\le J}^{\vee}$.

**The volume form (W2).** Write $\epsilon \colon \Lambda^2 V \xrightarrow{\ \sim\ } \emptystrand_R$ for the isomorphism; by strong monoidality $\tau(\Lambda^2 V_{\mathrm f}) \cong \tau(\emptystrand) \cong R$. Every monoidal gauge automorphism $g$ preserves it, because $\epsilon$ is a morphism of $\mathcal{D}_R$, so $g$ is natural along it, and $g_{\emptystrand_R} = \mathrm{id}$:

```tex
\begin{equation}\label{eq:categorical-volume-constraint}
\begin{tikzcd}[row sep=2.5em, column sep=3em]
  \Lambda^2 V \ar[r, "\Lambda^2 g_V"]
              \ar[d, "\epsilon"', two heads]
  & \Lambda^2 V \ar[d, "\epsilon", two heads]
  \\
  \varnothing_R \ar[r, "g_{\varnothing_R} = \mathrm{id}"']
  & \varnothing_R
\end{tikzcd}
\end{equation}
```

The scalar $-s^{-1}$ in W2 is one the balancing axiom allows: since $\Lambda^2 V \cong \emptystrand_R$ and $T_{\emptystrand_R} = \mathrm{id}$, balancing forces $s^2 c^2 = 1$ for any braiding scalar $c$ on the quotient, and the antisymmetric choice is $c = -s^{-1}$. The antisymmetry pin excludes the trivial choice $V = \emptystrand_R$, $\Lambda^2 V = \emptystrand_R \otimes \emptystrand_R$: there $c = s = 1$, so $\pi = -\pi$, which makes $\pi$ zero whenever $2$ is invertible in $R$.

A volume form in degree two gives $\mathrm{SL}(2)$. In degree $k$ a crossing of two neighbours acts by $c$ with $(-c)^{k-1}s = 1$. Balancing alone gives $(c^{k-1}s)^k = 1$, and the axiom fixes the root of unity that this leaves open.

**Chirality (W3).** The braiding is invertible, so the condition says the same as $\tau(\beta_{V_{\mathrm f},V_{\mathrm f}}) \neq \tau(\beta_{V_{\mathrm f},V_{\mathrm f}}^{-1})$: a crossing differs from its mirror image \cite{reshetikhin-turaev1990}.

Causal chirality descent is not an axiom here: it is condition (3) on [models of a quantum universe](#def:quantum-universe-model), and a model of a quantum observable universe inherits it. It is needed because components that are disconnected at one stage and joined at a later one cannot be merged by the forward inclusions alone: a ring map from $A_1 \times A_2$ to a domain kills a factor ([component gluing](#prop:component-chirality-gluing)).

**Canonical two-layer scalar readout.** A model $(\mathbf{C}, A, \tau)$ of a quantum observable universe carries two canonical $R$-valued scalar readouts determined by the layer in which an operator lives: on closed pre-transcription diagrams $e \in \mathrm{End}_{\mathbf{C}}(\emptystrand)$, unit coherence and unit simplicity evaluate $e$ directly in $R$ via $\mathrm{End}_{\mathbf{C}}(\emptystrand) \to \mathrm{End}_{\mathcal{D}_R}(\emptystrand_R) \xrightarrow{\sim} R$; on post-transcription module endomorphisms $T \in \mathrm{End}_R(\tau(W))$ of finite-rank free fibres $\tau(W) \cong R^n$, the standard module trace $\mathrm{tr}_R(T) \in R$ supplies the unique normalized tracial linear functional.

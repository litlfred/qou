Let $(\mathbf{C}, A, \tau)$ be a model of a [quantum universe](#def:quantum-universe) over a commutative counting ring $R$, with composite strong monoidal transcription functor $\tau \colon \mathbf{C} \to R\text{-}\mathbf{Mod}$ and [Tannaka dual](#def:tannaka-dual) $G = \mathrm{Aut}^{\otimes}(\tau)$. Then the following four structural and naturality properties hold without field or invertibility assumptions on $R$:

1. **(Observable quotient and symmetric-braided no-go)** The functor $\tau$ factors canonically as $\mathbf{C} \xrightarrow{\pi_\tau} \mathbf{C}_\tau \xhookrightarrow{\bar{\tau}} R\text{-}\mathbf{Mod}$ into a full projection onto the observable quotient category $\mathbf{C}_\tau$ followed by a faithful functor $\bar{\tau}$ (\cite[§II.8]{maclane1971}). Moreover, if a faithful functor $F \colon \mathbf{C} \to \mathcal{E}$ into a symmetric monoidal category $\mathcal{E}$ (such as $(R\text{-}\mathbf{Mod}, \mathrm{flip})$) is braided, then $\beta_{Y,X} \circ \beta_{X,Y} = \mathrm{id}_{X \otimes Y}$ for all $X, Y \in \mathrm{Ob}(\mathbf{C})$; consequently, whenever $\beta_{V_{\mathrm f},V_{\mathrm f}}^2 \neq \mathrm{id}$, no faithful transcription into $(R\text{-}\mathbf{Mod}, \mathrm{flip})$ can be braided.
2. **(Tannakian end and coend comparison)** If $A$ has an [invariant integral](#def:quantum-universe), the convolution action $\mathrm{act}_X \colon A \otimes X \to X$ induces an $R$-linear comparison map
   $$
     \Phi_{\mathrm{end}} \colon \tau(A) \longrightarrow \mathrm{End}(\tau),
     \qquad
     \bigl(\Phi_{\mathrm{end}}(a)_X\bigr)(x) \;=\; \tau(\mathrm{act}_X)\bigl(\mu_{A,X}(a \otimes x)\bigr),
   $$
   into the $R$-algebra $\mathrm{End}(\tau)$ of natural endomorphisms of $\tau$, where $\mu_{A,X} \colon \tau(A) \otimes_R \tau(X) \xrightarrow{\sim} \tau(A \otimes X)$ is the monoidal coherence isomorphism of $\tau$. For every $A$, with or without an integral, contracting the transcribed frame coaction $\tau(\delta_X) \colon \tau(X) \to \tau(A) \otimes_R \tau(X)$ against linear functionals $\varphi \in \tau(X)^{\vee} = \mathrm{Hom}_R(\tau(X), R)$ via $c_X(\varphi \otimes x) = (\mathrm{id}_{\tau(A)} \otimes \varphi)\bigl(\tau(\delta_X)(x)\bigr)$ makes the coend wedge square commute for every morphism $f \colon X \to Y$ in $\mathbf{C}$:

```tex
\begin{equation}\label{eq:tannakian-coend-wedge}
\begin{tikzcd}[row sep=2.5em, column sep=4.5em]
  \tau(Y)^{\vee} \otimes_R \tau(X)
    \ar[r, "\mathrm{id} \otimes \tau(f)"]
    \ar[d, "\tau(f)^{\vee} \otimes \mathrm{id}"']
  & \tau(Y)^{\vee} \otimes_R \tau(Y)
    \ar[d, "c_Y"]
  \\
  \tau(X)^{\vee} \otimes_R \tau(X)
    \ar[r, "c_X"']
  & \tau(A)
\end{tikzcd}
\end{equation}
```

   Consequently, the family $(c_X)_{X \in \mathrm{Ob}(\mathbf{C})}$ descends across the Tannakian representation-coefficient coend $\int^{X \in \mathbf{C}} \tau(X)^{\vee} \otimes_R \tau(X) \to \tau(A)$ (\cite{ulbrich1990}, \cite{deligne1990}).
3. **(Gauge invariance of vacuum scalars and $\mathrm{SL}_2(R)$ volume preservation)** Every monoidal natural automorphism $g \in \mathrm{Aut}^{\otimes}(\tau)$ acts as the identity on the transcribed unit ($g_{\emptystrand} = \mathrm{id}_{\tau(\emptystrand)}$) and fixes every closed scalar endomorphism in $\mathrm{End}_R(\tau(\emptystrand))$ under conjugation. Moreover, on the free rank-$2$ module $R^2$ equipped with the alternating volume generator $\omega_2(u, v) = u_0 v_1 - u_1 v_0$ of $\Lambda^2_R(R^2) \cong R$, an $R$-linear endomorphism $M \in \mathrm{End}_R(R^2)$ satisfies $\omega_2(Mu, Mv) = \omega_2(u, v)$ for all $u, v \in R^2$ if and only if $\Lambda^2 M = \mathrm{id}$ (unimodular), cutting $\mathrm{GL}_2(R)$ down to $\mathrm{SL}_2(R)$ over every commutative ring $R$.
4. **(Specialization and counting-ring base-change naturality)** Along every ring homomorphism $\varphi \colon R \to S$ between commutative counting rings, model specializations $(R, \tau) \to (S, \tau')$ compose associatively, and vacuum scalar readouts $\mathrm{End}_{\mathcal{D}_R}(\emptystrand_R) \xrightarrow{\sim} R \xrightarrow{\varphi} S$, volume-preserving automorphisms $M \mapsto \varphi(M)$ in $\mathrm{SL}_2(S)$, and polynomial rational observables pushed forward along $\varphi$ commute functorially with ring composition.

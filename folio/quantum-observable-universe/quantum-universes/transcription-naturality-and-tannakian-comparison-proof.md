For statement (1), defining $\mathbf{C}_\tau$ with $\mathrm{Ob}(\mathbf{C}_\tau) = \mathrm{Ob}(\mathbf{C})$ and $\mathrm{Hom}_{\mathbf{C}_\tau}(X, Y) = \{\,\tau(f) \mid f \in \mathrm{Hom}_{\mathbf{C}}(X, Y)\,\} \subseteq \mathrm{Hom}_R(\tau(X), \tau(Y))$ makes $\pi_\tau(f) = \tau(f)$ full by surjectivity onto its image and $\bar{\tau}$ faithful by subtype inclusion, with $\bar{\tau} \circ \pi_\tau = \tau$. If $F \colon \mathbf{C} \to \mathcal{E}$ is braided into a symmetric monoidal category $\mathcal{E}$ via coherence isomorphisms $\mu_{X,Y} \colon F(X) \otimes F(Y) \xrightarrow{\sim} F(X \otimes Y)$, then $\mu_{Y,X} \circ \beta^{\mathcal{E}}_{F(X),F(Y)} = F(\beta_{X,Y}) \circ \mu_{X,Y}$ and $\beta^{\mathcal{E}}_{F(Y),F(X)} \circ \beta^{\mathcal{E}}_{F(X),F(Y)} = \mathrm{id}$, whence $F(\beta_{Y,X} \circ \beta_{X,Y}) \circ \mu_{X,Y} = \mu_{X,Y}$. Cancelling the isomorphism $\mu_{X,Y}$ and invoking faithfulness of $F$ gives $\beta_{Y,X} \circ \beta_{X,Y} = \mathrm{id}_{X \otimes Y}$.

For statement (2), let $\int_A$ be an invariant integral for the first map, and put $\mathrm{ev}_A = \int_A \circ \mu \colon A \otimes A \to \emptystrand$. Naturality of the frame coaction $\delta \colon \mathrm{Id}_{\mathbf{C}} \Rightarrow A \otimes \mathrm{Id}_{\mathbf{C}}$ gives $(\mathrm{id}_A \otimes f) \circ \delta_X = \delta_Y \circ f$ for every morphism $f \colon X \to Y$ in $\mathbf{C}$. Tensoring on the left with $\mathrm{id}_A$, applying naturality of $\alpha_{A,A,-}^{-1}$, exchanging $(\mathrm{ev}_A \otimes \mathrm{id})$ past $f$, and applying naturality of the left unitor $\lambda$ yields $f \circ \mathrm{act}_X = \mathrm{act}_Y \circ (\mathrm{id}_A \otimes f)$. Applying $\tau$ and using naturality of the monoidal coherence map $\mu_{A,-} \colon \tau(A) \otimes_R \tau(-) \to \tau(A \otimes -)$ gives
$$
  \tau(f) \circ \tau(\mathrm{act}_X) \circ \mu_{A,X}
  \;=\;
  \tau(\mathrm{act}_Y) \circ \tau(\mathrm{id}_A \otimes f) \circ \mu_{A,X}
  \;=\;
  \tau(\mathrm{act}_Y) \circ \mu_{A,Y} \circ (\mathrm{id}_{\tau(A)} \otimes \tau(f)).
$$
Evaluating at $a \otimes x \in \tau(A) \otimes_R \tau(X)$ shows that $\Phi_{\mathrm{end}}(a)_X$ commutes with $\tau(f)$, while $R$-linearity in $a$ follows from $R$-bilinearity of the tensor product. For the dual matrix-coefficient family, intertwining $(\mathrm{id}_{\tau(A)} \otimes \tau(f)) \circ \tau(\delta_X) = \tau(\delta_Y) \circ \tau(f)$ implies, for every $\psi \in \tau(Y)^{\vee}$ and $x \in \tau(X)$,
$$
  c_Y\bigl(\psi \otimes \tau(f)(x)\bigr)
  \;=\;
  (\mathrm{id}_{\tau(A)} \otimes \psi)\bigl(\tau(\delta_Y)(\tau(f)(x))\bigr)
  \;=\;
  \bigl(\mathrm{id}_{\tau(A)} \otimes (\psi \circ \tau(f))\bigr)\bigl(\tau(\delta_X)(x)\bigr)
  \;=\;
  c_X\bigl(\tau(f)^{\vee}(\psi) \otimes x\bigr),
$$
establishing the dinatural wedge identity (\ref{eq:tannakian-coend-wedge}).

For statement (3), let $\varepsilon_\tau \colon R \xrightarrow{\sim} \tau(\emptystrand)$ and $\eta_\tau \colon \tau(\emptystrand) \xrightarrow{\sim} R$ be the mutually inverse unit coherence morphisms of the strong monoidal functor $\tau$. Monoidality of $g \in \mathrm{Aut}^{\otimes}(\tau)$ gives $g_{\emptystrand} \circ \varepsilon_\tau = \varepsilon_\tau$. Composing on the right with $\eta_\tau$ and using $\varepsilon_\tau \circ \eta_\tau = \mathrm{id}_{\tau(\emptystrand)}$ forces $g_{\emptystrand} = \mathrm{id}_{\tau(\emptystrand)}$ (and hence $g_{\emptystrand}^{-1} = \mathrm{id}_{\tau(\emptystrand)}$), so conjugation by $g_{\emptystrand}$ fixes every endomorphism of $\tau(\emptystrand)$. On $R^2$, direct expansion over any commutative ring $R$ gives the polynomial identity
$$
  \omega_2(Mu, Mv)
  \;=\;
  (M_{00} u_0 + M_{01} u_1)(M_{10} v_0 + M_{11} v_1) - (M_{10} u_0 + M_{11} u_1)(M_{00} v_0 + M_{01} v_1)
  \;=\;
  (M_{00} M_{11} - M_{01} M_{10})(u_0 v_1 - u_1 v_0)
  \;=\;
  \det(M)\,\omega_2(u, v).
$$
If $\det(M) = 1$, then $\omega_2(Mu, Mv) = \omega_2(u, v)$ for all $u, v \in R^2$. Conversely, evaluating $\omega_2(Mu, Mv) = \omega_2(u, v)$ on the standard basis pair $e_0 = (1, 0)$, $e_1 = (0, 1)$, where $\omega_2(e_0, e_1) = 1$, yields $\det(M) \cdot 1 = 1$.

For statement (4), semilinear intertwining maps compose along $\psi \circ \varphi$, ring homomorphisms preserve $0$, $1$, addition, and multiplication, $\det(\varphi(M)) = \varphi(\det(M)) = \varphi(1) = 1$ whenever $\det(M) = 1$, and polynomial expressions in the universal counting-ring generators commute entrywise with $\varphi$. $\square$

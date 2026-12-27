Following \cite{geer-patureau-mirand-turaev-2009}, build a modified trace (Remark \ref{rem:glossary-modified-trace}) from $J$ and evaluate a closed graph by cutting it at an edge whose colour the trace accepts.

*Cyclicity at $J$.* For $u \colon J \otimes Z \to J \otimes Z'$ and $v \colon J \otimes Z' \to J \otimes Z$, $\operatorname{ptr}_Z(v u) = \operatorname{ptr}_{Z'}(u v)$: crossing $u$ over $v$ and closing $Z$, $Z'$ makes the two sides the two partial traces of one endomorphism of $J \otimes J$.

*The modified trace.* $J$ *presents* $X$ with denominator $s \in R$ if $s\, 1_X = \sum_i q_i p_i$ with $p_i \colon X \to J \otimes Z_i$, $q_i \colon J \otimes Z_i \to X$. Put $\tau(f) = \sum_i \langle \operatorname{ptr}_{Z_i}(p_i f q_i) \rangle$ and $t_X(f) = d_0\, s^{-1} \tau(f) \in K$. Inserting a presentation of $Y$ between $u \colon X \to Y$ and $v \colon Y \to X$ and applying cyclicity termwise gives $s'\, \tau(vu) = s\, \tau'(uv)$, so $t$ is well defined and cyclic. Presented objects are closed under $- \otimes W$ and retracts, and $t_{X \otimes W}(f) = t_X(\operatorname{ptr}_W f)$.

*Value on $A(J)$.* Cutting the circle $J$ around $V \in A(J)$ presents $V$ through $J \otimes (V \otimes J^{*})$ with denominator $S'(J, V)$; closing $V \otimes J^{*}$ leaves $S'(V, J)\, 1_J$. So $t_V(f) = d_J(V)\, \langle f \rangle$.

*Existence.* Cutting a diagram of $L$ at a level meeting the edge coloured $V$ writes $L$ as $1 \to W \to 1$ with $W$ presented. Take $t_W$ of the composite in the other order. Moving the cut past one elementary piece is cyclicity or compatibility with $\operatorname{ptr}$, and each ribbon-category relation preserves the value, so this is an invariant $F'(L)$; cutting the open strand of $T$ gives $F'(L) = d_J(V)\, \langle F(T) \rangle$. *Uniqueness:* each such $L$ closes a graph with one open strand coloured in $A(J)$.

For the last paragraph, cut $L$ at an edge coloured $W$. Then $d_0$ times the ordinary trace of $F(T)$ is $\dim J \cdot t_W(F(T))$: compute it through a presentation of $W$, and close each strand $J$ last. So $d_0\, F(L) = \dim J \cdot F'(L)$.

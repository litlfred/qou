Let $\mathbf{C}$ be a monoidal category in which every object has a dual, let $X$ be an object, and let $\Pi(P, Q)$ be the [pair produced](#def:categorical-pair-production) by $P, Q \colon X \to X$. Then:

1. both processes can sit on the strand: $\Pi(P, Q) = \omega(P \circ Q)$;
2. or one can sit on each leg: $\Pi(P, Q) = (P \otimes Q^{*}) \circ \mathrm{cup}_X$;
3. the pair determines the product and nothing more: $\Pi(P, Q) = \Pi(P_1, Q_1)$ if and only if $P \circ Q = P_1 \circ Q_1$;
4. every morphism $\mathbf{1} \to X \otimes X^{*}$ is $\Pi(P, Q)$ for some $P$ and $Q$;
5. a process between two others may go to either side: $\Pi(P, Q \circ R) = \Pi(P \circ Q, R)$;
6. an edge crossed in opposite directions drops out: $\Pi(b \circ c^{-1}, c \circ a) = \Pi(b, a)$ for every isomorphism $c \colon X \to X$.

Item 1 is the rule by which [two pilot waves are joined](#meqou-foundations:prop:pilot-waves-joined). It is stated there for an additive ribbon category, and here only duals are needed.

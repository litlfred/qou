The Drinfeld isomorphism is natural but not monoidal, and the balancing axiom measures exactly how it fails. That gives item 1. The curls are then computed by pulling a loop off its strand.

*Item 1.* By the hexagon axioms, the braiding of $X \otimes Y$ with $Y^{*} \otimes X^{*}$ consists of four crossings. Two of them, of $X$ with $X^{*}$ and of $Y$ with $Y^{*}$, belong to $D_X$ and $D_Y$. The other two are of $X$ with $Y^{*}$ and of $Y$ with $X^{*}$. A crossing of $X$ with $Y^{*}$, pulled around the evaluation of $Y$, is the inverse crossing of $X$ with $Y$, and likewise for the other. Together they are the inverse of the monodromy $c_{Y,X} \circ c_{X,Y}$. So, with $X^{**} \otimes Y^{**}$ identified with $(X \otimes Y)^{**}$,
$$
  D_{X \otimes Y} \;=\; (D_X \otimes D_Y) \circ (c_{Y,X} \circ c_{X,Y})^{-1}.
$$
Put $a = D \circ \theta$. Since $D$ is a natural isomorphism, $a$ is one if and only if $\theta$ is. By the formula, $a$ is monoidal if and only if $\theta_X \otimes \theta_Y = (c_{Y,X} \circ c_{X,Y})^{-1} \circ \theta_{X \otimes Y}$, which is the balancing axiom. The condition $\theta_{\mathbf{1}} = \mathrm{id}$ is then automatic. The monodromy of $\mathbf{1}$ with itself is trivial, so the axiom at $X = Y = \mathbf{1}$ gives $\theta_{\mathbf{1}} = \theta_{\mathbf{1}} \circ \theta_{\mathbf{1}}$, and $\theta_{\mathbf{1}}$ is invertible.

*Item 2.* The definition of $D$ says that the map closing the strand $V$ is $\mathrm{ev}_{V^{*}} \circ (a_V \otimes \mathrm{id}) = \mathrm{ev}_V \circ c_{V, V^{*}} \circ (\theta_V \otimes \mathrm{id})$. The crossing of the curl is natural, so $\theta_V$ slides through it and off the loop, onto the open strand. What remains is the curl closed with $\mathrm{ev}_V \circ c_{V,V^{*}}$. By the hexagon axiom its two crossings are the single braiding of $V$ with $V \otimes V^{*}$. The coevaluation $\mathbf{1} \to V \otimes V^{*}$ slides through that braiding, and the [snake identity](#def:snake-identity) straightens the strand. So the remaining curl is the identity, and $\kappa^{+}_V = \theta_V$. The formula for the stabilised braid is the Markov II identity.

*Item 3.* Dualising is faithful and full on automorphisms, because $D$ identifies the double dual of a morphism with the morphism. So there is a unique automorphism $\psi$ of $V$ with $\psi^{*} = \theta_{V^{*}}$. Naturality of $\theta$ at $\mathrm{ev}_V \colon V^{*} \otimes V \to \mathbf{1}$, with $\theta_{\mathbf{1}} = \mathrm{id}$ and the balancing axiom, gives
$$
  \mathrm{ev}_V \circ (\theta_{V^{*}} \otimes \theta_V) \circ c_{V, V^{*}} \circ c_{V^{*}, V} \;=\; \mathrm{ev}_V .
$$
Under the evaluation $\theta_{V^{*}} = \psi^{*}$ moves to the other strand as $\psi$. So
$$
  \mathrm{ev}_V \circ c_{V, V^{*}} \circ (\psi\,\theta_V \otimes \mathrm{id}) \;=\; \mathrm{ev}_V \circ c_{V^{*}, V}^{-1} .
$$
The mirror image of the argument in item 2 shows that the negative curl closed with $\mathrm{ev}_V \circ c_{V^{*},V}^{-1}$ is the identity. The negative curl closed with $\mathrm{ev}_V \circ c_{V,V^{*}} \circ (\theta_V \otimes \mathrm{id})$ is $\kappa^{-}_V$. By naturality $\psi$ and $\theta_V$ commute, so sliding $\psi$ onto the open strand compares the two and gives $\kappa^{-}_V \circ \psi = \mathrm{id}$. Hence $\kappa^{-}_V = \psi^{-1}$, whose dual is $\theta_{V^{*}}^{-1}$.

*Item 4.* Dualising is faithful, so $\kappa^{-}_V = \theta_V^{-1}$ if and only if $(\theta_V^{*})^{-1} = \theta_{V^{*}}^{-1}$.

*Item 5.* Take one object $g$ for each element of a cyclic group of order three, written additively as $\{0, 1, 2\}$, and let the arrows $g \to h$ be the elements of the same group if $g = h$, with none otherwise. Composition and the tensor product of arrows are addition, and $g \otimes h = g + h$. With the trivial braiding this is a symmetric category, and the dual of $g$ is $-g$. The balancing axiom says that $\theta$ is a homomorphism of the group, so $\theta_g = g$ is a balancing twist, and item 1 gives its pivotal structure. The dual of the arrow $\theta_g$ is the same element $g$, while $\theta_{g^{*}} = -g$. They differ at $g = 1$, where $-g = 2$, and item 4 applies.

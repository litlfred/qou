A natural family is known once it is known on one comodule, namely $\mathcal{O}_q(\mathrm{SU}(2))$ itself, because every comodule $X$ embeds into $X \otimes \mathcal{O}_q(\mathrm{SU}(2))$ by its own coaction, and the counit undoes the embedding. This gives the universal property for the coaction written on the right. The crossing and the braided antipode, which is invertible, carry it to the left. Everything else follows from the coaction being compatible with products and pairings.

**Notation.** Write $\mathcal{O} = \mathcal{O}_q(\mathrm{SU}(2))$, $\rho_X(x) = x_{(0)} \otimes x_{(1)}$ for the coaction of $X$, $S$ for the antipode of $\mathcal{O}$ and $\underline{S}$ for the antipode of the Hopf object $A$. Seen as a map $X \to X \otimes A$, $\rho_X$ is a map of comodules when $A$ carries the adjoint coaction $a \mapsto a_{(2)} \otimes S(a_{(1)})\, a_{(3)}$. The frame is $\delta_X = (\underline{S} \otimes \mathrm{id}_X) \circ \beta_{X,A} \circ \rho_X$. Let $r$ be the form that defines the braiding, $\beta(x \otimes y) = r(x_{(1)}, y_{(1)})\, y_{(0)} \otimes x_{(0)}$.

**The universal property on the right.** Let $\varphi_X \colon X \otimes B \to X \otimes D$ be natural in $X$. Let $\mathcal{O}$ also stand for the comodule with coaction $\Delta$, and put
$$
  g(a \otimes b) \;=\; (\varepsilon \otimes \mathrm{id}_D)\, \varphi_{\mathcal{O}}(a \otimes b) .
$$
Give $X \otimes \mathcal{O}$ the coaction on the second factor only. Two kinds of maps of comodules into it are needed: $\mathcal{O} \to X \otimes \mathcal{O}$, $a \mapsto x \otimes a$ for each $x \in X$, and $X \to X \otimes \mathcal{O}$, $x \mapsto \rho_X(x)$. Naturality for the first kind computes $\varphi_{X \otimes \mathcal{O}}$ from $\varphi_{\mathcal{O}}$. Naturality for the second then gives $(\rho_X \otimes \mathrm{id}_D)\, \varphi_X(x \otimes b) = x_{(0)} \otimes \varphi_{\mathcal{O}}(x_{(1)} \otimes b)$. Apply $\varepsilon$ to the factor $\mathcal{O}$:
$$
  \varphi_X(x \otimes b) \;=\; x_{(0)} \otimes g(x_{(1)} \otimes b) . \tag{1}
$$
So the family is given by $g$. Conversely, if (1) holds for some $g$, then its case $X = \mathcal{O}$ with $\varepsilon$ applied returns $g$, so $g$ is unique.

It remains that $g$ is a map of comodules on $A \otimes B$, with the adjoint coaction on $A$. By (1), $\varphi_{\mathcal{O}}(a \otimes b) = a_{(1)} \otimes g(a_{(2)} \otimes b)$. That $\varphi_{\mathcal{O}}$ is a map of comodules says, with $g = g_{(0)} \otimes g_{(1)}$ for the coaction of $D$,
$$
  a_{(1)} \otimes g(a_{(3)} \otimes b)_{(0)} \otimes a_{(2)}\, g(a_{(3)} \otimes b)_{(1)} \;=\; a_{(1)} \otimes g(a_{(2)} \otimes b_{(0)}) \otimes a_{(3)}\, b_{(1)} .
$$
Multiply the last factor on the left by $S$ of the first. On the left side $S(a_{(1)})\, a_{(2)}$ cancels, and what remains is
$$
  \rho_D\bigl(g(a \otimes b)\bigr) \;=\; g(a_{(2)} \otimes b_{(0)}) \otimes S(a_{(1)})\, a_{(3)}\, b_{(1)} ,
$$
which is the claim.

**The braided antipode is invertible.** Let $c = (c_{ij})$ be the coefficients of a comodule with a finite basis. The definition of $\underline{S}$ writes each $\underline{S}(c_{ij})$ as a combination of the $S(c_{kl})$, with coefficients that are values of $r$, and those coefficients can be inverted, again by values of $r$. So each $S(c_{kl})$ is a combination of the $\underline{S}(c_{ij})$. Since $S$ is bijective and the coefficients of the tensor powers of $V = R^2$, the comodule with coefficients $u_{ij}$, span $\mathcal{O}$, $\underline{S}$ is surjective. The same formulas show that $S^{-1} \circ \underline{S}$ carries the span of the words of each length in the generators onto itself. Each such span is a finitely generated module, so is a sum of finitely many of them, and every element of $\mathcal{O}$ lies in such a sum. A surjective endomorphism of a finitely generated module over a commutative ring is injective. So $S^{-1} \circ \underline{S}$, and with it $\underline{S}$, is injective.

**Item 1.** A family $\varphi_X \colon B \otimes X \to D \otimes X$ and the family $\beta_{X,D}^{-1} \circ \varphi_X \circ \beta_{X,B} \colon X \otimes B \to X \otimes D$ determine each other. Let $g$ be the map of the second family. Pulling the crossings through, the family $(g' \otimes \mathrm{id}_X) \circ (\mathrm{id}_B \otimes \delta_X)$ of a map $g' \colon B \otimes A \to D$ corresponds in this way to the map $g' \circ (\mathrm{id}_B \otimes \underline{S}) \circ \beta_{A,B}$. Since $\underline{S}$ and $\beta_{A,B}$ are invertible, exactly one $g'$ gives $g$.

**Item 2.** The laws for $\Delta$ and $\varepsilon$ are the coassociativity and counit laws of $\rho_X$, carried to the left by the crossing and $\underline{S}$, which reverses the coproduct. For the product, the coaction on $X \otimes Y$ is $x_{(0)} \otimes y_{(0)} \otimes x_{(1)} y_{(1)}$, with the ordinary product. The product of $A$ was made to absorb the crossing of $x_{(1)}$, which carries the adjoint coaction, with the strand $y_{(0)}$:
$$
  r\bigl(S(a_{(1)})\, a_{(3)},\, b_{(1)}\bigr)\; a_{(2)} \mathbin{\underline{\cdot}} b_{(2)} \;=\; a\, b . \tag{2}
$$
This is the definition of the braided product solved for the ordinary one \cite{majid1995}. By (2),
$$
  \rho_{X \otimes Y} \;=\; (\mathrm{id}_{X \otimes Y} \otimes \mu) \circ (\mathrm{id}_X \otimes \beta_{A,Y} \otimes \mathrm{id}_A) \circ (\rho_X \otimes \rho_Y) .
$$
The antipode of a Hopf object reverses products, $\underline{S} \circ \mu = \mu \circ \beta_{A,A} \circ (\underline{S} \otimes \underline{S})$. So exchange the strands before moving $A$ to the left. Naturality of $\delta$ on $\beta_{Y,X}$ says
$$
  \delta_{X \otimes Y} \circ \beta_{Y,X} \;=\; (\mathrm{id}_A \otimes \beta_{Y,X}) \circ \delta_{Y \otimes X} .
$$
In $\delta_{Y \otimes X}$ the antipode puts the aether of $X$ in front of the aether of $Y$, which is the order needed for $X \otimes Y$. Both the right side and the formula of item 2 composed with $\beta_{Y,X}$ are then $\rho_Y \otimes \rho_X$, followed by one and the same braid, by $\underline{S} \otimes \underline{S}$ and by $\mu$. The braids agree because the crossing of the pair $Y \otimes A$ with the pair $X \otimes A$ can be made one strand at a time, and $\beta_{Y,X}$ can then be moved past the crossing of $X \otimes Y$ with $A \otimes A$ by naturality. Cancel $\beta_{Y,X}$.

**Item 3.** Let $e \colon X \otimes Y \to R$ be a map of comodules: $e(x_{(0)} \otimes y_{(0)})\, x_{(1)} y_{(1)} = e(x \otimes y)\, 1$. Put $y_{(0)} \otimes S(y_{(1)})$ in place of $y$ and multiply. Since $y_{(1)}\, S(y_{(2)}) = \varepsilon(y_{(1)})\, 1$,
$$
  e(x_{(0)} \otimes y)\, x_{(1)} \;=\; e(x \otimes y_{(0)})\, S(y_{(1)}) .
$$
The time operator acts by one functional $t$, $Tx = t(x_{(1)})\, x_{(0)}$, and $t \circ S = t$ by the [proof for the Haar pairing](#prf:haar-pairing-time). Apply $t$ to both sides.

**Item 4.** By item 6 of [the strands determine the aether](#prop:strands-determine-aether), whose hypotheses are items 1 and 2, $f \circ \mu \circ \beta_{A,A} \circ (\mathrm{id}_A \otimes T_A) = f \circ \mu$. By item 3 a turn can be moved across $f \circ \mu$, so [the first factor can pay instead of the second](#prf:strands-determine-aether).

**The last statement.** The category $\mathbf{C}$ is balanced, and $A$ is a Hopf object of it, by the [proof of the theorem on the comodule universe](#prf:comodule-universe). Items 1 and 2 are axiom Frame. $\square$

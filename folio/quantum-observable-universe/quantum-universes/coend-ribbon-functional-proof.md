The coend is a module of formal matrix coefficients. A functional on it is a rule that reads one number off every matrix coefficient, and this is the same as an operator on every $\tau(X)$. The same holds for functionals on $A_\tau \otimes A_\tau$ and operators on $\tau(X) \otimes \tau(Y)$. Under this dictionary convolution is composition. Each identity in the proposition is then a statement about operators, where it is an axiom of $\mathbf{C}$ or follows from one.

**The coend.** For $\psi \in \tau(X)^{*}$ and $x \in \tau(X)$ write $t_X(\psi, x) = \iota_X(\psi \otimes x)$. These elements span $A_\tau$. They are bilinear in $(\psi, x)$, and the only further relations are
$$
t_X(\psi \circ \tau(f), x) = t_Y(\psi, \tau(f) x) \qquad \text{for } f \colon X \to Y . \tag{1}
$$
So a linear map out of $A_\tau$ is a family of bilinear maps that respects (1). Choose a finite dual basis $e_i \in \tau(X)$, $e^i \in \tau(X)^{*}$, so that $x = \sum_i e^i(x)\, e_i$; it exists because $\tau(X)$ is finitely generated and projective. Define
$$t_X(\psi, x)\, t_Y(\varphi, y) = t_{X \otimes Y}(\psi \otimes \varphi,\, x \otimes y), \qquad \Delta\, t_X(\psi, x) = \sum_i t_X(\psi, e_i) \otimes t_X(e^i, x), \qquad \varepsilon\, t_X(\psi, x) = \psi(x) .$$
All three respect (1): the product because $\tau$ is monoidal, the coproduct because $\sum_i \tau(f) e_i \otimes e^i = \sum_j f_j \otimes f^j \circ \tau(f)$ for a dual basis $f_j$, $f^j$ of $\tau(Y)$. The product is associative by (1) for the associator, and the unit is $t_{\mathbf{1}}(1, 1)$ by (1) for the unit constraints. Coassociativity and the counit laws are the expansion $x = \sum e^i(x) e_i$. That $\Delta$ is multiplicative holds because the products $e_i \otimes f_j$, $e^i \otimes f^j$ form a dual basis of $\tau(X \otimes Y)$, and $\Delta$ does not depend on the dual basis. So $A_\tau$ is a bialgebra, and $\delta_X(x) = \sum_i e_i \otimes t_X(e^i, x)$ is a coaction.

**The antipode.** The evaluation and coevaluation of $\mathbf{C}$ make $\tau(X^{*})$ the dual module of $\tau(X)$: the two triangle identities say that the two maps between them are inverse to each other. With this identification put
$$S\, t_X(\psi, x) = t_{X^{*}}(\langle \cdot, x \rangle,\, \psi) .$$
It respects (1), because $\tau(f^{*})$ is the transpose of $\tau(f)$. In $\sum_i S\, t_X(\psi, e_i)\, t_X(e^i, x)$ the functionals add up to the evaluation $\mathrm{ev}$, so the sum is $t_{X^{*} \otimes X}(\mathrm{ev}, \psi \otimes x)$. By (1) for the morphism $\mathrm{ev} \colon X^{*} \otimes X \to \mathbf{1}$ this is $t_{\mathbf{1}}(1, \psi(x)) = \psi(x) \cdot 1$. In $\sum_i t_X(\psi, e_i)\, S\, t_X(e^i, x)$ the vectors add up to the coevaluation, and (1) for $\mathbf{1} \to X \otimes X^{*}$ gives $\psi(x) \cdot 1$ again. So $S$ is an antipode.

**Item 1.** Let $\varphi$ be a functional and put $\varphi_X = (\mathrm{id} \otimes \varphi) \circ \delta_X$. By the definition of $\delta_X$,
$$
\psi(\varphi_X x) = \varphi(t_X(\psi, x)) . \tag{2}
$$
Read from right to left, (2) says that the family $(\varphi_X)$ determines $\varphi$. Read from left to right, any family of operators defines a bilinear family of numbers, and this family respects (1) exactly when the operators commute with all $\tau(f)$. So functionals are natural endomorphisms of $\tau$. By the formula for $\Delta$, $(\varphi * \varphi')(t_X(\psi, x)) = \sum_i \varphi(t_X(\psi, e_i))\, \varphi'(t_X(e^i, x)) = \psi(\varphi_X \varphi'_X x)$, so convolution is composition, and $\varepsilon$ is the identity.

On $a = t_X(\psi, x)$ the two sides of cocentrality are $\varphi(a_{(1)}) a_{(2)} = t_X(\psi \circ \varphi_X, x)$ and $a_{(1)} \varphi(a_{(2)}) = t_X(\psi, \varphi_X x)$. The first is $\psi \otimes \mathrm{id}$ applied to $(\varphi_X \otimes \mathrm{id})\, \delta_X(x)$, the second is $\psi \otimes \mathrm{id}$ applied to $\delta_X(\varphi_X x)$. They agree for all $\psi$ and $x$ exactly when $\varphi_X$ is a comodule map.

A natural endomorphism $\eta$ of $\mathrm{Id}_{\mathbf{C}}$ gives the natural endomorphism $(\tau(\eta_X))_X$ of $\tau$. Every $\tau(f)$ is a comodule map by (1), so the corresponding functional is cocentral. Conversely, let $\varphi$ be cocentral and suppose that $\mathbf{C}$ is recovered from its comodules. Then $\varphi_X = \tau(\eta_X)$ for a unique $\eta_X$. For $f \colon X \to Y$ the morphisms $\eta_Y f$ and $f \eta_X$ have the same image under $\tau$, because $(\varphi_X)$ is natural, so they are equal and $\eta$ is natural.

**Item 2.** Let $\tau_\theta$ be the functional of $(\tau(\theta_X))_X$. It is cocentral by item 1. Convolution is composition, so the functional of $\theta^{-1}$ is its inverse.

**The universal form.** Formula (2) has a version for two strands. A functional $\Phi$ on $A_\tau \otimes A_\tau$ defines the operators $\Phi_{X,Y}$ on $\tau(X) \otimes \tau(Y)$ with
$$(\psi \otimes \varphi)(\Phi_{X,Y}(x \otimes y)) = \Phi(t_X(\psi, x) \otimes t_Y(\varphi, y)) .$$
As before, $\Phi$ is determined by these operators, every natural family arises, and convolution is composition. Let $P$ be the swap of two tensor factors. The operators $P\, c_{X,Y}$ form a natural family because the braiding is natural. Let $r$ be its functional; this is the formula $c_{X,Y}(x \otimes y) = y_{(0)} \otimes x_{(0)}\, r(x_{(1)}, y_{(1)})$. The inverse braiding gives the convolution inverse of $r$. The remaining axioms are read off as follows.

- The two hexagon identities write $c_{X \otimes Y, Z}$ and $c_{X, Y \otimes Z}$ as composites of two braidings. On matrix coefficients they are $r(ab, c) = r(a, c_{(1)})\, r(b, c_{(2)})$ and $r(a, bc) = r(a_{(1)}, c)\, r(a_{(2)}, b)$.
- Relation (1) for the morphism $c_{X,Y} \colon X \otimes Y \to Y \otimes X$ itself is $r(a_{(1)}, b_{(1)})\, a_{(2)} b_{(2)} = b_{(1)} a_{(1)}\, r(a_{(2)}, b_{(2)})$.

**Item 3.** Compare three functionals on $A_\tau \otimes A_\tau$ with their operators on $\tau(X) \otimes \tau(Y) = \tau(X \otimes Y)$.

- The functional $a \otimes b \mapsto \tau_\theta(ab)$ belongs to $\tau(\theta_{X \otimes Y})$, by the definition of the product.
- The functional $a \otimes b \mapsto \tau_\theta(a)\, \tau_\theta(b)$ belongs to $\tau(\theta_X) \otimes \tau(\theta_Y)$.
- The form $r$ belongs to $P\, c_{X,Y}$, and $r_{21}(a, b) = r(b, a)$ belongs to $c_{Y,X}\, P$. So $r_{21} * r$ belongs to $c_{Y,X}\, P\, P\, c_{X,Y} = c_{Y,X}\, c_{X,Y}$.

Hence $\tau_\theta(ab) = \bigl(r_{21} * r * (\tau_\theta \otimes \tau_\theta)\bigr)(a, b)$ for all $a$, $b$ exactly when $\tau(\theta_{X \otimes Y}) = \tau(c_{Y,X} c_{X,Y}(\theta_X \otimes \theta_Y))$ for all $X$, $Y$. Written out with the coproduct this is the displayed formula.

For duality, the definition of $S$ and (2) give $\tau_\theta(S\, t_X(\psi, x)) = \langle \tau(\theta_{X^{*}}) \psi, x \rangle$, while $\tau_\theta(t_X(\psi, x)) = \psi(\tau(\theta_X) x)$. The two agree for all $\psi$ and $x$ exactly when $\tau(\theta_{X^{*}})$ is the transpose of $\tau(\theta_X)$, which is $\tau((\theta_X)^{*})$. If $\tau$ is faithful, both equations hold already in $\mathbf{C}$.

**Item 4.** The functionals $\tau_\theta$ and $\langle \cdot, w \rangle$ define the same operators on every $\tau(X)$, so they are equal by (2). A pairing of Hopf algebras sends the product of $U$ to convolution and the coproduct of $U$ to the product of $A_\tau$. So $\tau_\theta(ab) = \langle a \otimes b, \Delta(w) \rangle$, and $r_{21} * r * (\tau_\theta \otimes \tau_\theta)$ is the pairing with $\mathcal{R}_{21} \mathcal{R}\,(w \otimes w)$. The balancing formula of item 3 therefore says that $\Delta(w)$ and $\mathcal{R}_{21} \mathcal{R}\,(w \otimes w)$ define the same functional. In the same way $\tau_\theta \circ S = \langle \cdot, S(w) \rangle$, which gives duality.

*The convention.* If $w$ is invertible, the two identities hold in $U$ and $\mathcal{R}$ is a universal $R$-matrix of $U$, then $\mathcal{R}_{21}\mathcal{R}$ commutes with every coproduct, so it commutes with $\Delta(w)$ and hence with $w \otimes w$. For $v = w^{-1}$ the two identities become $\Delta(v) = (\mathcal{R}_{21} \mathcal{R})^{-1}(v \otimes v)$ and $S(v) = v$, which are the conditions on a ribbon element in \cite{kassel1995}. $\square$

Tannaka--Krein duality establishes a self-duality between two perspectives on the [aether](#meqou-annexes:rem:glossary-aether):

$$
\mathrm{Rep}_{\mathrm{loc}}(A) \simeq \mathbf{Comod}(\mathcal{H}_\xi),
$$

an equivalence of categories lying over the fibre functor $\tau$.

Here, $\mathrm{Rep}_{\mathrm{loc}}(A)$ is the category of localized $A$-module representations, supported at maximal ideals. The category $\mathbf{Comod}(\mathcal{H}_\xi)$ consists of comodules over the Hopf algebra $\mathcal{H}_\xi$ reconstructed from the Reeb spectrum. The geometric side of localized representations at defects matches the spectral side of global [quantum group](#meqou-foundations:def:quantum-su2) symmetries of the Reeb flow. The fibre functor $\tau$ underlying this equivalence sends each localized module to its fiber at the unit defect. The reconstruction theorem guarantees that $\mathcal{H}_\xi$ is uniquely determined by the monoidal structure of $\mathrm{Rep}_{\mathrm{loc}}(A)$.

**Compatibility with $\tau$ is part of the statement, not a decoration.** An equivalence that did not commute with the fibre functors would not be the duality claimed here: many inequivalent Hopf algebras have equivalent comodule categories, and it is precisely $\tau$ that separates them. The statement therefore carries the equivalence and its compatibility as a single condition --- $\tau_{\mathbf{Comod}} \circ e \cong \tau_{\mathrm{Rep}}$ for the same $e$ --- rather than as two independent assertions, which would permit an equivalence and an unrelated natural isomorphism.

**What is open.** The two categories above are different categories, and nothing in the framework relates them. The condition, stated over arbitrary parameter categories, is satisfiable --- a category is dual to itself over its own fibre functor --- but that witness is the identity equivalence and establishes only that the condition is satisfiable in principle. No instance is supplied for $\mathrm{Rep}_{\mathrm{loc}}(A)$ and $\mathbf{Comod}(\mathcal{H}_\xi)$; supplying one is the conjecture.

**The smallest missing premises.** Over a field $R$, a rigid abelian $R$-linear monoidal category with an exact faithful $R$-linear monoidal functor $\tau$ to finite-dimensional vector spaces is equivalent, over $\tau$, to the finite-dimensional comodules of the Hopf algebra $H_\tau$, the coend of $\tau$ \cite{ulbrich1990, joyal-street1991}. No symmetry is needed, and $H_\tau$ need not be commutative; with a symmetry compatible with $\tau$ this is the Tannakian case \cite{saavedra-rivano1972, deligne1990}, which gives a group scheme and does not fit a quantum group. So the statement follows from two premises: that $\mathrm{Rep}_{\mathrm{loc}}(A)$, with a tensor product, is such a category with fibre functor $\tau$, and that $H_\tau$ is isomorphic to $\mathcal{H}_\xi$ as a Hopf algebra. Neither object is defined yet, and the [definition of $\mathcal{D}_q$-modules](#def:dq-module-bun-g) does not bear on them: it concerns $\mathrm{Bun}_G(X)$, not the aether.


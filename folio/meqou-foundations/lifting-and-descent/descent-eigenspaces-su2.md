Continuing the [descent projection for SU(2)](#ex:descent-involution-su2), one computes the counterpart of the [:refterm[descent]{#descent} eigenspaces](#prop:descent-eigenspaces) in the Lie algebra $\mathfrak{g}_1 = \mathrm{Lie}(T\,\mathrm{SU}(2))$ of left-invariant derivations of $A_1 = \mathcal{O}(T\,\mathrm{SU}(2))$.

**The splitting.** The idempotent $p(D_{(X, Y)}) = D_{(X, 0)}$ splits the $6$-dimensional Lie algebra into two complementary subspaces:

$$
  \mathfrak{g}_1
  =  \mathfrak{g}_1^{\mathrm{desc}}  \oplus  \mathfrak{g}_1^{\mathrm{trans}},
$$

where $\mathfrak{g}_1^{\mathrm{desc}} = \mathrm{im}\, p$ is the descended (persistent) part and $\mathfrak{g}_1^{\mathrm{trans}} = \ker p$ is the transient part. The transient part is also the kernel of $\hat{\tau}_0$ on $\mathfrak{g}_1$, so it is $\mathfrak{g}_1 \cap \mathcal{A}_1^{\mathrm{trans}}$.

**Descended part.** $\mathfrak{g}_1^{\mathrm{desc}} = \{D_{(X, 0)}\}$ is a $3$-dimensional Lie subalgebra. Descent maps it isomorphically onto $\mathfrak{su}(2)$, the left-invariant derivations of $\mathcal{O}(\mathrm{SU}(2))$.

**Transient part.** $\mathfrak{g}_1^{\mathrm{trans}} = \{D_{(0, Y)}\}$ is a $3$-dimensional abelian ideal. These derivations vanish on functions of the base and translate the fibre: $D_{(0, Y)}(\omega_a) = Y_a$.

**Representation-theoretic identification.** Under the adjoint action of $\mathrm{SU}(2)$ both parts are copies of the spin-$1$ representation $V_1$, each with weights $-1, 0, 1$ for the maximal torus $\mathrm{U}(1)$ after complexification, where the weight is the spin projection (the eigenvalue of $J_3$). The weights therefore do not separate the two parts: averaging over the maximal torus $\mathrm{U}(1)$ keeps the weight-$0$ line of each and has a $2$-dimensional image. What separates them is the position in the extension, since $\mathfrak{g}_1^{\mathrm{trans}}$ is an ideal and $\mathfrak{g}_1^{\mathrm{desc}}$ is not.

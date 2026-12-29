In a graded module the only thing that all strands have in common is that they have a degree. So a process that is natural in the strand can depend on the strand only through its degree, and the aether that records the degree is the group algebra. The proof makes this precise by testing a natural family on the ring $R$, placed in one degree at a time. After that every law is checked on elements of one degree, where it is a law of the group $G$.

**The category.** The degree of $x \otimes y$ is $gh$ for $x \in X_g$ and $y \in Y_h$, and maps preserve degrees. The flip preserves degrees because $G$ is abelian. It is its own inverse, so every double braiding is the identity, and $T = \mathrm{id}$ is a time operator. It can be moved across every pairing, since it does nothing.

**The Hopf object.** The operations are $e_g e_h = e_{gh}$, $\Delta e_g = e_g \otimes e_g$, $\varepsilon(e_g) = 1$ and $S e_g = e_{g^{-1}}$, the usual Hopf algebra $R[G]$. All of $A$ has degree $1$, so these maps preserve degrees. The braiding is the flip, so the laws of a Hopf object are those of the Hopf algebra.

**The frame.** The map $\delta_X$ preserves degrees, because $e_g$ has degree $1$. It is natural, because maps preserve degrees.

*It is universal.* Let $\varphi_X \colon B \otimes X \to D \otimes X$ be natural in $X$. Let $R_g$ be the ring $R$ in degree $g$, and define $m_g \colon B \to D$ by $\varphi_{R_g}(b \otimes 1) = m_g(b) \otimes 1$. An element $x \in X_g$ is the same as a map $R_g \to X$, $r \mapsto r x$. By naturality for this map
$$
  \varphi_X(b \otimes x) = m_g(b) \otimes x \qquad \text{for } x \in X_g . \tag{1}
$$
So the family is known from the maps $m_g$. Each $m_g$ preserves degrees: if $b$ has degree $k$, then $b \otimes 1 \in B \otimes R_g$ has degree $kg$, so $m_g(b) \otimes 1$ has degree $kg$, and $m_g(b)$ has degree $k$. Now define $m \colon B \otimes A \to D$ by $m(b \otimes e_g) = m_g(b)$. It preserves degrees, and by (1)
$$
  (m \otimes \mathrm{id}_X)(b \otimes \delta_X(x)) = m(b \otimes e_g) \otimes x = \varphi_X(b \otimes x) .
$$
If $m'$ is another map with this property, take $X = R_g$ and $x = 1$ to get $m'(b \otimes e_g) = m_g(b)$ for all $g$. So $m' = m$.

*It determines the operations.* Let $x \in X_g$ and $y \in Y_h$. Looking twice gives $e_g \otimes e_g \otimes x = \Delta e_g \otimes x$. Not looking gives $\varepsilon(e_g)\, x = x$. Looking at the pair gives $e_{gh} \otimes x \otimes y$, since $x \otimes y$ has degree $gh$, and this is $e_g e_h \otimes x \otimes y$.

**The integral.** Both $(\mathrm{id} \otimes \int)\Delta e_g = (\int e_g)\, e_g$ and $\eta \int e_g = (\int e_g)\, e_1$ vanish for $g \neq 1$, and they agree for $g = 1$. So the integral is invariant, and $\int e_1 = 1$. No division is needed, so this works over every ring. In the functions on a finite group the invariant integral of $1$ is the number of elements, which need not be invertible.

**The model.** Take $\tau_{\mathcal{D}}$ to be the identity of $\mathbf{C}$, and let $F$ forget the degree. It is faithful, $R$-linear and strong monoidal. Unit simplicity holds because the endomorphisms of $R$ in degree $1$ are $\mathrm{End}_R(R) = R$. The multiplication of $A$ has a kernel, the kernel of the linear map in degree $1$. Give every causal prefix the unit $R$ and every restriction the identity. The closed diagrams form the constant presheaf with value the ring $R$, which fixes the loop value, and two roots of $u^2 + \delta u + 1$ that agree on $a \wedge b$ are equal, so chirality roots glue uniquely.

**The aether is not the unit.** Let $R \neq 0$ and $g \neq 1$. The element $e_g - e_1$ is non-zero, since its integral is $-1$, and $\varepsilon(e_g - e_1) = 0$, so the augmentation ideal is non-zero. An object isomorphic to $\mathbf{1}$ cannot have this property. If $\varphi \colon A \cong \mathbf{1}$, the counit law $(\varepsilon \otimes \mathrm{id})\Delta = \lambda^{-1}$ composed with $\varphi$ shows that $\varphi = \varepsilon \circ t$ for an endomorphism $t$ of $A$; transported to $\mathrm{End}(\mathbf{1}) = R$, which is commutative, this makes $\varepsilon$ invertible, and then $\ker \varepsilon = 0$. $\square$

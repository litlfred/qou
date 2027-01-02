Everything is built from one bilinear form $r$ on $\mathcal{O}_q(\mathrm{SU}(2))$, the universal $r$-form. It braids the comodules, it changes the ordinary product into one that respects the adjoint coaction, and it gives the time operator. The conditions on duals, invariants and volume then reduce to the four-dimensional comodule $V \otimes V$. Write $\Delta(a) = a_{(1)} \otimes a_{(2)}$ for the coproduct, $x \mapsto x_{(0)} \otimes x_{(1)}$ for a coaction, $\varepsilon$ for the counit and $S$ for the antipode.

**The braiding and time.** The form $r$ is determined by its values on generators,
$$
  r(u_{00}, u_{00}) = r(u_{11}, u_{11}) = s, \qquad r(u_{00}, u_{11}) = r(u_{11}, u_{00}) = s^{-1}, \qquad r(u_{10}, u_{01}) = s - s^{-3},
$$
and zero on the other pairs, together with the rules
$$
  r(ab, c) = r(a, c_{(1)})\, r(b, c_{(2)}), \qquad r(a, bc) = r(a_{(1)}, c)\, r(a_{(2)}, b).
$$
The square root $s$ of $q$ normalises $r$ so that these rules respect the determinant relation \cite{klimyk-schmudgen1997}. The braiding of two comodules is $x \otimes y \mapsto r(x_{(1)}, y_{(1)})\, y_{(0)} \otimes x_{(0)}$; the two rules are the hexagon identities, and $r$ has a convolution inverse, so the braiding is invertible \cite{kassel1995}.

For the time operator $T$ one needs a functional on $\mathcal{O}_q(\mathrm{SU}(2))$ that commutes with every element for the convolution action. The functional $\upsilon'(a) = r(a_{(1)}, S(a_{(2)}))$ satisfies $a_{(1)}\, \upsilon'(a_{(2)}) = \upsilon'(a_{(1)})\, S^2(a_{(2)})$. The algebra map $\chi$ with $\chi(u_{00}) = q^{-1}$, $\chi(u_{11}) = q$ and $\chi(u_{01}) = \chi(u_{10}) = 0$ undoes the square of the antipode: $S^2(a_{(1)})\, \chi(a_{(2)}) = \chi(a_{(1)})\, a_{(2)}$. So the convolution product $\upsilon' * \chi$ is central. Let $t$ be its inverse and let $T x = t(x_{(1)})\, x_{(0)}$ on every comodule. Since $\upsilon'$ of a product is the product of the values of $\upsilon'$ up to the square of the braiding, $T$ satisfies the balancing identity $T_{X \otimes Y} = c_{Y,X}\, c_{X,Y}\, (T_X \otimes T_Y)$.

**The Hopf object $A$.** The ordinary product is not a map of comodules for the adjoint coaction. The transmuted product
$$
  a \mathbin{\underline{\cdot}} b = r\bigl(S(a_{(1)})\, a_{(3)},\, S(b_{(1)})\bigr)\; a_{(2)}\, b_{(2)} \tag{1}
$$
is one, and with the old coproduct, unit and counit and with a corresponding antipode it makes $A$ a Hopf algebra inside the braided category $\mathbf{C}$ \cite{majid1995}. Each identity is checked on the entries $a = C_{ij}$, $b = D_{kl}$ of two matrices of coefficients. That is enough, since the entries of the tensor powers of $(u_{ij})$ span $\mathcal{O}_q(\mathrm{SU}(2))$, and it turns each identity into a finite sum in which the rules for $r$ and the antipode law apply term by term.

The coproduct has not changed, so $h$ stays invariant on both sides. It is also a map of comodules $A \to \emptystrand$. Indeed, invariance gives $a_{(1)} \otimes h(a_{(2)}) \otimes a_{(3)} = h(a)\, 1 \otimes 1$, and applying $S$ to the first factor and multiplying gives $h(a_{(2)})\, S(a_{(1)})\, a_{(3)} = h(a)\, 1$.

**The coaction of $A$ on every object.** The coaction of a comodule $X$, read as a map $X \to X \otimes A$ with the adjoint coaction on $A$, is a map of comodules: the factors $x_{(1)}\, S(x_{(2)})$ that appear between the two sides cancel. Every map of comodules commutes with it, so it is natural in $X$. The braiding $X \otimes A \to A \otimes X$ followed by the antipode turns it into a left coaction of the Hopf object $A$. The forgetful functor $\tau$ is faithful, linear and monoidal, and the endomorphisms of the unit comodule are the scalars. The unit of $A$ gives the section $a \mapsto a \otimes 1$ of the product, which is a map of comodules, so the kernel of the product is a direct summand of $A \otimes A$ and a subcomodule. This proves item 1.

**Duals (axiom W0).** Let $X$ be a comodule whose underlying module is finitely generated and projective, with dual basis $(x_k, x_k^*)$. The coaction on the linear dual,
$$
  f \longmapsto \sum_k x_k^* \otimes S\bigl(f(x_{k(0)})\, x_{k(1)}\bigr),
$$
makes the evaluation and $\sum_k x_k \otimes x_k^*$ maps of comodules, by the two antipode laws. So $X$ has a right dual, and by the braiding also a left one. An antiparticle keeps the time of its particle: the time operator acts by one functional $t$, $Tx = t(x_{(1)})\, x_{(0)}$. On the dual this is the action of $t \circ S$, and $t \circ S = t$, as shown in the [proof for the Haar pairing](#prf:haar-pairing-time) without using the integral. The object $A$ has infinite rank and [has no dual](#prop:objects-with-duals), and none is required.

**The Haar pairing (axiom W1).** When every $q^n - 1$ is a unit, $h$ exists and the pairing $(a, b) \mapsto h(ab)$ of the ordinary product is perfect on every Peter–Weyl truncation ([axiom W1](#lem:qou-exists-axiom-1)). The truncations exhaust the algebra, so the pairing has trivial radical (over $\mathbb{C}$ this is the faithfulness of the Haar state \cite{woronowicz1987}). The pairing of the transmuted product differs from it by an injective change of the first variable. By invariance, $h(a\, b_{(2)})\, b_{(1)} = S(a_{(1)})\, h(a_{(2)}\, b)$, which moves the $r$-form in (1) from $b$ to $a$:
$$
  h(a \mathbin{\underline{\cdot}} b) = h\bigl(W(a)\, b\bigr), \qquad W(a) = \upsilon'(c_{(1)})\, c_{(2)} \quad \text{with} \quad c = r(a_{(3)}, a_{(1)})\, a_{(2)} .
$$
The step from $a$ to $c$ is undone by $c \mapsto r(c_{(3)}, S(c_{(1)}))\, c_{(2)}$, and the step from $c$ to $W(a)$ by the convolution inverse of $\upsilon'$. So $W$ is injective. If $h(a \mathbin{\underline{\cdot}} b) = 0$ for all $b$, then $W(a) = 0$ and $a = 0$.

**The volume form and chirality (axioms W2 and W3).** The relations of the generators and the determinant equation say that $\sum_{k,l} \omega(e_k \otimes e_l)\, u_{ki}\, u_{lj} = \omega(e_i \otimes e_j)\, 1$, so $\omega$ is a map of comodules. The same relations make $\eta = e_1 \otimes e_0 - q^{-1}\, e_0 \otimes e_1$ an invariant vector. The coefficient matrices of $\omega$ and $\eta$ are inverse to each other, which is the pair of snake identities. On $V \otimes V$ the braiding is
$$
  c_{V,V} = s + s^{-1}\, \eta\, \omega , \tag{2}
$$
as the four basis vectors show. Since $\omega(\eta) = -(q + q^{-1})$, this gives $\omega \circ c_{V,V} = -s^{-3}\, \omega$. The functional $t$ takes the value $s^3 \delta_{ij}$ on $u_{ij}$, so $T_V = s^3$. Hence the braiding acts on the volume form by minus the inverse of that scalar, as the condition asks. By (2) the braiding multiplies $e_0 \otimes e_0$ by $s$ and its inverse multiplies it by $s^{-1}$. These differ because $s^2 = q \neq 1$, and this is chirality.

**No hidden symmetry (axiom N1).** The strand $V$ is its own dual by $\omega$ and $\eta$, so $\mathrm{Ad}(V)$ is the kernel $\mathrm{Ad} \subset V \otimes V$ of $\omega$. The scalar $\omega(\eta) = -(q + q^{-1})$ is a unit, because $q^4 - 1 = (q^2 - 1)(q^2 + 1)$ is one. So $\mathrm{Ad}$ is a direct summand of $V \otimes V$. The map
$$
  V \otimes V \to A, \qquad e_i \otimes e_j \mapsto \sum_m \omega(e_i \otimes e_m)\, u_{mj}
$$
is a map of comodules, it is injective because the four generators are linearly independent, and its composite with the counit is $\omega$. So $\mathrm{Ad}$ is not zero, and it lies in the aether $A$, in the part where the counit vanishes.

It has no nonzero invariant vector. By (2) the braiding is multiplication by $s$ on $\mathrm{Ad}$. The balancing identity gives $T$ there: $s^2$ from the square of the braiding and $s^6$ from the two copies of $V$, so $s^8 = q^4$. An invariant vector $x$ is the image of a map from the unit object, where $T$ is $1$. The time operator is natural, so $q^4 x = x$, and $x = 0$ because $q^4 - 1$ is a unit.

**The vacuum algebra (axioms N0 and N2).** The transcribed [vacuum algebra](#def:fundamental-object) is the free algebra on two generators $x_0, x_1$ modulo the one relation $\eta = 0$, that is, $x_1 x_0 = q^{-1} x_0 x_1$. This is the quantum plane, an iterated skew polynomial ring over $R$. Its part of degree $n$ has rank $n + 1$. The volume form has degree two. By the argument for N1 every invariant vector of $V \otimes V$ is a multiple of $\eta$, since $\omega(\eta)$ is a unit, so every coform of $V$ is $u\,x_0 \otimes x_1 + v\,x_1 \otimes x_0$ for some $u, v \in R$. So [N0 and N2 hold](#prop:fundamental-strand-degree) for $V$.

This proves item 2. For $R = \mathbb{Q}$ and $s = 2$, every $4^n - 1$ is a nonzero rational number. $\square$

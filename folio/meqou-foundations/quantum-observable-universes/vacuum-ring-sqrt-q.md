Let $R$ be a commutative ring and let $\tau$ be a monoidal functor from a braided category $\mathbf{C}$ to the $R$-modules. Let $V_0 \in \mathbf{C}$, let $V = \tau(V_0)$ be free with basis $e_0, e_1$, and let $q, r \in R^\times$. Suppose that $\tau(\beta_{V_0,V_0}) = r\,c_q$, where
$$
  c_q(e_i \otimes e_i) = q\, e_i \otimes e_i, \qquad c_q(e_0 \otimes e_1) = e_1 \otimes e_0, \qquad c_q(e_1 \otimes e_0) = e_0 \otimes e_1 + (q - q^{-1})\, e_1 \otimes e_0 ,
$$
and that $q^2 - 1$ is not a zero divisor. Let $\eta \colon \emptystrand \to V_0 \otimes V_0$ and $\epsilon \colon V_0 \otimes V_0 \to \emptystrand$ satisfy the [snake identity](#def:snake-identity) $(\mathrm{id} \otimes \epsilon) \circ (\eta \otimes \mathrm{id}) = \mathrm{id}_{V_0}$.

1. $r^2 q = 1$. So $u = r q$ is a unit of $R$ with $u^2 = q$, and $\tau(\beta_{V_0,V_0}) = u^{-1} c_q$.
2. The loop $\epsilon \circ \eta$ transcribes to the scalar $-(q + q^{-1})$.
3. Let $k$ be a commutative ring, let $d \in k$, and let $R \to k[x]/(x^2 - d x + 1)$ be a homomorphism of rings that sends $q$ to the class of $x$. Then there are $\varepsilon \in k$ with $\varepsilon^2 = 1$ and a unit $t \in k^\times$ with
$$
  t^2 = d + 2\varepsilon .
$$

The form $r\,c_q$ of the braiding is a hypothesis; the [quantum universe](#def:quantum-universe) and [fundamental-strand](#def:fundamental-object) axioms other than N1 (together with rigid strand duality and Haar observability) do not imply it. In the [weight model](#prop:weight-model), which satisfies all of these, the braiding is diagonal up to the flip and the loop value is $-2$. Over $\mathbb{Q}$ neither $-2 + 2$ nor $-2 - 2$ is the square of a unit, so there the aether ring of $\delta = -2$ contains no square root of its parameter.

When the braiding has the form $r\,c_q$, its normalisation is not free: the naturality of the braiding on the cup $\eta$ fixes $r$ up to a square root of $1$, and the square root $u$ of $q$ lies in the counting ring. Item 3 applies in particular when $R$ is the [aether ring](#def:aether-parameter) of $d$ and $q$ is the aether deformation parameter. It uses the [square-root criterion](#prop:vacuum-ring-sqrt-q-criterion).

By item 2 the element $d = q + q^{-1}$ is minus the loop value of a pair that satisfies the snake identity. This sign matters. For $q = A^2$ the loop value is the Kauffman value $-A^2 - A^{-2}$, and $u = \pm A$ when $R$ is a domain. The square root of $-q$, which is a root of $x^2 + d x + 1$, need not exist: for $A = 2$ and $R = \mathbb{Q}$ it does not.

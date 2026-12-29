The time operator acts on a comodule through one functional $t$ on $\mathcal{O}_q(\mathrm{SU}(2))$. The first rule holds because $t$ does not change under the antipode, and the second because the braiding, seen through the integral, is itself the action of a functional, which is $t^{-1}$ up to a character that the Haar functional absorbs.

**Notation.** Take $r$, $\upsilon'$ and $\chi$ from the [proof of the theorem on the comodule universe](#prf:comodule-universe), and let $t$ be the convolution inverse of $\upsilon' * \chi$, so $Tx = t(x_{(1)})\, x_{(0)}$. For a functional $f$ write
$$
  f \cdot a = f(a_{(1)})\, a_{(2)}, \qquad a \cdot f = a_{(1)}\, f(a_{(2)}), \qquad f \triangleright a = a_{(2)}\, f\bigl(S(a_{(1)})\, a_{(3)}\bigr);
$$
the last is the action of $f$ on $A$ with its adjoint coaction, so $Ta = t \triangleright a$. That $t$ is central means $t \cdot a = a \cdot t$.

**The antipode fixes $t$.** The balancing identity expresses $t$ on a product $ab$ through its values on $a$ and $b$ and the double braiding. Since $S$ reverses products and coproducts and $r(S(a), S(b)) = r(a, b)$, the functional $t \circ S$ obeys the same rule. Both take the value $s^3 \delta_{ij}$ on $u_{ij}$, and products of the $u_{ij}$ span the algebra. So $t \circ S = t$.

**Item 1.** The pairing is a map of comodules, $\bigl(\int a_{(0)} b_{(0)}\bigr)\, a_{(1)} b_{(1)} = \bigl(\int ab\bigr)\, 1$. Multiplying by $S(b_{(1)})$ on the right moves the coaction across:
$$
  \bigl(\textstyle\int a_{(0)}\, b\bigr)\, a_{(1)} \;=\; \bigl(\int a\, b_{(0)}\bigr)\, S(b_{(1)}) . \tag{1}
$$
Apply $t$ to both sides. The left becomes $\int (Ta)\, b$, and since $t \circ S = t$ the right becomes $\int a\, (Tb)$.

**The braiding under the integral.** The braiding sends $a \otimes b$ to $r(a_{(1)}, b_{(1)})\, b_{(0)} \otimes a_{(0)}$. By (1), with the two factors in the other order, $b_{(1)}$ may be replaced by $S$ of a coaction factor of $a$. So
$$
  \textstyle\int \circ\, \mu \circ \beta\, (a \otimes b) \;=\; \int b\, (u \triangleright a), \qquad u(a) = r\bigl(a_{(2)}, S(a_{(1)})\bigr). \tag{2}
$$
This $u$ is $\upsilon' \circ S$. Composing $t^{-1} = \upsilon' * \chi$ with $S$ reverses the convolution product, and $t^{-1} \circ S = t^{-1}$ while $\chi \circ S = \chi^{-1}$. Hence $t^{-1} = \chi^{-1} * u$, that is,
$$
  u \;=\; \chi * t^{-1} . \tag{3}
$$
So in (2), $u \triangleright (Ta) = \chi \triangleright a$, and item 2 says $\int b\, (\chi \triangleright a) = \int ab$.

**Back to the ordinary product.** Put $m(a) = r(a_{(3)}, a_{(1)})\, a_{(2)}$. Three rules bring both sides to integrals of the ordinary product:
$$
  h(a \mathbin{\underline{\cdot}} b) = h\bigl((\upsilon' \cdot m(a))\, b\bigr), \qquad
  h(b \mathbin{\underline{\cdot}} a) = h\bigl(b\, (u \cdot m(a))\bigr), \qquad
  h\bigl(b\, (a \cdot u)\bigr) = h\bigl((\upsilon' \cdot a)\, b\bigr). \tag{4}
$$
The first is in the proof cited above. The second is obtained in the same way, moving the $r$-form in the braided product onto its second factor. The third is $h$ applied to the commutation rule $r(a_{(1)}, b_{(1)})\, a_{(2)} b_{(2)} = b_{(1)} a_{(1)}\, r(a_{(2)}, b_{(2)})$; each side is rewritten with one of the two forms of invariance,
$$
  h(a\, b_{(2)})\, b_{(1)} = S(a_{(1)})\, h(a_{(2)}\, b), \qquad h(a_{(1)}\, b)\, a_{(2)} = h(a\, b_{(1)})\, S(b_{(2)}).
$$

**Item 2.** On the adjoint comodule $\chi \triangleright a = \chi^{-1}(a_{(1)})\, a_{(2)}\, \chi(a_{(3)})$. Since $\chi$ is multiplicative, implements $S^2$, and $r$ is unchanged by $S^2 \otimes S^2$, moving it through $m$ gives $\chi \cdot m(\chi \triangleright a) = m(a) \cdot \chi$. With (3) and the centrality of $t$,
$$
  u \cdot m(\chi \triangleright a) \;=\; m(a) \cdot u . \tag{5}
$$
Now (2), (3), (4) and (5) give
$$
  \textstyle\int \circ\, \mu \circ \beta\, (Ta \otimes b)
  = h\bigl(b \mathbin{\underline{\cdot}} (\chi \triangleright a)\bigr)
  = h\bigl(b\, (u \cdot m(\chi \triangleright a))\bigr)
  = h\bigl(b\, (m(a) \cdot u)\bigr)
  = h\bigl((\upsilon' \cdot m(a))\, b\bigr)
  = \int ab .
$$

**The axioms.** Time is the balanced structure of $\mathbf{C}$. The frame and the Hopf object are those of the theorem on the comodule universe, $h$ is invariant for the coproduct of $A$, which is the coproduct of $\mathcal{O}_q(\mathrm{SU}(2))$, and $h(1) = 1$ is invertible. With items 1 and 2 this is a :refterm[quantum universe with a chosen frame]{#chosen-frame}, and one loop, one value needs no more than this. The two remaining conditions, that time moves across every pairing and that the frame is universal and determines the operations of $A$, are [items 1 to 3 of a later proposition](#prop:oq-su2-universal-frame). $\square$

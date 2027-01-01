*Take a [charge form](#prop:charge-form-gives-a-bloch-class) with charges $\ell_{ak}$, multiplicities $s_a$ and form $B$. Give each line a complex number $u_k$, and put $z_a = e^{w_a}$ with $w_a = \sum_k\ell_{ak}u_k$. Suppose that no $z_a$ lies on the half-line $[1, \infty)$. Let $\log$ and $\mathrm{Li}_2$ be the principal branches, and let $c_a \in \pi i\,\mathbb Z$ be constants. The **potential** is*
$$
  V(u) = \sum_as_a\Bigl(\mathrm{Li}_2(z_a) - c_a w_a - \frac{\pi^2}6\Bigr) + \frac12\sum_{k,j}B_{kj}\,u_ku_j .
$$

*(a) The derivative of $V$ at $u$ is zero if and only if*
$$
  \sum_as_a\ell_{ak}\bigl(\log(1 - z_a) + c_a\bigr) = \sum_jB_{kj}u_j \qquad \text{for every line } k .
$$

*(b) At such a point, the shapes $z_a$ with the logarithms $w_a$ and $f_a = \log(1 - z_a) + c_a$ give an element $\sum_as_a[z_a; w_a, f_a]$ of the extended Bloch group. Its value under the Rogers dilogarithm is $V(u)$ in $\mathbb C/\pi^2\mathbb Z$.*

Here the extended Bloch group is defined with logarithms. A symbol $[z; w, f]$ has a shape $z$ and two complex numbers with $e^w = \pm z$ and $e^f = \pm(1 - z)$. The relations are the five-term relations with compatible logarithms, and the group is the kernel of $[z; w, f] \mapsto w\wedge f$. Neumann's group in [the result on the complex volume](#thm:hyperbolic-complex-volume-rogers) uses two integers in place of the two logarithms, and it has one more relation \cite{neumann2004}. Each Rogers value on Neumann's group is also a value on the group here. Whether the two groups agree after that relation is added is not proved here.

The equations in (a) are the logarithms of the equations in [the previous result](#prop:charge-form-gives-a-bloch-class), up to signs if some $c_a$ are odd multiples of $\pi i$. So one function gives both things: its critical points are the shapes, and its critical values are the Rogers values of their classes.

In the state sum of a knot, the quantum dilogarithms give the terms $\mathrm{Li}_2(z_a)$, and the powers of $q$ give the quadratic form. Whether the value is the complex volume of the knot complement is a question about the knot. It needs a charge form whose shapes are those of the hyperbolic structure, and this is not part of the statement. The statement also says nothing about the growth of the state sum.

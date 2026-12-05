*Suppose the longitude function has the odd expansion
$v(u) = \tau u + v_3 u^3 + O(u^5)$ and the complex volume is
$\mathfrak{V}(u) = \mathfrak{V}_0 - \tfrac12\int_0^u v(t)\,dt$ (conventions as in
[the leading form](#prop:figure-eight-leading-complex-volume)). Then term-wise integration gives*

$$
a_2 = -\frac{\tau}{4}, \qquad a_4 = -\frac{v_3}{8}, \qquad\text{in general}\quad a_{2k} = -\frac{v_{2k-1}}{4k}.
$$

*With $\tau = -i\sqrt3$ and $v_3 = -i\sqrt3/3$ this is $a_2 = i\sqrt3/4$ and $a_4 = i\sqrt3/24$, and
the quartic truncation*

$$
\mathfrak{V}^{(4)}_{4_1}(u) = \mathrm{Vol}(4_1) + a_2 u^2 + a_4 u^4
$$

*is even, with*

$$
\operatorname{Im}\mathfrak{V}^{(4)}_{4_1}(u)
= \tfrac{\sqrt3}{4}\bigl((\operatorname{Re}u)^2 - (\operatorname{Im}u)^2\bigr) + \tfrac{\sqrt3}{24}\operatorname{Re}(u^4).
$$

*Proof.* Integrate $v$ term by term and compare coefficients; the two values are then
arithmetic, and the imaginary part follows from
[the leading form](#prop:figure-eight-leading-complex-volume) by adding $a_4u^4$. $\square$

The term-wise integration is elementary and is not formalised; the formalisation checks the
resulting relations $a_2 = -\tau/4$ and $a_4 = -v_3/8$ between the defined constants, and the
imaginary-part formula. The inputs $\tau$ and $v_3$ are recognised in
$\mathbb{Q}(\sqrt{-3})$ from the $A$-polynomial by computation and enter as definitions; they
are not derived in the formalisation. The lemma stops at order $u^4$ and claims no closed form for
the series. The closed form $-\tfrac{\sqrt3}{2}\,i\log\cos u$, which agrees through $u^4$, predicts
$a_6 = i\sqrt3/90$; the numerically computed sixth coefficient (about $0.01844\,i$, against $\sqrt3/90 \approx 0.01925$; not formalised) differs from it, so that closed form is not the
series. The Neumann–Zagier expansion itself is \cite{neumann-zagier1985}.

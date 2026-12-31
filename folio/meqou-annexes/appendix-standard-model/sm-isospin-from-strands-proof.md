The idea is that hypercharge can see the difference between an up and a down quark. A symmetry that exchanges the two would have to be blind to it.

*Item 1.* This is a finite check. At $(1,1)$ the hypercharge is $\tfrac16$ and $\tfrac{B}{2} = \tfrac16$, so they cancel and $f = T_3$. At $(2,0)$ and $(2,2)$ there is no weak isospin, the hypercharges are $-\tfrac23$ and $\tfrac13$, and $-\tfrac{B}{2} = \tfrac16$, which gives $-\tfrac12$ and $\tfrac12$.

*Item 2.* Let $g \colon A \to A'$. The double braiding is natural, so going around $L$ before or after $g$ gives the same result, $a\,(L \otimes g) = b\,(L \otimes g)$. Since $a - b$ is a unit, $L \otimes g = 0$. Tensoring with $L'$ and using $L' \otimes L \cong \emptystrand$ (the monoidal unit $\mathbf{1}$) gives $g = 0$.

*Item 3.* The numbers of protons are $2, 1, 1, 0$ on $pp, pn, np, nn$. So the allowed entries number $1 + 4 + 1 = 6$.

*Item 4.* The bond joins only $pn$ and $np$, so it keeps the charge. The raising operator sends $pn$ to $pp$, $np$ to $q\,pp$ and $nn$ to $q^{-1} pn + np$. Let $k$ keep the charge, with entry $s$ on $pp$, $t$ on $nn$ and the block
$$
  k(pn) = m_1\, pn + m_3\, np, \qquad k(np) = m_2\, pn + m_4\, np .
$$
Commuting with the raising operator means four equations,
$$
  s = m_1 + q m_3, \qquad q s = m_2 + q m_4, \qquad q^{-1} m_1 + m_2 = q^{-1} t, \qquad q^{-1} m_3 + m_4 = t .
$$
Add the second, $q^{-1}$ times the first, the third, and $q$ times the fourth. The block entries cancel and $(q + q^{-1}) s = (q + q^{-1}) t$ is left, so $s = t$. Put $\alpha = s$ and $\beta = -m_3$. The first equation gives $m_1 = \alpha + \beta q$, the fourth gives $m_4 = \alpha + \beta q^{-1}$, and the second then gives $m_2 = m_3 = -\beta$. This is $\alpha + \beta e$. Conversely, $\alpha + \beta e$ satisfies the four equations, by $q q^{-1} = 1$. $\square$

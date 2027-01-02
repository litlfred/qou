The idea is to follow $\Delta$ as a function of its first site. It satisfies the equation of the response with $y$ removed, because the subtracted term cancels everything that passes through $y$.

*Item 1.* Write $\Delta(w) = G(y,y)\,G(w,z) - G(w,y)\,G(y,z)$. It vanishes at $w = y$, so the site $y$ can be left out of any sum over $w$. For $u \ne y$, applying $A$ and using $AG = g\,\mathbf 1$ twice gives
$$\sum_{w \ne y} A(u,w)\,\Delta(w) = g\,G(y,y)\,\delta_{uz},$$
since the second term contributes $g\,\delta_{uy}\,G(y,z) = 0$. Multiply by $H(x,u)$ and sum over $u \ne y$. On the left $HA = h\,\mathbf 1$ leaves $h\,\Delta(x)$, and on the right only $u = z$ remains.

*Item 2.* Cut $\Delta$ off outside $S$: let $f = \Delta$ on $S$ and $f = 0$ elsewhere. Then $\sum_{w \ne y} A(u,w) f(w) = 0$ for every $u \ne y$. For $u \in S$ the cut changes nothing, because $A$ does not join $u$ to a site outside $S \cup \{y\}$, and the sum is $0$ by the equation above, as $u \ne z$. For $u \notin S$ every term vanishes for the same reason. Applying $H$ gives $h\,f = 0$, and $f(x) = \Delta(x)$.

*Item 3.* The right side of item 1 is a product of positive numbers, and $h > 0$, so $\Delta > 0$.

*Item 4.* For $n \ne 0$ the three terms are $t^{|n|-1}$ times $(t + t^{-1})\,t - 1 - t^2 = 0$. For $n = 0$ the expression is $t + t^{-1} - 2t = t^{-1} - t$. For $m, n \ge 0$ the exponents add.

*Item 5.* A diagonal entry of $AG$ is $c(c^2 - 1) - 2(c+1) = (c+1)^2(c-2)$, and an entry off the diagonal is $c(c+1) - (c^2 - 1) - (c+1) = 0$. Finally $\Delta = (c^2-1)(c+1) - (c+1)^2 = (c+1)^2(c-2)$.

*Item 6.* Suppose $k$ were multiplicative. Then $2\,k(2) = E(2) = E(1)^2 = k(1)^2$, while also $k(2) = k(1)^2$. So $2\,k(1)^2 = k(1)^2$ and $k(1)^2 = 0$, against $k(1) > 0$. $\square$

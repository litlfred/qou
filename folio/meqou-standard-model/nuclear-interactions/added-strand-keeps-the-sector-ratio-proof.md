Put $Fd = u$ and $Fu = 0$. On two strands the operator $\Delta F = F\otimes K + 1\otimes F$ commutes with $\sigma_1$. For example $\Delta F(du) = q^{-1}\,uu$ and $\Delta F(ud) = uu$, so $\Delta F\sigma_1(du) = uu = \sigma_1\Delta F(du)$, and $\Delta F\sigma_1(ud) = (q^{-1} + q - q^{-1})\,uu = q\,uu = \sigma_1\Delta F(ud)$; also $\Delta F(uu) = 0$; and $\Delta F(dd) = q\,ud + du$, where $\sigma_1$ maps this vector to $q\,du + q(q - q^{-1})\,ud + ud = q\,(q\,ud + du)$. On more strands use $\Delta F$ repeatedly. The result commutes with every $\sigma_i$.

*The partial trace.* Group the first three strands to $V$ and call the fourth $W$. Write $F_V, K_V$ for the action on three strands and $F_W, K_W$ for that on the fourth. Then $F_V\otimes K_W + 1\otimes F_W$ commutes with $w$. Put $Y = \operatorname{Tr}_W\bigl((1\otimes K_W)\,w\bigr)$, an operator on $V$. Then
$$
  F_VY = \operatorname{Tr}_W\bigl((F_V\otimes K_W)\,w\bigr), \qquad YF_V = \operatorname{Tr}_W\bigl(w\,(F_V\otimes K_W)\bigr),
$$
because an operator on $W$ alone can be moved around inside $\operatorname{Tr}_W$. The same rule gives $\operatorname{Tr}_W\bigl((1\otimes F_W)\,w\bigr) = \operatorname{Tr}_W\bigl(w\,(1\otimes F_W)\bigr)$. Take $\operatorname{Tr}_W$ of both sides of the equation that says that $F_V\otimes K_W + 1\otimes F_W$ commutes with $w$, and cancel these two equal terms. This leaves $F_VY = YF_V$.

*The ratio.* A braid does not change the number of $d$ on the four strands, and $K_W$ is diagonal, so $Y$ does not change the number of $d$ on the first three. $F_V$ maps the span of $ddu, dud, udd$ to the span of $duu, udu, uud$. With $F_V = F\otimes K\otimes K + 1\otimes F\otimes K + 1\otimes1\otimes F$ its values are
$$
  ddu \mapsto udu + q^{-1}\,duu, \qquad dud \mapsto uud + duu, \qquad udd \mapsto q\,uud + udu .
$$
Its determinant is $\pm(q + q^{-1})$, and this is not zero by assumption. So $Y$ has the same trace $y$ on both spans. The factor $K_V$ is $q$ on the first span and $q^{-1}$ on the second. Hence $\tau_{\mathfrak n}(w) = q\,y$ and $\tau_{\mathfrak p}(w) = q^{-1}y$.

*The word with the strand on the left.* This is a direct calculation with the matrices of the six letters on the weight spaces. $\square$

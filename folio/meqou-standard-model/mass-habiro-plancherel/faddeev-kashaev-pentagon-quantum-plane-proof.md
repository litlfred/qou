The identity is Kirillov's form of the pentagon after a change of variables. The work is to see that the change of variables is harmless.

*Kirillov's form.* Write $p = q^{-1}$ and set $a = v$, $b = u$. The relation $uv = q\,vu$ says $vu = p\,uv$, that is $ab = p\,ba$. For $e_p(x) = \sum_j x^j/(p;p)_j$, Kirillov's Theorem I gives $e_p(a)\,e_p(b) = e_p(b)\,e_p(-ba)\,e_p(a)$ \cite[§2.5, Thm. I]{kirillov1995}. Kirillov derives it from his Lemma 9, eqs. (2.57)–(2.58) \cite[§2.5]{kirillov1995}; equivalently, comparing the coefficients of $b^k a^n$ on both sides reduces the identity to a $q$-Chu–Vandermonde sum. It needs nothing but the invertibility of each $1 - p^{i}$.

*From $e_p$ to $\Phi_q$.* Expanding the product gives $\Phi_q(z) = \prod_{k \ge 1}(1 - p^k z)^{-1} = \sum_j (pz)^j/(p;p)_j = e_p(pz)$. So the corpus function is Kirillov's function with its argument multiplied by $p$, and the pentagon is needed for the pair $(pa, pb)$ instead of $(a, b)$.

*Rescaling preserves the pentagon.* Substituting $a \mapsto ca$, $b \mapsto cb$ multiplies the coefficient of the normal-ordered monomial $b^k a^n$ by $c^{k+n}$. This substitution respects products. Reordering $b^{k_1}a^{n_1}\cdot b^{k_2}a^{n_2}$ into normal order produces the weight $p^{n_1 k_2}$, which depends only on the exponents, and the scalars $c^{k_1+n_1}c^{k_2+n_2} = c^{k+n}$ multiply. A product-preserving substitution also respects powers and hence the series $e_p$. Applying it to both sides of Kirillov's identity therefore gives

$$
  e_p(ca)\,e_p(cb) = e_p(cb)\,e_p\bigl(-(cb)(ca)\bigr)\,e_p(ca),
$$

and the rescaled pair satisfies the same relation $(ca)(cb) = p\,(cb)(ca)$.

*Reading off the corpus form.* Take $c = p$. The outer factors become $e_p(pv) = \Phi_q(v)$ and $e_p(pu) = \Phi_q(u)$. The middle argument is $-(pu)(pv) = -p^2\,uv = p\cdot(-vu)$, using $vu = p\,uv$, so the middle factor is $e_p(p\cdot(-vu)) = \Phi_q(-vu)$. This is the stated identity.

In summary, the rescaling respects the normal-ordered product, so it carries through powers and through $e_p$; applied to Kirillov's pentagon identity (his Theorem I) it gives the rescaled pentagon, and the form used here is the instance $c = p$. Everything holds over a commutative ring, with Kirillov's invertibility hypothesis and no other input. $\square$

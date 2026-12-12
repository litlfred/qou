The identity is Kirillov's form of the pentagon after a change of variables. The work is to see that the change of variables is harmless.

*Kirillov's form.* Write $p = q^{-1}$ and set $a = v$, $b = u$. The relation $uv = q\,vu$ says $vu = p\,uv$, that is $ab = p\,ba$. For $e_p(x) = \sum_j x^j/(p;p)_j$, Kirillov's Theorem I gives $e_p(a)\,e_p(b) = e_p(b)\,e_p(-ba)\,e_p(a)$ \cite[§2.5, Thm. I]{kirillov1995}. Its proof compares the coefficients of $b^k a^n$ on both sides, which reduces the identity to a $q$-Chu–Vandermonde sum. It needs nothing but the invertibility of each $1 - p^{i}$.

*From $e_p$ to $\Phi_q$.* Expanding the product gives $\Phi_q(z) = \prod_{k \ge 1}(1 - p^k z)^{-1} = \sum_j (pz)^j/(p;p)_j = e_p(pz)$. So the corpus function is Kirillov's function with its argument multiplied by $p$, and we need the pentagon for the pair $(pa, pb)$ instead of $(a, b)$.

*Rescaling preserves the pentagon.* Substituting $a \mapsto ca$, $b \mapsto cb$ multiplies the coefficient of the normal-ordered monomial $b^k a^n$ by $c^{k+n}$. This substitution respects products. Reordering $b^{k_1}a^{n_1}\cdot b^{k_2}a^{n_2}$ into normal order produces the weight $p^{n_1 k_2}$, which depends only on the exponents, and the scalars $c^{k_1+n_1}c^{k_2+n_2} = c^{k+n}$ multiply. A product-preserving substitution also respects powers and hence the series $e_p$. Applying it to both sides of Kirillov's identity therefore gives

$$
  e_p(ca)\,e_p(cb) = e_p(cb)\,e_p\bigl(-(cb)(ca)\bigr)\,e_p(ca),
$$

and the rescaled pair satisfies the same relation $(ca)(cb) = p\,(cb)(ca)$.

*Reading off the corpus form.* Take $c = p$. The outer factors become $e_p(pv) = \Phi_q(v)$ and $e_p(pu) = \Phi_q(u)$. The middle argument is $-(pu)(pv) = -p^2\,uv = p\cdot(-vu)$, using $vu = p\,uv$, so the middle factor is $e_p(p\cdot(-vu)) = \Phi_q(-vu)$. This is the stated identity.

The Lean proof follows the same three steps. `gradeScale_qmul` shows that the rescaling respects the normal-ordered product. `gradeScale_eSeries` carries it through powers and through $e_p$. `pentagon_rescaled` applies it to `kirillov_theorem_I`, and the corpus form is the instance $c = p$. Everything is over a commutative ring, with Kirillov's invertibility hypothesis and no other input. $\square$

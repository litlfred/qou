*A commutator.* For any indices, the relations give
$$
  c_ia_j\,c_ka_l - c_ka_l\,c_ia_j = \delta_{jk}\,c_ia_l - \delta_{li}\,c_ka_j .
$$
Take $i = j = (x, r)$ and sum over $r$. For all sites $y, z$ this is
$$
  n_x\,c_{ys}a_{zt} - c_{ys}a_{zt}\,n_x = (\delta_{xy} - \delta_{xz})\,c_{ys}a_{zt} .
$$

*(a)* By this formula $h = c_{xs}a_{yt}$ satisfies $n_xh - hn_x = h$. Multiply by $P$ on both sides: $PhP = P n_x h P - P h n_x P = mPhP - mPhP = 0$. Next, $c_{xs}c_{xt}a_{yu}a_{yv} = -(c_{xs}a_{yu})(c_{xt}a_{yv})$, because $a_{yu}$ and $c_{xt}$ anticommute. The commutator with $n_x$ is a derivation, so for this product $h'$ one gets $n_xh' - h'n_x = 2h'$, and in the same way $2Ph'P = 0$.

*(b)* One has $c_{xs}a_{ys}\,c_{yt}a_{xt} = \delta_{st}\,c_{xs}a_{xt} - c_{xs}c_{yt}\,a_{ys}a_{xt}$. In the last term move $a_{xt}$ to the left past $a_{ys}$ and $c_{yt}$. Both signs are $-1$, since $x \ne y$, so the term is $c_{xs}a_{xt}\,c_{yt}a_{ys}$. The sum over $s$ and $t$ gives $n_x - K_{xy}$.

For the last claim let $\psi = c_{xu}c_{yv}w$. The operator $a_{ys}$ passes $c_{xu}$ with a sign and meets $c_{yv}$, so $a_{ys}\psi = -\delta_{sv}\,c_{xu}w$. In the same way $a_{xt}\,c_{yt}\,c_{xu}w = -c_{yt}\,a_{xt}c_{xu}w = -\delta_{tu}\,c_{yt}w$. So $c_{xs}a_{xt}c_{yt}a_{ys}\psi = \delta_{sv}\delta_{tu}\,c_{xs}c_{yt}w$, and the sum is $c_{xv}c_{yu}w$. $\square$

The idea is that all three conditions behave in the same way when the last letter of $w$ is taken away.

We use that $\ell(w s_j) < \ell(w)$ exactly when $w(j) > w(j + 1)$. We say that $w$ has a *descent* at $j$ then. Multiplication by $s_j$ changes $r_w(i, m)$ only for $i = j$:
$$
  r_{ws_j}(j, m) = r_w(j - 1, m) + [\,w(j + 1) \le m\,] .
$$
Here $[\dots]$ is $1$ if the condition holds and $0$ if not. We write $r_w \le r_u$ if this holds at all $(i, m)$.

*1 implies 3.* Induct on $\ell(w)$. Let $w = w's_j$ with $\ell(w') < \ell(w)$, so $w'(j) < w'(j + 1)$. Then $r_w \le r_{w'}$. If the subword does not use the last letter, then $u$ comes from a subword of $w'$, and $r_w \le r_{w'} \le r_u$. Otherwise $u = u's_j$ with $r_{w'} \le r_{u'}$, and we must show
$$
  r_{w'}(j - 1, m) + [\,w'(j + 1) \le m\,] \le r_{u'}(j - 1, m) + [\,u'(j + 1) \le m\,] .
$$
This is clear unless $w'(j + 1) \le m < u'(j + 1)$. In that case $w'(j) < w'(j + 1) \le m$ too, so
$$
  r_{w'}(j - 1, m) + 2 = r_{w'}(j + 1, m) \le r_{u'}(j + 1, m) \le r_{u'}(j - 1, m) + 1 .
$$

*3 implies 1.* Induct on $\ell(w)$. If $w = 1$, then $r_u(i, i) \ge i$ for all $i$, so $u = 1$. Otherwise let $w$ have a descent at $j$.

Let $u$ also have a descent at $j$. We claim $r_{ws_j} \le r_{us_j}$. This is clear unless $w(j + 1) \le m < u(j + 1)$. In that case also $u(j) > m$, so $r_u(j - 1, m) = r_u(j + 1, m) \ge r_w(j + 1, m) \ge r_w(j - 1, m) + 1$, as needed. By induction $us_j$ comes from a subword of a reduced word of $ws_j$. Append $s_j$.

Let $u$ have no descent at $j$. We claim $r_{ws_j} \le r_u$. This is clear if $w(j + 1) > m$, and also if $u(j) \le m$, since then $r_u(j, m) = r_u(j - 1, m) + 1$. Let $w(j + 1) \le m < u(j)$. Then $u(j + 1) > u(j) > m$, so $r_u(j, m) = r_u(j + 1, m) \ge r_w(j + 1, m) \ge r_w(j - 1, m) + 1$. By induction $u$ comes from a subword of a reduced word of $ws_j$, and this is the beginning of a reduced word of $w$.

The proof that 2 implies 1, which follows, works for every reduced word of $w$. So the choice of the word in condition 1 does not matter.

*2 implies 1*, in every Coxeter group. By the strong exchange property, if $t$ is a reflection and $\ell(wt) < \ell(w)$, then $wt$ comes from any reduced word of $w$ by deleting one letter. If the word that is left is not reduced, two more letters can be deleted without a change of the product, and so on until it is reduced. So going down the chain deletes letters of the reduced word of $w$.

*1 implies 2*, in every Coxeter group. Write $u \to w$ for condition 2. First a rule:

*If $x \to y$ and $\ell(ys) = \ell(y) + 1$ for a generator $s$, then $xs \to ys$.*

Induct on the number of steps. If there are no steps, $x = y$. Otherwise let $x' = xt$ be the next element, so $\ell(x') > \ell(x)$ and $x' \to y$. By induction $x's \to ys$. Now $x's = xs \cdot sts$, so $xs$ and $x's$ differ by a reflection, and their lengths are different. If $\ell(xs) < \ell(x's)$, this is one more step and we are done. Otherwise
$$
  \ell(x) + 1 \ge \ell(xs) > \ell(x's) \ge \ell(x') - 1 \ge \ell(x) ,
$$
so $\ell(x's) = \ell(x)$, $\ell(x') = \ell(x) + 1$ and $\ell(xs) = \ell(x) + 1$. Then $x'$ has a reduced word that ends in $s$, and $x = x't$ comes from it by deleting one letter. This is the last letter, since otherwise $x$ would have a reduced word that ends in $s$, against $\ell(xs) > \ell(x)$. So $x = x's$, that is $xs = x' \to y \to ys$.

Now induct on $\ell(w)$. Let $w = w's$ with $\ell(w') < \ell(w)$. If the subword does not use the last letter, $u \to w' \to w$. Otherwise $u = u's$ with $u' \to w'$ by induction, and the rule gives $u = u's \to w's = w$.

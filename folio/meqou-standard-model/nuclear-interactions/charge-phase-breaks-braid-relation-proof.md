Both operators keep the number of letters $d$. On the words with one $d$, $R'_1$ and $R'_2$ act by
$$
\begin{aligned}
  R'_1:\quad & duu \mapsto hb\,duu + b\,udu, & udu &\mapsto b\,duu, & uud &\mapsto qa\,uud, \\
  R'_2:\quad & duu \mapsto qa\,duu, & udu &\mapsto b\,uud + hb\,udu, & uud &\mapsto b\,udu .
\end{aligned}
$$
We compute the coefficient of $duu$ in the image of $duu$.

For $R'_1R'_2R'_1$: the first step gives $hb\,duu + b\,udu$. The second gives $hb\cdot qa\,duu + hb^2\,udu + b^2\,uud$. In the third step $duu$ comes from $duu$ with the factor $hb$ and from $udu$ with the factor $b$. The coefficient is $qh^2ab^2 + hb^3$.

For $R'_2R'_1R'_2$: the first step gives $qa\,duu$, the second gives $qa\,(hb\,duu + b\,udu)$, and in the third $duu$ comes only from $duu$, with the factor $qa$. The coefficient is $q^2ha^2b$.

Since $qh = q^2 - 1$, the difference is
$$
  hb\,\bigl(b^2 + (q^2-1)ab - q^2a^2\bigr) = -hb\,(a - b)(aq^2 + b) .
$$
If the braid relation holds, this is zero. Here $h = q^{-1}(q^2 - 1) \ne 0$ and $b \ne 0$, and $K$ has no zero divisors, so $a = b$ or $aq^2 = -b$. $\square$

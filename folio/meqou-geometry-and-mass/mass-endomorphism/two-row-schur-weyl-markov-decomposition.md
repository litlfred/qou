*Let $R$ be a commutative ring in which $q$ and every $1 - q^m$ ($m \neq 0$) are units, and let $T = (\mathrm{tr}_M)$ be the unique normalised Markov trace family on $H_n(R, q)$ with parameter $z = q^3/(q^2 + 1)$ ([Jones--Markov trace](#meqou-foundations:thm:jones-markov-trace)). Then for every $n \ge 1$ and every $x \in H_n(R, q)$,*

$$
  \mathrm{tr}_M(x)
  = \sum_{\lambda \vdash n} w_\lambda(q)\,\chi^\lambda(x),
  \qquad
  w_\lambda(q)
  = \frac{s_\lambda(q, q^{-1})}{[2]_q^{\,n}}
  = \frac{\prod_{\square \in \lambda} [2 + c(\square)]_q}{[2]_q^{\,n}\, H_q(\lambda)},
$$

*where $s_\lambda(q, q^{-1})$ is the two-variable Schur polynomial, $H_q(\lambda) = \prod_{\square \in \lambda} [h(\square)]_q$ is the $q$-hook product, $c(\square)$ and $h(\square)$ are the content and hook length of cell $\square$, $[m]_q = (q^m - q^{-m})/(q - q^{-1})$, and $\chi^\lambda$ is the seminormal trace on $V_\lambda$ ([Hoefsmit seminormal form](#meqou-foundations:prop:hoefsmit-seminormal-form)). In particular, $w_\lambda(q) = 0$ for every partition $\lambda$ with three or more rows.*

For $n = 3$, the partitions $\{(3), (2,1), (1,1,1)\}$ carry weights $w_{(3)} = [4]_q/[2]_q^3$, $w_{(2,1)} = [2]_q/[2]_q^3$, and $w_{(1,1,1)} = 0$, so the Markov trace sees the symmetric and standard blocks while giving the three-row exclusion-channel block $(1,1,1)$ zero weight.

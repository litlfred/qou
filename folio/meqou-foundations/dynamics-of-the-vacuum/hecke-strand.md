Let $\mathbf{C}$ be an :refterm[$R$-linear]{#meqou-annexes:r-linear-category} :refterm[braided monoidal category]{#meqou-annexes:braided-monoidal-category} with $R$-bilinear :refterm[tensor product]{#meqou-annexes:tensor-product} over a :refterm[commutative ring]{#meqou-annexes:commutative-ring} $R$. A strand $Y$ of [degree](#def:strand-degree) $k \ge 2$ in $\mathbf{C}$ is a **:defterm[Hecke strand]{#hecke-strand}** (a strand whose self-crossing obeys a quadratic relation) if $\beta_{Y,Y} = r\,g$ with
$$
  (g - q)(g + q^{-1}) \;=\; 0,
$$
where $r, q \in R^\times$ and every quantum integer $[j]_q = q^{j-1} + q^{j-3} + \dots + q^{-(j-1)}$ ($2 \le j \le k$) is a unit in $R$. Its [exterior powers](#def:strand-degree) are taken with antisymmetry scalar $c = -r q^{-1}$.

The quadratic relation makes the self-crossings of $Y$ factor through the :refterm[Iwahori–Hecke algebra]{#meqou-annexes:hecke-algebra}, with $a = rq$ and $b = rq^{-1}$ as the two crossing parameters. Distinct Hecke strands in the same category may carry different scalars $r$ and $q$. If their $q^2$ agree, they are [coherent](#def:coherent-strands).

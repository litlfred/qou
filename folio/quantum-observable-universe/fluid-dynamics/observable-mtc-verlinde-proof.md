A circle coloured by $Y$ around a simple object $\mathbf{V}_l$ is a number $\chi_l(Y)$. Circles multiply for tensor products of colours and add for direct sums. So $\chi_l$ is a character of the fusion rules, and every formula here comes from comparing these characters. Closing the inner strand gives $\chi_l(\mathbf{V}_i) = S_{li}/d_l$.

**Fusion rules.** Fix $i$ and use induction on $j$. The space $\mathrm{Hom}(\mathbf{V}_l, \mathbf{V}_i \otimes \mathbf{V}_{j+1} \otimes \mathbf{V}_1)$ can be computed in two ways. Splitting $\mathbf{V}_{j+1} \otimes \mathbf{V}_1 \cong \mathbf{V}_{j+2} \oplus \mathbf{V}_j$ gives the unknown space for $j + 2$ and the known one for $j$. Moving the last strand to the other side turns it into $\mathrm{Hom}(\mathbf{V}_l \otimes \mathbf{V}_1, \mathbf{V}_i \otimes \mathbf{V}_{j+1})$, and splitting $\mathbf{V}_l \otimes \mathbf{V}_1$ gives two known spaces. Hence

$$
  N_{i,j+2}^{\,l} + N_{ij}^{\,l} = N_{i,j+1}^{\,l+1} + N_{i,j+1}^{\,l-1} ,
$$

and the stated numbers solve this recursion. The upper bound $2N - 4 - i - j$ appears because $\mathbf{V}_{N-1}$ is zero. Every object is a direct sum of simple ones, since its identity factors through them and there are no morphisms between different ones, so the multiplicities determine it.

**Verlinde formula.** Since $\chi_l$ is a character, $\chi_l(\mathbf{V}_i)\chi_l(\mathbf{V}_j) = \sum_m N_{ij}^{\,m} \chi_l(\mathbf{V}_m)$, that is

$$
  S_{li} S_{lj} = d_l \sum_m N_{ij}^{\,m} S_{lm} .
$$

Divide by $d_l$, multiply by $S_{lm}$ and sum over $l$. The first relation of item 3 leaves $D^2 N_{ij}^{\,m}$.

**Two sums over fusion.** Turning a strand around gives $N_{lj}^{\,m} = N_{mj}^{\,l}$, because $\mathbf{V}_j$ is its own dual. The dimensions multiply by the fusion rules, so $\sum_l d_l N_{lj}^{\,m} = d_j d_m$. The twist on $\mathbf{V}_i \otimes \mathbf{V}_j$ is the square of the braiding times $\theta_i \theta_j$. Its trace gives $\theta_i \theta_j S_{ij} = \sum_l N_{ij}^{\,l}\, \theta_l d_l$.

**The square of $S$.** By the first sum, the element $\sum_l d_l [\mathbf{V}_l]$ of the fusion ring is multiplied by $d_j$ when it is multiplied by $[\mathbf{V}_j]$. So $\bigl(\chi_m(\mathbf{V}_1) - d_1\bigr)\,\chi_m\bigl(\sum_l d_l [\mathbf{V}_l]\bigr) = 0$ for every character $\chi_m$. For $m \neq 0$ the first factor is a unit: it is $v_m - v_0$ in the notation of [the modular category](#prop:observable-mtc-modular), and $q^{b} + q^{-b} - q^{a} - q^{-a} = q^{a}(q^{b-a} - 1)(1 - q^{-(a+b)})$ with $a = m + 1$, $b = 1$ is a product of factors $1 - q^{k}$ with $2N \nmid k$, each a unit. Over a ring a factor that is only non-zero would not do. So $\chi_m$ vanishes on the element for every $m \neq 0$, and $\sum_l d_l S_{lm} = D^2 \delta_{m0}$. Then

$$
  \sum_l S_{il} S_{lj} = \sum_m N_{ij}^{\,m} \sum_l d_l S_{lm} = D^2 N_{ij}^{\,0} = D^2 \delta_{ij} .
$$

In particular $D^2$ divides $S_{00} = 1$ up to the entries of $S^{-1}$, so it is not zero.

**The relation with the twists.** Let $\omega = \sum_l \theta_l d_l [\mathbf{V}_l]$. The two sums over fusion give $\chi_i(\omega) = p\,\theta_i^{-1}$. The same sums give $\omega \cdot [\mathbf{V}_j] = \theta_j \sum_m \theta_m S_{mj} [\mathbf{V}_m]$. Apply $\chi_i$ to this equation: the left side is $p\,\theta_i^{-1} S_{ij}/d_i$, and the right side is $\theta_j \sum_m \theta_m S_{mj} S_{im}/d_i$. This is the second relation. For the third, multiply $\chi_l(\omega) = p\,\theta_l^{-1}$ by $d_l^2$ and sum over $l$. On the other side only the term with $\mathbf{V}_0$ survives, and it is $D^2$. So $p$ is not zero either.

**Genus $g$.** The multiplicity of $\mathbf{V}_0$ in an object $X$ is $\frac{1}{D^2} \sum_l d_l^2\, \chi_l(X)$, by the sum $\sum_l d_l S_{lm} = D^2 \delta_{m0}$. For one handle, $\sum_i \chi_l(\mathbf{V}_i \otimes \mathbf{V}_i) = \sum_i S_{li}^2 / d_l^2 = D^2/d_l^2$. For $g$ handles the values multiply, and the sum over $i_1, \ldots, i_g$ is the $g$-th power, so $\mathcal{N}_g = \frac{1}{D^2} \sum_l d_l^2 (D^2/d_l^2)^g$.

**The values.** The equation $[N]_q = 0$ fixes the squares $d_l^2$. For $N = 3$ they are $1, 1$. For $N = 4$ they are $1, 2, 1$ with $D^2 = 4$, so $\mathcal{N}_g = 2 \cdot 4^{g-1} + 2^{g-1}$. For $N = 5$ they are $1, x, x, 1$ with $x^2 = 3x - 1$, and for $N = 6$ they are $1, 3, 4, 3, 1$ with $D^2 = 12$. In genus $4$ the last case is $12^3 \bigl(2 + \tfrac{2}{27} + \tfrac{1}{64}\bigr) = 3611$. $\square$

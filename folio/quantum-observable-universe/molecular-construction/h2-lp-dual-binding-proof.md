The logarithm is increasing and the letter values that occur are positive, so orderings can be compared by the product of their letter values. The covalent constraint leaves only two values of that product, and the comparison comes down to $v_1 < v_5$.

**The traces.** The crossing satisfies $\sigma^2 = (q - q^{-1})\sigma + 1$, so its eigenvalues are $q$ and $-q^{-1}$ and $\mathrm{tr}(\sigma^n) = \alpha q^n + \beta(-q^{-1})^n$ for some $\alpha, \beta$. The values $\mathrm{tr}(1) = 1$ and $\mathrm{tr}(\sigma) = v_1 = q^3/(q^2+1)$ fix them:

$$
  \alpha = \frac{q^4+q^2+1}{(q^2+1)^2}, \qquad \beta = \frac{q^2}{(q^2+1)^2}.
$$

At $n = 5$ this is the stated $v_5$.

**Two inequalities.** First, $v_1 < v_5$. Multiplied by $q^5(q^2+1)^2$, it says $q^{10} + q^8 < q^{14} + q^{12} + q^{10} - q^2$, which is $q^8 + q^2 < q^{14} + q^{12}$, and this holds for $q > 1$ term by term. Second, $v_1^2 < v_5$. Multiplied by the same factor, it says $q^{11} < q^{14} + q^{12} + q^{10} - q^2$, which holds because $q^{11} < q^{14}$ and $q^2 < q^{10}$. All traces here are positive, since $v_1 > 0$.

**What the constraint leaves.** If an electron has a proton on each side, three neighbouring places read proton, electron, proton. The fourth strand is the other electron, at one end. So protons and electrons alternate, and every pair of neighbours is a proton and an electron. No letter between two protons or two electrons occurs. Along such an alternating word the pairs are in turn of the same kind at the first and last place. Either the two outer letters are covalent and the middle one is atomic, with product $v_1^2 v_5$, or the outer letters are atomic and the middle one is covalent, with product $v_5^2 v_1$. The interleaved ordering is of the first kind.

**The least ordering.** Since $v_1 < v_5$, multiplying by $v_1 v_5 > 0$ gives $v_1^2 v_5 < v_5^2 v_1$. So the interleaved ordering is least among the constrained ones.

**Binding.** Two separate atoms have the product $v_5 \cdot v_5$. Multiplying $v_1^2 < v_5$ by $v_5$ gives $v_1^2 v_5 < v_5^2$. Taking logarithms, $\Phi_1^{H_2} < \Phi_1^{\mathrm{sep}}$. The dual program maximises $y_{\mathrm{cov}}$ under one upper bound $\Phi_1^{\mathrm{sep}} - \Phi_1(\pi)$ for each allowed ordering $\pi$, so its optimum is the least of these bounds, which is $\Phi_1^{\mathrm{sep}} - \Phi_1^{H_2} = \ln v_5 - 2\ln v_1$.

**The constraint is needed.** In $[e_1, \mathfrak{p}_2, \mathfrak{p}_1, e_2]$ the outer letters are covalent and the middle letter joins the two protons. If that letter is $\sigma$, the product is $v_1^3$, which is less than $v_1^2 v_5$. In this ordering no electron lies between the protons. $\qquad\blacksquare$

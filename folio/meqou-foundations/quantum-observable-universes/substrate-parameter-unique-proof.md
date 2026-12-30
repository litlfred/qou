The braiding $c$ has two eigenvalues, and the [existence argument](#thm:aether-parameter-exists) names one of them $q$. Uniqueness asks whether that naming involves a choice. It would if both eigenvalues were equally good candidates. The Hecke normalisation makes their product negative, so exactly one of them is positive, and asking for the positive one leaves nothing to choose.

*One sign each.* We have $\lambda_+\lambda_- = -1 < 0$. In an ordered ring two factors that are both $\geq 0$, or both $\leq 0$, have a product $\geq 0$. So one of $\lambda_+$, $\lambda_-$ is positive and the other is negative. This is item 1.

*The braiding determines a positive parameter.* Let $q$ and $q'$ be positive and invertible, and let $c$ satisfy the Hecke relation with both. Expanding the two relations gives
$$
  c^2 - (q - q^{-1})\,c = 1 = c^2 - (q' - q'^{-1})\,c .
$$
So $s\,c = 0$ for the scalar $s = (q - q^{-1}) - (q' - q'^{-1})$. By the first equation $c$ has the inverse $c - (q - q^{-1})$, so $s$ acts as $0$, and $s = 0$ because the scalars act faithfully. Multiplying $s = 0$ by $qq'$ gives $(q - q')(qq' + 1) = 0$. Here $qq' + 1 > 0$, so $q = q'$.

*The two candidates.* Since $\lambda_+\lambda_- = -1$, the scalar $\lambda_+$ has the inverse $-\lambda_-$, and $\lambda_-$ has the inverse $-\lambda_+$. The given relation is therefore the Hecke relation with $q = \lambda_+$, and, because its two factors commute, also the Hecke relation with $q = \lambda_-$. One of these two scalars is positive by item 1, so a positive parameter exists. By the previous step every positive parameter $q$ is equal to it. If $q = \lambda_+$, then $-q^{-1} = \lambda_-$; if $q = \lambda_-$, then $-q^{-1} = \lambda_+$. This proves items 2 and 3.

In the archimedean realisation the same argument applies at each point of $M$, so the field $q \colon M \to \mathbb{R}_{>0}$ is determined pointwise by the braiding data. The selection uses that the eigenvalues are real, which is a hypothesis, and the requirement $q > 0$, which is part of what the aether deformation parameter is asked to satisfy. The [positive-definite dagger](#prop:positive-definite-dagger) takes positivity of the Frobenius form as a hypothesis and does not relate it to the sign of a braiding eigenvalue, so it motivates the requirement $q > 0$ without deriving it. $\square$

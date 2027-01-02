The residue identity is linear in $f$, so it is enough to integrate each piece of the partial-fraction form over the circle and add; the only thing to check is that each piece is integrable on the circle, which holds because no pole lies on it.

*The holomorphic part.* $g$ is continuous on the closed disc and holomorphic inside, so $\oint_\gamma g\,dz = 0$ by Cauchy's theorem for a disc.

*Higher-order terms.* For $k \ge 2$ the function $(z-p)^{-k}$ is the derivative of $(z-p)^{1-k}/(1-k)$, a single-valued function off $p$, so its integral around any closed curve avoiding $p$ is $0$, whether $p$ is inside the circle or not.

*Simple terms.* For $k = 1$ there are two cases. If $p$ is outside the closed disc, $(z-p)^{-1}$ is holomorphic on a neighbourhood of the disc and Cauchy's theorem again gives $0$. If $p$ is inside, $\oint_\gamma (z-p)^{-1}\,dz = 2\pi i$, the basic computation behind every residue theorem \cite{ahlfors1979}. So the term $a_{p,1}(z-p)^{-1}$ contributes $2\pi i\,a_{p,1} = 2\pi i\,\mathrm{Res}_p\lambda$ exactly when $p \in E$.

Adding up gives $2\pi i\sum_{p\in E}\mathrm{Res}_p\lambda$: only the enclosed poles count, and at each only the coefficient of $(z-p)^{-1}$ counts. This is the circle case of the residue theorem \cite[Ch.~4, §5.1]{ahlfors1979}. $\square$

**Proof.** This is the general fact that an ideal is the kernel of the quotient map it defines, and the point of recording it is the concrete description it gives of $\mathfrak{I}_4$ in terms of coefficients.

Let $\pi_4\colon\mathbb{Z}[u]\to\mathbb{Z}[u]/(u^5)$ be the quotient map, $\pi_4(f)=f+(u^5)$. Then $\pi_4(f)=0$ means $f+(u^5)=0+(u^5)$, that is, $f\in(u^5)$; so $\ker\pi_4=(u^5)=\mathfrak{I}_4$.

To see what this says about a polynomial, write $f=\sum_kc_ku^k$. The terms with $k\ge5$ are multiples of $u^5$ and vanish in the quotient, so $\pi_4(f)$ depends only on $(c_0,\dots,c_4)$, and the classes of $1,u,\dots,u^4$ form a $\mathbb{Z}$-basis of $\mathbb{Z}[u]/(u^5)$. Hence $f\in\ker\pi_4$ exactly when $c_0=\dots=c_4=0$: the ideal consists of the polynomials whose terms all have degree at least $5$. This is how $\mathfrak{I}_4$ is used for the Hecke coefficients $a_p$, whose $u$-degree is the Seifert genus by [Chebyshev degree = Seifert genus](#lem:chebyshev-degree-genus): the part of $a_p$ of degree at least $5$ lies in $\mathfrak{I}_4$ and is what $\pi_4$ discards.

The Lean declaration proves $\ker\pi_4=(u^5)$ by the general kernel-of-quotient lemma. Reading the monomials of degree at least $5$ as Seifert cycles with no target in $H_1(\Sigma_4)$ is an interpretation that the lemma does not claim. $\square$

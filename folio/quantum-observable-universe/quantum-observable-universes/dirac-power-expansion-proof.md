Items 1 to 3 hold in any algebra $M$ over a commutative ring $R$ for $\mathcal{D} = aX + bY$ with $a, b \in R$ central; here $a = q^{-1}$, $b = \hbar_q$ and $M = \mathrm{End}_{\mathbf{C}}(A)$.

*Item 1.* Expanding $(aX + bY)(aX + bY)$ and moving the central scalars to the front gives $a^2X^2 + ab\,XY + ab\,YX + b^2Y^2$. The two mixed words are kept apart because $X$ and $Y$ need not commute.

*Item 2.* Apply $t$ to item 1 and use $R$-linearity. Cyclicity gives $t(YX) = t(XY)$, so the mixed words contribute $2ab\,t(XY)$.

*Item 3.* The power $(aX + bY)^4$ is a sum of the sixteen words of length four in $X$ and $Y$, each with coefficient $a^{k}b^{4-k}$ where $k$ is its number of $X$ letters. A cyclic trace is constant on each class of words under rotation. The classes are $\{X^4\}$; the four rotations of $X^3Y$; the four rotations of $X^2Y^2$; the two rotations of $XYXY$; the four rotations of $XY^3$; and $\{Y^4\}$. Their sizes $1, 4, 4, 2, 4, 1$ are the coefficients in item 3.

*Item 4.* The endomorphism is $f_s \otimes v$ with $f_s(a) = f(s\,a)$, and the trace of $f_s \otimes v$ is $f_s(v) = f(s\,v)$ by the definition of the trace on a finite free module. For the Lagrangian, $\psi^{\ast}(a) = \int_A S(\psi)\,a$ by the :refterm[categorical Lagrangian]{#categorical-lagrangian}, so $\mathcal{D}_\nabla \circ \psi \circ \psi^{\ast}$ is this endomorphism with $s = S(\psi)$ and $v = \mathcal{D}_\nabla\psi$.

*Item 5.* $q^{-1} + (1 - q^{-1}) = 1$, and each weight is a product of $q^{-1}$ and $1 - q^{-1}$.

Items 1 and 2 are also proved directly in an $R$-linear preadditive monoidal category, for the corpus's `CategoricalDiracOperator`, as `QOU.CategoricalLagrangianTwoTermBridge.dirac_sq_three_term_expansion` and `trace_dirac_sq_three_term_expansion`; those state item 2 before the cyclic collapse $t(XY + YX) = 2t(XY)$. Items 2 to 5 are checked in `QOU.DiracPowerExpansion` over a generic commutative ring $R$ and a generic $R$-algebra.

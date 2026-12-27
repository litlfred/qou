*Let $R$ be a commutative ring. For $z \in R$ let $F_z(X) = X^3 + (z+1)X^2 + (z^2+z+1)X + (z^3+z^2+z+1)$ be [the colour cubic](#prop:color-elliptic) and $D(z) = 16z^6 + 24z^5 + 35z^4 + 50z^3 + 35z^2 + 24z + 16$.*

1. *For a cubic $P$ over $R$ and $\mu, \alpha, \beta \in R$, the cubic $\mu P(\alpha X + \beta)$ has discriminant $\mu^4 \alpha^6 \operatorname{disc}(P)$. The discriminant is that of cubics of formal degree three.*
2. *The discriminant of $F_z$ is $-D(z)$.*
3. *If $z$ is invertible, then $F_z(X) = z^3 F_{z^{-1}}(X/z)$ and $z^6 D(z^{-1}) = D(z)$.*
4. *If $z$ is invertible and $w = z + z^{-1}$, then $D(z) = z^3(16w^3 + 24w^2 - 13w + 2)$.*

So $(X, z) \mapsto (X/z, 1/z)$ maps the colour curve to itself. By item 1 any such symmetry, being affine in $X$ with invertible coefficients, carries branch points of the colour projection to branch points. This one pairs the six zeros of $D$ into three pairs $\{z, 1/z\}$, given by the three roots of a cubic in $w$.

Over $\mathbb{C}$ the symmetry has four fixed points. They lie over $z = 1$ and $z = -1$, which are not branch points since $D(1) = 200$ and $D(-1) = 4$. Over $z = 1$ it fixes all three points of the fibre. Over $z = -1$ it acts by $X \mapsto -X$ on the roots of $X(X^2 + 1)$ and fixes only $X = 0$. An involution of a genus-one curve with four fixed points has a quotient of genus zero, by the Riemann–Hurwitz formula.

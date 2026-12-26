Everything follows from the splitting of $A$ along the two eigenlines of $\sigma$, as in the proof of [the left-projector proposition](#prop:weak-vertex-left-projector). The Hecke relation factors as $(\sigma - q)(\sigma + q^{-1}) = 0$, so with $[2]_q = q + q^{-1}$ the elements
$$
  P_+ = \frac{\sigma + q^{-1}}{[2]_q}, \qquad P_- = \frac{q - \sigma}{[2]_q}
$$
are complementary idempotents, $P_+ + P_- = 1$ and $P_+ P_- = 0$, with $\sigma P_+ = q\,P_+$ and $\sigma P_- = -q^{-1} P_-$. On these lines $\sigma^{-1}$ acts by the reciprocal scalars, $q^{-1}$ and $-q$.

*Part 1.* For $|q| > 1$ the left line is $P_+$, and $W$ acts as $\sigma^{-1}$ there and as $\sigma$ on $P_-$:
$$
  W \;=\; \sigma^{-1} P_+ + \sigma P_- \;=\; q^{-1} P_+ - q^{-1} P_- \;=\; q^{-1} J, \qquad J = P_+ - P_- .
$$
The chirality grading $J$ is itself a multiple of the symmetric crossing, and this step uses no Hecke relation, only the formulas for $P_\pm$:
$$
  J \;=\; \frac{(\sigma + q^{-1}) - (q - \sigma)}{[2]_q} \;=\; \frac{2\sigma - h}{[2]_q} \;=\; \frac{2}{[2]_q}\Bigl(\sigma - \frac h2\Bigr) \;=\; \frac{2}{[2]_q}\, C .
$$
Hence $W = \dfrac{2}{q\,[2]_q}\, C = \dfrac{2}{q^2 + 1}\, C$, since $q\,[2]_q = q^2 + 1$; the scalar $2/(q^2+1)$ is non-zero because $[2]_q \neq 0$ and $q \neq 0$. For $|q| \le 1$ the left line is $P_-$, so $W = \sigma P_+ + \sigma^{-1} P_- = q P_+ - q P_- = q J$, and the same computation gives $W = \dfrac{2q}{[2]_q}\, C = \dfrac{2q^2}{q^2+1}\, C$. The two scalars differ by the factor $q^2$, which is the whole difference between the two one-sided choices.

*Part 2.* First, $\sigma' = \sigma - h$ is a letter at $q^{-1}$, whose $h$-value is $h' = q^{-1} - q = -h$: expanding with $\sigma^2 = h\sigma + 1$,
$$
  \sigma'^2 = \sigma^2 - 2h\sigma + h^2 = -h\sigma + h^2 + 1 = -h(\sigma - h) + 1 = h'\sigma' + 1 .
$$
The eigenlines of $\sigma'$ are the same two lines, with eigenvalue $q^{-1}$ on $P_+$ and $-q$ on $P_-$. Since $|q| \neq 1$, exactly one of $|q|, |q^{-1}|$ exceeds $1$, so the eigenvalue of $\sigma'$ of modulus greater than $1$ sits on the line where $\sigma$ has the eigenvalue of modulus less than $1$: the left line of $\sigma'$ is the right line of $\sigma$, and the right line of $\sigma'$ is the left line of $\sigma$. Now compare the two weak vertices line by line. On the left line of $\sigma'$ (the right line of $\sigma$) the new vertex acts as $\sigma'^{-1} = \sigma$, which is what $W$ does there. On the right line of $\sigma'$ (the left line of $\sigma$) it acts as $\sigma' = \sigma^{-1}$, again what $W$ does there. Two elements that agree after multiplication by $P_L$ and by $P_R$ agree, because $P_L + P_R = 1$. The hypothesis $|q| \neq 1$ is needed because at $|q| = 1$ the left line is fixed by a convention that does not swap under $q \mapsto q^{-1}$.

*Part 3.* Adding the element $a\sigma + b$ and the image $\iota(a,b)$ of its coefficient pair,
$$
  \iota(a,b) + (a\sigma + b) \;=\; a(h - \sigma) + b + a\sigma + b \;=\; (a h + 2b)\cdot 1 .
$$
So $\iota(a,b) = -(a\sigma + b)$ exactly when $(ah + 2b)\cdot 1 = 0$, and since $1 \neq 0$ in the $K$-algebra $A$ and $K$ is a field, exactly when $ah + 2b = 0$. In that case $b = -a h/2$, so $a\sigma + b = a(\sigma - h/2) = a\,C$. For the even case, $\iota(a,b) - (a\sigma + b) = -2a\,\sigma + a h \cdot 1$; if $1$ and $\sigma$ are independent this vanishes only when $2a = 0$, that is $a = 0$, and conversely $a = 0$ makes $\iota$ act trivially. $\square$

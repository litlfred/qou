The map $\varphi$ turns an element into the functional "pair with it". Everything below comes from one principle: since $\varphi$ is a bijection, an element $a$ is known as soon as the numbers $\lambda(ab)$ are known for all $b$, and every functional is of the form $\lambda(a\,\cdot\,)$.

*Item 1.* The map $\varphi$ is $R$-linear, and bijective by definition of a Frobenius form. Over a field, $\dim A^* = \dim A$, so injectivity, which is non-degeneracy of the pairing, is enough. For the bimodule identity, test both sides on $b \in A$:
$$
\varphi(x\,a\,y)(b) = \lambda(x\,a\,y\,b), \qquad \bigl(x \cdot \varphi(a) \cdot y\bigr)(b) = \varphi(a)(y\,b\,x) = \lambda(a\,y\,b\,x).
$$
The two products differ only in where $x$ sits, and symmetry carries it round from the far left to the far right.

*Item 2.* First, $\psi(a) = \lambda(\,\cdot\,a)$ is a bijection as well. If $\lambda(ba) = 0$ for all $b$, then $f(a) = 0$ for every $f \in A^*$, because $f = \lambda(b\,\cdot\,)$ for some $b$; since $A$ is projective, its elements are separated by functionals, and $a = 0$. For surjectivity, take $f \in A^*$. The functional $f \circ \varphi^{-1}$ on $A^*$ is evaluation at some $a \in A$, because $A$ is finitely generated and projective and so equal to its double dual. Then $f(b) = \varphi(b)(a) = \lambda(ba)$.

So for each $a$ there is exactly one element $\nu(a)$ with $\lambda(ab) = \lambda(b\,\nu(a))$ for all $b$. Uniqueness makes $\nu$ linear and unital, and also multiplicative, since moving the factors of $aa'$ round one at a time gives
$$
\lambda(a\,a'\,b) = \lambda(a'\,b\,\nu(a)) = \lambda(b\,\nu(a)\,\nu(a')).
$$
It is injective because $\lambda(ab)$ determines $a$, and surjective because the functional $\lambda(\,\cdot\,c)$ is $\lambda(a\,\cdot\,)$ for some $a$, whence $\nu(a) = c$. Finally,
$$
\psi(x\,a\,\nu(y))(b) = \lambda(b\,x\,a\,\nu(y)) = \lambda(y\,b\,x\,a) = \psi(a)(y\,b\,x).
$$

*Item 3.* Let $\lambda'$ be a Frobenius form. There are $u$ and $v$ with $\lambda' = \lambda(u\,\cdot\,)$ and $\lambda = \lambda'(v\,\cdot\,)$. Then $\lambda(uv\,b) = \lambda(b)$ for all $b$, so $uv = 1$, and in the same way $\lambda'(vu\,b) = \lambda'(b)$ gives $vu = 1$. The unit $u$ is determined by $\lambda'$, as every element is by its functional. Conversely, for a unit $u$ the map $a \mapsto \lambda(ua\,\cdot\,)$ is multiplication by $u$ followed by $\varphi$, a composite of two bijections.

*Item 4.* By symmetry of $\lambda$, $\lambda(u\,b\,a) = \lambda(a\,u\,b)$. So $\lambda(u\,\cdot\,)$ is symmetric exactly when $\lambda(u\,a\,b) = \lambda(a\,u\,b)$ for all $a$ and $b$, that is, when $ua = au$ for all $a$.

*Item 5.* A symmetric Frobenius form gives an isomorphism of bimodules by item 1. Conversely, let $\theta \colon A \to A^*$ be one, and put $\lambda' = \theta(1)$. Since $\theta(a) = a \cdot \theta(1) = \theta(1) \cdot a$, evaluating at $b$ gives $\theta(a)(b) = \lambda'(ba) = \lambda'(ab)$. The first equality with the second says that $\lambda'$ is symmetric, and $\theta(a) = \lambda'(a\,\cdot\,)$ says that it is a Frobenius form. $\square$

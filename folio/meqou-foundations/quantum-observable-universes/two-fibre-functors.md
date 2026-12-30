*Let $R$ be a commutative ring and $\mathbf{C}$ an abelian $R$-linear symmetric monoidal category in which every object $X$ has a dual $X^{*}$. Let $\tau$ and $\tau'$ be faithful, exact, $R$-linear, symmetric monoidal functors from $\mathbf{C}$ to $R$-modules, with all $\tau(X)$ and $\tau'(X)$ finitely generated and projective. Let $I = \int^{X \in \mathbf{C}} \tau(X)^{\vee} \otimes_R \tau'(X)$. It is spanned by the symbols $t_X(\psi, x)$ with $\psi \in \tau(X)^{\vee}$ and $x \in \tau'(X)$, and has the product $t_X(\psi, x)\, t_Y(\phi, y) = t_{X \otimes Y}(\psi \otimes \phi, x \otimes y)$.*

1. ***(Local isomorphism.)*** *$I$ is a commutative $R$-algebra, and it is faithfully flat over $R$.*

2. ***(Universal property.)*** *For every $R$-algebra $B$, the algebra maps $I \to B$ correspond to the monoidal isomorphisms $\theta \colon \tau' \otimes_R B \cong \tau \otimes_R B$, by $f(t_X(\psi, x)) = (\psi \otimes 1)(\theta_X(x))$. In particular $\tau$ and $\tau'$ become isomorphic over the faithfully flat commutative $R$-algebra $I$.*

3. ***(Algebraically closed fields.)*** *If $R$ is an algebraically closed field, then $\tau$ and $\tau'$ are isomorphic as monoidal functors.*

This is Deligne's theorem \cite{deligne1990}. No size or finiteness condition is put on $\mathbf{C}$ in item 3.

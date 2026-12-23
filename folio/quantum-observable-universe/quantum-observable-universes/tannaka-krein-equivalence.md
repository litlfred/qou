*Let $R$ be a commutative ring and $\mathbf{C}$ an abelian $R$-linear monoidal category. Let $\tau$ be a faithful, exact, $R$-linear monoidal functor from $\mathbf{C}$ to $R$-modules, and let every $\tau(X)$ be finitely generated and projective. Let $H = \int^{X \in \mathbf{C}} \tau(X)^{\vee} \otimes_R \tau(X)$ be the coend, with the matrix coefficients $t_X(\psi, x)$ for $\psi \in \tau(X)^{\vee}$, $x \in \tau(X)$. It is an $R$-bialgebra, and it coacts on $\tau(X)$ by $\delta_X(x) = \sum_i e_i \otimes t_X(e^i, x)$ for a dual basis $(e_i, e^i)$.*

1. ***(Equivalence.)*** *The functor $X \mapsto (\tau(X), \delta_X)$ is a monoidal equivalence of $\mathbf{C}$ with the category of right $H$-comodules that are finitely generated and projective over $R$. Followed by the forgetful functor, it is $\tau$.*

2. ***(Universal property.)*** *Let a bialgebra $B$ over $R$ coact on all $\tau(X)$, naturally in $X$ and compatibly with the unit and with tensor products. Then there is exactly one bialgebra map $f \colon H \to B$ such that the coaction of $B$ on $\tau(X)$ is $(1 \otimes f)\, \delta_X$ for all $X$.*

3. ***(Antipode.)*** *If every object $X$ has a dual $X^{*}$, then $H$ is a Hopf algebra, with antipode $S\, t_X(\psi, x) = t_{X^{*}}(x, \psi)$, where $x$ and $\psi$ are read as elements of $\tau(X^{*})^{\vee}$ and $\tau(X^{*})$ through the duality of $\tau(X)$ and $\tau(X^{*})$.*

4. ***(Braiding.)*** *If $\mathbf{C}$ has a braiding $c$, then there is a form $r \colon H \otimes_R H \to R$, invertible for convolution, that makes $H$ coquasitriangular, and $c_{X,Y}(x \otimes y) = \sum y_{(0)} \otimes x_{(0)}\, r(x_{(1)}, y_{(1)})$.*

Over a field, where every finite-dimensional module is projective, item 1 is the reconstruction theorem of Saavedra Rivano and Deligne \cite{deligne1990}; the compact matrix case is due to Woronowicz \cite{woronowicz1988}, and the braided form is in Kassel \cite{kassel1995}. Here $R$ is any commutative ring.

*Let $R$ be a commutative ring, $q \in R$ a unit, $N \geq 1$, and $V = R^N$ with basis
$e_1, \dots, e_N$. Let $\sigma$ be the Jimbo braiding on $V \otimes V$ \cite{jimbo1986},*
$$
  \sigma(e_a \otimes e_a) = q\, e_a \otimes e_a, \qquad
  \sigma(e_b \otimes e_a) = e_a \otimes e_b, \qquad
  \sigma(e_a \otimes e_b) = e_b \otimes e_a + (q - q^{-1})\, e_a \otimes e_b \qquad (a < b),
$$
*and let $\sigma_i$ be $\sigma$ on the factors $i, i+1$ of a tensor power of $V$. Put*
$$
  \mathrm{Sym}^2_q V = \langle\, e_a \otimes e_a,\; q\, e_a \otimes e_b + e_b \otimes e_a \,\rangle_{a<b}, \qquad
  \Lambda^2_q V = \langle\, e_a \otimes e_b - q\, e_b \otimes e_a \,\rangle_{a<b},
$$
*and let $\Lambda^N_q V \subset V^{\otimes N}$ be the image of the $q$-antisymmetriser
$\sum_{w \in S_N} (-q^{-1})^{\ell(w)} \sigma_w$. At $q = 1$ these are the usual symmetric and exterior powers.
Let $C_2$ be the Casimir operator of $\mathfrak{sl}_N$ in the
normalisation $\mathrm{tr}(T^a T^b) = \tfrac12 \delta^{ab}$ and $C_F$ its value on $V$. If $q = x^N$ with $x \in R$, write
$q^{1/N} = x$ and $\sigma_i^{\mathfrak{sl}} = q^{-1/N} \sigma_i$.*

1. *If $q + q^{-1}$ is a unit, then $V \otimes V = \mathrm{Sym}^2_q V \oplus \Lambda^2_q V$, the spanning vectors
   above are bases, and the summands are the eigenspaces of $\sigma$ for $q$ and $-q^{-1}$.*
2. *Let $N$ and $2$ be units. At $q = 1$ the operator $C_2 - 2 C_F$ acts on $\mathrm{Sym}^2 V$ as $2 c_{\mathrm S}$ and on $\Lambda^2 V$ as
   $2 c_{\mathrm A}$, where $2 c_{\mathrm S} = 1 - \tfrac1N$ and $2 c_{\mathrm A} = -1 - \tfrac1N$. These are twice
   the one-gluon color factors $c_R = \tfrac12 (C_2(R) - 2 C_F)$.*
3. *Let $N$ be a unit and $q = x^N$. The operator $\sigma^{\mathfrak{sl}}$ acts on $\mathrm{Sym}^2_q V$ as $q^{2 c_{\mathrm S}} = x^{N-1}$ and on
   $\Lambda^2_q V$ as $-q^{2 c_{\mathrm A}} = -x^{-(N+1)}$. So the exponents of $\sigma$ itself are
   $2 c_R + \tfrac1N$.*
4. *Let $N$ and $2$ be units. Then $c_{\mathrm A} = -2\, c_{\mathrm S}$ in $R$ if and only if $N = 3$ in $R$.*
5. *For $c \in R$, the pure braid that takes $V$ once around $\Lambda^N_q V$, with every crossing equal to
   $c\,\sigma_i$, acts on $\Lambda^N_q V \otimes V$ as the scalar $c^{2N} q^2$, and as no other scalar. If $R$ is an
   ordered ring and $q = x^N$ with $x > 0$, then $c = q^{-1/N}$ is the only positive scalar for which it is the identity.*

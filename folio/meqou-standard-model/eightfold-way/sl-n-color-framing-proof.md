The braiding $\sigma$ belongs to $\mathfrak{gl}_N$. The $\mathfrak{u}_1$ part of $\mathfrak{gl}_N$ sees both channels of
$V \otimes V$ alike and shifts both exponents by $\tfrac1N$; dividing by $q^{1/N}$ takes the shift away. What fixes the
divisor is the color singlet $\Lambda^N_q V$: a singlet should not notice a strand that goes around it.

*Item 1.* Put $s_{ab} = q\, e_a \otimes e_b + e_b \otimes e_a$ and $t_{ab} = e_a \otimes e_b - q\, e_b \otimes e_a$ for
$a < b$. Then
$$
  \sigma(s_{ab}) = \bigl(1 + q(q - q^{-1})\bigr) e_a \otimes e_b + q\, e_b \otimes e_a = q\, s_{ab}, \qquad
  \sigma(t_{ab}) = e_b \otimes e_a - q^{-1} e_a \otimes e_b = -q^{-1} t_{ab}.
$$
Also $q\, s_{ab} + t_{ab} = (q^2 + 1)\, e_a \otimes e_b$ and $s_{ab} - q\, t_{ab} = (q^2 + 1)\, e_b \otimes e_a$, and
$q^2 + 1 = q\,(q + q^{-1})$ is a unit. So the $N^2$ vectors $e_a \otimes e_a$, $s_{ab}$, $t_{ab}$ generate the free
module $V \otimes V$ of rank $N^2$. A surjective endomorphism of a finitely generated module is bijective, so they are a
basis. In this basis $\sigma$ is diagonal with entries $q$ and $-q^{-1}$, whose difference $q + q^{-1}$ is a unit; so each
eigenspace is spanned by the basis vectors with that entry.

*Item 2.* The gluon exchange is the flip of the two color indices, minus its trace part. Let $E_{ab}$ be the elementary
operators and $X_{ab} = E_{ab} - \tfrac1N \delta_{ab}$, which is traceless. If $f$ is a traceless operator, then
$\mathrm{tr}(f X_{ab})$ is the coefficient of $E_{ba}$ in $f$, so $\sum_{a,b} \mathrm{tr}(f X_{ab})\, X_{ba} = f$. This says
that $\sum_{a,b} X_{ab} \otimes X_{ba}$ is the Casimir tensor of $\mathfrak{sl}_N$ for the form $\mathrm{tr}(xy)$. For
$\mathrm{tr}(T^a T^b) = \tfrac12 \delta^{ab}$ the Casimir is half of it: $2 C_2 = \sum_{a,b} X_{ab} X_{ba}$. On
$V$ and on $V \otimes V$, with $P$ the flip,
$$
  \sum_{a,b} X_{ab} X_{ba} = N - \tfrac1N, \qquad
  \sum_{a,b} X_{ab} \otimes X_{ba} = \sum_{a,b} E_{ab} \otimes E_{ba} - \tfrac2N + \tfrac{N}{N^2} = P - \tfrac1N .
$$
An element $X$ acts on $V \otimes V$ as $X \otimes 1 + 1 \otimes X$. So on $V \otimes V$
$$
  2 C_2 = 2\,\bigl(N - \tfrac1N\bigr) + 2\,\bigl(P - \tfrac1N\bigr), \qquad\text{that is}\qquad
  2\,(C_2 - 2 C_F) = 2\,\bigl(P - \tfrac1N\bigr).
$$
Halve this. The flip is $1$ on symmetric and $-1$ on antisymmetric tensors, which gives the two values.

*Item 3.* As $N \cdot 2 c_{\mathrm S} = N - 1$ and $N \cdot 2 c_{\mathrm A} = -(N + 1)$, the powers
$q^{2 c_{\mathrm S}} = x^{N-1}$ and $q^{2 c_{\mathrm A}} = x^{-(N+1)}$ are defined. By the eigenvalues found in item 1,
$\sigma^{\mathfrak{sl}}$ acts as $x^{-1} q = x^{N-1}$ on $\mathrm{Sym}^2_q V$ and as
$-x^{-1} q^{-1} = -x^{-(N+1)}$ on $\Lambda^2_q V$.

*Item 4.* After doubling, the equation $-1 - \tfrac1N = -2\,(1 - \tfrac1N)$ says $\tfrac3N = 1$, that is $N = 3$.

*Item 5.* Number the generators from $0$, put $m = N - 1$, and let
$Y_m = \sum_{w} (-q^{-1})^{\ell(w)} \sigma_w$ be the antisymmetriser of the first $N$ of $N + 1$ strands. The last strand
goes around the others by $L = \sigma_m \cdots \sigma_1 \sigma_0 \sigma_0 \sigma_1 \cdots \sigma_m$. The plan is to
express $Y_m L$ through $Y_m$ and the antisymmetriser $Y_{m+1}$ of all $N + 1$ strands, which acts as zero because $V$ has
only $N$ basis vectors.

Replace the two middle factors by $\sigma_0^2 = 1 + (q - q^{-1})\, \sigma_0$, then the next two, and so on:
$$
  L = 1 + (q - q^{-1}) \sum_{j=0}^{m} \sigma_m \cdots \sigma_{j+1}\, \sigma_j\, \sigma_{j+1} \cdots \sigma_m .
$$
By the braid relations the summand equals $\sigma_j \cdots \sigma_{m-1}\, \sigma_m\, \sigma_{m-1} \cdots \sigma_j$. Since
$Y_m \sigma_i = -q^{-1} Y_m$ for $i < m$, the first $m - j$ factors come out of $Y_m$ as a scalar:
$$
  Y_m\, \sigma_j \cdots \sigma_m \cdots \sigma_j = (-q^{-1})^{m-j}\; Y_m\, \sigma_m \sigma_{m-1} \cdots \sigma_j .
$$
Each permutation of $N + 1$ letters is, in one way and with lengths adding, a permutation of the first $N$ letters times
$1$ or a descending word $\sigma_m \cdots \sigma_j$. So
$Y_{m+1} = Y_m + \sum_j (-q^{-1})^{m-j+1}\, Y_m\, \sigma_m \cdots \sigma_j$. Together,
$$
  Y_m L = Y_m + (q - q^{-1})\, q\, (Y_m - Y_{m+1}) = q^2\, Y_m - (q^2 - 1)\, Y_{m+1} .
$$
On $V^{\otimes (N+1)}$ every basis tensor repeats a letter, and $Y_{m+1}$ kills it. To see this, exchange neighbouring letters until the two
equal ones are neighbours. Each exchange is $\sigma_i$ or $\sigma_i^{-1}$ applied to the tensor, and
$Y_{m+1} \sigma_i^{\pm 1} = (-q^{\mp 1})\, Y_{m+1}$, so it changes the value of $Y_{m+1}$ only by a unit. On a tensor with equal
letters at $i, i+1$ the generator $\sigma_i$ acts as $q$, and $Y_{m+1} = Y'(1 - q^{-1} \sigma_i)$ for some $Y'$, so the value is
$0$. The element $L$ commutes with $\sigma_0, \dots, \sigma_{m-1}$, because a strand that goes around all the others does not
see how they are braided; so it commutes with $Y_m$ and acts on the image
$\Lambda^N_q V \otimes V$ of $Y_m$ as $q^2$. The word $L$ has $2N$ letters, so with $c\,\sigma_i$ in place of $\sigma_i$ the
scalar is $c^{2N} q^2$.

No other scalar is possible: $Y_m$ applied to $e_N \otimes \cdots \otimes e_1 \otimes e_1$ has coefficient $1$ on this
tensor, because $\sigma_w$ permutes the letters of a strictly decreasing word without further terms. So
$r\, v = r'\, v$ on the image forces $r = r'$.

If $R$ is ordered and $c, x > 0$, then $c^{2N} q^2 = (c x)^{2N}$ with $c x > 0$, and a positive element whose $2N$-th
power is $1$ is $1$. So $c = x^{-1} = q^{-1/N}$. $\square$

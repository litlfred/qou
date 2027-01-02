*Let $R$ be a commutative ring. In a crossing let quanta of $m$ kinds pass, in a fixed order $1, \dots, m$. Write $x_a$ for a quantum of kind $a$ that leaves the one strand, $f_a$ for one that reaches the other, and $x^n = x_1^{n_1} \cdots x_m^{n_m}$, $f^n = f_1^{n_1} \cdots f_m^{n_m}$ for $n \in \mathbb{N}^m$. Suppose that the $x^n$ are a basis of an algebra, that the $f^n$ are one too, and that before the phase of the charges the crossing is $\sum_n c_n\, x^n \otimes f^n$ with $c_n \in R$ and $c_0 = 1$.*

*If the first strand is two strands side by side, let $D_a$ be the part in which one quantum of kind $a$ leaves the second of them, and nothing else leaves it. Suppose:*

1. *(Leibniz rule) $D_a(uv) = u\,D_a(v) + D_a(u)\,\sigma_a(v)$ for products $u$, $v$ of quanta of the kinds up to $a$, with a linear map $\sigma_a$. Here $D_a(1) = 0$, $D_a(x_a) = 1$ and $\sigma_a(x_a) = p_a\,x_a$, where $p_a$ is a unit that has a tile $f_{(a)}$.*
2. *(order) $D_a(x_b) = 0$ for $b < a$: a kind does not release a later one.*
3. *(hexagon) To cross two strands that lie side by side is to cross one after the other. For one quantum on the second strand this says, with $c_a$ for the weight of a single quantum of kind $a$,*
$$
  \sum_n c_n\; D_a(x^n) \otimes f^n \;=\; \sum_k c_k\,c_a\; x^k \otimes f^k f_a \qquad \text{for every } a .
$$

*Then for all $n$*
$$
  c_n \;=\; \prod_{a=1}^m \bigl((1 - p_a)\,c_a\bigr)^{n_a} f_{(a)}(n_a) ,
$$
*and the crossing is the ordered product over the kinds $a = 1, \dots, m$ of crossings in which only quanta of kind $a$ pass.*

The sums run over all $n$. Lean uses the equation of the coefficients of each $x^k \otimes f^n$, and it has the product formula for all $n$ with $n_a < N$, for every $N$.

So a model with several kinds of quanta in one factor is a model with several factors. Each factor has one kind, and [what is known for one kind](#prop:one-quantum-gives-five-tiles) applies to it: if the strands count this kind by a Leibniz rule with the parameter $p_a$, the factor is a product of powers times five tiles. The powers are a phase if $c_a$ and the factors of the twists are units.

**When a composite quantum is needed.** We say that no kind releases another one if each $D_a$ only takes one $x_a$ away from every monomial, with some coefficient, and is zero on the monomials without $x_a$. Then the hexagon gives, for $a < b$,
$$
  c_b\,c_a\; f_b f_a \;=\; s\; f_a f_b \qquad \text{with some } s \in R .
$$
So if $c_a$ and $c_b$ are units, the quanta can be reordered up to a factor. If they cannot, one kind has to release another, so it is composite. This is the case for $U_q(\mathfrak{sl}_k)$ with $k \ge 3$: the quanta of the neighbouring pairs $(1,2)$ and $(2,3)$ do not reorder up to a factor, and the pair $(1,3)$ is the composite kind.

**Where the conditions hold.** For $U_q(\mathfrak{sl}_k)$ the kinds are the pairs $i < j$, that is the positive roots, in a convex order. The ordered monomials are a basis, and the coproduct of a root vector contains, besides its two main terms, only products of earlier kinds on one side and of later kinds on the other \cite{angiono-yamane2014}. After the order is reversed if necessary, this is condition 2. The Leibniz rule for the kinds up to $a$ holds because in a convex order a product of several kinds up to $a$ has no part $x_a$. The same is true for every quantum group of finite type, if all $1 - p_a^n$ with $n \ge 1$ are units. For Nichols algebras of diagonal type with finitely many roots the coproduct and the ordered product have the same form, but the exponents $n_a$ may be bounded, and that case is not covered here. All this is cited and not in Lean. The ordered product for quantum groups is known \cite{kirillov-reshetikhin1990,levendorskii-soibelman1990}. The theorem turns the argument round. It starts from the hexagon and the order of the kinds, names no quantum group, and holds over every commutative ring in which the tiles exist.

**What is assumed.** The order of the kinds is a condition and not a consequence. We do not know a model that satisfies the hexagon with independent monomials and has no such order.

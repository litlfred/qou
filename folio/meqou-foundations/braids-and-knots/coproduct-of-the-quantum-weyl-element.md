In $SL_2$ the matrix that exchanges the two coordinates, up to a sign, acts on a tensor product factor by factor. For the quantum group this is not so. Lusztig's quantum Weyl element acts on a product as the product of its two actions, after a correction. The correction is the part of the R-matrix that is not diagonal. This is a known formula, and here we prove it over a commutative ring.

*Modules.* Let $R$ be a commutative ring and $q \in R^\times$. Let $[m] = q^{m-1} + q^{m-3} + \dots + q^{1-m}$ for $m \ge 0$, and $[-m] = -[m]$. We assume that $q - q^{-1}$ and all $[m]$ with $m \ge 1$ are units. A *weight module* is an $R$-module $M = \bigoplus_{p \in \mathbb{Z}} M_p$ with only finitely many $M_p \ne 0$, and with operators
$$
  E : M_p \to M_{p+2} , \qquad F : M_p \to M_{p-2} , \qquad E F - F E = [p] \ \text{ on } M_p .
$$
The operator $K$ is $q^p$ on $M_p$. The tensor product $M \otimes N$ of two weight modules is a weight module with
$$
  E \mapsto E \otimes K + 1 \otimes E , \qquad F \mapsto F \otimes 1 + K^{-1} \otimes F .
$$
Let $E^{(k)} = E^k / [k]!$ and $F^{(k)} = F^k / [k]!$, where $[k]! = [1] \cdots [k]$. *The quantum Weyl element* is the operator $T$ with
$$
  T\,v = \sum_{i - j + k = -p} (-1)^j\,q^{\,j - i k}\; E^{(i)} F^{(j)} E^{(k)}\,v \qquad (v \in M_p) ,
$$
where the sum is over all $i, j, k \ge 0$ \cite{lusztig1993}. It is finite, and $T$ maps $M_p$ to $M_{-p}$. We write $T_M$ for the operator on $M$. For three strands it gives [the colour swap](#prop:quantum-weyl-colour-swap-is-lusztig).

*For all weight modules $M$ and $N$*
$$
  T_{M \otimes N} = (T_M \otimes T_N) \cdot \sum_{k \ge 0} c_k\; E^k \otimes F^k , \qquad c_k = q^{\,k(k-1)/2}\, \frac{(q - q^{-1})^k}{[k]!} .
$$

*Example.* Let $M = N$ have the basis $x$, $y$ of weights $1$ and $-1$, with $F x = y$ and $E y = x$. Then $T x = -q\,y$ and $T y = x$. The formula gives $T (y \otimes x) = -q\; x \otimes y + (q - q^{-1})\,(-q)\; y \otimes x$, while $T (x \otimes y) = -q\; y \otimes x$.

*Several factors.* For $M_1 \otimes \dots \otimes M_n$ let $X_{i j}$, $i < j$, act as $E$ on $M_i$, as $K$ on the modules between $M_i$ and $M_j$, as $F$ on $M_j$, and as $1$ on the others. *Then*
$$
  T = (T_{M_1} \otimes \dots \otimes T_{M_n}) \cdot \prod_{j=2}^{n}\, \prod_{i=1}^{j-1}\, \sum_{k \ge 0} c_k\,X_{i j}^{\,k} ,
$$
*where the factors are in the order of increasing $j$ and, for equal $j$, of increasing $i$, from left to right.*

**Earlier work.** The formula for two factors is due to Kirillov and Reshetikhin \cite{kirillov-reshetikhin1990} and to Levendorskii and Soibelman \cite{levendorskii-soibelman1990}. It is also in Lusztig's book \cite[5.3.4]{lusztig1993}, with other conventions. The usual statements are for a generic $q$ or over formal power series. The formula over a commutative ring also follows from them, because every weight module is a sum of images of modules that are defined over $\mathbb{Z}[q^{\pm 1}]$; this is step 2 of the proof. In step 4 we compare two operators on highest weight vectors. Toledano Laredo \cite{toledano-laredo2000} does this in a similar proof, and he says that the idea is Feigin's.

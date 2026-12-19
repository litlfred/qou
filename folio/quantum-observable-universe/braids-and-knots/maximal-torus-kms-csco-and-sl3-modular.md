Let $R$ be a commutative ring with invertible :refterm[aether parameter]{#aether-parameter} $q \in R^\times$ ([aether parameter](#def:aether-parameter)) and Temperley--Lieb loop scalar $\delta := -(q + q^{-1}) \in R$ (Kauffman's sign: the vacuum loop value is $d = q + q^{-1} = -\delta$, closed by the sign-twisted cup) ([bar involution](#def:bar-involution), [Borromean character fibre](#thm:borromean-character-fibre)):

1. *Intrinsic KMS modular clock span and joint process-times-clock CSCO rank-two selection.* Every invertible rigid duality form $E \in \mathrm{GL}_n(R)$ ($n \ge 2$) on $\tau(V_1) \cong R^n$ defines the modular operator $M_E := E^{-1} E^{\mathsf{T}}$ and intrinsic KMS clock $U_* := E^{-\mathsf{T}} E = M_E^{-1}$ satisfying $U_*^{\mathsf{T}} E U_* = E$ identically \cite{woronowicz1987, bichon2003}. By degree-$n$ Cayley--Hamilton reduction, every two-strand tick $(U_* \otimes U_*)^m = U_*^m \otimes U_*^m$ ($m \in \mathbb{N}$) lies in the $R$-span of the $\tfrac{1}{2}n(n + 1)$ symmetrized tensor operators $\{U_*^i \otimes U_*^i\} \cup \{U_*^i \otimes U_*^j + U_*^j \otimes U_*^i : 0 \le i < j < n\}$ (and at $n = 3$ with $\mathrm{Tr}(M_E) = -s$, $W := U_* \otimes U_*$ satisfies the degree-five palindromic relation $W^5 = (s^2 + s - 1)W^4 + (s^3 + 2s^2 - 1)W^3 - (s^3 + 2s^2 - 1)W^2 - (s^2 + s - 1)W + I_9$). Combining $\mathrm{TL}_2(\delta)$ with $R[U_* \otimes U_*]$ inside $\mathrm{End}_R(R^n \otimes R^n)$ of rank $n^2$ leaves cleared rank deficit

$$
  2 n^2 - \bigl(2 + n(n + 1)\bigr) \;=\; (n - 2)(n + 1),
$$

which satisfies $(n - 2)(n + 1) \le 0$ for $n \ge 2$ if and only if $n = 2$ \cite{temperley-lieb1971}. At $n = 2$ on $E_{\mathrm{std}} = \bigl(\begin{smallmatrix} 0 & 1 \\ -q^{-1} & 0 \end{smallmatrix}\bigr)$, the triplet Krylov--Vandermonde determinant equals $\det V_3(q) = q^{-4}(q^2 - 1)^3(q^2 + 1) > 0$ over any strict linearly ordered ring with $q > 1$, the all-strand Gelfand--Tsetlin-times-clock sum satisfies $\sum_{k=0}^m (k + 1)\dim\mathrm{Mult}_k(m) = 2^m$ for every $m \in \mathbb{N}$, and $\det(U_* - I_2) = (q + 1)^2 q^{-1} > 0$ excludes any nonzero Reeb-neutral vector on $\tau(V_1)$.

2. *Division-free $\mathrm{SL}_3(\mathbb{Z}[q, q^{-1}])$ companion independence witness and $n = 3$ Reeb neutral vector.* Over $R$, the unimodular companion form and its division-free inverse

$$
  E \;=\; \begin{pmatrix} 0 & 1 & 0 \\ 0 & 0 & 1 \\ 1 & 0 & q + q^{-1} \end{pmatrix},
  \qquad
  E^{-1} \;=\; \begin{pmatrix} 0 & -(q + q^{-1}) & 1 \\ 1 & 0 & 0 \\ 0 & 1 & 0 \end{pmatrix}
$$

satisfy $\det(E) = 1$, $\mathrm{Tr}(E^{-1} E^{\mathsf{T}}) = -(q + q^{-1})$, planar snake rigidity, quadratic Hecke and chirality relations for $\beta_E = q\,\mathrm{id} + e$, three-strand Temperley--Lieb and Yang--Baxter equations on $(R^3)^{\otimes 3}$, Fibonacci simple-dimension growth $d_{k+2} = 3 d_{k+1} - d_k = F_{2k+2}$ \cite{bichon-derijdt-vaes2006, etingof-gelaki-nikshych-ostrik2015-tensor-categories}, and modular characteristic factorization $\det(x I_3 - M_E) = (x - 1)\bigl(x^2 + (q + q^{-1} + 1)x + 1\bigr)$ with nonzero Reeb-neutral fundamental vector $v_0 = (1, 1, 1)^{\mathsf{T}}$ satisfying $U_* v_0 = v_0$.

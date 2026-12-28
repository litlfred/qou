Let $R$ be a commutative ring with invertible :refterm[aether deformation parameter]{#aether-parameter} $q \in R^\times$ ([aether deformation parameter](#def:aether-parameter)) and Temperley--Lieb loop scalar $\delta := -(q + q^{-1}) \in R$ ([bar involution](#def:bar-involution), [Borromean character fibre](#thm:borromean-character-fibre)):

1. *Intrinsic KMS modular clock span and joint process-times-clock CSCO rank-two selection.* Every invertible rigid duality form $E \in \mathrm{GL}_n(R)$ ($n \ge 2$) on $\tau(V_1) \cong R^n$ defines the modular operator $M_E := E^{-1} E^{\mathsf{T}}$ and intrinsic KMS clock $U_* := E^{-\mathsf{T}} E = M_E^{-1}$ satisfying $U_*^{\mathsf{T}} E U_* = E$ identically \cite{woronowicz1987, bichon2003}. At $n = 2$ and $n = 3$, for any operator $U \in \mathrm{End}_R(R^n)$ (Jordan blocks allowed) and every $m \in \mathbb{N}$, the two-strand tick $(U \otimes U)^m = U^m \otimes U^m$ lies in the $R$-span of the $\tfrac{1}{2}n(n + 1)$ symmetrized tensor operators $\{U^i \otimes U^i\} \cup \{U^i \otimes U^j + U^j \otimes U^i : 0 \le i < j < n\}$; for general $n$ the index set of this family has exactly $\tfrac{1}{2}n(n + 1)$ elements. At $n = 3$, for every invertible $E$ with $\mathrm{Tr}(M_E) = -s$, $W := U_* \otimes U_*$ satisfies the degree-five palindromic relation $W^5 = (s^2 + s - 1)W^4 + (s^3 + 2s^2 - 1)W^3 - (s^3 + 2s^2 - 1)W^2 - (s^2 + s - 1)W + I_9$. Counting one scalar on $\tau(\mathbb{1})$ and the $\tfrac{1}{2}n(n + 1)$ symmetrized directions on $\tau(V_2)$ against the rank $n^2$ of $R^n \otimes R^n$ gives the cleared deficit

$$
  2 n^2 - \bigl(2 + n(n + 1)\bigr) \;=\; (n - 2)(n + 1),
$$

and for $n \ge 2$ the count $n^2 \le 1 + \tfrac{1}{2}n(n + 1)$ holds if and only if $n = 2$ \cite{temperley-lieb1971}. At $n = 2$ on $E_{\mathrm{std}} = \bigl(\begin{smallmatrix} 0 & 1 \\ -q^{-1} & 0 \end{smallmatrix}\bigr)$, $U_* = \mathrm{diag}(-q^{-1}, -q)$, and over any strict linearly ordered ring with $q > 1$ the triplet Krylov--Vandermonde determinant is $\det V_3(q) = q^{-4}(q^2 - 1)^3(q^2 + 1) > 0$ and $\det(U_* - I_2) = (q + 1)^2 q^{-1} > 0$, so $U_* v = v$ on $R^2$ forces $v = 0$. The branching numbers $\mathrm{Mult}_k(m)$ defined by $\mathrm{Mult}_0(0) = 1$, $\mathrm{Mult}_k(0) = 0$ for $k > 0$, $\mathrm{Mult}_0(m + 1) = \mathrm{Mult}_1(m)$ and $\mathrm{Mult}_{k+1}(m + 1) = \mathrm{Mult}_k(m) + \mathrm{Mult}_{k+2}(m)$ satisfy $\sum_{k=0}^m (k + 1)\,\mathrm{Mult}_k(m) = 2^m$ for every $m \in \mathbb{N}$.

2. *Division-free $\mathrm{SL}_3(\mathbb{Z}[q, q^{-1}])$ companion independence witness and $n = 3$ Reeb neutral vector.* Over $R$, the unimodular companion form and its division-free inverse

$$
  E \;=\; \begin{pmatrix} 0 & 1 & 0 \\ 0 & 0 & 1 \\ 1 & 0 & q + q^{-1} \end{pmatrix},
  \qquad
  E^{-1} \;=\; \begin{pmatrix} 0 & -(q + q^{-1}) & 1 \\ 1 & 0 & 0 \\ 0 & 1 & 0 \end{pmatrix}
$$

satisfy $\det(E) = 1$, $\mathrm{Tr}(E^{-1} E^{\mathsf{T}}) = -(q + q^{-1})$, planar snake rigidity, quadratic Hecke and chirality relations for $\beta_E = q\,\mathrm{id} + e$, and three-strand Temperley--Lieb and Yang--Baxter equations on $(R^3)^{\otimes 3}$; and modular characteristic factorization $\det(x I_3 - M_E) = (x - 1)\bigl(x^2 + (q + q^{-1} + 1)x + 1\bigr)$ with Reeb-neutral fundamental vector $v_0 = (1, 1, 1)^{\mathsf{T}}$ (nonzero when $R \neq 0$) satisfying $U_* v_0 = v_0$. The sequence $d_k := F_{2k+2}$ ($1, 3, 8, 21, 55, \dots$), the dimensions expected for the simple objects of a rank-three fibre functor \cite{bichon-derijdt-vaes2006, etingof-gelaki-nikshych-ostrik2015-tensor-categories}, satisfies $d_{k+2} = 3 d_{k+1} - d_k$; this is a recurrence of integers and is not derived here from $E$.

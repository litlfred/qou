**Proof.** Each $\sigma_i$ has two eigenvalues, $q$ and $-q^{-1}$, so it splits
the algebra into a symmetric and an antisymmetric part by a pair of
complementary idempotents. Because the three elements commute, these three
splittings can be made at once, and the eight ways of choosing a side for each
element give eight pieces that are again complementary idempotents. Items 2
and 3 are this observation; item 1 says why the three elements commute in
$B_6$, and item 4 is a count on a two-strand braid.

(1) $\sigma_i$ exchanges strands $i$ and $i+1$, so $\sigma_1, \sigma_3, \sigma_5$
act on $\{1,2\}$, $\{3,4\}$, $\{5,6\}$. These sets are pairwise disjoint and
their union is $\{1, \dots, 6\}$. Generators whose indices differ by at least
$2$ commute in the braid group, which is why the triple is far-commuting.

(2) For one $\sigma$ satisfying $\sigma^2 = (q - q^{-1})\sigma + 1$, put
$e^s = (\sigma + q^{-1})/[2]_q$ and $e^a = (q - \sigma)/[2]_q$; these make
sense because $[2]_q$ is invertible. Their sum is
$(q + q^{-1})/[2]_q = 1$. Their product is
$-[2]_q^{-2}(\sigma - q)(\sigma + q^{-1}) =
-[2]_q^{-2}\bigl(\sigma^2 - (q - q^{-1})\sigma - 1\bigr) = 0$, by the Hecke
relation. From $e^s + e^a = 1$ and $e^s e^a = 0$ it follows that
$e^s = e^s(e^s + e^a) = (e^s)^2$, and likewise for $e^a$. Now take the three
commuting elements. A product of commuting idempotents is idempotent, so each
$E(\epsilon_1, \epsilon_2, \epsilon_3)$ is idempotent. Two different patterns
differ in some slot $j$, and the product of the two $E$'s then contains the
factor $e^s(\sigma_{2j-1})e^a(\sigma_{2j-1}) = 0$, so they are orthogonal.
Expanding $\prod_{j}\bigl(e^s(\sigma_{2j-1}) + e^a(\sigma_{2j-1})\bigr) = 1$
gives the sum of all eight patterns, so the sum is $1$.

(3) Subtract $E(s,s,s)$ and $E(a,a,a)$ from both sides of the sum in (2).

(4) In $B_2$ the generator $\sigma$ induces the transposition of the two
endpoints, so $\sigma^{2k}$ induces the identity. The components of a braid
closure are the cycles of the induced permutation, so the closure has two
components. The writhe is the exponent sum, $2k$.

All four items are checked in Lean over a commutative ring with $q$ and
$[2]_q$ invertible (`QOU.BraidsAndKnots.hoefsmit_ew_cell_content`; item 4 via
`carrier_powers_closure_invariants`). The tableau multiplicities recorded after
the statement are computed, not proved, and are not part of the theorem.
$\square$

*Let $R$ be a commutative ring, $q \in R$ a unit and $h = q - q^{-1}$. Let $\check R$ act on $R^2 \otimes R^2$ by $\check R(e_ie_i) = q\,e_ie_i$, $\check R(e_1e_2) = e_2e_1$ and $\check R(e_2e_1) = e_1e_2 + h\,e_2e_1$. For an endomorphism $K \in \mathrm{End}_R(R^2)$ with components $(K_{ij})_{i,j \in \{1,2\}}$ on $(e_1, e_2)$, let $P_K(M) = (\mathrm{id} \otimes \operatorname{tr})\bigl((1 \otimes K)M\bigr)$ be the weighted partial trace over the second strand, and $P'_K$ the same over the first strand.*

*(a) If $P_K(\check R) = z\,P_K(1)$ for some $z \in R$, then $K$ is diagonal,*
$$
  K_{11} = q^2 K_{22} \qquad\text{and}\qquad \bigl(z\,(q^2 + 1) - q^3\bigr)K_{11} = 0 .
$$
*If $q^2 + 1$ is a unit, then every $K = \mathrm{diag}(a, q^{-2}a)$ satisfies the condition, with $z = q^3/(q^2+1)$.*

*(b) If $P'_K(\check R) = z'\,P'_K(1)$, then $K$ is diagonal and $K_{22} = q^2 K_{11}$. If the conditions of (a) and (b) both hold, then $(q^4 - 1)K_{11} = 0$.*

*(c) Let $K = \mathrm{diag}(k_1, k_2)$ with $k_1 = q^2k_2$. Moving one strand from the second line to the first multiplies the eigenvalue $k_1^a k_2^b$ of $K^{\otimes n}$, $n = a + b$, by $q^2$, for every $n$.*

The condition in (a) says that closing an added strand on the right gives a scalar. This is the step that gives the trace $\operatorname{Tr}(K^{\otimes n}\,\cdot)$ its Markov property. For this $\check R$ it leaves only $K = \mathrm{diag}(q, q^{-1})$, up to a common factor. [The ring-level Markov trace](#meqou-foundations:thm:markov-trace-ring-level) uses the same weights with the two lines in the other order. The trace on the Hecke algebra alone does not see that order, because $\mathrm{diag}(q^{-1}, q)$ gives the same values. The [down quark](#def:down-quark) sits on the first line and the up quark on the second. The proton and the neutron differ by one such strand, so by (c) their weights differ by the factor $q^2$, however many further strands are present. The statement does not say what mass this factor gives.

Let $R$ be a commutative ring with a unit $q$, and let $V$ have basis $u, d$. Let $\sigma$ be the crossing of two strands in the :refterm[Hecke algebra]{#hecke-algebra}, and put $[2] = q + q^{-1}$ and $e = q - \sigma$. As a module of the isospin quantum group $V^{*} \cong V$, so $V \otimes V^{*}$ is written on two strands $V \otimes V$. Its singlet is spanned by $s = q\,u \otimes d - d \otimes u$. The *triplet* is the part complementary to $s$, with charges $+1, 0, -1$.

1. **Existence.** There is a map $\Phi \colon (V \otimes V) \otimes V \to V$ that commutes with raising and lowering, conserves charge and vanishes on $s \otimes V$. So $\Phi$ is a map from the triplet and a strand to a strand. It changes the letter of the strand:
   $$
     \Phi(uu \otimes d) = -q(q^2 + 1)\,u, \qquad \Phi(dd \otimes u) = (q^2 + 1)\,d .
   $$
2. **Uniqueness.** Every map with the properties in item 1 is a multiple of $\Phi$.
3. **Singlets do not couple.** If $q^2 + 1$ is not a zero divisor, every charge-conserving functional on $V \otimes V$ that vanishes on $s$ and on the image of raising is zero. So there is no such map from the triplet to a singlet.
4. **A crossing is a scalar minus one exchange.** With $X = [2]\,e - 1$,
   $$
     [2]\,\sigma = q^2 - X, \qquad [2]\,\sigma^{-1} = q^{-2} - X .
   $$
5. **A word is neutral.** The word $\sigma^4$ commutes with everything that commutes with $\sigma$, in particular with the total charge. It is the scalar $q^4$ on the triplet and $q^{-4}$ on the singlet, and it is the identity when $q^2 = 1$.

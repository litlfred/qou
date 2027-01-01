Let $R$ be a commutative ring with a unit $q$, and let $V$ have basis $u, d$. Let $\sigma$ be the crossing of two strands in the :refterm[Hecke algebra]{#meqou-annexes:hecke-algebra}, and put $[2] = q + q^{-1}$ and $e = q - \sigma$. As a module of the isospin quantum group $V^{*} \cong V$, so $V \otimes V^{*}$ is written on two strands $V \otimes V$. The crossing acts by $uu \mapsto q\,uu$, $ud \mapsto du$, $du \mapsto ud + (q - q^{-1})\,du$, $dd \mapsto q\,dd$. The *singlet* is spanned by $s = q\,ud - du$, with $\sigma s = -q^{-1}s$. The *triplet* is the kernel of $q - \sigma$. It is spanned by $uu$, $ud + q\,du$ and $dd$, of charges $+1, 0, -1$. When $[2]$ is a unit, $V \otimes V$ is the sum of the two.

1. **Existence.** There is a map $\Phi \colon (V \otimes V) \otimes V \to V$ that commutes with raising and lowering, conserves charge and vanishes on $s \otimes V$. So $\Phi$ is defined on $V \otimes V$ modulo $s$, and in particular on the triplet. When $q^2 + 1 \ne 0$ it changes the letter of the strand:
   $$
     \Phi(uu \otimes d) = -q(q^2 + 1)\,u, \qquad \Phi(dd \otimes u) = (q^2 + 1)\,d .
   $$
2. **Uniqueness.** Every map with the properties in item 1 is a multiple of $\Phi$.
3. **Singlets do not couple.** If $q^2 + 1$ is not a zero divisor, every charge-conserving functional on $V \otimes V$ that vanishes on $s$ and on the image of raising is zero. So no such map takes $V \otimes V$ modulo $s$ to a singlet.
4. **The two crossings contain the same $X$.** With $X = [2]\,e - 1$,
   $$
     [2]\,\sigma = q^2 - X, \qquad [2]\,\sigma^{-1} = q^{-2} - X .
   $$
   $X$ is $-1$ on the triplet and $[2]^2 - 1$ on the singlet. That $X$ is the exchange of one triplet between the strands is a reading, not proved here.
5. **A word is neutral.** The word $\sigma^4$ commutes with everything that commutes with $\sigma$, in particular with the total charge. It is the scalar $q^4$ on the triplet and $q^{-4}$ on the singlet, and it is the identity when $q^2 = 1$.

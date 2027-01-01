The idea is that charge conservation leaves six numbers to choose, and symmetry ties all six to one of them.

*The crossing.* Substitution gives $\sigma^2 = (q - q^{-1})\sigma + 1$ and $\sigma s = -q^{-1}s$, and $\sigma$ commutes with raising and lowering. For a state $f$ with coefficients $f_{ud}$ and $f_{du}$, the equation $\sigma f = qf$ says $f_{du} = q f_{ud}$ and nothing else. So the kernel of $q - \sigma$ has the three spanning states given. The state $f - c\,s$ lies in this kernel exactly when $q\,[2]\,c = q f_{ud} - f_{du}$. When $[2]$ is a unit there is one such $c$, so $V \otimes V$ is the sum of the triplet and the singlet.

*Items 1 and 2.* A map that conserves charge sends $uud, udu, duu$ to multiples of $u$, sends $ddu, dud, udd$ to multiples of $d$, and kills $uuu$ and $ddd$. Let $c$ be the coefficient at $udu$.

- Vanishing on $s \otimes u$ gives the coefficient $qc$ at $duu$.
- Lowering $uuu$ gives $q^2\,duu + q\,udu + uud$. The map kills $uuu$, so it kills this sum, and the coefficient at $uud$ is $-q(q^2 + 1)c$.
- Raising $udd$, $dud$ and $ddu$ gives combinations of the three states already treated. Commuting with raising then gives the coefficients $-q^2c$, $-q^3c$ and $(q^2 + 1)c$.

So the map is determined by $c$, which is item 2. For item 1, take $c = 1$. The map defined by these six coefficients commutes with raising and lowering and vanishes on $s \otimes V$, by substitution and $q\,q^{-1} = 1$. The coefficients at $uud$ and $ddu$ are the two values displayed.

*Item 3.* A charge-conserving functional is determined by its values $a$ at $ud$ and $b$ at $du$. Raising $dd$ gives $ud + q\,du$, so $a + qb = 0$. Vanishing on $s$ gives $qa - b = 0$. Together $(q^2 + 1)a = 0$, so $a = 0$ and then $b = 0$.

*Item 4.* Since $[2]\,q = q^2 + 1$, one has $[2]\,\sigma = [2]\,q - [2]\,e = q^2 + 1 - (X + 1) = q^2 - X$. For the inverse, $\sigma^{-1} = \sigma - (q - q^{-1})$ and $[2](q - q^{-1}) = q^2 - q^{-2}$. The two crossings differ only in the scalar. The values of $X$ follow from $e = 0$ on the triplet and $e = [2]$ on the singlet.

*Item 5.* What commutes with $\sigma$ commutes with its powers. The crossing keeps the number of strands in the state $d$, so it commutes with the charge. It is $q$ on the triplet by definition and $-q^{-1}$ on $s$, so four powers give $q^4$ and $q^{-4}$. When $q^2 = 1$ the Hecke relation reads $\sigma^2 = 1$. $\square$

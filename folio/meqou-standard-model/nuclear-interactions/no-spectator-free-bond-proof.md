A bond with the values $\beta[2]$ and $0$ is a direction in space. Two bonds have a sum whose values tell the angle between the directions. So the conditions put three directions at equal angles, and the neighbours say what the angle is. Three directions in space cannot be at equal angles wider than $120$ degrees. For $q \neq 1$ the neighbours ask for more.

*Item 1.* Write $B_{ij} = t + x\sigma_1 + y\sigma_2 + z\sigma_3$ and $v_{ij} = (x, y, z)$. By *(one bond)* every $B_{ij}$ has $2t = \beta[2]$ and $|v_{ij}|^2 = t^2$.

*Two bonds.* The product of the values of $B + B'$ is $4t^2 - |v + v'|^2 = 2t^2 - 2\,v\cdot v'$. So two sums have the same values exactly when the products $v \cdot v'$ agree. Call $c = v_{12} \cdot v_{23}$.

*The third bond.* The condition on two bonds is used three times. The first and the third time we also use $v_{34} = v_{12}$, from *(ends)*. The condition on $ij$ and $ik$ is not needed.

- Bonds $13$ and $34$ compare with bonds $12$ and $23$, so $v_{13} \cdot v_{12} = c$.
- Bonds $12$ and $24$ compare with bonds $12$ and $23$, so $v_{12} \cdot v_{24} = c$.
- Bonds $13$ and $23$ compare with bonds $24$ and $34$, so $v_{13} \cdot v_{23} = v_{24} \cdot v_{12} = c$.

So $v_{12}$, $v_{23}$ and $v_{13}$ have the same length, and the same product $c$ in pairs. The fourth nucleon was needed to compare, and is gone from the result.

*The angle.* By *(neighbours)*, $2t^2 - 2c = \beta^2([2]^2 - 1)$. With $4t^2 = \beta^2[2]^2$ this gives
$$
  4\,|v_{12} + v_{23} + v_{13}|^2 = 12t^2 + 24c = 3\beta^2\,(4 - [2]^2) .
$$
The left side is a sum of squares, so it is not negative, and $\beta^2 > 0$. Hence $[2]^2 \le 4$. But $[2]^2 - 4 = (q + p)^2 - 4qp = (q - p)^2 \ge 0$. So $q = p$, and then $q^2 = 1$. As $q > 0$, $q = 1$.

*Item 2.* At $q = 1$ the three directions are in one plane at $120$ degrees. Let $r^2 = 3$ and take $t = 2$ for every bond, with the vectors $(2, 0, 0)$ for $12$ and $34$, $(-1, r, 0)$ for $23$ and $14$, and $(-1, -r, 0)$ for $13$ and $24$. Each has length squared $4 = t^2$. Two bonds that share a strand have different vectors of the three, and any two different ones have the product $-2$. So the sum of two such bonds always has the product of values $2 \cdot 4 + 2 \cdot 2 = 12$, which is $\beta^2([2]^2 - 1) = 4 \cdot 3$.

*Item 3.* On the basis, $U_1U_2U_1 a = [2]\,U_1 b = [2]\,a = U_1 a$ and $U_1U_2U_1 b = U_1 U_2 a = U_1 b$. Exchanging $a$ and $b$ gives the other relation. The sum $S$ sends $a$ to $[2]\,a + b$ and $b$ to $a + [2]\,b$. So $(S - [2])^2 = 1$, which is the last formula. $\square$

The idea is to multiply out and sort by spin operators. The particle does not commute with itself, and the spin strand does not either; the two failures are matched so that they cancel, and the constant $1$ is what makes the last one cancel.

*The square of the symbol.* The particle commutes with the spin strand, so in each product the particle part and the spin part separate. The terms with $E^2$ and $F^2$ vanish, and

$$
  \mathcal{A}^2 = h^2 + 4\,fe\,EF + 4\,ef\,FE + 2\,[h, f]\,E - 2\,[h, e]\,F .
$$

The signs in the last two terms come from $HE = -EH$ and $HF = -FH$: the weight operator anticommutes with the raising and lowering operators, so the symmetric product of $h$ and $f$ becomes their commutator. By the relations of the particle these terms are $-4fE - 4eF$. In the middle terms replace $ef$ by $fe + h$ in one half and $fe$ by $ef - h$ in the other. Since $EF + FE = 1$ and $EF - FE = H$, this gives $2ef + 2fe - 2hH$. Altogether

$$
  \mathcal{A}^2 = K - 2\,(hH + 2fE + 2eF) = K - 2\mathcal{A} .
$$

So the symbol fails to square to the Casimir by exactly twice itself, and completing the square repairs it: $(\mathcal{A} + 1)^2 = \mathcal{A}^2 + 2\mathcal{A} + 1 = K + 1$. This is item 1.

*The family.* With a weight $w$ on the horizontal part and a constant $s$ the same computation gives

$$
  \mathcal{D}_{w,s}^2 = z + 2(s - w^2)\,hH + 4w(s - 1)\,(fE + eF), \qquad z = h^2 + 4w^2 fe + 2w^2 h + s^2 .
$$

The element $z$ commutes with the spin strand, so if the square does, the remaining part $aH + bE + cF$ does too, where $a = 2(s - w^2)h$, $b = 4w(s-1)f$ and $c = 4w(s-1)e$. Commuting with $E$ gives $2aE = cH$. Multiplying on the right by $E$ gives $cE = 0$, because $E^2 = 0$ and $HE = E$; then $c = c\,(EF + FE) = 0$. Commuting with $F$ gives $b = 0$ in the same way. What is left is $2aE = 0$, hence $2a = 0$. These are the three equations of item 2: a square that acts on the particle alone leaves no room for another constant.

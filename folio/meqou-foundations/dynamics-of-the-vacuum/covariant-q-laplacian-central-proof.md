The relation $K E K^{-1} = q^2 E$ says that moving $E$ past $K$ costs a factor $q^2$, and $K F K^{-1} = q^{-2} F$ says that moving $F$ past $K$ costs $q^{-2}$. In $FE$ the two costs cancel, so $FE$ commutes with $K$ and with $K^{-1}$; the other two terms of $\Delta_q$ are $K$ and $K^{-1}$ themselves. So $\Delta_q$ commutes with $K^{\pm 1}$.

For $E$, compute $E\,\Delta_q - \Delta_q\,E$. The commutator relation gives $(q - q^{-1})^2\,EFE = (q - q^{-1})^2\,FEE + (q - q^{-1})(K - K^{-1})E$, so the $FEE$ terms cancel and
$$
  E\,\Delta_q - \Delta_q\,E = (q - q^{-1})(K - K^{-1})E + q\,(EK - KE) + q^{-1}(EK^{-1} - K^{-1}E).
$$
Now write every term with $E$ in a fixed place, using $KE = q^2 EK$ and $EK^{-1} = q^2 K^{-1}E$. The coefficient of $EK$ becomes $(q - q^{-1})q^2 + q - q\cdot q^2 = q - q^{-1}q^2 = 0$, and the coefficient of $K^{-1}E$ becomes $-(q - q^{-1}) + q^{-1}q^2 - q^{-1} = 0$; both vanish because $q q^{-1} = 1$. This is why the weights in front of $K$ and $K^{-1}$ must be $q$ and $q^{-1}$. The computation for $F$ is the mirror image, using $KF = q^{-2} FK$ and $K^{-1}F = q^2 FK^{-1}$.

The last statement is general algebra: the elements commuting with a fixed set form a subalgebra, the centraliser, and $\Delta_q$ is a polynomial in $E, F, K, K^{-1}$.

**The Temperley–Lieb relations.** On two neighbouring factors $e_k$ has rank one. Its image is spanned by the $q$-singlet $s = e_- \otimes e_+ - q\, e_+ \otimes e_-$, and $e_k v = \varphi(v)\, s$, where $\varphi$ is the linear form with $\varphi(e_- \otimes e_+) = q^{-1}$, $\varphi(e_+ \otimes e_-) = -1$ and zero on the other two basis vectors. Hence $e_k^2 = \varphi(s)\, e_k$, and $\varphi(s) = q^{-1} + q$ is the loop weight.

For $e_k e_{k+1} e_k$ follow the third factor. Place a singlet on the factors $1, 2$ and a vector $v$ on factor $3$, and apply $\varphi$ to the factors $2, 3$. For $v = e_+$ only the term $-q\, e_+ \otimes e_- \otimes e_+$ of $s \otimes v$ contributes, and it gives $-q \cdot q^{-1}\, e_+ = -e_+$. For $v = e_-$ only $e_- \otimes e_+ \otimes e_-$ contributes, and it gives $-e_-$. So $v$ is moved to factor $1$ with the sign $-1$. The same computation from the other side gives the sign $-1$ again, and the two signs cancel: $e_k e_{k+1} e_k = e_k$. Exchanging left and right gives $e_{k+1} e_k e_{k+1} = e_{k+1}$. Generators at distance at least two act on different factors and commute.

**One bond.** The sum $\sigma^x \sigma^x + \sigma^y \sigma^y$ is zero on $e_+ \otimes e_+$ and $e_- \otimes e_-$, where the two terms are opposite because $\iota^2 = -1$. On $e_+ \otimes e_-$ and $e_- \otimes e_+$ they are equal, so the sum is twice the exchange. The exchange coefficient of $-2e_k$ is also $2$. It remains to compare diagonal entries. On $e_\pm \otimes e_\pm$ the operator $\Delta \sigma^z \sigma^z - \Delta$ is zero, as is $e_k$. On $e_+ \otimes e_-$ it is $-2\Delta$, and

$$
  -2\Delta - 2\eta = -(q + q^{-1}) - (q - q^{-1}) = -2q ,
$$

while on $e_- \otimes e_+$ the sign of $\eta$ changes and the result is $-2q^{-1}$. These are the diagonal entries of $-2e_k$, so

$$
  -2 e_k = \sigma^x_k \sigma^x_{k+1} + \sigma^y_k \sigma^y_{k+1} + \Delta\, \sigma^z_k \sigma^z_{k+1} - \Delta - \eta\,(\sigma^z_k - \sigma^z_{k+1}) .
$$

The last term is there because $e_k$ treats $e_+ \otimes e_-$ and $e_- \otimes e_+$ differently, with weights $q$ and $q^{-1}$.

**The chain.** Sum over $k$. The constants add to $\Delta (N-1)$. In $\sum_k (\sigma^z_k - \sigma^z_{k+1})$ every inner site occurs once with each sign, so only the two ends remain. This is item 2.

**The symmetry.** By construction $e_k = q - \check R_k$, where $\check R_k$ is the Jimbo braiding on the factors $k, k+1$. The braiding [commutes with the coproducts](#prop:jimbo-braiding-commutes-with-coproducts) of $E$, $F$ and $K$, and so do the scalars. Hence every $e_k$ commutes with them, and by item 2 the operator $H_{\mathrm{XXZ}} - \eta(\sigma^z_1 - \sigma^z_N) = -2\sum_k e_k + \Delta(N-1)$ does too. The boundary term cannot be left out, because $\sum_k e_k$ is what commutes with $E$ and $F$. $\square$

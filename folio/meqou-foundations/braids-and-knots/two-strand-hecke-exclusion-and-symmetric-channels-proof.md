In basis coordinates, $(\sigma f)_{kl}$ equals $q\,f_{kk}$ for $k = l$, $f_{lk} + (q - q^{-1}) f_{kl}$ for $k < l$, and $f_{lk}$ for $k > l$.

*Item 1.* Splitting by trichotomy ($k < l$, $k = l$, $k > l$) and using $q\,q^{-1} = 1$ gives $(\sigma^2 f)_{kl} = (q - q^{-1})(\sigma f)_{kl} + f_{kl}$, $\sigma(e_i \otimes e_i) = q\,e_i \otimes e_i$, and $\sigma(e_i \otimes e_j - q^{-1} e_j \otimes e_i) = e_j \otimes e_i - q^{-1}(e_i \otimes e_j + (q - q^{-1}) e_j \otimes e_i) = -q^{-1}(e_i \otimes e_j - q^{-1} e_j \otimes e_i)$ for $i < j$.

*Item 2.* On the diagonal $k = l$, $(\sigma f)_{kk} = -q^{-1} f_{kk}$ reads $(q + q^{-1}) f_{kk} = 0$; since $q(q + q^{-1}) = q^2 + 1$ is a unit, $q + q^{-1}$ is a unit and $f_{kk} = 0$. Off the diagonal ($k < l$), comparing entries at $(l, k)$ gives $f_{kl}$ on the left against $-q^{-1} f_{lk}$ on the right, i.e. $f_{lk} = -q^{-1} f_{kl}$, which simultaneously satisfies the $(k, l)$ equation $f_{lk} + (q - q^{-1}) f_{kl} = -q^{-1} f_{kl}$.

*Item 3.* On the diagonal, $(\sigma f)_{kk} = q\,f_{kk}$ holds automatically for every $f_{kk} \in K$. For $k < l$, the $(l, k)$ entry of $\sigma f = q\,f$ gives $f_{kl} = q^{-1} f_{lk}$, equivalently $f_{lk} = q\,f_{kl}$, which also satisfies the $(k, l)$ equation $f_{lk} + (q - q^{-1}) f_{kl} = q\,f_{kl}$.

*Item 4.* At $q = 1$, $q - q^{-1} = 0$, so $(\sigma_{q=1} f)_{kl} = f_{lk}$ for all $k, l$, and $\sigma_{q=1} f = -f$ is $f_{lk} = -f_{kl}$ (equivalently $f_{ji} = -f_{ij}$).

*Item 5.* Because $\mathrm{rev}$ reverses strict order ($k < l \iff \mathrm{rev}(l) < \mathrm{rev}(k)$) and fixes equality ($k = l \iff \mathrm{rev}(k) = \mathrm{rev}(l)$), substituting $q \leftrightarrow q^{-1}$ exchanges the upper- and lower-triangular braiding formulas and maps the exclusion condition at $q$ bijectively onto the exclusion condition at $q^{-1}$. $\square$

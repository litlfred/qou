*Let $K$ be a commutative ring, let $q \in K$ be a unit with inverse $q^{-1}$, and let $\sigma$ act on two-strand pair states $x = \sum_{k, l = 0}^{n - 1} f_{kl}\,e_k \otimes e_l \in V \otimes V$ ($V = K^n$) by the standard Jimbo Hecke braiding*

$$
  \sigma(e_i \otimes e_i) \;=\; q\,e_i \otimes e_i,
  \qquad
  \sigma(e_i \otimes e_j) \;=\; e_j \otimes e_i,
  \qquad
  \sigma(e_j \otimes e_i) \;=\; e_i \otimes e_j + (q - q^{-1})\,e_j \otimes e_i
  \quad (i < j).
$$

*Define the **symmetric channel** by $\sigma x = q\,x$ and the **exclusion channel** by $\sigma x = -q^{-1} x$. Then:*

1. *$\sigma^2 = (q - q^{-1})\,\sigma + 1$ on $V \otimes V$; every diagonal basis state $e_i \otimes e_i$ lies in the symmetric channel, and for every $i < j$ the state $e_i \otimes e_j - q^{-1} e_j \otimes e_i$ lies in the exclusion channel.*
2. *If $q^2 + 1$ is a unit in $K$, a pair state $x = \sum_{k, l} f_{kl}\,e_k \otimes e_l$ lies in the exclusion channel ($\sigma x = -q^{-1} x$) if and only if $f_{kk} = 0$ for every $k$ and $f_{lk} = -q^{-1} f_{kl}$ for every $k < l$.*
3. *A pair state $x = \sum_{k, l} f_{kl}\,e_k \otimes e_l$ lies in the symmetric channel ($\sigma x = q\,x$) if and only if $f_{lk} = q\,f_{kl}$ for every $k < l$.*
4. *At $q = 1$, the exclusion channel coincides with classical antisymmetric exchange: $\sigma_{q=1}(x) = -x$ if and only if $f_{ji} = -f_{ij}$ for all $i, j$.*
5. *Reversing the label order via $\mathrm{rev}(k) = n - 1 - k$ exchanges the exclusion channels at $q$ and at $q^{-1}$: $f$ lies in the exclusion channel at $q$ if and only if $(k, l) \mapsto f_{\mathrm{rev}(k), \mathrm{rev}(l)}$ lies in the exclusion channel at $q^{-1}$.*

> **Remark.** Whenever $q^2 + 1$ is invertible, item 2 enforces diagonal exclusion ($f_{kk} = 0$) at deformed $q$ just as at $q = 1$, while item 5 shows that $q \mapsto q^{-1}$ corresponds to reversing the ordered basis labels on the two strands without changing the strand count. Which of the two channels a particular physical sector occupies is an external model input not selected by the braiding alone.

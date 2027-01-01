*The classical Murnaghan-Nakayama rule expresses $\chi_\rho^\lambda$ recursively via border-strip removal. The $q$-deformed analogue (Halverson-Ram broken-strip rule) replaces the sign by a $q$-weight, maintaining the identical recursion structure.*

*Memoising the recursive calls indexed by $(\rho, \lambda)$ avoids recomputing repeated sub-partitions during batch character evaluation and avoids storing full seminormal representation matrices.*

Caching intermediate $(\rho, \lambda)$ values makes batch character evaluation practical for larger strand counts such as $H_{18}$ and $H_{21}$.

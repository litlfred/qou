Take one row, with index $i$ and length $l$. Its contents are $-i, \dots, l - 1 - i$, so
$$
  (q - q^{-1})\sum_{j=0}^{l-1}[j-i]_q = \sum_{j=0}^{l-1}q^{j-i} - \sum_{j=0}^{l-1}q^{i-j}.
$$
Multiply by $q - 1$. The first sum becomes $q^{l-i} - q^{-i}$. The second becomes $q^{i+1} - q^{i+1-l}$. The difference is $(q^{l-i} + q^{1-(l-i)}) - (q^{-i} + q^{1+i})$. The sum over the rows is the claim. $\square$

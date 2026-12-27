If $i$ and $j$ are both in $s$ or both outside, then $P_{ij}$ does not move $s$ and the pair contributes $0$. If $j \in s$ and $i \notin s$, then $(P_{ij}v)(s) = v(s \setminus \{j\} \cup \{i\})$. Each such pair occurs in two orders, so
$$
  (Dv)(s) = 2\bigl(ZN\,v(s) - E\bigr), \qquad E = \sum_{j \in s}\sum_{i \notin s} v(s \setminus \{j\} \cup \{i\}).
$$

*(a)* Let $j \in s$. The elements outside $s \setminus \{j\}$ are $j$ and the elements outside $s$. So $(Lv)(s \setminus \{j\}) = v(s) + \sum_{i \notin s} v(s \setminus \{j\} \cup \{i\})$, and this is $0$. The sum over $j \in s$ gives $Z\,v(s) + E = 0$. So $(Dv)(s) = 2(ZN + Z)v(s)$.

*(b)* Every set in $E$ differs from $s$, so $E = 0$.

*(c)* Pair $k$ with $Z + k$ for $k = 1, \dots, Z$. Let $v(s) = (-1)^r$ if $s$ contains exactly one member of each pair and no other element, where $r$ is the number of second members $Z + k$ in $s$. Let $v(s) = 0$ for all other $s$. In $(Lv)(s)$ a term $v(s \cup \{i\})$ can be nonzero only if $i$ belongs to a pair, $s$ contains no member of that pair and exactly one member of each other pair, and $s$ has no other element. Then the partner of $i$ gives a second term with the opposite sign. So $Lv = 0$, and $v(\{1, \dots, Z\}) = 1$. $\square$

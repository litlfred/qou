The operators $L_\pm$, $D_\pm$, and $S$ depend only on the $B$-strand occupancies $(n_3, n_4)$, so every identity involving them reduces to a direct check on the four subsets $\varnothing, \{3\}, \{4\}, \{3, 4\}$ with arbitrary $A$-strands fixed.

*Items 1 and 2.* $L_\pm$ act on the two-element sector $\{\{3\}, \{4\}\}$ and vanish on $\{\varnothing, \{3, 4\}\}$, so $L_+L_-$ projects onto $\{3\}$ and $L_-L_+$ onto $\{4\}$, giving $[L_+, L_-] = n_3 - n_4$. Similarly $D_\pm$ act on $\{\varnothing, \{3, 4\}\}$ and vanish on $\{\{3\}, \{4\}\}$, giving $[D_+, D_-] = n_3 + n_4 - 1$. Because the two pairs have disjoint supports, every cross-product vanishes and they commute. Toggling strand $4$ swaps $\{4\} \leftrightarrow \varnothing$ and $\{3\} \leftrightarrow \{3, 4\}$, so $S^2 = 1$, $S L_\pm S = D_\pm$, and $n_4 \mapsto 1 - n_4$ turns $n_3 - n_4$ into $n_3 + n_4 - 1$.

*Item 3.* Adding $3(n_3 + n_4 - 1)$ and $3 - 2(n_0 + n_1 + n_2)$ cancels the constant $3$ and leaves $-2(n_0 + n_1 + n_2) + 3(n_3 + n_4)$.

*Item 4.* $6X = 3$ is equivalent to $n_0 + n_1 + n_2 = 0$, i.e. no $A$-strands present. On the four remaining subsets, $6Y = 3(n_3 + n_4)$ takes the values $0, 3, 3, 6$ on $\varnothing, \{3\}, \{4\}, \{3, 4\}$, with $2T_3^L$ and $2T_3^R$ read from item 1.

*Item 5.* Toggling strand $4$ exchanges $2T_3^L$ and $2T_3^R$ by item 2; toggling all three $A$-strands replaces $m = n_0 + n_1 + n_2$ by $3 - m$, turning $3 - 2m$ into $-(3 - 2m)$. Four bit-flips preserve cardinality modulo $2$.

*Item 6.* On $\varnothing$, every factor $2n_i - 1$ equals $-1$, so the sum is $-\sum_{i=0}^4 y_i$.

*Item 7.* For $i \in \{0, 1, 2\}$, $6Y(\pm e_i) = \mp 2 \notin \{3, -3\}$, so $6Y = \pm 3$ restricts to $i \in \{3, 4\}$. On these strands $6X = 0$, hence $3(2T_3^R) = 6Y$, while $2T_3^L$ equals $+1$ on $e_3, -e_4$ and $-1$ on $-e_3, e_4$. $\square$

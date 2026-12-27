The proof has three steps: count the labels, find the invertible ones, then read off the conformal weights at the one surviving level.

**Counting.** The integer-spin labels are the even $j$ with $0 \le j \le k$, namely $0, 2, \dots, 2\lfloor k/2 \rfloor$. There are $\lfloor k/2 \rfloor + 1$ of them. This equals $3$ exactly when $\lfloor k/2 \rfloor = 2$, that is, when $k \in \{4, 5\}$.

**Invertibility.** A simple $L_j$ is invertible exactly when $L_j \otimes L_j$ contains no simple other than $L_0$. The truncated Clebsch–Gordan rule puts $L_c$ in $L_j \otimes L_j$ when three things hold: $c \le 2j$, $c$ is even, and $2j + c \le 2k$. The smallest candidate besides $c = 0$ is $c = 2$, and it satisfies all three exactly when $1 \le j$ and $j \le k - 1$. So for $0 < j < k$ the product contains $L_2$, and $L_j$ is not invertible. At the two ends the rule leaves only $c = 0$: for $j = 0$ because $c \le 0$, and for $j = k$ because $2k + c \le 2k$. Hence the invertible simples are exactly $L_0$ and $L_k$.

**The two levels.** At $k = 4$ the top label $4$ is even, so $L_4$ is an integer-spin simple. It is invertible and is not the unit, which rules out $k = 4$. At $k = 5$ the top label $5$ is odd, so $L_5$ is not in the integer-spin part. The only integer-spin invertible simple is then $L_0$. This is why the two rank-three levels differ: the simple current $L_k$ lies in the integer-spin part exactly when $k$ is even.

**Conductor.** With $h_j = j(j+2)/(4(k+2))$ and $k = 5$, the denominator is $28$. The weights of $L_0, L_2, L_4$ are $0$, $8/28 = 2/7$ and $24/28 = 6/7$. Each $7h_j$ is an integer and $h_2$ is not, so the twists $e^{2\pi i h_j}$ are seventh roots of unity, not all equal to $1$, and the conductor is $7$.

In the Lean, `evenLabels_card` and `evenLabels_card_eq_three_iff` do the count. `invertible_iff` is the invertibility step, with the fusion rule `Fuses` of `QOU.BringsSurface.KirillovOstrikADE`, and `rank_three_no_invertible_iff` combines the two. `confWeight_level_five` and `level_five_conductor` do the weights. That the fusion is the truncated Clebsch–Gordan rule is [proved separately](#prop:truncated-category-every-root).

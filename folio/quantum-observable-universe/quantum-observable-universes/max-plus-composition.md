*Let $R$ be a strictly ordered commutative ring with a linear order ($0 < a$ and $0 < b$ imply $0 < ab$), $n$ a finite index set, and $A, B$ square arrays $(A_{ik})_{i,k \in n}$ over $R[q]$, composed by $(AB)_{ij} = \sum_k A_{ik}B_{kj}$ and traced by $\mathrm{tr}(A) = \sum_i A_{ii}$, whose every entry is $0$ or has positive leading coefficient. For indices $i, j$ let $S_{ij} = \{k : A_{ik} \neq 0 \text{ and } B_{kj} \neq 0\}$, the intermediate indices of nonzero paths $i \to k \to j$. Then:*

1. *every entry of $AB$ is $0$ or has positive leading coefficient;*
2. *if $S_{ij}$ is empty, $(AB)_{ij} = 0$;*
3. *if $S_{ij}$ is nonempty, $\deg (AB)_{ij} = \max_{k \in S_{ij}} \bigl(\deg A_{ik} + \deg B_{kj}\bigr)$;*
4. *if some diagonal entry of $A$ is nonzero and each is $0$ or has positive leading coefficient, $\deg \mathrm{tr}(A) = \max_{i : A_{ii} \neq 0} \deg A_{ii}$.*

*So on such matrices the degree sends composition to max-plus composition, which picks the best path through the intermediate index, and the trace to the best closed loop.*

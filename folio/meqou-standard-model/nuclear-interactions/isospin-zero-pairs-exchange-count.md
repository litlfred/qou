*Let $R$ be a commutative ring. An isospin state of $A$ nucleons is a function $v$ that gives an amplitude $v(s) \in R$ to every subset $s$ of $\{1, \dots, A\}$, the set of the protons. The exchange $P_{ij}$ of the isospins of $i$ and $j$ acts by $(P_{ij}v)(s) = v(s')$, where $s'$ is $s$ with $i$ and $j$ exchanged. Let $D = \sum_{i \ne j}(1 - P_{ij})$, over ordered pairs. Let $L$ be the operator $(Lv)(s) = \sum_{i \notin s} v(s \cup \{i\})$, which turns a proton into a neutron. Write $Z = |s|$ and $N = A - |s|$.*

*(a) If $Lv = 0$, then $(Dv)(s) = 2Z(N+1)\,v(s)$ for every $s$.*

*(b) If $v$ is $1$ on one set $s$ and $0$ on all others, then $(Dv)(s) = 2ZN$.*

*(c) If $2Z \le A$, there is a $v$ with $Lv = 0$ and $v(s) = 1$ for some set $s$ with $Z$ elements.*

When $2$ is invertible, $\tfrac12(1 - P_{ij})$ projects onto the states in which $i$ and $j$ have isospin zero together, so $\tfrac14 D$ counts the pairs with isospin zero. A nonzero state with $Z$ protons and $N \ge Z$ neutrons that $L$ annihilates has the smallest isospin that $Z$ and $N$ allow, $T = (N - Z)/2$. By (a) it contains $\tfrac12 Z(N+1)$ isospin-zero pairs. A count that only looks at which nucleons are protons gives $\tfrac12 ZN$ by (b). The difference $\tfrac12 Z$ comes from the terms that exchange a proton with a neutron, and a count that only uses which nucleons are protons does not contain it. For the deuteron, $Z = N = 1$, these numbers are $1$ and $\tfrac12$. The same exchange sums enter [the contact energy of a nucleus](#prop:wigner-coefficient-from-channel-split).

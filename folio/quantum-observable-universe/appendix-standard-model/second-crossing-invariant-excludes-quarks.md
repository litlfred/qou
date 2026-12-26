*Suppose states carry a writhe $w$ and a charge $Q$, and that there are an integer gauge invariant $B$ and integers $a, b$ with $b \neq 0$ such that $I_3 = w/2$ and $Q = I_3 + (aw + bB)/2$, with $aw + bB$ not a function of $w$ (the second-crossing-invariant hypothesis, intended with $B$ the Milnor invariant $\bar\mu_{123}$).*

1. *Then $aw + bB = 2Q - w$ on every state, so $Q$ is not a function of $w$; conversely, if $I_3 = w/2$, any integer gauge invariant $B = 2Q - w$ with $Q$ not a function of $w$ satisfies the hypothesis.*
2. *No such data exist if $Q = I_3$ on every state, or if some state has $2Q \notin \mathbb{Z}$. In particular none exist on a set of states containing an up quark, $Q = 2/3$.*

So the candidate "hypercharge $= aw + b\,\bar\mu_{123}$" of [the charge-assignment remark](#rem:flavor-charge-assignments) can hold at best on states of integer doubled charge, such as leptons and nucleons, and never on the quarks themselves. Together with [the writhe no-go](#prop:writhe-charge-leaves-no-hypercharge), integer braid invariants with $I_3 = w/2$ cannot produce fractional quark charges.

> **Scope.** The hypothesis is the Lean class `SecondCrossingInvariant`, which has no instance. This block proves only that it fails in the cases listed. No measured value.

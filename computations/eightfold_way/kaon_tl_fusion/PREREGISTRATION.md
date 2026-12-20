# Preregistration: TL fusion rules and the kaon selection N40 (2026-12-12)

Bean qou-mk34. Coordinator lead after PR 13920 (Conditional TLRigid, Pieri step, rank recurrence)
and PR 13918 (e^2 = [2]e). Target [3]_q[4]_q (12 at q=1) is the final comparison only.
Fusion rule used: V_1 x V_k = V_{k+1} + V_{k-1} (label k = k+1 dim, dim_q V_k = [k+1]).

- T1 (single irrep): is dim_q V_k = [3][4] for some k? Pass: yes.
- T2 (fusion product): decompose V_a x V_b for 1<=a,b<=6 by iterated fusion; the total dim_q is
  [a+1][b+1] by construction. Count products equal to [3][4] (selection hazard: the pair is chosen).
- T3 (multiplicities): in V_1^{x n}, n<=12, the multiplicity of each V_k (ballot numbers). Pass: 12 or
  [3][4]-valued data arises canonically for a kaon/pion assignment with no choice of (a,b).
- T4 (ratio rule): ratios dim_q(X)/dim_q(Y), X,Y in {V_a x V_b, 1<=a,b<=6}; count ordered pairs with
  ratio exactly [3][4], out of all pairs. Count >1 means selection.
- T5 (backup A): the same count with products of three factors V_a x V_b x V_c, a,b,c<=4.
- T6 (backup B): TL_n rank (Catalan) and rank recurrence values for n<=8: does 12 occur
  other than as trivially chosen? (Catalan: 1,2,5,14,42; 12 absent.)
Verdict rule: nothing derives the kaon ratio unless T1, T3 or a pair-free rule passes.

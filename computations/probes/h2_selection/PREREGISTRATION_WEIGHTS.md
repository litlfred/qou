# Preregistration: closed-diagram weights of the H2 term types

Written before the weights probe runs.

**Reading (a choice, labelled as such).** A term with slots A_1..A_k (A = e_(3) for H, e_(2,1) for H2, each on 3 strands) is the chain word (A_1 x ... x A_k) joined by k-1 crossings T_3, T_6, ... in H_{3k}(q). Its coefficient reading is the Markov trace at convention D, z = q^3/(q^2+1). By the Markov property this is z^(k-1) * prod tr(A_i), with tr(e_(3)) = (q^4+1)/(q^2+1)^2 and tr(e_(2,1)) = 2q^2/(q^2+1)^2 (checked exactly at q = 2 and q = 3 in the earlier probe).

**Prediction.** The weight depends only on the slot multiset, so H2 terms with the same slot content get the same weight regardless of derivative or fermion decoration; fermion and derivative factors are NOT fixed by this and stay open. Term types: H2 self-quartic, mass mixing, kinetic mixing, two odd quartics, H2 Yukawas (H2 slot only).

**Pass / fail.** This is a bookkeeping computation, not a test of a claim. It "fails" if the formulas disagree with the exact trace of the explicit chain word at q = 2 (checked for k = 2 and k = 3).

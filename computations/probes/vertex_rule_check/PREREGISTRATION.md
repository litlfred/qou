# Preregistration: do unhanded vertices contribute 1? (scope a, exact, no data)
Written before running. Prediction P: strong, EM and Markov-normalisation vertex factors are symmetric (W_L = W_R), so avg/W = 1.
Checks (sympy, exact): (A) the Markov parameter z_D = q^3/(q^2+1) equals q(1+o)/2, o = (q-1/q)/(q+1/q); P predicts its handed part (1+o)/2 is absent.
(B) T1: each factor is (1+o)^a (1-o)^b times a power of q. (C) T3: product (1+o1)(1+o2) versus the o-sum law 1+(o1+o2)/(1+o1 o2).
Stop rule: (A) equality means the Markov vertex is handed, so P fails for the Markov vertex; report it, do not reinterpret.

## Test D: Markov double count (added before running)
Prediction: eps_flavour(V^3) contains z_D^3 through (q^2+1)^-3. Question: after the per-state factor [2]^3/3, does a net handed factor ((1+o)/2)^k remain in the scored Q? Exact sympy. Fail = a net power of (1+o)/2 remains, so (1+o)^-2 would double count.

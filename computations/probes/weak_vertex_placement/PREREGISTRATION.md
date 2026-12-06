# Preregistration: weak-vertex placement and g_A as a J-inserted trace ratio (2026-12-05)
Written before running. Exact sympy over Q(u), u = q^(1/2). No measured value is used for any choice or test.

## Corpus rules that bound the placement (read, not tuned)
- One-sided vertex: W_L = q^-1 J, W_R = q J, J = (s + s^-1)/[2] = P+ - P-, J^2 = 1, bar-invariant (OneSidedWeakVertex.lean).
- W - s = -h P_L (WeakVertexLeftProjector.lean): a left-handed current is P_L = (1 -/+ J)/2 = (V -/+ A), V = identity insertion, A = J.
- n and p share the core word V^3 = (s0 s1^-1)^3; n -> p is a relabel, no fold (beta-final-fold record). So the word to insert into is V^3.
- J_i is built from one Hecke letter, so it sits on generator 0 or 1. No corpus rule picks the slot.
Admissible set (declared before computing): generator g in {0,1}, slot k in {0..6} (J inserted after k letters of V^3): 14 placements.

## Definitions
f = Markov-normalised Ocneanu trace at z_D (as in chirality_audit_probe.py); J inserted = (f(word with s_g) + f(word with s_g^-1))/[2]
(each term a braid word with its own exponent sum). rho(g,k) = f(J-inserted)/f(V^3). g_A-like ratio = A/V = rho (up to the L/R sign bit).
Local ratio: (W_R - W_L)/(W_R + W_L) = h/[2], independent of placement.

## Predictions
P1. The local ratio is exactly h/[2] = (q-q^-1)/(q+q^-1) and vanishes at q = 1.
P2. By cyclicity of the trace the 14 placements collapse to at most 2 distinct values (one per generator class).
P3. rho at q = 1 is nonzero (J is bar-even and equals s at q = 1), so A/V from the J insertion is not a chirality-odd quantity.
P4. Reporting: all distinct values are listed; none is selected. No comparison to a measured g_A enters.
Falsifiers: P1 if the ratio differs; P2 if more than 2 distinct values; P3 if rho(q=1) = 0.

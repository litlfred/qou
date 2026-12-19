# Preregistration: z-dependence of the inter-nucleon bond factor (2026-12-19)
Scope (a). Conditional; nothing wired. Written before the run. DISCLOSURE: before writing this I had estimated z_3 ~ 0.449 and
z_D ~ 0.613 from the earlier probe and the pn interface letter d ~ -0.104 from a printed word, so prediction B1 below was not
blind to its approximate size; the other predictions were not estimated.
Reason for this form: multi-nucleon words on H_{3A} are not plain braids (averaged letters, 11 per nucleon; mass_at_3A_proper.py). Their
trace at any Markov parameter z factorises over single interface letters: tr(W1 (s + d) W2) = (z + d) tr(W1) tr(W2) for blocks W1, W2 on
disjoint strands (Markov property and split). So the z-dependence of the bond factor in the production ratio tr(W_atom)/tr(W_free) is exactly (z + d_int),
d_int the interface-letter constant of `atom_braid_word_3A` (include_inter=True) for (Z,N) = (2,0), (1,1), (0,2).
- B1: the ratio rho = (z_3 + d)/(z_D + d) differs from 1 by more than 10 % for the pn interface letter.
- B2: z_D + d > 0 and z_3 + d > 0 for all three interface letters (the log of the bond factor is defined at both).
- B3: rho is the same for pp and nn letters (they share a value) and differs from the pn value.
Not tested: how the bond factor maps to binding in MeV (that map is the production's own and is not rederived here), and which trace
the inter-nucleon channel should use (the open R1 question).

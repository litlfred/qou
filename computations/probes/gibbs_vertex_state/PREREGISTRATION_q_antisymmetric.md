# Preregistration 2: q-antisymmetric part removed from the two-leg vertex (scope a, Conditional)

Owner message (17:06Z, dictation): "Not both quietly highest weight. Q-antisymmetric at highest weight. Q=1 both highest weight. Quadric/associative cubic correction needed."
Reading tested (stated before running; the literal reading is tested too and expected to fail):
- **Literal reading (L):** the vertex is a q-antisymmetric two-leg state of weight 2. Prediction: it does not exist (the q-antisymmetriser, the Hecke projector for eigenvalue -1/q, annihilates e1(x)e1), and the only q-antisymmetric highest-weight vector is the singlet (weight 0), whose factor is 1/(1-o^2) and does not reduce to "both highest weight" at q=1.
- **Block reading (B):** the q-antisymmetric part (the singlet) is projected out of V(x)V; the vertex lives on the q-symmetric block Sym^N_q V of dimension N+1, on its highest weight vector, and the uniform reference is uniform over that block. Factor F_N = [N+1]/((N+1) q^N). At q = 1 all F_N = 1 (both legs highest weight, classical recovery).
## Predictions
- S1 F_2 = (1+o)^-2 * 4[3]/(3[2]^2) exactly (quadratic correction to the product reading); series 1 + h^2/12 + ... with h = q - 1/q.
- S2 F_1 = 1/(1+o), F_N->1 at q=1.
- S3 Associativity (cubic) correction: c3 = F_3/(F_1 F_2); record its series; S3 is an exact identity check, not a hit.
- S4 literal reading fails as stated in L.
## Comparison (labelled, outside any proof) and selection control
Candidates fixed in advance: A (1+o)^-2; B F_2; C (1+o^2)/(1+o)^2; decoys: F_N for N = 1, 3, 4; F_2 with the block dimension 3 replaced by 4 (that is A) or 2; the left twin q -> 1/q of B. Target F_req = 0.824946708 (PR 12524). A "hit" is |F/F_req - 1| < 0.1 %. Report the number of candidates examined (selection count) with the hit. B was derived from the owner's phrase before its value was computed; A and C were already on record.

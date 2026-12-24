# Preregistration: is the factor 1/2 a forward/backward/centered time-step average? (qou-jn4w; owner question 2026-12-05 20:47Z). Pushed before running.

Corpus: q-step block (forward D+ = q - 1, backward D- = 1 - q^-1, two-sided h = q - q^-1) and
information-speed-of-light (c_q = 1/D+, Reeb tick t_P = 1/D-). Target: premise kappa_p = (q0 - 1)/2 = D+/2.
The two-field Dirac coupling is kappa = D+ (forward step, kinetic-normalized); the time-reversed
(q -> q^-1) coupling is -D-. Candidates, fixed list of 7 (hit = equal to kappa_p to 1e-20):
 F1 centered step half h/2; F2 signed mean (D+ - D-)/2; F3 harmonic D+ D-/h (= tanh(lambda/2));
 F4 geometric sqrt(D+ D-); F5 arithmetic mean of forward and backward couplings (D+ + D-)/2 = F1;
 F6 forward coupling averaged with a zero backward coupling, D+/2 (equal to the premise by
 construction: the one-orientation reading in time-step language); F7 weighted mean with weights
 D+/h and D-/h of (D+, D-).
Rule: only F1-F5, F7 can count as derivations from the step structure; F6 is the premise restated.
Scope (a) if none of F1-F5, F7 hits. Nothing wired.

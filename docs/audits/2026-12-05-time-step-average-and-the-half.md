# Is the factor 1/2 a forward/backward/centered time-step average? (qou-jn4w)

Owner question 2026-12-05 20:47Z. Preregistration: computations/probes/time_step_average_half/PREREGISTRATION.md (pushed before running; 7 candidates). Corpus: q-step block (forward D+ = q - 1, backward D- = 1 - q^-1, two-sided h = q - q^-1), information-speed-of-light (c_q = 1/D+, t_P = 1/D-).

The two-field Dirac coupling is kappa = D+ (forward step). The premise is D+/2 = 0.054989.

| candidate | ratio to premise | hit |
|---|---|---|
| F1 centered h/2 (= F5 arithmetic mean of D+, D-) | 1.9009 | no |
| F2 signed mean (D+ - D-)/2 | 0.0991 | no |
| F3 harmonic D+D-/h = tanh(lambda/2) | 0.9479 | no |
| F4 geometric sqrt(D+D-) | 1.8983 | no |
| F7 weighted by D+/h, D-/h | 1.9061 | no |
| F6 forward coupling averaged with a zero backward coupling | 1.0000 | yes, by construction |

Reading: averaging the forward and backward steps does not give 1/2 of the forward step; every genuine average of the two lands near 1.9 times the premise (or near the premise only for the harmonic mean, 5 % off). The only exact match is F6, which is the one-orientation reading again, now in time-step language: forward orientation couples with D+, the backward orientation contributes nothing. That is a statement that the spin-orbit cross term has no backward-time counterpart, and it would need a corpus statement saying so (the time-orientation rulings: owner 2026-12-03 "positive crossings are matter, forward time"; 2026-12-04 "record both time orientations, adopt neither") before it counts. Scope (a) for the step-average reading; F6 stays a named reading choice for the consolidation list.

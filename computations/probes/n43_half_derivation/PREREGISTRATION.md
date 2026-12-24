# N43: can the factor 1/2 in the spin-orbit strength be derived? (frozen before any run)

Literature first. Held: Pieper-Wiringa (two-body force gives 0.50, 0.38, 0.34, 1.06 of state splittings, so no universal 1/2 in many-body states), Moshinsky-Szczepaniak 1989 (Dirac oscillator, bibliography only, not read), Nilsson window 2 kappa = 0.10 to 0.16 hbar omega (earlier audits). Corpus: PR 12210 (cost gap sign fixed by sign(h)), PR 12215 ((q-1)/2 = tanh(lambda/2)(q+1)/2, equal iff q = 1), PR 12216 (the orientation projector gives 1/2 only as the average of weights 1 and 0; nothing in the projector algebra fixes the weight), earlier Dirac audit (l.s coefficient -2 hbar Omega, independent of q).

Question: is there a structural argument, stated before computing, that fixes the weight w in C = -(q0 - 1) * w, so that w = 1/2 follows rather than being chosen?
Candidates, each with the argument that would force it (fixed now, no others added after the run):
- W1 = 1/2: equal average of the forward and backward orientation sectors (PR 12216). Forced only if the two sectors are equally weighted a priori.
- W2 = tau(P+) = (z_D + q^-1)/(q + q^-1): the Markov-trace weight at z_D = q^3/(q^2+1) of the eigenprojector of one sigma (eigenvalues q and -q^-1) that carries the forward sector. Forced if the weight is the model's own trace weight of the sector.
- W3 = 1/(q+1): from C = tanh(lambda/2) = (q-1)/(q+1) (PR 12215) read as w = C/(q-1). Forced only if the premise is the tanh form.
- W4 = 2: the Dirac oscillator with the nuclear well's own frequency (Omega = omega), coefficient 2 in units of (q0 - 1) hbar omega / 2 ... recorded as the unreduced case for reference; no argument supplies the needed reduction.
Outputs per candidate at q0 = 1.1099785827513808: the value of w, and C = (q0 - 1) w. Separately and without selecting by it, the 5He ratio r = (3/2) C hbar_omega(5)/1.20 MeV using the frozen n43_probe constants, reported for every candidate.
Decision rule: a derivation of 1/2 EXISTS only if some candidate has a forcing argument that holds without an extra assumption AND equals 1/2 exactly. Otherwise scope (a): the factor is not derived; the 5He agreement remains a comparison, not a derivation. Selection of a candidate by r is forbidden and will be called a fit.

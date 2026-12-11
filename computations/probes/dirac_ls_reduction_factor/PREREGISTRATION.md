# Preregistration: where could (q0-1)/2 come from in a lattice Dirac operator? (qou-jn4w)

Literature first (to be listed in the audit): Ginocchio 1997 / Dirac oscillator Moshinsky-Szczepaniak 1989,
relativistic mean field spin-orbit (Reinhard 1989), pseudospin symmetry. The question is derivation, not fit.
Pushed before any run. Exact arithmetic (mpmath 50 digits, no float64).

Candidate mechanisms, fixed in advance (3 trials; each yields one number, compared to the
corpus premise (q0-1)/2 and the Nilsson window 0.05-0.08 only descriptively):
 T1: two-site edge Dirac operator, hop amplitude q^{+1/2} forward / q^{-1/2} back, spin-flip
     part relative to the symmetric part: tanh(lambda/2) = (q-1)/(q+1).
 T2: the same on the tetrahedral cell (4 sites, all 6 edges, hop q^{+-1/2} oriented by site
     order): ratio of the spin-dependent splitting to the mean level spacing of the exact
     spectrum.
 T3: the plain a=q^-1, b=hbar_q*lambda Dirac oscillator with the lattice (finite-difference)
     momentum 2 sinh(lambda p/2)/lambda in place of p: the l.s coefficient relative to hbar Omega
     at the lowest shell.
Outcome rule: a candidate "recovers" the premise only if it equals (q0-1)/2 to 1e-20 exactly;
otherwise report its value, its relative gap to (q0-1)/2, and whether it falls in the window.
Scope: equality is a derivation of the premise from that mechanism only; non-equality is scope (a)
for that mechanism. Nothing wired.

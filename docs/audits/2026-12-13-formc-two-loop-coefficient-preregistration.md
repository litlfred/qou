# Preregistration: the Form C two-loop coefficient (bean qou-aemx / qou-l4t2), 2026-12-13

Written before any computation below is run. Thread "Derive two-loop alpha coefficient".

## Object

Form C: 1/α = q[9][10] + 2/(3π) + αH(1 − h²α) + c₂α², with
c₂ = habiroNorm q · δ/(π b₁), b₁ = firstBetti 4 = 8 (Bring's genus-4 curve), δ = Δ_B3(q) = ζ(3) − Li₃(q⁻²).
`FormCPinned q α` is the single equation δ = deltaReq q α. No derivation of c₂ is in the corpus.

## Questions, fixed in advance

Q1 (Lean, unconditional). Is Δ_B3, as a function of the deformation variable x = 2 log q, a C² germ at the
classical point x = 0? Prediction: **no**. The claim to prove: there is no constant C with
|ζ(2)x − Δ_B3(e^{x/2})| ≤ C x² for all small x > 0. If it holds, no function real-analytic at q = 1
(polynomial or Laurent polynomial in q, convergent power series in ħ = log q, any Habiro-ring element with a
convergent evaluation) equals Δ_B3 on an interval (1, 1 + ε). So δ cannot be the value of a finite two-loop graph
whose value lies in such a class; it needs an all-orders (resummed) premise.

Q2 (literature). Where does ζ(3) − Li₃(e^{−t}) occur as a derived object? Candidates to check: Bloch group B₃
(Goncharov/Zagier), quantum knot invariants (Kashaev, Habiro, Dimofte–Garoufalidis loop invariants), planar
Chern–Simons / resolved conifold free energy (Gopakumar–Vafa), thermal D = 3 Bose gas (already in corpus).

Q3 (backups, reported, NOT selected). Two alternative weight-3 slots a literature reading would force, each
computed at the proton pin q₀ at 80 dps, with the resulting 1/α reported beside Form C's:
- B1 (planar Chern–Simons / conifold reading): the full non-constant genus-0 free energy
  F₀(t) = −ζ(3) + (π²/6)t − t³/12 + Li₃(e^{−t}) at t = 2 log q, i.e. δ_CS = −F₀ = δ − (π²/6)t + t³/12
  (imaginary framing term dropped: real t).
- B2 (Zagier single-valued weight 3): δ_L = ζ(3) − L₃(q⁻²), L₃(u) = Li₃(u) − log u · Li₂(u) + (1/3) log² u · Li₁(u).
Neither is chosen by its miss; the outcome of Q3 changes no row and no conjecture. Anti-fit: the comparison
column is reported only.

## What would change the plan

If Q1 fails (a C² germ exists), Δ_B3 could still be a finite-graph value and the "named premise" conclusion
is withdrawn. If the literature in Q2 gives a finite two-loop derivation of a ζ(3) − Li₃ coefficient, cite it
and attempt that route instead.

# Preregistration: where can the writhe rule come from, and what does it say about the tau?

Bean `qou-6gf9`. Written 2026-12-26 before any tau comparison and before `probe.py`.
Rule under test: the law for `X` carries `q^(w(X) - w(e))`, `w` = exponent sum. It was noticed on the muon (0) and the proton (-3).

**Words.** `e = s0 s1 s0`, `mu = s0^4 s1^-1`, `p = (s0 s1^-1)^3`. Tau: the ruled word is `s0^6 s1^-1` (writhe 5). `s0^2 s1^-1 s0 s1^-1` (writhe 1) is
also on record and is reported, not chosen.

**Sources to test, each with its forced prediction.**
1. *Multiplicative factor.* A factor that multiplies when words are stacked is a homomorphism from the braid group to a commutative group, so it is `u^w`.
   The muon factor is then 1 for every `u`; the proton factor is `u^-3`, so `u = q` is read from the proton.
2. *Ribbon twist.* Framing counts only crossings of a component with itself. The factor is `theta^(self-writhe)`, relative to the electron.
3. *Markov (link) normalisation for sl_N.* `u = q^(-N)` or its inverse, from invariance under stabilisation.
4. *Link invariance of the factor itself.* Invariance under stabilisation forces `u = 1`.

**Tau prediction, fixed here.** The muon law read word for word: `m_tau/m_e = Vol(T) / hbar^2 * q^(w(tau) - w(e))`, `T` the punctured-torus bundle of the ratio
word `tau e^-1` (for the muon `mu e^-1` gives the figure-eight, trace 3). For the ruled word the grading is `q^2`; for the other word `q^-2`.
Expected before computing: it fails, because bundles of this family have volume below that of the Whitehead link, 3.6639.
No other tau law will be tried after the comparison.

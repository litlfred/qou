# Preregistration: does an independent principle fix the coloured weights? (2026-12-26, bean qou-694w)

Follows `computations/probes/proton_coloured_trace`. Written and committed before the script. Scope (a).
Nothing is wired. Question: a trace `ψ = Σ_J w_J χ_J` on three strands of colour `N` can supply a separate
constant in the proton law. Does a principle that does not mention the proton fix the weights `w_J`, and what
constant does it give? `J` is the dimension of the total charge, `m_J` its multiplicity, `χ_J` the block
character of the braid group. Whatever constant comes out is reported.

## The principles and the weights they force

| Id | Principle | Weights |
|---|---|---|
| P1 | KMS state of the modular flow = Markov (quantum) trace = vacuum Plancherel state | `w_J = [J]` |
| P2 | Ordinary trace on the strand space (tracial, no modular twist) | `w_J = J` |
| P3 | Plancherel (regular) trace of the finite-dimensional algebra `End(V^⊗3)` | `w_J = m_J` |
| P4 | Plancherel weight of the dual quantum group | `w_J = [J]²` |
| P5 | Haar state, or a Kirby-coloured circle around the strands: only total charge 1 survives | `w_J = δ_{J,1}` |
| P6 | The same with a fourth strand of the same colour, that is, the four-point vacuum | `w_J = δ_{J,N}` |
| P7 | Kirby colour on all three components of the Borromean rings, framing 0 | surgery gives the 3-torus |

P1 to P6 are computed for `N = 2, …, 6`. The weights are not normalised, since a normalisation is part of the
constant; the value of `ψ(1)` is reported beside each result.

## Tests

- T1. Constant: is `ψ(V³)` independent of `q`?
- T2. Muon and lepton test: does `ψ` vanish on `V²` and on e, μ, τ (both tau words), (a) for all `q`, (b) at `q = 1`?
- T3. The value of the constant, `ψ(V³)` at `q = 1`. By `trace_borromean` this is `ψ(1)`.

A principle **succeeds** if it passes T1 and T2(a). It is a **classical success** if it passes T2(b) only.
No comparison with a measured mass is made.

## Known or expected before the run

- P5 gives exactly 1 on every word of exponent sum 0, for odd `N`: the space is one-dimensional. So it passes T1 and
  fails T2 (it reads 1 on `V²` also). For even `N` it is zero.
- P7: the 3-torus has invariant equal to the number of colours, a constant in `q` but dependent on the level; the
  figure-eight gives a torus bundle whose invariant is a trace of the monodromy, in general not zero.
- At `q = 1` the braid group acts through S₃. By hand, `P6` at `N = 6` is the regular representation, so it should be a
  classical success with constant 6, and `P6` at `N = 12` gives 12. I expect P1 to P4 to fail T2(b) at every `N`.
- **Integrality claim, to be proved, not computed:** if the weights are integers at `q = 1`, then blindness to `V²`
  makes the constant a multiple of 3, blindness to the leptons makes it even, and both make it a multiple of 6. At
  `q = 1` such a trace is a multiple of the regular trace of S₃.
- The figures 6 and 12 come from the choice of `N`. They are not evidence for the 12 unless something selects `N`.

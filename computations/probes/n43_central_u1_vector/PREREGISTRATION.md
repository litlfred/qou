# Preregistration: central U(1) (baryon-number) twist as the N43 vector carrier

Date: 2026-12-13. Written before the probe ran. Thread: "Find a γ0 grading for
the N43 vector well". Follows C3 (γ⁰ = Γ), C1 and F3 in
`docs/audits/2026-12-13-n43-gamma0-grading.md`.

## Question

The vector half of the well needs a field that (i) couples through the identity
on the spinor module (trace channel, `V·1`, not `S·Γ`), (ii) is C-odd, and
(iii) has a time component that is not the time derivative of a phase.
`coulomb-charge.md` ("What a Coulomb pair term requires") shows a pair term
needs the central `gl(1)` part of `gl(2)`, the strand number `N` (baryon number
`B = N/3`). The ω-type carrier is that same central generator, coupled
isoscalar. Does the braid and Hecke data already supply it?

## Setting

Braided monoidal `C = Rep U_q(gl(2))`, exact sympy over `Q(q^{1/2})`. Spinor
object `S_l = V_l ⊗ (𝟙 ⊕ 𝟙)` with grading `Γ = diag(1, -1)` on the
multiplicity space.

## Claims (each PASS/FAIL, decided by exact arithmetic)

- U1. `N` (central, acting as the scalar strand count) commutes with
  `E, F, K` and with `Γ`, and on each `S_l` its supertrace is 0 and its trace
  is nonzero: it lies in the vector channel.
- U2. `N` is C-odd: on the dual `V*` it acts as `-1` when it acts as `+1` on `V`.
- U3. The only central twist present in the corpus braid data is the
  normalisation ratio between the Hecke generator (eigenvalues `q, -q^{-1}`)
  and the `sl(2)` R-matrix on `V_{1/2} ⊗ V_{1/2}` (eigenvalues `q^{1/2}`,
  `-q^{-3/2}`). Prediction: the ratio is the single scalar `q^{1/2}` on both
  eigenspaces, so the twist equals `q^{w/2}` (a writhe phase).
- U4. On two 3-strand nucleon blocks the twist factor depends only on strand
  counts, so it is the same for all four sectors `(a, b)`: isoscalar (`κ = 0`,
  constant `c`), as an ω carrier should be.
- U5. Because U3 makes it a writhe phase with `t = ½ ln q`, it falls under the
  F3 result (writhe phase is pure gauge, `E = 0`).

## Decision rule

If U1, U2, U4 PASS and U3, U5 PASS: the corpus has the right shape of vector
carrier (central, C-odd, trace channel, isoscalar), but its only realisation in
the braid data is the excluded writhe phase. A genuine vector half then needs a
new field with its own coupling and radial profile (an added input, like `g'`
for the Coulomb term). Scope (a) for the corpus; no magnitude is derived.
If U3 FAILS (ratio not scalar), the twist carries sector information and is
re-examined before any conclusion.

No measured value enters. Serot–Walecka (ω couples to the baryon current) is a
sign template only.

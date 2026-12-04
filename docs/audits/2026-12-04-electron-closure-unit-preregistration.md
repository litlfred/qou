# Electron mass scale: closure unit, reconnection reading, and U-1's factor q (preregistration, 2026-12-04)

Issue #11264, bean `qou-b7w0`. Follows [`2026-12-04-e0-pole-in-decay.md`](2026-12-04-e0-pole-in-decay.md)
(T4–T6). Committed **before** any of T7–T9 is computed. Owner constraints honoured: the electron does
not interact; closing the braid takes three steps; U-1 is named (option A); the classical limit of
Q_β is left open with both limits recorded; m_e stays CAL-1; no measured value enters a proof; a
smaller miss against data is not evidence.

Notation (corpus convention D): σ² = hσ + 1, h = q − q⁻¹, Markov parameter z = q³/(q²+1),
tr(1) = 1. Electron word σ₁σ₂σ₁ ∈ B₃; τ_e = h z² + z (T5). Candidate units:
E₀ = m_e/(q(q−1)) (U-1), Λ_cl = m_e/(h z²) (T5 closure rewrite channel), Λ_free = m_e/τ_e (T4d),
Λ_log = m_e/(−ln τ_e) (`cal1_unique`).

Let θ be the sign automorphism of the Hecke algebra over ℤ[q^{±1}]: σᵢ ↦ −σᵢ, q ↦ −q (it preserves
σ² = hσ + 1 because h ↦ −h). Call a function f of q **θ-homogeneous** if f(−q) = ±f(q).

## Why T5 cannot be scored against data (stated in advance)

Λ_cl / E₀ = q(q−1)/(h z²) is one function r(q). Every E₀-scaled row (Q_β, E₀-tower binding) moves
by the same factor r(q₀). So no E₀-scaled row is an independent held-out test of Λ_cl: comparing it
with data is a one-parameter choice of unit, which is a fit. **T5 is therefore tested only by
structural criteria (T7), never by misses.** Misses are printed as comparison only.

## Tests

- **T7a (parity of traces).** For every word in B₃ of length ℓ ≤ 8 in σ₁^{±1}, σ₂^{±1},
  tr(w)(−q) = (−1)^ℓ tr(w)(q). Prediction: holds for all words (θ commutes with the Markov trace
  because z is odd).
- **T7b (which units are θ-homogeneous).** Prediction: Λ_cl and Λ_free are θ-homogeneous; E₀ is
  not. Λ_log is outside the ring (transcendental); not classified.
- **T7c (both classical points).** q = ±1 are the two points where h = 0. Prediction: under Λ_cl,
  |Q_β/m_e| has the same limit (3/2) at q → +1 and q → −1. Under E₀ the limits differ:
  3/4 at +1, 0 at −1.
- **T8 (reconnection reading).** Owner prompt: the one Hecke rewrite in the electron's closure
  is a vortex self-reconnection carrying the internal energy. In the closure of σ₁²σ₂
  (conjugate of σ₁σ₂σ₁), track components. Predictions:
  (a) the rewritten pair σ₁² consists of two crossings **between the two different components**
      of the Hopf link, so the h-channel (oriented smoothing of one crossing) is a **merger** of
      the two loops (2 → 1 components), not a self-reconnection of one loop (1 → 2);
  (b) the 1-channel (crossing change) is the 2-component unlink, closure of σ₂;
  (c) at q = 1 the h-channel vanishes and τ_e(1) = z(1) = 1/2: classically the linked pair and
      the unlinked pair have the same trace, and the linking is carried only at order h.
  The third crossing of σ₁σ₂σ₁ is a self-crossing (a kink) of one component.
- **T9 (U-1's factor q).** Predictions:
  (a) **No-go.** If w is θ-homogeneous and w = (q−1)·g with g regular at q = −1, then g(−1) = 0.
      Hence g = q (U-1) is not the leftover of any θ-homogeneous weight; in particular of no
      Markov trace, product or quotient of traces, and no element built from h, z, q^{±1}, [n].
  (b) **Where q comes from.** 1/(q(q−1)) = 1/(q²−1) + q⁻¹/(q²−1): the sum of the even-length and
      odd-length parts of the resolvent Σ_{k≥2} q^{−k}, each θ-homogeneous with pole (q²−1). The
      factor g = q (with no factor q+1) arises only from adding the two parity sectors with
      weights 1 and q⁻¹.
  (c) The Iwahori normalisation T = qσ gives T² = (q²−1)T + q², product of coefficients
      q²(q²−1) = q³h, not q(q−1). q(q−1) is that product only if the Iwahori parameter is q itself,
      i.e. a different variable from the corpus q.

Labels planned: T7a, T7b, T8a–c, T9a–c exact algebra (Derived; T9a in Lean). T7c Derived. The
physical reading of T8 (vortex reconnection) stays a Reading whatever the outcome.

## Literature (read first)

- Liu & Ricca, J. Fluid Mech. 773 (2015) 34, "On the derivation of the HOMFLYPT polynomial
  invariant for fluid knots" (not held): HOMFLYPT obtained from the helicity of a vortex tangle.
  Whether they identify the smoothing term with a reconnection is not checked here.
- Scheeler, Kleckner, Proment, Kindlmann, Irvine, PNAS 111 (2014) 15350, arXiv:1404.6513
  (not held): in reconnecting vortex links and knots helicity is conserved; linking is converted
  into twist and coiling.
- Kleckner & Irvine, Nature Physics 9 (2013) 253 (not held): knotted and linked vortex rings in
  water untie by reconnection.
- Iwahori normalisation T² = (Q−1)T + Q: standard (e.g. Geck–Pfeiffer, *Characters of finite
  Coxeter groups and Iwahori–Hecke algebras*, 2000).

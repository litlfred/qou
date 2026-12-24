# Pre-registration: a value-reading origin of Vol(4₁)/ħ_q² from the Kashaev invariant

Thread "Drive the mass tower formula milestone"; owner tap 2026-12-05 09:49Z
("Yes, pursue Kashaev route"); bean `qou-ku91`; PR #11765. Written before the probe ran.

## Question
`def:mass-identity` compares masses by a value |φ(m)| (`MassReadingForced.lean`). The
proton pin's slope carries `Vol(4₁)/ħ_q²`, an energy-type object (q-volume G, PR #9692).
Is there a **value** reading of the Kashaev invariant ⟨4₁⟩_N = J_N(4₁; e^{2πi/N}),
normalised as in the volume conjecture (unknot = 1), that equals Vol(4₁)/ħ² with
ħ = 2π/N?

## Literature (read first)
- Kashaev 1997 (`kashaev1997`): ⟨4₁⟩_N = Σ_{k=0}^{N−1} Π_{j=1}^{k} |1 − q^j|², q = e^{2πi/N}.
- Andersen–Hansen 2006 (`andersen-hansen2006`, library `arxiv-math-0506456v1`, §4.2):
  ⟨4₁⟩_N ~ 3^{−1/4} N^{3/2} exp(N·Vol(4₁)/2π). The volume conjecture is proved for 4₁.
- PR #9692 (`MuonCarrierHeckeObstruction.lean`): no finite Hecke chart carries Vol/ħ_q²;
  the q-volume G = q∂_q log P is the energy reading of the quantum dilogarithm.

## Predictions (each recorded as holds / fails)
- K1 (value): |⟨4₁⟩_N| / N² → ∞. A value reading of the Kashaev family has exponential,
  not N² = (2π/ħ)², growth, so it is not C·Vol/ħ² for any constant C.
- K2 (log of value): (2π/N)·log⟨4₁⟩_N → Vol(4₁) (≈ 2.0298832), i.e. the log of the value
  is of order Vol/ħ, one power short.
- K3 (energy): the ħ-derivative reading −ħ²·d/dħ log⟨4₁⟩_N, taken as a finite difference
  in N, → Vol(4₁) after the 3/2·log N term is removed, i.e. only the energy reading gives
  the order Vol/ħ².
- K4 (bridge to the substrate): the substrate q₀ is real; matching ħ = log q₀ needs
  N = 2π/log q₀ ≈ 60.2, which is not an integer, and Vol/ħ_q² ≠ Vol/(log q₀)² at q₀
  (ħ_q = 1 − q⁻¹ = ħ − ħ²/2 + …), so the Kashaev route needs a further named step
  even for the energy reading.

## What a positive result would be
A value |φ(·)| of a normalised Kashaev family equal to Vol/ħ² at leading order. If K1
holds, that is excluded for the family itself (invariant: the Andersen–Hansen
asymptotic). No measured value enters; nothing is wired.

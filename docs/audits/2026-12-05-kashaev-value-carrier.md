# Kashaev route to Vol(4₁)/ħ²: a value reading cannot carry it (2026-12-05)

Owner tap 2026-12-05 09:49Z, "Yes, pursue Kashaev route". Bean `qou-ku91`. PR #11765.
Pre-registration (written before the run):
`computations/probes/kashaev_value_carrier/PREREGISTRATION.md`.

## Question
`def:mass-identity` reads masses by value (`MassReadingForced.lean`). The proton pin's
slope carries `Vol(4₁)/ħ_q²`, an energy-type object (PR #9692). Is there a value
reading of the Kashaev invariant ⟨4₁⟩_N, normalised as in the volume conjecture, that
gives `Vol(4₁)/ħ²` with ħ = 2π/N?

## Literature
Kashaev 1997 (sum formula); Andersen–Hansen 2006 §4.2 (library
`arxiv-math-0506456v1`): ⟨4₁⟩_N ~ 3^{−1/4} N^{3/2} exp(N·Vol(4₁)/2π), so the volume
conjecture holds for 4₁. PR #9692: no finite Hecke chart carries `Vol/ħ_q²`.

## Probe (mpmath, 60 dps; script retired to fsh-guts `retired-probes/` on 2026-12-05 for the nonexact-compute ratchet; output kept in `computations/probes/kashaev_value_carrier/probe.out.txt` and in the table below)

| N | ⟨4₁⟩_N / N² | (2π/N) log⟨4₁⟩_N | energy reading 2π·Δ_N(log⟨4₁⟩_N − (3/2) log N) |
|---|---|---|---|
| 50 | 1.13e6 | 2.7342 | 2.028437 |
| 100 | 8.20e12 | 2.4470 | 2.029529 |
| 200 | 6.20e26 | 2.2710 | 2.029795 |
| 400 | 5.04e54 | 2.1668 | 2.029861 |

Vol(4₁) = 2.029883 (cited geometric constant). All four predictions hold:
K1 the value outgrows N²; K2 the log of the value is of order Vol/ħ; K3 only the
ħ-derivative of the log (the energy reading) reaches Vol/ħ²; K4 matching ħ = log q₀
needs N ≈ 60.22 (not an integer), and (log q₀/ħ_q)² = 1.1090, so even the energy
reading needs a further named step from ħ = log q to ħ_q = 1 − q⁻¹.

## Lean
`QOU/Transcendental/MassTheory/KashaevValueCarrier.lean`, sorry-free, axioms
`propext`, `Classical.choice`, `Quot.sound`:
- `KashaevValueCarrier K` (class, **no instance**): the conjecture that the value of
  the family is of order N², i.e. carries Vol/ħ².
- `not_kashaevValueCarrier_of_expGrowth`: any family with `exp(a·N) ≤ K N`, `a > 0`,
  violates it. The Andersen–Hansen asymptotic supplies that bound for ⟨4₁⟩_N with any
  `a < Vol(4₁)/2π`; it is cited, not formalised.

## Verdict
Scope (b) for value readings of the Kashaev family itself (invariant: exponential
growth, Andersen–Hansen). Scope (a) for the wider question: a value reading of some
other object (a normalised ratio of Kashaev values, or a different family) is not
excluded. Consistent with PR #9692: `Vol/ħ²` is reached only by one ħ-derivative, so
the proton pin's slope stays an energy-type factor inside a value-type formula. Nothing
compared with a measured value; nothing wired.

## Update 2026-12-06
The "cited, not formalised" remark above is superseded: the corpus proves the 4₁ asymptotic
sorry-free (`KashaevConstant.lean`, `tendsto_log_kashaev_constant`), so the value no-go is now
unconditional (`not_kashaevValueCarrier_kashaev`). Full write-up, worked example and the
ħ-derivative reading (which does carry `Vol/ħ²`):
[`2026-12-06-kashaev-4_1-explained-and-proved.md`](2026-12-06-kashaev-4_1-explained-and-proved.md).

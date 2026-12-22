# Helium: the Bethe logarithm as a sum over real states — preregistration

2026-12-22, written before the probe first runs. Thread "Derive the Lamb 11/24 and helium".
The owner's message of 2026-12-22 asked threads with follow-up work to keep going. The order of
the follow-ups is on a card (Bethe logarithm first is recommended), and this preregistration
is written while that card is still open. Stacked on PR #14834
(`computations/probes/helium_breit_pauli/`).

## Question

Can the nonrelativistic Bethe logarithm of the helium ground state,

    ln k₀ = Σₙ |⟨0|P|n⟩|² (Eₙ − E₀) ln|Eₙ − E₀|  /  Σₙ |⟨0|P|n⟩|² (Eₙ − E₀),
    P = p₁ + p₂ (energies in Hartree units, ln k₀ quoted in units of the Rydberg as usual),

be computed from the exact Hylleraas machinery of PRs #14785 and #14834? Here the n run
over a ¹P° pseudostate basis, the real excited states reached from the ground state by one
dipole step. The number is a property of the helium spectrum alone and needs no photon
propagator.

## Literature first

- Schwartz, Phys. Rev. 123, 1700 (1961): first helium value, by an integral representation.
- Drake & Goldman, Can. J. Phys. 77, 835 (1999): pseudostate sums in a doubled Hylleraas
  basis; ln k₀(1¹S) = 4.370 160 218(3).
- Korobov, Phys. Rev. A 100, 012517 (2019), arXiv:1905.08248: 4.370 160 223 070 3(3).
- Zhang et al., arXiv:1907.11862 (Hylleraas–B-spline basis); Yerokhin et al.,
  arXiv:2107.06134. These say that a single-scale Hylleraas basis converges slowly, because
  the sum is dominated by high-lying pseudostates (Eₙ − E₀ up to about Z²·10⁴); a basis
  with several exponent scales is needed.
- Hydrogenic check: ln k₀(1s) = 2.984 128 556 in units of Z²·Ry (Drake & Swainson 1990).

## Inputs (named)

- The ground states c_ω and ζ_ω of `helium-hylleraas.witness.json` (PR #14785).
- ¹P° basis: (z₁ φ(r₁, r₂, r₁₂) − exchange) with φ of the Hylleraas form
  r₁ⁱ r₂ʲ r₁₂ᵏ e^{−α r₁ − β r₂}. There are two or more exponent sets (α, β), and the largest is
  at least 10× the ground-state ζ, chosen before the run by the rule in Method. No exponent
  is tuned to the literature value.
- The ⟨δ(r₁)⟩ of PR #14834, used only in the sum-rule check.

## Method (fixed in advance)

- P-state overlaps, Hamiltonian and ⟨0|P|n⟩ in exact rational arithmetic, reduced to the
  S-type radial integrals already used in `helium_hylleraas/` and `helium_breit_pauli/`.
- Pseudostates from the generalised eigenproblem H c = E S c (mpmath to propose, exact
  LDLᵀ inertia to certify every energy in a rational interval, as in PR #14785).
- Exponent rule: set 1 uses α = β = ζ_ω; set k uses α = β = 2^{2k−2} ζ_ω, for k = 1 … K,
  with K = 3 at the smallest basis and K = 5 at the largest.
- ln k₀ is reported for each basis size, together with the numerator and the denominator.

## Consistency checks (must pass, else stop)

1. One electron, Z = 2 (no second electron, the same code path with r₂-dependence switched
   off): ln k₀ within 10⁻³ of 2.984 128 556 + ln Z² = 4.370 423 (Z-scaled hydrogenic
   value).
2. Sum rule: the denominator Σ|⟨0|P|n⟩|²(Eₙ − E₀) equals 2πZ⟨δ(r₁) + δ(r₂)⟩ (with
   ⟨δ(r₁)⟩ from PR #14834) to within 1 %.
3. The Thomas–Reiche–Kuhn sum Σ|⟨0|P|n⟩|²/(Eₙ − E₀)·(2/3)… (oscillator strengths sum to
   N = 2) within 1 %.

## Predictions

4. ln k₀ at the largest basis is within 0.02 of the literature value 4.370 160 (comparison
   only; the literature number enters no formula of the probe).
5. ln k₀ moves by less than 0.05 between the two largest bases.

## Not in scope

The use of ln k₀ in an energy shift. The order-α³ Lamb shift of helium,
(4/3)Zα³⟨δ⟩[ln(1/α²) − ln k₀ + 19/30] + …, comes from the electron self-energy. That is a
virtual-photon loop, which the owner ruling of 2026-11-16 excludes. Any such shift is
computed and **reported apart** as a comparison, never folded into a QOU prediction, until
the owner rules on it.

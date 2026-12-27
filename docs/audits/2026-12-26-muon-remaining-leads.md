# The untested leads left for the muon gap (2026-12-26)

Carl, 2026-12-26: "I have siblings take on any follow-up work." This note takes the leads that the earlier muon notes recorded as not covered.

## Leads, written before any Lean proof

- **R1. The undressed muon is not a singlet.** `2026-12-26-muon-free-dressing-from-symmetry.md` assumes a singlet. An open braid acts on V ⊗ V ⊗ V, so the undressed
  state could be a multiplet M, and a dressing of M can have relations a singlet does not allow. Question: can such a dressing change 1/ħ² by a small amount?
- **R2. A phase in a larger representation of B₃.** `2026-12-26-muon-electron-phase-test.md` closed the rule only for SL₂(ℤ). Question: is there a
  representation in which both the electron and the muon have a phase?
- **R3. L²-torsion as the source of the volume.** It is additive, multiplicative on covers, and a multiple of the volume. Question: does it remove an assumption?
- **R4. A second state with a hyperbolic connector and the same unit s.** It would test the volume assumption alone.

To decide by proof. A measured value is used only afterwards, to say how large a relation would have to be.

## Result: none of the four explains the gap

Lean: `QOU/MassTheory/MuonMultipletDressing.lean`, sorry-free.

### R1: a multiplet does not help

Let the undressed muon be a representation M of total dimension N, irreducible or not, and let F = A ⊗ M be its free dressing. The undressed mass
belongs to all of M, so the law uses the count divided by N. The free dressing gives N/ħ² (`rows_sum` for the rows of one irreducible piece), hence
exactly 1/ħ² again.

Now impose any relation that respects the symmetry, with lowest degree d. A multiplet of some dimension a ≥ 1 is removed in degree d. Multiplying its highest
weight vector by a letter gives a non-zero highest weight vector, because F is torsion-free. So at least a multiplet of dimension a + k is removed in degree d + k
(written argument). The count then falls by a fraction of at least p^{d+1}/N (`count_mul_sq`, `removed_ge`).

So a small correction needs a relation of high degree, for *every* multiplet. With N ≤ 8, which covers all of V ⊗ V ⊗ V, a deficit of 211 ppb needs d ≥ 127.
For a singlet it is 147. This comparison uses the measured ratio and enters no proof. No level that high is known in the theory (PR 19768). The lead is closed.

### R2: no phase in a unitary representation

For real q > 0 the Hecke generators act by real symmetric matrices in the orthogonal form of each representation (cited). Then:

- the electron word σ₀σ₁σ₀ is self-adjoint (`electron_selfAdjoint`);
- the muon word σ₀⁴σ₁⁻¹ and the tau word σ₀⁶σ₁⁻¹ are conjugate to self-adjoint elements (`even_power_conj_selfAdjoint`).

All their eigenvalues are real, so neither the electron nor the muon has a phase, in any of these representations and for any number of colours. The phase i of the electron in
SL₂(ℤ) exists only because that representation is not unitary. The other form of tau, σ₀⁵σ₁σ₀, is conjugate to σ₀³σ₁σ₀³ and is real as well. The lead is closed for the
representations the paper uses. Non-unitary representations other than SL₂(ℤ) are not covered, and nothing in the paper selects one.

### R3: L²-torsion exchanges one assumption for another

If the mass *is* the L²-torsion, additivity and proportionality to the volume follow from theorems. But that the mass is the L²-torsion is a new assumption, and its natural unit is
1/6π, not m_e (`2026-12-26-muon-rule-for-the-unit.md`, S3). The number of assumptions does not fall. It is a possible restatement, not a derivation.

### R4: the second state exists, and it fails

The tau connector is hyperbolic. Under the same law with the same s, m_τ ≤ 2 m_μ (`tau_le_two_mu`, `2026-12-15-tau-connector-bound.md`), which measurement excludes. So the
three assumptions of the muon law cannot all hold for tau. The earlier summary said that no second state is known; more exactly, the one candidate contradicts the law.
**The muon law is therefore a statement about the muon alone, and this is the strongest evidence against its assumptions so far.**

## What is left for the 211 ppb

No untested lead remains in these notes. Progress needs an input the paper does not have now. One of these would do:

1. a reason for a relation in the dressing at one particular degree of 127 or more, stated before computing its size;
2. a reason why the muon obeys the volume law and tau does not. It would have to change one of the three assumptions, and could then change the muon as well;
3. a better measurement. The gap rests on the hyperfine theory of muonium. The independent moment ratio shows it at only 2.1σ.

## Literature

- Wenzl, *Hecke algebras of type A_n and subfactors* (1988), and Hoefsmit's seminormal form: orthogonal form of the Hecke representations for real q > 0.
- Lück and Schick, arXiv:math/9805070: L²-torsion as a multiple of the volume.
- Artin and Schelter, *Graded algebras of global dimension 3* (1987): Hilbert series of quantum polynomial rings, for the count of a free dressing.
- Corpus: `TauConnectorMonodromy.lean`, PR 19768 (level cut-offs), PR 19812 (degree of a relation for a singlet).

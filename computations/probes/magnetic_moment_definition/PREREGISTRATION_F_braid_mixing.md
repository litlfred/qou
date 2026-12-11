# Pre-registration F: does the braid algebra force mixing of the magnetic and axial operators?

Written 2026-12-03 before `braid_mixing_probe.py` was written or run. Owner question: "In the
magnetic moments, do we see any mixing from the braid operator algebra relations?", with the
operator dictionary (PR #10957, `docs/audits/2026-12-03-nuclear-operator-dictionary.md`).

## Objects (fixed now)

Nucleon space `V^{⊗3}(spin) ⊗ V^{⊗3}(isospin)`, same Ř, coproduct and proton p as #10937.

- `M_S = Σ_i σ_z^{(i)} ⊗ 1` (isoscalar magnetic), `M_V = Σ_i σ_z^{(i)} τ_3^{(i)}` (isovector
  magnetic). The constituent moment is `M = M_S/6 + M_V/2`.
- The axial (Gamow–Teller z) operator is `A = Σ_i σ_z^{(i)} τ_3^{(i)}`. **It is the same matrix
  as `M_V`.** This is a definition-level fact, recorded before computing, and it is the reason
  one G is shared.
- `W = Σ_{i≠j} σ_z^{(i)} τ_3^{(j)}` (two-body spin-flavour channel); `H_s H_i = M_V + W`.
- Braid actions, each with two generators on three strands: spin-only `Ř_i ⊗ 1`, iso-only
  `1 ⊗ Ř_i`, mirror `Ř_i ⊗ Ř_i⁻¹`, chiral `Ř_i ⊗ Ř_i`.

## Tests and predictions

1. Relations hold: Hecke quadratic `(Ř − q)(Ř + q⁻¹) = 0` and braid relation on each factor.
2. `[M_S, X] = 0` for every X in the four actions (Ř commutes with Δ(K), hence with H).
3. `[M_V, X] ≠ 0` at q ≠ 1 for all four actions; at q = 1 it is zero for the mirror/chiral
   (simultaneous permutation) and nonzero for spin-only and iso-only.
4. **No N–Δ mixing:** every braid operator preserves the `U_q ⊗ U_q` isotypic labels
   `(j_s, j_i)` (quantum Schur–Weyl), so `<Δ|X|p> = 0` for the spin-3/2 isospin-3/2 states,
   for every braid word X. The operator `M_V` itself does connect p to Δ (the N→Δ
   transition moment is nonzero).
5. **First-order exchange term vanishes:** X and M_V are real symmetric matrices, so `[X, M_V]`
   is antisymmetric and `<p|[X, M_V]|p> = 0` for every X.
6. Second order, `<p|[X,[X,M_V]]|p>`, is reported for each action. It needs a coefficient
   (an energy or time) that QOU does not define, so it is reported, not scored.
7. The mixing the braid algebra does produce is inside the 4-dimensional multiplicity space of
   the `(1/2, 1/2)` highest-weight states. Report the 4×4 matrices of `M_V` and of each action
   there, and say which actions move p.

Exact arithmetic at `q^{1/2} = 21/20` (sympy), and q = 1. No measured value enters.
Nothing is fitted. Every number is recorded whichever way it goes.

## Where a new definition would need the author

Any nonzero second-order term (6) needs a nucleon Hamiltonian built from crossings, with its
coefficient. That is a new definition, and the author decides it.

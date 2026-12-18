# N43 clause (c) and N63's cut pulled back to ring statements (2026-12-18)

Thread "Pull back N43 and N63's cut". Nothing wired, no model number changed, no measured value in any statement.
Lean (ring-first, sorry-free, `#print axioms`: propext, Classical.choice, Quot.sound; Lean 4.24.0 + Mathlib f897ebcf):
`QOU/StandardModel/N63CouplingCutFiniteness.lean` and `QOU/MassTheory/SpinOrbitReebLiftPolynomial.lean`
(the latter imports `SpinOrbitLorentzChannel.reebLift_sq`, PR #14181).

Register rewording on the owner's card tap 2026-12-18 21:12Z, verbatim "PR plus reword both rows". Both rows stay counted.

## N63: the cut is the finiteness of the couplings

File `QOU/StandardModel/N63CouplingCutFiniteness.lean`. Degrees are doubled mass dimensions (fermion 3, scalar 2, F 4, ∂ 2, D₂ = 8).

* `support_add_mem`, `zero_mem_support`: the degrees carrying a nonzero coupling in a ℤ-graded coupling ring
  with no zero divisors form an additive monoid.
* `cut_tfae` / `cut_tfae_ring`: if some operator has degree D, multiplying by a singlet of degree p > 0 maps
  operators to operators, and operator degrees are ≥ 0, then these are equivalent:
  1. **the cut**: every operator with a coupling has degree ≤ D;
  2. **finitely many operator degrees carry a coupling** (finitely many couplings, given finite-rank pieces);
  3. **no coupling has negative degree** (no inverse mass scale among the couplings).
  Proof idea: one coupling of degree −e < 0 has powers in every degree −ne, which couple the operators
  D + n e p for all n.
* `canonical_weights`: fermion 3/2, scalar 1, field strength 2, potential 1 follow from D = 4 and the orders
  of the kinetic terms (first-order Dirac, second-order scalar, F², F = dA).
* `tensor_rank_sum`: degree-k rank of Vac ⊗ Vac̄ at n = 2 is C(k+3,3) (GK dimension 4);
  `koszul_dual_ranks`: Λ_q ⊗ Λ_q has ranks 1, 4, 6, 4, 1 (socle degree 4).

**Verdict.** D and the weights are derived from 3(b) plus the kinetic orders (reading D = GKdim is a Reading).
The cut itself is not derived, but it is equivalent to a finiteness premise, "the action has finitely many
couplings", the same kind of statement as 3(b). The register now states that premise (owner tap above).
Caveat: needs a coupling ring without zero divisors; physical masses are units in R (λ̄_π = 1/m_π in N47), so
"no negative degree" must be read on the couplings, not on all of R.

## N43: clause (c) is "the Reeb lift is a polynomial in the well"

File `QOU/MassTheory/SpinOrbitReebLiftPolynomial.lean`.

* `comm_pow_succ`, `comm_aeval`: if the well gradient [D, W] commutes with W (true for radial multiplication
  operators), then [D, p(W)] = p'(W)·[D, W].
* `reebLift_sq_poly`: with Γ² = 1, D odd, W even, (aD + p(W)Γ)² = a²D² + a·p'(W)[D, W]Γ + p(W)².
  The l·s source is p'(W) times the well gradient (the Thomas form (1/r)dV/dr).
* `reebLift_sq_linear` (p = λX): one constant λ; `reebLift_sq_const`: a constant lift has no source
  (recovers `reebLift_sq_of_comm` of PR 14181).

**Verdict.** Clause (c) ("shared radial length scale") becomes the ring statement M ∈ R[W]; for a well with
simple spectrum that is the double-commutant condition "every symmetry of the well is a symmetry of the lift"
(cited, not formalised). Then (b)–(d) live in one polynomial p, one ring element λ if p is linear. A nonlinear p
makes the effective strength depend on the well depth, so A-dependence needs no new constant per A; this is
structural only and does not choose p. The Lorentz-split factor 2 (PRs 14181, 14200) is unchanged: the corpus
well is still scalar-channel only. N43 stays counted.

## Also checked, not pursued
C-parity route: V_V is C-odd and V_S is C-even, so V_V − V_S = −(antiparticle well). Read through the deck
(N32's bit), this only constrains Γ-coupled coefficients; it cannot create the missing identity-coupled term.

## Follow-up: the factor 2 with a non-scalar well and a Reeb source

File `QOU/MassTheory/SpinOrbitSplitWithReebSource.lean` (sorry-free, imports Mathlib only; axioms propext, Quot.sound). Added on the owner's card tap 2026-12-18 22:30Z, verbatim "Add to PR 15637" (#15637 had merged, so it lands in a follow-up PR). The N43 row is not reworded. Total leading σ·L coefficient
c = −A + (k − s): A is the channel-blind Reeb source (P4 of PR 14181), and k, s are the vector and scalar slopes.
* `total_balanced_eq_two_mul_iff`: balanced (s = −k) is exactly twice vector-only iff A = 0.
* `total_split_ratio`: for s = σk, c = r·c_vector iff (r − 1)A = (r − 1 + σ)k. With no source the ratio is 1 − σ
  (`split_ratio_no_source`); a nonzero A pulls the ratio away from it.
* `poly_balanced_eq_two_mul_iff`: with the polynomial lift, A = a·p'(w), and the factor 2 holds iff p'(w) = 0.
  That is exactly where the lift has no l·s source.

Verdict: a non-scalar well (k ≠ 0) is needed for any well-borne factor, and the split sets the factor to 1 − σ.
But the factor 2 can be the Lorentz split of the *total* strength only where the Reeb lift is locally constant.
Where κ = q − 1 comes from the Reeb term, the split gives no exact 2. So N43's 1/2 cannot be the Lorentz split
and also ride on a live Reeb source. The two readings exclude each other. N43 stays counted.

# F9h pre-registration: per-pair ports at colours k ≥ 2 (research only)

Committed before any F9h computation. This is the lead's option 2 from the F9e card, taken as research only:
nothing is adopted. Owner rule #10604 applies: formalise first, and add no new selection.

## Object (fixed here)

Each nucleon has two adjacent strand pairs, (0,1) and (1,2), and each pair gets a port. At colour k the slot algebra
of a pair is the image of the 2-strand braid group on V_k ⊗ V_k. For generic q this is commutative, spanned by the
orthogonal channel idempotents P_c, c = 0, 2, …, 2k.

* The conditional expectation is E(W) = Σ_c λ_c P_c, with λ_c = ω(W P_c)/ω(P_c).
* The paired fidelity is R̂_pair = Σ_c π_c λ_c² / (Σ_c π_c λ_c)², with π_c = ω(P_c). A word's own dagger does not
  enter.

Lean (`f9h_pair_port.lean`, proved before any number):
* `pairRhat_ge_one`: R̂_pair ≥ 1 (weighted Cauchy–Schwarz), so x = 1/R̂ ∈ (0,1].
* `pairRhat_const`: R̂_pair = 1 for a constant λ.

Cluster decomposition is `port_cluster` (F9d), because the pair slot lies inside one nucleon.

## Computation

The block-tree basis of F9e is used. With S_c(Y) = Σ_cs ∏_{j≠i} t_j(c_j) O(cs) t_i^{pair,c}(cs_i):

* t_i^{pair,c} is the block trace restricted to the pair channel. For pair (0,1) this is the path label j₂ = c. For
  pair (1,2) it is the trace with the projector U[:,c]U[:,c]ᵀ, using F7's recoupling matrix.
* R̂_pair = S(1) Σ_c S_c(W)²/S_c(1) / S(W)². Here S_c(1) is the vacuum value: empty words and no coupler.
* Non-pure R33 couplers use F9e's cyclic product Z_i.

**Validation, required before any number is read:** k = 1 against the TL per-pair ports of F9e. The piece values are
p 1.0723, 3.9164 and n 1.0402, 5.2696, and the ⁴He T1 Ursell sums are u₂ −3.516, u₃ 0.082, u₄ 0.317.

## Reported

* Per-pair L_k = Σ_{i,pairs} ln(R̂_bound/R̂_piece) for k = 1, 2, 3, and the Ursell sums u₂, u₃, u₄ (stretch sign:
  > 0 binds).
* Whether u₄ > u₃ > 0 with u₂ > 0 occurs at any k.
* Chart-free ratios to ²H. AME is a diagnostic only.
* The tail in form S is rigorous; L is a truncation, flagged.

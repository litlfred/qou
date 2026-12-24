# Preregistration: per-edge braid algebra, pair-isospin channels, and ΔB (³H, ¹⁴C)

Written 2026-12-03, committed before `edge_isospin_channel_probe.py` exists or is run.
Thread "Compute edge braid algebras for binding". Follows PR #10932 (binding pieces),
PR #10954 (weight-space twist, negative), PR #10923 (n–p Type-B kernel, negative).

## Question (owner, 2026-12-03 13:41Z)

"Now that we are computing the braid operator algebras on all of the edges, can't we close
the remaining binding energy issues?" Read as: put the bond letter of one edge (two nucleon
blocks, six strands, H₆(q)) into the Jimbo representation on (ℂ²)^{⊗6}, split it by pair
isospin, and see whether the per-edge values give (i) a strong charge-symmetry breaking for
³H → ³He and (ii) the T(T+1) term ¹⁴C → ¹⁴N needs.

## Setup (all chosen from the corpus before running; nothing tuned)

* Jimbo Ř (σ eigenvalues q, −q⁻¹), quantum trace with K = diag(q, q⁻¹) per strand. This is the
  convention-D Markov trace (z_D = q³/(q²+1)); checked in the probe, and checked against
  `bond_word_options` values L₂(V³) = 0.0015039697629465839…, L₂(e) = ln[2].
* Free word F = V(0)³V(3)³, V(s) = σ_s σ_{s+1}⁻¹. Bond letters X on the interface:
  V(2)³ (ruled option B), e = q − σ₂, T = (σ₂+σ₂⁻¹)/2, σ₂, B10 and its reverse. All reported;
  none adopted beyond what is already ruled.
* Nucleon blocks: projector P_A P_B onto block isospin ½ (U_q Casimir on strands 0–2, 3–5).
  Pair channel Π_T, T ∈ {0, 1}, from the total U_q Casimir. Channel ratio
  r_T(X) = tr(Π_T P_A P_B F X) / tr(Π_T P_A P_B F), w_T = −ln r_T (per-bond log binding).
* q₀ = proton pin, mpmath 60 dps. q → 1 values from the same code at q = 1 + 10⁻²⁰ are labelled
  as limits, not proofs.

## Expectations (before computing)

* **E1 (theorem-type, expect exact).** For every X in H₆(q), r restricted to the pair channel T
  and one weight T_z does not depend on T_z: X F commutes with U_q(sl₂), so on the isotypic
  part it is 1 ⊗ M. Hence pp = nn = np(T = 1) for the edge: charge symmetry **and** charge
  independence are theorems of the edge readout, not hypotheses. Numerical differences
  ≤ 10⁻⁵⁰.
* **E2 (likely negative for ³H).** Since every edge is isospin-invariant, the strong ΔB for a
  mirror pair is exactly zero for any graph and any bond letter (Weyl reflection maps T_z ↦ −T_z
  inside each multiplet). Checked numerically on nine strands in the weight spaces T_z = ±½.
  So the per-edge computation **cannot** move ΔB(³H) = 0.948 MeV; the whole ³H residual stays
  in the Coulomb term (shape, cell radius c selected). Charge-symmetry breaking needs a
  non-equivariant ingredient; the only one in the model is the EM charge.
* **E3 (edge does separate pair isospin).** w₀ ≠ w₁ at q₀ for every letter except possibly σ
  and T on a single crossing (whose plain trace ratio is block-independent, `ratio_eq_tr2`;
  I expect the channel split to survive anyway because Π_T is not a product of block terms).
  I do not predict the sign. I expect |w₀ − w₁| for V(2)³ to be small, O(h⁴) like L₂ itself.
* **E4 (likely negative for ¹⁴C).** A T(T+1) term appears from per-edge values only if every
  pair bonds equally (complete graph): Σ_{a<b} t_a·t_b = [T(T+1) − 3A/4]/2, giving
  B ⊃ E·(w₁ − w₀)/2 · T(T+1). The ruled atom word is a chain (A − 1 bonds), and
  coordination saturation excludes the complete graph, so on the ruled graph the sum is not a
  function of T and needs the nucleus state (gap G5). I will report the complete-graph
  coefficient as a function of the energy unit, compare it with the diagnostic κ* = 1.208 MeV
  from PR #10932 (comparison only), and adopt nothing. I expect the V(2)³ value to be far
  below κ* with either E₀ arm.

Comparison values (AME2020, ENSDF 2.313 MeV analog spacing) enter only printed comparisons.

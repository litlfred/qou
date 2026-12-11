# Preregistration: chiral holonomy of the braid connection on the smallest nuclear cycles

Date: 2026-12-03 (committed before the probe is written or run).
Thread: "Test chirality and torsion in nuclear energies". Owner hypothesis (verbatim): *"There is
something chiral there that we are not accounting for when we were computing things like the
binding energy and the activation energy and the rebound energy"*, and the extension *"when you
have the tetrahedron it can store chiral energy in higher Q towers"*.

## Hypothesis under test (stated as a conjecture, not adopted)

A handed holonomy of the Hecke/braid connection around a cycle of the nuclear graph contributes an
energy term that is odd under mirror (σ ↦ σ⁻¹, equivalently q ↦ q⁻¹ at the level of block
scalars), and this term separates pp, nn and np (charge-symmetry breaking, CSB) or the two
orientations of the tetrahedron.

## Setting (no number fitted, no measured value used)

* `V = C²` with the Jimbo braiding Ř (eigenvalues `q`, `−q⁻¹`), acting on `V^{⊗n}`, `n = 3, 4`
  (³H/³He triangle, ⁴He tetrahedron at nucleon level). Exact sympy in a symbolic `q`.
* Isospin weight `μ = T_z`: the Cartan weight of `V^{⊗n}`.
* Cycle holonomies: triangle `c₃ = σ₁σ₂` (`c₃³ = Δ²` in `B₃`), tetrahedron faces (the three-strand
  sub-braids) and the Hamiltonian 4-cycle `c₄ = σ₁σ₂σ₃` (`c₄⁴ = Δ²` in `B₄`).
* "Chiral energy" of a holonomy `x` on a block: `ln |eigenvalue|`, compared with its mirror.
  No energy scale is attached (no Λ, no m_e): results are in units of `ln q`.

## Expectations (written before computing)

* **E1 (charge symmetry of every braid holonomy).** For every word `w` of length ≤ 4 in
  `σ_i^{±1}` on `n = 3, 4`: `tr(w |_{V_μ}) = tr(w |_{V_{−μ}})` exactly. Reason expected:
  Jimbo–Schur–Weyl duality, `V^{⊗n}_μ ≅ V^{⊗n}_{−μ}` as `H_n(q)`-modules. If E1 holds, no braid
  holonomy, chiral or not, can produce CSB in a weight-space trace.
* **E2 (Cartan weighting is the only isospin–mirror coupling).** With the quantum-trace weight
  `K^{⊗n}`, `K = diag(q, q⁻¹)`: `tr(K^{⊗n} w |_{V_μ}) / tr(K^{⊗n} w |_{V_{−μ}}) = q^{4μ}` for
  every `w` with nonzero trace, i.e. word-independent; mirror inverts it.
* **E3 (smallest-cycle moduli).** `n = 3`: on the `T = ½` block `c₃` has eigenvalues the two
  primitive cube roots of unity (modulus 1, zero chiral energy, mirror-invariant modulus); on
  `T = 3/2` it is `q²` (mirror `q⁻²`). `n = 4`, `T = 0` block `(2,2)`: `c₄` eigenvalues have
  modulus 1 and every face `c₃` has modulus 1. So at nucleon level the ³H/³He block and the ⁴He
  ground block carry zero chiral holonomy energy.
* **E4 (tetrahedron orientation).** The planar tetrahedral network value (quantum 6j symbol,
  all admissible twice-spins ≤ 3) is invariant under `q ↦ q⁻¹`: left- and right-handed
  tetrahedra have the same value. A handed difference appears only through framing twists
  `θ_j^{±1}`, `θ_j = q^{j(j+2)/2}` (twice-spin `j`), whose log grows quadratically with `j`.
* **E5 (a chiral holonomy does exist, isospin-blind).** For the non-amphichiral cycle word
  `σ₁³` the Markov (quantum) trace differs from its mirror at generic `q`; by E1 the difference is
  the same on `V_μ` and `V_{−μ}`.

## What would refute

E1 failing for any word (a weight-space trace that tells `μ` from `−μ`) would show a CSB channel in
the braid connection itself and would refute the Schur–Weyl reading. E3 failing would mean the
smallest nuclear cycles do carry chiral energy at nucleon level. E4 failing would mean the two
tetrahedron orientations differ without any framing.

## Not done here

No Lean, no content block, no dashboard row, no wiring. Which level (`n = A` or `n = 3A`) a
nucleus uses, and whether its operator contains `Δ²`, are open (gap G5) and are not decided.

---
# qou-8w53
$schema: bean/1.0.0
title: 'GAP: d = 4 for the gauge field is chosen; Bring''s 4 and the vacuum-algebra 4 are different formulas'
status: todo
type: task
created_at: 2026-12-26T12:28:15Z
updated_at: 2026-12-26T12:28:15Z
parent: qou-8lxd
---

**Finding (2026-12-26, thread "Attack the α_s conditional"), from main at 2026-12-26.** The open bean qou-4rhd needs a spin-one gluon and d = 4: the gauge-loop numerator 11 holds iff d = 4 (branch `claude/gauge-loop-eleven-dimension-2026-12-26`). Question: where does the 4 come from? Two places on main give a 4. They are different formulas, and neither is shown to be the dimension of the space the gauge field lives on.

**Source A: Bring's lattice (N64).** The lattice is A₄* on the zero-sum hyperplane W₄ = {Σx_i = 0} ⊂ R⁵, and W₄ has dimension 5 − 1. By the N34 clause (owner, 2026-12-25), the five coordinates are the weights of **5** = W ⊕ V, with S₅ the Weyl group. So this 4 is rank W + rank V − 1 = 3 + 2 − 1: the Cartan of sl₅, i.e. A₄* is the SU(5) weight lattice. Proved on main: S₅ isotropy (the unique invariant quadratic form), the lattice uniqueness {A₄, A₄*}, and the H₅(q) isotropy. **Chosen:** that this lattice carries the 4D gauge, fermion and Hodge actions. The N64 row says *"The lattice adopted here is Bring's A₄* lattice"*.

**Source B: growth of the vacuum algebra (N63 row, Lean `MathlibExt.SlotFockTrace.conv_succ_eq_choose`).** The degree-k rank of Vac(V) ⊗ Vac(V̄) is Σ_{i+j=k}(i+1)(j+1) = C(k+3,3), so its GK dimension is 4. This 4 is 2·rank V, with rank V = 2 derived from the observability axiom 3(b) (Noetherian iff n = 2). **Chosen / unproved:** that GK dimension is spacetime dimension. The N63 row states it only as "matching". No theorem relates the GK dimension to the base of a gauge bundle or to a heat-kernel spectral dimension. Also, the count holds for any two rank-2 PBW algebras, so it does not use that the second factor is the conjugate.

**Are they the same 4?** Not provably. A = rank V + rank W − 1, B = 2·rank V. They agree iff rank W = rank V + 1, which is a coincidence of the derived ranks (2, 3). No map on main relates W₄ to Vac ⊗ Vac̄. A third count, the 2-spinor dimension of V ⊗ V̄, is (rank V)² = 4. It agrees with B iff rank V = 2: 2n = n² iff n = 2 for n > 0. That is the closest structural tie, and it is still not on main as a statement about the gauge field.

**Tension noticed.** The Bring chapter calls z = x₀/x₁ ∈ P¹ "the spacetime ratio", with x₂, x₃, x₄ the colour coordinates (`color-elliptic`, `color-tube-coordinates`, `color-bundles`). N64 puts 4D spacetime on all of W₄, which contains the colour directions. These two readings of Bring's coordinates do not agree, and neither is derived.

**Verdict:** d = 4 for the space the gluon lives on is an identification someone chose: N64's "adopted" lattice, with B as supporting arithmetic. It is not forced on main.

**One statement that would close it (proposed, not proved):** the gauge fluctuation operator of the model (the q-Laplacian / heat-kernel generator of N64) acts on Vac(V) ⊗ Vac(V̄), and its heat trace has small-t growth t^{−d/2} with d = GKdim(Vac(V) ⊗ Vac(V̄)) = 2·rank V. Equivalently: spectral dimension = GK dimension for that operator. With rank V = 2 from 3(b), this gives d = 4 from the axiom. Two halves are missing: (i) the gluon's operator lives on Vac ⊗ Vac̄ (an identification today), and (ii) spectral dimension = growth dimension for it (a theorem to prove; Weyl-law type).

No Lean added: the arithmetic coincidences are trivial and would add nothing. Open gap: keep todo, never close.

### Update (2026-12-26T13:10Z): the heat-trace half, measured and proved
On branch `claude/vacuum-heat-spectral-dimension-2026-12-26` (commit 4d3b61122c1, no PR, waiting for a card), `BraidKnotOctonion/QuantumPlaneHeatSpectralDimension.lean` checks lean-direct with exit 0, no sorry, standard axioms, over any strictly ordered commutative ring. The natural q-Laplacian is the cleared Casimir (`casimir_on_degree`), with eigenvalue E_m = q^{m+1}+q^{-(m+1)}−q−q^{-1} on degree m (rank m+1); on Vac⊗Vac̄ the eigenvalue is E_m + E_n.
- `eigen_factor`: E_m = (q−1)² q^{-(m+1)} [m]_q [m+2]_q, and at q = 1 this normalises to m(m+2) (`eigN_one`).
- `eigen_ge`: E_m ≥ q^m − 2. `modes_below`: for q > 1, E_m + E_n ≤ q^K − 2 ⇒ m, n ≤ K, so the mode count below Λ is ≤ C(K+2,2)² with K ≈ log_q Λ: polynomial in log Λ.
- `classical_modes_below`: at q = 1 the count grows like Λ², i.e. dimension 4.
**No-go (generic q):** at every fixed q > 1 the strict small-t heat-trace dimension is 0. The growth dimension 4 equals the heat-trace dimension only at q = 1.
Probe `computations/probes/vacuum_heat_spectral_dimension/probe.py` (mpmath, local d(t) = −2 dlogΘ/dlog t): at q₀ = 1.10998 the peak is d = 3.710 at t ≈ 3.5; q = 1.05 gives 3.859; q = 1.01 gives 3.971; q = 1.001 gives 3.997. In the UV, d(t = 1e−6) = 0.599 for every q (log growth). The 4D window is 1 ≲ t ≲ 1/ln(q)² (≈ 92 at q₀), and d = 4 is reached only as q → 1. So "spectral dim = GK dim" fails at q₀, which weakens the closing statement proposed above: the most it can give is d ≈ 3.71 at q₀, or 4 in the q → 1 limit.
Tension card posted to Carl (Bring chapter vs N64); exact before/after text in /mnt/project-files/alpha-s-conditional-2026-12-18/bring-n64-spacetime-tension.md.

### Update (2026-12-26T17:20Z): log-scale half merged; what is still missing
PR #20059 (merged) adds `BraidKnotOctonion/QuantumPlaneLogWeylDimension.lean` (`eig_le`, `modes_window`, `window_gap`, `mode_count_box`): at every q > 1 the mode count below Λ lies between two quartics in log_q Λ, so its degree is 4 = GK dim. PR #19900 (merged) carries the heat-trace no-go (dimension 0 at q > 1). Owner tap 16:36Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMXQq2xvGKxAi8VmsG3ZmPiL): record it, d stays chosen, because picking a spectral notion because it gives 4 would be selection against the target. Prior art: Chakraborty–Pal math/0201004 (linear spectrum keeps the classical dimension; q-number spectrum gives 0).
**No untried route remains on main.** The two 4s are different algebras: GK(Vac(V) ⊗ Vac(V̄)) = 2·rank V, while Bring's W₄ is the zero-sum hyperplane of the 5 = W ⊕ V, i.e. rank V + rank W − 1 (GK of the q-symmetric algebra on the 5 is 5, minus one central coordinate). They agree only because rank W = rank V + 1. What is missing, any one of which would reopen this: (a) a theorem that the gluon's fluctuation operator acts on Vac ⊗ Vac̄ (today an identification); (b) a principled reason, not the target, to choose a degree-scale spectral dimension over the heat trace; (c) a structural map W₄ ↔ Vac ⊗ Vac̄, which would need rank W − 1 = rank V to be derived rather than coincident.

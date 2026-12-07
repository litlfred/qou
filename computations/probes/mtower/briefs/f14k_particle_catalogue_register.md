# F14k: particle catalogue by level — pre-registration

Committed before computing. Sibling F14, 2026-12-01. Owner ruling 2026-12-01 (owner-rulings row "Particle
catalogue by level …", #10790), relayed by the lead.

## Object

- V = ℂ²; the braid image on V^⊗n is TL_n (R-TL, owner ruling).
- Blocks are two-row shapes (n−k, k), k ≤ n/2. Size d(n,k) = C(n,k) − C(n,k−1), the spin multiplicity. Σ_k d² = Catalan(n).
- Each block is realised exactly by the TL standard (cell) module on link states with k cups:
  - e_i acts diagrammatically, with loop value δ = −A² − A⁻²;
  - σ_i^{±1} = A^{±1}·1 + A^{∓1}·e_i, the Kauffman convention of the corpus `jonesClosedBraid`.
- Arithmetic is exact over ℚ, at A = 2 (δ = −17/4, generic).
- Levels n = 1..6.

## Confinement criterion: reported, not picked

Corpus: `knots-particles-confinement/confined-particle.md` defines confined(P, q) ⇔ "the matrix Frobenius PSD cone admits
a feasible Φ* ⪰ 0". The program is `mass-theory/confinement-sdp.md`:
- ⟨π_λ, Φ⟩ ≥ 0;
- the adjacent-pair PSD condition;
- tr Φ = n_target.

**Pre-registered finding, to be proved in Lean:** Φ = (n_target/N)·I is feasible for every T and every word, since
⟨π_λ, cI⟩ = c·tr π_λ ≥ 0 for a PSD projector. So the predicate is the same for all words and filters nothing.

The corpus examples also disagree with the lead's particle list:
- photon: the corpus has [1_{B₄}] at n₀ = 4; the lead has H₃;
- electron: the corpus has σ₁³ (trefoil) at n₀ = 2; the lead has σ₀σ₁σ₀ at n = 3.

Both are reported and neither is chosen. With no discriminating filter, the catalogue below is over ALL words, flagged as such.

## Measures per block (n, (n−k, k))

- G1, algebra generation: whether the generators σ_i (length 1) generate End(block). Expected yes, by irreducibility at
  generic A (Burnside). Checked as: the span of all words of length ≤ L reaches d² for some L.
- G2, linear span: the minimal word length L* at which the images of all words of length ≤ L* span M_d (rank d²).
  Also: the number of distinct images at length ≤ L*, and a lexicographically-first shortest spanning set, built
  greedily over words ordered by (length, lex). Signed generators σ_i^{±1} are allowed.

## Particle matching (the lead's list; anything else is "unassigned")

- meson = Hopf σ₀^{±2} at n = 2;
- photon: the H₃ span {1, σ₀, σ₁, σ₀σ₁⁻¹};
- electron σ₀σ₁σ₀ at n = 3;
- gluon octet in (3,1) at n = 4, as Jucys–Murphy eigenvectors (owner ruling).

For each, report which blocks the word acts on non-scalarly, and its eigenvalues there. The (3,1) Gelfand–Tsetlin
eigenbasis gives the 2 + 6 structure as the Cartan plus root count: d² − 1 = 8.

## Lean (cheap)

- Block sizes and Σd² = Catalan(n) for n ≤ 8, by `decide`.
- Triviality of the confinement feasibility: c·I with c ≥ 0 meets every per-block Frobenius constraint for PSD π_λ.

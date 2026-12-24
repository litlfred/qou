# q-order of dimension-5/6+ operators: handoff notes (2026-12-13)

Scope (a): design notes and a preregistration only. No computation was run, nothing is wired, no Derived claim, no measured value enters any proof. Written by a thread stopped early at the coordinator's request so an Opus thread can take over.

Owner questions (verbatim): "Do the other ones have a high order of Q power? We can't just ignore them" / "And we don't need everything. We just need the braid relations." / "These generate the higher actions."

## 0. Inputs read
- `forces-catalogue/2026-12-12-forces-and-vertex-operators-catalogue.md` (project files): generators in use are photon word 1+φ₀σ₀+φ₁σ₁+φ₀₁σ₀σ₁⁻¹, strong vertex V=σ₀σ₁⁻¹ (V³ writhe 0), weak W=σ₀⁴∈B₂, electron σ₀σ₁σ₀, Higgs T(2,8), Z T(2,6).
- `sm-ledger/2026-12-13-sm-term-ledger.md`: 36 operator rows (27 renormalisable terms, 8 beyond-SM, 1 dichotomy).
- Not read: beans mount (unavailable), sibling threads' output beyond those two files. No corpus_search run. Literature: EFT power counting (dim d suppressed by Λ^(4−d)); Warsaw basis, Grzadkowski et al. 2010: 59 classes = X³ 4, H⁶ 1, H⁴D² 2, ψ²H³ 3, X²H² 8, ψ²XH 8, ψ²H²D 8, ψ⁴ 25.

## 1. Proposed definition of "order in q" (not yet checked in the corpus)
Work in H_n with T_i² = 1 + hT_i, T_i⁻¹ = T_i − h, h = q − q⁻¹ (≈ 0.209 at q₀, a comparison number only). Dimension d is a separate grading (field content); the h-order is a filtration of the vertex word.

Defensible: h-valuation of the expansion of a word in the standard T_π basis (coefficients in Z[h]), measured as departure from the classical (h=0, symmetric-group) vertex: ord_h(w) = val_h(w − T_{π(w)}). Crossing count and strand count are kept as separate columns, not conflated with h-order. The Kashaev/Habiro level was not examined.

## 2. Claims to test (derived on paper, unverified by code)
1. Z[h]-algebra: val(xy) ≥ val(x)+val(y). So orders are superadditive under products of generators: higher-dimension composites are never LESS suppressed than the sum over their generators.
2. Plain valuation of a product is NOT additive (σ² = 1+hσ, so (1+hσ)² has valuation 1). Additivity holds for the CONNECTED m-body part. Write each inverse letter σ⁻¹ = σ − h·1 and each pure-braid generator σ² = 1 + hσ; the part multilinear in m marked defects is h^m times a word with those letters deleted/contracted. Its leading symbol at h=0 is a group element of S_n, hence nonzero, so the connected h-order is EXACTLY m. This is the owner's "sum over the generators used".
3. Braid-relation classes: (i) far commutation σᵢσⱼ=σⱼσᵢ (|i−j|≥2): disjoint products, plain valuation = min of factors, connected order = sum; ψ⁴-type contact products. (ii) braid relation σᵢσᵢ₊₁σᵢ=σᵢ₊₁σᵢσᵢ₊₁: the three-strand vertex (electron, photon), classical, no h. (iii) Hecke quadratic: the only source of h. Candidate map: X³ ↔ V³ (exists in the repo, V³ = γ(0,0,qh)γ(0,0,−q⁻¹h)); ψ⁴ ↔ (i)/overlapping products of two currents; classes needing D, or H^k with k≥3 have no vertex word in the corpus (H = T(2,8) link is a knot, not a vertex word; no derivative operator) and are GAPS, not suppressed.

## 3. Preregistration (to run next)
Code: exact integer arithmetic, own H_n implementation (sympy is not installed; right-multiply rule T_πT_i = T_{πs_i} if length rises, else T_{πs_i} + hT_π). Words: σ₀, V, V², V³, σ₀⁴, σ₀⁸, σ₀σ₁σ₀, V·V disjoint (H_6, supports {0,1},{3,4}), V(0,1)V(1,2) (H_4). Report per word: crossings, strands, plain h-valuation of w−T_π, connected order via marked-defect expansion, leading symbol nonzero yes/no. Pass criterion for claim 2: connected order = number of marked defects exactly in every case. Report negatives. Output tables per Warsaw class: realisation (word / none), connected order lower bound, status Conditional at best, never Derived.

## 4. Next steps for the taking-over thread
- Implement and run §3 in `computations/probes/dim6_h_order/` with preregistration committed first.
- Claim a bean under qou-cohd (not done: mount unavailable here); open the issue; open the PR with the attribution header; note "ask before math PR" ruling: offer it on a decision card.
- Coordinate with threads 'Find total number of SM terms', 'Enumerate SM terms from vertex graph', 'Complete forces and vertex catalogue' via the coordinator.
- Open question for the owner: is "order in q" meant as departure from the classical vertex (this note), or as crossing count?

# Bring's surface through its primes: Čerednik at 2, the adeles, the figure-eight knot (2026-12-27)

litlfred, 03:56 UTC: *"Is there something besides sl2r that is pre-arcomedian that we can be using? I don't know if that's where the Adele's come in or the bloch classes"*; 04:06 UTC: *"Pursue all options on the geometric"*. Work items qou-geo6, qou-geo7, qou-geoi and the open question of the project notes `pre-archimedean.md` (2026-12-27, not in the repository) §6c, under epic qou-geoc.

Labels: **Lean** (`folio/quantum-observable-universe/lean/QOU/BringsSurface/BringFigureEightBridge.lean`, namespace `QOU.BringsSurface.BringFigureEight`; lean-direct against the restored cache, no `sorry`, axioms `propext`, `Classical.choice`, `Quot.sound`; commutative rings only), **computed** (exact: integer or ℤ[φ] arithmetic, SnapPy combinatorics and homology, PARI; scripts in `computations/probes/bring_primes/`), **by hand**, **cited** (source read, page or theorem given). No measured value enters anything here. Nothing in the paper changed.

A = (−1, φ) over K = ℚ(√5), 𝒪 its maximal order, Γ ⊂ PSL₂(ℝ) Bring's surface group (level √5 in 𝒪¹), Δ = Δ(2,4,5).

## Summary

| Question | Verdict |
|---|---|
| qou-geo6: exact Čerednik–Drinfeld over ℚ(√5) at 2 | **Found and checked.** Boutot–Zink, arXiv:2212.06886 (2022), Thm 1.1 = Thm 6.7, Cor. 6.8, is exactly the totally real case. Its hypotheses hold for Bring, with one step by hand (level "sufficiently small"). |
| Second reading of the direct proof (quantum-space thread, §5) | **Holds**, after the step "exactly two icosahedral groups contain a given tetrahedral group" is reproved in characteristic 0 (the mod-2 version had a gap). Boutot–Zink gives the same result independently. |
| qou-geo7: places and adeles | Table in §3. **The adelic object adds the Hecke operators:** computed on the icosians at 8 primes, they give Bring's Jacobian as E⁴ with E = 50.a, the curve Serre named (j = −25/2), multiplicity 4 = genus. |
| √5 and √−3 together | **Yes: the figure-eight knot.** Bring's unit tangent bundle with 20 closed geodesics removed is a hyperbolic manifold of volume 120·Vol(4₁), trace field ℚ(√−3). Lean for the representation, exact homology check. §4. |
| qou-geoi: √5 from real q₀ | **Impossible for an indeterminate q (Lean).** δ = φ is impossible at every real q (Lean), but the real q = φ gives δ = √5, and choosing it would be a fit. Over ℝ, 5 is already a square, so the real place can't tell ε = 5 from ε = 1. ε = 5 comes from the A₄ discriminant, not from q. §5. |

## 1. qou-geo6: the theorem over ℚ(√5)

**Source (cited, read):** J.-F. Boutot, T. Zink, *On the p-adic uniformization of quaternionic Shimura curves*, arXiv:2212.06886 (Dec 2022), §1 and §6.

**Statement (Thm 1.1, proved as Thm 6.7).** F totally real, D a quaternion division algebra over F split at exactly one infinite place χ₀. p a prime, p₀ the prime of F above p induced by χ₀, D_{p₀} division. K = K_p K^p with K_{p₀} = 𝒪_{D_{p₀}}^×, arbitrary K_{pᵢ} at the other primes above p, K^p "sufficiently small". Ď, the Čerednik twist: D with the invariants at p₀ and χ₀ exchanged (Ď ⊗ A^{p₀}_f ≅ D ⊗ A^{p₀}_f, Ď split at p₀, definite at every real place). Then the completion of the model of Sh_K(D^×) along its special fibre, over O_{Ĕν} (Ĕν the completed maximal unramified extension of F_{p₀}), is Ď^× \ (Ω̂ × D^×(A_f)/K). Its connected components are Γ̄_g \ Ω̂ with Γ_g = {d ∈ Ď^× ∩ gK^{p₀}g⁻¹ : ord det d = 0}. The descent to O_{Eν} is id × τ × Π⁻¹, with Π a uniformiser of D_{p₀}. Cor. 6.8: the model is stable and semistable.

**Hypotheses for Bring (by hand).**
- F = ℚ(√5); D = A ramified at {φ′, (2)}, split at the real place φ. ✓
- p = 2 is inert in F (5 ≡ 5 mod 8), so p₀ = (2), residue field 𝔽₄, s = 0. D_{(2)} is division. ✓
- K_{(2)} maximal: Bring's level is at √5 only. ✓
- K^p = principal congruence subgroup at √5, maximal elsewhere. Bring's group is torsion-free. If "sufficiently small" asks more, take a smaller K′ normal in K; the uniformisation is Hecke-equivariant, so it descends to K as the quotient by the finite group K/K′. **By hand, to check against §6 of the paper.**
- Ď = definite at both real places, split at 2, equal to A elsewhere. That is the icosian algebra (−1, −1)_K: the same ramification set (both real places only). ✓
- **The unramified twist** is the descent datum τ × Π⁻¹. Π has ord nrd = 1, so it swaps the two vertex types of the 2-adic tree. That matches the Frobenius swap of the two components of Bring mod 2 found by the quantum-space thread (project notes, thread "Build a quantum space keeping Bring's symmetries", §5).
- **Components (by hand).** Sh_K has |F₊^× \ Â_F^× / nrd K| geometric components. The class group is trivial, and at √5 this is 𝔽₅^× modulo the image of the totally positive units: φ ≡ 3, φ² ≡ 4, so 𝔽₅^×/⟨4⟩ has order 2. **Two components, Bring is one**; by reciprocity they are defined over ℚ(ζ₅) and conjugate (standard, to check). Over ℚ₂(√5), ℚ₂(ζ₅) is the unramified quadratic extension (2 has order 4 mod 5): the twist again.

Boutot–Carayol (Astérisque 196–197) state the case over ℚ only; their translation host is blocked here and is not needed now.

## 2. Second reading of the direct proof (quantum-space thread, §5 of its notes)

The three steps that were flagged:

1. **"Exactly two icosahedral groups in PGL₂(ℚ₂(√5)) contain a given tetrahedral group, exchanged by 1 + i."** As written, the proof went through reduction mod 2, which is not injective on finite subgroups of PGL₂(O) (diag(1, −1) ≡ 1), and it did not show that lifts through the pro-2 kernel are unique. **A characteristic-0 argument closes the step** (by hand; suggested by the coordinator, checked here):
   - *Over K̄.* In PGL₂(K̄) all A₅ are conjugate, all A₄ are conjugate, N(A₄) = S₄ (the octahedral group: the centraliser of A₄ is trivial and Aut(A₄) = S₄), and N(A₅) = A₅. The group acts transitively on pairs (A₄ ⊂ A₅), since the five A₄ in an A₅ are conjugate in it. The stabiliser of a pair is N_{A₅}(A₄) = A₄, of order 12. So a given A₄ lies in exactly 24/12 = **2** groups A₅, exchanged by S₄ ∖ A₄.
   - *Over K₂ = ℚ₂(√5).* The centraliser of A₅ (and of A₄) in PGL₂(K̄) is trivial. So two subgroups whose elements are K₂-rational, and which are conjugate over K̄, are conjugate by a K₂-rational element: if gLg⁻¹ = L′, then σ(g)⁻¹g centralises L. So N_v can be moved to the icosian A₅ = 2I/±1, and the edge group to its tetrahedral subgroup 2T/±1. 1 + i normalises 2T, and its image has order 4 in S₄ ((1 + i)² = 2i), so it lies in S₄ ∖ A₄. The second A₅ is therefore (1 + i)·A₅·(1 + i)⁻¹, rational, and it is N_w, because an A₅ fixes exactly one vertex.
   - So N = ⟨N_v, N_w⟩ is the icosian amalgam. A group acting with an edge as fundamental domain is generated by the two vertex stabilisers (Serre, *Trees*, I.4), and 𝒪̃[1/2]¹/±1 acts that way by strong approximation and class number 1. **Step 1 holds.**
2. **The lift of A₅ is A₅ *_{A₄} A₅.** Holds (by hand), given Mumford's theorem that Aut = N(Γ′)/Γ′ (cited). The reduction is split over W(𝔽₄) with nodes of thickness 1 (the other thread's Jacobian check), so the quotient graph is Γ′\T itself, a dipole. A₅ fixes both vertices and is transitive on the 5 edges with stabiliser A₄. So N acts on T with one edge as fundamental domain and without inversion, and Bass–Serre gives the amalgam. Check: χ(N) = 1/60 + 1/60 − 1/12 = −1/20 and [N : Γ′] = 60, so χ(Γ′) = −3, a free group of rank 4 = genus.
3. **Γ′ is the congruence subgroup of level √5.** Holds (by hand), given step 1. A homomorphism A₅ *_{A₄} A₅ → A₅ that is injective on both factors is unique up to Aut(A₅) = S₅: every isomorphism between the two A₄'s extends uniquely, since N_{S₅}(A₄) = S₄ = Aut(A₄) and the centraliser of A₄ in S₅ is trivial. Reduction modulo √5 on the icosian amalgam is such a map: 2I ≅ SL₂(𝔽₅), and 1 + i is a unit at √5. So both kernels agree.

**Verdict:** with step 1 closed as above, the direct proof (Mumford + Bass–Serre + the characteristic-0 count) is complete given its cited theorems. Boutot–Zink (§1) gives the same conclusion independently. So there are two independent routes to: Bring at 2 is uniformised by the level-√5 icosian group.

## 3. qou-geo7: place by place, and what the adeles add

| Place of ℚ(√5) | A there | Group, and the space it acts on | What it says about Bring and its tiling |
|---|---|---|---|
| φ (real) | split | PSL₂(ℝ) on the hyperbolic plane | Bring = Γ\ℍ; the (2,4,5) triangles; lengths 2 arccosh(\|t\|/2) |
| φ′ (real) | ramified | SO(3), compact | traces have \|t′\| < 2 (the paper's systole proof); for the icosian twist both real places are compact and 2I ⊂ SU(2) acts on S²: the sphere side |
| (2), inert, 𝔽₄ | ramified | 𝒪₂^× compact; for Ď, PGL₂ on the tree of valence 5 | two rational components, five nodes = ℙ¹(𝔽₄); S₅ = PΓL₂(𝔽₄); the Frobenius twist swaps the components (§1, §2) |
| (√5), ramified, 𝔽₅ | split | PGL₂(𝔽₅) ≅ S₅ on ℙ¹(𝔽₅) | the level: Bring's S₅ is 𝒪 modulo √5; the 6 points are the six 5-fold axes |
| other primes 𝔭 | split | PGL₂ on a tree of valence N𝔭 + 1 | the Hecke operator T_𝔭 |
| **adelic** | — | Ď^×\Ď^×(Â)/K, a finite set | see below |

**What the adeles add (computed, `brandt.py`, `brandt.out`).** Take Ď = the icosians, with K the Eichler order at 2 times the level √5. The double coset space has **10 points**: 2 components × 5 edges of the dipole. So the dual graph mod 2 also comes out of a definite algebra, with no 2-adic geometry. Hecke operators T_𝔭 on functions there:

| N𝔭 | characteristic polynomial | a_p of E = 50.a |
|---|---|---|
| 11 (both primes) | (x − 12)² (x + 3)⁸ | −3 |
| 19 (both) | (x − 20)(x − 5)⁴(x + 5)⁴(x + 20) | 5 |
| 29 | x⁸ (x − 30)(x + 30) | 0 |
| 31 | (x − 32)² (x − 2)⁸ | 2 |
| 9 (inert 3) | (x − 10)(x − 5)⁴(x + 5)⁴(x + 10) | a₃² − 6 = −5 |
| 41 | (x − 42)²(x + 3)⁸ | −3 |

Apart from the Eisenstein part (N𝔭 + 1), the eigenvalues are ±a_𝔭(E) with multiplicity 8 = 2 components × genus 4. The sign ± is the character of the two components (§1). By Jacquet–Langlands and Čerednik (cited), **this is Bring's Jacobian ~ E⁴ over ℚ(√5), with E = 50.a**, Serre's curve with j = −25/2 that the 2-adic audit cites from Riera–Rodríguez. It is a check of that isogeny from the icosians, independent of the period matrix, at 8 primes. A check at finitely many primes, not a proof.

So the adelic object is where the places talk to each other: one finite set carries the reduction at 2, the level at √5 and every Hecke operator at once.

**Bloch group.** K₃(ℚ(√5)) has rank 0 (Borel, cited), so Bring's own field gives no volume. The volume enters through §4, over ℚ(√−3).

## 4. One object that sees √5 and √−3: the figure-eight knot

**The bridge.**
1. **(cited, read)** Dehornoy, *The cat-bat map, the figure-eight knot, and the five orbifolds*, arXiv:2409.06543, Thm 1 and Prop. 1. The geodesic flow on T¹O₂₄₅ has a genus-one Birkhoff section with one boundary orbit, whose first return is the cat map (2 1; 1 1). So **T¹O₂₄₅ with one closed geodesic removed is the figure-eight knot complement**, and T¹O₂₄₅ is a Dehn filling of it. (The same holds for O₂₃₇ and O₃₃₄.) The corpus already has 4₁(+2) as Seifert over S²(2,4,5), by Regina (audit 2026-12-05-non-hyperbolic-knots-su2-bring, §10).
2. **(Lean)** a = φ + i + j and b = φ + φi + j + k in A satisfy the figure-eight relation b w = w a, w = ā b a b̄ (`fig8_relation`). The slope ±2 element ā²ℓ is the scalar 32 (`fig8_slope_two`). x = a²bāb̄ and y = abāb̄ have x⁴, y⁵ and (xy)² scalar (`x_pow_four`, `y_pow_five`, `xy_sq`). Both generators have reduced norm 2 (`a_conj`, `b_conj`).
3. **(by hand)** At the real place φ, x and y are rotations by 2π/4 and 2π/5 with xy of order 2, so they generate a (2,4,5) triangle group. a and b have norm 2, and locally at 2 such an element generates the maximal ideal, so they normalise 𝒪. The image therefore lies in N(𝒪)/K^×, which Clark–Voight identify with Δ (cited, arXiv:1506.01371, the genus-4 example: "the full Atkin–Lehner quotient"). A triangle subgroup of a triangle group with the same signature has the same area, so **the image is exactly Δ**. **Orientation (computed exactly, `orient.py`):** at the place φ, with i ↦ (0 −1; 1 0) and j ↦ diag(√φ, −√φ), both x and y have positive trace and negative lower-left entry, so both turn counterclockwise: x by π/2, y by 2π/5, both primitive. xy has trace 0, so it is a half-turn. The signs are decided in ℤ[φ, √φ] by squaring, with no floating point. So by Poincaré's polygon theorem the fixed points span a triangle with angles π/4, π/5, π/2, and ⟨x, y⟩ is the (2,4,5) triangle group.
4. **(computed, `fig8.py`, `fc.py`)** π₁(4₁) has exactly two conjugacy classes of surjections to S₅. One kills slope +2 and the other slope −2. The meridian goes to an odd element of cycle type (2)(3). The 120-sheeted cover has **20 cusps and volume 120·Vol(4₁)**. Filling its 20 cusps along the lifted slope gives **H₁ = ℤ⁸ ⊕ ℤ/6 = H₁(UT(Σ₄))** (genus 4, Euler number −6).
5. **(by hand, from 1–4)** π₁(4₁(±2)) → Δ → S₅ has kernel the preimage of Γ, which is π₁(PSL₂(ℝ)/Γ). So **UT(Bring) with 20 closed orbits of the geodesic flow removed is the S₅-cover of the figure-eight complement**: hyperbolic, volume 120·Vol(4₁), invariant trace field ℚ(√−3). The removed orbits lift the orbifold geodesic of the meridian a. Its trace is √2·φ after normalising, so 2 cosh(ℓ/2) = √2·φ and **ℓ = arccosh φ = 1.0613**. Each of the 20 lifts has length 6ℓ, with trace 13 + 5√5 = 8 + 10φ. That satisfies the paper's congruence (C5): 5 | 10 and 8 ≡ −2 mod 5.

**The character variety sees both fields.** Chinburg–Reid–Stover (cited, arXiv:1706.00952, §7, eq. (7), (8), Lemma 7.1, Thm 1.7) give the canonical component as y² = z³ − 2z + 1, with Azumaya algebra (T² − 4, R − 3).
- The holonomy point, T = 2 and R = (5 ± √−3)/2, lies on it (Lean, `canonical_component_holonomy_point`). Field ℚ(√−3), volume Vol(4₁).
- The Bring point, T² = 2φ² and R = φ² (z = φ, y = √2), lies on it (Lean, `canonical_component_bring_point`). Field ℚ(√5). The Azumaya algebra there is (2/φ, −1/φ²) = (2φ, −1) = (−1, φ) = **A** (by hand: (−1, 2) is split since 2 = 1² + 1²). CRS Thm 1.7(3), that the algebras at surgery points ramify only at real and dyadic places, is why A can only ramify at φ′ and 2.
- The curve y² = z³ − 2z + 1 has conductor 40 (computed, PARI). It is **not** isogenous to Bring's 50.a, so there is no link through the elliptic curves.

**What this does not do.** It doesn't make Vol(4₁) an invariant of Bring: which closed geodesics to drill is Dehornoy's choice of Birkhoff section, other drillings give other volumes, and the same knot also fills to O₂₃₇ and O₃₃₄. It says nothing about q₀, the muon coefficient or the 12. It is the first natural object found that holds both fields, and it answers the "no" of `pre-archimedean.md` §6c.

## 5. qou-geoi: can √5 come from a real q₀?

- **(Lean, `no_sqrt_five`)** No polynomial over ℤ squares to 5. So no expression in an indeterminate q gives √5.
- **(Lean, `delta_ge_two`, `delta_ne_golden`)** For real q ≠ 0, |q + q⁻¹| ≥ 2, so δ = φ is impossible at any real q. (`delta_at_phi10`: at a primitive 10th root of unity δ² = δ + 1.)
- **(Lean, `golden_delta`)** The real q with δ = √5 is q = φ. Choosing q = φ to get 5 is selection, which is not allowed, so it is not used.
- **(by hand)** Over ℝ, 5 is a square, so the ε = 5 twist and the split form ε = +1 (tanh, real q₀) are the same real form. The distinction between ε = 5 and ε = 1 is arithmetic: it shows only over ℚ and at the primes 2 and 5. The torus audit (2026-12-07, §3.4) says the step from the split to the compact parameter form is what would take q₀ to ε = 5. That is not right at the real place, where ε = 5 is split.
- **Where 5 does come from:** the discriminant of the A₄ form on the five coordinates (Lean already, `TorusTwistsAndBringRulings.clifford_z_sq`), the combinatorics of five points, with no q.

**Verdict:** for an indeterminate q, impossibility is proved. A specific real q can give √5 (q = φ does), but only by choosing q, which is excluded. Over ℝ the question is empty, since 5 is a square there. ε = 5 is derived from A₄ and not from q. **δ = 1 and δ = φ:** nothing new through δ. The link between √−3 and √5 found here (§4) is geometric and does not pass through δ.

## Open

- §1: Boutot–Zink's "sufficiently small" against Bring's level (descent by hand), and the two components over ℚ(ζ₅).
- §4.3: a Lean proof that the image is Δ would need the triangle-group theory (Poincaré's theorem), which is not in Mathlib.
- §3: a proof, not a check at 8 primes, of Jac(Bring) ~ E⁴ through the icosians (needs Jacquet–Langlands, cited).
- Library intake of Boutot–Zink 2022, Dehornoy 2024 and Chinburg–Reid–Stover 2020 (read here, not ingested).

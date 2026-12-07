# The ± twists of the one-dimensional torus, Bring's rulings, and the arctan tower (2026-12-07)

Owner, 2026-12-07, thread "Find Bring's surface as a categorical deformation", verbatim:
*"we started from QOU, get a deformatoin paratmer q w/o assuming it. that gives us 3 dim geomtry
essentially. we also saw in corpus that we get \pm 1 in deformation w/ rotation. in q-brings to
suq2, we ahve arctan. is may more than one \pm deforamtoin in QOU categorically? one of which is
brings? and then this gives us brings surface much more simply rather than genus arguements?"*;
*"and the difference in the two deforamations is two coordinates for a torus, one who has point at
infity?"*; *"(i guess q-torues)"*; *"its some how wrapped up in U1, G_m , hat(G_m)"*; *"and
progbablt the 1 dim formal group laws,"*; *"ok. and when we get to categoical q and it's action in
realtion to categorical i , it's problaly not z2xz3 but semdirect product. already is one in
corpus."*; *"see if we can lean prove at catevocial level"*; *"there was arctan deformation of
brings and su2q... use U1/G_m stuff on that .... describe careoficaly"*. Card choice *"All four,
draft PR"* (08:46Z).

Lean: `QOU/BringsSurface/TorusTwistsAndBringRulings.lean` (no `sorry`; axioms `propext`,
`Classical.choice`, `Quot.sound`; checked `lean`-direct against the restored cache with the
overlay). No numerical probe enters any statement. No measured value enters any statement.

## 1. Literature (read first)

* Cayley–Klein geometries: the plane algebras `ℝ[x]/(x² − ε)` (complex `ε = −1`, dual `ε = 0`,
  split-complex `ε = +1`) and their rotation groups; Yaglom, *A Simple Non-Euclidean Geometry and
  Its Physical Basis* (1979), Suppl. C.
* Norm-one tori and quadratic twists: `T_ε = ker(N : R_{R[√ε]/R} G_m → G_m)`; Voskresenskiĭ,
  *Algebraic Groups and Their Birational Invariants* (1998), §4.
* Formal group laws: `(t + t')/(1 + εtt')` with logarithm `arctanh`/`arctan`; Hazewinkel,
  *Formal Groups and Applications* (1978); corpus audit
  `2026-12-06-quantum-hyperbolic-functions-and-formal-group-laws.md` §0, §7.
* Quadric surfaces: the two rulings of a smooth quadric `{Q = 0} ⊂ ℙ³` are defined over
  `k(√disc Q)`, the centre of the even Clifford algebra; Knus, *Quadratic and Hermitian Forms over
  Rings* (1991), IV.
* Bring's curve as the `(3,3)` curve on `ℙ¹ × ℙ¹` and as `{p₁ = p₂ = p₃ = 0} ⊂ ℙ⁴`: Edge (1978);
  Braden–Disney-Hogg, *Bring's curve: old and new* (2022) §2.
* Genus of complete intersections and of `(a,b)` curves: Hartshorne, *Algebraic Geometry*,
  II Ex. 8.4, III Ex. 5.5–5.6.
* Iwahori–Matsumoto involution and the `ℤ₃ ⋊ ℤ₂` presentation: corpus
  `QOU/BraidsAndKnots/HeckeQuantumInvolution.lean` and
  `2026-12-06-hecke-quantum-involution-semidirect-s3.md`.

## 2. Answer, by status

| Claim | Status | Where |
|---|---|---|
| The tanh law (`ε = +1`), the arctan law (`ε = −1`) and the additive law (`ε = 0`) are one law `(ab'+a'b, bb'+εaa')` on `R[x]/(x² − ε)` | Derived | `ChartAlgebraCommRing`, `TanhChartGroupLaw`, `mul_zero_eps` |
| The chart depends on `ε` only modulo unit squares: the ± is a quadratic twist of one torus | Derived (S1) | `scale_mul`, `nrm_scale`, `scale_scale_inv` |
| `ε = s²`, `2, s` units: the chart is `R × R` (split torus `G_m`), the boundary characters `b ± sa` are the points at infinity | Derived (S1) | `split_mul`, `split_unsplit`, `unsplit_split`, `split_nrm` |
| `U(1)` (`ε = −1`) and `G_m` (`ε = 1`) are the two real forms; `Ĝ_m` is the completion at `(0,1)` | Derived for the algebra; the real-form language is a reading | S1 + `TanhChartGroupLaw.circular_infinity_invertible` |
| Other ± in the corpus: bar `q ↦ q⁻¹`, Iwahori–Matsumoto `σ ↦ −σ⁻¹`, Galois `q ↦ q³` at `Φ₁₀` | Derived (corpus) | `QuantumPlaneFrobenius.half_turn_inverts`, `HeckeQuantumInvolution.theta_*`, `GaloisOuterSwap.qdim_galois_sub_sq` |
| `span(e₁,e₂), span(e₁,e₃), span(e₂,e₄), span(e₃,e₄)` lie on Bring's quadric (`ζ` a root of `Φ₅`) | Derived (S2) | `e_mem_W_*`, `B_e_*` |
| `k ↦ 2k` (odd) swaps the two ruling classes; `k ↦ 4k` keeps them | Derived on index pairs (S2); that the index pattern is the geometric one needs independence of `e₁..e₄` (Vandermonde, not formalised) | `e_perm`, `ruling_incidence`, `ruling_mul`, `perm_two_odd` |
| Bring's rulings are the `ε = 5` twist: defined over `ℚ(√5)`, swapped by its Galois group | Cited (disc of `A₄` = 5, Knus IV) + Derived consistency (S2, S3) | |
| `√5 = [2]_q − [2]_{q³}` in `ℤ[q]/Φ₁₀`; `(a,b) ↦ b + a√5` is a ring map from the `ε = 5` chart; `q ↦ q³` is its conjugation; `q²` is a root of `Φ₅` | Derived (S3) | `r_sq`, `chart5_hom`, `r_galois`, `zeta_of_q` |
| Genus 4 by counting: bidegree `(d,d)` has Hilbert polynomial `2dn + 1 − (d−1)²`; `(2,3)` in `ℙ³` has `6n − 3` | Derived as identities (S4); that they are Hilbert functions is cited (Koszul) | `hilb_bidegree`, `hilb_ci23` |
| Categorical `q` against categorical `i`: `J² = ε` forces `K² = −ε`; `ε = −1` gives `S₃ = ℤ₃ ⋊ ℤ₂`, `ε = +1` gives the dicyclic `ℤ₃ ⋊ ℤ₄` | Derived (S5), in any `R`-algebra | `K_sq_eps`, `dicyclic_relations`, corpus `dihedral_relations` |
| The `S₃` of S5 is Bring's trigonal monodromy | Reading (corpus audit: conditional classes only) | `BringSU2HiddenU1Counts.transposition_inverts_c3` |
| QOU's real `q₀` gives `ε = 5` | **Open** | §4 |
| S₅ (or `A₅` on both rulings) acting on the base | Named choice (owner ruling 2026-12-03, G2) | |
| Smoothness of the `(3,3)` curve | Not checked | |

So: yes, there are several ±'s; three of them (tanh, arctan, additive) are one family indexed by
`ε` up to squares; Bring's is the same family at `ε = 5`, seen as the swap of the two factors of
`ℙ¹ × ℙ¹`; and given the quadric with `A₅` on both factors, genus 4 follows by counting
(`degree_three_least` + S4) with no uniformisation and no Riemann existence.

## 3. The arctan tower of `O_q(SU(2))`, in torus terms (S6)

Categorical description. Let `C_q` be the category of comodules of `O_q(SU(2))` over `R`.

1. **The Cartan torus.** The Hopf quotient `π : O_q(SU(2)) → R[t, t⁻¹]`, `α ↦ t`, `δ ↦ t⁻¹`,
   `β, γ ↦ 0`, does not depend on `q` (on the quotient `αδ = 1`). Restriction along `π` is the
   functor `C_q → ℤ-graded modules`; its grading is the Podleś grading, strongly graded at every
   unit `q` (`PodlesStrongGrading.oqSU2_strongly_graded`). The torus is `G_m` as a group scheme;
   `X = α + δ = 2b`, `Y = α − δ = 2ia` are its coordinates in the `ε = −1` chart, i.e. the real
   form `U(1)`, and the Cayley map `[u : v] = [b + ia : b − ia]` is the split `G_m` over `R[i]`
   (`FormalProjectiveCayley.cayley_mul`; `split_mul` with `s = i`). Its completion at `t = 1` is
   `Ĝ_m`, written in the arctan coordinate `a/b` with law `(t + t')/(1 − tt')`.
2. **The parameter torus.** `q` is a point of a second torus. For a unit `q`, the pair
   `(h, [2]) = (q − q⁻¹, q + q⁻¹)` lies on `[2]² − h² = 4` (`param_norm`), its two characters are
   `2q, 2q⁻¹` (`param_split`), and `q ↦ (h, [2])` is multiplicative up to the factor 2
   (`param_mul`). For real `q₀ > 1` this is the split form `ε = +1` (tanh, a boost); for `|q| = 1`
   the same pair is `(2i sin θ, 2 cos θ)`, the compact form `ε = −1`.
3. **The deformation is a pairing of the two.** On `⟨β, γ⟩`-adic stage 1 the Cartan torus is
   exact and `q`-free. At stage 2 the corpus lemmas `circle_relation` and `cayley_commutator` give
   `X² − Y² − 4 = 2[2]·βγ` and `XY − YX = −2h·βγ`: the correction vector is `2βγ · ([2], −h)`, the
   parameter point conjugated. So the arctan deformation is a compact torus (`ε = −1`, the
   coordinates) deformed by a point of a split torus (`ε = +1`, the parameter at real `q₀`).
4. **Where Bring enters.** Bring's `√5` appears from `q` only at `Φ₁₀` (S3), i.e. when the
   parameter torus is in its compact form. At real `q₀` it is in its split form. The step from the
   split to the compact form of the parameter torus (`λ ↦ iλ`) is exactly what would take QOU's
   `q₀` to Bring's `ε = 5`; nothing in the corpus derives it. The `A₅` side agrees: `A₅` acts
   linearly on the quantum plane only at `q = 1` (`QuantumPlaneFrobenius.subst_forces`).

## 4. Open

* Derive `ε = 5` (equivalently, the compact parameter form at `Φ₁₀`) from QOU's real `q₀`. Open.
* Prove the `A₄` discriminant statement in Lean through Mathlib's `CliffordAlgebra` (centre of the
  even part is `R[x]/(x² − 5)`), which would make the ruling field Derived rather than cited.
* Independence of `e₁, …, e₄` (Vandermonde at a primitive 5th root) to make the incidence pattern
  geometric.
* Smoothness of the `(3,3)` curve (Jacobian criterion), so that arithmetic genus is genus.

## 5. Owner questions

None blocking. No content block changed; a remark in the Bring chapter recording §2 would need the
owner's go.

## 6. Follow-up (owner, 13:49Z): survivors, Dirac, photon tangent, tetrahedral tessellation

Owner, verbatim: *"Where is q-brings and suq2 deformation work? What structures survive
deformation/chMge of coordiantes? What happens to Dirac opeatoe through this? We have braid to
tangent photon. Can we track through .... Is there a tetrahedral tessational that we can use?"*

**Survivors.** At every unit `q`: the Cartan/Reeb torus and its grading (Hopf–Galois over the
Podleś sphere, `PodlesStrongGrading`), the antipode on the torus (duality audit C1), the arctan
chart on the torus (`FormalProjectiveCayleyTower`). Lost at generic `q`: `A₅`, `2I` (duality audit
R11; `QuantumPlaneFrobenius.subst_forces`).

**Dirac.** The corpus operator has no spinor module (duality audit B1, Derived). The bridge
`𝒟_q = q⁻¹D + ℏ_q ∂` stays Conditional (B3). Since `q⁻¹ + ℏ_q = 1`, it reads `D + ℏ_q(∂ − D)`:
linear in the `Ĝ_m` coordinate `ℏ_q` of the parameter torus, deforming along the Cartan grading
`∂`. Reading, not wired. On Bring the `S₅`-invariant Dirac kernel is `0` (B4;
`2026-12-05-bring-flat-twisted-dirac.md`).

**Photon tangent (T2, Lean).** `PhotonTangent.photon_mul_photon_of_sq_eq_zero` is the `ε = 0` chart.
Along one generator, `photon_line_mul`: `(c + aσ)(c' + a'σ)` is the chart law `hmul h` of
`R[x]/(x² − hx − 1)`; `photon_line_characters`: its characters are `c + aq`, `c − aq⁻¹` (the Hecke
eigenvalues), so the line is the split torus at every unit `q`; `photon_line_tanh`: at `h = 0` it
is the tanh law. The third direction `σ₀σ₁⁻¹` is cubic (corpus probe), so it is not a chart.

**Tessellation (T1, Lean).** The `S₅` Coxeter complex on `S³` (barycentric subdivision of the
boundary of the 4-simplex; Abramenko–Brown §1.5, §3.1): `coxeter_f_vector` `(30, 150, 240, 120)`,
`coxeter_euler`, `coxeter_chambers` (one tetrahedron per element of `S₅`), `coxeter_vertex_link`
(the link of a simplex vertex is the `S₄` complex: 24 triangles, `χ = 2`). The `S₄` here is the
stabiliser of duality audit D4–D5 and `A₃` is the FCC root system; placing the binding model's FCC
tetrahedra as this vertex link is a **Reading**. Under `q`-deformation the geometric `S₅` action is
lost but chambers survive as the Hecke basis `T_w` (standard, not formalised here). The tessellation
lives on the group `S³` (`Σx² = 1`), not on Bring's cone (`Σx² = 0`).

**Cross-check from the Bring sources thread (PR #12863).** Bring's Fuchsian group is `O¹` in the
quaternion algebra `(−1, φ / ℚ(√5))`: base field `ℚ(√5)` (this audit's `ε = 5`) and a `−1` in the
Hilbert symbol (the compact `ε = −1` form). Consistent with §2; identifying it with the even
Clifford algebra of the `A₄` form is not checked. That thread's `q` is the quantum-torus parameter
of the Bonahon–Wong traces and is not identified with `q₀` or the Hecke `q`; the `(2,4,5)` tiling
is rigid, so a `q`-deformation can only deform the function algebra.

## 7. Photons through the transformation, the pilot-wave reading, and Lean for every assertion (owner, 14:03Z)

Owner, verbatim: *"Can we track the photons through the transformation? Is this the modified pilot
wave model? What role does that play here? Lean prove all of your recertions"*.

**New Lean in the same file (no `sorry`, standard axioms).**

| Assertion (from this thread) | Lean |
|---|---|
| The photon is tracked through the quantum involution `θ : σ ↦ −σ⁻¹`: its image is `c·1` plus a photon direction, with `c = 1 + h(φ₀ + φ₁)` and new weights `(−φ₀ + hφ₀₁, −φ₁ − hφ₀₁, φ₀₁)`; `θ(V) = V + h(σ₀ − σ₁)` | `photon_theta`, `theta_V` |
| **Correction.** The earlier chat line "W is not θ-stable for h ≠ 0" was wrong in substance: `θ` maps `R·1 ⊕ W` into itself; only the constant term moves | `photon_theta` |
| The Dirac bridge `q⁻¹D + ℏ_q∂` is `D + ℏ_q(∂ − D)` | `dirac_bridge_linear` |
| The four lines `span(eⱼ, eⱼ′)` are genuine lines: `e₁, …, e₄` are independent (Vandermonde minor `≠ 0` over a domain with `5 ≠ 0`) | `minor_det`, `minor_ne_zero` |
| The discriminant of Bring's quadric is `5` up to squares: orthogonal `u₁, …, u₄ ⊂ Σx = 0` with `Q = 2, 6, 12, 20`, and `z = u₁u₂u₃u₄` has `z² = 5·24²` in the Clifford algebra | `u_mem_W`, `u_sq`, `u_ortho`, `sq_of_anticomm`, `clifford_z_sq` |

**Still cited, not proved here.** That the centre of the even Clifford algebra is the field of
definition of the rulings (Knus IV); that the Koszul complex computes the Hilbert function
(Hartshorne III Ex. 5.5); that the hyperplane arrangement realises the Coxeter complex on `S³`
(Abramenko–Brown); that `H_n(q)` is free on `T_w`. Smoothness: now proved, see §8.

**Tracking photons, three transformations.**
1. `ε → 0` (tangent): infinitesimal photons add (`PhotonTangent.photon_mul_photon_of_sq_eq_zero`).
2. Along one generator, the Cayley split: weight `(a, c)` goes to the two eigen-characters
   `c + aq`, `c − aq⁻¹` (`photon_line_characters`); at `q = 1`, the tanh law (`photon_line_tanh`).
3. The quantum involution `θ`: photon to `c·(photon)` when `c` is a unit (`photon_theta`).
In all three the photon's direction stays in `R·1 ⊕ W`; what changes is a scalar built from `q`.

**Pilot wave.** Corpus: `2026-12-03-formal-group-pilot-wave-discussion-review.md` §3 (a two-layer
structure like de Broglie–Bohm: the Aether `(A, q)` guides, observables are traces; **not** a
hidden-variable theory, no commutative configuration space, no Bell or collapse claim), and the
2026-11-29 ruling (virtual = "adding zero", a reflection of the photonic / pilot-wave picture).
`ℏ_q` is the `Ĝ_m` coordinate (`hbar_mul`). **Reading (not proved):** in the torus picture the
guiding layer is the parameter torus (`q`, `ℏ_q`; split at real `q₀`), and the photons are points
of the eigen-tori it acts on; each transformation above changes the guide's scalar (`c`, or the
characters `q`, `−q⁻¹`) and carries the photon's direction along. Nothing here is a dynamical
pilot-wave equation; no velocity field or guidance law is derived.

## 8. Owner, 14:15Z: *"Prove"*

* **Smoothness of Bring's curve (Derived, Lean).** `jacobian_minor`: the `3 × 3` minors of the
  Jacobian of `(p₁, p₂, p₃)` are `6(xⱼ − xᵢ)(xₖ − xᵢ)(xₖ − xⱼ)`. `bring_jacobian_full_rank`: over a
  domain of characteristic `0`, if all of them vanish at a point with `p₁ = p₂ = 0`, the point is
  `0`. So the Jacobian has rank 3 at every point of `ℙ⁴` on the curve. That rank 3 everywhere means
  smooth complete intersection is the Jacobian criterion (cited, Hartshorne I.5).
* **`z` is central in the even part (Derived, Lean).** `anticomm_z`, `z_comm_pair`: `z = u₁u₂u₃u₄`
  anticommutes with each `uᵢ` and commutes with each `uᵢuⱼ`. With `clifford_z_sq` (`z² = 5·24²`),
  `R[z] ≅ R[x]/(x² − 5·24²)` sits in the centre of the even Clifford algebra.
* **Still cited:** that this centre is the field of definition of the two rulings (Knus IV); the
  Koszul resolution computing the Hilbert function; the Hecke basis `T_w`. Each is a substantial
  formalisation, not attempted in this PR.
* **The rulings are the `±√5` eigenspaces of `z` (Derived, Lean; replaces the Knus citation for
  Bring's quadric).** `Anti4.star`, `Anti4.mul_vec` (abstract, any `R`-algebra); `cliff_anti4`;
  `vec4_cv1_eq` … `vec4_cv3_eq` (`Vⱼ` is the Clifford image of `240 eⱼ`); `ruling_eigen_12`:
  `z(V₁V₂) = −24√5·V₁V₂`, `ruling_eigen_13`: `z(V₁V₃) = +24√5·V₁V₃`, with `√5 = 1 + 2(ζ + ζ⁴)` and
  `ζ` a root of `Φ₅` over any commutative ring. The two ruling classes of S2 are separated by the
  sign of `√5`, so the Galois swap `√5 ↦ −√5` is the ruling swap. (Lines in one ruling share the
  eigenvalue by `ruling_incidence`; only one representative per class is computed.)
* **Cross-check (thread "spinor module", PR #12905):** on Podleś spinors `F(1) ⊕ F(−1)` the Reeb
  torus acts as `diag(u, u⁻¹)`, so `∂` is the chirality and the corpus operator is massive,
  `𝒟² = q⁻²D² + (ℏm)²`; it breaks the right `U_q` to its torus, which is B3's Zeeman splitting.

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

# Φ (08a2, germ route): a family through Bring's curve with totally degenerate cusps and a Legendre quotient

Date: 2026-12-04. Bean `qou-l4t2`, epic 08a2. Follows
[`2026-12-04-phi-bring-degeneration.md`](2026-12-04-phi-bring-degeneration.md) (open hypothesis
`GermDegenerationIsMumford`), [`2026-12-04-bring-2adic-degeneration.md`](2026-12-04-bring-2adic-degeneration.md)
and [`2026-12-04-phi-kohno-normalisation.md`](2026-12-04-phi-kohno-normalisation.md). Exploration
only: no instance or term of `GermPeriodShare`, no core definition, axiom or master parameter
changed, nothing wired into compute. Φ stays open.

## Question

Is there a one-parameter complex family `C_λ` of genus-4 curves through Bring's curve such that
(1) its degenerate fibre is totally degenerate (4 vanishing cycles), by construction, and (2) its
local monodromy near the cusp is the corpus's germ (Legendre/Tate, Burau at `α = ½`)? Bring's curve
is rigid with `Aut = S₅`, so any family through it breaks some symmetry.

## Answer

**Yes, with one qualification on (2).** The family is the `S₄`-equisymmetric stratum through
Bring's curve: the Galois closures `C_λ` of the quartic polynomial maps `t ↦ t⁴ + p t² + q t`
(modulus `ν = q²/p³`, Bring at `ν = 8/5`). It keeps `S₄` (a point stabiliser in `S₅`) and breaks
`S₅`, `A₅`, `F₂₀`, `D₅`.

1. **Every cusp is totally degenerate, `b₁ = 4`** (from the monodromy, not chosen). There are two
   cusp types: two transpositions with product a 3-cycle collide (limit: a rational curve with
   four nodes, the bouquet of four loops) or with product a double transposition (three rational
   curves meeting pairwise in two nodes). Both have `b₁ = 4`, all components rational. Every
   vector in the (unique) braid orbit and every collision was checked; none is of compact type.
2. **Its `A₄`-quotient is the Legendre family.** All four branch generators are odd, so
   `C_λ/A₄` is the double cover of `ℙ¹` branched at the four branch points: `y² = x(x−1)(x−λ)`,
   with `λ` their cross-ratio. Its local monodromy at a cusp is `T_δ² = [[1,2],[0,1]] =
   burauGen 0 ²`, the Burau/Hecke-at-`q² = −1` generator of `HeckeBurauCusp` squared (raised to the
   ramification index of the Hurwitz curve over `λ`).
   **Qualification:** `Jac(C_λ) ~ E_λ × B_λ³` with `E_λ = C_λ/A₄` (Legendre) and
   `B_λ = C_λ/C₄` (on the resolvent cubic), and `B_λ` is **not** isogenous to `E_λ` in the family.
   So at each cusp, of the four vanishing cycles (`H₁(Γ) = sgn ⊕ std₃⊗sgn` as `S₄`-module), **one**
   is the Legendre germ's; the other three belong to `B_λ`. Each `B_λ` is itself a double cover of
   a `ℙ¹` branched at 4 points (an `α = ½` Legendre-type curve in its own modulus), but it is a
   different family. Over `ℚ`, any total degeneration of genus 4 has local monodromy
   `exp N`, `N² = 0`, `rk N = 4`, which is rationally the same as four Legendre germs; the integral
   and global data differ.

At Bring's point the two factors are exactly the curves the literature gives:
`j(E) = 5·211³/2¹⁵ = j(3τ₀)` and `j(B) = −25/2 = j(5τ₀)` (Braden–Disney-Hogg §4.3: `B/A₄ = E₃`,
`B/C₄ = E₂`). That is a check, not an input: `ν = 8/5` comes from Bring's own equations
(`Z⁴ + Z³ + Z² + Z`, from `z⁵ + e₄z − e₅`), and `j` from the classical models.

**The other family** through Bring, the `D₅`- (equivalently `C₅`-) stratum of cyclic quintic
covers `y⁵ = x(x−λ)⁴(x−1)²` (rotation numbers `{1,4,2,3}`, forced by the normaliser `F₂₀`), lies
in `A₅`: it has **no** Legendre quotient (its only index-2 quotient is branched at 2 points, genus
0). Its periods are Kohno's at `α ∈ (1/5)ℤ`, not `½`. It has one totally degenerate cusp type
(the five-edge dipole) and one of compact type (`b₁ = 0`, two genus-2 components). It fails (2).

Exactly two one-dimensional equisymmetric families pass through Bring: `S₄ ⊃ A₄` (Singerman:
`(1;2) ◁ (0;2,2,2,4)`) and `D₅ ⊃ C₅` (`(0;5,5,5,5) ◁ (0;2,2,5,5)`). `S₅` and `A₅` keep none.
So among equisymmetric families through Bring, the `S₄` family is the **unique** one with the
Legendre family as a quotient branched at its four branch points.

**Rejected candidates.** (a) The "Bring pencil" `Σx = Σx² = 0, Σx³ = λ·…` inside `ℙ⁴`: on
`Σx = 0` the only `S₅`-invariant cubic is `Σx³`, so an `S₅`-invariant deformation of the cubic is
trivial (rigidity again); Edge's pencil `λS₄⁵ + μS₅⁴` is a pencil of surfaces cutting divisors on
`B`, not a family of curves. (b) The abelian family `E_τ⁴` with `S₅` symmetry (González-Aguilera–
Rodríguez 2000; Braden–Disney-Hogg fn. 8): by Torelli, `Aut(Jac C, Θ) = Aut(C) × {±1}` for
non-hyperelliptic `C`, and `S₅` has trivial centre, so an `S₅`-symmetric Jacobian is Bring's (a
hyperelliptic genus-4 curve cannot carry `S₅`: `S₅ ⊄ PGL₂(ℂ)`). Hence that family is not a family
of Jacobians away from isolated points. Not formalised. (c) `A₅`-covers of `ℙ¹` branched at 4
points of genus 4 do not exist (`a5_no_one_dim_signature`); at 3 points they are rigid.

## Literature

- G. Riera, R. Rodríguez, *The period matrix of Bring's curve*, Pacific J. Math. 154 (1992)
  179–200 (<https://msp.org/pjm/1992/154-1/p09.xhtml>). Period matrix; `Jac ~ E⁴` quoted from
  Serre. No family or degeneration.
- H. W. Braden, T. P. Northover, *Bring's curve: its period matrix and the vector of Riemann
  constants*, SIGMA 8 (2012) 065, arXiv:1206.6004. No family.
- H. W. Braden, L. Disney-Hogg, *Bring's curve: old and new*, arXiv:2208.13692. §4.1 quotient
  genus table; **§4.3: `B/A₄ = E₃`, `j = 5·211³/2¹⁵ = j(3τ₀)`; `B/C₄ = E₂`, `j = −25/2 = j(5τ₀)`;
  `B/S₄ = ℙ¹`** (confirmed via WebFetch of the arXiv PDF). Footnote 8: a one-parameter family of
  `A₅`-invariant ppav deforming `Jac B` (refs [Zi21, LZ21]); no family of curves, no degeneration,
  no positive characteristic. It does not state the `S₄` signature `(2,2,2,4)`.
- W. L. Edge, *Bring's curve*, J. London Math. Soc. (2) 18 (1978) 539–545
  (<https://webhomes.maths.ed.ac.uk/cheltsov/edge2020/pdf/1978a.pdf>). The pencil
  `λS₄⁵ + μS₅⁴ = 0` of surfaces cuts the `g¹₂₀ = B → B/S₅`; a degenerate member is the square of
  the ten planes. A pencil of divisors on `B`, not of curves.
- F. Klein, *Vorlesungen über das Ikosaeder* (1884): Bring–Jerrard reduction of the quintic;
  `B` as `{e₁ = e₂ = e₃ = 0}`. Used for `z⁵ + e₄z − e₅`.
- T. Kohno, *Monodromy representations of braid groups and Yang–Baxter equations*, Ann. Inst.
  Fourier 37 (1987) 139–160: Burau at `e^{2πiα}` is the monodromy of `∫∏(x − zᵢ)^{−α}dx`; `α = ½`
  for the Legendre factor here, `α ∈ (1/5)ℤ` for the `D₅`/`C₅` family.
- S. A. Broughton, *The equisymmetric stratification of the moduli space and the Krull dimension
  of mapping class groups*, Topology Appl. 37 (1990) 101–113: strata are irreducible, of dimension
  `3h − 3 + r`.
- D. Singerman, *Finitely maximal Fuchsian groups*, J. London Math. Soc. (2) 6 (1972) 29–38:
  `(1;t) ◁ (0;2,2,2,2t)`, `(0;t,t,u,u) ◁ (0;2,2,t,u)`.
- H. Kimura, *Classification of automorphism groups, up to topological equivalence, of compact
  Riemann surfaces of genus 4*, J. Algebra 264 (2003) 26–54; K. Magaard, T. Shaska,
  S. Shpectorov, H. Völklein, *The locus of curves with prescribed automorphism group*, RIMS
  Kôkyûroku 1267 (2002). D. Swinarski's genus-4 table
  (<https://faculty.fordham.edu/dswinarski/RiemannSurfaceAutomorphisms/genus-4.htm>) lists
  `S₄ = (24,12)`, signature `(2,2,2,4)`, as a one-dimensional locus. It does not list a `D₅`
  stratum; I did not find a source for the generic automorphism group of Bring's `D₅` stratum
  (see "Open").
- E. Bujalance, F. J. Cirre, M. Conder and collaborators on equisymmetric strata
  (e.g. arXiv:1706.09862, *Topologically singular points in the moduli space of Riemann
  surfaces*): background; no Bring-specific family found.
- G. González-Diez, G. Jones and others on Bring as a regular dessin (e.g. arXiv:1201.1646,
  arXiv:2503.23780 on Belyi functions on Bring): rigid/arithmetic viewpoint; no family.
- J. Harris, D. Mumford, *On the Kodaira dimension of the moduli space of curves*, Invent. Math.
  67 (1982) 23–86: admissible covers (stable limit of a family of covers of `ℙ¹` as branch points
  collide). D. Abramovich, A. Corti, A. Vistoli, Comm. Algebra 31 (2003): twisted bundles.
- E. Kani, M. Rosen, *Idempotent relations and factors of Jacobians*, Math. Ann. 284 (1989)
  307–327: `Jac(C) ~ E × B³` from the quotient maps by `A₄` and the three `C₄`.
- V. González-Aguilera, R. E. Rodríguez, *Families of irreducible principally polarized abelian
  varieties isomorphic to a product of elliptic curves*, Proc. AMS 128 (2000) 629–636.
- J. Silverman, *Advanced Topics in the Arithmetic of Elliptic Curves*, GTM 151, Ch. V (Tate
  curve; for a cyclic `N`-isogeny with `|K ∩ μ_N| = a`, `v(q') = v(q)·a²/N`).

No reference found states a one-parameter family through Bring's curve with a given
degeneration, or its cusps. The family itself (Galois closure of quartics, `S₄ (0;2,2,2,4)`) is
classical; its passage through Bring and the cusp analysis here are deductions.

**Corpus grep** (`folio/`, `docs/`, `lean/QOU`: Hurwitz space, equisymmetric, Bring family,
`S₄` quotient). Reused: `BringSymmetryQuotientGenus.lean` (genus table of all 19 subgroup classes,
`H⁰(K) = [2,1,1,1]`; the probe below reproduces it), `BringMaximalDegeneration.StableGraph`,
`BringDegenerationVanishingPeriods`, `HeckeBurauCusp`/`BorromeanWordForcing.burauGen`.
**Disagreement found:** `2026-07-18-bring-s4-elliptic-factor-genus-and-period-block.md` says
`genus(B/S₄) = 1` using `H^{1,0} = std = [4,1]`. That contradicts `BringSymmetryQuotientGenus`
(`[2,1,1,1]`, `B/S₄` genus 0), Braden–Disney-Hogg §4.3 (`B/S₄ = ℙ¹`) and the signature computed
here. The genus-1 curve is `B/A₄`. Not edited (existing doc).

## Result (Lean)

Sorry-free; no `axiom`, no `instance`. `#print axioms` (scratch copy) on all 43 theorems: at most
`propext`, `Classical.choice`, `Quot.sound` (11 use none). Checked with lean-direct (`lean`
4.24.0, no `lake`). `strangler-ratchet-diff.py --base HEAD`: the same 4 pre-existing
divided-power findings with or without these files (none in them); no new crossing.

**Combinatorial/algebraic**: `folio/quantum-observable-universe/lean/QOU/MassTheory/BringS4LegendreFamily.lean`
(namespace `QOU.MassTheory.BringS4LegendreFamily`). Permutations are lists of images; finite group
facts by `decide`; no field class, no `field_simp`.

- `a5_no_one_dim_signature`, `s5_no_one_dim_signature`: no 1-dimensional genus-4 signature for
  `A₅`, `S₅`. `oneDim_signatures_rh`: RH for `S₄ (0;2,2,2,4)`, `A₄ (1;2)`, `D₅ (0;2,2,5,5)`,
  `C₅ (0;5,5,5,5)`.
- `bringTriple_prod`, `bringTriple_orders`, `bringTriple_card`: a `(2,4,5)` triple generating
  `S₅`. `bring_S4_signature`, `bring_S4_quotient_genus_zero`: `B/S₄` has signature `(0;2,2,2,4)`.
- `s4Vec_prod`, `s4Vec_card`, `s4Vec_hurwitz_prod`; `cuspCounts`; `s4Cusp12_counts`,
  `s4Cusp23_counts`, `s4Cusp13_counts`, `s4_cusps_b1_genus`: at the three boundary points of
  `M̄₀,₄`, components/genera/nodes and `b₁ = 4`, `Σ g = 0`.
- `AdmissibleBridge` (hypothesis structure, Harris–Mumford), `totallyDegenerate_of_bridge`,
  `s4_cusp_totallyDegenerate`.
- `bouquet4`, `doubledTriangle` (stable graphs), `…_b1 = 4`, `…_arithGenus = bringGenus`,
  `…_isTotallyDegenerate`, `bouquet4_bridge`, `doubledTriangle_bridge` (hypotheses consistent).
- `s4Vec_all_odd`, `legendreQuotient_genus_one`, `legendre_cusp_monodromy`
  (`burauGen 0 ^ 2 = [[1,2],[0,1]]`).
- `d5Vec_prod`, `d5Vec_card`, `d5Vec_all_even`, `d5_sign_quotient_genus_zero`,
  `d5Cusp12_counts`, `d5Cusp23_counts`, `d5_cusps_b1`: the `D₅` contrast.
- `jNum`, `jDen`, `eCoeffs`, `bCoeffs`, `jE_num_eq`, `jE_den_eq`, `jB_num_eq`, `jB_den_eq`
  (over any `CommRing`), `bring_quartic_factor`, `bring_quartic_depressed`, `bring_point_scaling`,
  `bring_jE`, `bring_jB`.
- `sq_ne_three_mul_sq`, `IsogenyAtCusps` (hypothesis structure: Tate-curve isogeny valuation
  rule), `no_isogeny_at_cusps`.

**Period**: `folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/BringS4FamilyVanishingPeriods.lean`
(namespace `QOU.Archimedean.BringS4FamilyVanishingPeriods`): `IsS4Cusp`,
`graphCycleSum_s4_cusp (Core; formerly graphPeriodSum_s4_cusp)`, `phi_equation_s4_cusp`, `phi_equation_bouquet4`,
`phi_equation_doubledTriangle`. Equations, not the class `GermPeriodShare`.

Both files are imported in `QOU.lean`. No existing Lean file edited.

**Probe**: `computations/probes/bring_one_param_families_probe.py` (sympy, exact): signatures of
all 19 subgroup classes from Bring's triple; generating vectors and braid orbits of the `S₄` and
`D₅` strata (one `S₄` orbit of 384 vectors; two `D₅` orbits, Bring's identified by the
rotation numbers); every collision of every vector; `H₁(Γ)` as `S₄`-character; `j(E)`, `j(B)`;
the class-50a points `ν ∈ {8/5, −256/135}` (Bring is `8/5`, from its quartic). The Lean proves one
representative vector's three boundary points; the probe covers the whole orbit.

## Deep facts carried as named hypotheses (not proved, not axioms)

| Field / statement | Theorem | Source |
|---|---|---|
| `AdmissibleBridge.b1_eq`, `.genus_eq` | stable limit of a family of `G`-covers at a collision = admissible cover; components `G/⟨hᵢ,hⱼ⟩`, `G/⟨h_k,h_l⟩`, nodes `G/⟨hᵢhⱼ⟩` | Harris–Mumford 1982; ACV 2003 |
| `IsogenyAtCusps.rule` | Tate-curve valuation under a cyclic `N`-isogeny | Silverman ATAEC V |
| prose only | the `S₄`-stratum through `B` is the Hurwitz family of `s4Vec` (one braid orbit) | Riemann existence; Broughton 1990; probe |
| prose only | models `E: y² = disc`, `B: ψ² = (θ+p)²(θ−p) − 4q²` of the `A₄`-, `C₄`-quotients | Galois theory of the quartic (resolvent cubic) |
| prose only | vanishing cycles at a node = `H₁(Γ)`; `rk N` = toric rank = `b₁` | Picard–Lefschetz; Clemens–Schmid |

## Does this close `GermDegenerationIsMumford`?

**Partly. It is reduced to one named modelling statement plus cited theorems.** Recall the
hypothesis: *the degeneration selected by the germ holonomy (the Legendre/Tate cusp of the
elliptic factor) extends to a degeneration of Bring's curve whose special fibre is totally
degenerate; its vanishing cycles are the `b₁(Γ) = 4` independent cycles, and `graphPeriodSum Γ` is
what Φ's `μ₁` inverts.*

- **The extension step now has a construction.** In the `S₄` family the Legendre family is
  literally a quotient (`C_λ/A₄`), and its cusps (`λ → 0, 1, ∞`) are cusps of a family of genus-4
  curves through Bring's curve. Every such cusp is totally degenerate with `b₁ = 4`, computed from
  the monodromy, given the Harris–Mumford bridge. The archimedean-vs-2-adic mismatch of the
  previous audit does not arise: this is a complex one-parameter family.
- **What it rests on.** (i) `AdmissibleBridge` (Harris–Mumford) and the other cited facts in the
  table. (ii) The named modelling statement **`GermFamilyIsEquisymmetric`**: *the family that
  carries the germ keeps a subgroup of `Aut(Bring)`.* Within equisymmetric families the `S₄`
  family is the unique one with a Legendre quotient branched at its four branch points, so (ii)
  selects it. Without (ii), non-symmetric families through Bring with an elliptic quotient are
  not excluded and are not analysed here.
- **What it does not give.** Only one of the four vanishing cycles at each cusp is the Legendre
  germ's own; three belong to `B_λ³`, a non-isogenous family (`no_isogeny_at_cusps`). So the
  hypothesis's phrase "its vanishing cycles are then the `b₁ = 4` cycles" is true of the family,
  but "the germ's holonomy accounts for all four" is false: the germ accounts for one, and the
  `S₄` structure supplies the other three. That each of the four carries the Kohno share `2π`
  applies the owner's 21:15Z ruling to each elliptic quotient's `dx/y`; that is a reading, not
  derived. The last clause (`graphPeriodSum Γ` is what `μ₁` inverts) remains the Φ identification,
  untouched.

So: `GermDegenerationIsMumford` ⇐ `GermFamilyIsEquisymmetric` + `AdmissibleBridge` (+ cited
models), for the geometric part (total degeneration, `b₁ = 4`). The Φ reading of the period
remains open as before.

## Open

- `GermFamilyIsEquisymmetric` (modelling statement, above). Owner decision whether it is the
  intended reading of "the germ's degeneration".
- Whether the `4 = 1 + 3` split (Legendre + `B³`) is acceptable for Φ's count, or Φ needs all
  four cycles from one elliptic family (no such family through Bring is known; the `E_τ⁴` family
  is not one of Jacobians).
- The generic automorphism group of Bring's `D₅` stratum (Swinarski's table lists none of order 10
  at `δ = 1`); it does not affect the `S₄` result.
- `ν = −256/135` is a second member of the `S₄` family with both quotients in class 50a
  (`j(E) = j(τ₀)`, `j(B) = −25/2`); it is not Bring (Bring's quartic gives `8/5`). Not examined.
- Hurwitz ramification index at each cusp (the power `L` in `(T_δ²)^L`) is not computed in Lean.

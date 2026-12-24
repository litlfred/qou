import QOU.MassTheory.BringMaximalDegeneration
import QOU.MassTheory.BorromeanWordForcing
import Mathlib.Data.List.Dedup
import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# A one-parameter family through Bring's curve whose cusps are totally degenerate and whose
# `A₄`-quotient is the Legendre family

Bean `qou-l4t2`, epic 08a2 (germ route). Exploration only: no instance or term of
`GermPeriodShare`, no core definition, axiom or master parameter changed, nothing wired into
compute. Audit: `docs/audits/2026-12-04-bring-family-germ.md`.

Bring's curve `B` is rigid, so any family through it breaks part of `Aut(B) ≅ S₅`. The
families that keep a subgroup `H ≤ S₅` are the equisymmetric strata of Broughton (1990); the
stratum of `(B, H)` has dimension `3h − 3 + r`, where `(h; m₁,…,m_r)` is the signature of
`B → B/H`. This file is the finite-group and integer-arithmetic part of the answer.

## What is proved

1. **`S₅` and `A₅` keep no family** (`a5_no_one_dim_signature`, `s5_no_one_dim_signature`):
   no genus-4 signature `(0; m₁,…,m₄)` or `(1; m)` with element orders of `A₅` (resp. `S₅`)
   satisfies Riemann–Hurwitz.
2. **Bring's `S₄`-quotient has signature `(0; 2,2,2,4)`** (`bring_S4_signature`,
   `bring_S4_quotient_genus_zero`): from the explicit `(2,4,5)` generating triple of `S₅`
   (`bringTriple_prod`, `bringTriple_card`), the degree-5 cover `B/S₄ → B/S₅` has the
   monodromy of the triple acting on 5 letters; the transposition fixes 3 letters (three branch
   points of order 2), the 4-cycle fixes 1 (one of order 4), the 5-cycle none. So the `S₄`
   stratum through `B` is one-dimensional (`oneDim_signatures_rh`).
3. **Every cusp of the `S₄` family is totally degenerate with `b₁ = 4`**
   (`s4Cusp12_counts`, `s4Cusp23_counts`, `s4Cusp13_counts`, `s4_cusp_totallyDegenerate`). For
   a `G`-cover of `ℙ¹` branched at 4 points, the admissible-cover limit at the boundary point
   where branch points `i, j` collide (Harris–Mumford 1982) has components `G/⟨hᵢ,hⱼ⟩` and
   `G/⟨h_k,h_l⟩`, nodes `G/⟨hᵢhⱼ⟩`, and component genera from Riemann–Hurwitz. For the explicit
   `S₄` vector `s4Vec` (`s4Vec_prod`, `s4Vec_card`) the three boundary points of `M̄₀,₄` give
   `b₁ = |E| − |V| + 1 = 4` and all component genera `0`. The step "this count is the dual graph
   of the stable limit" is the cited theorem, carried as the hypothesis `AdmissibleBridge`.
4. **The stabilised graphs** (`bouquet4`, `doubledTriangle`): a rational curve with four nodes
   (cusps where two transpositions with product a 3-cycle collide) and three rational curves
   pairwise meeting twice (product a double transposition). Both are totally degenerate stable
   graphs of Bring's genus with `b₁ = 4` (`bouquet4_b1`, `doubledTriangle_b1`), and both satisfy
   the bridge (`bouquet4_bridge`, `doubledTriangle_bridge`), so the hypotheses are consistent.
5. **The Legendre factor** (`s4Vec_all_odd`, `legendreQuotient_genus_one`): all four branch
   generators are odd, so `B_λ/A₄` is the double cover of `B_λ/S₄ ≅ ℙ¹` branched at the four
   branch points: the Legendre curve of their cross-ratio, genus 1. Its local monodromy at a cusp
   is the Picard–Lefschetz `[[1,2],[0,1]] = burauGen 0 ^ 2` (`legendre_cusp_monodromy`), the
   square of the Hecke-at-`q² = −1` Burau generator of `HeckeBurauCusp`.
6. **Contrast, the `D₅` family** (`d5Vec_all_even`, `d5_sign_quotient_genus_zero`,
   `d5Cusp12_counts`, `d5Cusp23_counts`): the other one-dimensional family through `B` (the
   cyclic quintic covers `y⁵ = x(x−λ)⁴(x−1)²`) lies in `A₅`, has no Legendre quotient, and has a
   compact-type cusp (`b₁ = 0`, two genus-2 components) besides a totally degenerate one.
7. **The two elliptic factors and Bring's point** (`jE_num_eq`, `jE_den_eq`, `jB_num_eq`,
   `jB_den_eq`, `bring_jE`, `bring_jB`): the family is the Galois closure of the quartic
   polynomials `t⁴ + p t² + q t`. With the classical models `E: y² = disc_t(f − x)` (the
   `A₄`-quotient) and `B: ψ² = (θ+p)²(θ−p) − 4q²` (the `C₄`-quotient, on the resolvent cubic),
   `j(E) = 4096 p³(27q² − p³)³ / (q²(27q² + 8p³)³)` and `j(B) = −1024 p⁶ / (q²(27q² + 8p³))`,
   stated as numerator/denominator identities (no division). Bring's quartic is
   `Z⁴ + Z³ + Z² + Z` (`bring_quartic_factor`, `bring_quartic_depressed`), i.e. `(p, q) ~ (10, 40)`,
   where `j(E) = 5·211³/2¹⁵ = j(3τ₀)` and `j(B) = −25/2 = j(5τ₀)`: the values Braden–Disney-Hogg
   §4.3 give for `B/A₄` and `B/C₄`.
8. **`B_λ` is not isogenous to `E_λ` in the family** (`no_isogeny_at_cusps`): the pole orders
   of `j(E), j(B)` are `(2, 2)` at `q = 0` and `(3, 1)` at `27q² + 8p³ = 0`; a cyclic `N`-isogeny
   of Tate curves multiplies the valuation of the Tate parameter by `a²/N` (`a = |K ∩ μ_N|`), and
   no `N` fits both (`sq_ne_three_mul_sq`). So `Jac(B_λ) ~ E_λ × B_λ³` with only `E_λ` Legendre:
   of the four vanishing cycles at a cusp, one is the Legendre germ's.

Finite group computations are on permutations written as lists of images, checked by `decide`;
everything else is integer or rational arithmetic. No `ℝ`, no measured value.

-- Ref: [broughton1990] S. A. Broughton, The equisymmetric stratification of the moduli space and
--   the Krull dimension of mapping class groups, Topology Appl. 37 (1990) 101–113.
-- Ref: [harris-mumford1982] J. Harris, D. Mumford, On the Kodaira dimension of the moduli space
--   of curves, Invent. Math. 67 (1982) 23–86 (admissible covers).
-- Ref: [kimura2003] H. Kimura, Classification of automorphism groups, up to topological
--   equivalence, of compact Riemann surfaces of genus 4, J. Algebra 264 (2003) 26–54.
-- Ref: [braden-disney-hogg-2022] H. W. Braden, L. Disney-Hogg, Bring's curve: old and new,
--   arXiv:2208.13692, §4.3 (`B/A₄`: `j = 5·211³/2¹⁵`; `B/C₄`: `j = −25/2`).
-- Ref: [kani-rosen1989] E. Kani, M. Rosen, Idempotent relations and factors of Jacobians,
--   Math. Ann. 284 (1989) 307–327.
-- Ref: [silverman1994] J. Silverman, Advanced Topics in the Arithmetic of Elliptic Curves,
--   GTM 151, Ch. V (Tate curve).
-/

set_option autoImplicit false
set_option maxRecDepth 100000

namespace QOU.MassTheory
namespace BringS4LegendreFamily

open Finset BringMaximalDegeneration

/-! ## 1. `A₅` and `S₅` keep no one-parameter family -/

/-- A one-dimensional stratum has signature `(0; m₁,…,m₄)` or `(1; m)`. For `|G| = 60` and genus
4, Riemann–Hurwitz `6 = 60(2h − 2 + Σ(1 − 1/mᵢ))` reads `Σ 1/mᵢ = 19/10` (four points) or
`1/m = 9/10` (one point). No element orders `m ∈ {2,3,5}` of `A₅` solve either. -/
theorem a5_no_one_dim_signature :
    (∀ a ∈ ({2, 3, 5} : Finset ℕ), ∀ b ∈ ({2, 3, 5} : Finset ℕ),
      ∀ c ∈ ({2, 3, 5} : Finset ℕ), ∀ d ∈ ({2, 3, 5} : Finset ℕ),
        10 * (b * c * d + a * c * d + a * b * d + a * b * c) ≠ 19 * (a * b * c * d)) ∧
    (∀ m ∈ ({2, 3, 5} : Finset ℕ), 10 ≠ 9 * m) := by
  decide

/-- The same for `S₅` (`|G| = 120`, orders `{2,3,4,5,6}`): `Σ 1/mᵢ = 39/20` or `1/m = 19/20`. -/
theorem s5_no_one_dim_signature :
    (∀ a ∈ ({2, 3, 4, 5, 6} : Finset ℕ), ∀ b ∈ ({2, 3, 4, 5, 6} : Finset ℕ),
      ∀ c ∈ ({2, 3, 4, 5, 6} : Finset ℕ), ∀ d ∈ ({2, 3, 4, 5, 6} : Finset ℕ),
        20 * (b * c * d + a * c * d + a * b * d + a * b * c) ≠ 39 * (a * b * c * d)) ∧
    (∀ m ∈ ({2, 3, 4, 5, 6} : Finset ℕ), 20 ≠ 19 * m) := by
  decide

/-- The one-dimensional signatures through Bring's curve (enumeration of the 19 subgroup classes
in the audit's probe): `S₄ (0;2,2,2,4)`, `A₄ (1;2)`, `D₅ (0;2,2,5,5)`, `C₅ (0;5,5,5,5)`. Each
satisfies Riemann–Hurwitz `2·4 − 2 = |H|(2h − 2) + Σ |H|(1 − 1/mᵢ)`, written in integers. -/
theorem oneDim_signatures_rh :
    (6 : ℤ) = 24 * (0 - 2) + (12 + 12 + 12 + 18) ∧
    (6 : ℤ) = 12 * (2 - 2) + 6 ∧
    (6 : ℤ) = 10 * (0 - 2) + (5 + 5 + 8 + 8) ∧
    (6 : ℤ) = 5 * (0 - 2) + (4 + 4 + 4 + 4) := by
  norm_num

/-! ## 2. Permutations as lists of images -/

/-- `p` applied to `i` (`p` is the list `[p 0, p 1, …]`). -/
def app (p : List ℕ) (i : ℕ) : ℕ := p.getD i i

/-- Composition `(p * q) i = p (q i)`, the convention of `Equiv.Perm`. -/
def pmul (p q : List ℕ) : List ℕ := (List.range p.length).map fun i => app p (app q i)

/-- One closure step: right-multiply by every generator, remove duplicates. -/
def genStep (gens : List (List ℕ)) (S : List (List ℕ)) : List (List ℕ) :=
  (S ++ S.flatMap fun s => gens.map (pmul s)).dedup

/-- The subgroup generated by `gens` (as a list of distinct elements), after `fuel` steps from
the identity of `Fin n`. For a finite group, closure under right multiplication by the
generators is the generated subgroup; `genStep` fixing the list certifies the fuel suffices. -/
def genSet (n fuel : ℕ) (gens : List (List ℕ)) : List (List ℕ) :=
  (genStep gens)^[fuel] [List.range n]

/-- The order of the subgroup generated by `gens`. -/
def gOrd (n fuel : ℕ) (gens : List (List ℕ)) : ℕ := (genSet n fuel gens).length

/-- The number of letters fixed by `p`. -/
def fixedCount (p : List ℕ) : ℕ := ((List.range p.length).filter fun i => app p i = i).length

/-- The number of inversions of `p`; `p` is odd iff this is odd. -/
def inversions (p : List ℕ) : ℕ :=
  ((List.range p.length).flatMap fun i =>
    ((List.range p.length).filter fun j => i < j ∧ app p j < app p i)).length

/-! ## 3. Bring's `S₅` triple and its `S₄`-quotient -/

/-- The transposition `(0 1)`. -/
def bx : List ℕ := [1, 0, 2, 3, 4]
/-- A 4-cycle on `{1,2,3,4}`. -/
def by4 : List ℕ := [0, 2, 3, 4, 1]
/-- The 5-cycle `(x y)⁻¹`. -/
def bz : List ℕ := [4, 0, 1, 2, 3]

/-- The `(2,4,5)` triple multiplies to the identity. -/
theorem bringTriple_prod : pmul (pmul bx by4) bz = List.range 5 := by decide

/-- Orders `2, 4, 5`. -/
theorem bringTriple_orders : gOrd 5 6 [bx] = 2 ∧ gOrd 5 6 [by4] = 4 ∧ gOrd 5 6 [bz] = 5 := by
  decide

/-- The triple generates `S₅` (120 elements; the closure is stable). -/
theorem bringTriple_card :
    gOrd 5 12 [bx, by4] = 120 ∧ (genStep [bx, by4] (genSet 5 12 [bx, by4])).length = 120 := by
  decide +kernel

/-- **Bring's `S₄`-signature.** `S₄` is the stabiliser of a letter, so `B/S₄ → B/S₅` is the
degree-5 cover whose monodromy is the triple acting on 5 letters. A fixed letter of a generator
of order `m` is a branch point of order `m` on `B/S₄`; a cycle of full length `m` is unbranched.
The transposition fixes 3 letters, the 4-cycle 1, the 5-cycle 0: signature `(·; 2,2,2,4)`. -/
theorem bring_S4_signature : fixedCount bx = 3 ∧ fixedCount by4 = 1 ∧ fixedCount bz = 0 := by
  decide

/-- Riemann–Hurwitz for the degree-5 cover `B/S₄ → ℙ¹`: ramification `(5 − #cycles)` summed over
the triple is `1 + 3 + 4 = 8`, so `2h − 2 = 5·(−2) + 8` and `h = 0`. -/
theorem bring_S4_quotient_genus_zero : (2 * 0 - 2 : ℤ) = 5 * (-2) + ((5 - 4) + (5 - 2) + (5 - 1)) := by
  norm_num

/-! ## 4. The `S₄` family and its three boundary points -/

/-- A generating vector of type `(2,2,2,4)` in `S₄`: `(0 1)`, `(2 3)`, `(1 2)`, a 4-cycle. -/
def s4Vec : List (List ℕ) := [[1, 0, 2, 3], [0, 1, 3, 2], [0, 2, 1, 3], [2, 0, 3, 1]]

theorem s4Vec_prod :
    pmul (pmul (pmul [1, 0, 2, 3] [0, 1, 3, 2]) [0, 2, 1, 3]) [2, 0, 3, 1] = List.range 4 := by
  decide

theorem s4Vec_card :
    gOrd 4 24 s4Vec = 24 ∧ (genStep s4Vec (genSet 4 24 s4Vec)).length = 24 := by decide

/-- Genus of a `K`-cover (`|K| = k`) of `ℙ¹` branched at points of orders `os`:
`2g − 2 = −2k + Σ (k − k/o)`. -/
def compGenus (k : ℕ) (os : List ℕ) : ℤ :=
  (((os.map fun o => (k : ℤ) - (k / o : ℕ)).sum) - 2 * k + 2) / 2

/-- Data of the admissible-cover limit when the generators `a, b` collide and `c, d` (with
`a b c d = 1`) stay apart, for a group of order `G` on `n` letters: number of components over
each side, their genera, number of nodes, and `b₁ = |E| − |V| + 1`. -/
structure CuspCounts where
  nA : ℕ
  gA : ℤ
  nB : ℕ
  gB : ℤ
  edges : ℕ
  deriving DecidableEq

def cuspCounts (n G fuel : ℕ) (a b c d : List ℕ) : CuspCounts :=
  let kA := gOrd n fuel [a, b]
  let kB := gOrd n fuel [c, d]
  let e := gOrd n fuel [pmul a b]
  { nA := G / kA
    gA := compGenus kA [gOrd n fuel [a], gOrd n fuel [b], e]
    nB := G / kB
    gB := compGenus kB [gOrd n fuel [c], gOrd n fuel [d], e]
    edges := G / e }

/-- `b₁ = |E| − |V| + 1` of the (bipartite, connected) limit graph. -/
def CuspCounts.b1 (d : CuspCounts) : ℤ := (d.edges : ℤ) - (d.nA + d.nB) + 1

/-- `Σ g_v` over the components of the limit. -/
def CuspCounts.genusSum (d : CuspCounts) : ℤ := d.nA * d.gA + d.nB * d.gB

/-- Boundary point `{1,2} | {3,4}`: `(0 1)` and `(2 3)` collide, product a double transposition.
Six components over the `⟨(01),(23)⟩` side (`V₄`-type, order 4), three over the `D₄` side,
twelve nodes. -/
theorem s4Cusp12_counts :
    cuspCounts 4 24 24 [1, 0, 2, 3] [0, 1, 3, 2] [0, 2, 1, 3] [2, 0, 3, 1] =
      { nA := 6, gA := 0, nB := 3, gB := 0, edges := 12 } := by
  decide

/-- Boundary point `{2,3} | {4,1}`: `(2 3)` and `(1 2)` collide, product a 3-cycle. Four
components over the `S₃` side, one over the `S₄` side, eight nodes. -/
theorem s4Cusp23_counts :
    cuspCounts 4 24 24 [0, 1, 3, 2] [0, 2, 1, 3] [2, 0, 3, 1] [1, 0, 2, 3] =
      { nA := 4, gA := 0, nB := 1, gB := 0, edges := 8 } := by
  decide

/-- The Hurwitz move at positions 2, 3: `(t₁, t₂, t₃, f) ↦ (t₁, t₂ t₃ t₂⁻¹, t₂, f)`; `(2 3)` is
an involution, so `t₂ t₃ t₂⁻¹ = t₂ t₃ t₂ = (1 3)`. The product is unchanged. -/
theorem s4Vec_hurwitz_prod :
    pmul [0, 1, 3, 2] (pmul [0, 2, 1, 3] [0, 1, 3, 2]) = [0, 3, 2, 1] ∧
    pmul (pmul (pmul [1, 0, 2, 3] [0, 3, 2, 1]) [0, 1, 3, 2]) [2, 0, 3, 1] = List.range 4 := by
  decide

/-- Boundary point `{1,3} | {2,4}` (after the Hurwitz move): `(0 1)` and `(1 3)` collide,
product a 3-cycle. Same counts as `{2,3} | {4,1}`. -/
theorem s4Cusp13_counts :
    cuspCounts 4 24 24 [1, 0, 2, 3] [0, 3, 2, 1] [0, 1, 3, 2] [2, 0, 3, 1] =
      { nA := 4, gA := 0, nB := 1, gB := 0, edges := 8 } := by
  decide

/-- At all three boundary points, `b₁ = 4` and every component is rational. -/
theorem s4_cusps_b1_genus :
    (cuspCounts 4 24 24 [1, 0, 2, 3] [0, 1, 3, 2] [0, 2, 1, 3] [2, 0, 3, 1]).b1 = 4 ∧
    (cuspCounts 4 24 24 [1, 0, 2, 3] [0, 1, 3, 2] [0, 2, 1, 3] [2, 0, 3, 1]).genusSum = 0 ∧
    (cuspCounts 4 24 24 [0, 1, 3, 2] [0, 2, 1, 3] [2, 0, 3, 1] [1, 0, 2, 3]).b1 = 4 ∧
    (cuspCounts 4 24 24 [0, 1, 3, 2] [0, 2, 1, 3] [2, 0, 3, 1] [1, 0, 2, 3]).genusSum = 0 ∧
    (cuspCounts 4 24 24 [1, 0, 2, 3] [0, 3, 2, 1] [0, 1, 3, 2] [2, 0, 3, 1]).b1 = 4 ∧
    (cuspCounts 4 24 24 [1, 0, 2, 3] [0, 3, 2, 1] [0, 1, 3, 2] [2, 0, 3, 1]).genusSum = 0 := by
  rw [s4Cusp12_counts, s4Cusp23_counts, s4Cusp13_counts]
  simp [CuspCounts.b1, CuspCounts.genusSum]

/-! ## 5. The bridge to the stable graph (cited, carried as a hypothesis) -/

variable {V H : Type*} [Fintype V] [Fintype H] [DecidableEq V]

/-- **Harris–Mumford bridge** (hypothesis, not proved). The stable limit of the family at the
cusp has dual graph `Γ`, obtained from the admissible-cover graph by contracting rational
components with two nodes. Contraction keeps `b₁` and `Σ g_v`. Source: Harris–Mumford 1982 §4;
Abramovich–Corti–Vistoli 2003. -/
structure AdmissibleBridge (Γ : StableGraph V H) (d : CuspCounts) : Prop where
  b1_eq : Γ.b1 = d.b1
  genus_eq : ∑ v, (Γ.genus v : ℤ) = d.genusSum

/-- From the counts: a stable graph bridged to a cusp with `b₁ = 4` and `Σ g_v = 0` is totally
degenerate, has Bring's arithmetic genus, and `b₁ = 4`. -/
theorem totallyDegenerate_of_bridge (Γ : StableGraph V H) (d : CuspCounts)
    (B : AdmissibleBridge Γ d) (hb : d.b1 = 4) (hg : d.genusSum = 0) :
    Γ.IsTotallyDegenerate ∧ Γ.arithGenus = bringGenus ∧ Γ.b1 = 4 := by
  have hsum : ∑ v, (Γ.genus v : ℤ) = 0 := B.genus_eq.trans hg
  have hT : Γ.IsTotallyDegenerate := by
    intro v
    have h0 := (Finset.sum_eq_zero_iff_of_nonneg (fun w _ => Int.natCast_nonneg (Γ.genus w))).1
      hsum v (Finset.mem_univ v)
    exact_mod_cast h0
  refine ⟨hT, ?_, B.b1_eq.trans hb⟩
  rw [StableGraph.arithGenus, hsum, B.b1_eq, hb, bringGenus_eq]; norm_num

/-- **Every cusp of the `S₄` family is totally degenerate** (given the cited bridge). -/
theorem s4_cusp_totallyDegenerate (Γ : StableGraph V H)
    (d : CuspCounts)
    (hd : d = cuspCounts 4 24 24 [1, 0, 2, 3] [0, 1, 3, 2] [0, 2, 1, 3] [2, 0, 3, 1] ∨
      d = cuspCounts 4 24 24 [0, 1, 3, 2] [0, 2, 1, 3] [2, 0, 3, 1] [1, 0, 2, 3] ∨
      d = cuspCounts 4 24 24 [1, 0, 2, 3] [0, 3, 2, 1] [0, 1, 3, 2] [2, 0, 3, 1])
    (B : AdmissibleBridge Γ d) :
    Γ.IsTotallyDegenerate ∧ Γ.arithGenus = bringGenus ∧ Γ.b1 = 4 := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := s4_cusps_b1_genus
  rcases hd with rfl | rfl | rfl
  · exact totallyDegenerate_of_bridge Γ _ B h1 h2
  · exact totallyDegenerate_of_bridge Γ _ B h3 h4
  · exact totallyDegenerate_of_bridge Γ _ B h5 h6

/-! ## 6. The stabilised graphs -/

/-- Half-edges of the bouquet: loop `i : Fin 4` and an end. -/
abbrev Bq4H := Fin 4 × Bool

/-- The branch swap of the bouquet. -/
def bq4Iota : Equiv.Perm Bq4H where
  toFun x := (x.1, !x.2)
  invFun x := (x.1, !x.2)
  left_inv x := by simp
  right_inv x := by simp

/-- **A rational curve with four nodes** (one vertex, four loops). The limit at a cusp where two
transpositions with product a 3-cycle collide: the eight nodes join the `S₄`-side component in
pairs through four `S₃`-side components with two nodes each, which contract. -/
def bouquet4 : StableGraph Unit Bq4H where
  vert _ := ()
  ι := bq4Iota
  ι_invol x := by simp [bq4Iota]
  ι_ne x := by
    rcases x with ⟨i, b⟩
    cases b <;> simp [bq4Iota]
  genus _ := 0
  connected u v := by cases u; cases v; exact Relation.ReflTransGen.refl
  stable v := by revert v; decide

theorem bouquet4_isTotallyDegenerate : bouquet4.IsTotallyDegenerate := fun _ => rfl

/-- `b₁ = 4 − 1 + 1 = 4`. -/
theorem bouquet4_b1 : bouquet4.b1 = 4 := by
  simp [StableGraph.b1, StableGraph.numEdges]

theorem bouquet4_arithGenus : bouquet4.arithGenus = bringGenus := by
  rw [StableGraph.arithGenus, bouquet4_b1, bringGenus_eq]; simp [bouquet4]

/-- Half-edges of the doubled triangle: edge `(i, k)` joins vertex `i` to `i + 1`; the `Bool`
is the end. -/
abbrev Dt3H := Fin 3 × Fin 2 × Bool

def dt3Vert (x : Dt3H) : Fin 3 := cond x.2.2 (x.1 + 1) x.1

def dt3Iota : Equiv.Perm Dt3H where
  toFun x := (x.1, x.2.1, !x.2.2)
  invFun x := (x.1, x.2.1, !x.2.2)
  left_inv x := by simp
  right_inv x := by simp

theorem dt3_adj (i : Fin 3) : Adj dt3Vert dt3Iota i (i + 1) := ⟨(i, 0, false), rfl, rfl⟩

theorem dt3_connected (u v : Fin 3) : Relation.ReflTransGen (Adj dt3Vert dt3Iota) u v := by
  have s : ∀ i : Fin 3, Relation.ReflTransGen (Adj dt3Vert dt3Iota) i (i + 1) :=
    fun i => Relation.ReflTransGen.single (dt3_adj i)
  have s2 : ∀ i : Fin 3, Relation.ReflTransGen (Adj dt3Vert dt3Iota) i (i + 1 + 1) :=
    fun i => (s i).trans (s (i + 1))
  fin_cases u <;> fin_cases v
  all_goals first
    | exact Relation.ReflTransGen.refl
    | exact s _
    | exact s2 _

/-- **Three rational curves meeting pairwise in two nodes.** The limit at a cusp where two
transpositions with product a double transposition collide: three `D₄`-side components with
four nodes each, joined in pairs through six `V₄`-side components with two nodes each. -/
def doubledTriangle : StableGraph (Fin 3) Dt3H where
  vert := dt3Vert
  ι := dt3Iota
  ι_invol x := by simp [dt3Iota]
  ι_ne x := by
    rcases x with ⟨i, k, b⟩
    cases b <;> simp [dt3Iota]
  genus _ := 0
  connected := dt3_connected
  stable v := by revert v; decide

theorem doubledTriangle_isTotallyDegenerate : doubledTriangle.IsTotallyDegenerate :=
  fun _ => rfl

/-- `b₁ = 6 − 3 + 1 = 4`. -/
theorem doubledTriangle_b1 : doubledTriangle.b1 = 4 := by
  simp [StableGraph.b1, StableGraph.numEdges]

theorem doubledTriangle_arithGenus : doubledTriangle.arithGenus = bringGenus := by
  rw [StableGraph.arithGenus, doubledTriangle_b1, bringGenus_eq]; simp [doubledTriangle]

/-- The bridge hypotheses are satisfiable: the bouquet meets the 3-cycle cusps' counts. -/
theorem bouquet4_bridge :
    AdmissibleBridge bouquet4
      (cuspCounts 4 24 24 [0, 1, 3, 2] [0, 2, 1, 3] [2, 0, 3, 1] [1, 0, 2, 3]) where
  b1_eq := by rw [bouquet4_b1, s4_cusps_b1_genus.2.2.1]
  genus_eq := by rw [s4_cusps_b1_genus.2.2.2.1]; simp [bouquet4]

/-- … and the doubled triangle meets the double-transposition cusp's counts. -/
theorem doubledTriangle_bridge :
    AdmissibleBridge doubledTriangle
      (cuspCounts 4 24 24 [1, 0, 2, 3] [0, 1, 3, 2] [0, 2, 1, 3] [2, 0, 3, 1]) where
  b1_eq := by rw [doubledTriangle_b1, s4_cusps_b1_genus.1]
  genus_eq := by rw [s4_cusps_b1_genus.2.1]; simp [doubledTriangle]

/-! ## 7. The Legendre factor and its cusp monodromy -/

/-- All four branch generators of the `S₄` family are odd permutations. -/
theorem s4Vec_all_odd : s4Vec.all (fun p => inversions p % 2 = 1) = true := by decide

/-- So the sign character is non-trivial at each branch point: `B_λ/A₄` is the double cover of
`ℙ¹` branched at all four points, `2h − 2 = 2·(−2) + 4`, `h = 1`: the Legendre curve
`y² = x(x−1)(x−λ)` of their cross-ratio `λ`. -/
theorem legendreQuotient_genus_one : (2 * 1 - 2 : ℤ) = 2 * (-2) + 4 := by norm_num

open QOU.Mass.BorromeanWordForcing in
/-- The Legendre family's local monodromy at `λ = 0` (two branch points make a full turn, the
half-twist lifts to the Dehn twist `T_δ`): `T_δ² = [[1,2],[0,1]]`, the square of the integer
Burau generator `burauGen 0` that `HeckeBurauCusp.b0_at_cusp` identifies with the Hecke
generator at `q² = −1` (up to the scalar `q`). -/
theorem legendre_cusp_monodromy :
    ((burauGen 0 : Matrix (Fin 2) (Fin 2) ℤ)) ^ 2 = !![1, 2; 0, 1] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [burauGen, sq, Matrix.mul_apply, Fin.sum_univ_two]

/-! ## 8. Contrast: the `D₅` family -/

/-- Bring's `D₅`-vector `(τ₁, τ₂, c⁴, c³)`: two reflections and 5-cycles in the two different
`D₅`-classes (rotation numbers `{1,4}` and `{2,3}` at the `C₅`-fixed points). -/
def d5Vec : List (List ℕ) :=
  [[4, 3, 2, 1, 0], [1, 0, 4, 3, 2], [4, 0, 1, 2, 3], [3, 4, 0, 1, 2]]

theorem d5Vec_prod :
    pmul (pmul (pmul [4, 3, 2, 1, 0] [1, 0, 4, 3, 2]) [4, 0, 1, 2, 3]) [3, 4, 0, 1, 2] =
      List.range 5 := by
  decide

theorem d5Vec_card : gOrd 5 10 d5Vec = 10 ∧ (genStep d5Vec (genSet 5 10 d5Vec)).length = 10 := by
  decide

/-- Every generator is even: `D₅ ⊂ A₅`, so there is no sign-quotient branched at the four
points. -/
theorem d5Vec_all_even : d5Vec.all (fun p => inversions p % 2 = 0) = true := by decide

/-- The only index-2 subgroup `C₅` contains the 5-cycles, so `B_λ/C₅ → ℙ¹` is branched only at
the two reflection points: `2h − 2 = 2·(−2) + 2`, `h = 0`. No Legendre quotient. -/
theorem d5_sign_quotient_genus_zero : (2 * 0 - 2 : ℤ) = 2 * (-2) + 2 := by norm_num

/-- `{1,2} | {3,4}`: the two reflections collide (product a 5-cycle): compact type, one rational
component and two genus-2 components joined at two nodes, `b₁ = 0`. -/
theorem d5Cusp12_counts :
    cuspCounts 5 10 10 [4, 3, 2, 1, 0] [1, 0, 4, 3, 2] [4, 0, 1, 2, 3] [3, 4, 0, 1, 2] =
      { nA := 1, gA := 0, nB := 2, gB := 2, edges := 2 } := by
  decide

/-- `{2,3} | {4,1}`: a reflection and a 5-cycle collide (product a reflection): totally
degenerate, `b₁ = 5 − 2 + 1 = 4` after contraction: the five-edge dipole. -/
theorem d5Cusp23_counts :
    cuspCounts 5 10 10 [1, 0, 4, 3, 2] [4, 0, 1, 2, 3] [3, 4, 0, 1, 2] [4, 3, 2, 1, 0] =
      { nA := 1, gA := 0, nB := 1, gB := 0, edges := 5 } := by
  decide

theorem d5_cusps_b1 :
    (cuspCounts 5 10 10 [4, 3, 2, 1, 0] [1, 0, 4, 3, 2] [4, 0, 1, 2, 3] [3, 4, 0, 1, 2]).b1 = 0 ∧
    (cuspCounts 5 10 10 [4, 3, 2, 1, 0] [1, 0, 4, 3, 2] [4, 0, 1, 2, 3]
      [3, 4, 0, 1, 2]).genusSum = 4 ∧
    (cuspCounts 5 10 10 [1, 0, 4, 3, 2] [4, 0, 1, 2, 3] [3, 4, 0, 1, 2] [4, 3, 2, 1, 0]).b1 = 4 ∧
    (cuspCounts 5 10 10 [1, 0, 4, 3, 2] [4, 0, 1, 2, 3] [3, 4, 0, 1, 2]
      [4, 3, 2, 1, 0]).genusSum = 0 := by
  rw [d5Cusp12_counts, d5Cusp23_counts]
  simp [CuspCounts.b1, CuspCounts.genusSum]

/-! ## 9. The two elliptic factors and Bring's point -/

/-- `j` of `y² = a x³ + b x² + c x + d` is `jNum / jDen` with
`jNum = 6912 (3ac − b²)³`, `jDen = 4 (3ac − b²)³ + (2b³ − 9abc + 27a²d)²`
(depress the cubic; `j = 1728 · 4A³/(4A³ + 27B²)`). -/
def jNum {R : Type*} [CommRing R] (a b c _d : R) : R := 6912 * (3 * a * c - b ^ 2) ^ 3

def jDen {R : Type*} [CommRing R] (a b c d : R) : R :=
  4 * (3 * a * c - b ^ 2) ^ 3 + (2 * b ^ 3 - 9 * a * b * c + 27 * a ^ 2 * d) ^ 2

section Models
variable {R : Type*} [CommRing R] (p q : R)

/-- The `A₄`-quotient `E: y² = disc_t(t⁴ + p t² + q t − x)`, a cubic in `x`. -/
def eCoeffs : R × R × R × R :=
  (-256, -128 * p ^ 2, -144 * p * q ^ 2 - 16 * p ^ 4, -27 * q ^ 4 - 4 * p ^ 3 * q ^ 2)

/-- The `C₄`-quotient `B: ψ² = (θ + p)²(θ − p) − 4q²`, on the resolvent cubic. -/
def bCoeffs : R × R × R × R := (1, p, -p ^ 2, -p ^ 3 - 4 * q ^ 2)

theorem jE_num_eq :
    jNum (eCoeffs p q).1 (eCoeffs p q).2.1 (eCoeffs p q).2.2.1 (eCoeffs p q).2.2.2 =
      474989023199232 * p ^ 3 * (27 * q ^ 2 - p ^ 3) ^ 3 := by
  simp only [jNum, eCoeffs]; ring

theorem jE_den_eq :
    jDen (eCoeffs p q).1 (eCoeffs p q).2.1 (eCoeffs p q).2.2.1 (eCoeffs p q).2.2.2 =
      115964116992 * q ^ 2 * (27 * q ^ 2 + 8 * p ^ 3) ^ 3 := by
  simp only [jDen, eCoeffs]; ring

/-- `474989023199232 = 4096 · 115964116992`, so `j(E) = 4096 p³(27q² − p³)³/(q²(27q² + 8p³)³)`. -/
theorem jE_ratio_const : (474989023199232 : ℤ) = 4096 * 115964116992 := by norm_num

theorem jB_num_eq :
    jNum (bCoeffs p q).1 (bCoeffs p q).2.1 (bCoeffs p q).2.2.1 (bCoeffs p q).2.2.2 =
      -442368 * p ^ 6 := by
  simp only [jNum, bCoeffs]; ring

theorem jB_den_eq :
    jDen (bCoeffs p q).1 (bCoeffs p q).2.1 (bCoeffs p q).2.2.1 (bCoeffs p q).2.2.2 =
      432 * q ^ 2 * (27 * q ^ 2 + 8 * p ^ 3) := by
  simp only [jDen, bCoeffs]; ring

/-- `442368 = 1024 · 432`, so `j(B) = −1024 p⁶/(q²(27q² + 8p³))`. -/
theorem jB_ratio_const : (442368 : ℤ) = 1024 * 432 := by norm_num

end Models

/-- **Bring's quartic.** On Bring's curve `e₁ = e₂ = e₃ = 0`, so each coordinate is a root of
`z⁵ + e₄ z − e₅`. Dividing out the root `x` leaves `z⁴ + x z³ + x² z² + x³ z + (x⁴ + e₄)`;
with `z = xZ` and `e₄/x⁴ = 1/w − 1` this is `Z⁴ + Z³ + Z² + Z = −1/w`: the `S₃`-quotient of
`B` over the `S₄`-quotient is the polynomial map `Z ↦ Z⁴ + Z³ + Z² + Z`. -/
theorem bring_quartic_factor {R : Type*} [CommRing R] (x z e : R) :
    (z - x) * (z ^ 4 + x * z ^ 3 + x ^ 2 * z ^ 2 + x ^ 3 * z + (x ^ 4 + e)) =
      z ^ 5 + e * z - (x ^ 5 + e * x) := by
  ring

/-- Depressed form: `Z = t − 1/4` gives `t⁴ + (5/8) t² + (5/8) t − 51/256`, so Bring is the
member `(p, q) = (5/8, 5/8)`, i.e. `ν = q²/p³ = 8/5`; rescaling `(p, q) ↦ (4²p, 4³q)` (which
fixes `j`) gives the integer point `(10, 40)`. -/
theorem bring_quartic_depressed (t : ℚ) :
    (t - 1/4) ^ 4 + (t - 1/4) ^ 3 + (t - 1/4) ^ 2 + (t - 1/4) =
      t ^ 4 + 5/8 * t ^ 2 + 5/8 * t - 51/256 := by
  ring

theorem bring_point_scaling : ((4 : ℚ) ^ 2 * (5/8), (4 : ℚ) ^ 3 * (5/8)) = (10, 40) := by
  norm_num

/-- **`j(B_Bring/A₄) = 5·211³/2¹⁵ = j(3τ₀)`** (class 50a, Braden–Disney-Hogg §4.3), as
`32768 · jNum = 46969655 · jDen` at `(p, q) = (10, 40)`. -/
theorem bring_jE :
    32768 * jNum (eCoeffs (10 : ℤ) 40).1 (eCoeffs (10 : ℤ) 40).2.1 (eCoeffs (10 : ℤ) 40).2.2.1
        (eCoeffs (10 : ℤ) 40).2.2.2 =
      46969655 * jDen (eCoeffs (10 : ℤ) 40).1 (eCoeffs (10 : ℤ) 40).2.1
        (eCoeffs (10 : ℤ) 40).2.2.1 (eCoeffs (10 : ℤ) 40).2.2.2 ∧
    (46969655 : ℤ) = 5 * 211 ^ 3 ∧ (32768 : ℤ) = 2 ^ 15 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [jE_num_eq, jE_den_eq]; norm_num

/-- **`j(B_Bring/C₄) = −25/2 = j(5τ₀)`** (Cremona 50a1; Braden–Disney-Hogg §4.3). -/
theorem bring_jB :
    2 * jNum (bCoeffs (10 : ℤ) 40).1 (bCoeffs (10 : ℤ) 40).2.1 (bCoeffs (10 : ℤ) 40).2.2.1
        (bCoeffs (10 : ℤ) 40).2.2.2 =
      -25 * jDen (bCoeffs (10 : ℤ) 40).1 (bCoeffs (10 : ℤ) 40).2.1
        (bCoeffs (10 : ℤ) 40).2.2.1 (bCoeffs (10 : ℤ) 40).2.2.2 := by
  rw [jB_num_eq, jB_den_eq]; norm_num

/-! ## 10. The `C₄`-factor is not isogenous to the Legendre factor -/

/-- `a² = 3 b²` in `ℕ` forces `b = 0` (`v₃` of the left side is even, of the right side odd). -/
theorem sq_ne_three_mul_sq (a b : ℕ) (h : a ^ 2 = 3 * b ^ 2) : b = 0 := by
  by_contra hb
  have ha : a ≠ 0 := by
    rintro rfl
    have : 3 * b ^ 2 ≠ 0 := by positivity
    exact this h.symm
  have h3 : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have e1 : padicValNat 3 (a ^ 2) = 2 * padicValNat 3 a := padicValNat.pow 2 ha
  have e2 : padicValNat 3 (3 * b ^ 2) = 1 + 2 * padicValNat 3 b := by
    rw [padicValNat.mul (by norm_num) (by positivity), padicValNat.self (by norm_num),
      padicValNat.pow 2 hb]
  rw [h] at e1
  omega

/-- **Tate-curve isogeny rule** (hypothesis, not proved; Silverman ATAEC V, Tate curve). If the
families `E` and `B` were related by a cyclic `N`-isogeny, then at every cusp `i` where both are
multiplicative, with `a i = |K ∩ μ_N|`, the valuations of the Tate parameters (= pole orders of
`j`) satisfy `v_B · N = v_E · (a i)²`. -/
structure IsogenyAtCusps (vE vB : Fin 2 → ℕ) where
  N : ℕ
  a : Fin 2 → ℕ
  N_pos : 0 < N
  rule : ∀ i, vB i * N = vE i * a i ^ 2

/-- **No isogeny.** The pole orders read from `jE_num_eq`, `jE_den_eq`, `jB_num_eq`,
`jB_den_eq` are `(v_E, v_B) = (2, 2)` at `q = 0` and `(3, 1)` at `27q² + 8p³ = 0` (the
numerators do not vanish there for `p ≠ 0`). They admit no isogeny rule. -/
theorem no_isogeny_at_cusps : IsEmpty (IsogenyAtCusps ![2, 3] ![2, 1]) := by
  constructor
  intro I
  have h0 := I.rule 0
  have h1 := I.rule 1
  simp at h0 h1
  -- `N = a₀²` and `N = 3 a₁²`
  have hN0 : I.N = I.a 0 ^ 2 := by omega
  have ha : I.a 1 = 0 := sq_ne_three_mul_sq (I.a 0) (I.a 1) (by rw [← hN0]; omega)
  have hp := I.N_pos
  rw [ha] at h1
  omega

end BringS4LegendreFamily
end QOU.MassTheory

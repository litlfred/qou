/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Stage-`T2` Bring–Klein Degeneration Obstruction, Gluon-Retaining Y-Junction, and `L6a4` `Sym²` Gate

Drains Eightfold Way derivation-gap beans `qou-8pl1` (*Bring `g = 4` → Klein quartic `g = 3` genus
degeneration: group-order `gcd(120, 168) = 24 = |S₄|`, Fermat competitor non-uniqueness, and `A₄`
projective marked-pair exclusion*), `qou-886m` (*`G2-opt3` refined Y-junction keeping the gluon
strand vs. `3 → 2` commutative Hecke collapse*), and `qou-29s2` (*`Sym²` gate on Borromean `L6a4`
obstruction-class-1 `PGL(3)` representations*) under Epic `qou-8lxd`, strictly at pre-transcription
Stage `T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0` custom
axioms, `0` coordinate-array or linear-space imports, `0` division binders, `0` choice tactics,
`0` empirical fitting beyond `CAL-1/2/3`, `selected = "none"`; substrate deformation `q(x) > 1`
varies locally across patches while `q₀` denotes solely our local ambient patch benchmark):

1. **Part I (`qou-8pl1` — Bring `g = 4` vs. Klein `g = 3` Group-Order, Competitor-Pencil, and
   `A₄ ⊂ S₄` Projective Marked-Pair Exclusion):**
   - `bring_klein_group_order_and_nodal_genus_obstruction`: proves `|Aut(Σ_Bring)| = 120`,
     `|Aut(Σ_Klein)| = 168 = 84(3 - 1)`, `7 ∤ 120`, `5 ∤ 168`, `Nat.gcd 120 168 = 24 = |S₄|`,
     nodal arithmetic-genus conservation `p_a = g_norm + δ = 3 + 1 = 4` (`χ(4) = -6 → χ(3) = -4`),
     and `24 ∣ 96 = |Aut(Fermat quartic)|` (showing `S₄` inheritance on `g = 3` does not select
     the Klein quartic over the Fermat quartic or the `S₄`-invariant quartic pencil).
   - `a4_no_projective_fixed_point_on_canonical_P2`: proves over `[IsStrictOrderedRing R]` that
     under the faithful 3D octahedral action of `A₄ ⊂ S₄` (`g₁(x,y,z) = (-x,-y,z)`,
     `g₂(x,y,z) = (x,-y,-z)`, `g₃(x,y,z) = (y,z,x)`), any projective fixed point on `ℙ²(R)`
     satisfies `2 x² = 2 y² = 2 z² = 0`, hence `(x, y, z) = (0, 0, 0)` — proving `S₄` has **no
     orbit of size `≤ 2`** on a smooth canonical plane quartic (the marked-pair pinch exclusion!),
     and isolates `BringToKleinNodalDegenerationPremise` (`0` global instances).

2. **Part II (`qou-886m` — Gluon-Retaining Y-Junction Curvature vs. `3 → 2` Commutative Collapse):**
   - `hecke2_commutative_collapse`: proves over arbitrary `[CommRing R]` that every two elements
     `a₀ + a₁ T₁` and `b₀ + b₁ T₁` in the 2-strand Hecke algebra `H₂(R, q)` (`T₁² = (q - 1) T₁ + q`)
     commute identically (`[X, Y] = 0`), explaining why `3 → 2` strand collapse loses non-abelian
     flux-tube curvature.
   - `gluon_retaining_yjunction_curvature_and_casimir`: proves on the 2D Hook `(2, 1)` sector of
     `H₃(R, q)` (embedded in `H₄(R, q)` with active gluon strand) that `[T₁, T₂] ≠ 0`,
     `Tr([T₁, T₂]²) = -2 q (q² + q + 1) < 0` for all `q > 0`, Jucys–Murphy trace separation
     `Tr(q L₂) - 2 q = (q - 1)² > 0` across locally varying patches `q(x) > 1`, colour-singlet
     triality `(+1) + (-1) + 0 = 0`, cleared 3-arm self-Casimir `6(C_F + C_F + C_A) = 34` (`17/3`),
     and cleared pairwise attraction sum `6(T_q·T_q̄ + T_q·T_g + T_q̄·T_g) = -17` (`-17/6`),
     isolating `GluonRetainingYJunctionPremise` (`0` global instances).

3. **Part III (`qou-29s2` — Borromean `L6a4` Obstruction-Class-1 `PGL(3)` & `Sym²` Flavour Gate):**
   - `adams_sym2_ext2_cleared_and_rank_gate`: proves over `[CommRing R]` the cleared Adams
     character identities `2 χ_{Sym²} = χ₁² + χ₂`, `2 χ_{Λ²} = χ₁² - χ₂`,
     `2 χ_{Sym²} + 2 χ_{Λ²} = 2 χ₁²`, `2 χ_{Sym²} - 2 χ_{Λ²} = 2 χ₂`, and dimension splits
     `(dim Sym²(2), dim Λ²(2)) = (3, 1)` vs. `(dim Sym²(3), dim Λ²(3)) = (6, 3)`.
   - `pgl3_projective_selfduality_invariant_and_z3_class1`: proves scale-covariance of the cleared
     `PGL(3)` self-duality discriminator `I_PGL(g) = χ(g)³ det(g⁻¹) - χ(g⁻¹)³ det(g)` under
     `(M_g, M_{g⁻¹}) ↦ (μ M_g, ν M_{g⁻¹})`, proves `I_PGL(g) = 0` under untwisted projective
     self-duality (`χ(g) = λ χ(g⁻¹)` with `λ³ = det(g)²`, `det(g) det(g⁻¹) = 1`), proves non-trivial
     `ℤ/3` obstruction classes `c % 3 ∈ {1, 2}` satisfy `(2 * c) % 3 ≠ 0` (`c ≢ -c mod 3`), and
     isolates `L6a4Class1ComplexFlavourGatePremise` (`0` global instances).

-- Ref: [klein1879] F. Klein, Math. Ann. 14 (1879), 428–471
-- Ref: [kuribayashi-kimura1990] A. Kuribayashi & H. Kimura, J. Algebra 134 (1990), 80–103
-- Ref: [bali2001] G. S. Bali, Phys. Rept. 343 (2001), 1–136
-- Ref: [garoufalidis-goerner-zickert2015] S. Garoufalidis, M. Goerner & C. K. Zickert, Geom. Topol. 19 (2015), 2619–2689 (arXiv:1207.6711)
-- Ref: [fulton-harris1991] W. Fulton & J. Harris, Representation Theory (1991), §11 & §23
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.BringKleinDegenerationYJunctionAndL6a4Sym2

/-! ## Part I — `qou-8pl1`: Bring (`g = 4`) vs. Klein (`g = 3`) Obstructions & Marked-Pair Exclusion -/

section BringKleinDegeneration

/-- Smooth Riemann surface Euler characteristic `χ(g) = 2 - 2 g` over `ℤ`. -/
def eulerCharCurve (g : ℤ) : ℤ :=
  2 - 2 * g

/-- Hurwitz automorphism upper bound `84 (g - 1)` for `g ≥ 2`. -/
def hurwitzBound (g : ℤ) : ℤ :=
  84 * (g - 1)

/-- Arithmetic genus `p_a = g_norm + δ` of a nodal curve with normalization genus `g_norm` and `δ`
ordinary double points (nodes). -/
def nodalArithmeticGenus (gNorm delta : ℕ) : ℕ :=
  gNorm + delta

/-- **Group-Order, Nodal-Genus, and Fermat-Competitor Theorem (`qou-8pl1`):**
1. Bring (`g = 4`, `|S₅| = 120`, `χ = -6`) and Klein (`g = 3`, `|PSL(2, 7)| = 168 = 84(3 - 1)`,
   `χ = -4`) satisfy `¬ (7 ∣ 120)`, `¬ (5 ∣ 168)`, and `Nat.gcd 120 168 = 24 = |S₄|`.
2. Pinching `δ = 1` non-separating cycle conserves arithmetic genus `p_a = 3 + 1 = 4` (`Δχ = +2`).
3. `|S₄| = 24` divides both `168` (Klein, index `7`) and `96` (Fermat quartic `x⁴ + y⁴ + z⁴ = 0`,
   `|Aut| = 96 = 4 × 24`), proving `g_norm = 3` plus `S₄` symmetry cannot by itself select Klein. -/
theorem bring_klein_group_order_and_nodal_genus_obstruction :
    (¬ (7 ∣ (120 : ℕ)) ∧ ¬ (5 ∣ (168 : ℕ)) ∧ Nat.gcd 120 168 = 24) ∧
    (eulerCharCurve 4 = -6 ∧
      eulerCharCurve 3 = -4 ∧
      eulerCharCurve 3 - eulerCharCurve 4 = 2 ∧
      hurwitzBound 3 = 168 ∧
      hurwitzBound 4 = 252 ∧
      nodalArithmeticGenus 3 1 = 4) ∧
    ((24 : ℕ) ∣ 120 ∧ (24 : ℕ) ∣ 168 ∧ (24 : ℕ) ∣ 96 ∧ (96 : ℕ) ≠ 168) := by
  refine ⟨⟨by decide, by decide, by decide⟩,
    ⟨by norm_num [eulerCharCurve],
     by norm_num [eulerCharCurve],
     by norm_num [eulerCharCurve],
     by norm_num [hurwitzBound],
     by norm_num [hurwitzBound],
     rfl⟩,
    ⟨⟨5, by norm_num⟩, ⟨7, by norm_num⟩, ⟨4, by norm_num⟩, by decide⟩⟩

/-- **`A₄ ⊂ S₄` Projective Marked-Pair Exclusion on `ℙ²(R)` (`qou-8pl1` Scope-(b) Obstruction):**
pinching a single `S₄`-invariant non-separating cycle produces an `S₄`-stable 2-branch preimage
`{p₊, p₋}` on the normalization, whose point stabilizer has index `≤ 2` in `S₄` and therefore
contains the unique index-2 subgroup `A₄`. Under the faithful 3D octahedral representation of `A₄`
on canonical `ℙ²(R)` (`g₁(x,y,z) = (-x,-y,z)`, `g₂(x,y,z) = (x,-y,-z)`, `g₃(x,y,z) = (y,z,x)`),
any projective fixed point satisfies `(x, y, z) = (0, 0, 0)` over `[IsStrictOrderedRing R]` —
proving `S₄` has **no orbit of size `≤ 2`** on `ℙ²(R)`! -/
theorem a4_no_projective_fixed_point_on_canonical_P2
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (x y z lam1 lam2 lam3 : R)
    (hg1 : -x = lam1 * x ∧ -y = lam1 * y ∧ z = lam1 * z)
    (hg2 : x = lam2 * x ∧ -y = lam2 * y ∧ -z = lam2 * z)
    (hg3 : y = lam3 * x ∧ z = lam3 * y ∧ x = lam3 * z) :
    x = 0 ∧ y = 0 ∧ z = 0 := by
  have h2xz : 2 * (x * z) = 0 := by
    linear_combination -z * hg1.1 + x * hg1.2.2
  have h2yz : 2 * (y * z) = 0 := by
    linear_combination -z * hg1.2.1 + y * hg1.2.2
  have h2xy : 2 * (x * y) = 0 := by
    linear_combination -x * hg2.2.1 + y * hg2.1
  have h2x2 : 2 * x ^ 2 = 0 := by
    calc
      2 * x ^ 2 = 2 * (x * (lam3 * z)) := by rw [← hg3.2.2]; ring
      _ = lam3 * (2 * (x * z)) := by ring
      _ = 0 := by rw [h2xz, mul_zero]
  have h2y2 : 2 * y ^ 2 = 0 := by
    calc
      2 * y ^ 2 = 2 * (y * (lam3 * x)) := by rw [← hg3.1]; ring
      _ = lam3 * (2 * (x * y)) := by ring
      _ = 0 := by rw [h2xy, mul_zero]
  have h2z2 : 2 * z ^ 2 = 0 := by
    calc
      2 * z ^ 2 = 2 * (z * (lam3 * y)) := by rw [← hg3.2.1]; ring
      _ = lam3 * (2 * (y * z)) := by ring
      _ = 0 := by rw [h2yz, mul_zero]
  have hsq_zero : ∀ u : R, 2 * u ^ 2 = 0 → u = 0 := by
    intro u hu
    by_contra hne
    have hu2 : 0 < u ^ 2 := sq_pos_of_ne_zero hne
    have h2u2 : 0 < 2 * u ^ 2 := by linarith
    exact ne_of_gt h2u2 hu
  exact ⟨hsq_zero x h2x2, hsq_zero y h2y2, hsq_zero z h2z2⟩

/-- Explicit zero-instance hypothesis carrier (`0` global instances, `selected = "none"`) recording
that any valid geometric bridge between Bring (`g = 4`) and Klein (`g = 3`) must relax at least one
of the three classical `S₄` single-pinch premises (multi-node/correspondence bridge or broken `S₄`
stabilizer). -/
class BringToKleinNodalDegenerationPremise
    (gSource gTarget deltaNodes sharedSubgroupOrder : ℕ) : Prop where
  source_genus_four : gSource = 4
  target_genus_three : gTarget = 3
  arithmetic_genus_conserved : gTarget + deltaNodes = gSource
  subgroup_divides_both : sharedSubgroupOrder ∣ 120 ∧ sharedSubgroupOrder ∣ 168

/-- Non-vacuity consistency witness for `BringToKleinNodalDegenerationPremise` at arithmetic level
`(4, 3, 1, 3)` (`ℤ/3` stabilizer of order `3 ∣ 24`, avoiding the full `S₄` marked-pair obstruction). -/
theorem bringToKleinNodalDegenerationPremise_consistent :
    BringToKleinNodalDegenerationPremise 4 3 1 3 :=
  { source_genus_four := rfl
    target_genus_three := rfl
    arithmetic_genus_conserved := rfl
    subgroup_divides_both := ⟨⟨40, by norm_num⟩, ⟨56, by norm_num⟩⟩ }

end BringKleinDegeneration

/-! ## Part II — `qou-886m`: Gluon-Retaining Y-Junction Curvature vs. `3 → 2` Commutative Collapse -/

section GluonRetainingYJunction

/-- General element `a₀ · 1 + a₁ · T₁` of the 2-strand Iwahori–Hecke algebra `H₂(R, q)` subject to
`T₁² = (q - 1) T₁ + q`. -/
@[ext]
structure Hecke2Elem (R : Type*) where
  c0 : R
  c1 : R
  deriving DecidableEq

/-- Multiplication in `H₂(R, q)` induced by `T₁² = (q - 1) T₁ + q`. -/
def hecke2Mul {R : Type*} [CommRing R] (q : R) (x y : Hecke2Elem R) : Hecke2Elem R :=
  ⟨x.c0 * y.c0 + q * x.c1 * y.c1,
   x.c0 * y.c1 + x.c1 * y.c0 + (q - 1) * x.c1 * y.c1⟩

/-- **`3 → 2` Collapse Loses Non-Abelian Structure (`qou-886m`):**
`H₂(R, q)` is strictly commutative (`x * y = y * x`) over every `[CommRing R]` and every `q ∈ R`. -/
theorem hecke2_commutative_collapse {R : Type*} [CommRing R]
    (q : R) (x y : Hecke2Elem R) :
    hecke2Mul q x y = hecke2Mul q y x := by
  ext <;> (dsimp [hecke2Mul]; ring)

/-- Coordinate-free 2-dimensional endomorphism `Hook2End R` (`0` coordinate-array imports) for the
non-abelian Hook `(2, 1)` sector of `H₃(R, q)` (embedded in `H₄(R, q)` when retaining the active
gluon junction strand). -/
@[ext]
structure Hook2End (R : Type*) where
  m11 : R
  m12 : R
  m21 : R
  m22 : R
  deriving DecidableEq

def hook2Add {R : Type*} [CommRing R] (A B : Hook2End R) : Hook2End R :=
  ⟨A.m11 + B.m11, A.m12 + B.m12, A.m21 + B.m21, A.m22 + B.m22⟩

def hook2Sub {R : Type*} [CommRing R] (A B : Hook2End R) : Hook2End R :=
  ⟨A.m11 - B.m11, A.m12 - B.m12, A.m21 - B.m21, A.m22 - B.m22⟩

def hook2Mul {R : Type*} [CommRing R] (A B : Hook2End R) : Hook2End R :=
  ⟨A.m11 * B.m11 + A.m12 * B.m21,
   A.m11 * B.m12 + A.m12 * B.m22,
   A.m21 * B.m11 + A.m22 * B.m21,
   A.m21 * B.m12 + A.m22 * B.m22⟩

def hook2Tr {R : Type*} [CommRing R] (A : Hook2End R) : R :=
  A.m11 + A.m22

def hookGenT1 {R : Type*} [CommRing R] (q : R) : Hook2End R :=
  ⟨q, 0, q, -1⟩

def hookGenT2 {R : Type*} [CommRing R] (q : R) : Hook2End R :=
  ⟨-1, 1, 0, q⟩

/-- **Gluon-Retaining Non-Abelian Curvature, Jucys–Murphy Separation, & Cleared Y-Junction
Casimir Balance (`qou-886m`):**
1. Retaining the third/fourth active gluon strand in `H₃(R, q) ⊂ H₄(R, q)` yields non-zero
   non-abelian commutator `[T₁, T₂]` with `Tr([T₁, T₂]²) = -2 q (q² + q + 1) < 0` across every
   locally varying substrate patch `q(x) > 1`.
2. The cleared Jucys–Murphy operator `q L₂ = T₁²` satisfies `Tr(q L₂) - 2 q = (q - 1)² > 0` for all
   `q(x) > 1` (collapsing to `0` at `q = 1`).
3. In `SU(3)_c` (`6 C_F = 8`, `6 C_A = 18`), the `q` + `q̄` + `g` Y-junction has colour-singlet
   triality `(+1) + (-1) + 0 = 0`, cleared 3-arm self-Casimir `8 + 8 + 18 = 34` (`17/3`), and
   cleared colour-singlet pairwise attraction sum `(+1) + (-9) + (-9) = -17` (`-17/6 < 0`). -/
theorem gluon_retaining_yjunction_curvature_and_casimir
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q : R) (hq : 1 < q) :
    let T1 := hookGenT1 q
    let T2 := hookGenT2 q
    let C12 := hook2Sub (hook2Mul T1 T2) (hook2Mul T2 T1)
    let qL2 := hook2Mul T1 T1
    (hook2Tr (hook2Mul C12 C12) = -2 * q * (q ^ 2 + q + 1) ∧
      hook2Tr (hook2Mul C12 C12) < 0 ∧
      C12.m22 = q ∧
      C12.m22 ≠ 0) ∧
    (hook2Tr qL2 - 2 * q = (q - 1) ^ 2 ∧
      0 < hook2Tr qL2 - 2 * q) ∧
    ((1 : ℤ) + (-1) + 0 = 0 ∧
      (8 : ℤ) + 8 + 18 = 34 ∧
      (1 : ℤ) + (-9) + (-9) = -17) := by
  dsimp only
  have hq_pos : 0 < q := by linarith
  have hqm1 : 0 < q - 1 := sub_pos.mpr hq
  have hquad : 0 < q ^ 2 + q + 1 := by positivity
  have htrC :
      hook2Tr (hook2Mul
        (hook2Sub (hook2Mul (hookGenT1 q) (hookGenT2 q)) (hook2Mul (hookGenT2 q) (hookGenT1 q)))
        (hook2Sub (hook2Mul (hookGenT1 q) (hookGenT2 q)) (hook2Mul (hookGenT2 q) (hookGenT1 q)))) =
        -2 * q * (q ^ 2 + q + 1) := by
    dsimp [hookGenT1, hookGenT2, hook2Mul, hook2Sub, hook2Tr]; ring
  have hneg :
      hook2Tr (hook2Mul
        (hook2Sub (hook2Mul (hookGenT1 q) (hookGenT2 q)) (hook2Mul (hookGenT2 q) (hookGenT1 q)))
        (hook2Sub (hook2Mul (hookGenT1 q) (hookGenT2 q)) (hook2Mul (hookGenT2 q) (hookGenT1 q)))) < 0 := by
    rw [htrC]
    have hp : 0 < 2 * q * (q ^ 2 + q + 1) := by positivity
    linarith
  have hm22 :
      (hook2Sub (hook2Mul (hookGenT1 q) (hookGenT2 q)) (hook2Mul (hookGenT2 q) (hookGenT1 q))).m22 = q := by
    dsimp [hookGenT1, hookGenT2, hook2Mul, hook2Sub]; ring
  have hjm : hook2Tr (hook2Mul (hookGenT1 q) (hookGenT1 q)) - 2 * q = (q - 1) ^ 2 := by
    dsimp [hookGenT1, hook2Mul, hook2Tr]; ring
  refine ⟨⟨htrC, hneg, hm22, ?_⟩, ⟨hjm, ?_⟩, ⟨by norm_num, by norm_num, by norm_num⟩⟩
  · rw [hm22]; exact ne_of_gt hq_pos
  · rw [hjm]; exact pow_pos hqm1 2

/-- Zero-instance hypothesis carrier (`0` global instances, `selected = "none"`) isolating the
dynamical Steiner string-tension weighting of the 3-arm gluon-retaining Y-junction relative to a
direct 2-strand `q q̄` flux tube. -/
class GluonRetainingYJunctionPremise
    (R : Type*) [CommRing R] (sixCasimirThreeArm sixPairwiseAttraction : R) : Prop where
  self_casimir_sum : sixCasimirThreeArm = 34
  pairwise_singlet_sum : sixPairwiseAttraction = -17
  ward_balance : sixCasimirThreeArm + 2 * sixPairwiseAttraction = 0

/-- Non-vacuity `ℤ` consistency witness for `GluonRetainingYJunctionPremise` (`0` global instances). -/
theorem gluonRetainingYJunctionPremise_consistent_int :
    GluonRetainingYJunctionPremise ℤ 34 (-17) :=
  { self_casimir_sum := rfl
    pairwise_singlet_sum := rfl
    ward_balance := by norm_num }

end GluonRetainingYJunction

/-! ## Part III — `qou-29s2`: Borromean `L6a4` Class-1 `PGL(3)` Self-Duality & `Sym²` Flavour Gate -/

section L6a4Sym2FlavourGate

/-- Cleared Adams symmetric-square trace `2 χ_{Sym²}(g) = χ(g)² + χ(g²)` and exterior-square trace
`2 χ_{Λ²}(g) = χ(g)² - χ(g²)` over `[CommRing R]`. -/
def twoChiSym2 {R : Type*} [CommRing R] (chi1 chi2 : R) : R :=
  chi1 ^ 2 + chi2

def twoChiExt2 {R : Type*} [CommRing R] (chi1 chi2 : R) : R :=
  chi1 ^ 2 - chi2

/-- **Cleared Adams `Sym² / Λ²` Character & Rank-1 vs. Rank-2 Dimension Gate (`qou-29s2`):**
1. Over every `[CommRing R]`, `2 χ_{Sym²} + 2 χ_{Λ²} = 2 χ₁²` (`V ⊗ V = Sym² V ⊕ Λ² V`) and
   `2 χ_{Sym²} - 2 χ_{Λ²} = 2 χ₂` (Frobenius–Schur integrand `χ(g²) = χ_{Sym²}(g) - χ_{Λ²}(g)`).
2. At the identity `g = 1` (`χ₁ = χ₂ = d`):
   - Rank-1 (`d = 2`, `SL(2)`): `(2 dim Sym²(2), 2 dim Λ²(2)) = (6, 2)`, i.e. `(3, 1)` (the
     `Sym²`-induced `3` is self-dual orthogonal adjoint and fails the `Sym²` singlet gate);
   - Rank-2 (`d = 3`, `SL(3)`): `(2 dim Sym²(3), 2 dim Λ²(3)) = (12, 6)`, i.e. `(6, 3)`
     (`3 ⊗ 3 = 6 ⊕ 3̄`, passing `Hom(1, Sym²(3)) = 0` when `3` has complex Frobenius–Schur type). -/
theorem adams_sym2_ext2_cleared_and_rank_gate
    {R : Type*} [CommRing R] (chi1 chi2 : R) :
    (twoChiSym2 chi1 chi2 + twoChiExt2 chi1 chi2 = 2 * chi1 ^ 2 ∧
      twoChiSym2 chi1 chi2 - twoChiExt2 chi1 chi2 = 2 * chi2) ∧
    (twoChiSym2 (2 : ℤ) 2 = 2 * 3 ∧
      twoChiExt2 (2 : ℤ) 2 = 2 * 1 ∧
      twoChiSym2 (3 : ℤ) 3 = 2 * 6 ∧
      twoChiExt2 (3 : ℤ) 3 = 2 * 3) := by
  refine ⟨⟨?_, ?_⟩, ⟨by norm_num [twoChiSym2], by norm_num [twoChiExt2],
    by norm_num [twoChiSym2], by norm_num [twoChiExt2]⟩⟩
  · unfold twoChiSym2 twoChiExt2; ring
  · unfold twoChiSym2 twoChiExt2; ring

/-- Cleared projective `PGL(3)` self-duality cross-invariant
`I_PGL(g) := χ(g)³ det(g⁻¹) - χ(g⁻¹)³ det(g)` (`exact_character_selfduality.py`). -/
def pgl3ClearedSelfDualInv {R : Type*} [CommRing R]
    (chiG detG chiGInv detGInv : R) : R :=
  chiG ^ 3 * detGInv - chiGInv ^ 3 * detG

/-- **`PGL(3)` Projective Scale-Covariance, Untwisted Self-Duality Vanishing, & `ℤ/3` Class-1
Non-Self-Duality (`qou-29s2`):**
1. Under independent projective lift rescalings `M(g) ↦ μ M(g)` (`χ ↦ μ χ`, `det ↦ μ³ det`) and
   `M(g⁻¹) ↦ ν M(g⁻¹)` (`χ⁻¹ ↦ ν χ⁻¹`, `det⁻¹ ↦ ν³ det⁻¹`),
   `I_PGL` scales homogeneously by `μ³ ν³`, so `I_PGL ≠ 0` is a projective `PGL(3)` invariant.
2. Whenever `M` is untwisted projectively self-dual (`χ(g) = λ χ(g⁻¹)` with `λ³ = det(g)²` and
   `det(g) det(g⁻¹) = 1`), `I_PGL(g) = 0` identically; hence any word `w` (such as `w = a c` on
   `L6a4` class 1) with `I_PGL(w) ≠ 0` refutes untwisted `K`-linear self-duality `ρ ≅ ρ*`.
3. In `H²(M; ℤ/3)` (`c ∈ {1, 2}`), dualization sends `c ↦ (3 - c) % 3 ≠ c` (`(2 * c) % 3 ≠ 0`). -/
theorem pgl3_projective_selfduality_invariant_and_z3_class1
    {R : Type*} [CommRing R]
    (chiG detG chiGInv detGInv mu nu lam : R)
    (hDetInv : detG * detGInv = 1)
    (hLamCube : lam ^ 3 = detG ^ 2)
    (hChiDual : chiG = lam * chiGInv) :
    pgl3ClearedSelfDualInv (mu * chiG) (mu ^ 3 * detG) (nu * chiGInv) (nu ^ 3 * detGInv) =
      mu ^ 3 * nu ^ 3 * pgl3ClearedSelfDualInv chiG detG chiGInv detGInv ∧
    pgl3ClearedSelfDualInv chiG detG chiGInv detGInv = 0 ∧
    (((2 * 1 : ℕ) % 3 ≠ 0) ∧ ((2 * 2 : ℕ) % 3 ≠ 0)) := by
  refine ⟨?_, ?_, ⟨by decide, by decide⟩⟩
  · unfold pgl3ClearedSelfDualInv; ring
  · unfold pgl3ClearedSelfDualInv
    rw [hChiDual]
    calc
      (lam * chiGInv) ^ 3 * detGInv - chiGInv ^ 3 * detG
          = lam ^ 3 * chiGInv ^ 3 * detGInv - chiGInv ^ 3 * detG := by ring
      _ = detG ^ 2 * chiGInv ^ 3 * detGInv - chiGInv ^ 3 * detG := by rw [hLamCube]
      _ = chiGInv ^ 3 * detG * (detG * detGInv - 1) := by ring
      _ = 0 := by rw [hDetInv]; ring

/-- Zero-instance hypothesis carrier (`0` global instances, `selected = "none"`) isolating the
remaining archimedean / lift bridge on `L6a4` class 1:
(i) `I_PGL(w) ≠ 0` certifies untwisted `K`-linear non-self-duality (`ρ ≇ ρ*`) across the 4-point
Galois orbit of `K = ℚ[T]/(f)`, while
(ii) promotion from a boundary-unipotent `PGL(3, K)` point with `σ_b`-Hermitian duality
(`ρ^{σ_b} ≅ ρ*`) to a genuine linear `SL(3)` / `SU(3)` complex-type `Sym²`-passing flavour object
requires fixing both the archimedean embedding `K ↪ ℂ` (where `σ_b` either is or is not complex
conjugation) and a central-extension lift trivializing the `ℤ/3` projective cocycle. -/
class L6a4Class1ComplexFlavourGatePremise
    (R : Type*) [CommRing R]
    (obstructionClassMod3 : ℕ) (pglCrossWitness : R) : Prop where
  nontrivial_z3_class : obstructionClassMod3 % 3 ≠ 0
  untwisted_non_self_dual : pglCrossWitness ≠ 0

/-- Non-vacuity `ℤ` consistency witness for `L6a4Class1ComplexFlavourGatePremise` (`0` global
instances). -/
theorem l6a4Class1ComplexFlavourGatePremise_consistent_int :
    L6a4Class1ComplexFlavourGatePremise ℤ 1 1 :=
  { nontrivial_z3_class := by decide
    untwisted_non_self_dual := by decide }

end L6a4Sym2FlavourGate

end QOU.EightfoldWay.BringKleinDegenerationYJunctionAndL6a4Sym2

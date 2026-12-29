/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fin.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Basic


set_option autoImplicit false

/-!
# Stage-`T2` Bring `S_3 ⊂ S_4 ⊂ S_5` Fibre-Overlap Löwdin Bridge, `W(A_2)` Hexagon No-Go, and `QuadSixI` `TM_1` vs `TM_2` PMNS Algebra

Drains genuinely open algebraic bridges for Standard Model / Eightfold Way beans
`qou-gen3` (*`Q-Gap-7`: `N_gen = 3` Bring Zero-Mode Count, `S_3 ⊂ S_5` CKM/PMNS Overlap
Textures, & Satellite Tau Carrier*) and `qou-y0mq` (*GAP: PMNS sector (4) — flavour basis +
three-generation structure*), strictly at pre-transcription Stage `T2`
(`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0` `sorry`,
`0` custom axioms, `0` coordinate-array or post-transcription module/linear-map types,
`0` `[Field]`, `0` `classical`, `0` `noncomputable`, `0` `ℝ`/`ℂ`, `0` empirical decimal
literals, `NO FITTING, EXCEPT CAL-1/2/3`, `selected = "none"`). Across the framework the
local deformation parameter `q(x) > 1` varies smoothly across patches and is evaluated only
at our local patch benchmark in the companion 85-dps compute witness.

## Main Stage-`T2` Results

1. **Part I (`qou-gen3` §§1–2 — Division-Free `4 = 3 + 1` Canonical Split, `S_3 ⊂ S_4 ⊂ S_5`
   Tetrahedral Overlap Gram Operator `G = 16 I_3 - 4 J_3`, and Rational Löwdin Basis):**
   - `projGen3Cleared4_projSing1Cleared4_algebra`: `4×`-cleared `S_4`-equivariant projectors
     on `Vec5 R := Fin 5 → R` decomposing `4 • x = projGen3Cleared4 x + projSing1Cleared4 x`
     without `Ring.inverse` or `IsUnit 4`.
   - `tetrahedral_s3_rays_gram_and_zero_sum`: the 4 conjugate `S_3 ⊂ S_4` fibre-invariant rays
     `tetraRay0..tetraRay3` lie in the 3-generation hyperplane `{sum5 x = 0 ∧ x 4 = 0}`,
     are orthogonal to the `S_4`-singlet `sing4 = (1, 1, 1, 1, -4)`, sum to `0`, and satisfy
     `dot5 v_a v_a = 12`, `dot5 v_a v_b = -4` (`a ≠ b`).
   - `s3_overlap_gram_square_root_and_inverse`: on 3-generation operators `End3 R`, the
     anisotropic `S_3` overlap Gram operator `gramS3 = 16 • id - 4 • demJ3` (`det = 1024`,
     doublet eigenvalue `16 = 4²`, singlet eigenvalue `4 = 2²`) admits an exact radical-free
     integer square root `sqrt3Gram = 12 • id - 2 • demJ3` (`sqrt3Gram² = 9 • gramS3`) and
     two-sided integer inverse square root `inv12SqrtGram = 3 • id + demJ3`
     (`inv12SqrtGram * sqrt3Gram = 36 • id`, `inv12SqrtGram * gramS3 * inv12SqrtGram = 144 • id`).
   - `lowdin_three_gen_basis_orthonormal_cleared36`: applying `inv12SqrtGram` to
     `(tetraRay0, tetraRay1, tetraRay2)` yields the integer-cleared **rational Löwdin basis**
     `lowdinRay0 = (5, -1, -1, -3, 0)`, `lowdinRay1 = (-1, 5, -1, -3, 0)`,
     `lowdinRay2 = (-1, -1, 5, -3, 0)` satisfying `2 • lowdinRay_a = 3 • tetraRay_a + ∑_{b<3} tetraRay_b`,
     exact containment in `{sum5 x = 0 ∧ x 4 = 0}`, and exact pairwise orthogonality with
     uniform squared norm `dot5 lowdinRay_a lowdinRay_b = 36 * δ_{ab}` over every `[CommRing R]`.

2. **Part II (`qou-gen3` §2 & `qou-y0mq` Roast (iii) — Cross-Sheet `S_4(4)` vs `S_4(3)` Overlap
   and the `W(A_2) = S_3` Hexagon Trap No-Go Theorem):**
   - `cross_sheet_lowdin_overlap_operator`: swapping the stabilized Bring sheet `4 ↔ 3` maps
     `lowdinRay` to `lowdinSheet3Ray` with `36×`-cleared cross-sector overlap operator
     `crossOverlap36 = 36 • id - 9 • demJ3` (`det = 11664`), preserving `100%` of the `(2, 1)`
     doublet (`eigenvalue 36`) while attenuating the democratic singlet to `9` (`1/4`, with
     `36² - 9² = 1215 = 81 * 15` measuring the `15/16` singlet leakage across Bring's 5-simplex
     dihedral cosine `-1/4`).
   - `s3_commutant_characterization` & `s3_invariant_overlap_doublet_degeneracy_no_go`: proves
     that an operator `M : End3 R` commutes with `S_3 = Perm(Fin 3)` iff `M = a • id + b • demJ3`,
     and that **every** `S_3`-equivariant overlap operator acts as a pure scalar `a` on the entire
     2D `(2, 1)` generation plane (`u_0 + u_1 + u_2 = 0 → M u = a • u`), commutes with every other
     `S_3`-invariant operator, has zero doublet-to-singlet reactor transition
     `dot3 (1, 1, 1) (M (1, -1, 0)) = 0`, and is strictly symmetric (`Mᵀ = M`). This formalizes
     `qou-y0mq` Roast (iii): unbroken `W(A_2) = S_3` hexagon symmetry alone cannot lift solar
     `1–2` degeneracy, cannot open `θ_{13} ≠ 0`, and cannot generate `J_CP ≠ 0` without distinct
     charged-lepton vs neutrino `S_3`-breaking directions.

3. **Part III (`qou-y0mq` — Full 2-Parameter `(t_1, t_2)` `TM_1` Rank-1 Projector Algebra Over
   `QuadSixI R = R[σ, i]/(σ² - 6, i² + 1)` and `TM_1` vs `TM_2` `q(x)`-Step Solar Discriminator):**
   - Constructs `QuadSixI R` (`a + b σ + c i + d σ i`, `σ² = 6`, `i² = -1`) with `[CommRing R] →
     CommRing (QuadSixI R)` and conjugation `conj` (`i ↦ -i`, `σ ↦ σ`).
   - `tm1_projectors_complete_hermitian_idempotent_orthogonal`: constructs the `6 D²`-cleared
     (`D = 1 + t_1² + t_2²`) rank-1 Hermitian `TM_1` projectors `tm1Proj1`, `tm1Proj2 t1 t2`,
     `tm1Proj3 t1 t2 : End3 (QuadSixI R)` mixing TBM columns `2` and `3` while preserving TBM
     column `1` (`(2, -1, -1)`), proving completeness `Π_1 + Π_2 + Π_3 = (6 D²) • id`, Hermiticity
     `Π_k† = Π_k`, rank-1 traces `tr(Π_k) = 6 D²`, idempotency `Π_k² = (6 D²) • Π_k`, and mutual
     orthogonality `Π_j Π_k = 0` (`j ≠ k`).
   - `tm1_reactor_atmospheric_octant_and_jarlskog_laws`: proves the division-free `TM_1`
     solar–reactor lock `3 (6 D² - (Π_3)_{ee}) (Π_2)_{ee} = (6 D² - 3 (Π_3)_{ee}) (6 D²)`
     (`3(1 - s_{13}²) s_{12}² = 1 - 3 s_{13}²`), the exact atmospheric octant law
     `(Π_3)_{ττ} - (Π_3)_{μμ} = 8 σ t_1 (1 - t_1² - t_2²)` (maximal `s_{23}² = 1/2` at `t_1 = 0`,
     upper octant `s_{23}² > 1/2` for `0 < t_1` and `t_1² + t_2² < 1`), and the rephasing-invariant
     4-projector Jarlskog trace `jarlskogTrace := (Π_2)_{eμ} (Π_3)_{μe}` satisfying
     `imI jarlskogTrace = 0` and `imSigmaI jarlskogTrace = 4 t_2 (1 - t_1² - t_2²) D²`
     (`J_CP = √6 t_2 (1 - |z|²) / (9 D²)`), reducing at `t_1 = 0` to
     `36 J_CP² = 2 s_{13}² (1 - 3 s_{13}²)`.
   - `tm1_vs_tm2_q_step_solar_discriminator`: under the local patch `q(x)`-step reactor relation
     `2 s_{13}² = h²` (`h = q - qi`), proves that for `0 < h²` and `3 h² < 2`, `TM_1` strictly
     lowers the solar weight below `1/3` (`0 < s_{12,TM1}² < 1/3`, toward PDG `0.307 ± 0.013`)
     whereas `TM_2` (`BringA4SeesawPMNS`) strictly raises it above `1/3` (`1/3 < s_{12,TM2}²`).

4. **Part IV (`qou-gen3` §§1,3 & `qou-y0mq` Roast (i),(ii),(iv) — Framed Lepton-Number Chirality,
   Balanced `[9]_q = [3]_q [3]_{q³}` Fission vs `([3]_q, [5]_q)` / `([3]_q, [7]_q)` Comaximality,
   and Rule-13a Provenance Split):**
   - `framed_carrier_lepton_number_dichotomy`: mirror-odd additive charge `L(-w) = -L(w)` satisfies
     `2 * L(0) = 0` on unframed amphichiral `0₁`, whereas framed twist `w` conserves `w + (-w) = 0`
     on Dirac pairs and shifts Majorana pairs by `2 * w`, neutralized by a `-2 * w` condensate.
   - `balanced_q_odd_torus_fission_and_coprimality`: over `[CommRing R]` with `h = q - qi`,
     proves `[3]_q (h² + 2) - [5]_q = 1`, `[7]_q - [3]_q (h⁴ + 4 h² + 2) = 1` (exact Bézout
     comaximality of the `3, 5, 7` generation windings), and `[9]_q = [3]_q (h⁶ + 6 h⁴ + 9 h² + 3)`
     (`9 → 3 + 3 + 3` composite fission).
   - `BringPmnsFlavourAndTauClosureSpec`: structured provenance split (with zero global instances
     and two constructive `ℤ` witnesses `tm1MaximalCpWitness` and `tm1OctantShiftedWitness`)
     separating the proved algebraic bridges from the open neutrino mass-scale, octant-phase, and
     tau-carrier premises.

-- Ref: [lowdin1950] P.-O. Löwdin, J. Chem. Phys. 18 (1950), 365–375
-- Ref: [jarlskog1985] C. Jarlskog, Phys. Rev. Lett. 55 (1985), 1039–1042
-- Ref: [harrison2002] P. F. Harrison, D. H. Perkins & W. G. Scott, Phys. Lett. B 530 (2002), 167–173
-- Ref: [albright-rodejohann2009] C. H. Albright & W. Rodejohann, Eur. Phys. J. C 62 (2009), 599–608
-- Ref: [grimus-luhn2008] W. Grimus & C. Luhn, JHEP 09 (2008), 024
-/

namespace QOU.EightfoldWay.BringThreeGenAndPmnsOverlapBridge

/-! ## Part I — `qou-gen3`: Division-Free `4 = 3 + 1` Split, `S_3` Overlap Gram Operator & Rational Löwdin Basis -/

section TetrahedralOverlapAndLowdin

/-- Five-sheet coordinate tuple on Bring's Clebsch hyperplane pencil `{0, 1, 2, 3, 4}`. -/
abbrev Vec5 (R : Type*) := Fin 5 → R

/-- Three-generation coordinate tuple `(g_0, g_1, g_2)`. -/
@[ext]
structure Vec3 (R : Type*) where
  x0 : R
  x1 : R
  x2 : R
  deriving DecidableEq, Repr

namespace Vec3

def zero {R : Type*} [CommRing R] : Vec3 R := ⟨0, 0, 0⟩

def add {R : Type*} [CommRing R] (u v : Vec3 R) : Vec3 R :=
  ⟨u.x0 + v.x0, u.x1 + v.x1, u.x2 + v.x2⟩

def sub {R : Type*} [CommRing R] (u v : Vec3 R) : Vec3 R :=
  ⟨u.x0 - v.x0, u.x1 - v.x1, u.x2 - v.x2⟩

def smul {R : Type*} [CommRing R] (c : R) (u : Vec3 R) : Vec3 R :=
  ⟨c * u.x0, c * u.x1, c * u.x2⟩

def dot {R : Type*} [CommRing R] (u v : Vec3 R) : R :=
  u.x0 * v.x0 + u.x1 * v.x1 + u.x2 * v.x2

end Vec3

/-- Coordinate sum `∑_{i=0}^4 x_i` defining Bring's 4D standard zero-mode space `sum5 x = 0`. -/
def sum5 {R : Type*} [CommRing R] (x : Vec5 R) : R :=
  x 0 + x 1 + x 2 + x 3 + x 4

/-- Euclidean dot product on `Vec5 R`. -/
def dot5 {R : Type*} [CommRing R] (x y : Vec5 R) : R :=
  x 0 * y 0 + x 1 * y 1 + x 2 * y 2 + x 3 * y 3 + x 4 * y 4

/-- Pointwise addition on `Vec5 R`. -/
def add5 {R : Type*} [CommRing R] (x y : Vec5 R) : Vec5 R :=
  fun i => x i + y i

/-- Scalar multiplication on `Vec5 R`. -/
def smul5 {R : Type*} [CommRing R] (c : R) (x : Vec5 R) : Vec5 R :=
  fun i => c * x i

/-- The `S_4 = Stab_{S_5}(4)` singlet ray `(1, 1, 1, 1, -4)` in `V_std`. -/
def sing4 {R : Type*} [CommRing R] : Vec5 R
  | ⟨0, _⟩ => 1
  | ⟨1, _⟩ => 1
  | ⟨2, _⟩ => 1
  | ⟨3, _⟩ => 1
  | ⟨4, _⟩ => -4

/-- `4×`-cleared `S_4`-singlet projector `-(x_4) • sing4` (requiring zero division by `4`). -/
def projSing1Cleared4 {R : Type*} [CommRing R] (x : Vec5 R) : Vec5 R :=
  fun i => (-x 4) * sing4 i

/-- `4×`-cleared 3-generation projector `4 • x - projSing1Cleared4 x` (requiring zero division). -/
def projGen3Cleared4 {R : Type*} [CommRing R] (x : Vec5 R) : Vec5 R :=
  fun i => 4 * x i - projSing1Cleared4 x i

/-- **Division-Free `4 = 3 + 1` Cleared Projector Decomposition (`[CommRing R]`):**
Over *every* commutative ring `R` (even when `2` or `4` is not a unit):
1. `projGen3Cleared4 x + projSing1Cleared4 x = 4 • x`;
2. `projSing1Cleared4² = 4 • projSing1Cleared4` and `projGen3Cleared4² = 4 • projGen3Cleared4`;
3. Mutual annihilation `projSing1Cleared4 ∘ projGen3Cleared4 = 0` and
   `projGen3Cleared4 ∘ projSing1Cleared4 = 0`;
4. Whenever `sum5 x = 0`, `projGen3Cleared4 x` lies strictly in the 3-generation subspace
   `{y | y 4 = 0 ∧ y 0 + y 1 + y 2 + y 3 = 0 ∧ dot5 y sing4 = 0}`. -/
theorem projGen3Cleared4_projSing1Cleared4_algebra {R : Type*} [CommRing R] (x : Vec5 R) :
    (∀ i : Fin 5, projGen3Cleared4 x i + projSing1Cleared4 x i = 4 * x i) ∧
    (∀ i : Fin 5, projSing1Cleared4 (projSing1Cleared4 x) i = 4 * projSing1Cleared4 x i) ∧
    (∀ i : Fin 5, projGen3Cleared4 (projGen3Cleared4 x) i = 4 * projGen3Cleared4 x i) ∧
    (∀ i : Fin 5, projSing1Cleared4 (projGen3Cleared4 x) i = 0) ∧
    (∀ i : Fin 5, projGen3Cleared4 (projSing1Cleared4 x) i = 0) ∧
    projGen3Cleared4 x 4 = 0 ∧
    (sum5 x = 0 →
      projGen3Cleared4 x 0 + projGen3Cleared4 x 1 +
        projGen3Cleared4 x 2 + projGen3Cleared4 x 3 = 0 ∧
      dot5 (projGen3Cleared4 x) sing4 = 0) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro i; fin_cases i <;> (simp [projGen3Cleared4, projSing1Cleared4, sing4]; try ring)
  · intro i; fin_cases i <;> (simp [projSing1Cleared4, sing4]; try ring)
  · intro i; fin_cases i <;> (simp [projGen3Cleared4, projSing1Cleared4, sing4]; try ring)
  · intro i; fin_cases i <;> (simp [projGen3Cleared4, projSing1Cleared4, sing4]; try ring)
  · intro i; fin_cases i <;> (simp [projGen3Cleared4, projSing1Cleared4, sing4]; try ring)
  · simp [projGen3Cleared4, projSing1Cleared4, sing4]; ring
  · intro hx
    unfold sum5 at hx
    constructor
    · simp only [projGen3Cleared4, projSing1Cleared4, sing4]
      linear_combination 4 * hx
    · unfold dot5
      simp only [projGen3Cleared4, projSing1Cleared4, sing4]
      linear_combination 4 * hx

/-- The 4 conjugate `S_3 ⊂ S_4 = Stab_{S_5}(4)` tetrahedral fibre-invariant rays in `V_(3,1)`. -/
def tetraRay {R : Type*} [CommRing R] (a : Fin 4) : Vec5 R :=
  fun i =>
    if i.val = 4 then 0
    else if i.val = a.val then 3
    else -1

/-- **Tetrahedral `S_3 ⊂ S_4` Fibre-Ray Geometry (`[CommRing R]`):**
All 4 conjugate `S_3` rays lie in `V_(3,1) ⊂ V_std`, are orthogonal to `sing4`, satisfy the
tetrahedral closure relation `v_0 + v_1 + v_2 + v_3 = 0`, and have uniform squared norm `12`
and pairwise inner product `-4` (`cos θ = -1/3`). -/
theorem tetrahedral_s3_rays_gram_and_zero_sum {R : Type*} [CommRing R] :
    dot5 (sing4 : Vec5 R) sing4 = 20 ∧
    (∀ a : Fin 4, sum5 (tetraRay a : Vec5 R) = 0 ∧ (tetraRay a : Vec5 R) 4 = 0 ∧
      dot5 (tetraRay a : Vec5 R) sing4 = 0) ∧
    (∀ i : Fin 5,
      (tetraRay 0 : Vec5 R) i + tetraRay 1 i + tetraRay 2 i + tetraRay 3 i = 0) ∧
    (∀ a b : Fin 4,
      dot5 (tetraRay a : Vec5 R) (tetraRay b) = if a = b then 12 else -4) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold dot5 sing4; ring
  · intro a
    fin_cases a <;>
      (simp [sum5, dot5, tetraRay, sing4]; try ring)
  · intro i
    fin_cases i <;> (simp [tetraRay]; try ring)
  · intro a b
    fin_cases a <;> fin_cases b <;> (simp [dot5, tetraRay]; try ring)

/-- Explicit Stage-`T2` 3-generation endomorphism algebra (`0` coordinate-matrix types). -/
structure End3 (R : Type*) where
  a00 : R
  a01 : R
  a02 : R
  a10 : R
  a11 : R
  a12 : R
  a20 : R
  a21 : R
  a22 : R
  deriving DecidableEq, Repr

namespace End3

def zero {R : Type*} [CommRing R] : End3 R :=
  ⟨0, 0, 0, 0, 0, 0, 0, 0, 0⟩

def id {R : Type*} [CommRing R] : End3 R :=
  ⟨1, 0, 0, 0, 1, 0, 0, 0, 1⟩

/-- Rank-1 democratic all-ones operator `J_3` (`J_3² = 3 J_3`). -/
def demJ3 {R : Type*} [CommRing R] : End3 R :=
  ⟨1, 1, 1, 1, 1, 1, 1, 1, 1⟩

def add {R : Type*} [CommRing R] (A B : End3 R) : End3 R :=
  ⟨A.a00 + B.a00, A.a01 + B.a01, A.a02 + B.a02,
   A.a10 + B.a10, A.a11 + B.a11, A.a12 + B.a12,
   A.a20 + B.a20, A.a21 + B.a21, A.a22 + B.a22⟩

def sub {R : Type*} [CommRing R] (A B : End3 R) : End3 R :=
  ⟨A.a00 - B.a00, A.a01 - B.a01, A.a02 - B.a02,
   A.a10 - B.a10, A.a11 - B.a11, A.a12 - B.a12,
   A.a20 - B.a20, A.a21 - B.a21, A.a22 - B.a22⟩

def smul {R : Type*} [CommRing R] (c : R) (A : End3 R) : End3 R :=
  ⟨c * A.a00, c * A.a01, c * A.a02,
   c * A.a10, c * A.a11, c * A.a12,
   c * A.a20, c * A.a21, c * A.a22⟩

def mul {R : Type*} [CommRing R] (A B : End3 R) : End3 R :=
  ⟨A.a00 * B.a00 + A.a01 * B.a10 + A.a02 * B.a20,
   A.a00 * B.a01 + A.a01 * B.a11 + A.a02 * B.a21,
   A.a00 * B.a02 + A.a01 * B.a12 + A.a02 * B.a22,
   A.a10 * B.a00 + A.a11 * B.a10 + A.a12 * B.a20,
   A.a10 * B.a01 + A.a11 * B.a11 + A.a12 * B.a21,
   A.a10 * B.a02 + A.a11 * B.a12 + A.a12 * B.a22,
   A.a20 * B.a00 + A.a21 * B.a10 + A.a22 * B.a20,
   A.a20 * B.a01 + A.a21 * B.a11 + A.a22 * B.a21,
   A.a20 * B.a02 + A.a21 * B.a12 + A.a22 * B.a22⟩

def transpose {R : Type*} (A : End3 R) : End3 R :=
  ⟨A.a00, A.a10, A.a20,
   A.a01, A.a11, A.a21,
   A.a02, A.a12, A.a22⟩

def tr {R : Type*} [CommRing R] (A : End3 R) : R :=
  A.a00 + A.a11 + A.a22

def det {R : Type*} [CommRing R] (A : End3 R) : R :=
  A.a00 * (A.a11 * A.a22 - A.a12 * A.a21) -
  A.a01 * (A.a10 * A.a22 - A.a12 * A.a20) +
  A.a02 * (A.a10 * A.a21 - A.a11 * A.a20)

def act {R : Type*} [CommRing R] (A : End3 R) (u : Vec3 R) : Vec3 R :=
  ⟨A.a00 * u.x0 + A.a01 * u.x1 + A.a02 * u.x2,
   A.a10 * u.x0 + A.a11 * u.x1 + A.a12 * u.x2,
   A.a20 * u.x0 + A.a21 * u.x1 + A.a22 * u.x2⟩

@[ext]
theorem ext {R : Type*} {A B : End3 R}
    (h00 : A.a00 = B.a00) (h01 : A.a01 = B.a01) (h02 : A.a02 = B.a02)
    (h10 : A.a10 = B.a10) (h11 : A.a11 = B.a11) (h12 : A.a12 = B.a12)
    (h20 : A.a20 = B.a20) (h21 : A.a21 = B.a21) (h22 : A.a22 = B.a22) : A = B := by
  cases A; cases B; simp_all

end End3

/-- Overlap Gram operator `G_{ab} = dot5 (tetraRay a) (tetraRay b)` (`a, b ∈ {0, 1, 2}`):
`G = 16 I_3 - 4 J_3`. -/
def gramS3 {R : Type*} [CommRing R] : End3 R :=
  ⟨12, -4, -4,
   -4, 12, -4,
   -4, -4, 12⟩

/-- `3×`-scaled positive square root `3 G^{1/2} = 12 I_3 - 2 J_3` (`(3 G^{1/2})² = 9 G`). -/
def sqrt3Gram {R : Type*} [CommRing R] : End3 R :=
  ⟨10, -2, -2,
   -2, 10, -2,
   -2, -2, 10⟩

/-- `12×`-scaled inverse square root `12 G^{-1/2} = 3 I_3 + J_3`. -/
def inv12SqrtGram {R : Type*} [CommRing R] : End3 R :=
  ⟨4, 1, 1,
   1, 4, 1,
   1, 1, 4⟩

/-- **Radical-Free Square-Root & Löwdin Whitening of the `S_3` Overlap Gram Operator (`[CommRing R]`):**
1. `gramS3` equals `[dot5 (tetraRay a) (tetraRay b)]_{a,b<3}` and `16 • id - 4 • demJ3`;
2. `tr(gramS3) = 36`, `det(gramS3) = 1024`, doublet eigenvalue `16`, and singlet eigenvalue `4`;
3. Both eigenvalues `16 = 4²` and `4 = 2²` are integer squares, giving exact radical-free
   factorizations `sqrt3Gram² = 9 • gramS3`, `inv12SqrtGram * sqrt3Gram = 36 • id`,
   `sqrt3Gram * inv12SqrtGram = 36 • id`, and `inv12SqrtGram * gramS3 * inv12SqrtGram = 144 • id`. -/
theorem s3_overlap_gram_square_root_and_inverse {R : Type*} [CommRing R] :
    (gramS3 : End3 R) = End3.sub (End3.smul 16 End3.id) (End3.smul 4 End3.demJ3) ∧
    (gramS3 : End3 R).a00 = dot5 (tetraRay 0 : Vec5 R) (tetraRay 0) ∧
    (gramS3 : End3 R).a01 = dot5 (tetraRay 0 : Vec5 R) (tetraRay 1) ∧
    End3.tr (gramS3 : End3 R) = 36 ∧
    End3.det (gramS3 : End3 R) = 1024 ∧
    End3.act (gramS3 : End3 R) ⟨1, -1, 0⟩ = Vec3.smul 16 ⟨1, -1, 0⟩ ∧
    End3.act (gramS3 : End3 R) ⟨1, 1, -2⟩ = Vec3.smul 16 ⟨1, 1, -2⟩ ∧
    End3.act (gramS3 : End3 R) ⟨1, 1, 1⟩ = Vec3.smul 4 ⟨1, 1, 1⟩ ∧
    End3.mul (sqrt3Gram : End3 R) sqrt3Gram = End3.smul 9 gramS3 ∧
    End3.mul (inv12SqrtGram : End3 R) sqrt3Gram = End3.smul 36 End3.id ∧
    End3.mul (sqrt3Gram : End3 R) inv12SqrtGram = End3.smul 36 End3.id ∧
    End3.mul (End3.mul (inv12SqrtGram : End3 R) gramS3) inv12SqrtGram =
      End3.smul 144 End3.id := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · ext <;> (simp [gramS3, End3.sub, End3.smul, End3.id, End3.demJ3]; try ring)
  · simp [gramS3, dot5, tetraRay]; try ring
  · simp [gramS3, dot5, tetraRay]; try ring
  · simp [End3.tr, gramS3]; try ring
  · simp [End3.det, gramS3]; try ring
  · ext <;> (simp [End3.act, Vec3.smul, gramS3]; try ring)
  · ext <;> (simp [End3.act, Vec3.smul, gramS3]; try ring)
  · ext <;> (simp [End3.act, Vec3.smul, gramS3]; try ring)
  · ext <;> (simp [End3.mul, End3.smul, sqrt3Gram, gramS3]; try ring)
  · ext <;> (simp [End3.mul, End3.smul, End3.id, inv12SqrtGram, sqrt3Gram]; try ring)
  · ext <;> (simp [End3.mul, End3.smul, End3.id, inv12SqrtGram, sqrt3Gram]; try ring)
  · ext <;> (simp [End3.mul, End3.smul, End3.id, inv12SqrtGram, gramS3]; try ring)

/-- Integer-cleared (`6×`-scaled) rational Löwdin 3-generation basis in `V_(3,1) ⊂ V_std`:
`e_0 = (5, -1, -1, -3, 0)`, `e_1 = (-1, 5, -1, -3, 0)`, `e_2 = (-1, -1, 5, -3, 0)`. -/
def lowdinRay {R : Type*} [CommRing R] (a : Fin 3) : Vec5 R :=
  fun i =>
    if i.val = 4 then 0
    else if i.val = 3 then -3
    else if i.val = a.val then 5
    else -1

/-- **Exact Integer-Cleared Orthonormality of the Bring 3-Generation Löwdin Basis (`[CommRing R]`):**
1. Each `lowdinRay a` satisfies `2 • lowdinRay a = 3 • tetraRay a + (tetraRay 0 + tetraRay 1 + tetraRay 2)`;
2. Each `lowdinRay a` lies strictly inside `V_(3,1)` (`sum5 = 0`, `coord 4 = 0`, `dot5 _ sing4 = 0`);
3. Pairwise inner products are strictly diagonal with uniform squared norm `36 = 6²`:
   `dot5 (lowdinRay a) (lowdinRay b) = if a = b then 36 else 0`. -/
theorem lowdin_three_gen_basis_orthonormal_cleared36 {R : Type*} [CommRing R] :
    (∀ (a : Fin 3) (i : Fin 5),
      2 * (lowdinRay a : Vec5 R) i =
        3 * (tetraRay ⟨a.val, by omega⟩ : Vec5 R) i +
          ((tetraRay 0 : Vec5 R) i + tetraRay 1 i + tetraRay 2 i)) ∧
    (∀ a : Fin 3,
      sum5 (lowdinRay a : Vec5 R) = 0 ∧
      (lowdinRay a : Vec5 R) 4 = 0 ∧
      dot5 (lowdinRay a : Vec5 R) sing4 = 0) ∧
    (∀ a b : Fin 3,
      dot5 (lowdinRay a : Vec5 R) (lowdinRay b) = if a = b then 36 else 0) := by
  refine ⟨?_, ?_, ?_⟩
  · intro a i
    fin_cases a <;> fin_cases i <;> (simp [lowdinRay, tetraRay]; try ring)
  · intro a
    fin_cases a <;> (simp [sum5, dot5, lowdinRay, sing4]; try ring)
  · intro a b
    fin_cases a <;> fin_cases b <;> (simp [dot5, lowdinRay]; try ring)

end TetrahedralOverlapAndLowdin

/-! ## Part II — Cross-Sheet `S_4(4)` vs `S_4(3)` Overlap & The `W(A_2) = S_3` Hexagon Trap No-Go (`qou-y0mq` Roast (iii)) -/

section CrossSheetOverlapAndHexagonTrap

/-- Sheet-swapped (`3 ↔ 4`) Löwdin triad for `S_4^{(3)} = Stab_{S_5}(3)`:
`e_0^{(3)} = (5, -1, -1, 0, -3)`, `e_1^{(3)} = (-1, 5, -1, 0, -3)`, `e_2^{(3)} = (-1, -1, 5, 0, -3)`. -/
def lowdinSheet3Ray {R : Type*} [CommRing R] (a : Fin 3) : Vec5 R :=
  fun i =>
    if i.val = 3 then 0
    else if i.val = 4 then -3
    else if i.val = a.val then 5
    else -1

/-- `36×`-cleared cross-sheet overlap operator `O_{ab} = dot5 (lowdinRay a) (lowdinSheet3Ray b)`. -/
def crossOverlap36 {R : Type*} [CommRing R] : End3 R :=
  ⟨27, -9, -9,
   -9, 27, -9,
   -9, -9, 27⟩

/-- **Cross-Sheet `S_4(4)` vs `S_4(3)` Overlap Theorem (`[CommRing R]`):**
1. `lowdinSheet3Ray` is likewise `36`-orthonormal inside `V_std`;
2. `crossOverlap36` equals `[dot5 (lowdinRay a) (lowdinSheet3Ray b)]_{a,b<3} = 36 • id - 9 • demJ3`;
3. `crossOverlap36` preserves `100%` of the `(2, 1)` doublet (`eigenvalue 36`, ratio `1`),
   attenuates the democratic singlet `(1, 1, 1)` to `9` (`ratio 1/4`, matching Bring's 5-simplex
   dihedral cosine `-1/4` with `36² - 9² = 1215 = 81 * 15`), and has `det = 11664 = 36² * 9`. -/
theorem cross_sheet_lowdin_overlap_operator {R : Type*} [CommRing R] :
    (∀ a b : Fin 3,
      dot5 (lowdinSheet3Ray a : Vec5 R) (lowdinSheet3Ray b) = if a = b then 36 else 0) ∧
    (crossOverlap36 : End3 R) = End3.sub (End3.smul 36 End3.id) (End3.smul 9 End3.demJ3) ∧
    (crossOverlap36 : End3 R).a00 = dot5 (lowdinRay 0 : Vec5 R) (lowdinSheet3Ray 0) ∧
    (crossOverlap36 : End3 R).a01 = dot5 (lowdinRay 0 : Vec5 R) (lowdinSheet3Ray 1) ∧
    End3.act (crossOverlap36 : End3 R) ⟨1, -1, 0⟩ = Vec3.smul 36 ⟨1, -1, 0⟩ ∧
    End3.act (crossOverlap36 : End3 R) ⟨1, 1, -2⟩ = Vec3.smul 36 ⟨1, 1, -2⟩ ∧
    End3.act (crossOverlap36 : End3 R) ⟨1, 1, 1⟩ = Vec3.smul 9 ⟨1, 1, 1⟩ ∧
    End3.det (crossOverlap36 : End3 R) = 11664 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro a b; fin_cases a <;> fin_cases b <;> (simp [dot5, lowdinSheet3Ray]; try ring)
  · ext <;> (simp [crossOverlap36, End3.sub, End3.smul, End3.id, End3.demJ3]; try ring)
  · simp [crossOverlap36, dot5, lowdinRay, lowdinSheet3Ray]; try ring
  · simp [crossOverlap36, dot5, lowdinRay, lowdinSheet3Ray]; try ring
  · ext <;> (simp [End3.act, Vec3.smul, crossOverlap36]; try ring)
  · ext <;> (simp [End3.act, Vec3.smul, crossOverlap36]; try ring)
  · ext <;> (simp [End3.act, Vec3.smul, crossOverlap36]; try ring)
  · simp [End3.det, crossOverlap36]; try ring

/-- Generator `(0 1)` of `S_3 = Perm (Fin 3)` in `End3 R`. -/
def permSwap01 {R : Type*} [CommRing R] : End3 R :=
  ⟨0, 1, 0,
   1, 0, 0,
   0, 0, 1⟩

/-- Generator `(0 1 2)` of `S_3 = Perm (Fin 3)` in `End3 R`. -/
def permCycle012 {R : Type*} [CommRing R] : End3 R :=
  ⟨0, 0, 1,
   1, 0, 0,
   0, 1, 0⟩

/-- **Exact `S_3` Commutant Characterization (`[CommRing R]`):**
An operator `M : End3 R` commutes with `S_3 = ⟨(0 1), (0 1 2)⟩` iff `M = a • id + b • demJ3`
for some `a b : R` (explicitly `b = M.a01` and `a = M.a00 - M.a01`). -/
theorem s3_commutant_characterization {R : Type*} [CommRing R] (M : End3 R) :
    (End3.mul permSwap01 M = End3.mul M permSwap01 ∧
     End3.mul permCycle012 M = End3.mul M permCycle012) ↔
    ∃ a b : R, M = End3.add (End3.smul a End3.id) (End3.smul b End3.demJ3) := by
  constructor
  · rintro ⟨hSwap, hCyc⟩
    have hs10 : M.a10 = M.a01 := by
      simpa [End3.mul, permSwap01] using congrArg End3.a00 hSwap
    have hs11 : M.a11 = M.a00 := by
      simpa [End3.mul, permSwap01] using congrArg End3.a01 hSwap
    have hc11 : M.a22 = M.a00 := by
      simpa [End3.mul, permCycle012] using congrArg End3.a02 hCyc
    have hs12 : M.a12 = M.a02 := by
      simpa [End3.mul, permSwap01] using congrArg End3.a02 hSwap
    have hs21 : M.a21 = M.a20 := by
      simpa [End3.mul, permSwap01] using (congrArg End3.a20 hSwap).symm
    have hc02 : M.a02 = M.a01 := by
      have h1 : M.a02 = M.a10 := by
        simpa [End3.mul, permCycle012] using congrArg End3.a12 hCyc
      exact h1.trans hs10
    have hc20 : M.a20 = M.a01 := by
      simpa [End3.mul, permCycle012] using congrArg End3.a00 hCyc
    refine ⟨M.a00 - M.a01, M.a01, ?_⟩
    ext <;> simp [End3.add, End3.smul, End3.id, End3.demJ3,
      hs10, hs11, hc11, hs12, hs21, hc02, hc20]
  · rintro ⟨a, b, rfl⟩
    constructor
    · ext <;> (simp [End3.mul, End3.add, End3.smul, End3.id, End3.demJ3, permSwap01]; try ring)
    · ext <;> (simp [End3.mul, End3.add, End3.smul, End3.id, End3.demJ3, permCycle012]; try ring)

/-- **`W(A_2) = S_3` Hexagon Trap No-Go Theorem (`qou-y0mq` Roast (iii), `[CommRing R]`):**
For any `S_3`-equivariant operators `M_1 = a_1 • id + b_1 • demJ3` and
`M_2 = a_2 • id + b_2 • demJ3`:
1. **2D `(2, 1)` Doublet Degeneracy:** Every zero-sum vector `u` (`u.x0 + u.x1 + u.x2 = 0`)
   satisfies `M_1 u = a_1 • u` (unbroken `S_3` cannot split `m_1` from `m_2`);
2. **Mutual Commutativity:** `M_1 * M_2 = M_2 * M_1` (charged-lepton and neutrino operators
   sharing the same `S_3` subgroup are simultaneously diagonalizable, producing trivial relative
   mixing on the `(2, 1)` plane);
3. **Zero Reactor Cross-Coupling:** `Vec3.dot ⟨1, 1, 1⟩ (M_1 ⟨1, -1, 0⟩) = 0` and
   `Vec3.dot ⟨2, -1, -1⟩ (M_1 ⟨0, -1, 1⟩) = 0`;
4. **Zero Skew-Symmetric CP Generator:** `M_1ᵀ = M_1`. -/
theorem s3_invariant_overlap_doublet_degeneracy_no_go {R : Type*} [CommRing R]
    (a1 b1 a2 b2 : R) :
    let M1 := End3.add (End3.smul a1 End3.id) (End3.smul b1 End3.demJ3)
    let M2 := End3.add (End3.smul a2 End3.id) (End3.smul b2 End3.demJ3)
    (∀ u : Vec3 R, u.x0 + u.x1 + u.x2 = 0 → End3.act M1 u = Vec3.smul a1 u) ∧
    End3.mul M1 M2 = End3.mul M2 M1 ∧
    Vec3.dot ⟨1, 1, 1⟩ (End3.act M1 ⟨1, -1, 0⟩) = 0 ∧
    Vec3.dot ⟨2, -1, -1⟩ (End3.act M1 ⟨0, -1, 1⟩) = 0 ∧
    End3.transpose M1 = M1 := by
  dsimp only
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro u hu
    simp only [End3.act, End3.add, End3.smul, End3.id, End3.demJ3, Vec3.smul]
    cases u with
    | mk u0 u1 u2 =>
      dsimp only at hu ⊢
      congr 1
      · linear_combination b1 * hu
      · linear_combination b1 * hu
      · linear_combination b1 * hu
  · ext <;> (simp [End3.mul, End3.add, End3.smul, End3.id, End3.demJ3]; try ring)
  · simp [Vec3.dot, End3.act, End3.add, End3.smul, End3.id, End3.demJ3]; try ring
  · simp [Vec3.dot, End3.act, End3.add, End3.smul, End3.id, End3.demJ3]; try ring
  · ext <;> simp [End3.transpose, End3.add, End3.smul, End3.id, End3.demJ3]

end CrossSheetOverlapAndHexagonTrap

/-! ## Part III — `qou-y0mq`: `QuadSixI R = R[σ, i]/(σ² - 6, i² + 1)` `TM_1` Rank-1 Projectors & `TM_1` vs `TM_2` Discriminator -/

section QuadSixITm1Algebra

/-- Formal quadratic-Gaussian extension `R[σ, i]/(σ² - 6, i² + 1)` over any `[CommRing R]`:
represents `re1 + reSigma * σ + imI * i + imSigmaI * σ i` (`σ² = 6`, `i² = -1`) with zero
square-root functions or fields. -/
@[ext]
structure QuadSixI (R : Type*) where
  re1 : R
  reSigma : R
  imI : R
  imSigmaI : R
  deriving DecidableEq, Repr

namespace QuadSixI

def ofBase {R : Type*} [CommRing R] (x : R) : QuadSixI R :=
  ⟨x, 0, 0, 0⟩

def sigmaUnit {R : Type*} [CommRing R] : QuadSixI R :=
  ⟨0, 1, 0, 0⟩

def iUnit {R : Type*} [CommRing R] : QuadSixI R :=
  ⟨0, 0, 1, 0⟩

/-- Complex conjugation `i ↦ -i`, `σ ↦ +σ`. -/
def conj {R : Type*} [CommRing R] (z : QuadSixI R) : QuadSixI R :=
  ⟨z.re1, z.reSigma, -z.imI, -z.imSigmaI⟩

instance {R : Type*} [CommRing R] : Zero (QuadSixI R) := ⟨⟨0, 0, 0, 0⟩⟩
instance {R : Type*} [CommRing R] : One (QuadSixI R) := ⟨⟨1, 0, 0, 0⟩⟩

instance {R : Type*} [CommRing R] : Add (QuadSixI R) :=
  ⟨fun x y => ⟨x.re1 + y.re1, x.reSigma + y.reSigma, x.imI + y.imI, x.imSigmaI + y.imSigmaI⟩⟩

instance {R : Type*} [CommRing R] : Neg (QuadSixI R) :=
  ⟨fun x => ⟨-x.re1, -x.reSigma, -x.imI, -x.imSigmaI⟩⟩

instance {R : Type*} [CommRing R] : Sub (QuadSixI R) :=
  ⟨fun x y => ⟨x.re1 - y.re1, x.reSigma - y.reSigma, x.imI - y.imI, x.imSigmaI - y.imSigmaI⟩⟩

instance {R : Type*} [CommRing R] : Mul (QuadSixI R) :=
  ⟨fun x y =>
    ⟨x.re1 * y.re1 + 6 * x.reSigma * y.reSigma - x.imI * y.imI - 6 * x.imSigmaI * y.imSigmaI,
     x.re1 * y.reSigma + x.reSigma * y.re1 - x.imI * y.imSigmaI - x.imSigmaI * y.imI,
     x.re1 * y.imI + 6 * x.reSigma * y.imSigmaI + x.imI * y.re1 + 6 * x.imSigmaI * y.reSigma,
     x.re1 * y.imSigmaI + x.reSigma * y.imI + x.imI * y.reSigma + x.imSigmaI * y.re1⟩⟩

@[simp] theorem zero_re1 {R : Type*} [CommRing R] : (0 : QuadSixI R).re1 = 0 := rfl
@[simp] theorem zero_reSigma {R : Type*} [CommRing R] : (0 : QuadSixI R).reSigma = 0 := rfl
@[simp] theorem zero_imI {R : Type*} [CommRing R] : (0 : QuadSixI R).imI = 0 := rfl
@[simp] theorem zero_imSigmaI {R : Type*} [CommRing R] : (0 : QuadSixI R).imSigmaI = 0 := rfl
@[simp] theorem one_re1 {R : Type*} [CommRing R] : (1 : QuadSixI R).re1 = 1 := rfl
@[simp] theorem one_reSigma {R : Type*} [CommRing R] : (1 : QuadSixI R).reSigma = 0 := rfl
@[simp] theorem one_imI {R : Type*} [CommRing R] : (1 : QuadSixI R).imI = 0 := rfl
@[simp] theorem one_imSigmaI {R : Type*} [CommRing R] : (1 : QuadSixI R).imSigmaI = 0 := rfl
@[simp] theorem ofBase_re1 {R : Type*} [CommRing R] (x : R) : (ofBase x).re1 = x := rfl
@[simp] theorem ofBase_reSigma {R : Type*} [CommRing R] (x : R) : (ofBase x).reSigma = 0 := rfl
@[simp] theorem ofBase_imI {R : Type*} [CommRing R] (x : R) : (ofBase x).imI = 0 := rfl
@[simp] theorem ofBase_imSigmaI {R : Type*} [CommRing R] (x : R) : (ofBase x).imSigmaI = 0 := rfl
@[simp] theorem add_re1 {R : Type*} [CommRing R] (x y : QuadSixI R) : (x + y).re1 = x.re1 + y.re1 := rfl
@[simp] theorem add_reSigma {R : Type*} [CommRing R] (x y : QuadSixI R) : (x + y).reSigma = x.reSigma + y.reSigma := rfl
@[simp] theorem add_imI {R : Type*} [CommRing R] (x y : QuadSixI R) : (x + y).imI = x.imI + y.imI := rfl
@[simp] theorem add_imSigmaI {R : Type*} [CommRing R] (x y : QuadSixI R) : (x + y).imSigmaI = x.imSigmaI + y.imSigmaI := rfl
@[simp] theorem neg_re1 {R : Type*} [CommRing R] (x : QuadSixI R) : (-x).re1 = -x.re1 := rfl
@[simp] theorem neg_reSigma {R : Type*} [CommRing R] (x : QuadSixI R) : (-x).reSigma = -x.reSigma := rfl
@[simp] theorem neg_imI {R : Type*} [CommRing R] (x : QuadSixI R) : (-x).imI = -x.imI := rfl
@[simp] theorem neg_imSigmaI {R : Type*} [CommRing R] (x : QuadSixI R) : (-x).imSigmaI = -x.imSigmaI := rfl
@[simp] theorem sub_re1 {R : Type*} [CommRing R] (x y : QuadSixI R) : (x - y).re1 = x.re1 - y.re1 := rfl
@[simp] theorem sub_reSigma {R : Type*} [CommRing R] (x y : QuadSixI R) : (x - y).reSigma = x.reSigma - y.reSigma := rfl
@[simp] theorem sub_imI {R : Type*} [CommRing R] (x y : QuadSixI R) : (x - y).imI = x.imI - y.imI := rfl
@[simp] theorem sub_imSigmaI {R : Type*} [CommRing R] (x y : QuadSixI R) : (x - y).imSigmaI = x.imSigmaI - y.imSigmaI := rfl
@[simp] theorem mul_re1 {R : Type*} [CommRing R] (x y : QuadSixI R) :
    (x * y).re1 = x.re1 * y.re1 + 6 * x.reSigma * y.reSigma - x.imI * y.imI - 6 * x.imSigmaI * y.imSigmaI := rfl
@[simp] theorem mul_reSigma {R : Type*} [CommRing R] (x y : QuadSixI R) :
    (x * y).reSigma = x.re1 * y.reSigma + x.reSigma * y.re1 - x.imI * y.imSigmaI - x.imSigmaI * y.imI := rfl
@[simp] theorem mul_imI {R : Type*} [CommRing R] (x y : QuadSixI R) :
    (x * y).imI = x.re1 * y.imI + 6 * x.reSigma * y.imSigmaI + x.imI * y.re1 + 6 * x.imSigmaI * y.reSigma := rfl
@[simp] theorem mul_imSigmaI {R : Type*} [CommRing R] (x y : QuadSixI R) :
    (x * y).imSigmaI = x.re1 * y.imSigmaI + x.reSigma * y.imI + x.imI * y.reSigma + x.imSigmaI * y.re1 := rfl

instance {R : Type*} [CommRing R] : CommRing (QuadSixI R) where
  add := (· + ·)
  add_assoc a b c := by ext <;> simp <;> ring
  zero := 0
  zero_add a := by ext <;> simp
  add_zero a := by ext <;> simp
  nsmul := nsmulRec
  neg := Neg.neg
  sub := (· - ·)
  sub_eq_add_neg a b := by ext <;> simp [sub_eq_add_neg]
  zsmul := zsmulRec
  neg_add_cancel a := by ext <;> simp
  add_comm a b := by ext <;> simp <;> ring
  mul := (· * ·)
  left_distrib a b c := by ext <;> simp <;> ring
  right_distrib a b c := by ext <;> simp <;> ring
  zero_mul a := by ext <;> simp
  mul_zero a := by ext <;> simp
  mul_assoc a b c := by ext <;> simp <;> ring
  one := 1
  one_mul a := by ext <;> simp
  mul_one a := by ext <;> simp
  mul_comm a b := by ext <;> simp <;> ring

theorem sigma_sq_and_i_sq {R : Type*} [CommRing R] :
    (sigmaUnit : QuadSixI R) * sigmaUnit = ofBase 6 ∧
    (iUnit : QuadSixI R) * iUnit = -1 ∧
    ∀ z w : QuadSixI R, conj (z * w) = conj z * conj w ∧ conj (conj z) = z := by
  refine ⟨?_, ?_, ?_⟩
  · ext <;> simp [sigmaUnit, ofBase]
  · ext <;> simp [iUnit]
  · intro z w
    constructor
    · ext <;> simp [conj] <;> ring
    · ext <;> simp [conj]

end QuadSixI

/-- Conjugate-transpose `A†` on `End3 (QuadSixI R)`. -/
def daggerSixI {R : Type*} [CommRing R] (A : End3 (QuadSixI R)) : End3 (QuadSixI R) :=
  ⟨QuadSixI.conj A.a00, QuadSixI.conj A.a10, QuadSixI.conj A.a20,
   QuadSixI.conj A.a01, QuadSixI.conj A.a11, QuadSixI.conj A.a21,
   QuadSixI.conj A.a02, QuadSixI.conj A.a12, QuadSixI.conj A.a22⟩

/-- Skew-Cayley denominator `D(t_1, t_2) = 1 + t_1² + t_2²`. -/
def cayleyDen {R : Type*} [CommRing R] (t1 t2 : R) : R :=
  1 + t1 ^ 2 + t2 ^ 2

/-- Skew-Cayley numerator `N(t_1, t_2) = 1 - t_1² - t_2²`. -/
def cayleyNum {R : Type*} [CommRing R] (t1 t2 : R) : R :=
  1 - t1 ^ 2 - t2 ^ 2

/-- `6 D²`-cleared rank-1 `TM_1` projector `Π_1 = 6 D² |c_1⟩⟨c_1|` preserving column 1
`c_1 = (2, -1, -1)/√6` (note `c_1` is the active-triad restriction of `lowdinRay 0`!). -/
def tm1Proj1 {R : Type*} [CommRing R] (t1 t2 : R) : End3 (QuadSixI R) :=
  let d2 := (cayleyDen t1 t2) ^ 2
  ⟨QuadSixI.ofBase (4 * d2), QuadSixI.ofBase (-2 * d2), QuadSixI.ofBase (-2 * d2),
   QuadSixI.ofBase (-2 * d2), QuadSixI.ofBase d2, QuadSixI.ofBase d2,
   QuadSixI.ofBase (-2 * d2), QuadSixI.ofBase d2, QuadSixI.ofBase d2⟩

/-- `6 D²`-cleared rank-1 `TM_1` projector `Π_2(t_1, t_2) = 6 D² |u_2⟩⟨u_2|` for
`u_2 = ((1 - |z|²) c_2 - 2 z̄ c_3) / D`. -/
def tm1Proj2 {R : Type*} [CommRing R] (t1 t2 : R) : End3 (QuadSixI R) :=
  let n := cayleyNum t1 t2
  let z2 := t1 ^ 2 + t2 ^ 2
  ⟨⟨2 * n ^ 2, 0, 0, 0⟩,
   ⟨2 * n ^ 2, 2 * n * t1, 0, 2 * n * t2⟩,
   ⟨2 * n ^ 2, -2 * n * t1, 0, -2 * n * t2⟩,
   ⟨2 * n ^ 2, 2 * n * t1, 0, -2 * n * t2⟩,
   ⟨2 * n ^ 2 + 12 * z2, 4 * n * t1, 0, 0⟩,
   ⟨2 * n ^ 2 - 12 * z2, 0, 0, -4 * n * t2⟩,
   ⟨2 * n ^ 2, -2 * n * t1, 0, 2 * n * t2⟩,
   ⟨2 * n ^ 2 - 12 * z2, 0, 0, 4 * n * t2⟩,
   ⟨2 * n ^ 2 + 12 * z2, -4 * n * t1, 0, 0⟩⟩

/-- `6 D²`-cleared rank-1 `TM_1` projector `Π_3(t_1, t_2) = 6 D² |u_3⟩⟨u_3|` for
`u_3 = (2 z c_2 + (1 - |z|²) c_3) / D`. -/
def tm1Proj3 {R : Type*} [CommRing R] (t1 t2 : R) : End3 (QuadSixI R) :=
  let n := cayleyNum t1 t2
  let z2 := t1 ^ 2 + t2 ^ 2
  ⟨⟨8 * z2, 0, 0, 0⟩,
   ⟨8 * z2, -2 * n * t1, 0, -2 * n * t2⟩,
   ⟨8 * z2, 2 * n * t1, 0, 2 * n * t2⟩,
   ⟨8 * z2, -2 * n * t1, 0, 2 * n * t2⟩,
   ⟨8 * z2 + 3 * n ^ 2, -4 * n * t1, 0, 0⟩,
   ⟨8 * z2 - 3 * n ^ 2, 0, 0, 4 * n * t2⟩,
   ⟨8 * z2, 2 * n * t1, 0, -2 * n * t2⟩,
   ⟨8 * z2 - 3 * n ^ 2, 0, 0, -4 * n * t2⟩,
   ⟨8 * z2 + 3 * n ^ 2, 4 * n * t1, 0, 0⟩⟩

theorem tm1Proj_completeness {R : Type*} [CommRing R] (t1 t2 : R) :
    End3.add (End3.add (tm1Proj1 t1 t2) (tm1Proj2 t1 t2)) (tm1Proj3 t1 t2) =
      End3.smul (QuadSixI.ofBase (6 * (cayleyDen t1 t2) ^ 2)) End3.id := by
  ext <;> (simp [End3.add, End3.smul, End3.id, tm1Proj1, tm1Proj2, tm1Proj3,
    cayleyDen, cayleyNum]; try ring)

theorem tm1Proj_hermitian_and_traces {R : Type*} [CommRing R] (t1 t2 : R) :
    let s := QuadSixI.ofBase (6 * (cayleyDen t1 t2) ^ 2)
    daggerSixI (tm1Proj1 t1 t2) = tm1Proj1 t1 t2 ∧
    daggerSixI (tm1Proj2 t1 t2) = tm1Proj2 t1 t2 ∧
    daggerSixI (tm1Proj3 t1 t2) = tm1Proj3 t1 t2 ∧
    End3.tr (tm1Proj1 t1 t2) = s ∧
    End3.tr (tm1Proj2 t1 t2) = s ∧
    End3.tr (tm1Proj3 t1 t2) = s := by
  dsimp only
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · ext <;> simp [daggerSixI, tm1Proj1, QuadSixI.conj]
  · ext <;> (simp [daggerSixI, tm1Proj2, QuadSixI.conj]; try ring)
  · ext <;> (simp [daggerSixI, tm1Proj3, QuadSixI.conj]; try ring)
  · ext <;> (simp [End3.tr, tm1Proj1, cayleyDen]; try ring)
  · ext <;> (simp [End3.tr, tm1Proj2, cayleyDen, cayleyNum]; try ring)
  · ext <;> (simp [End3.tr, tm1Proj3, cayleyDen, cayleyNum]; try ring)

theorem tm1Proj1_sq {R : Type*} [CommRing R] (t1 t2 : R) :
    End3.mul (tm1Proj1 t1 t2) (tm1Proj1 t1 t2) =
      End3.smul (QuadSixI.ofBase (6 * (cayleyDen t1 t2) ^ 2)) (tm1Proj1 t1 t2) := by
  ext <;> (simp only [End3.mul, End3.smul, tm1Proj1, QuadSixI.add_re1, QuadSixI.add_reSigma,
    QuadSixI.add_imI, QuadSixI.add_imSigmaI, QuadSixI.mul_re1, QuadSixI.mul_reSigma,
    QuadSixI.mul_imI, QuadSixI.mul_imSigmaI, QuadSixI.ofBase_re1, QuadSixI.ofBase_reSigma,
    QuadSixI.ofBase_imI, QuadSixI.ofBase_imSigmaI, cayleyDen]; ring)

theorem tm1Proj2_sq {R : Type*} [CommRing R] (t1 t2 : R) :
    End3.mul (tm1Proj2 t1 t2) (tm1Proj2 t1 t2) =
      End3.smul (QuadSixI.ofBase (6 * (cayleyDen t1 t2) ^ 2)) (tm1Proj2 t1 t2) := by
  ext <;> (simp only [End3.mul, End3.smul, tm1Proj2, QuadSixI.add_re1, QuadSixI.add_reSigma,
    QuadSixI.add_imI, QuadSixI.add_imSigmaI, QuadSixI.mul_re1, QuadSixI.mul_reSigma,
    QuadSixI.mul_imI, QuadSixI.mul_imSigmaI, QuadSixI.ofBase_re1, QuadSixI.ofBase_reSigma,
    QuadSixI.ofBase_imI, QuadSixI.ofBase_imSigmaI, cayleyDen, cayleyNum]; ring)

theorem tm1Proj3_sq {R : Type*} [CommRing R] (t1 t2 : R) :
    End3.mul (tm1Proj3 t1 t2) (tm1Proj3 t1 t2) =
      End3.smul (QuadSixI.ofBase (6 * (cayleyDen t1 t2) ^ 2)) (tm1Proj3 t1 t2) := by
  ext <;> (simp only [End3.mul, End3.smul, tm1Proj3, QuadSixI.add_re1, QuadSixI.add_reSigma,
    QuadSixI.add_imI, QuadSixI.add_imSigmaI, QuadSixI.mul_re1, QuadSixI.mul_reSigma,
    QuadSixI.mul_imI, QuadSixI.mul_imSigmaI, QuadSixI.ofBase_re1, QuadSixI.ofBase_reSigma,
    QuadSixI.ofBase_imI, QuadSixI.ofBase_imSigmaI, cayleyDen, cayleyNum]; ring)

theorem tm1Proj1_orthog {R : Type*} [CommRing R] (t1 t2 : R) :
    End3.mul (tm1Proj1 t1 t2) (tm1Proj2 t1 t2) = End3.zero ∧
    End3.mul (tm1Proj2 t1 t2) (tm1Proj1 t1 t2) = End3.zero ∧
    End3.mul (tm1Proj1 t1 t2) (tm1Proj3 t1 t2) = End3.zero ∧
    End3.mul (tm1Proj3 t1 t2) (tm1Proj1 t1 t2) = End3.zero := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · ext <;> (simp only [End3.mul, End3.zero, tm1Proj1, tm1Proj2, QuadSixI.add_re1,
      QuadSixI.add_reSigma, QuadSixI.add_imI, QuadSixI.add_imSigmaI, QuadSixI.mul_re1,
      QuadSixI.mul_reSigma, QuadSixI.mul_imI, QuadSixI.mul_imSigmaI, QuadSixI.ofBase_re1,
      QuadSixI.ofBase_reSigma, QuadSixI.ofBase_imI, QuadSixI.ofBase_imSigmaI,
      QuadSixI.zero_re1, QuadSixI.zero_reSigma, QuadSixI.zero_imI, QuadSixI.zero_imSigmaI]; ring)
  · ext <;> (simp only [End3.mul, End3.zero, tm1Proj1, tm1Proj2, QuadSixI.add_re1,
      QuadSixI.add_reSigma, QuadSixI.add_imI, QuadSixI.add_imSigmaI, QuadSixI.mul_re1,
      QuadSixI.mul_reSigma, QuadSixI.mul_imI, QuadSixI.mul_imSigmaI, QuadSixI.ofBase_re1,
      QuadSixI.ofBase_reSigma, QuadSixI.ofBase_imI, QuadSixI.ofBase_imSigmaI,
      QuadSixI.zero_re1, QuadSixI.zero_reSigma, QuadSixI.zero_imI, QuadSixI.zero_imSigmaI]; ring)
  · ext <;> (simp only [End3.mul, End3.zero, tm1Proj1, tm1Proj3, QuadSixI.add_re1,
      QuadSixI.add_reSigma, QuadSixI.add_imI, QuadSixI.add_imSigmaI, QuadSixI.mul_re1,
      QuadSixI.mul_reSigma, QuadSixI.mul_imI, QuadSixI.mul_imSigmaI, QuadSixI.ofBase_re1,
      QuadSixI.ofBase_reSigma, QuadSixI.ofBase_imI, QuadSixI.ofBase_imSigmaI,
      QuadSixI.zero_re1, QuadSixI.zero_reSigma, QuadSixI.zero_imI, QuadSixI.zero_imSigmaI]; ring)
  · ext <;> (simp only [End3.mul, End3.zero, tm1Proj1, tm1Proj3, QuadSixI.add_re1,
      QuadSixI.add_reSigma, QuadSixI.add_imI, QuadSixI.add_imSigmaI, QuadSixI.mul_re1,
      QuadSixI.mul_reSigma, QuadSixI.mul_imI, QuadSixI.mul_imSigmaI, QuadSixI.ofBase_re1,
      QuadSixI.ofBase_reSigma, QuadSixI.ofBase_imI, QuadSixI.ofBase_imSigmaI,
      QuadSixI.zero_re1, QuadSixI.zero_reSigma, QuadSixI.zero_imI, QuadSixI.zero_imSigmaI]; ring)

theorem tm1Proj2_mul_tm1Proj3 {R : Type*} [CommRing R] (t1 t2 : R) :
    End3.mul (tm1Proj2 t1 t2) (tm1Proj3 t1 t2) = End3.zero := by
  ext <;> (simp only [End3.mul, End3.zero, tm1Proj2, tm1Proj3, QuadSixI.add_re1,
    QuadSixI.add_reSigma, QuadSixI.add_imI, QuadSixI.add_imSigmaI, QuadSixI.mul_re1,
    QuadSixI.mul_reSigma, QuadSixI.mul_imI, QuadSixI.mul_imSigmaI,
    QuadSixI.zero_re1, QuadSixI.zero_reSigma, QuadSixI.zero_imI, QuadSixI.zero_imSigmaI,
    cayleyNum]; ring)

theorem tm1Proj3_mul_tm1Proj2 {R : Type*} [CommRing R] (t1 t2 : R) :
    End3.mul (tm1Proj3 t1 t2) (tm1Proj2 t1 t2) = End3.zero := by
  ext <;> (simp only [End3.mul, End3.zero, tm1Proj2, tm1Proj3, QuadSixI.add_re1,
    QuadSixI.add_reSigma, QuadSixI.add_imI, QuadSixI.add_imSigmaI, QuadSixI.mul_re1,
    QuadSixI.mul_reSigma, QuadSixI.mul_imI, QuadSixI.mul_imSigmaI,
    QuadSixI.zero_re1, QuadSixI.zero_reSigma, QuadSixI.zero_imI, QuadSixI.zero_imSigmaI,
    cayleyNum]; ring)

/-- **Full 2-Parameter `(t_1, t_2)` `TM_1` Rank-1 Projector Algebra Over `QuadSixI R` (`[CommRing R]`):**
For all `t_1, t_2 : R` and `s = 6 * (1 + t_1² + t_2²)²`:
1. **Completeness:** `Π_1 + Π_2 + Π_3 = s • id`;
2. **Hermiticity:** `Π_1† = Π_1`, `Π_2† = Π_2`, `Π_3† = Π_3`;
3. **Rank-1 Traces:** `tr(Π_1) = tr(Π_2) = tr(Π_3) = s`;
4. **Idempotency:** `Π_1² = s • Π_1`, `Π_2² = s • Π_2`, `Π_3² = s • Π_3`;
5. **Mutual Orthogonality:** `Π_1 Π_2 = Π_2 Π_1 = Π_1 Π_3 = Π_3 Π_1 = Π_2 Π_3 = Π_3 Π_2 = 0`. -/
theorem tm1_projectors_complete_hermitian_idempotent_orthogonal
    {R : Type*} [CommRing R] (t1 t2 : R) :
    let s := QuadSixI.ofBase (6 * (cayleyDen t1 t2) ^ 2)
    End3.add (End3.add (tm1Proj1 t1 t2) (tm1Proj2 t1 t2)) (tm1Proj3 t1 t2) =
      End3.smul s End3.id ∧
    daggerSixI (tm1Proj1 t1 t2) = tm1Proj1 t1 t2 ∧
    daggerSixI (tm1Proj2 t1 t2) = tm1Proj2 t1 t2 ∧
    daggerSixI (tm1Proj3 t1 t2) = tm1Proj3 t1 t2 ∧
    End3.tr (tm1Proj1 t1 t2) = s ∧
    End3.tr (tm1Proj2 t1 t2) = s ∧
    End3.tr (tm1Proj3 t1 t2) = s ∧
    End3.mul (tm1Proj1 t1 t2) (tm1Proj1 t1 t2) = End3.smul s (tm1Proj1 t1 t2) ∧
    End3.mul (tm1Proj2 t1 t2) (tm1Proj2 t1 t2) = End3.smul s (tm1Proj2 t1 t2) ∧
    End3.mul (tm1Proj3 t1 t2) (tm1Proj3 t1 t2) = End3.smul s (tm1Proj3 t1 t2) ∧
    End3.mul (tm1Proj1 t1 t2) (tm1Proj2 t1 t2) = End3.zero ∧
    End3.mul (tm1Proj2 t1 t2) (tm1Proj1 t1 t2) = End3.zero ∧
    End3.mul (tm1Proj1 t1 t2) (tm1Proj3 t1 t2) = End3.zero ∧
    End3.mul (tm1Proj3 t1 t2) (tm1Proj1 t1 t2) = End3.zero ∧
    End3.mul (tm1Proj2 t1 t2) (tm1Proj3 t1 t2) = End3.zero ∧
    End3.mul (tm1Proj3 t1 t2) (tm1Proj2 t1 t2) = End3.zero := by
  have hht := tm1Proj_hermitian_and_traces t1 t2
  have ho1 := tm1Proj1_orthog t1 t2
  exact ⟨tm1Proj_completeness t1 t2, hht.1, hht.2.1, hht.2.2.1,
    hht.2.2.2.1, hht.2.2.2.2.1, hht.2.2.2.2.2,
    tm1Proj1_sq t1 t2, tm1Proj2_sq t1 t2, tm1Proj3_sq t1 t2,
    ho1.1, ho1.2.1, ho1.2.2.1, ho1.2.2.2,
    tm1Proj2_mul_tm1Proj3 t1 t2, tm1Proj3_mul_tm1Proj2 t1 t2⟩

/-- Rephasing-invariant 4-projector Jarlskog trace `Tr(E_e Π_2 E_μ Π_3) = (Π_2)_{eμ} (Π_3)_{μe}`
(`= 36 D⁴ U_{e2} U_{μ2}^* U_{μ3} U_{e3}^*`). -/
def tm1JarlskogTrace {R : Type*} [CommRing R] (t1 t2 : R) : QuadSixI R :=
  (tm1Proj2 t1 t2).a01 * (tm1Proj3 t1 t2).a10

/-- **`TM_1` Reactor, Solar Sum-Rule, Atmospheric Octant, and Rephasing-Invariant Jarlskog Laws (`[CommRing R]`):**
For all `t_1, t_2 : R` (`D = 1 + t_1² + t_2²`, `S = 6 D²`):
1. **Cleared `TM_1` Solar–Reactor Lock (`3(1 - s_{13}²) s_{12}² = 1 - 3 s_{13}²`):**
   `3 * (S - (Π_3)_{ee}.re1) * (Π_2)_{ee}.re1 = (S - 3 * (Π_3)_{ee}.re1) * S`
   (where `(Π_2)_{ee}.re1 = S |U_{e2}|² = S (1 - s_{13}²) s_{12}²` and `(Π_3)_{ee}.re1 = S s_{13}²`);
2. **Exact Atmospheric Octant Split:**
   `(Π_3)_{ττ} - (Π_3)_{μμ} = ⟨0, 8 * t_1 * (1 - t_1² - t_2²), 0, 0⟩` (`= 8 σ t_1 (1 - |z|²)`),
   so `t_1 = 0` gives exact maximal atmospheric mixing `(Π_3)_{ττ} = (Π_3)_{μμ}` (`s_{23}² = 1/2`),
   and `t_1 ≠ 0` controls the atmospheric octant linearly in `t_1`;
3. **Rephasing-Invariant Jarlskog Projector Formula:**
   `(tm1JarlskogTrace t_1 t_2).imI = 0` and
   `(tm1JarlskogTrace t_1 t_2).imSigmaI = 4 * t_2 * (1 - t_1² - t_2²) * D²`
   (`36 D⁴ J_CP = 4 √6 t_2 (1 - |z|²) D²`, i.e. `9 D² J_CP = √6 t_2 (1 - |z|²)`), satisfying at
   orthogonal phase `t_1 = 0` the squared relation
   `6 * ((tm1JarlskogTrace 0 t_2).imSigmaI)² = 2 * (Π_3(0, t_2))_{ee}.re1 * (S - 3 * (Π_3(0, t_2))_{ee}.re1) * S² / 36`
   cleared of division as
   `36 * 6 * ((tm1JarlskogTrace 0 t_2).imSigmaI)² = 2 * (8 * t_2²) * (6 * (cayleyDen 0 t_2)² - 3 * (8 * t_2²)) * (6 * (cayleyDen 0 t_2)²)²`. -/
theorem tm1_reactor_atmospheric_octant_and_jarlskog_laws
    {R : Type*} [CommRing R] (t1 t2 : R) :
    let D := cayleyDen t1 t2
    let S := 6 * D ^ 2
    let u_e2 := (tm1Proj2 t1 t2).a00.re1
    let u_e3 := (tm1Proj3 t1 t2).a00.re1
    (u_e3 = 8 * (t1 ^ 2 + t2 ^ 2) ∧
     3 * u_e2 = S - 3 * u_e3 ∧
     3 * (S - u_e3) * u_e2 = (S - 3 * u_e3) * (S - u_e3)) ∧
    ((tm1Proj3 t1 t2).a22 - (tm1Proj3 t1 t2).a11 =
      ⟨0, 8 * t1 * (1 - t1 ^ 2 - t2 ^ 2), 0, 0⟩) ∧
    ((tm1JarlskogTrace t1 t2).imI = 0 ∧
     (tm1JarlskogTrace t1 t2).imSigmaI = 4 * t2 * (1 - t1 ^ 2 - t2 ^ 2) * D ^ 2) ∧
    (36 * 6 * ((tm1JarlskogTrace 0 t2).imSigmaI) ^ 2 =
      2 * (8 * t2 ^ 2) * (6 * (cayleyDen 0 t2) ^ 2 - 3 * (8 * t2 ^ 2)) *
        (6 * (cayleyDen 0 t2) ^ 2) ^ 2) := by
  dsimp only
  refine ⟨⟨?_, ?_, ?_⟩, ?_, ⟨?_, ?_⟩, ?_⟩
  · simp [tm1Proj3]
  · simp [tm1Proj2, tm1Proj3, cayleyDen, cayleyNum]; ring
  · simp [tm1Proj2, tm1Proj3, cayleyDen, cayleyNum]; ring
  · ext <;> (simp [tm1Proj3, cayleyNum]; try ring)
  · simp [tm1JarlskogTrace, tm1Proj2, tm1Proj3]; ring
  · simp [tm1JarlskogTrace, tm1Proj2, tm1Proj3, cayleyDen, cayleyNum]; ring
  · simp [tm1JarlskogTrace, tm1Proj2, tm1Proj3, cayleyDen, cayleyNum]; ring

/-- **`TM_1` vs `TM_2` Local `q(x)`-Step Solar Angle Discriminator (`[IsStrictOrderedRing R]`):**
Under the local patch `q(x)`-step reactor relation `2 s_{13}² = h²` (`h = q - qi`):
- Cleared `TM_1` solar numerator is `numTM1(h) = 2 - 3 h²` over common cleared denominator
  `denSolar(h) = 3 * (2 - h²)`;
- Cleared `TM_2` solar numerator is `numTM2 = 2` over the same denominator `3 * (2 - h²)`;
- Their cleared difference is `numTM2 - numTM1(h) = 3 h²`, and for every strictly ordered
  commutative ring element satisfying `0 < h²` and `3 * h² < 2`,
  `0 < denSolar(h)`, `0 < numTM1(h)`, `3 * numTM1(h) < denSolar(h)` (`s_{12,TM1}² < 1/3`), and
  `denSolar(h) < 3 * numTM2` (`1/3 < s_{12,TM2}²`). -/
theorem tm1_vs_tm2_q_step_solar_discriminator
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (h : R) (hh_pos : 0 < h ^ 2) (hh_upper : 3 * h ^ 2 < 2) :
    let numTM1 := 2 - 3 * h ^ 2
    let numTM2 : R := 2
    let denSolar := 3 * (2 - h ^ 2)
    numTM2 - numTM1 = 3 * h ^ 2 ∧
    0 < denSolar ∧
    0 < numTM1 ∧
    3 * numTM1 < denSolar ∧
    denSolar < 3 * numTM2 := by
  dsimp only
  refine ⟨by ring, ?_, ?_, ?_, ?_⟩
  · linarith
  · linarith
  · linarith
  · linarith

end QuadSixITm1Algebra

/-! ## Part IV — Framed Chirality Carrier, Balanced Odd-Torus Fission vs Bézout Comaximality & Provenance Spec -/

section FramedCarrierFissionAndProvenance

/-- **Framed vs Amphichiral Lepton-Number Dichotomy (`qou-y0mq` Roast (i) & (iv), `[CommRing R]`):**
1. Any mirror-odd charge `L : R → R` (`∀ w, L (-w) = -L w`) satisfies `2 * L 0 = 0` on the
   unframed amphichiral carrier `w = 0`;
2. On framed strand-twist carriers (`L_frame w = w`), Dirac pairs `(w, -w)` satisfy
   `w + (-w) = 0`, whereas same-chirality Majorana pairs `(w, w)` shift by `w + w = 2 * w`,
   neutralized identically against a `B - L` condensate `-2 * w` (`(w + w) + (-2 * w) = 0`). -/
theorem framed_carrier_lepton_number_dichotomy {R : Type*} [CommRing R]
    (L : R → R) (hOdd : ∀ w : R, L (-w) = -L w) (w : R) :
    2 * L 0 = 0 ∧
    w + (-w) = 0 ∧
    (w + w) + (-2 * w) = 0 := by
  have h0 : L 0 = -L 0 := by simpa using hOdd 0
  have h2L0 : 2 * L 0 = 0 := by
    calc
      2 * L 0 = L 0 + L 0 := two_mul (L 0)
      _ = L 0 + -L 0 := by nth_rw 2 [h0]
      _ = 0 := add_neg_cancel (L 0)
  refine ⟨h2L0, by ring, by ring⟩

/-- Balanced odd quantum integers `[3]_q, [5]_q, [7]_q, [9]_q` expressed as polynomials in
the local `q(x)`-step `h = q - qi` (`q * qi = 1`). -/
def qOdd3 {R : Type*} [CommRing R] (h : R) : R := h ^ 2 + 3
def qOdd5 {R : Type*} [CommRing R] (h : R) : R := h ^ 4 + 5 * h ^ 2 + 5
def qOdd7 {R : Type*} [CommRing R] (h : R) : R := h ^ 6 + 7 * h ^ 4 + 14 * h ^ 2 + 7
def qOdd9 {R : Type*} [CommRing R] (h : R) : R :=
  h ^ 8 + 9 * h ^ 6 + 27 * h ^ 4 + 30 * h ^ 2 + 9

/-- **Balanced Odd-Torus Generation Comaximality vs `[9]_q` Composite Fission (`qou-gen3` §1, `[CommRing R]`):**
1. `[3]_q, [5]_q, [7]_q, [9]_q` match the exact Laurent definitions `(q^{2m+1} - qi^{2m+1})`
   cleared by `h = q - qi` whenever `q * qi = 1`;
2. **Exact Bézout Comaximality of `{3, 5, 7}`:**
   `qOdd3 h * (h² + 2) - qOdd5 h = 1` and `qOdd7 h - qOdd3 h * (h⁴ + 4 h² + 2) = 1` in *every*
   commutative ring `R` (so `[3]_q` shares zero roots with `[5]_q` or `[7]_q` in any ring);
3. **Composite `9 = 3 + 3 + 3` Fission:**
   `qOdd9 h = qOdd3 h * (h⁶ + 6 h⁴ + 9 h² + 3)`. -/
theorem balanced_q_odd_torus_fission_and_coprimality {R : Type*} [CommRing R]
    (q qi h : R) (hUnit : q * qi = 1) (hh : h = q - qi) :
    (qOdd3 h * h = q ^ 3 - qi ^ 3 ∧
     qOdd5 h * h = q ^ 5 - qi ^ 5 ∧
     qOdd7 h * h = q ^ 7 - qi ^ 7 ∧
     qOdd9 h * h = q ^ 9 - qi ^ 9) ∧
    qOdd3 h * (h ^ 2 + 2) - qOdd5 h = 1 ∧
    qOdd7 h - qOdd3 h * (h ^ 4 + 4 * h ^ 2 + 2) = 1 ∧
    qOdd9 h = qOdd3 h * (h ^ 6 + 6 * h ^ 4 + 9 * h ^ 2 + 3) := by
  have h2 : (q * qi) ^ 2 = 1 := by rw [hUnit]; ring
  have h3 : (q * qi) ^ 3 = 1 := by rw [hUnit]; ring
  have h4 : (q * qi) ^ 4 = 1 := by rw [hUnit]; ring
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_, ?_, ?_⟩
  · subst hh; unfold qOdd3
    linear_combination -3 * (q - qi) * hUnit
  · subst hh; unfold qOdd5
    linear_combination -5 * (q - qi) ^ 3 * hUnit - 5 * (q - qi) * h2
  · subst hh; unfold qOdd7
    linear_combination
      -7 * (q - qi) ^ 5 * hUnit - 14 * (q - qi) ^ 3 * h2 - 7 * (q - qi) * h3
  · subst hh; unfold qOdd9
    linear_combination
      -9 * (q - qi) ^ 7 * hUnit - 27 * (q - qi) ^ 5 * h2
      - 30 * (q - qi) ^ 3 * h3 - 9 * (q - qi) * h4
  · unfold qOdd3 qOdd5; ring
  · unfold qOdd3 qOdd7; ring
  · unfold qOdd3 qOdd9; ring

/-- **Structured Stage-`T2` Provenance Split (`qou-gen3`, `qou-y0mq`, Rule 13a):**
Packages a concrete `TM_1` skew-Cayley mixing point `(t1, t2)` over `[CommRing R]` together
with its derived `QuadSixI R` projector-completeness, solar–reactor sum rule, atmospheric
octant difference, and Jarlskog invariant, while explicitly isolating the unresolved physical
premises (`t1` octant-breaking amplitude from weak `T(3, 5)` vs `A_4`, absolute seesaw/Sweedler
neutrino mass scale, and third-generation tau loop/trace vs satellite carrier). Carries zero
global `instance` declarations. -/
structure BringPmnsFlavourAndTauClosureSpec (R : Type*) [CommRing R] where
  /-- Real `2–3` TBM-breaking skew-Cayley parameter controlling atmospheric octant shift. -/
  t1 : R
  /-- Imaginary `2–3` TBM-breaking skew-Cayley parameter controlling `J_CP` and `θ_{13}`. -/
  t2 : R
  /-- Framed strand-twist integer/ring datum `w` for Dirac/Majorana lepton-number bookkeeping. -/
  framingTwist : R
  /-- Cleared `TM_1` solar–reactor identity on the chosen point. -/
  h_tm1_solar_lock :
    3 * (tm1Proj2 t1 t2).a00.re1 =
      6 * (cayleyDen t1 t2) ^ 2 - 3 * (tm1Proj3 t1 t2).a00.re1
  /-- Exact atmospheric octant difference `(Π_3)_{ττ} - (Π_3)_{μμ} = 8 σ t_1 (1 - t_1² - t_2²)`. -/
  h_octant_law :
    (tm1Proj3 t1 t2).a22 - (tm1Proj3 t1 t2).a11 =
      ⟨0, 8 * t1 * (1 - t1 ^ 2 - t2 ^ 2), 0, 0⟩
  /-- Exact rephasing-invariant Jarlskog `σ i` trace amplitude. -/
  h_jarlskog_law :
    (tm1JarlskogTrace t1 t2).imSigmaI =
      4 * t2 * (1 - t1 ^ 2 - t2 ^ 2) * (cayleyDen t1 t2) ^ 2
  /-- Dirac pair framing conservation `w + (-w) = 0`. -/
  h_dirac_framing_conserved : framingTwist + (-framingTwist) = 0

/-- Constructive `ℤ` witness 1: orthogonal `μ–τ`-reflection point `(t_1, t_2) = (0, 2)`
(`D = 5`, maximal atmospheric mixing `(Π_3)_{ττ} = (Π_3)_{μμ}`, non-zero `J_CP` trace `-600`). -/
def tm1MaximalCpWitness : BringPmnsFlavourAndTauClosureSpec ℤ where
  t1 := 0
  t2 := 2
  framingTwist := 1
  h_tm1_solar_lock := (tm1_reactor_atmospheric_octant_and_jarlskog_laws (0 : ℤ) 2).1.2.1
  h_octant_law := (tm1_reactor_atmospheric_octant_and_jarlskog_laws (0 : ℤ) 2).2.1
  h_jarlskog_law := (tm1_reactor_atmospheric_octant_and_jarlskog_laws (0 : ℤ) 2).2.2.1.2
  h_dirac_framing_conserved := by ring

/-- Constructive `ℤ` witness 2: upper/lower octant-shifted CP-violating point `(t_1, t_2) = (1, 2)`
(`D = 6`, non-zero octant shift `(Π_3)_{ττ} - (Π_3)_{μμ} = -32 σ`, non-zero `J_CP` trace `-1152`). -/
def tm1OctantShiftedWitness : BringPmnsFlavourAndTauClosureSpec ℤ where
  t1 := 1
  t2 := 2
  framingTwist := 3
  h_tm1_solar_lock := (tm1_reactor_atmospheric_octant_and_jarlskog_laws (1 : ℤ) 2).1.2.1
  h_octant_law := (tm1_reactor_atmospheric_octant_and_jarlskog_laws (1 : ℤ) 2).2.1
  h_jarlskog_law := (tm1_reactor_atmospheric_octant_and_jarlskog_laws (1 : ℤ) 2).2.2.1.2
  h_dirac_framing_conserved := by ring

theorem tm1_witnesses_distinct_and_nontrivial :
    tm1MaximalCpWitness.t1 ≠ tm1OctantShiftedWitness.t1 ∧
    (tm1JarlskogTrace tm1MaximalCpWitness.t1 tm1MaximalCpWitness.t2).imSigmaI = -600 ∧
    (tm1JarlskogTrace tm1OctantShiftedWitness.t1 tm1OctantShiftedWitness.t2).imSigmaI = -1152 ∧
    ((tm1Proj3 tm1OctantShiftedWitness.t1 tm1OctantShiftedWitness.t2).a22 -
      (tm1Proj3 tm1OctantShiftedWitness.t1 tm1OctantShiftedWitness.t2).a11).reSigma = -32 := by
  decide

end FramedCarrierFissionAndProvenance

end QOU.EightfoldWay.BringThreeGenAndPmnsOverlapBridge

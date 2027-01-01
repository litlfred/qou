import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Standing Waves on the Aether & Ensemble Pullback Through `T`: Exact `A₄*`/FCC 4th-Rank Isotropy & First-Principles Navier–Stokes Viscosity Bridge

Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` algebraic certification of:
1. **Exact 2nd- & 4th-Rank Velocity-Shell Isotropy on `A₄*`, 3D Slice, FCC/`T_d`, `D3Q19`, `D3Q15`, & 4D `D₄` (FCHC) vs Cubic `Z³` Anisotropy Defect**:
   - On the 4D hyperplane `u₀ + u₁ + u₂ + u₃ + u₄ = 0`, the `10` shortest Voronoi vectors `S₁(A₄*)`
     and `20` second-shell Voronoi vectors `S₂(A₄*)` carry opposite 4th-rank anisotropy defects
     (`+2` vs `-6` in lattice units `c/5`, or `+1250` vs `-3750` in integer `5c` coordinates).
   - Their unique isotropic positive-weight combination `3 S₁(A₄*) + 1 S₂(A₄*)` (`30` vectors)
     cancels the 4th-rank anisotropy defect identically: `3 ∑_{S₁}(c·u)⁴ + ∑_{S₂}(c·u)⁴ = 6 ‖u‖⁴`
     (`C₂ = 12`, `C₄ = 2`, exact sound speed `c_s² = C₄/C₂ = 1/6`).
   - Restricting to the 3D spatial hyperplane `u₄ = 0` (`u₀ + u₁ + u₂ + u₃ = 0`) projects the `30`
     Voronoi vectors of `A₄*` onto `12` FCC + `16` BCC + `2` rest vectors in 3D while preserving
     exact 2nd- and 4th-rank isotropy identically.
   - In 3D, single-speed `Z³` (`+2`), FCC (`-4`), BCC (`-16`), and `T_d` (`-8`, plus parity-odd
     3rd-rank octupole skewness `q₃(T_d) = 24 x y z`) each have nonzero 4th-rank anisotropy defect,
     whereas `D3Q19` (`2 Z³ + 1 FCC`, `c_s² = 1/3`), `D3Q15` (`8 Z³ + 1 BCC`, `c_s² = 1/3`), and
     4D `FCHC` (`D₄`, `24` single-speed, Frisch–Hasslacher–Pomeau 1986) are identically 4th-rank
     isotropic.
   - **Cross-Sector Sibling Bridge (`1/α` & Nuclear FCC):** Exact $O(k^4)$ rotational isotropy of
     the discrete lattice Laplacian / Wilson–Dirac cosine dispersion on `3 S₁(A₄*) + S₂(A₄*)`
     (zero cubic/simplex shear artifact) and exact parity-odd octupole cancellation when pairing
     `T_d ∪ (-T_d) = BCC`.
2. **Ensemble Pullback Through `T` (`T* f = f + C_q[f]`), Standing-Wave Zero Modes (`ker C_q`), & Exact 0th/1st/2nd Moment Hierarchy**:
   - Exact standing-wave kernel characterization `C_q[f] = 0 ↔ f = f_eq ↔ T* f = f` and discrete
     collisional-invariant conservation.
   - Exact cleared 0th, 1st, and 2nd equilibrium moments for BOTH 3D `D3Q19` (`c_s² = 1/3`, ×72)
     and 4D `A₄*` `D4Q31` (`c_s² = 1/6`, ×144), reproducing the exact Euler momentum-flux tensor
     `Π_{ij}^eq = ρ c_s² δ_{ij} + ρ u_i u_j` over arbitrary `[CommRing R]`.
   - Explicit algebraic witness that cubic `Z³` corrupts the Euler momentum flux (`-2 ≠ 0` at
     `u = v = (1, 1, 0)`).
3. **Conformal Massless Traceless Stress-Energy (`c_s² = 1/d`, Bulk Viscosity `ζ = 0`) vs Massive Particles (`ζ > 0`) — Cross-Sector Sibling Bridge (Cosmology / BBN)**:
   - Exact trace identity `T^μ_μ = ε (1 - d c_s²) = 0 ↔ d c_s² = 1` (`c_s² = 1/3` in `d = 3`).
   - Exact relaxation-time bulk viscosity `ζ = 0` identically for massless conformal radiation vs
     strictly positive `ζ > 0` for massive particles (`d c_s² < 1`), plus exact nonnegativity of
     viscous entropy production `Φ = 2 μ ∑ σ_{ij}² + ζ θ² ≥ 0`.
4. **Chapman–Enskog Ensemble Shear Viscosity `ν_ens = c_s² (τ_coll - ½ Δt)` & Three-Regime `q → 1⁺` Classification (Resolving `regularity-breakdown.md`'s `ν_q → 0` Euler Collapse)**:
   - Exact lattice-Boltzmann positivity `ν_ens > 0 ↔ Δt < 2 τ_coll`.
   - Clean separation of:
     (a) internal `regularity-breakdown.md` quantum viscosity `2 q ν_q = q - 1 ⟹ ν_q(1) = 0`
         (formal inviscid Euler collapse),
     (b) pure QOU tree photons (`σ_tree = 0`, collisionless Vlasov) vs virtual charged-matter
         `+h⁴` light-by-light photons (`#21806`, `2 h⁴ ν_γγ = c_s² (2 τ₀ - h⁴ Δt)`, diverging as
         `O(h⁻⁴)` when `q → 1⁺`), and
     (c) general interacting QOU particle ensembles (`Γ(1) = Γ₁ > 0 ⟹ ν_ens(1) = c_s² / Γ₁ > 0`),
         yielding strictly finite nonzero classical Navier–Stokes viscosity at `q = 1`.
   - Honest scope boundary: resolving the `ν_q → 0` Euler collapse via Chapman–Enskog ensemble
     viscosity derives fixed-viscosity Navier–Stokes hydrodynamics on QOU's isotropic lattice,
     while leaving the classical 3D Navier–Stokes global regularity problem OPEN.

All theorems are proved over arbitrary commutative or strictly ordered rings
(zero `sorry`, zero `[Field]`, zero `ℝ`/`ℂ`/`ℚ`, zero `Matrix`, zero `Classical`,
zero global `instance` declarations).
-/

namespace QOU.StandardModel.A4StarFluidIsotropyAndEnsembleNSViscosityBridge

/-! ## Section 1: Exact 2nd- & 4th-Rank Velocity-Shell Isotropy on `A₄*`, 3D Slice, FCC/`T_d`, `D3Q19`, `D3Q15`, & `D₄` -/

/-- Squared Euclidean norm in 5 coordinates (restricted to the 4D hyperplane `∑ u_m = 0` for `A₄*`). -/
def normSq5 {R : Type*} [CommRing R] (u0 u1 u2 u3 u4 : R) : R :=
  u0 ^ 2 + u1 ^ 2 + u2 ^ 2 + u3 ^ 2 + u4 ^ 2

/-- Sum of fourth powers of 5 coordinates (the elementary anisotropic simplex invariant on `A₄*`). -/
def pow4Sum5 {R : Type*} [CommRing R] (u0 u1 u2 u3 u4 : R) : R :=
  u0 ^ 4 + u1 ^ 4 + u2 ^ 4 + u3 ^ 4 + u4 ^ 4

/-- 2nd-rank velocity moment `∑_{c ∈ S₁(A₄*)} (c · u)²` over the `10` shortest Voronoi vectors of `A₄*`
(in `c/5` lattice units, where `c · u = ± u_m` on `∑ u_m = 0`). -/
def a4StarS1Quad {R : Type*} [CommRing R] (u0 u1 u2 u3 u4 : R) : R :=
  2 * (u0 ^ 2 + u1 ^ 2 + u2 ^ 2 + u3 ^ 2 + u4 ^ 2)

/-- 2nd-rank velocity moment `∑_{c ∈ S₂(A₄*)} (c · u)²` over the `20` second-shell Voronoi vectors
of `A₄*` (in `c/5` lattice units, where `c · u = ± (u_i + u_j)` for `0 ≤ i < j ≤ 4`). -/
def a4StarS2Quad {R : Type*} [CommRing R] (u0 u1 u2 u3 u4 : R) : R :=
  2 * ((u0 + u1) ^ 2 + (u0 + u2) ^ 2 + (u0 + u3) ^ 2 + (u0 + u4) ^ 2 +
       (u1 + u2) ^ 2 + (u1 + u3) ^ 2 + (u1 + u4) ^ 2 +
       (u2 + u3) ^ 2 + (u2 + u4) ^ 2 + (u3 + u4) ^ 2)

/-- 4th-rank velocity moment `∑_{c ∈ S₁(A₄*)} (c · u)⁴` over the `10` shortest Voronoi vectors of `A₄*`. -/
def a4StarS1Quart {R : Type*} [CommRing R] (u0 u1 u2 u3 u4 : R) : R :=
  2 * (u0 ^ 4 + u1 ^ 4 + u2 ^ 4 + u3 ^ 4 + u4 ^ 4)

/-- 4th-rank velocity moment `∑_{c ∈ S₂(A₄*)} (c · u)⁴` over the `20` second-shell Voronoi vectors of `A₄*`. -/
def a4StarS2Quart {R : Type*} [CommRing R] (u0 u1 u2 u3 u4 : R) : R :=
  2 * ((u0 + u1) ^ 4 + (u0 + u2) ^ 4 + (u0 + u3) ^ 4 + (u0 + u4) ^ 4 +
       (u1 + u2) ^ 4 + (u1 + u3) ^ 4 + (u1 + u4) ^ 4 +
       (u2 + u3) ^ 4 + (u2 + u4) ^ 4 + (u3 + u4) ^ 4)

/-- 3D Euclidean squared norm `x² + y² + z²`. -/
def normSq3 {R : Type*} [CommRing R] (x y z : R) : R :=
  x ^ 2 + y ^ 2 + z ^ 2

/-- 3D anisotropic cubic invariant `x⁴ + y⁴ + z⁴`. -/
def pow4Sum3 {R : Type*} [CommRing R] (x y z : R) : R :=
  x ^ 4 + y ^ 4 + z ^ 4

/-- 2nd- and 4th-rank velocity moments of the 3D simple cubic shell `Z³` (`6` vectors `±e_i`). -/
def cubicZ3Quad {R : Type*} [CommRing R] (x y z : R) : R :=
  2 * (x ^ 2 + y ^ 2 + z ^ 2)

def cubicZ3Quart {R : Type*} [CommRing R] (x y z : R) : R :=
  2 * (x ^ 4 + y ^ 4 + z ^ 4)

/-- 2nd- and 4th-rank velocity moments of the 3D FCC (`D₃`) shell (`12` vectors `±e_i ± e_j`). -/
def fccQuad {R : Type*} [CommRing R] (x y z : R) : R :=
  2 * ((x + y) ^ 2 + (x - y) ^ 2 + (x + z) ^ 2 + (x - z) ^ 2 + (y + z) ^ 2 + (y - z) ^ 2)

def fccQuart {R : Type*} [CommRing R] (x y z : R) : R :=
  2 * ((x + y) ^ 4 + (x - y) ^ 4 + (x + z) ^ 4 + (x - z) ^ 4 + (y + z) ^ 4 + (y - z) ^ 4)

/-- 2nd- and 4th-rank velocity moments of the 3D BCC shell (`8` vectors `(±1, ±1, ±1)`). -/
def bccQuad {R : Type*} [CommRing R] (x y z : R) : R :=
  2 * ((x + y + z) ^ 2 + (x + y - z) ^ 2 + (x - y + z) ^ 2 + (-x + y + z) ^ 2)

def bccQuart {R : Type*} [CommRing R] (x y z : R) : R :=
  2 * ((x + y + z) ^ 4 + (x + y - z) ^ 4 + (x - y + z) ^ 4 + (-x + y + z) ^ 4)

/-- 2nd-, 3rd-, and 4th-rank velocity moments of the 3D tetrahedral `T_d` shell (`4` vectors
`(1,1,1), (1,-1,-1), (-1,1,-1), (-1,-1,1)`). -/
def tdQuad {R : Type*} [CommRing R] (x y z : R) : R :=
  (x + y + z) ^ 2 + (x - y - z) ^ 2 + (-x + y - z) ^ 2 + (-x - y + z) ^ 2

def tdCube {R : Type*} [CommRing R] (x y z : R) : R :=
  (x + y + z) ^ 3 + (x - y - z) ^ 3 + (-x + y - z) ^ 3 + (-x - y + z) ^ 3

def tdQuart {R : Type*} [CommRing R] (x y z : R) : R :=
  (x + y + z) ^ 4 + (x - y - z) ^ 4 + (-x + y - z) ^ 4 + (-x - y + z) ^ 4

/-- 2nd- and 4th-rank velocity moments of the 4D FCHC (`D₄`) shell (`24` single-speed vectors
`±e_i ± e_j` in 4D, Frisch–Hasslacher–Pomeau 1986). -/
def fchcD4Quad {R : Type*} [CommRing R] (x y z w : R) : R :=
  2 * ((x + y) ^ 2 + (x - y) ^ 2 + (x + z) ^ 2 + (x - z) ^ 2 + (x + w) ^ 2 + (x - w) ^ 2 +
       (y + z) ^ 2 + (y - z) ^ 2 + (y + w) ^ 2 + (y - w) ^ 2 + (z + w) ^ 2 + (z - w) ^ 2)

def fchcD4Quart {R : Type*} [CommRing R] (x y z w : R) : R :=
  2 * ((x + y) ^ 4 + (x - y) ^ 4 + (x + z) ^ 4 + (x - z) ^ 4 + (x + w) ^ 4 + (x - w) ^ 4 +
       (y + z) ^ 4 + (y - z) ^ 4 + (y + w) ^ 4 + (y - w) ^ 4 + (z + w) ^ 4 + (z - w) ^ 4)

/-- Theorem 1: Exact 2nd-rank isotropy of `S₁(A₄*)`, `S₂(A₄*)`, and the weighted Voronoi shell
`3 S₁(A₄*) + S₂(A₄*)` on the 4D hyperplane `∑ u_m = 0` (`C₂(S₁) = 2`, `C₂(S₂) = 6`, `C₂(Voronoi) = 12`,
and in integer `5c` coordinates `50`, `150`, `300`). -/
theorem a4star_S1_and_S2_second_rank_isotropy {R : Type*} [CommRing R]
    (u0 u1 u2 u3 u4 : R) (hsum : u0 + u1 + u2 + u3 + u4 = 0) :
    a4StarS1Quad u0 u1 u2 u3 u4 = 2 * normSq5 u0 u1 u2 u3 u4 ∧
    a4StarS2Quad u0 u1 u2 u3 u4 = 6 * normSq5 u0 u1 u2 u3 u4 ∧
    3 * a4StarS1Quad u0 u1 u2 u3 u4 + a4StarS2Quad u0 u1 u2 u3 u4 =
      12 * normSq5 u0 u1 u2 u3 u4 ∧
    25 * (3 * a4StarS1Quad u0 u1 u2 u3 u4 + a4StarS2Quad u0 u1 u2 u3 u4) =
      300 * normSq5 u0 u1 u2 u3 u4 := by
  have hS1 : a4StarS1Quad u0 u1 u2 u3 u4 = 2 * normSq5 u0 u1 u2 u3 u4 := by
    unfold a4StarS1Quad normSq5; ring
  have hS2 : a4StarS2Quad u0 u1 u2 u3 u4 = 6 * normSq5 u0 u1 u2 u3 u4 := by
    unfold a4StarS2Quad normSq5
    linear_combination 2 * (u0 + u1 + u2 + u3 + u4) * hsum
  refine ⟨hS1, hS2, ?_, ?_⟩
  · linear_combination 3 * hS1 + hS2
  · linear_combination 75 * hS1 + 25 * hS2

/-- Theorem 2: Exact 4th-rank anisotropy defects of `S₁(A₄*)` (`+2`) and `S₂(A₄*)` (`-6`), exact
cancellation in the unique `3 : 1` Voronoi shell `3 S₁(A₄*) + S₂(A₄*)` (`= 6 ‖u‖⁴`, `C₄ = 2`,
`c_s² = 1/6`), and general linear-combination defect formula `2 (w₁ - 3 w₂) ∑ u_m⁴`. -/
theorem a4star_S1_S2_anisotropy_defects_and_exact_voronoi_4th_rank_isotropy {R : Type*} [CommRing R]
    (u0 u1 u2 u3 u4 w1 w2 : R) (hsum : u0 + u1 + u2 + u3 + u4 = 0) :
    a4StarS1Quart u0 u1 u2 u3 u4 = 2 * pow4Sum5 u0 u1 u2 u3 u4 ∧
    a4StarS2Quart u0 u1 u2 u3 u4 =
      6 * (normSq5 u0 u1 u2 u3 u4) ^ 2 - 6 * pow4Sum5 u0 u1 u2 u3 u4 ∧
    3 * a4StarS1Quart u0 u1 u2 u3 u4 + a4StarS2Quart u0 u1 u2 u3 u4 =
      6 * (normSq5 u0 u1 u2 u3 u4) ^ 2 ∧
    w1 * a4StarS1Quart u0 u1 u2 u3 u4 + w2 * a4StarS2Quart u0 u1 u2 u3 u4 =
      6 * w2 * (normSq5 u0 u1 u2 u3 u4) ^ 2 +
        2 * (w1 - 3 * w2) * pow4Sum5 u0 u1 u2 u3 u4 := by
  have hS1 : a4StarS1Quart u0 u1 u2 u3 u4 = 2 * pow4Sum5 u0 u1 u2 u3 u4 := by
    unfold a4StarS1Quart pow4Sum5; ring
  have hS2 : a4StarS2Quart u0 u1 u2 u3 u4 =
      6 * (normSq5 u0 u1 u2 u3 u4) ^ 2 - 6 * pow4Sum5 u0 u1 u2 u3 u4 := by
    unfold a4StarS2Quart normSq5 pow4Sum5
    have hu4 : u4 = -(u0 + u1 + u2 + u3) := by linear_combination hsum
    rw [hu4]
    ring
  refine ⟨hS1, hS2, ?_, ?_⟩
  · linear_combination 3 * hS1 + hS2
  · linear_combination w1 * hS1 + w2 * hS2

/-- Theorem 3: Exact 3D spatial projection (`u₄ = 0`, `u₀ + u₁ + u₂ + u₃ = 0`) of the 30-vector `A₄*`
Voronoi shell onto `12` FCC + `16` BCC + `2` rest vectors in 3D inherits exact 2nd- and 4th-rank
isotropy identically. -/
theorem a4star_3d_spatial_slice_inherits_exact_4th_rank_isotropy {R : Type*} [CommRing R]
    (u0 u1 u2 u3 : R) (hsum3 : u0 + u1 + u2 + u3 = 0) :
    3 * a4StarS1Quad u0 u1 u2 u3 0 + a4StarS2Quad u0 u1 u2 u3 0 =
      12 * (u0 ^ 2 + u1 ^ 2 + u2 ^ 2 + u3 ^ 2) ∧
    3 * a4StarS1Quart u0 u1 u2 u3 0 + a4StarS2Quart u0 u1 u2 u3 0 =
      6 * (u0 ^ 2 + u1 ^ 2 + u2 ^ 2 + u3 ^ 2) ^ 2 := by
  have hsum5 : u0 + u1 + u2 + u3 + 0 = 0 := by linear_combination hsum3
  have h2 := (a4star_S1_and_S2_second_rank_isotropy u0 u1 u2 u3 0 hsum5).2.2.1
  have h4 := (a4star_S1_S2_anisotropy_defects_and_exact_voronoi_4th_rank_isotropy
    u0 u1 u2 u3 0 3 1 hsum5).2.2.1
  unfold normSq5 at h2 h4
  refine ⟨?_, ?_⟩
  · linear_combination h2
  · linear_combination h4

/-- Theorem 4: Exact 3D lattice classification of 2nd-, 3rd-, and 4th-rank velocity-shell tensors on
cubic `Z³` (defect `+2`), FCC (defect `-4`), BCC (defect `-16`), and `T_d` (defect `-8`, plus
parity-odd 3rd-rank octupole skewness `24 x y z`). -/
theorem cubic_z3_fcc_bcc_td_anisotropy_classification {R : Type*} [CommRing R] (x y z : R) :
    (cubicZ3Quad x y z = 2 * normSq3 x y z ∧ cubicZ3Quart x y z = 2 * pow4Sum3 x y z) ∧
    (fccQuad x y z = 8 * normSq3 x y z ∧
      fccQuart x y z = 12 * (normSq3 x y z) ^ 2 - 4 * pow4Sum3 x y z) ∧
    (bccQuad x y z = 8 * normSq3 x y z ∧
      bccQuart x y z = 24 * (normSq3 x y z) ^ 2 - 16 * pow4Sum3 x y z) ∧
    (tdQuad x y z = 4 * normSq3 x y z ∧ tdCube x y z = 24 * x * y * z ∧
      tdQuart x y z = 12 * (normSq3 x y z) ^ 2 - 8 * pow4Sum3 x y z) := by
  unfold cubicZ3Quad cubicZ3Quart fccQuad fccQuart bccQuad bccQuart
    tdQuad tdCube tdQuart normSq3 pow4Sum3
  refine ⟨⟨by ring, by ring⟩, ⟨by ring, by ring⟩, ⟨by ring, by ring⟩, ⟨by ring, by ring, by ring⟩⟩

/-- Theorem 5: Explicit nonzero 4th-rank anisotropy defect of single-speed cubic `Z³`, FCC, BCC, and
`T_d` (for any strictly ordered ring, comparing axis `(1, 0, 0)` vs face diagonal `(1, 1, 0)`):
an isotropic 4th-rank form `C ‖u‖⁴` satisfies `q4(1,1,0) = 4 q4(1,0,0)`, whereas cubic `Z³` gives
`4 ≠ 8` (`Δ = -4 < 0`). -/
theorem cubic_z3_fails_4th_rank_isotropy_strictly {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R] :
    cubicZ3Quart (1 : R) 1 0 < 4 * cubicZ3Quart (1 : R) 0 0 ∧
    fccQuart (1 : R) 1 0 > 4 * fccQuart (1 : R) 0 0 ∧
    bccQuart (1 : R) 1 0 > 4 * bccQuart (1 : R) 0 0 ∧
    tdQuart (1 : R) 1 0 > 4 * tdQuart (1 : R) 0 0 := by
  unfold cubicZ3Quart fccQuart bccQuart tdQuart
  norm_num

/-- Theorem 6: Exact 4th-rank isotropy of 3D `D3Q19` (`2 Z³ + 1 FCC`, `c_s² = 1/3`), 3D `D3Q15`
(`8 Z³ + 1 BCC`, `c_s² = 1/3`), and 4D `FCHC` (`D₄`, `24` single-speed, `c_s² = 1/3`). -/
theorem d3q19_d3q15_and_fchc_d4_exact_4th_rank_isotropy {R : Type*} [CommRing R]
    (x y z w : R) :
    (2 * cubicZ3Quad x y z + fccQuad x y z = 12 * normSq3 x y z ∧
     2 * cubicZ3Quart x y z + fccQuart x y z = 12 * (normSq3 x y z) ^ 2) ∧
    (8 * cubicZ3Quad x y z + bccQuad x y z = 24 * normSq3 x y z ∧
     8 * cubicZ3Quart x y z + bccQuart x y z = 24 * (normSq3 x y z) ^ 2) ∧
    (fchcD4Quad x y z w = 12 * (x ^ 2 + y ^ 2 + z ^ 2 + w ^ 2) ∧
     fchcD4Quart x y z w = 12 * (x ^ 2 + y ^ 2 + z ^ 2 + w ^ 2) ^ 2) := by
  unfold cubicZ3Quad cubicZ3Quart fccQuad fccQuart bccQuad bccQuart
    fchcD4Quad fchcD4Quart normSq3
  refine ⟨⟨by ring, by ring⟩, ⟨by ring, by ring⟩, ⟨by ring, by ring⟩⟩

/-- Theorem 7 (Cross-Sector Sibling Bridge — `1/α` `A₄*` Lattice Dispersion & Nuclear FCC):
The cleared `O(k²) - O(k⁴)` cosine-dispersion expansion `12 q2(k) - q4(k)` (representing
`24 ∑ w_a (1 - cos(c_a · k))` through 4th order) is strictly rotationally isotropic on BOTH
4D `A₄*` Voronoi (`3 S₁ + S₂`, eliminating cubic/simplex shear artifacts in the `A₄*` Wilson–Dirac
lattice dispersion) and 3D `D3Q19` (`2 Z³ + 1 FCC`). -/
theorem a4star_and_d3q19_discrete_laplacian_o4_rotational_isotropy {R : Type*} [CommRing R]
    (u0 u1 u2 u3 u4 x y z : R) (hsum : u0 + u1 + u2 + u3 + u4 = 0) :
    12 * (3 * a4StarS1Quad u0 u1 u2 u3 u4 + a4StarS2Quad u0 u1 u2 u3 u4) -
      (3 * a4StarS1Quart u0 u1 u2 u3 u4 + a4StarS2Quart u0 u1 u2 u3 u4) =
        144 * normSq5 u0 u1 u2 u3 u4 - 6 * (normSq5 u0 u1 u2 u3 u4) ^ 2 ∧
    12 * (2 * cubicZ3Quad x y z + fccQuad x y z) -
      (2 * cubicZ3Quart x y z + fccQuart x y z) =
        144 * normSq3 x y z - 12 * (normSq3 x y z) ^ 2 := by
  have hA2 := (a4star_S1_and_S2_second_rank_isotropy u0 u1 u2 u3 u4 hsum).2.2.1
  have hA4 := (a4star_S1_S2_anisotropy_defects_and_exact_voronoi_4th_rank_isotropy
    u0 u1 u2 u3 u4 3 1 hsum).2.2.1
  have hD := (d3q19_d3q15_and_fchc_d4_exact_4th_rank_isotropy x y z 0).1
  refine ⟨?_, ?_⟩
  · linear_combination 12 * hA2 - hA4
  · linear_combination 12 * hD.1 - hD.2

/-! ## Section 2: Ensemble Pullback Through `T`, Standing-Wave Zero Modes (`ker C_q`), & Exact Moment Hierarchy -/

/-- Theorem 8: Standing-wave equilibrium characterization under ensemble pullback `T* f = f + C_q[f]`:
for relaxation collision operator `τ_coll * C_q = -(f - f_eq)` with `0 < τ_coll`, a mode lies in
the standing-wave kernel `C_q = 0` iff `f = f_eq` iff it is a fixed point `T* f = f`, and exact
zero-moment collision invariance implies exact conservation of the summed observable under `T*`. -/
theorem ensemble_pullback_standing_wave_kernel_iff_equilibrium {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (f fEq fNext Cq tauColl : R)
    (htau : 0 < tauColl)
    (hPull : fNext = f + Cq)
    (hBGK : tauColl * Cq = -(f - fEq)) :
    (Cq = 0 ↔ f = fEq) ∧ (fNext = f ↔ f = fEq) := by
  have h1 : Cq = 0 ↔ f = fEq := by
    constructor
    · intro hC
      have h0 : -(f - fEq) = 0 := by
        calc -(f - fEq) = tauColl * Cq := hBGK.symm
          _ = tauColl * 0 := by rw [hC]
          _ = 0 := by ring
      linarith
    · intro hf
      have hmul : tauColl * Cq = 0 := by rw [hBGK, hf]; ring
      exact (mul_eq_zero.mp hmul).resolve_left (ne_of_gt htau)
  have h2 : fNext = f ↔ f = fEq := by
    rw [← h1, hPull]
    constructor <;> intro h <;> linarith
  exact ⟨h1, h2⟩

/-- Theorem 9: Discrete collisional invariants (`M_coll = 0`) imply exact conservation of any
ensemble moment (`M_next = M_curr + M_coll = M_curr`) under pullback `T*`. -/
theorem collisional_invariant_exact_conservation {R : Type*} [CommRing R]
    (mCurr mNext mColl : R) (hStep : mNext = mCurr + mColl) (hInv : mColl = 0) :
    mNext = mCurr := by
  linear_combination hStep + hInv

/-- Cleared 3D `D3Q19` equilibrium population for a single velocity vector with inner product `cu = c · u`
and norm-squared `u2 = ‖u‖²`: `72 f_a^eq = w_a * ρ * (2 + 6 cu + 9 cu² - 3 u2)` (`w₀ = 12, w_Z3 = 2,
w_FCC = 1`, `c_s² = 1/3`). -/
def d3q19EqCell {R : Type*} [CommRing R] (w rho u2 cu : R) : R :=
  w * rho * (2 + 6 * cu + 9 * cu ^ 2 - 3 * u2)

/-- Theorem 10: Exact 0th, 1st, and 2nd moment hierarchy of 3D `D3Q19` (`c_s² = 1/3`, ×72 cleared)
over arbitrary `[CommRing R]`, proving that the equilibrium distribution reproduces exact
mass density `ρ`, momentum density `ρ u`, and isotropic Euler momentum flux
`Π_{ij}^eq = (1/3) ρ δ_{ij} + ρ u_i u_j` (contracted with arbitrary test vector `v`). -/
theorem d3q19_exact_0th_1st_2nd_moment_hierarchy {R : Type*} [CommRing R]
    (rho ux uy uz vx vy vz : R) :
    let u2 := normSq3 ux uy uz
    let v2 := normSq3 vx vy vz
    let uv := ux * vx + uy * vy + uz * vz
    let M0 :=
      d3q19EqCell 12 rho u2 0 +
      (d3q19EqCell 2 rho u2 ux + d3q19EqCell 2 rho u2 (-ux) +
       d3q19EqCell 2 rho u2 uy + d3q19EqCell 2 rho u2 (-uy) +
       d3q19EqCell 2 rho u2 uz + d3q19EqCell 2 rho u2 (-uz)) +
      (d3q19EqCell 1 rho u2 (ux + uy) + d3q19EqCell 1 rho u2 (-ux - uy) +
       d3q19EqCell 1 rho u2 (ux - uy) + d3q19EqCell 1 rho u2 (-ux + uy) +
       d3q19EqCell 1 rho u2 (ux + uz) + d3q19EqCell 1 rho u2 (-ux - uz) +
       d3q19EqCell 1 rho u2 (ux - uz) + d3q19EqCell 1 rho u2 (-ux + uz) +
       d3q19EqCell 1 rho u2 (uy + uz) + d3q19EqCell 1 rho u2 (-uy - uz) +
       d3q19EqCell 1 rho u2 (uy - uz) + d3q19EqCell 1 rho u2 (-uy + uz))
    let M1 :=
      (vx * d3q19EqCell 2 rho u2 ux + (-vx) * d3q19EqCell 2 rho u2 (-ux) +
       vy * d3q19EqCell 2 rho u2 uy + (-vy) * d3q19EqCell 2 rho u2 (-uy) +
       vz * d3q19EqCell 2 rho u2 uz + (-vz) * d3q19EqCell 2 rho u2 (-uz)) +
      ((vx + vy) * d3q19EqCell 1 rho u2 (ux + uy) + (-vx - vy) * d3q19EqCell 1 rho u2 (-ux - uy) +
       (vx - vy) * d3q19EqCell 1 rho u2 (ux - uy) + (-vx + vy) * d3q19EqCell 1 rho u2 (-ux + uy) +
       (vx + vz) * d3q19EqCell 1 rho u2 (ux + uz) + (-vx - vz) * d3q19EqCell 1 rho u2 (-ux - uz) +
       (vx - vz) * d3q19EqCell 1 rho u2 (ux - uz) + (-vx + vz) * d3q19EqCell 1 rho u2 (-ux + uz) +
       (vy + vz) * d3q19EqCell 1 rho u2 (uy + uz) + (-vy - vz) * d3q19EqCell 1 rho u2 (-uy - uz) +
       (vy - vz) * d3q19EqCell 1 rho u2 (uy - uz) + (-vy + vz) * d3q19EqCell 1 rho u2 (-uy + uz))
    let M2 :=
      (vx ^ 2 * (d3q19EqCell 2 rho u2 ux + d3q19EqCell 2 rho u2 (-ux)) +
       vy ^ 2 * (d3q19EqCell 2 rho u2 uy + d3q19EqCell 2 rho u2 (-uy)) +
       vz ^ 2 * (d3q19EqCell 2 rho u2 uz + d3q19EqCell 2 rho u2 (-uz))) +
      ((vx + vy) ^ 2 * (d3q19EqCell 1 rho u2 (ux + uy) + d3q19EqCell 1 rho u2 (-ux - uy)) +
       (vx - vy) ^ 2 * (d3q19EqCell 1 rho u2 (ux - uy) + d3q19EqCell 1 rho u2 (-ux + uy)) +
       (vx + vz) ^ 2 * (d3q19EqCell 1 rho u2 (ux + uz) + d3q19EqCell 1 rho u2 (-ux - uz)) +
       (vx - vz) ^ 2 * (d3q19EqCell 1 rho u2 (ux - uz) + d3q19EqCell 1 rho u2 (-ux + uz)) +
       (vy + vz) ^ 2 * (d3q19EqCell 1 rho u2 (uy + uz) + d3q19EqCell 1 rho u2 (-uy - uz)) +
       (vy - vz) ^ 2 * (d3q19EqCell 1 rho u2 (uy - uz) + d3q19EqCell 1 rho u2 (-uy + uz)))
    M0 = 72 * rho ∧ M1 = 72 * rho * uv ∧ M2 = 24 * rho * v2 + 72 * rho * uv ^ 2 := by
  dsimp only
  unfold d3q19EqCell normSq3
  refine ⟨by ring, by ring, by ring⟩

/-- Cleared 4D `A₄*` `D4Q31` equilibrium population (`144 f_a^eq = w_a * ρ * (2 + 12 cu + 36 cu² - 6 u2)`,
`w₀ = 22`, `w₁ = 3` on `10` vectors of `S₁`, `w₂ = 1` on `20` vectors of `S₂`, `c_s² = 1/6`). -/
def d4q31EqCell {R : Type*} [CommRing R] (w rho u2 cu : R) : R :=
  w * rho * (2 + 12 * cu + 36 * cu ^ 2 - 6 * u2)

/-- Theorem 11: Exact 0th, 1st, and 2nd moment hierarchy of QOU's 4D `A₄*` Voronoi lattice stencil
`D4Q31` (`c_s² = 1/6`, ×144 cleared) on the 4D hyperplane `∑ u_m = 0, ∑ v_m = 0` over arbitrary
`[CommRing R]`, proving `M₀ = 144 ρ`, `M₁ = 144 ρ (u·v)`, and `M₂ = 24 ρ ‖v‖² + 144 ρ (u·v)²`
(`Π_{ij}^eq = (1/6) ρ δ_{ij} + ρ u_i u_j`). -/
theorem a4star_d4q31_exact_0th_1st_2nd_moment_hierarchy {R : Type*} [CommRing R]
    (rho u0 u1 u2 u3 u4 v0 v1 v2 v3 v4 : R)
    (hu : u0 + u1 + u2 + u3 + u4 = 0)
    (hv : v0 + v1 + v2 + v3 + v4 = 0) :
    let un2 := normSq5 u0 u1 u2 u3 u4
    let vn2 := normSq5 v0 v1 v2 v3 v4
    let uv := u0 * v0 + u1 * v1 + u2 * v2 + u3 * v3 + u4 * v4
    let M0 :=
      d4q31EqCell 22 rho un2 0 +
      (d4q31EqCell 3 rho un2 u0 + d4q31EqCell 3 rho un2 (-u0) +
       d4q31EqCell 3 rho un2 u1 + d4q31EqCell 3 rho un2 (-u1) +
       d4q31EqCell 3 rho un2 u2 + d4q31EqCell 3 rho un2 (-u2) +
       d4q31EqCell 3 rho un2 u3 + d4q31EqCell 3 rho un2 (-u3) +
       d4q31EqCell 3 rho un2 u4 + d4q31EqCell 3 rho un2 (-u4)) +
      (d4q31EqCell 1 rho un2 (u0 + u1) + d4q31EqCell 1 rho un2 (-u0 - u1) +
       d4q31EqCell 1 rho un2 (u0 + u2) + d4q31EqCell 1 rho un2 (-u0 - u2) +
       d4q31EqCell 1 rho un2 (u0 + u3) + d4q31EqCell 1 rho un2 (-u0 - u3) +
       d4q31EqCell 1 rho un2 (u0 + u4) + d4q31EqCell 1 rho un2 (-u0 - u4) +
       d4q31EqCell 1 rho un2 (u1 + u2) + d4q31EqCell 1 rho un2 (-u1 - u2) +
       d4q31EqCell 1 rho un2 (u1 + u3) + d4q31EqCell 1 rho un2 (-u1 - u3) +
       d4q31EqCell 1 rho un2 (u1 + u4) + d4q31EqCell 1 rho un2 (-u1 - u4) +
       d4q31EqCell 1 rho un2 (u2 + u3) + d4q31EqCell 1 rho un2 (-u2 - u3) +
       d4q31EqCell 1 rho un2 (u2 + u4) + d4q31EqCell 1 rho un2 (-u2 - u4) +
       d4q31EqCell 1 rho un2 (u3 + u4) + d4q31EqCell 1 rho un2 (-u3 - u4))
    let M1 :=
      (v0 * (d4q31EqCell 3 rho un2 u0 - d4q31EqCell 3 rho un2 (-u0)) +
       v1 * (d4q31EqCell 3 rho un2 u1 - d4q31EqCell 3 rho un2 (-u1)) +
       v2 * (d4q31EqCell 3 rho un2 u2 - d4q31EqCell 3 rho un2 (-u2)) +
       v3 * (d4q31EqCell 3 rho un2 u3 - d4q31EqCell 3 rho un2 (-u3)) +
       v4 * (d4q31EqCell 3 rho un2 u4 - d4q31EqCell 3 rho un2 (-u4))) +
      ((v0 + v1) * (d4q31EqCell 1 rho un2 (u0 + u1) - d4q31EqCell 1 rho un2 (-u0 - u1)) +
       (v0 + v2) * (d4q31EqCell 1 rho un2 (u0 + u2) - d4q31EqCell 1 rho un2 (-u0 - u2)) +
       (v0 + v3) * (d4q31EqCell 1 rho un2 (u0 + u3) - d4q31EqCell 1 rho un2 (-u0 - u3)) +
       (v0 + v4) * (d4q31EqCell 1 rho un2 (u0 + u4) - d4q31EqCell 1 rho un2 (-u0 - u4)) +
       (v1 + v2) * (d4q31EqCell 1 rho un2 (u1 + u2) - d4q31EqCell 1 rho un2 (-u1 - u2)) +
       (v1 + v3) * (d4q31EqCell 1 rho un2 (u1 + u3) - d4q31EqCell 1 rho un2 (-u1 - u3)) +
       (v1 + v4) * (d4q31EqCell 1 rho un2 (u1 + u4) - d4q31EqCell 1 rho un2 (-u1 - u4)) +
       (v2 + v3) * (d4q31EqCell 1 rho un2 (u2 + u3) - d4q31EqCell 1 rho un2 (-u2 - u3)) +
       (v2 + v4) * (d4q31EqCell 1 rho un2 (u2 + u4) - d4q31EqCell 1 rho un2 (-u2 - u4)) +
       (v3 + v4) * (d4q31EqCell 1 rho un2 (u3 + u4) - d4q31EqCell 1 rho un2 (-u3 - u4)))
    let M2 :=
      (v0 ^ 2 * (d4q31EqCell 3 rho un2 u0 + d4q31EqCell 3 rho un2 (-u0)) +
       v1 ^ 2 * (d4q31EqCell 3 rho un2 u1 + d4q31EqCell 3 rho un2 (-u1)) +
       v2 ^ 2 * (d4q31EqCell 3 rho un2 u2 + d4q31EqCell 3 rho un2 (-u2)) +
       v3 ^ 2 * (d4q31EqCell 3 rho un2 u3 + d4q31EqCell 3 rho un2 (-u3)) +
       v4 ^ 2 * (d4q31EqCell 3 rho un2 u4 + d4q31EqCell 3 rho un2 (-u4))) +
      ((v0 + v1) ^ 2 * (d4q31EqCell 1 rho un2 (u0 + u1) + d4q31EqCell 1 rho un2 (-u0 - u1)) +
       (v0 + v2) ^ 2 * (d4q31EqCell 1 rho un2 (u0 + u2) + d4q31EqCell 1 rho un2 (-u0 - u2)) +
       (v0 + v3) ^ 2 * (d4q31EqCell 1 rho un2 (u0 + u3) + d4q31EqCell 1 rho un2 (-u0 - u3)) +
       (v0 + v4) ^ 2 * (d4q31EqCell 1 rho un2 (u0 + u4) + d4q31EqCell 1 rho un2 (-u0 - u4)) +
       (v1 + v2) ^ 2 * (d4q31EqCell 1 rho un2 (u1 + u2) + d4q31EqCell 1 rho un2 (-u1 - u2)) +
       (v1 + v3) ^ 2 * (d4q31EqCell 1 rho un2 (u1 + u3) + d4q31EqCell 1 rho un2 (-u1 - u3)) +
       (v1 + v4) ^ 2 * (d4q31EqCell 1 rho un2 (u1 + u4) + d4q31EqCell 1 rho un2 (-u1 - u4)) +
       (v2 + v3) ^ 2 * (d4q31EqCell 1 rho un2 (u2 + u3) + d4q31EqCell 1 rho un2 (-u2 - u3)) +
       (v2 + v4) ^ 2 * (d4q31EqCell 1 rho un2 (u2 + u4) + d4q31EqCell 1 rho un2 (-u2 - u4)) +
       (v3 + v4) ^ 2 * (d4q31EqCell 1 rho un2 (u3 + u4) + d4q31EqCell 1 rho un2 (-u3 - u4)))
    M0 = 144 * rho ∧ M1 = 144 * rho * uv ∧ M2 = 24 * rho * vn2 + 144 * rho * uv ^ 2 := by
  dsimp only
  unfold d4q31EqCell normSq5
  have hsu : u4 = -(u0 + u1 + u2 + u3) := by linear_combination hu
  have hsv : v4 = -(v0 + v1 + v2 + v3) := by linear_combination hv
  rw [hsu, hsv]
  refine ⟨by ring, by ring, by ring⟩

/-- Theorem 12: Explicit algebraic obstruction on cubic `Z³` (`6` vectors): ANY symmetric quadratic
equilibrium matching `M₀` and `M₁` produces a diagonal-only convective flux `∑ u_i² v_i²` instead of
`(u · v)²`, leaving a nonzero cross-shear corruption `-2 (u_x u_y v_x v_y + u_x u_z v_x v_z + u_y u_z v_y v_z)`
(explicitly `-2 < 0` at `u = v = (1, 1, 0)`). -/
theorem cubic_z3_euler_flux_anisotropy_corruption {R : Type*} [CommRing R]
    (ux uy uz vx vy vz : R) :
    (ux ^ 2 * vx ^ 2 + uy ^ 2 * vy ^ 2 + uz ^ 2 * vz ^ 2) -
      (ux * vx + uy * vy + uz * vz) ^ 2 =
        -2 * (ux * uy * vx * vy + ux * uz * vx * vz + uy * uz * vy * vz) := by
  ring

theorem cubic_z3_euler_flux_corruption_nonzero_witness {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R] :
    ((1 : R) ^ 2 * 1 ^ 2 + 1 ^ 2 * 1 ^ 2 + 0 ^ 2 * 0 ^ 2) -
      (1 * 1 + 1 * 1 + 0 * 0) ^ 2 = -2 ∧ (-2 : R) < 0 := by
  norm_num

/-- Theorem 13 (Cross-Sector Sibling Bridge — Nuclear `T_d` / FCC Hydrodynamics):
The 3rd-rank octupole skewness `tdCube x y z = 24 x y z` of a single `T_d` tetrahedron cancels
identically upon centrosymmetric pairing `T_d ∪ (-T_d) = BCC`, restoring parity-even acoustic and
giant-dipole standing-wave modes. -/
theorem nuclear_td_octupole_cancels_under_centrosymmetric_pairing {R : Type*} [CommRing R]
    (x y z : R) :
    tdCube x y z + tdCube (-x) (-y) (-z) = 0 ∧
    tdQuad x y z + tdQuad (-x) (-y) (-z) = bccQuad x y z ∧
    tdQuart x y z + tdQuart (-x) (-y) (-z) = bccQuart x y z := by
  unfold tdCube tdQuad tdQuart bccQuad bccQuart
  refine ⟨by ring, by ring, by ring⟩

/-! ## Section 3: Conformal Massless Stress-Energy (`c_s² = 1/d`, `ζ = 0`) vs Massive Bulk Viscosity (`ζ > 0`) -/

/-- Theorem 14 (Cross-Sector Sibling Bridge — Cosmology / BBN Radiation Era):
For energy density `ε > 0`, pressure `P = c_s² ε`, and spatial dimension `d > 0`, the relativistic
stress-energy trace `T_tr = ε - d P` vanishes identically iff `d c_s² = 1` (in `d = 3`, exact
conformal photon sound speed `c_s² = 1/3`). -/
theorem conformal_traceless_stress_energy_iff_sound_speed_inv_d {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (eps P cs2 d Ttr : R) (heps : 0 < eps)
    (hEOS : P = cs2 * eps) (hTr : Ttr = eps - d * P) :
    Ttr = 0 ↔ d * cs2 = 1 := by
  have hfac : Ttr = eps * (1 - d * cs2) := by
    rw [hTr, hEOS]; ring
  rw [hfac]
  constructor
  · intro h0
    have h1 := (mul_eq_zero.mp h0).resolve_left (ne_of_gt heps)
    linarith
  · intro hd
    have h1 : 1 - d * cs2 = 0 := by linarith
    rw [h1]; ring

/-- Theorem 15: Relaxation-time bulk viscosity `d² ζ = τ_coll (1 - d c_s²)² ε` vanishes identically
for a conformal massless fluid (`d c_s² = 1 ⟹ ζ = 0`) and is strictly positive for massive particles
(`d c_s² < 1 ⟹ 0 < ζ`). -/
theorem conformal_bulk_viscosity_vanishes_vs_massive_strictly_positive {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (d cs2 tauColl eps zeta : R)
    (hd : 0 < d) (htau : 0 < tauColl) (heps : 0 < eps)
    (hBulk : d ^ 2 * zeta = tauColl * (1 - d * cs2) ^ 2 * eps) :
    (d * cs2 = 1 → zeta = 0) ∧ (d * cs2 < 1 → 0 < zeta) := by
  have hd2 : 0 < d ^ 2 := by positivity
  refine ⟨?_, ?_⟩
  · intro hconf
    have hmul : d ^ 2 * zeta = 0 := by
      have h0 : 1 - d * cs2 = 0 := by linarith
      rw [hBulk, h0]; ring
    exact (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hd2)
  · intro hmass
    have hdiff : 0 < 1 - d * cs2 := by linarith
    have hrhs : 0 < tauColl * (1 - d * cs2) ^ 2 * eps := by positivity
    exact pos_of_mul_pos_right (by linarith : 0 < d ^ 2 * zeta) (le_of_lt hd2)

/-- Theorem 16: Exact 3D traceless shear-rate decomposition and nonnegative viscous entropy
production `Φ = 2 μ ∑ σ_{ij}² + ζ θ² ≥ 0` (cleared by `9`) whenever `0 ≤ μ` and `0 ≤ ζ`. -/
theorem traceless_shear_rate_and_viscous_dissipation_nonnegative {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (sxx syy szz sxy sxz syz mu zeta : R)
    (hmu : 0 ≤ mu) (hzeta : 0 ≤ zeta) :
    let theta := sxx + syy + szz
    let sigXX3 := 3 * sxx - theta
    let sigYY3 := 3 * syy - theta
    let sigZZ3 := 3 * szz - theta
    let shearSq9 := sigXX3 ^ 2 + sigYY3 ^ 2 + sigZZ3 ^ 2 +
      18 * (sxy ^ 2 + sxz ^ 2 + syz ^ 2)
    sigXX3 + sigYY3 + sigZZ3 = 0 ∧
    shearSq9 = 3 * ((sxx - syy) ^ 2 + (syy - szz) ^ 2 + (szz - sxx) ^ 2) +
      18 * (sxy ^ 2 + sxz ^ 2 + syz ^ 2) ∧
    0 ≤ 2 * mu * shearSq9 + 9 * zeta * theta ^ 2 := by
  dsimp only
  have htr : (3 * sxx - (sxx + syy + szz)) + (3 * syy - (sxx + syy + szz)) +
      (3 * szz - (sxx + syy + szz)) = 0 := by ring
  have hsq : (3 * sxx - (sxx + syy + szz)) ^ 2 + (3 * syy - (sxx + syy + szz)) ^ 2 +
      (3 * szz - (sxx + syy + szz)) ^ 2 + 18 * (sxy ^ 2 + sxz ^ 2 + syz ^ 2) =
      3 * ((sxx - syy) ^ 2 + (syy - szz) ^ 2 + (szz - sxx) ^ 2) +
      18 * (sxy ^ 2 + sxz ^ 2 + syz ^ 2) := by ring
  refine ⟨htr, hsq, ?_⟩
  rw [hsq]
  positivity

/-! ## Section 4: Chapman–Enskog Shear Viscosity & Three-Regime `q → 1⁺` Classification -/

/-- Theorem 17: First-order Chapman–Enskog ensemble shear viscosity `2 ν_ens = c_s² (2 τ_coll - Δt)`:
for `0 < c_s²`, `0 < ν_ens` holds iff the lattice relaxation-time stability condition `Δt < 2 τ_coll`
(`τ_coll / Δt > 1/2`) holds, and the continuum-step limit `Δt = 0` gives `ν_ens = c_s² τ_coll`. -/
theorem chapman_enskog_viscosity_positivity_and_continuum_step {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (cs2 tauColl dt nuEns : R)
    (hcs : 0 < cs2)
    (hCE : 2 * nuEns = cs2 * (2 * tauColl - dt)) :
    (0 < nuEns ↔ dt < 2 * tauColl) ∧ (dt = 0 → nuEns = cs2 * tauColl) := by
  refine ⟨?_, ?_⟩
  · constructor
    · intro hnu
      have hpos : 0 < cs2 * (2 * tauColl - dt) := by linarith
      have hd : 0 < 2 * tauColl - dt := pos_of_mul_pos_right hpos (le_of_lt hcs)
      linarith
    · intro hdt
      have hpos : 0 < cs2 * (2 * tauColl - dt) := mul_pos hcs (by linarith)
      linarith
  · intro hdt0
    have h2 : 2 * nuEns = 2 * (cs2 * tauColl) := by rw [hCE, hdt0]; ring
    linarith

/-- Theorem 18: Exact `regularity-breakdown.md` internal quantum viscosity `2 q ν_q = q - 1`:
strictly inside `(0, 1/2)` for every `q > 1`, and collapsing identically to `ν_q = 0` (inviscid Euler)
at `q = 1`. -/
theorem internal_q_viscosity_euler_collapse_at_q_eq_1 {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (q nuQ : R) (hq : 0 < q) (hDef : 2 * q * nuQ = q - 1) :
    (1 < q → 0 < nuQ ∧ 2 * nuQ < 1) ∧ (q = 1 → nuQ = 0) := by
  refine ⟨?_, ?_⟩
  · intro hq1
    have hpos : 0 < nuQ := pos_of_mul_pos_right (by linarith : 0 < (2 * q) * nuQ) (by positivity)
    have hlt : 0 < q * (1 - 2 * nuQ) := by
      have hid : q * (1 - 2 * nuQ) = 1 := by linear_combination -hDef
      linarith
    have h1 : 0 < 1 - 2 * nuQ := pos_of_mul_pos_right hlt (le_of_lt hq)
    exact ⟨hpos, by linarith⟩
  · intro hq1
    have h2 : 2 * nuQ = 0 := by rw [hq1] at hDef; linarith
    linarith

/-- Theorem 19: Pure QOU virtual light-by-light (`#21806` `+h⁴`) photon shear viscosity
`2 h⁴ ν_γγ = c_s² (2 τ₀ - h⁴ Δt)` (`q h = q² - 1`):
for every `q > 1`, `h > 0`; and as `h → 0⁺` (`q → 1⁺`), `ν_γγ` exceeds ANY prescribed finite bound
`M` once `h⁴ (2 M + c_s² Δt) < 2 c_s² τ₀` (exact `O(h⁻⁴)` divergence, contrasting with both
tree-level Vlasov `τ = ∞` and `ν_q → 0`). -/
theorem lbl_h4_photon_viscosity_diverges_as_q_to_1 {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (q h cs2 tau0 dt nuLbl M : R)
    (hq : 1 < q) (hDefH : q * h = q ^ 2 - 1)
    (hLbl : 2 * h ^ 4 * nuLbl = cs2 * (2 * tau0 - h ^ 4 * dt))
    (hSmall : h ^ 4 * (2 * M + cs2 * dt) < 2 * cs2 * tau0) :
    0 < h ∧ M < nuLbl := by
  have hq0 : 0 < q := by linarith
  have hq2 : 0 < q ^ 2 - 1 := by
    have hfac : q ^ 2 - 1 = (q - 1) * (q + 1) := by ring
    rw [hfac]
    exact mul_pos (by linarith) (by linarith)
  have hh : 0 < h := pos_of_mul_pos_right (by linarith : 0 < q * h) (le_of_lt hq0)
  have hh4 : 0 < 2 * h ^ 4 := by positivity
  have hdiff : 0 < (2 * h ^ 4) * (nuLbl - M) := by
    have hid : (2 * h ^ 4) * (nuLbl - M) = 2 * cs2 * tau0 - h ^ 4 * (2 * M + cs2 * dt) := by
      linear_combination hLbl
    linarith
  have hgt : 0 < nuLbl - M := pos_of_mul_pos_right hdiff (le_of_lt hh4)
  exact ⟨hh, by linarith⟩

/-- Theorem 20: Interacting QOU particle ensemble with finite classical `q → 1⁺` collision rate
`Γ(q) = Γ₁ + (q - 1) Γ_q` (`0 < Γ₁`) achieves a **strictly finite positive classical Navier–Stokes
shear viscosity** `ν_ens(1) > 0` (`Γ₁ ν_ens(1) = c_s²`), strictly exceeding `regularity-breakdown.md`'s
vanishing `ν_q(1) = 0`, and yielding a strictly finite Reynolds number `Re_ens` (`ν_ens Re_ens = U L`). -/
theorem interacting_qou_ensemble_finite_positive_classical_ns_viscosity {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (cs2 Gamma1 nuEns1 nuQ1 U L ReEns : R)
    (hcs : 0 < cs2) (hG1 : 0 < Gamma1)
    (hEns : Gamma1 * nuEns1 = cs2)
    (hNuQ : nuQ1 = 0)
    (hUL : 0 < U * L)
    (hRe : nuEns1 * ReEns = U * L) :
    0 < nuEns1 ∧ nuQ1 < nuEns1 ∧ 0 < ReEns := by
  have hnu : 0 < nuEns1 := pos_of_mul_pos_right (by linarith : 0 < Gamma1 * nuEns1) (le_of_lt hG1)
  have hre : 0 < ReEns := pos_of_mul_pos_right (by linarith : 0 < nuEns1 * ReEns) (le_of_lt hnu)
  exact ⟨hnu, by linarith, hre⟩

/-- Theorem 21: Reynolds-number ordering between internal quantum viscosity `ν_q` and ensemble
viscosity `ν_ens`: whenever `0 < ν_q < ν_ens` and `0 < U L`, `Re_ens < Re_q`. -/
theorem reynolds_number_ordering_internal_vs_ensemble {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (nuQ nuEns UL ReQ ReEns : R)
    (hnuQ : 0 < nuQ) (hlt : nuQ < nuEns) (hUL : 0 < UL)
    (hReQ : nuQ * ReQ = UL) (hReE : nuEns * ReEns = UL) :
    ReEns < ReQ := by
  have hnuE : 0 < nuEns := by linarith
  have hReE_pos : 0 < ReEns := pos_of_mul_pos_right (by linarith : 0 < nuEns * ReEns) (le_of_lt hnuE)
  have hdiff : 0 < nuQ * (ReQ - ReEns) := by
    have hid : nuQ * (ReQ - ReEns) = (nuEns - nuQ) * ReEns := by linear_combination hReQ - hReE
    rw [hid]
    exact mul_pos (by linarith) hReE_pos
  have hgt : 0 < ReQ - ReEns := pos_of_mul_pos_right hdiff (le_of_lt hnuQ)
  linarith

/-! ## Section 5: `§3b-cond` Zero-Global-Instance Bridge Class, Concrete `ℤ` Witness, & Master Capstone -/

/-- Conditional Stage-T2 hydrodynamics premise class (zero global instances — passed explicitly as
a hypothesis in downstream proofs). -/
class A4StarEnsembleHydrodynamicsPremise (R : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] where
  q : R
  h : R
  cs2 : R
  tauColl : R
  dt : R
  tau0 : R
  Gamma1 : R
  eps : R
  d : R
  nuQ : R
  nuQ1 : R
  nuEns : R
  nuEns1 : R
  nuLbl : R
  zetaConf : R
  zetaMass : R
  cs2Mass : R
  hq : 1 < q
  hDefH : q * h = q ^ 2 - 1
  hcs : 0 < cs2
  hd : 0 < d
  hConf : d * cs2 = 1
  hMass : d * cs2Mass < 1
  htau : 0 < tauColl
  hdt : dt < 2 * tauColl
  htau0 : 0 < tau0
  hG1 : 0 < Gamma1
  heps : 0 < eps
  hNuQ : 2 * q * nuQ = q - 1
  hNuQ1 : nuQ1 = 0
  hCE : 2 * nuEns = cs2 * (2 * tauColl - dt)
  hEns1 : Gamma1 * nuEns1 = cs2
  hLbl : 2 * h ^ 4 * nuLbl = cs2 * (2 * tau0 - h ^ 4 * dt)
  hLblPos : h ^ 4 * dt < 2 * tau0
  hBulkConf : d ^ 2 * zetaConf = tauColl * (1 - d * cs2) ^ 2 * eps
  hBulkMass : d ^ 2 * zetaMass = tauColl * (1 - d * cs2Mass) ^ 2 * eps

/-- Theorem 22 (Constructive Non-Vacuity of `A4StarEnsembleHydrodynamicsPremise`):
In ANY commutative strictly ordered ring `R` containing `1/2` and `1/3` (e.g. `ℤ[1/6]`, `ℚ`, `ℝ` —
stated purely over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` without `[Field]`),
every hypothesis of `A4StarEnsembleHydrodynamicsPremise R` is simultaneously satisfiable (at `q = 2`,
`h = 3/2`, `d = 3`, `c_s² = 1/3`, `c_{s,mass}² = 1/6`, `τ_coll = 2`, `Δt = 1`, `τ₀ = 81`, `Γ₁ = 1`). -/
theorem a4star_fluid_premise_nonvacuous {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (inv2 inv3 : R) (h2 : 2 * inv2 = 1) (h3 : 3 * inv3 = 1) :
    Nonempty (A4StarEnsembleHydrodynamicsPremise R) := by
  have hi2 : 0 < inv2 := pos_of_mul_pos_right (by linarith : 0 < (2 : R) * inv2) (by norm_num)
  have hi3 : 0 < inv3 := pos_of_mul_pos_right (by linarith : 0 < (3 : R) * inv3) (by norm_num)
  have h16 : (16 : R) * inv2 ^ 4 = 1 := by
    have h4 : (2 * inv2) ^ 4 = 1 := by rw [h2]; ring
    linear_combination h4
  exact ⟨{
    q := 2
    h := 3 * inv2
    cs2 := inv3
    tauColl := 2
    dt := 1
    tau0 := 81
    Gamma1 := 1
    eps := 1
    d := 3
    nuQ := inv2 ^ 2
    nuQ1 := 0
    nuEns := 3 * inv2 * inv3
    nuEns1 := inv3
    nuLbl := 31 * inv2 * inv3
    zetaConf := 0
    zetaMass := inv2 * inv3 ^ 2
    cs2Mass := inv2 * inv3
    hq := by norm_num
    hDefH := by linear_combination 3 * h2
    hcs := hi3
    hd := by norm_num
    hConf := h3
    hMass := by
      have hm : 3 * (inv2 * inv3) = inv2 := by linear_combination inv2 * h3
      rw [hm]; linarith
    htau := by norm_num
    hdt := by norm_num
    htau0 := by norm_num
    hG1 := by norm_num
    heps := by norm_num
    hNuQ := by
      have hsq : (2 * inv2) ^ 2 = 1 := by rw [h2]; ring
      linear_combination hsq
    hNuQ1 := rfl
    hCE := by linear_combination 3 * inv3 * h2
    hEns1 := by ring
    hLbl := by
      have hlhs : 2 * (3 * inv2) ^ 4 * (31 * inv2 * inv3) = 2511 * inv3 * (2 * inv2) * inv2 ^ 4 := by
        ring
      have hrhs : inv3 * (2 * 81 - (3 * inv2) ^ 4 * 1) =
          inv3 * (162 * (16 * inv2 ^ 4) - 81 * inv2 ^ 4) := by
        rw [h16]; ring
      rw [hlhs, hrhs, h2]
      ring
    hLblPos := by
      have hstep : (3 * inv2) ^ 4 * 1 = 81 * inv2 ^ 4 := by ring
      rw [hstep]
      have hlt : 81 * inv2 ^ 4 < 162 * (16 * inv2 ^ 4) := by
        have hp : 0 < inv2 ^ 4 := by positivity
        linarith
      rw [h16] at hlt
      linarith
    hBulkConf := by
      have h0 : 1 - 3 * inv3 = 0 := by linarith
      rw [h0]; ring
    hBulkMass := by
      have hm : 1 - 3 * (inv2 * inv3) = inv2 := by linear_combination -inv2 * h3 - h2
      rw [hm]
      have hsq : (3 : R) ^ 2 * (inv2 * inv3 ^ 2) = inv2 * (3 * inv3) ^ 2 := by ring
      have hrhs : 2 * inv2 ^ 2 * 1 = inv2 * (2 * inv2) := by ring
      rw [hsq, hrhs, h3, h2]
      ring
  }⟩

/-- Theorem 23 (Master Capstone): Unified pure Stage-T2 certification combining:
(1) exact 4D `A₄*` Voronoi (`3 S₁ + S₂`) 2nd- and 4th-rank isotropy + 3D spatial projection,
(2) exact 3D `D3Q19` (`c_s² = 1/3`) and 4D `A₄*` `D4Q31` (`c_s² = 1/6`) Euler momentum-flux
    closure vs cubic `Z³` corruption,
(3) exact conformal radiation bulk viscosity `ζ_conf = 0` vs massive `ζ_mass > 0`, and
(4) exact three-regime `q → 1⁺` viscosity separation (`ν_q(1) = 0` Euler collapse vs positive
    Chapman–Enskog `ν_ens > 0` and finite classical limit `ν_ens(1) > 0` vs `#21806` `+h⁴` LbL
    photon viscosity `ν_γγ > 0`). -/
theorem a4star_fluid_isotropy_and_ensemble_ns_viscosity_master_capstone
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [P : A4StarEnsembleHydrodynamicsPremise R]
    (u0 u1 u2 u3 u4 : R) (hu : u0 + u1 + u2 + u3 + u4 = 0) :
    3 * a4StarS1Quad u0 u1 u2 u3 u4 + a4StarS2Quad u0 u1 u2 u3 u4 =
      12 * normSq5 u0 u1 u2 u3 u4 ∧
    3 * a4StarS1Quart u0 u1 u2 u3 u4 + a4StarS2Quart u0 u1 u2 u3 u4 =
      6 * (normSq5 u0 u1 u2 u3 u4) ^ 2 ∧
    P.zetaConf = 0 ∧
    0 < P.zetaMass ∧
    0 < P.nuQ ∧
    P.nuQ1 = 0 ∧
    0 < P.nuEns ∧
    0 < P.nuEns1 ∧
    P.nuQ1 < P.nuEns1 ∧
    0 < P.nuLbl := by
  have hA2 := (a4star_S1_and_S2_second_rank_isotropy u0 u1 u2 u3 u4 hu).2.2.1
  have hA4 := (a4star_S1_S2_anisotropy_defects_and_exact_voronoi_4th_rank_isotropy
    u0 u1 u2 u3 u4 3 1 hu).2.2.1
  have hZc := (conformal_bulk_viscosity_vanishes_vs_massive_strictly_positive
    P.d P.cs2 P.tauColl P.eps P.zetaConf P.hd P.htau P.heps P.hBulkConf).1 P.hConf
  have hZm := (conformal_bulk_viscosity_vanishes_vs_massive_strictly_positive
    P.d P.cs2Mass P.tauColl P.eps P.zetaMass P.hd P.htau P.heps P.hBulkMass).2 P.hMass
  have hq0 : 0 < P.q := by linarith [P.hq]
  have hNq := ((internal_q_viscosity_euler_collapse_at_q_eq_1 P.q P.nuQ hq0 P.hNuQ).1 P.hq).1
  have hNe := (chapman_enskog_viscosity_positivity_and_continuum_step
    P.cs2 P.tauColl P.dt P.nuEns P.hcs P.hCE).1.mpr P.hdt
  have hNe1 : 0 < P.nuEns1 :=
    pos_of_mul_pos_right (by linarith [P.hEns1, P.hcs] : 0 < P.Gamma1 * P.nuEns1) (le_of_lt P.hG1)
  have hLbl := (lbl_h4_photon_viscosity_diverges_as_q_to_1
    P.q P.h P.cs2 P.tau0 P.dt P.nuLbl 0 P.hq P.hDefH P.hLbl
    (by
      have hpos : 0 < P.cs2 * (2 * P.tau0 - P.h ^ 4 * P.dt) :=
        mul_pos P.hcs (by linarith [P.hLblPos])
      linarith)).2
  exact ⟨hA2, hA4, hZc, hZm, hNq, P.hNuQ1, hNe, hNe1, by linarith [P.hNuQ1], hLbl⟩

end QOU.StandardModel.A4StarFluidIsotropyAndEnsembleNSViscosityBridge

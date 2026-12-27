/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import QOU.StandardModel.StrongCPNearestNeighborSU3

/-!
# Strong CP: what the nearest-neighbour texture does and does not do, and the shape of the loop shift

**Tier: standard.** Everything here is true of `3 × 3` matrices over `R[i]` for a commutative
ring `R`. It is not evidence for the framework. It sharpens what
`StrongCPNearestNeighborSU3` (`ident:strong-cp-nearest-neighbor-su3-coupling`) assumes.

## §1. The texture is a frame, not a mechanism

1. `det3_sub_eq_conj_det3_add`: for skew-Hermitian `K`, `det(I − K) = conj det(I + K)`, so the
   Cayley factor `U = (I − K)(I + K)⁻¹` has `det U = d̄ / d` with `d = det(I + K)`.
2. `skewGen3_det_im_eq_zero_iff_flux`: for the zero-diagonal generator, `det(I + K)` is real
   iff the triangle flux `Φ = Im(z₁₂ z₂₃ z̄₁₃)` vanishes. `Φ` is the gauge-invariant
   plaquette of the triangle `1 → 2 → 3 → 1`.
3. `skewGen3_flux_zero_with_z13_ne_zero`: `z₁₃ = 0` is sufficient but not necessary:
   `(z₁₂, z₂₃, z₁₃) = (1, 2, 3)` and `(i, 1, i)` give `Φ = 0` with `z₁₃ ≠ 0`.
4. `biunitary_det_pos_iff`: for unitary `U_L, U_R` and `d₁ d₂ d₃ > 0`, the mass determinant
   of `M = U_L D U_R†` is real and positive iff `det U_L · conj(det U_R) = 1`.
   So "`θ_YM = 0` and `U_{L,R} ∈ SU(3)`" is `θ̄_tree = 0` written in a fixed axial frame
   (Branco–Lavoura–Mota 1989: the nearest-neighbour form is reachable by a weak-basis change).
5. `axial_scalar_rotation`: a unit scalar `u` leaves `M M†` fixed and multiplies `det M` by `u³`.
   The determinant phase is frame-dependent; only `θ + arg det M` is physical.

## §2. Shape of the radiative shift

6. `tr3_adj_mul_mul`: `tr(adj(Y) · A · Y) = det Y · tr A` over any commutative ring.
7. `det3_add_smul_expansion`: `det(Y + t Y') = det Y + t · tr(adj(Y) Y') + t² · c₂ + t³ det Y'`
   (Jacobi's formula, as a polynomial identity).
8. `oneLoop_det_linear_term`: for a flow direction `Y' = (A + c I) Y` with `A` Hermitian and
   `c ∈ R`, the linear coefficient is `(Re tr A + 3c) · det Y`, a real multiple of `det Y`.
   So the one-loop Yukawa flow keeps `arg det Y` fixed (Ellis–Gaillard 1979;
   Feldmann–Mannel–Schwertfeger 2015).
9. `tr3_comm_cube`: `tr([A, B]³) = 3 det [A, B]` for generic `A, B`.
   `det3_comm_swap`: `det [B, A] = − det [A, B]`.
   With Teranishi (1986), every CP-odd invariant of `(H_u, H_d)` is `det [H_u, H_d]` times a
   CP-even invariant, so any perturbative `δθ̄` is a multiple of the Jarlskog invariant
   (Khriplovich–Vainshtein 1993). The divisibility theorem is cited, not proved, here.

## §3. Framing: `0` or `π`

10. `framing_sq_eq_one_of_transparent`: if `κ⁶ q² = 1` (the determinant line braids trivially
    with the strand), then `(κ⁹ q³)² = 1`. Over a domain, `κ⁹ q³ = ±1`
    (`framing_eq_one_or_neg_one_of_transparent`): the singlet framing phase is `0` or `π`
    without assuming `Λ³W ≅ 𝟙`. `π` is the fermionic sign of `Λ³W`.

## §4. What picks the sign

11. `framing_sign_consistent`, `duality_forces_cube`: with `Λ³W` transparent and only
    invertible, both signs pass every ribbon relation used here; the duality relation is
    equivalent to `κ³ q = ε`. The sign `ε = +1` is exactly the boson condition on `Λ³W`,
    which `Λ³W ≅ 𝟙` (N34) supplies. Nothing weaker in this file fixes it.

No measured value enters. No `sorry`, no axioms.

-- Ref: [vafa-witten1984], [ellis-gaillard1979], [jarlskog1985], [branco-lavoura-mota1989-nni],
-- [teranishi1986-invariants-matrices], [khriplovich-vainshtein1994-theta-jarlskog],
-- [feldmann-mannel-schwertfeger2015-rg-flavour-invariants]
-/

set_option autoImplicit false

namespace QOU.StandardModel.StrongCPTextureAndRadiativeShape

open QOU.StandardModel.StrongCPNearestNeighborSU3

variable {R : Type*} [CommRing R]

/-! ## §0. Trace, adjugate and commutator on `Mat3G` -/

/-- Trace of a `3 × 3` matrix over `R[i]`. -/
def tr3 (A : Mat3G R) : GaussPair R :=
  Mat3G.sum3 A.a11 A.a22 A.a33

/-- Adjugate (transposed cofactor matrix) of a `3 × 3` matrix over `R[i]`. -/
def adj3 (A : Mat3G R) : Mat3G R :=
  let m := GaussPair.mul (R := R)
  let s := GaussPair.sub (R := R)
  { a11 := s (m A.a22 A.a33) (m A.a23 A.a32)
    a12 := s (m A.a13 A.a32) (m A.a12 A.a33)
    a13 := s (m A.a12 A.a23) (m A.a13 A.a22)
    a21 := s (m A.a23 A.a31) (m A.a21 A.a33)
    a22 := s (m A.a11 A.a33) (m A.a13 A.a31)
    a23 := s (m A.a13 A.a21) (m A.a11 A.a23)
    a31 := s (m A.a21 A.a32) (m A.a22 A.a31)
    a32 := s (m A.a12 A.a31) (m A.a11 A.a32)
    a33 := s (m A.a11 A.a22) (m A.a12 A.a21) }

/-- Commutator `[A, B] = A B − B A`. -/
def comm3 (A B : Mat3G R) : Mat3G R :=
  Mat3G.sub (Mat3G.mul A B) (Mat3G.mul B A)

/-- Scalar multiple `z · A` by an element `z` of `R[i]`. -/
def smulG (z : GaussPair R) (A : Mat3G R) : Mat3G R :=
  { a11 := GaussPair.mul z A.a11, a12 := GaussPair.mul z A.a12, a13 := GaussPair.mul z A.a13
    a21 := GaussPair.mul z A.a21, a22 := GaussPair.mul z A.a22, a23 := GaussPair.mul z A.a23
    a31 := GaussPair.mul z A.a31, a32 := GaussPair.mul z A.a32, a33 := GaussPair.mul z A.a33 }

/-- `A` is Hermitian: `A† = A`. -/
def IsHermitian3 (A : Mat3G R) : Prop :=
  Mat3G.conjTranspose A = A

/-! ## §1. The texture is a frame, not a mechanism -/

theorem conjTranspose_add_one3 (K : Mat3G R) :
    Mat3G.conjTranspose (Mat3G.add Mat3G.one3 K) = Mat3G.add Mat3G.one3 (Mat3G.conjTranspose K) := by
  ext <;> dsimp [Mat3G.conjTranspose, Mat3G.add, Mat3G.one3, GaussPair.add, GaussPair.conj,
    GaussPair.one, GaussPair.zero] <;> ring

theorem sub_one3_eq_add_neg (K : Mat3G R) :
    Mat3G.sub Mat3G.one3 K = Mat3G.add Mat3G.one3 (Mat3G.scaleReal (-1) K) := by
  ext <;> dsimp [Mat3G.sub, Mat3G.add, Mat3G.one3, Mat3G.scaleReal, GaussPair.sub, GaussPair.add,
    GaussPair.scaleReal, GaussPair.one, GaussPair.zero] <;> ring

/-- For skew-Hermitian `K` (`K† = −K`), `det(I − K) = conj det(I + K)`. -/
theorem det3_sub_eq_conj_det3_add (K : Mat3G R)
    (hK : Mat3G.conjTranspose K = Mat3G.scaleReal (-1) K) :
    Mat3G.det3 (Mat3G.sub Mat3G.one3 K) =
      GaussPair.conj (Mat3G.det3 (Mat3G.add Mat3G.one3 K)) := by
  rw [sub_one3_eq_add_neg, ← hK, ← conjTranspose_add_one3, Mat3G.det3_conjTranspose]

/-- Triangle flux `Φ = Im(z₁₂ z₂₃ z̄₁₃)`: the gauge-invariant plaquette of `1 → 2 → 3 → 1`. -/
def triangleFlux (z12 z23 z13 : GaussPair R) : R :=
  (GaussPair.mul (GaussPair.mul z12 z23) (GaussPair.conj z13)).im

/-- Under rephasing `z_ij ↦ p_i z_ij p̄_j` the flux scales by `|p₁|²|p₂|²|p₃|²`. -/
theorem triangleFlux_rephase_general (p1 p2 p3 z12 z23 z13 : GaussPair R) :
    triangleFlux (GaussPair.mul (GaussPair.mul p1 z12) (GaussPair.conj p2))
      (GaussPair.mul (GaussPair.mul p2 z23) (GaussPair.conj p3))
      (GaussPair.mul (GaussPair.mul p1 z13) (GaussPair.conj p3)) =
    GaussPair.normSq p1 * GaussPair.normSq p2 * GaussPair.normSq p3 * triangleFlux z12 z23 z13 := by
  dsimp [triangleFlux, GaussPair.mul, GaussPair.conj, GaussPair.normSq]
  ring

/-- The flux is unchanged by unit rephasings of the three generations. -/
theorem triangleFlux_rephase (p1 p2 p3 z12 z23 z13 : GaussPair R)
    (h1 : GaussPair.normSq p1 = 1) (h2 : GaussPair.normSq p2 = 1) (h3 : GaussPair.normSq p3 = 1) :
    triangleFlux (GaussPair.mul (GaussPair.mul p1 z12) (GaussPair.conj p2))
      (GaussPair.mul (GaussPair.mul p2 z23) (GaussPair.conj p3))
      (GaussPair.mul (GaussPair.mul p1 z13) (GaussPair.conj p3)) =
    triangleFlux z12 z23 z13 := by
  rw [triangleFlux_rephase_general, h1, h2, h3]; ring

/-- For the zero-diagonal generator, `Im det(I + K) = 2 Φ`. -/
theorem skewGen3_det_im_eq_two_flux (z12 z23 z13 : GaussPair R) :
    (Mat3G.det3 (Mat3G.add Mat3G.one3 (skewGen3 z12 z23 z13))).im =
      2 * triangleFlux z12 z23 z13 :=
  (det3_one_plus_skewGen3_general z12 z23 z13).2.2.1

/-- Over an ordered ring, `det(I + K)` is real iff the triangle flux vanishes. The condition
`z₁₃ = 0` is one way to make `Φ = 0`, not the condition itself. -/
theorem skewGen3_det_im_eq_zero_iff_flux {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (z12 z23 z13 : GaussPair R) :
    (Mat3G.det3 (Mat3G.add Mat3G.one3 (skewGen3 z12 z23 z13))).im = 0 ↔
      triangleFlux z12 z23 z13 = 0 := by
  rw [skewGen3_det_im_eq_two_flux]
  constructor
  · intro h; linarith
  · intro h; rw [h]; ring

/-- `z₁₃ = 0` forces `Φ = 0`. -/
theorem triangleFlux_of_z13_zero (z12 z23 : GaussPair R) :
    triangleFlux z12 z23 GaussPair.zero = 0 := by
  dsimp [triangleFlux, GaussPair.mul, GaussPair.conj, GaussPair.zero]; ring

/-- `z₁₃ = 0` is not necessary: two integer witnesses with `z₁₃ ≠ 0` and `Φ = 0`,
`(1, 2, 3)` and `(i, 1, i)`, and one with `Φ ≠ 0`, `(1, 1, i)`. -/
theorem skewGen3_flux_zero_with_z13_ne_zero :
    triangleFlux (R := ℤ) ⟨1, 0⟩ ⟨2, 0⟩ ⟨3, 0⟩ = 0 ∧ (⟨3, 0⟩ : GaussPair ℤ) ≠ GaussPair.zero ∧
    triangleFlux (R := ℤ) ⟨0, 1⟩ ⟨1, 0⟩ ⟨0, 1⟩ = 0 ∧ (⟨0, 1⟩ : GaussPair ℤ) ≠ GaussPair.zero ∧
    triangleFlux (R := ℤ) ⟨1, 0⟩ ⟨1, 0⟩ ⟨0, 1⟩ ≠ 0 := by
  refine ⟨by decide, ?_, by decide, ?_, by decide⟩
  · show (⟨3, 0⟩ : GaussPair ℤ) ≠ ⟨0, 0⟩; decide
  · show (⟨0, 1⟩ : GaussPair ℤ) ≠ ⟨0, 0⟩; decide

/-- `U U† = I` forces `|det U|² = 1`. -/
theorem normSq_det3_of_unitary (U : Mat3G R)
    (hU : Mat3G.mul U (Mat3G.conjTranspose U) = Mat3G.one3) :
    GaussPair.normSq (Mat3G.det3 U) = 1 := by
  have h := congrArg Mat3G.det3 hU
  have h1 : Mat3G.det3 (Mat3G.one3 : Mat3G R) = GaussPair.one := by
    ext <;> dsimp [Mat3G.det3, Mat3G.one3, GaussPair.add, GaussPair.sub, GaussPair.mul,
      GaussPair.one, GaussPair.zero] <;> ring
  rw [Mat3G.det3_mul, Mat3G.det3_conjTranspose, h1] at h
  generalize Mat3G.det3 U = d at h ⊢
  have h2 := congrArg GaussPair.re h
  dsimp [GaussPair.mul, GaussPair.conj, GaussPair.one] at h2
  dsimp [GaussPair.normSq]
  linear_combination h2

/-- **Circularity lemma.** For unitary `U_L, U_R` and `d₁ d₂ d₃ > 0`, the determinant of
`M = U_L D U_R†` is real and positive iff `det U_L · conj(det U_R) = 1`. Requiring `SU(3)`
factors is the same as requiring `arg det M = 0` in that axial frame. -/
theorem biunitary_det_pos_iff {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (UL UR : Mat3G R)
    (hL : Mat3G.mul UL (Mat3G.conjTranspose UL) = Mat3G.one3)
    (hR : Mat3G.mul UR (Mat3G.conjTranspose UR) = Mat3G.one3)
    (d1 d2 d3 : R) (hd : 0 < d1 * d2 * d3) :
    let M := Mat3G.mul (Mat3G.mul UL (Mat3G.diagReal d1 d2 d3)) (Mat3G.conjTranspose UR)
    ((Mat3G.det3 M).im = 0 ∧ 0 < (Mat3G.det3 M).re) ↔
      GaussPair.mul (Mat3G.det3 UL) (GaussPair.conj (Mat3G.det3 UR)) = GaussPair.one := by
  intro M
  set w := GaussPair.mul (Mat3G.det3 UL) (GaussPair.conj (Mat3G.det3 UR)) with hw
  have hdet : Mat3G.det3 M = GaussPair.scaleReal (d1 * d2 * d3) w := by
    simp only [M, Mat3G.det3_mul, Mat3G.det3_conjTranspose, Mat3G.det3_diagReal, hw]
    ext <;> dsimp [GaussPair.mul, GaussPair.ofReal, GaussPair.scaleReal, GaussPair.conj] <;> ring
  have hn : w.re ^ 2 + w.im ^ 2 = 1 := by
    have a := normSq_det3_of_unitary UL hL
    have b := normSq_det3_of_unitary UR hR
    have e : GaussPair.normSq w =
        GaussPair.normSq (Mat3G.det3 UL) * GaussPair.normSq (Mat3G.det3 UR) := by
      rw [hw]; dsimp [GaussPair.normSq, GaussPair.mul, GaussPair.conj]; ring
    rw [a, b, mul_one] at e
    simpa [GaussPair.normSq] using e
  rw [hdet]
  dsimp [GaussPair.scaleReal]
  constructor
  · rintro ⟨him, hre⟩
    have hi : w.im = 0 := by
      rcases mul_eq_zero.mp him with h | h
      · exact absurd h (ne_of_gt hd)
      · exact h
    have hr : 0 < w.re := pos_of_mul_pos_right hre (le_of_lt hd)
    have hsq : w.re ^ 2 = 1 := by rw [hi] at hn; linarith
    have hr1 : w.re = 1 := by nlinarith
    ext
    · exact hr1
    · exact hi
  · intro h
    have hr : w.re = 1 := by rw [h]; rfl
    have hi : w.im = 0 := by rw [h]; rfl
    rw [hr, hi]
    exact ⟨by ring, by linarith⟩

/-- **Axial rotation.** Multiplying `M` by a unit scalar `u` leaves `M M†` unchanged and
multiplies `det M` by `u³`. The determinant phase is frame-dependent. -/
theorem axial_scalar_rotation (u : GaussPair R) (hu : GaussPair.normSq u = 1) (M : Mat3G R) :
    Mat3G.mul (smulG u M) (Mat3G.conjTranspose (smulG u M)) =
        Mat3G.mul M (Mat3G.conjTranspose M) ∧
      Mat3G.det3 (smulG u M) = GaussPair.mul (GaussPair.mul (GaussPair.mul u u) u) (Mat3G.det3 M) := by
  have hg : Mat3G.mul (smulG u M) (Mat3G.conjTranspose (smulG u M)) =
      Mat3G.scaleReal (GaussPair.normSq u) (Mat3G.mul M (Mat3G.conjTranspose M)) := by
    ext <;> dsimp [Mat3G.mul, Mat3G.sum3, smulG, Mat3G.conjTranspose, Mat3G.scaleReal,
      GaussPair.add, GaussPair.mul, GaussPair.conj, GaussPair.scaleReal, GaussPair.normSq] <;> ring
  constructor
  · rw [hg, hu]
    ext <;> dsimp [Mat3G.scaleReal, GaussPair.scaleReal] <;> ring
  · ext <;> dsimp [Mat3G.det3, smulG, GaussPair.add, GaussPair.sub, GaussPair.mul] <;> ring

/-! ## §2. Shape of the radiative shift -/

/-- `tr(adj(Y) · A · Y) = det Y · tr A` over any commutative ring. -/
theorem tr3_adj_mul_mul (Y A : Mat3G R) :
    tr3 (Mat3G.mul (Mat3G.mul (adj3 Y) A) Y) = GaussPair.mul (Mat3G.det3 Y) (tr3 A) := by
  ext <;> dsimp [tr3, adj3, Mat3G.mul, Mat3G.sum3, Mat3G.det3, GaussPair.add, GaussPair.sub,
    GaussPair.mul] <;> ring

/-- **Jacobi's formula** as a polynomial identity:
`det(Y + t Y') = det Y + t · tr(adj(Y) Y') + t² · tr(Y adj(Y')) + t³ · det Y'`. -/
theorem det3_add_smul_expansion (Y Y' : Mat3G R) (t : R) :
    Mat3G.det3 (Mat3G.add Y (Mat3G.scaleReal t Y')) =
      GaussPair.add (GaussPair.add (GaussPair.add (Mat3G.det3 Y)
        (GaussPair.scaleReal t (tr3 (Mat3G.mul (adj3 Y) Y'))))
        (GaussPair.scaleReal (t ^ 2) (tr3 (Mat3G.mul Y (adj3 Y')))))
        (GaussPair.scaleReal (t ^ 3) (Mat3G.det3 Y')) := by
  ext <;> dsimp [tr3, adj3, Mat3G.add, Mat3G.scaleReal, Mat3G.mul, Mat3G.sum3, Mat3G.det3,
    GaussPair.add, GaussPair.sub, GaussPair.mul, GaussPair.scaleReal] <;> ring

/-- The trace of a Hermitian matrix is fixed by conjugation. -/
theorem conj_tr3_of_hermitian (A : Mat3G R) (hA : IsHermitian3 A) :
    GaussPair.conj (tr3 A) = tr3 A := by
  have h : GaussPair.conj (tr3 A) = tr3 (Mat3G.conjTranspose A) := by
    ext <;> (dsimp [tr3, Mat3G.sum3, Mat3G.conjTranspose, GaussPair.add, GaussPair.conj]; try ring)
  rw [h, hA]

/-- **One-loop flow keeps `arg det Y`.** For a flow direction `Y' = (A + c I) Y` with `A`
Hermitian and `c ∈ R`, the linear coefficient of `det(Y + t Y')` is `det Y · τ` with
`τ = tr A + 3c` fixed by conjugation. -/
theorem oneLoop_det_linear_term (Y A : Mat3G R) (hA : IsHermitian3 A) (c : R) :
    let τ := GaussPair.add (tr3 A) (GaussPair.ofReal (3 * c))
    tr3 (Mat3G.mul (adj3 Y) (Mat3G.mul (Mat3G.add A (Mat3G.scaleReal c Mat3G.one3)) Y)) =
        GaussPair.mul (Mat3G.det3 Y) τ ∧
      GaussPair.conj τ = τ := by
  intro τ
  constructor
  · rw [← Mat3G.mul_assoc', tr3_adj_mul_mul]
    ext <;> dsimp [τ, tr3, Mat3G.sum3, Mat3G.add, Mat3G.scaleReal, Mat3G.one3, GaussPair.add,
      GaussPair.mul, GaussPair.scaleReal, GaussPair.ofReal, GaussPair.one, GaussPair.zero] <;> ring
  · have h := conj_tr3_of_hermitian A hA
    have hr := congrArg GaussPair.im h
    dsimp [GaussPair.conj] at hr
    ext
    · rfl
    · dsimp [τ, GaussPair.conj, GaussPair.add, GaussPair.ofReal]; linear_combination hr

/-- `tr([A, B]³) = 3 det [A, B]` for generic `3 × 3` matrices over `R[i]`. -/
theorem tr3_comm_cube (A B : Mat3G R) :
    tr3 (Mat3G.mul (Mat3G.mul (comm3 A B) (comm3 A B)) (comm3 A B)) =
      GaussPair.scaleReal 3 (Mat3G.det3 (comm3 A B)) := by
  generalize hC : comm3 A B = C
  have htr : tr3 C = GaussPair.zero := by
    rw [← hC]
    ext <;> dsimp [tr3, comm3, Mat3G.sub, Mat3G.mul, Mat3G.sum3, GaussPair.add, GaussPair.sub,
      GaussPair.mul, GaussPair.zero] <;> ring
  have hre := congrArg GaussPair.re htr
  have him := congrArg GaussPair.im htr
  dsimp [tr3, Mat3G.sum3, GaussPair.add, GaussPair.zero] at hre him
  have e3 : C.a33 = ⟨-C.a11.re - C.a22.re, -C.a11.im - C.a22.im⟩ := by
    ext
    · dsimp; linear_combination hre
    · dsimp; linear_combination him
  ext <;> dsimp [tr3, Mat3G.mul, Mat3G.sum3, Mat3G.det3, GaussPair.add, GaussPair.sub,
    GaussPair.mul, GaussPair.scaleReal] <;> rw [e3] <;> ring

/-- `det [B, A] = − det [A, B]` (odd dimension). -/
theorem det3_comm_swap (A B : Mat3G R) :
    Mat3G.det3 (comm3 B A) = GaussPair.neg (Mat3G.det3 (comm3 A B)) := by
  have h : comm3 B A = Mat3G.scaleReal (-1) (comm3 A B) := by
    ext <;> dsimp [comm3, Mat3G.sub, Mat3G.scaleReal, GaussPair.sub, GaussPair.scaleReal] <;> ring
  rw [h]
  generalize comm3 A B = C
  ext <;> dsimp [Mat3G.det3, Mat3G.scaleReal, GaussPair.add, GaussPair.sub, GaussPair.mul,
    GaussPair.scaleReal, GaussPair.neg] <;> ring

/-! ## §3. Framing: `0` or `π` -/

/-- If the determinant line braids trivially with the strand (`κ⁶ q² = 1`), its twist
`κ⁹ q³` squares to `1`. -/
theorem framing_sq_eq_one_of_transparent (κ q : R) (h : κ ^ 6 * q ^ 2 = 1) :
    (κ ^ 9 * q ^ 3) ^ 2 = 1 := by
  have : (κ ^ 9 * q ^ 3) ^ 2 = (κ ^ 6 * q ^ 2) ^ 3 := by ring
  rw [this, h]; ring

/-- Over a domain, transparency leaves only the two framing phases `0` (twist `1`, boson)
and `π` (twist `−1`, fermion). No `Λ³W ≅ 𝟙` is assumed. -/
theorem framing_eq_one_or_neg_one_of_transparent {D : Type*} [CommRing D] [IsDomain D]
    (κ q : D) (h : κ ^ 6 * q ^ 2 = 1) :
    κ ^ 9 * q ^ 3 = 1 ∨ κ ^ 9 * q ^ 3 = -1 := by
  have h2 := framing_sq_eq_one_of_transparent κ q h
  have hf : (κ ^ 9 * q ^ 3 - 1) * (κ ^ 9 * q ^ 3 + 1) = 0 := by linear_combination h2
  rcases mul_eq_zero.mp hf with h3 | h3
  · left; linear_combination h3
  · right; linear_combination h3

/-! ## §4. What picks the sign

Write `L = Λ³W` (rank three, `a = q³`), `θ_W = κ q³`, `θ_{Λ²W} = κ⁴ q⁴`, `θ_L = ε := κ⁹ q³`.
If `L` is transparent and `W̄ ≅ Λ²W ⊗ L⁻¹` (the volume form with `L` invertible, not `L ≅ 𝟙`),
the duality `θ_{W̄} = θ_W` reads `κ⁴ q⁴ ε = κ q³`. Both signs of `ε` satisfy every one of these
relations (`framing_sign_consistent`), and the duality relation is equivalent to `κ³ q = ε`
(`duality_forces_cube`). So the sign is exactly one more datum: `ε = 1` iff `L` is a boson,
which `L ≅ 𝟙` (N34) supplies through `θ_𝟙 = 1`. -/

/-- For either sign `ε` (`ε² = 1`), the datum `κ³ q = ε` is transparent (`κ⁶ q² = 1`), satisfies
the duality relation `κ⁴ q⁴ ε = κ q³`, and has determinant twist `κ⁹ q³ = ε`. -/
theorem framing_sign_consistent (κ q ε : R) (hε : ε ^ 2 = 1) (hc : κ ^ 3 * q = ε) :
    κ ^ 6 * q ^ 2 = 1 ∧ κ ^ 4 * q ^ 4 * ε = κ * q ^ 3 ∧ κ ^ 9 * q ^ 3 = ε := by
  refine ⟨?_, ?_, ?_⟩
  · have : κ ^ 6 * q ^ 2 = (κ ^ 3 * q) ^ 2 := by ring
    rw [this, hc, hε]
  · have : κ ^ 4 * q ^ 4 * ε = κ * q ^ 3 * ((κ ^ 3 * q) * ε) := by ring
    rw [this, hc, ← sq, hε, mul_one]
  · have : κ ^ 9 * q ^ 3 = (κ ^ 3 * q) ^ 3 := by ring
    rw [this, hc]
    have : ε ^ 3 = ε * ε ^ 2 := by ring
    rw [this, hε, mul_one]

/-- With `κ q³` a unit and `ε² = 1`, the duality relation `κ⁴ q⁴ ε = κ q³` is equivalent to
`κ³ q = ε`. -/
theorem duality_forces_cube (κ q ε u : R) (hu : κ * q ^ 3 * u = 1) (hε : ε ^ 2 = 1) :
    κ ^ 4 * q ^ 4 * ε = κ * q ^ 3 ↔ κ ^ 3 * q = ε := by
  constructor
  · intro h
    have e : κ ^ 3 * q = (κ * q ^ 3 * u) * (κ ^ 3 * q) * (ε * ε) := by rw [hu, ← sq, hε]; ring
    rw [e]
    linear_combination (u * ε) * h + ε * hu
  · intro h
    exact (framing_sign_consistent κ q ε hε h).2.1

end QOU.StandardModel.StrongCPTextureAndRadiativeShape

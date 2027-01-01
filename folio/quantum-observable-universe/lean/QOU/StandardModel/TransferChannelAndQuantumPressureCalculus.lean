/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Algebra.Group.Hom.Instances
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Two-port transfer-channel calculus, tetrahedral drift, Sweedler mean and the Euler operator

Ring-first (`[CommRing R]`, ordered where stated; no fractions, no `Matrix`, no `sorry`)
statements behind `prop:two-port-transfer-channel-calculus` and
`prop:tetrahedral-drift-sweedler-mean-and-euler-operator`:

1. Two symmetric `2 × 2` steps commute exactly when their product is symmetric, and their
   commutator is the pure antisymmetric (gyrator) matrix of the product's skew.
2. Cleared one-vertex Schur (Kron) elimination of a Kirchhoff (zero-row-sum) three-node
   network returns a Kirchhoff two-port; the effective port coupling picks up `-u₁ u₂`.
3. Star–mesh elimination of the centre of a `K₄` star returns the triangle with cleared
   conductances `gᵢ gⱼ` and zero row sums.
4. Non-reciprocal (directed) elimination changes the skew by `u₂ v₁ - u₁ v₂`; a reciprocal
   network stays reciprocal after reciprocal elimination.
5. The four bond vectors of the regular tetrahedron sum to zero, so every linear drift averages
   to zero over them, while the second moment is isotropic (`4 ⟨w, w'⟩`).
6. The Sweedler geometric mean: the unique positive square root of `M_Z · M_Z s^{14}` is `M_Z s^7`.
7. The Euler operator `q ∂_q` on `R[q, q⁻¹]` is a derivation, and it maps `-Q_bulk` to `h_q`,
   `h_q` to `d_q` and `ħ_q` to `q⁻¹`.
-/

namespace QOU.StandardModel.TransferChannelCalculus

/-! ## 1. Two-port steps -/

/-- A `2 × 2` step `((a, b), (c, d))` over a commutative ring. -/
structure Step2 (R : Type*) where
  a : R
  b : R
  c : R
  d : R

variable {R : Type*} [CommRing R]

/-- Product of two steps. -/
def Step2.mul (M N : Step2 R) : Step2 R :=
  ⟨M.a * N.a + M.b * N.c, M.a * N.b + M.b * N.d, M.c * N.a + M.d * N.c, M.c * N.b + M.d * N.d⟩

/-- Gyrator (skew) channel `b - c`. -/
def Step2.skew (M : Step2 R) : R := M.b - M.c

/-- A reciprocal (symmetric) step `((a, c), (c, d))`. -/
def symStep (a c d : R) : Step2 R := ⟨a, c, c, d⟩

/-- The product of two reciprocal steps has skew `(a₁ - d₁) c₂ - c₁ (a₂ - d₂)`, and the
commutator `M₁ M₂ - M₂ M₁` is the pure gyrator `((0, s), (-s, 0))` with `s` that skew. -/
theorem sym_product_skew_and_commutator (a1 c1 d1 a2 c2 d2 : R) :
    let P := (symStep a1 c1 d1).mul (symStep a2 c2 d2)
    let Q := (symStep a2 c2 d2).mul (symStep a1 c1 d1)
    P.skew = (a1 - d1) * c2 - c1 * (a2 - d2) ∧
    P.a - Q.a = 0 ∧ P.d - Q.d = 0 ∧ P.b - Q.b = P.skew ∧ P.c - Q.c = -P.skew := by
  simp only [Step2.mul, Step2.skew, symStep]
  refine ⟨by ring, by ring, by ring, by ring, by ring⟩

/-- Two reciprocal steps commute iff their product is reciprocal iff
`(a₁ - d₁) c₂ = c₁ (a₂ - d₂)` (proportional skein excess and hop). -/
theorem sym_commute_iff (a1 c1 d1 a2 c2 d2 : R) :
    (symStep a1 c1 d1).mul (symStep a2 c2 d2) = (symStep a2 c2 d2).mul (symStep a1 c1 d1) ↔
      (a1 - d1) * c2 = c1 * (a2 - d2) := by
  simp only [Step2.mul, symStep, Step2.mk.injEq]
  constructor
  · rintro ⟨-, h, -, -⟩
    linear_combination h
  · intro h
    refine ⟨by ring, by linear_combination h, by linear_combination -h, by ring⟩

/-! ## 2. Cleared Schur (Kron) elimination -/

/-- Cleared elimination of an internal node with pivot `p`, outgoing couplings `(u₁, u₂)` and
incoming couplings `(v₁, v₂)`: the reduced two-port `p • M - u ⊗ v`. -/
def kronElim (p : R) (M : Step2 R) (u1 u2 v1 v2 : R) : Step2 R :=
  ⟨p * M.a - u1 * v1, p * M.b - u1 * v2, p * M.c - u2 * v1, p * M.d - u2 * v2⟩

/-- Eliminating the internal node of a Kirchhoff three-node network (every row sums to zero)
returns a Kirchhoff two-port, and the effective port coupling is `p a₁₂ - u₁ u₂`: a contact
coupling `-u₁ u₂` appears even when the ports were not coupled (`a₁₂ = 0`). -/
theorem kron_elim_kirchhoff (a11 a12 a22 u1 u2 p : R)
    (h1 : a11 + a12 + u1 = 0) (h2 : a12 + a22 + u2 = 0) (h3 : u1 + u2 + p = 0) :
    let K := kronElim p ⟨a11, a12, a12, a22⟩ u1 u2 u1 u2
    K.a + K.b = 0 ∧ K.c + K.d = 0 ∧ K.skew = 0 ∧ K.b = p * a12 - u1 * u2 := by
  simp only [kronElim, Step2.skew]
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination p * h1 - u1 * h3
  · linear_combination p * h2 - u2 * h3
  · ring
  · trivial

/-- Star–mesh elimination on `K₄`: a centre joined to three outer nodes by conductances
`g₁, g₂, g₃` (outer nodes otherwise unjoined). With pivot `S = g₁ + g₂ + g₃`, the cleared
reduced Laplacian `S · diag(g) - g gᵀ` has off-diagonal entries `-gᵢ gⱼ` (the mesh conductances
`gᵢ gⱼ / S`, cleared) and every row sums to zero. -/
theorem star_mesh_K4 (g1 g2 g3 : R) :
    let S := g1 + g2 + g3
    let L : Fin 3 → Fin 3 → R := fun i j =>
      (if i = j then S * ![g1, g2, g3] i else 0) - ![g1, g2, g3] i * ![g1, g2, g3] j
    (∀ i j, i ≠ j → L i j = -(![g1, g2, g3] i * ![g1, g2, g3] j)) ∧
    (∀ i, L i 0 + L i 1 + L i 2 = 0) ∧
    L 0 0 = g1 * (g2 + g3) ∧ L 1 1 = g2 * (g1 + g3) ∧ L 2 2 = g3 * (g1 + g2) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro i j hij
    simp [hij]
  · intro i
    fin_cases i <;> simp <;> ring
  all_goals simp; ring

/-- Directed elimination changes the gyrator channel by `u₂ v₁ - u₁ v₂`; in particular a
reciprocal two-port stays reciprocal under reciprocal elimination (`u = v`), and acquires a
non-reciprocal term exactly when `u₂ v₁ ≠ u₁ v₂`. -/
theorem kron_elim_skew (p : R) (M : Step2 R) (u1 u2 v1 v2 : R) :
    (kronElim p M u1 u2 v1 v2).skew = p * M.skew + (u2 * v1 - u1 * v2) ∧
    (M.skew = 0 → (kronElim p M u1 u2 u1 u2).skew = 0) := by
  simp only [kronElim, Step2.skew]
  refine ⟨by ring, fun h => ?_⟩
  linear_combination p * h

/-! ## 3. Tetrahedral drift cancellation -/

/-- The four bond vectors from the centre of a regular tetrahedron inscribed in a cube. -/
def tetBond : Fin 4 → R × R × R
  | 0 => (1, 1, 1)
  | 1 => (1, -1, -1)
  | 2 => (-1, 1, -1)
  | 3 => (-1, -1, 1)

/-- Euclidean pairing on `R³`. -/
def dot3 (w e : R × R × R) : R := w.1 * e.1 + w.2.1 * e.2.1 + w.2.2 * e.2.2

/-- Over the four tetrahedral bonds every linear drift `⟨w, e⟩` sums to zero, while the
second moment is isotropic: `Σₖ ⟨w, eₖ⟩ ⟨w', eₖ⟩ = 4 ⟨w, w'⟩`. -/
theorem tetrahedral_drift_cancels_and_isotropic (w w' : R × R × R) :
    (dot3 w (tetBond 0) + dot3 w (tetBond 1) + dot3 w (tetBond 2) + dot3 w (tetBond 3) = 0) ∧
    (dot3 w (tetBond 0) * dot3 w' (tetBond 0) + dot3 w (tetBond 1) * dot3 w' (tetBond 1) +
      dot3 w (tetBond 2) * dot3 w' (tetBond 2) + dot3 w (tetBond 3) * dot3 w' (tetBond 3)
      = 4 * dot3 w w') := by
  obtain ⟨x, y, z⟩ := w
  obtain ⟨x', y', z'⟩ := w'
  simp only [dot3, tetBond]
  constructor <;> ring

/-- Unimodular uniaxial cometric: with `t` invertible, the exponents `(-2, -2, 4)` have zero sum
and the cometric `diag(t⁻², t⁻², t⁴)` has determinant one. -/
theorem unimodular_uniaxial_cometric (t tInv : R) (h : t * tInv = 1) :
    tInv ^ 2 * tInv ^ 2 * t ^ 4 = 1 ∧ ((-2 : ℤ) + (-2) + 4 = 0) := by
  refine ⟨?_, by norm_num⟩
  calc tInv ^ 2 * tInv ^ 2 * t ^ 4 = (t * tInv) ^ 4 := by ring
    _ = 1 := by rw [h, one_pow]

/-! ## 4. Sweedler geometric mean -/

/-- In a strictly ordered commutative ring, with `M_Z, s > 0` and `M_R = M_Z s^{14}`, the scale
`M_Z s^7` is the unique positive `x` with `x² = M_Z M_R`. -/
theorem sweedler_geometric_mean_unique
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (MZ s MR x : R) (hMZ : 0 < MZ) (hs : 0 < s) (hMR : MR = MZ * s ^ 14) :
    (MZ * s ^ 7) ^ 2 = MZ * MR ∧ (0 < x → x ^ 2 = MZ * MR → x = MZ * s ^ 7) := by
  have hsq : (MZ * s ^ 7) ^ 2 = MZ * MR := by rw [hMR]; ring
  refine ⟨hsq, fun hx hx2 => ?_⟩
  have hy : 0 < MZ * s ^ 7 := mul_pos hMZ (pow_pos hs 7)
  have h : x ^ 2 = (MZ * s ^ 7) ^ 2 := by rw [hx2, hsq]
  exact (sq_eq_sq₀ hx.le hy.le).mp h

/-! ## 5. The Euler operator `q ∂_q` on `R[q, q⁻¹]` -/

open LaurentPolynomial

/-- The Euler operator `q ∂_q` on Laurent polynomials, defined on coefficients: the monomial
`a T n` goes to `(n a) T n`, extended additively. It is a ring-level additive map (`→+`), not a
module map: `R`-linearity is the special case `euler_C_mul` of the Leibniz rule. -/
noncomputable def euler (R : Type*) [CommRing R] : R[T;T⁻¹] →+ R[T;T⁻¹] :=
  (Finsupp.liftAddHom fun n : ℤ =>
    (AddMonoidHom.mulRight (T n : R[T;T⁻¹])).comp
      ((C : R →+* R[T;T⁻¹]).toAddMonoidHom.comp (AddMonoidHom.mulLeft (n : R)))).comp
    AddMonoidAlgebra.coeffAddEquiv.toAddMonoidHom

theorem euler_C_mul_T (a : R) (n : ℤ) :
    euler R (C a * T n) = (n : R) • (C a * T n) := by
  rw [← single_eq_C_mul_T, euler, AddMonoidHom.comp_apply]
  rw [show AddMonoidAlgebra.coeffAddEquiv.toAddMonoidHom (AddMonoidAlgebra.single n a) =
    Finsupp.single n a from rfl, Finsupp.liftAddHom_apply_single]
  simp only [AddMonoidHom.coe_comp, Function.comp_apply, AddMonoidHom.coe_mulLeft,
    RingHom.toAddMonoidHom_eq_coe, AddMonoidHom.coe_coe, AddMonoidHom.coe_mulRight, map_mul]
  rw [single_eq_C_mul_T, smul_eq_C_mul, mul_assoc]

theorem euler_T (n : ℤ) : euler R (T n) = (n : R) • T n := by
  have h := euler_C_mul_T (R := R) 1 n
  rwa [map_one, one_mul] at h

/-- `q ∂_q` is a derivation of `R[q, q⁻¹]`: `E(f g) = E(f) g + f E(g)`. -/
theorem euler_leibniz (f g : R[T;T⁻¹]) :
    euler R (f * g) = euler R f * g + f * euler R g := by
  induction f using LaurentPolynomial.induction_on' with
  | add f₁ f₂ h₁ h₂ => rw [add_mul, map_add, h₁, h₂, map_add]; ring
  | C_mul_T m a =>
    induction g using LaurentPolynomial.induction_on' with
    | add g₁ g₂ h₁ h₂ => rw [mul_add, map_add, h₁, h₂, map_add]; ring
    | C_mul_T n b =>
      have hmul : C a * T m * (C b * T n) = C (a * b) * T (m + n) := by
        rw [map_mul, T_add]; ring
      rw [hmul, euler_C_mul_T, euler_C_mul_T, euler_C_mul_T, smul_mul_assoc, mul_smul_comm,
        hmul, ← add_smul]
      push_cast
      ring_nf

/-- `q ∂_q` kills constants. -/
theorem euler_C (a : R) : euler R (C a) = 0 := by
  have h := euler_C_mul_T (R := R) a 0
  rw [T_zero, mul_one] at h
  rw [h]; simp

/-- `q ∂_q` is `R`-linear: `E(a f) = a E(f)` for a constant `a`, from the Leibniz rule. -/
theorem euler_C_mul (a : R) (f : R[T;T⁻¹]) : euler R (C a * f) = C a * euler R f := by
  rw [euler_leibniz, euler_C, zero_mul, zero_add]

/-- The quantum-pressure factors as Laurent polynomials in `q = T 1`. -/
noncomputable def qPressureBulkL (R : Type*) [CommRing R] : R[T;T⁻¹] := 2 - (T 1 + T (-1))
noncomputable def hL (R : Type*) [CommRing R] : R[T;T⁻¹] := T 1 - T (-1)
noncomputable def dL (R : Type*) [CommRing R] : R[T;T⁻¹] := T 1 + T (-1)
noncomputable def hbarL (R : Type*) [CommRing R] : R[T;T⁻¹] := 1 - T (-1)
noncomputable def hbarBarL (R : Type*) [CommRing R] : R[T;T⁻¹] := 1 - T 1

theorem euler_one : euler R (1 : R[T;T⁻¹]) = 0 := by
  rw [← T_zero, euler_T]; simp

/-- Euler identities of Rows 33–35 in `R[q, q⁻¹]`: `ħ_q ħ̄_q = Q_bulk = -q ħ_q²`;
`q ∂_q (-Q_bulk) = h_q`; `q ∂_q h_q = d_q`; `q ∂_q ħ_q = q⁻¹ = 1 - ħ_q`; and
`-Q_bulk · q⁻² = (q - 1)² q⁻³`. -/
theorem euler_quantum_pressure_identities :
    hbarL R * hbarBarL R = qPressureBulkL R ∧
    qPressureBulkL R = -(T 1 * hbarL R ^ 2) ∧
    euler R (-qPressureBulkL R) = hL R ∧
    euler R (hL R) = dL R ∧
    euler R (hbarL R) = T (-1) ∧
    -qPressureBulkL R * T (-2) = (T 1 - 1) ^ 2 * T (-3) := by
  have h11 : (T 1 * T (-1) : R[T;T⁻¹]) = 1 := by rw [← T_add]; simp
  have hm2 : (T (-2) : R[T;T⁻¹]) = T (-1) * T (-1) := by rw [← T_add]; norm_num
  have hm3 : (T (-3) : R[T;T⁻¹]) = T (-1) * T (-1) * T (-1) := by
    rw [← T_add, ← T_add]; norm_num
  have e1 : euler R (T 1) = T 1 := by rw [euler_T]; simp
  have em1 : euler R (T (-1)) = -T (-1) := by rw [euler_T]; simp
  have e2 : euler R (2 : R[T;T⁻¹]) = 0 := by
    rw [show (2 : R[T;T⁻¹]) = 1 + 1 by norm_num, map_add, euler_one, add_zero]
  simp only [qPressureBulkL, hL, dL, hbarL, hbarBarL]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · linear_combination h11
  · linear_combination (T (-1) - 2) * h11
  · rw [map_neg, map_sub, map_add, e1, em1, e2]; ring
  · rw [map_sub, e1, em1]; ring
  · rw [map_sub, euler_one, em1]; ring
  · rw [hm2, hm3]
    linear_combination (2 * T (-1) * T (-1) - T 1 * T (-1) * T (-1)) * h11

/-! ## 6. Packages for the two propositions -/

/-- `prop:two-port-transfer-channel-calculus`: commutator gyrator of reciprocal steps,
commutation criterion, Kirchhoff-preserving Kron elimination with contact `-u₁ u₂`, `K₄`
star–mesh elimination, and the directed-elimination skew. -/
theorem two_port_transfer_channel_package :
    (∀ a1 c1 d1 a2 c2 d2 : R,
      ((symStep a1 c1 d1).mul (symStep a2 c2 d2)).skew = (a1 - d1) * c2 - c1 * (a2 - d2) ∧
      ((symStep a1 c1 d1).mul (symStep a2 c2 d2) = (symStep a2 c2 d2).mul (symStep a1 c1 d1) ↔
        (a1 - d1) * c2 = c1 * (a2 - d2))) ∧
    (∀ a11 a12 a22 u1 u2 p : R, a11 + a12 + u1 = 0 → a12 + a22 + u2 = 0 → u1 + u2 + p = 0 →
      let K := kronElim p ⟨a11, a12, a12, a22⟩ u1 u2 u1 u2
      K.a + K.b = 0 ∧ K.c + K.d = 0 ∧ K.skew = 0 ∧ K.b = p * a12 - u1 * u2) ∧
    (∀ g1 g2 g3 : R, ∀ i : Fin 3,
      let S := g1 + g2 + g3
      let L : Fin 3 → Fin 3 → R := fun i j =>
        (if i = j then S * ![g1, g2, g3] i else 0) - ![g1, g2, g3] i * ![g1, g2, g3] j
      L i 0 + L i 1 + L i 2 = 0) ∧
    (∀ (p : R) (M : Step2 R) (u1 u2 v1 v2 : R),
      (kronElim p M u1 u2 v1 v2).skew = p * M.skew + (u2 * v1 - u1 * v2)) :=
  ⟨fun a1 c1 d1 a2 c2 d2 => ⟨(sym_product_skew_and_commutator a1 c1 d1 a2 c2 d2).1,
      sym_commute_iff a1 c1 d1 a2 c2 d2⟩,
    fun a11 a12 a22 u1 u2 p h1 h2 h3 => kron_elim_kirchhoff a11 a12 a22 u1 u2 p h1 h2 h3,
    fun g1 g2 g3 i => (star_mesh_K4 g1 g2 g3).2.1 i,
    fun p M u1 u2 v1 v2 => (kron_elim_skew p M u1 u2 v1 v2).1⟩

/-- `prop:tetrahedral-drift-sweedler-mean-and-euler-operator`: tetrahedral drift cancellation
with isotropic second moment and unimodular uniaxial cometric, the positive Sweedler geometric
mean and its uniqueness, and the Euler derivation identities of Rows 33–35 in `R[q, q⁻¹]`. -/
theorem tetrahedral_sweedler_euler_package
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] :
    (∀ w w' : R × R × R,
      dot3 w (tetBond 0) + dot3 w (tetBond 1) + dot3 w (tetBond 2) + dot3 w (tetBond 3) = 0 ∧
      dot3 w (tetBond 0) * dot3 w' (tetBond 0) + dot3 w (tetBond 1) * dot3 w' (tetBond 1) +
        dot3 w (tetBond 2) * dot3 w' (tetBond 2) + dot3 w (tetBond 3) * dot3 w' (tetBond 3)
        = 4 * dot3 w w') ∧
    (∀ t tInv : R, t * tInv = 1 → tInv ^ 2 * tInv ^ 2 * t ^ 4 = 1 ∧ ((-2 : ℤ) + (-2) + 4 = 0)) ∧
    (∀ MZ s MR : S, 0 < MZ → 0 < s → MR = MZ * s ^ 14 →
      (MZ * s ^ 7) ^ 2 = MZ * MR ∧ (∀ x : S, 0 < x → x ^ 2 = MZ * MR → x = MZ * s ^ 7)) ∧
    ((∀ n : ℤ, euler R (T n) = (n : R) • T n) ∧
      (∀ (a : R) (f : R[T;T⁻¹]), euler R (C a * f) = C a * euler R f) ∧
      (∀ f g : R[T;T⁻¹], euler R (f * g) = euler R f * g + f * euler R g)) ∧
    (hbarL R * hbarBarL R = qPressureBulkL R ∧
      qPressureBulkL R = -(T 1 * hbarL R ^ 2) ∧
      euler R (-qPressureBulkL R) = hL R ∧
      euler R (hL R) = dL R ∧
      euler R (hbarL R) = T (-1) ∧
      -qPressureBulkL R * T (-2) = (T 1 - 1) ^ 2 * T (-3)) :=
  ⟨tetrahedral_drift_cancels_and_isotropic,
    unimodular_uniaxial_cometric,
    fun MZ s MR hMZ hs hMR =>
      ⟨(sweedler_geometric_mean_unique MZ s MR (MZ * s ^ 7) hMZ hs hMR).1,
        fun x hx hx2 => (sweedler_geometric_mean_unique MZ s MR x hMZ hs hMR).2 hx hx2⟩,
    ⟨euler_T, euler_C_mul, euler_leibniz⟩,
    euler_quantum_pressure_identities⟩

end QOU.StandardModel.TransferChannelCalculus

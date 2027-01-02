import QOU.MassTheory.UniversalExtendedClass
import QOU.MassTheory.FiveTwoShapeBlochClass
import QOU.Core.ExtendedBlochTurn
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.Algebra.Group.Int.Defs

/-!
# The universal extended Bloch class of the knot `5₂`

The complement of `5₂` has an ideal triangulation with three tetrahedra. Its gluing equations are the
homomorphism `fiveTwo : ℤ⁴ → ExpVec (Fin 3)`: two edges, the meridian and the longitude.

* `omega_fiveTwo`: the pairing of two equations is twice the intersection number of their cusp curves.
* `solEquiv`, `ringEquiv`: a solution over a commutative ring `R` is one element `ε` of `R` with
  `ε³ + ε² = 1`, and **the universal gluing ring is `ℤ[x]/(x³ + x² − 1)`**. All three shapes are `ε³`, and
  `1 − ε³ = ε²`.
* `extClass_mem`: the extended class of every flattened solution is in the extended Bloch group. No
  denominator is needed.
* `flatSol`: **a flattening over every commutative ring.** The logarithms are integers, in units of `log ε`:
  `log z = 3` and `log (1 − z) = 2`. No function is evaluated.
* `snappy`, `combo_snappy`, `orderedClass`: the same triangulation with the labels of SnapPy, where the
  middle tetrahedron is turned by one step. Its equations hold for the turned logarithms
  `(3, −2, 3)` and `(2, 1, 2)`. The meridian equation then has the sign `−1`, so logarithms are read up to
  sign.
* `point`, `mirror_ordered`: a homomorphism `R → S` and one logarithm of `ε` carry the class to `S`. The
  mirror image is the same class over `R`, with the opposite sign, at the conjugate point.

The equations come from SnapPy (`Manifold('5_2')`). They have the same solutions, over every commutative ring, as
the gluing that is proved to be the complement of `5₂` (`exists_solution_iff` in
`QOU/MassTheory/FiveTwoGluingSolutions.lean`).

-- Ref: [neumann-zagier1985] Neumann, Zagier, Volumes of hyperbolic three-manifolds, Topology 24 (1985) 307-332.
-- Ref: [neumann2004] Neumann, Extended Bloch group and the Cheeger-Chern-Simons class, Geom. Topol. 8 (2004) 413-474, §4.
-/

set_option autoImplicit false

namespace QOU.Archimedean.FiveTwoUniversalClass

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass
  QOU.Archimedean.PreBlochRingHom QOU.Core.GluingLattice QOU.Archimedean.FiveTwoShapeBloch
  QOU.Archimedean.UniversalGluingRing QOU.Core.ExtendedBlochRing Polynomial

noncomputable section

/-! ### The equations -/

/-- **The gluing equations of `5₂`.** The element `(r, s, m, l)` is `r` and `s` times two edges, `m` times
the meridian and `l` times the longitude. -/
def fiveTwo : ℤ × ℤ × ℤ × ℤ →+ ExpVec (Fin 3) :=
  AddMonoidHom.mk' (fun x =>
    (![-x.2.1 - x.2.2.1 + 5 * x.2.2.2, -2 * x.1 + 2 * x.2.1 + x.2.2.1 - 2 * x.2.2.2, -x.2.1 - x.2.2.2],
      ![x.1 - 3 * x.2.2.2, x.1 - x.2.2.2, x.1 + x.2.2.2])) fun x y => by
    refine Prod.ext (funext fun i => ?_) (funext fun i => ?_) <;> fin_cases i <;> simp <;> ring

section Coordinates

variable (r s m l : ℤ)

theorem fiveTwo_z₀ : (fiveTwo (r, s, m, l)).1 0 = -s - m + 5 * l := rfl
theorem fiveTwo_z₁ : (fiveTwo (r, s, m, l)).1 1 = -2 * r + 2 * s + m - 2 * l := rfl
theorem fiveTwo_z₂ : (fiveTwo (r, s, m, l)).1 2 = -s - l := rfl
theorem fiveTwo_c₀ : (fiveTwo (r, s, m, l)).2 0 = r - 3 * l := rfl
theorem fiveTwo_c₁ : (fiveTwo (r, s, m, l)).2 1 = r - l := rfl
theorem fiveTwo_c₂ : (fiveTwo (r, s, m, l)).2 2 = r + l := rfl

end Coordinates

/-- **The symplectic relation**: the pairing of two equations is twice the intersection number of their
cusp curves. The edges pair to zero with everything. -/
theorem omega_fiveTwo (r s m l r' s' m' l' : ℤ) :
    omega (fiveTwo (r, s, m, l)) (fiveTwo (r', s', m', l')) = 2 * (m * l' - l * m') := by
  simp only [omega, fiveTwo_z₀, fiveTwo_z₁, fiveTwo_z₂, fiveTwo_c₀, fiveTwo_c₁,
    fiveTwo_c₂, Fin.sum_univ_three]
  ring

/-- The combination of logarithms in an equation. -/
theorem combo_fiveTwo {E : Type*} [AddCommGroup E] (e f : Fin 3 → E) (r s m l : ℤ) :
    combo e f (fiveTwo (r, s, m, l)) =
      r • (f 0 + f 1 + f 2 - (2 : ℤ) • e 1) + s • ((2 : ℤ) • e 1 - e 0 - e 2) + m • (e 1 - e 0) +
        l • ((5 : ℤ) • e 0 - (2 : ℤ) • e 1 - e 2 - (3 : ℤ) • f 0 - f 1 + f 2) := by
  simp only [combo_apply, fiveTwo_z₀, fiveTwo_z₁, fiveTwo_z₂, fiveTwo_c₀, fiveTwo_c₁,
    fiveTwo_c₂, Fin.sum_univ_three]
  module

/-! ### The solutions -/

variable {R : Type*} [CommRing R]

/-- All three shapes are equal. -/
theorem sol_eq (s : Solution R fiveTwo) (i : Fin 3) : (s.w i : R) = s.w 0 := by
  have hm : s.w 1 = s.w 0 := by
    have h := s.rows (0, 0, 1, 0)
    simp only [fiveTwo_z₀, fiveTwo_z₁, fiveTwo_z₂, fiveTwo_c₀, fiveTwo_c₁,
      fiveTwo_c₂, Fin.prod_univ_three] at h
    norm_num at h
    exact (inv_mul_eq_one.1 h).symm
  have hs : s.w 2 = s.w 0 := by
    have h := s.rows (0, 1, 0, 0)
    simp only [fiveTwo_z₀, fiveTwo_z₁, fiveTwo_z₂, fiveTwo_c₀, fiveTwo_c₁,
      fiveTwo_c₂, Fin.prod_univ_three, hm] at h
    norm_num at h
    rw [mul_inv_eq_one] at h
    rw [← h, pow_two, inv_mul_cancel_left]
  fin_cases i
  · rfl
  · exact congrArg Units.val hm
  · exact congrArg Units.val hs

/-- The shape is a root of `y³ − 2y² + 3y − 1`. -/
theorem sol_root (s : Solution R fiveTwo) :
    (s.w 0 : R) ^ 3 - 2 * (s.w 0 : R) ^ 2 + 3 * s.w 0 - 1 = 0 := by
  have hw : ∀ i, s.w i = s.w 0 := fun i => Units.ext (sol_eq s i)
  have hw' : ∀ i, s.w' i = s.w' 0 := fun i => Units.ext (by rw [s.hw', s.hw', sol_eq])
  have h := s.rows (1, 0, 0, 0)
  simp only [fiveTwo_z₀, fiveTwo_z₁, fiveTwo_z₂, fiveTwo_c₀, fiveTwo_c₁,
      fiveTwo_c₂, Fin.prod_univ_three, hw 1, hw 2, hw' 1, hw' 2] at h
  norm_num at h
  have h2 : s.w' 0 * s.w' 0 * s.w' 0 = s.w 0 ^ 2 := by
    rw [← mul_right_inj (s.w 0 ^ 2)⁻¹, inv_mul_cancel, ← h]
    simp only [mul_assoc, mul_left_comm]
  have h3 := congrArg Units.val h2
  simp only [Units.val_mul, Units.val_pow_eq_pow_val, s.hw'] at h3
  linear_combination -h3

variable {ε : R} (h : ε ^ 3 + ε ^ 2 - 1 = 0)

/-- The root `ε` as a unit, with inverse `ε + ε²`. -/
def unitEps : Rˣ :=
  ⟨ε, ε + ε ^ 2, by linear_combination h, by linear_combination h⟩

theorem unitEps_pow (n : ℕ) : ((unitEps h ^ n : Rˣ) : R) = ε ^ n := Units.val_pow_eq_pow_val _ _

/-- The cube of `y² − y + 1` is `y`. -/
theorem cube_eq {y : R} (hy : y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0) : (y ^ 2 - y + 1) ^ 3 = y := by
  linear_combination (y ^ 3 - y ^ 2 + y - 1) * hy

/-- The solution at a root `ε` of `x³ + x² − 1`. -/
def rootSol : Solution R fiveTwo where
  w _ := unitEps h ^ 3
  w' _ := unitEps h ^ 2
  hw' _ := by
    rw [unitEps_pow, unitEps_pow]
    linear_combination h
  rows := by
    rintro ⟨r, s, m, l⟩
    simp only [fiveTwo_z₀, fiveTwo_z₁, fiveTwo_z₂, fiveTwo_c₀, fiveTwo_c₁,
      fiveTwo_c₂, Fin.prod_univ_three, ← zpow_natCast, ← zpow_mul,
      ← zpow_add]
    refine (congrArg (unitEps h ^ ·) ?_).trans (zpow_zero _)
    push_cast
    ring

/-- **Solutions over `R` are the roots of `x³ + x² − 1` in `R`.** -/
def solEquiv : Solution R fiveTwo ≃ {ε : R // ε ^ 3 + ε ^ 2 - 1 = 0} where
  toFun s := ⟨(s.w 0 : R) ^ 2 - s.w 0 + 1, by
    linear_combination ((s.w 0 : R) ^ 3 - (s.w 0 : R) ^ 2 + 2 * s.w 0 - 1) * sol_root s⟩
  invFun ε := rootSol ε.2
  left_inv s := Solution.ext_w fun i => by
    rw [sol_eq s i]
    exact (unitEps_pow _ 3).trans (cube_eq (sol_root s))
  right_inv ε := Subtype.ext (by
    have h := ε.2
    change ((unitEps h ^ 3 : Rˣ) : R) ^ 2 - ((unitEps h ^ 3 : Rˣ) : R) + 1 = ε
    rw [unitEps_pow]
    linear_combination ((ε : R) ^ 3 - (ε : R) ^ 2 + ε - 1) * h)

/-- The polynomial `x³ + x² − 1`. -/
def poly : ℤ[X] := X ^ 3 + X ^ 2 - 1

theorem eval₂_poly {S : Type*} [CommRing S] (f : ℤ →+* S) (r : S) :
    poly.eval₂ f r = r ^ 3 + r ^ 2 - 1 := by
  simp [poly]

theorem root_eq : (AdjoinRoot.root poly) ^ 3 + (AdjoinRoot.root poly) ^ 2 - 1 = 0 :=
  (eval₂_poly _ _).symm.trans (AdjoinRoot.eval₂_root poly)

/-- **The universal gluing ring of `5₂` is `ℤ[x]/(x³ + x² − 1)`.** -/
def ringEquiv : GluingRing fiveTwo ≃+* AdjoinRoot poly :=
  RingEquiv.ofRingHom (lift (rootSol root_eq))
    (AdjoinRoot.lift (Int.castRingHom _) _
      ((eval₂_poly _ _).trans (solEquiv (univ fiveTwo)).2))
    (by
      refine AdjoinRoot.ringHom_ext (RingHom.ext_int _ _) ?_
      rw [RingHom.comp_apply, AdjoinRoot.lift_root]
      change lift _ (((univ fiveTwo).w 0 : GluingRing fiveTwo) ^ 2 - ((univ fiveTwo).w 0 : GluingRing fiveTwo) + 1) = _
      rw [map_add, map_sub, map_pow, map_one, lift_univ_w]
      exact congrArg Subtype.val (solEquiv.right_inv ⟨_, root_eq⟩))
    (by
      refine UniversalGluingRing.hom_ext fun i => ?_
      rw [RingHom.comp_apply, lift_univ_w]
      change AdjoinRoot.lift _ _ _ ((unitEps root_eq ^ 3 : (AdjoinRoot poly)ˣ) : AdjoinRoot poly) = _
      rw [unitEps_pow, map_pow, AdjoinRoot.lift_root]
      exact (cube_eq (sol_root _)).trans (sol_eq _ i).symm)

/-- **The class of every solution is `3[y]`.** -/
theorem blochClass_eq [Nontrivial R] [DecidableEq R] (s : Solution R fiveTwo) :
    s.blochClass = fiveTwoClass (s.w 0 : R) := by
  rw [Solution.blochClass, fiveTwoClass]
  congr 1
  funext i
  rw [sol_eq]
  fin_cases i <;> rfl

/-! ### The extended class -/

section Flattened

variable {E : Type*} [AddCommGroup E] {D : LogData R E}

/-- The logarithms of a flattened solution: `e₀ = e₁ = e₂` and `f₀ + f₁ + f₂ = 2 e₀`. -/
theorem flat_eqs (s : FlatSolution D fiveTwo) :
    s.e 1 = s.e 0 ∧ s.e 2 = s.e 0 ∧ s.f 0 + s.f 1 + s.f 2 = (2 : ℤ) • s.e 0 := by
  have h1 := s.rows (0, 0, 1, 0)
  have h2 := s.rows (0, 1, 0, 0)
  have h3 := s.rows (1, 0, 0, 0)
  simp only [combo_fiveTwo, one_zsmul, zero_zsmul, zero_add, add_zero] at h1 h2 h3
  have e1 := sub_eq_zero.1 h1
  rw [e1] at h2 h3
  refine ⟨e1, ?_, sub_eq_zero.1 h3⟩
  rw [two_zsmul, add_sub_cancel_right] at h2
  exact (sub_eq_zero.1 h2).symm

/-- **The extended class of every flattened solution of `5₂` is in the extended Bloch group.** -/
theorem extClass_mem (s : FlatSolution D fiveTwo) : extClass s ∈ ExtBloch D := by
  obtain ⟨h1, h2, h3⟩ := flat_eqs s
  rw [ExtBloch, AddMonoidHom.mem_ker, extClass, map_sum]
  simp only [dehn_of, FlatSolution.flat, Fin.sum_univ_three]
  rw [h1, h2, ← map_add, ← map_add, h3, map_zsmul, QOU.Core.AlternatingSquare.wedge_self, zsmul_zero]

/-- **The universal extended class of `5₂` is in the extended Bloch group.** -/
theorem extUniv_mem : extUniv fiveTwo ∈ ExtBloch (univLog fiveTwo) := extClass_mem _

/-! ### The labels of SnapPy -/

/-- The exponents after a turn of the middle tetrahedron. -/
def turnMiddle (v : ExpVec (Fin 3)) : ExpVec (Fin 3) :=
  (![v.1 0, -v.1 1 - v.2 1, v.1 2], ![v.2 0, v.1 1, v.2 2])

/-- **The gluing equations of `5₂` with the labels of SnapPy.** The rows of the two edges, the meridian and
the longitude are the values at the four unit vectors. -/
theorem snappy : turnMiddle (fiveTwo (1, 0, 0, 0)) = (![0, 1, 0], ![1, -2, 1]) ∧
    turnMiddle (fiveTwo (0, 1, 0, 0)) = (![-1, -2, -1], ![0, 2, 0]) ∧
    turnMiddle (fiveTwo (0, 0, 1, 0)) = (![-1, -1, 0], ![0, 1, 0]) ∧
    turnMiddle (fiveTwo (0, 0, 0, 1)) = (![5, 3, -1], ![-3, -2, 1]) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide

/-- **The turned logarithms satisfy the equations with the labels of SnapPy.** -/
theorem combo_snappy (s : FlatSolution D fiveTwo) (x : ℤ × ℤ × ℤ × ℤ) :
    combo ![s.e 0, -s.f 1, s.e 2] ![s.f 0, s.e 1 - s.f 1, s.f 2] (turnMiddle (fiveTwo x)) = 0 := by
  rw [← s.rows x]
  simp only [combo_apply, Fin.sum_univ_three]
  change (fiveTwo x).1 0 • s.e 0 + (fiveTwo x).2 0 • s.f 0 +
      ((-(fiveTwo x).1 1 - (fiveTwo x).2 1) • -s.f 1 + (fiveTwo x).1 1 • (s.e 1 - s.f 1)) +
      ((fiveTwo x).1 2 • s.e 2 + (fiveTwo x).2 2 • s.f 2) = _
  module

/-- **The extended class with the labels of SnapPy**: the middle tetrahedron is turned. -/
def orderedClass (hs : (-1 : Rˣ) ∈ D.sgn) (s : FlatSolution D fiveTwo) : ExtPre D :=
  ExtPre.of (s.flat 0) + ExtPre.of (s.flat 2) + ExtPre.of ((s.flat 1).turn hs)

/-- It is in the extended Bloch group. -/
theorem orderedClass_mem (hs : (-1 : Rˣ) ∈ D.sgn) (s : FlatSolution D fiveTwo) :
    orderedClass hs s ∈ ExtBloch D := by
  refine add_turn_mem hs _ ?_
  have h := extClass_mem s
  rw [extClass, Fin.sum_univ_three] at h
  convert h using 1
  abel

end Flattened

/-! ### The flattening over every ring -/

/-- The powers of one unit as logarithm data: `n` is the logarithm of `v ^ n`. -/
def powLog (v : Rˣ) (S : Subgroup Rˣ) : LogData R ℤ where
  ex := zmultiplesHom (Additive Rˣ) (Additive.ofMul v)
  sgn := S

theorem isLog_pow (v : Rˣ) (S : Subgroup Rˣ) (n : ℕ) :
    (powLog v S).IsLog (n : ℤ) ((v ^ n : Rˣ) : R) :=
  ⟨1, one_mem _, by
    rw [one_mul, powLog, zmultiplesHom_apply, toMul_zsmul, toMul_ofMul, zpow_natCast]⟩

/-- **The flattening of `5₂` over every commutative ring**: in units of `log ε`, `log z = 3` and
`log (1 − z) = 2` for each tetrahedron. -/
def flatSol (S : Subgroup Rˣ) : FlatSolution (powLog (unitEps h) S) fiveTwo where
  sol := rootSol h
  e _ := 3
  f _ := 2
  he _ := isLog_pow _ _ 3
  hf _ := isLog_pow _ _ 2
  rows := by
    rintro ⟨r, s, m, l⟩
    rw [combo_fiveTwo]
    simp only [smul_eq_mul]
    ring

/-- The class of the flattening is `3[ε³; 3, 2]`, and it is in the extended Bloch group. -/
theorem flatSol_mem (S : Subgroup Rˣ) : extClass (flatSol h S) ∈ ExtBloch (powLog (unitEps h) S) :=
  extClass_mem _

/-! ### Points of the class over other rings -/

/-- **The extended class of `5₂` over `R`**, with integer logarithms in units of `log ε`, read up to sign,
and with the labels of SnapPy. -/
def ordered : ExtPre (powLog (unitEps h) (signs R)) :=
  orderedClass neg_one_mem_signs (flatSol h (signs R))

theorem ordered_mem : ordered h ∈ ExtBloch (powLog (unitEps h) (signs R)) := orderedClass_mem _ _

section Point

variable {S E : Type*} [CommRing S] [AddCommGroup E] {D : LogData S E} (hS : signs S ≤ D.sgn)
  (φ : R →+* S) {ℓ : E} (hℓ : ((D.ex ℓ).toMul : S) = φ ε)

/-- **A point**: a homomorphism `φ : R → S` and one logarithm `ℓ` of `φ ε` carry the integer logarithms to
the logarithms of `S`. -/
def point : Hom (powLog (unitEps h) (signs R)) D where
  ring := φ
  log := zmultiplesHom E ℓ
  ex_log n := by
    have e : Units.map (φ : R →* S) (unitEps h) = (D.ex ℓ).toMul := Units.ext hℓ.symm
    refine ⟨1, one_mem _, ?_⟩
    rw [one_mul, zmultiplesHom_apply, map_zsmul, toMul_zsmul, powLog, zmultiplesHom_apply, toMul_zsmul,
      toMul_ofMul, ← e, ← map_zpow]
    rfl
  sgn_le _ hs := hS (map_mem_signs φ hs)

/-- The flattening of one tetrahedron at a point: `[φ ε ^ 3; 3ℓ, 2ℓ]`. -/
def tile : Flat D := (point h hS φ hℓ).flat ((flatSol h (signs R)).flat 0)

theorem tile_z : (tile h hS φ hℓ).z = φ ε ^ 3 := by
  change φ ((unitEps h ^ 3 : Rˣ) : R) = _
  rw [unitEps_pow, map_pow]

theorem tile_e : (tile h hS φ hℓ).e = (3 : ℤ) • ℓ := rfl

theorem tile_f : (tile h hS φ hℓ).f = (2 : ℤ) • ℓ := rfl

include h in
/-- The relation at a point. -/
theorem map_eq : φ ε ^ 2 = 1 - φ ε ^ 3 := by
  have h1 := congrArg φ h
  simp only [map_sub, map_add, map_pow, map_one, map_zero] at h1
  linear_combination h1

/-- The class before the turn, at a point. -/
theorem map_extClass : map (point h hS φ hℓ) (extClass (flatSol h (signs R))) =
    3 • ExtPre.of (tile h hS φ hℓ) := by
  rw [extClass, map_sum, Fin.sum_univ_three, map_of, map_of, map_of]
  change ExtPre.of (tile h hS φ hℓ) + ExtPre.of (tile h hS φ hℓ) + ExtPre.of (tile h hS φ hℓ) = _
  abel

/-- **The class at a point.** -/
theorem map_ordered : map (point h hS φ hℓ) (ordered h) =
    2 • ExtPre.of (tile h hS φ hℓ) + ExtPre.of ((tile h hS φ hℓ).turn (hS neg_one_mem_signs)) := by
  have e : ordered h = ExtPre.of ((flatSol h (signs R)).flat 0) +
      ExtPre.of ((flatSol h (signs R)).flat 2) +
      ExtPre.of (((flatSol h (signs R)).flat 1).turn neg_one_mem_signs) := rfl
  rw [e, map_add, map_add, map_of, map_of, map_of, two_nsmul]
  exact congrArg (_ + ExtPre.of ·) (Hom.flat_turn (point h hS φ hℓ) neg_one_mem_signs (hS neg_one_mem_signs)
    ((flatSol h (signs R)).flat 1))

/-- **The mirror image is the same class over `R`, with the opposite sign, at the conjugate point.** Here
`χ` is an endomorphism of the logarithms of `S`, such as complex conjugation. -/
theorem mirror_ordered (χ : Hom D D)
    (hχ : ((D.ex (χ.log ℓ)).toMul : S) = (χ.ring.comp φ) ε) :
    mirrorOf χ (map (point h hS φ hℓ) (ordered h)) =
      -map (point h hS (χ.ring.comp φ) hχ) (ordered h) := by
  have e : χ.comp (point h hS φ hℓ) = point h hS (χ.ring.comp φ) hχ := by
    have h1 : χ.log.comp (zmultiplesHom E ℓ) = zmultiplesHom E (χ.log ℓ) := by
      ext; simp
    unfold Hom.comp point
    simp only [h1]
  rw [mirrorOf, AddMonoidHom.neg_apply, ← e, QOU.Core.ExtendedBlochRing.map_comp]
  rfl

end Point

end

end QOU.Archimedean.FiveTwoUniversalClass

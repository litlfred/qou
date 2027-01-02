import MathlibExt.TileIntegral.DegreeDeterminants
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Tactic.FinCases

/-!
# The figure-eight knot with strands of degree three: an exact solution

The regions of the closure of `σ₁ σ₂⁻¹ σ₁ σ₂⁻¹` get linear maps of a module of rank three with coefficients in `ℤ[ω]`, `ω² - ω + 1 = 0`: a parabolic representation of
the knot group in `SL₂`, plus the trivial one, between two fixed unipotent maps. All determinants that general position asks for have a norm that
divides `252 ^ 2`, where `252 = 4 · 9 · 7`. So over every commutative ring with such an `ω` in which `42` is a unit, the equations of degree three have a solution.
-/

set_option autoImplicit false

open MathlibExt.Elimination

namespace MathlibExt.TileIntegral.Degree

/-- The ring `ℤ[ω]` with `ω² = ω - 1`. -/
abbrev Eis : Type := QuadraticAlgebra ℤ (-1) 1

/-- The linear map with the coefficients `A i j`. -/
def ofCoef {S : Type*} [CommRing S] (A : Fin 3 → Fin 3 → S) : Module.End S (Fin 3 → S) where
  toFun s i := ∑ j, A i j * s j
  map_add' s t := by ext i; simp [mul_add, Finset.sum_add_distrib]
  map_smul' c s := by ext i; simp only [Finset.mul_sum, Pi.smul_apply, smul_eq_mul, mul_left_comm, RingHom.id_apply]

/-- The covector with the coefficients `a j`. -/
def ofRow {S : Type*} [CommRing S] (a : Fin 3 → S) : Module.Dual S (Fin 3 → S) where
  toFun s := ∑ j, a j * s j
  map_add' s t := by simp [mul_add, Finset.sum_add_distrib]
  map_smul' c s := by simp only [Finset.mul_sum, Pi.smul_apply, smul_eq_mul, mul_left_comm, RingHom.id_apply]

/-- The coefficients of the linear maps of the six regions, row by row. -/
def figureEightCoef : Fin 6 → Fin 3 → Fin 3 → Eis := ![
  ![![⟨1, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩], ![⟨0, -1⟩, ⟨2, -1⟩, ⟨-1, 0⟩], ![⟨1, -1⟩, ⟨-1, 1⟩, ⟨1, 0⟩]],
  ![![⟨2, -2⟩, ⟨1, 0⟩, ⟨0, 0⟩], ![⟨0, -1⟩, ⟨2, -1⟩, ⟨-1, 0⟩], ![⟨1, -1⟩, ⟨-1, 1⟩, ⟨1, 0⟩]],
  ![![⟨-1, 2⟩, ⟨0, -1⟩, ⟨0, 0⟩], ![⟨-2, 1⟩, ⟨2, -2⟩, ⟨-1, 0⟩], ![⟨1, -1⟩, ⟨-1, 1⟩, ⟨1, 0⟩]],
  ![![⟨2, -1⟩, ⟨1, 0⟩, ⟨0, 0⟩], ![⟨0, 0⟩, ⟨2, -1⟩, ⟨-1, 0⟩], ![⟨1, -1⟩, ⟨-1, 1⟩, ⟨1, 0⟩]],
  ![![⟨-2, 2⟩, ⟨1, -2⟩, ⟨0, 0⟩], ![⟨-2, 1⟩, ⟨2, -2⟩, ⟨-1, 0⟩], ![⟨1, -1⟩, ⟨-1, 1⟩, ⟨1, 0⟩]],
  ![![⟨0, 1⟩, ⟨1, -2⟩, ⟨0, 0⟩], ![⟨-1, 1⟩, ⟨2, -2⟩, ⟨-1, 0⟩], ![⟨1, -1⟩, ⟨-1, 1⟩, ⟨1, 0⟩]]]

/-- The linear maps of the six regions. -/
def figureEightMap (r : Fin 6) : Module.End Eis (Fin 3 → Eis) := ofCoef (figureEightCoef r)

/-- The covectors of the four meridians. -/
def figureEightCov : Fin 4 → Fin 3 → Eis := ![![⟨1, -2⟩, ⟨1, 0⟩, 0], ![⟨0, 1⟩, 0, 0], ![⟨-1, 1⟩, ⟨0, -1⟩, 0], ![⟨-2, 2⟩, ⟨0, -1⟩, 0]]

/-- The vectors of the four meridians. -/
def figureEightVec : Fin 4 → Fin 3 → Eis := ![![1, ⟨-1, 2⟩, ⟨0, 2⟩], ![0, 1, ⟨1, -1⟩], ![1, ⟨0, 1⟩, ⟨0, 1⟩], ![1, ⟨0, 2⟩, ⟨1, 1⟩]]

/-- The meridian of an arc. -/
def figureEightArc (e : Fin 6 × Fin 6) : Fin 4 :=
  if e = (0, 1) ∨ e = (2, 3) then 0 else if e = (1, 3) ∨ e = (4, 5) then 1 else if e = (3, 5) ∨ e = (2, 4) then 2 else 3

/-- The unit `ω`. -/
def omegaUnit : Eisˣ := ⟨⟨0, 1⟩, ⟨1, -1⟩, by decide, by decide⟩

instance {S : Type*} [CommRing S] {k : ℕ} {W : Type*} [AddCommGroup W] [Module S W] [DecidableEq W] : DecidableEq ((Fin k → S) →ₗ[S] W) := fun f f' =>
  decidable_of_iff (∀ j, f (Pi.single j 1) = f' (Pi.single j 1)) ⟨lin_ext, fun h _ => h ▸ rfl⟩

/-- **The colouring of the figure-eight knot in degree three.** -/
def figureEightColouring : Colouring 3 figureEight Eis where
  g := figureEightMap
  x e := ofRow (figureEightCov (figureEightArc e))
  v y := figureEightVec (figureEightArc ((figureEight y).lft, (figureEight y).bot))
  u y := figureEightVec (figureEightArc ((figureEight y).lft, (figureEight y).top))
  det r := by rw [← lead_ofEnd, show ∀ r, lead (ofEnd (figureEightMap r)) 3 = 1 by decide +kernel]; exact isUnit_one
  bot := by decide +kernel
  top := by decide +kernel
  z₁ := ![1, -omegaUnit, 1, 1]
  z₂ := ![1, 1, omegaUnit, 1]
  pos := by decide +kernel
  neg := by decide +kernel

/-- All determinants of general position have a norm that divides `252 ^ 2`. -/
theorem figureEight_dets : figureEightColouring.Dets fun x => QuadraticAlgebra.norm x ∣ 252 ^ 2 := by decide +kernel

/-- The leading minors of the six regions. -/
theorem figureEight_minors : ∀ r, lead (ofEnd (figureEightMap r)) 0 = 1 ∧
    lead (ofEnd (figureEightMap r)) 1 = (![1, ⟨2, -2⟩, ⟨-1, 2⟩, ⟨2, -1⟩, ⟨-2, 2⟩, ⟨0, 1⟩] : Fin 6 → Eis) r ∧
    lead (ofEnd (figureEightMap r)) 2 = (![⟨2, -1⟩, ⟨2, -3⟩, ⟨1, 1⟩, ⟨3, -3⟩, ⟨0, 1⟩, ⟨1, -1⟩] : Fin 6 → Eis) r ∧
    lead (ofEnd (figureEightMap r)) 3 = 1 := by decide +kernel

variable {R : Type*} [CommRing R]

/-- The map from `ℤ[ω]` to a ring with such an element. -/
def eisHom {ω : R} (h : ω ^ 2 - ω + 1 = 0) : Eis →+* R :=
  (QuadraticAlgebra.lift ⟨ω, by simp only [zsmul_eq_mul]; push_cast; linear_combination h⟩ : Eis →ₐ[ℤ] R).toRingHom

theorem eisHom_apply {ω : R} (h : ω ^ 2 - ω + 1 = 0) (a b : ℤ) : eisHom h ⟨a, b⟩ = a + b * ω := by
  simp [eisHom, QuadraticAlgebra.lift]

theorem isUnit_eisHom {ω : R} (h : ω ^ 2 - ω + 1 = 0) (hu : IsUnit (42 : R)) {x : Eis} (hx : QuadraticAlgebra.norm x ∣ 252 ^ 2) :
    IsUnit (eisHom h x) := by
  have h1 : x ∣ ((42 : Eis) ^ 2 * (6 : Eis) ^ 2) := by
    obtain ⟨y, hy⟩ := hx
    refine ⟨star x * (y : Eis), ?_⟩
    rw [← mul_assoc, ← QuadraticAlgebra.algebraMap_norm_eq_mul_star]
    have := congrArg (algebraMap ℤ Eis) hy
    rw [map_mul] at this
    rw [show ((y : ℤ) : Eis) = algebraMap ℤ Eis y from rfl, ← this]; decide +kernel
  have h6 : IsUnit (6 : R) := isUnit_of_dvd_unit ⟨7, by norm_num⟩ hu
  refine isUnit_of_dvd_unit (map_dvd (eisHom h) h1) ?_
  rw [map_mul, map_pow, map_pow, map_ofNat, map_ofNat]
  exact (hu.pow 2).mul (h6.pow 2)

/-- **An exact solution in degree three for the figure-eight knot**, over every commutative ring in which `ω² - ω + 1 = 0` and `42` is a unit.
The three charges of a region are `Δ₁`, `Δ₂ / Δ₁` and `1 / Δ₂`. -/
theorem figureEight_degreeThree {ω : R} (h : ω ^ 2 - ω + 1 = 0) (hu : IsUnit (42 : R)) :
    ∃ (z : States 3 figureEight (Additive Rˣ)) (g : GoodPoint z) (Δ₁ Δ₂ : Fin 6 → Rˣ),
      (∀ r, (Δ₁ r : R) = ![1, 2 - 2 * ω, 2 * ω - 1, 2 - ω, 2 * ω - 2, ω] r ∧ (Δ₂ r : R) = ![2 - ω, 2 - 3 * ω, 1 + ω, 3 - 3 * ω, ω, 1 - ω] r ∧
        (z.1.1 r 0).toMul = Δ₁ r ∧ (z.1.1 r 1).toMul = Δ₂ r / Δ₁ r ∧ (z.1.1 r 2).toMul = 1 / Δ₂ r) ∧
      ∀ m : States 3 figureEight ℤ, KeepsColours m → DegreePeak g m := by
  have H : (figureEightColouring.map (eisHom h)).General := Colouring.Dets.general (eisHom h)
    (figureEight_dets.imp (fun f r a ha => isUnit_eisHom h hu (f r a ha)) fun f =>
      ⟨fun y a ha => by
        obtain ⟨h1, h2, h3, h4, h5, h6⟩ := f.1 y a ha
        exact ⟨isUnit_eisHom h hu h1, isUnit_eisHom h hu h2, isUnit_eisHom h hu h3, isUnit_eisHom h hu h4, isUnit_eisHom h hu h5, isUnit_eisHom h hu h6⟩,
        fun y hs => (f.2.1 y hs).imp (fun f i hi j hj => isUnit_eisHom h hu (f i hi j hj)) fun f =>
          ⟨fun i hi j hj => isUnit_eisHom h hu (f.1 i hi j hj), fun i hi j hj => isUnit_eisHom h hu (f.2 i hi j hj)⟩,
        fun y hs => (f.2.2 y hs).imp (fun f i hi j hj => isUnit_eisHom h hu (f i hi j hj)) fun f =>
          ⟨fun i hi j hj => isUnit_eisHom h hu (f.1 i hi j hj), fun i hi j hj => isUnit_eisHom h hu (f.2 i hi j hj)⟩⟩)
  obtain ⟨-, hp⟩ := Colouring.colouring_peak H closed_examples.1
  have m : ∀ r a, a ≤ 3 → (toU ((figureEightColouring.map (eisHom h)).minor r a) : R) = eisHom h (lead (ofEnd (figureEightMap r)) a) := fun r a ha => by
    rw [toU_val (H.minor r a ha), Colouring.minor, ← lead_map, ← Colouring.ofEnd_map]; rfl
  have one : ∀ r a, a ≤ 3 → lead (ofEnd (figureEightMap r)) a = 1 → toU ((figureEightColouring.map (eisHom h)).minor r a) = 1 := fun r a ha e =>
    Units.ext (by rw [m r a ha, e, map_one, Units.val_one])
  refine ⟨_, (Colouring.solution H).good, fun r => toU ((figureEightColouring.map (eisHom h)).minor r 1),
    fun r => toU ((figureEightColouring.map (eisHom h)).minor r 2), fun r => ?_, hp⟩
  obtain ⟨m0, m1, m2, m3⟩ := figureEight_minors r
  refine ⟨?_, ?_, ?_, rfl, ?_⟩
  · rw [m r 1 (by omega), m1]
    fin_cases r <;> simp [eisHom_apply] <;> ring
  · rw [m r 2 (by omega), m2]
    fin_cases r <;> simp [eisHom_apply] <;> ring
  · exact (congrArg _ (one r 0 (by omega) m0)).trans (div_one _)
  · exact congrArg (· / _) (one r 3 le_rfl m3)

end MathlibExt.TileIntegral.Degree

import MathlibExt.TileIntegral.DegreeFigureEight

/-!
# The trefoil with strands of degree three: a solution from permutations

The three arcs of the trefoil go to the three transpositions of the permutations of three things, which is a colouring with three colours. Transpositions are
reflections of a module of rank three. They have determinant `-1`, so the product of the three states of a strand is `-1`, and not `1`.
All determinants that general position asks for divide `210 ^ 4`. So the equations of degree three have such a solution over every commutative ring in
which `210` is a unit.
-/

set_option autoImplicit false

open MathlibExt.Elimination

namespace MathlibExt.TileIntegral.Degree

/-- The closure of the braid `σ₁³`: the trefoil. The regions are the left side, the right side, and the three between the two strands. -/
def trefoil : Fin 3 → Crossing (Fin 5) := ![⟨2, 1, 3, 0, 1⟩, ⟨3, 1, 4, 0, 1⟩, ⟨4, 1, 2, 0, 1⟩]

/-- The coefficients of the linear maps of the five regions, row by row. -/
def trefoilCoef : Fin 5 → Fin 3 → Fin 3 → ℤ := ![
  ![![1, 1, 3], ![1, 2, 4], ![-3, -6, -11]],
  ![![-5, -11, -26], ![4, 8, 19], ![-19, -38, -90]],
  ![![-3, -7, -17], ![4, 8, 19], ![-17, -34, -81]],
  ![![-2, -5, -11], ![1, 2, 4], ![-6, -12, -25]],
  ![![7, 13, 30], ![-5, -10, -23], ![23, 46, 106]]]

/-- The linear maps of the five regions. -/
def trefoilMap (r : Fin 5) : Module.End ℤ (Fin 3 → ℤ) := ofCoef (trefoilCoef r)

/-- The covectors of the three reflections. -/
def trefoilCov : Fin 3 → Fin 3 → ℤ := ![![1, 2, 5], ![-3, -6, -14], ![-2, -4, -9]]

/-- The vectors of the three reflections. -/
def trefoilVec : Fin 3 → Fin 3 → ℤ := ![![-1, 12, -5], ![0, -2, 1], ![-1, 10, -4]]

/-- The reflection of an arc. -/
def trefoilArc (e : Fin 5 × Fin 5) : Fin 3 := if e = (0, 2) ∨ e = (3, 1) then 0 else if e = (0, 3) ∨ e = (4, 1) then 1 else 2

/-- **The colouring of the trefoil by three reflections.** -/
def trefoilColouring : Colouring 3 trefoil ℤ where
  g := trefoilMap
  x e := ofRow (trefoilCov (trefoilArc e))
  v y := trefoilVec y
  u y := trefoilVec (y + 1)
  det r := by rw [← lead_ofEnd, Int.isUnit_iff]; revert r; decide +kernel
  bot := by decide +kernel
  top := by decide +kernel
  z₁ := 1
  z₂ := ![1, 1, -1]
  pos := by decide +kernel
  neg := by decide +kernel

/-- All determinants of general position divide `210 ^ 4`. -/
theorem trefoil_dets : trefoilColouring.Dets fun x => x ∣ 210 ^ 4 := by decide +kernel

theorem trefoil_closed : Closed trefoil := by unfold Closed; decide

/-- The leading minors of the five regions. -/
theorem trefoil_minors : ∀ r, lead (ofEnd (trefoilMap r)) 0 = 1 ∧ lead (ofEnd (trefoilMap r)) 1 = (![1, -5, -3, -2, 7] : Fin 5 → ℤ) r ∧
    lead (ofEnd (trefoilMap r)) 2 = (![1, 4, 4, 1, -5] : Fin 5 → ℤ) r ∧
    lead (ofEnd (trefoilMap r)) 3 = (![1, 1, -1, -1, -1] : Fin 5 → ℤ) r := by decide +kernel

variable {R : Type*} [CommRing R]

/-- **A solution in degree three for the trefoil whose states multiply to `-1` along every strand**, over every commutative ring in which `210` is a unit. The
three charges of a region are `Δ₁`, `Δ₂ / Δ₁` and `Δ₃ / Δ₂`. -/
theorem trefoil_degreeThree (hu : IsUnit (210 : R)) :
    ∃ (z : States 3 trefoil (Additive Rˣ)) (g : GoodPoint z) (Δ₁ Δ₂ Δ₃ : Fin 5 → Rˣ),
      (∀ r, (Δ₁ r : R) = ![1, -5, -3, -2, 7] r ∧ (Δ₂ r : R) = ![1, 4, 4, 1, -5] r ∧ (Δ₃ r : R) = ![1, 1, -1, -1, -1] r ∧
        (z.1.1 r 0).toMul = Δ₁ r ∧ (z.1.1 r 1).toMul = Δ₂ r / Δ₁ r ∧ (z.1.1 r 2).toMul = Δ₃ r / Δ₂ r) ∧
      ∀ m : States 3 trefoil ℤ, KeepsColours m → DegreePeak g m := by
  have im : ∀ x : ℤ, x ∣ 210 ^ 4 → IsUnit (Int.castRingHom R x) := fun x hx =>
    isUnit_of_dvd_unit (map_dvd (Int.castRingHom R) hx) (by rw [map_pow]; exact (by simpa using hu : IsUnit (Int.castRingHom R 210)).pow 4)
  have H : (trefoilColouring.map (Int.castRingHom R)).General := Colouring.Dets.general _
    (trefoil_dets.imp (fun f r a ha => im _ (f r a ha)) fun f =>
      ⟨fun y a ha => by
        obtain ⟨h1, h2, h3, h4, h5, h6⟩ := f.1 y a ha
        exact ⟨im _ h1, im _ h2, im _ h3, im _ h4, im _ h5, im _ h6⟩,
        fun y hs => (f.2.1 y hs).imp (fun f i hi j hj => im _ (f i hi j hj)) fun f =>
          ⟨fun i hi j hj => im _ (f.1 i hi j hj), fun i hi j hj => im _ (f.2 i hi j hj)⟩,
        fun y hs => (f.2.2 y hs).imp (fun f i hi j hj => im _ (f i hi j hj)) fun f =>
          ⟨fun i hi j hj => im _ (f.1 i hi j hj), fun i hi j hj => im _ (f.2 i hi j hj)⟩⟩)
  obtain ⟨-, hp⟩ := Colouring.colouring_peak H trefoil_closed
  have m : ∀ r a, a ≤ 3 → (toU ((trefoilColouring.map (Int.castRingHom R)).minor r a) : R) = Int.castRingHom R (lead (ofEnd (trefoilMap r)) a) :=
    fun r a ha => by rw [toU_val (H.minor r a ha), Colouring.minor, ← lead_map, ← Colouring.ofEnd_map]; rfl
  have one : ∀ r, toU ((trefoilColouring.map (Int.castRingHom R)).minor r 0) = 1 := fun r =>
    Units.ext (by rw [m r 0 (by omega), (trefoil_minors r).1, map_one, Units.val_one])
  refine ⟨_, (Colouring.solution H).good, fun r => toU ((trefoilColouring.map (Int.castRingHom R)).minor r 1),
    fun r => toU ((trefoilColouring.map (Int.castRingHom R)).minor r 2), fun r => toU ((trefoilColouring.map (Int.castRingHom R)).minor r 3), fun r => ?_, hp⟩
  obtain ⟨-, m1, m2, m3⟩ := trefoil_minors r
  refine ⟨?_, ?_, ?_, ?_, rfl, rfl⟩
  · rw [m r 1 (by omega), m1]
    fin_cases r <;> simp
  · rw [m r 2 (by omega), m2]
    fin_cases r <;> simp
  · rw [m r 3 le_rfl, m3]
    fin_cases r <;> simp
  · exact (congrArg _ (one r)).trans (div_one _)

end MathlibExt.TileIntegral.Degree

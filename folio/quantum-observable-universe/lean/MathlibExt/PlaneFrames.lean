import MathlibExt.PlaneConfiguration

/-!
# Frames of the plane over a commutative ring

The lists of automorphisms of `R²` that move the first basis vector to a configuration, that is to a list of
vectors any two of which form a basis. For a ring in which finitely many vectors have a common complement the
complex of these lists is acyclic. A basis of `R²` is the image of the standard basis under one automorphism.
-/

set_option autoImplicit false

namespace MathlibExt.PlaneConfiguration

open OrderedClique Finsupp

variable {R : Type*} [CommRing R]

/-- The automorphism of `R²` that is given by a basis. -/
def ofBasis (v w : Fin 2 → R) (r : R) (h : area v w * r = 1) : LinearMap.GeneralLinearGroup R (Fin 2 → R) where
  val := { toFun := fun x i => x 0 * v i + x 1 * w i
           map_add' := fun x y => by funext i; simp only [Pi.add_apply]; ring
           map_smul' := fun c x => by funext i; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring }
  inv := { toFun := fun x => ![r * (x 0 * w 1 - x 1 * w 0), r * (v 0 * x 1 - v 1 * x 0)]
           map_add' := fun x y => by funext i; fin_cases i <;> simp <;> ring
           map_smul' := fun c x => by funext i; fin_cases i <;> simp <;> ring }
  val_inv := LinearMap.ext fun x => funext fun i => by
    change r * (x 0 * w 1 - x 1 * w 0) * v i + r * (v 0 * x 1 - v 1 * x 0) * w i = x i
    unfold area at h
    fin_cases i
    · change r * (x 0 * w 1 - x 1 * w 0) * v 0 + r * (v 0 * x 1 - v 1 * x 0) * w 0 = x 0
      linear_combination x 0 * h
    · change r * (x 0 * w 1 - x 1 * w 0) * v 1 + r * (v 0 * x 1 - v 1 * x 0) * w 1 = x 1
      linear_combination x 1 * h
  inv_val := LinearMap.ext fun x => funext fun i => by
    unfold area at h
    fin_cases i
    · change r * ((x 0 * v 0 + x 1 * w 0) * w 1 - (x 0 * v 1 + x 1 * w 1) * w 0) = x 0
      linear_combination x 0 * h
    · change r * (v 0 * (x 0 * v 1 + x 1 * w 1) - v 1 * (x 0 * v 0 + x 1 * w 0)) = x 1
      linear_combination x 1 * h

variable (R) in
/-- The first basis vector. -/
def e₀ : Fin 2 → R := Pi.single 0 1

variable (R) in
/-- The second basis vector. -/
def e₁ : Fin 2 → R := Pi.single 1 1

theorem ofBasis_smul (v w : Fin 2 → R) (r : R) (h : area v w * r = 1) : ofBasis v w r h • e₀ R = v := by
  funext i
  change e₀ R 0 * v i + e₀ R 1 * w i = v i
  simp [e₀]

/-- The left multiplication, as an action. -/
abbrev leftMul : MulAction (LinearMap.GeneralLinearGroup R (Fin 2 → R)) (LinearMap.GeneralLinearGroup R (Fin 2 → R)) :=
  Monoid.toMulAction _

attribute [local instance] leftMul

variable (R) in
/-- The lists of automorphisms that move the first basis vector to a configuration. -/
def frames : Set (List (LinearMap.GeneralLinearGroup R (Fin 2 → R))) := {l | l.map (· • e₀ R) ∈ configurations R}

/-- A sublist of a frame is a frame. -/
theorem frames_sublistClosed : SublistClosed (frames R) := fun h hl =>
  configurations_sublistClosed h (hl.map _)

/-- The general linear group moves frames to frames. -/
theorem frames_smul (g : LinearMap.GeneralLinearGroup R (Fin 2 → R)) : ∀ l ∈ frames R, l.map (g • ·) ∈ frames R := fun l h => by
  have := configurations_smul g _ h
  rw [List.map_map] at this
  change (l.map (g • ·)).map (· • e₀ R) ∈ configurations R
  rw [List.map_map]
  exact (congrArg (· ∈ configurations R) (List.map_congr_left fun γ _ => (mul_smul g γ (e₀ R)).symm)).mp this

/-- The complex of frames is acyclic. -/
theorem acyc_frames [HasGeneralPosition R] (k : Type*) [CommRing k] (n : ℕ) : Acyc k (frames R) n := by
  intro z hz h₀
  obtain ⟨v, ⟨w, hw⟩, h⟩ := HasGeneralPosition.exists_isBasis (s := ⋃ l ∈ z.support, {u | u ∈ l.map (· • e₀ R)})
    (z.support.finite_toSet.biUnion fun l _ => (l.map (· • e₀ R)).finite_toSet) fun u hu => by
      obtain ⟨l, hl, hu⟩ := Set.mem_iUnion₂.1 hu
      exact (hz hl).1.1 u hu
  obtain ⟨r, hr⟩ := isUnit_iff_exists_inv.1 hw
  have e := ofBasis_smul v w r hr
  have hX : z ∈ supported k k (lev {l | l ∈ frames R ∧ ∀ u ∈ l.map (· • e₀ R), IsBasis v u} n) :=
    fun l hl => ⟨⟨(hz hl).1, fun u hu => h u (Set.mem_iUnion₂.2 ⟨l, hl, hu⟩)⟩, (hz hl).2⟩
  refine exists_cone_lev (T := frames R) (X := {l | l ∈ frames R ∧ ∀ u ∈ l.map (· • e₀ R), IsBasis v u}) (e := ofBasis v w r hr)
    (fun l hl => ?_) hX h₀
  change (ofBasis v w r hr :: l).map (· • e₀ R) ∈ configurations R
  rw [List.map_cons, e]
  exact ⟨List.forall_mem_cons.2 ⟨⟨w, hw⟩, hl.1.1⟩, List.pairwise_cons.2 ⟨hl.2, hl.1.2⟩⟩

end MathlibExt.PlaneConfiguration

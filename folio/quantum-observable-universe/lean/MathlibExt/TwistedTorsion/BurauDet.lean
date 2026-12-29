import MathlibExt.TwistedTorsion.BlockDuality
import MathlibExt.TwistedTorsion.ClosedBraid

/-!
# The determinant of the twisted Burau map

A crossing `σᵢ` changes two coordinates of a tuple, by `(z, z') ↦ (z - Y z + X z', z)` with `Y = X X' X⁻¹`. This map
is a product of shears, of `X` in one coordinate and of `-1` in one coordinate. So its determinant is `(-1) ^ d · det
X`, where `d` is the rank of `A`. The inverse crossing has the inverse determinant.

* `det_of_coord`: the determinant of a map that changes one coordinate only.
* `det_stepLin`: the determinant of a crossing.
-/

set_option autoImplicit false

namespace TwistedTorsion

open LinearMap OneLoopTorsion ClosedBraid

variable {R A : Type*} [CommRing R] [AddCommGroup A] [Module R A] [Module.Free R A] [Module.Finite R A]

/-- Split off the coordinate `i`. -/
def splitAt {ι : Type*} [DecidableEq ι] (i : ι) : (ι → A) ≃ₗ[R] A × ({j // j ≠ i} → A) where
  toFun z := (z i, fun j => z j)
  invFun p j := if h : j = i then p.1 else p.2 ⟨j, h⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv z := funext fun j => by
    by_cases h : j = i
    · subst h; simp
    · simp [h]
  right_inv p := Prod.ext (by simp) (funext fun j => by simp [j.2])

/-- **The determinant of a map that changes the coordinate `i` only** is the one of its diagonal entry. -/
theorem det_of_coord {ι : Type*} [Fintype ι] [DecidableEq ι] (i : ι) (g : (ι → A) →ₗ[R] ι → A)
    (hg : ∀ z j, j ≠ i → g z j = z j) (u : A →ₗ[R] A) (hu : ∀ a, g (Pi.single i a) i = u a) :
    LinearMap.det g = LinearMap.det u := by
  have h0 : ∀ a : A, (splitAt (R := R) (A := A) i).symm (a, 0) = (Pi.single i a : ι → A) := fun a => funext fun j => by
    show (if h : j = i then a else (0 : A)) = _
    by_cases hj : j = i
    · subst hj; simp
    · simp [hj]
  rw [← LinearMap.det_conj g (splitAt (R := R) (A := A) i),
    det_eq_mul_det_elim _ (LinearEquiv.refl R ({j // j ≠ i} → A)) fun w => ?_]
  · have h : elim ((splitAt (R := R) (A := A) i : (ι → A) →ₗ[R] _) ∘ₗ g ∘ₗ
        ((splitAt (R := R) (A := A) i).symm : _ →ₗ[R] ι → A))
        (LinearEquiv.refl R ({j // j ≠ i} → A)) = u := by
      refine LinearMap.ext fun a => ?_
      have h1 : ((splitAt (R := R) (A := A) i) (g ((splitAt (R := R) (A := A) i).symm (a, 0)))).2 = 0 :=
          funext fun j => by
        show g ((splitAt (R := R) (A := A) i).symm (a, 0)) j.1 = 0
        rw [h0, hg _ _ j.2, Pi.single_eq_of_ne j.2]
      have h2 : ((splitAt (R := R) (A := A) i) (g ((splitAt (R := R) (A := A) i).symm (a, 0)))).1 = u a := by
        show g ((splitAt (R := R) (A := A) i).symm (a, 0)) i = u a
        rw [h0, hu]
      simp only [elim, LinearMap.sub_apply, LinearMap.comp_apply, inl_apply, inr_apply, fst_apply, snd_apply,
        LinearEquiv.coe_coe, h1, h2, map_zero, LinearEquiv.refl_symm, LinearEquiv.refl_apply]
      exact sub_zero _
    rw [h]; simp
  · funext j
    show g ((splitAt (R := R) (A := A) i).symm (0, w)) j.1 = w j
    rw [hg _ _ j.2]
    show (if h : j.1 = i then (0 : A) else w ⟨j.1, h⟩) = w j
    simp [j.2]

/-- Change the coordinate `i` of `z` to `u zᵢ + v zⱼ`. -/
def coordMap {ι : Type*} [DecidableEq ι] (i j : ι) (u v : A →ₗ[R] A) : (ι → A) →ₗ[R] ι → A where
  toFun z := Function.update z i (u (z i) + v (z j))
  map_add' z z' := funext fun k => by
    by_cases hk : k = i
    · subst hk; simp; abel
    · simp [hk]
  map_smul' c z := funext fun k => by
    by_cases hk : k = i
    · subst hk; simp
    · simp [hk]

theorem coordMap_apply {ι : Type*} [DecidableEq ι] (i j : ι) (u v : A →ₗ[R] A) (z : ι → A) :
    coordMap i j u v z = Function.update z i (u (z i) + v (z j)) := rfl

theorem det_coordMap {ι : Type*} [Fintype ι] [DecidableEq ι] {i j : ι} (hij : j ≠ i) (u v : A →ₗ[R] A) :
    LinearMap.det (coordMap i j u v) = LinearMap.det u :=
  det_of_coord i _ (fun z k hk => by simp [coordMap_apply, hk]) u fun a => by simp [coordMap_apply, hij]

variable {n : ℕ}

/-- **The determinant of a positive crossing.** -/
theorem det_stepLin_true (i : Fin n) (X : Fin (n + 1) → (Module.End R A)ˣ) :
    LinearMap.det (stepLin (i, true) X) =
      (-1) ^ Module.finrank R A * LinearMap.det (X i.castSucc : Module.End R A) := by
  have hne : i.castSucc ≠ i.succ := (Fin.castSucc_lt_succ (i := _)).ne
  set Y : Module.End R A := ((X i.castSucc * X i.succ * (X i.castSucc)⁻¹ : (Module.End R A)ˣ) : Module.End R A) with hY
  have h : stepLin (i, true) X =
      coordMap i.succ i.castSucc (-LinearMap.id) 0 ∘ₗ coordMap i.castSucc i.succ LinearMap.id LinearMap.id ∘ₗ
        coordMap i.succ i.castSucc LinearMap.id (-LinearMap.id) ∘ₗ
          coordMap i.castSucc i.succ LinearMap.id LinearMap.id ∘ₗ
            coordMap i.succ i.castSucc (X i.castSucc : Module.End R A) (LinearMap.id - Y) := by
    refine LinearMap.ext fun z => funext fun k => ?_
    have hYz : (X i.castSucc * X i.succ * (X i.castSucc)⁻¹) • z i.castSucc = Y (z i.castSucc) := rfl
    have hXz : X i.castSucc • z i.succ = (X i.castSucc : Module.End R A) (z i.succ) := rfl
    show stepBurau (i, true) X z k = _
    rw [stepBurau, hYz, hXz]
    by_cases h2 : k = i.succ
    · subst h2; simp [put_succ, coordMap_apply, hne, hne.symm]; abel
    by_cases h1 : k = i.castSucc
    · subst h1; simp [put_castSucc, coordMap_apply, hne, hne.symm]; abel
    · simp [put_of_ne h1 h2, coordMap_apply, h1, h2]
  have hneg : LinearMap.det (-LinearMap.id : A →ₗ[R] A) = (-1) ^ Module.finrank R A := by
    rw [← neg_one_smul R (LinearMap.id : A →ₗ[R] A), det_smul, det_id, mul_one]
  rw [h]
  simp only [LinearMap.det_comp, det_coordMap hne, det_coordMap hne.symm, det_id, hneg, one_mul]

omit [Module.Free R A] [Module.Finite R A] in
theorem stepLin_comp_inverse (i : Fin n) (X : Fin (n + 1) → (Module.End R A)ˣ) :
    stepLin (i, true) (act (i, false) X) ∘ₗ stepLin (i, false) X = LinearMap.id := by
  refine LinearMap.ext fun z => funext fun k => ?_
  show stepBurau (i, true) (act (i, false) X) (stepBurau (i, false) X z) k = z k
  by_cases h2 : k = i.succ
  · subst h2; simp only [stepBurau, act, put_succ, put_castSucc]
  by_cases h1 : k = i.castSucc
  · subst h1; simp only [stepBurau, act, put_succ, put_castSucc, mul_smul, smul_inv_smul]; abel
  · simp only [stepBurau, act, put_of_ne h1 h2]

/-- **The determinant of a negative crossing.** -/
theorem det_stepLin_false (i : Fin n) (X : Fin (n + 1) → (Module.End R A)ˣ) :
    (-1) ^ Module.finrank R A * LinearMap.det (X i.succ : Module.End R A) *
      LinearMap.det (stepLin (i, false) X) = 1 := by
  have h := congrArg LinearMap.det (stepLin_comp_inverse i X)
  rw [LinearMap.det_comp, det_stepLin_true, det_id] at h
  simpa only [act, put_castSucc] using h

end TwistedTorsion

import MathlibExt.LineDetection

/-!
# The boundary of the classes of coordinate lines

Let `E` be a free module of rank `N` over a commutative ring `R`, with a decomposition `θ : Rⁿ⁺¹ ⊕ E'' ≃ E`.

* `LineFaces.leviClass_indep`: the class of `z ∈ H_q((Rˣ)ⁿ × GL(E'); k)` in `H_q(GL(E); C_n)` does not depend on
  the decomposition.
* `LineFaces.bd_leviClass`: the boundary of the class of `z` is the alternating sum over `i` of the classes of
  the images of `z` under `(Rˣ)ⁿ⁺¹ × GL(E'') → (Rˣ)ⁿ × GL(R ⊕ E'')`, which moves the entry `i` to the second
  factor.
-/

open CategoryTheory AlternatingChains Config Submodule Module groupHomology KTheory LineConfiguration LineStabilizer
  LineHomology
open scoped Pointwise

universe u

namespace LineFaces

local notation "GL" => LinearMap.GeneralLinearGroup

noncomputable section

variable {R E E' E'' : Type u} [CommRing R] [AddCommGroup E] [Module R E] [AddCommGroup E'] [Module R E']
  [AddCommGroup E''] [Module R E''] {n N : ℕ} (k : Type u) [CommRing k] (q : ℕ)

/-- The class does not depend on the decomposition. -/
theorem leviClass_indep [DecidableEq (GL R E)] (θ θ' : ((Fin n → R) × E') ≃ₗ[R] E)
    (hθ : frame θ ∈ (lines R E N).S n) (hθ' : frame θ' ∈ (lines R E N).S n) (z) :
    leviClass θ k hθ q z = leviClass θ' k hθ' q z := by
  let g : GL R E := LinearMap.GeneralLinearGroup.ofLinearEquiv (θ.symm.trans θ')
  have hg (x) : g • θ x = θ' x := congrArg θ' (θ.symm_apply_apply x)
  have h₁ : g • frame θ = frame θ' := funext fun i => by
    rw [Pi.smul_apply, frame, smul_span_singleton, hg]; rfl
  have h₂ : (MulAut.conj g).toMonoidHom.comp (levi θ) = levi θ' := MonoidHom.ext fun l => Units.ext
    (LinearMap.ext fun x => by
      obtain ⟨x, rfl⟩ := θ'.surjective x
      change (g * levi θ l * g⁻¹) • θ' x = levi θ' l • θ' x
      rw [levi_smul, ← hg, mul_smul, mul_smul, inv_smul_smul, levi_smul, hg])
  have h₃ (s) : ((MulAut.conj g).toMonoidHom.comp (levi θ)) s • g • frame θ = g • frame θ := by
    rw [h₂, h₁]; exact levi_smul_frame θ' s
  have e := classOf_smul k (levi θ) q g hθ (levi_smul_frame θ) h₃ z
  rw [← e]
  exact classOf_congr k q h₂ h₁ _ h₃ z

/-- Insertion of a coordinate. -/
def insertEquiv (R E'' : Type u) [CommRing R] [AddCommGroup E''] [Module R E''] {n : ℕ} (i : Fin (n + 1)) :
    ((Fin n → R) × (R × E'')) ≃ₗ[R] (Fin (n + 1) → R) × E'' where
  toFun x := (i.insertNth x.2.1 x.1, x.2.2)
  invFun x := (fun j => x.1 (i.succAbove j), x.1 i, x.2)
  left_inv _ := Prod.ext (funext fun _ => i.insertNth_apply_succAbove (α := fun _ => R) _ _ _)
    (Prod.ext (i.insertNth_apply_same (α := fun _ => R) _ _) rfl)
  right_inv x := Prod.ext (i.insertNth_self_removeNth x.1) rfl
  map_add' _ _ := Prod.ext (i.insertNth_add (α := fun _ => R) _ _ _ _) rfl
  map_smul' c x := Prod.ext (funext fun j => by
    change (i.insertNth (c • x.2.1) (c • x.1) : Fin (n + 1) → R) j = c • (i.insertNth x.2.1 x.1 : Fin (n + 1) → R) j
    refine Fin.succAboveCases i ?_ (fun j => ?_) j
    · rw [Fin.insertNth_apply_same, Fin.insertNth_apply_same]
    · rw [Fin.insertNth_apply_succAbove, Fin.insertNth_apply_succAbove]; rfl) rfl

theorem insertEquiv_vec (i : Fin (n + 1)) (j : Fin n) :
    insertEquiv R E'' i (vec R (R × E'') j) = vec R E'' (i.succAbove j) := by
  refine Prod.ext (funext fun l => ?_) rfl
  change (i.insertNth 0 (Pi.single j 1) : Fin (n + 1) → R) l = (Pi.single (i.succAbove j) 1 : Fin (n + 1) → R) l
  refine Fin.succAboveCases i ?_ (fun l => ?_) l
  · rw [Fin.insertNth_apply_same, Pi.single_eq_of_ne (i.succAbove_ne j).symm]
  · rw [Fin.insertNth_apply_succAbove]
    by_cases h : l = j
    · rw [h, Pi.single_eq_same, Pi.single_eq_same]
    · rw [Pi.single_eq_of_ne h, Pi.single_eq_of_ne fun h' => h (i.succAbove_right_injective h')]

variable (R E'') in
/-- The sum of a scalar and an automorphism. -/
def addScalar : Rˣ × GL R E'' →* GL R (R × E'') where
  toFun x := LinearMap.GeneralLinearGroup.ofLinearEquiv
    { toFun := fun v => (x.1 * v.1, x.2 • v.2)
      invFun := fun v => ((x.1⁻¹ : Rˣ) * v.1, x.2⁻¹ • v.2)
      map_add' := fun _ _ => Prod.ext (mul_add _ _ _) (smul_add _ _ _)
      map_smul' := fun _ _ => Prod.ext (mul_left_comm _ _ _) (smul_comm _ _ _)
      left_inv := fun _ => Prod.ext (Units.inv_mul_cancel_left _ _) (inv_smul_smul _ _)
      right_inv := fun _ => Prod.ext (Units.mul_inv_cancel_left _ _) (smul_inv_smul _ _) }
  map_one' := Units.ext (LinearMap.ext fun _ => Prod.ext (one_mul _) (one_smul _ _))
  map_mul' _ _ := Units.ext (LinearMap.ext fun _ => Prod.ext (mul_assoc _ _ _) (mul_smul _ _ _))

theorem addScalar_smul (x : Rˣ × GL R E'') (v : R × E'') : addScalar R E'' x • v = (x.1 * v.1, x.2 • v.2) := rfl

variable (R E'') in
/-- The entry `i` is moved to the second factor. -/
def drop (i : Fin (n + 1)) : (Fin (n + 1) → Rˣ) × GL R E'' →* (Fin n → Rˣ) × GL R (R × E'') where
  toFun l := (l.1 ∘ i.succAbove, addScalar R E'' (l.1 i, l.2))
  map_one' := Prod.ext rfl (map_one (addScalar R E''))
  map_mul' l m := Prod.ext rfl (map_mul (addScalar R E'') (l.1 i, l.2) (m.1 i, m.2))

theorem levi_insert (θ : ((Fin (n + 1) → R) × E'') ≃ₗ[R] E) (i : Fin (n + 1)) :
    (levi ((insertEquiv R E'' i).trans θ)).comp (drop R E'' i) = levi θ := MonoidHom.ext fun l => Units.ext
  (LinearMap.ext fun x => by
    obtain ⟨x, rfl⟩ := ((insertEquiv R E'' i).trans θ).surjective x
    change levi ((insertEquiv R E'' i).trans θ) (drop R E'' i l) • ((insertEquiv R E'' i).trans θ) x = levi θ l • θ (insertEquiv R E'' i x)
    rw [levi_smul, levi_smul]
    refine congrArg θ (Prod.ext (funext fun j => ?_) rfl)
    change (i.insertNth (l.1 i * x.2.1) (fun j => l.1 (i.succAbove j) * x.1 j) : Fin (n + 1) → R) j =
      l.1 j * (i.insertNth x.2.1 x.1 : Fin (n + 1) → R) j
    refine Fin.succAboveCases i ?_ (fun j => ?_) j
    · rw [Fin.insertNth_apply_same, Fin.insertNth_apply_same]
    · rw [Fin.insertNth_apply_succAbove, Fin.insertNth_apply_succAbove])

theorem frame_insert (θ : ((Fin (n + 1) → R) × E'') ≃ₗ[R] E) (i : Fin (n + 1)) :
    frame ((insertEquiv R E'' i).trans θ) = frame θ ∘ i.succAbove := funext fun j =>
  congrArg (fun v => R ∙ θ v) (insertEquiv_vec i j)

/-- **The boundary of the class of coordinate lines.** -/
theorem bd_leviClass [DecidableEq (GL R E)] (θ : ((Fin (n + 1) → R) × E'') ≃ₗ[R] E)
    (θ' : ((Fin n → R) × (R × E'')) ≃ₗ[R] E) (hθ : frame θ ∈ (lines R E N).S (n + 1))
    (hθ' : frame θ' ∈ (lines R E N).S n) (z) :
    hmap ((lines R E N).toZ k n ≫ (lines R E N).incl k n) q (leviClass θ k hθ q z) =
      ∑ i : Fin (n + 1), (-1 : k) ^ (i : ℕ) • leviClass θ' k hθ' q (homologyMap k (drop R E'' i) q z) := by
  have h' (i : Fin (n + 1)) (s) : levi θ s • (frame θ ∘ i.succAbove) = frame θ ∘ i.succAbove :=
    funext fun j => congrFun (levi_smul_frame θ s) (i.succAbove j)
  refine (bd_classOf k (levi θ) q hθ (levi_smul_frame θ) h' z).trans (Finset.sum_congr rfl fun i _ => ?_)
  refine congrArg (_ • ·) ?_
  have hθi : frame ((insertEquiv R E'' i).trans θ) ∈ (lines R E N).S n := by
    rw [frame_insert]; exact (lines R E N).face_mem i hθ
  rw [leviClass_indep k q θ' ((insertEquiv R E'' i).trans θ) hθ' hθi]
  refine Eq.trans ?_ (classOf_comp k _ q (drop R E'' i) hθi (levi_smul_frame _) z).symm
  exact classOf_congr k q (levi_insert θ i).symm (frame_insert θ i).symm _ (h' i) z

end

end LineFaces

import QOU.Transcendental.MathlibExt.KillingRigidity
import QOU.Transcendental.MathlibExt.LocalActionJet
import MathlibExt.ThreeSymmetricJet

/-!
# Nearly Kähler pairs from group actions, step 1 of 3: `exists_pair_of_action`

The overview is in `QOU.Transcendental.MathlibExt.ThreeSymmetricAction`.

Archimedean step: T3 `MathlibExt.LocalAction.exists_pair_of_action`
-/

namespace MathlibExt.LocalAction

open Filter Topology Module MathlibExt.ThreeSymmetric

variable {V E : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup E]
  [NormedSpace ℝ E]

variable {A : V × E → E} {m : V × V → V} {o : E} {L : Type*} [LieRing L] [LieAlgebra ℝ L]
  {g : E → E →L[ℝ] E →L[ℝ] ℝ} {J : E → E →L[ℝ] E}

/-- The value at `o` of the vector field, linear in the element of the group's tangent space. -/
noncomputable def fieldMap (A : V × E → E) (o : E) : V →ₗ[ℝ] E :=
  ((fderiv ℝ A (0, o)).comp (ContinuousLinearMap.inl ℝ V E)).toLinearMap

/-- The derivative at `o` of the vector field, as a linear map. -/
noncomputable def fieldDerivMap (A : V × E → E) (o : E) : V →ₗ[ℝ] End ℝ E :=
  LinearMap.mk₂ ℝ (fun a v => fieldDeriv A o a v)
    (fun a a' v => by
      have h : ((a + a', 0) : V × E) = (a, 0) + (a', 0) := by simp
      beta_reduce; rw [fieldDeriv, h, map_add]; rfl)
    (fun c a v => by
      have h : ((c • a, 0) : V × E) = c • (a, 0) := by simp
      beta_reduce; rw [fieldDeriv, h, map_smul]; rfl)
    (fun a v v' => by
      have h : ((0, v + v') : V × E) = (0, v) + (0, v') := by simp
      beta_reduce; rw [fieldDeriv, h, map_add]; rfl)
    fun c a v => by
      have h : ((0, c • v) : V × E) = c • (0, v) := by simp
      beta_reduce; rw [fieldDeriv, h, map_smul]; rfl

/-- A continuous bilinear form as a bilinear form. -/
def formMap : (E →L[ℝ] E →L[ℝ] ℝ) →ₗ[ℝ] LinearMap.BilinForm ℝ E where
  toFun g := LinearMap.mk₂ ℝ (fun v w => g v w) (fun _ _ _ => by simp) (fun _ _ _ => by simp)
    (fun _ _ _ => by simp) fun _ _ _ => by simp
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- A continuous endomorphism as an endomorphism. -/
def endoMap : (E →L[ℝ] E) →ₗ[ℝ] End ℝ E where
  toFun f := f.toLinearMap
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- **The Lie algebra of a group of nearly Kähler automorphisms** that is transitive at `o` is a
nearly Kähler pair. -/
theorem exists_pair_of_action [FiniteDimensional ℝ E] [FiniteDimensional ℝ L]
    -- the local group and its Lie algebra
    (hm : ContDiffAt ℝ 2 m (0, 0)) (hm0 : ∀ᶠ h in 𝓝 (0 : V), m (0, h) = h)
    (hm1 : ∀ᶠ h in 𝓝 (0 : V), m (h, 0) = h) (e : L →ₗ[ℝ] V)
    (he : ∀ a b, e ⁅a, b⁆ = mixed m (e a) (e b) - mixed m (e b) (e a))
    -- the action
    (hA : ContDiffAt ℝ 2 A (0, o)) (h0 : ∀ᶠ u in 𝓝 o, A (0, u) = u)
    (hact : ∀ᶠ p in 𝓝 ((0, 0) : V × V), A (p.1, A (p.2, o)) = A (m p, o))
    -- the metric and the almost complex structure
    (hg : DifferentiableAt ℝ g o) (hsymm : ∀ᶠ u in 𝓝 o, ∀ v w, g u v w = g u w v)
    (hpos : ∀ v, v ≠ 0 → 0 < g o v v) (hJ : DifferentiableAt ℝ J o)
    (hsq : ∀ v, J o (J o v) = -v) (hskew : ∀ v w, g o (J o v) w = -g o v (J o w))
    -- invariance
    (hinvg : ∀ᶠ h in 𝓝 (0 : V), ∀ v w, g (A (h, o)) (fderiv ℝ A (h, o) (0, v))
      (fderiv ℝ A (h, o) (0, w)) = g o v w)
    (hinvJ : ∀ᶠ h in 𝓝 (0 : V), ∀ v, J (A (h, o)) (fderiv ℝ A (h, o) (0, v)) =
      fderiv ℝ A (h, o) (0, J o v))
    -- the derivative of `J` for the Levi-Civita connection
    {nJ : E →ₗ[ℝ] End ℝ E}
    (hnJ : ∀ u v w, g o (nJ u v) w = g o (fderiv ℝ J o u v) w +
      christoffel (formMap ∘ₗ (fderiv ℝ g o).toLinearMap) u (J o v) w +
      christoffel (formMap ∘ₗ (fderiv ℝ g o).toLinearMap) u v (J o w))
    (nearly : ∀ u, nJ u u = 0) (strict : nJ ≠ 0)
    -- transitivity and faithful isotropy
    (htrans : ∀ v, ∃ a, field A (e a) o = v)
    (hfaith : ∀ a, field A (e a) o = 0 → (∀ v, fieldDeriv A o (e a) v = 0) → a = 0) :
    ∃ (ι : E →ₗ[ℝ] L) (Λ : E →ₗ[ℝ] End ℝ E),
      IsNearlyKahlerPair (formMap (g o)) (endoMap (J o)) Λ ι (fieldMap A o ∘ₗ e) ∧
        ∀ x y, covDerivJ (endoMap (J o)) Λ x y = nJ x y := by
  have hdg : ∀ u v w, fderiv ℝ g o u v w = fderiv ℝ g o u w v := fun u v w => by
    have hg' := DifferentiableAt.hasFDerivAt (𝕜 := ℝ) (F := E →L[ℝ] E →L[ℝ] ℝ) hg
    have h1 := fun v w : E => HasFDerivAt.clm_apply
      (HasFDerivAt.clm_apply hg' (hasFDerivAt_const v o)) (hasFDerivAt_const w o)
    have h2 := DFunLike.congr_fun ((h1 v w).unique ((h1 w v).congr_of_eventuallyEq
      (hsymm.mono fun u hu => hu v w))) u
    simpa using h2
  exact exists_pair_of_jet (g := formMap (g o)) (J := endoMap (J o))
    (dg := formMap ∘ₗ (fderiv ℝ g o).toLinearMap) (dJ := endoMap ∘ₗ (fderiv ℝ J o).toLinearMap)
    (X := fieldMap A o ∘ₗ e) (D := fieldDerivMap A o ∘ₗ e) hsymm.self_of_nhds hpos hsq hskew hdg hnJ
    nearly strict htrans
    (fun a b => by
      have h := field_mixed hA h0 hm hm0 hm1 hact (e a) (e b)
      rw [← he] at h
      exact h)
    (fun a v w => metric_invariant hA h0 hg hinvg (e a) v w)
    (fun a v => endo_invariant hA h0 hJ hinvJ (e a) v)
    fun a h1 h2 => hfaith a h1 fun v => LinearMap.congr_fun h2 v

end MathlibExt.LocalAction

import MathlibExt.KillingRigidity
import MathlibExt.LocalActionJet
import MathlibExt.ThreeSymmetricJet

/-!
# Nearly Kähler pairs from group actions

A local group `V` acts on an open set of a real vector space `E` and preserves a metric `g` and an
almost complex structure `J`. The action is `A : V × E → E` near `(0, o)`, and the product is
`m : V × V → V` near `(0, 0)`. These are a Lie group and its action on a manifold, in charts.

`exists_pair_of_action`: let `L` be the Lie algebra of the group. If `g` and `J` are nearly Kähler
at `o` and not Kähler, the vector fields of `L` span the tangent space at `o`, and no element of `L`
other than `0` has a vector field that vanishes at `o` to first order, then `L` is a nearly Kähler
pair. So the classification of these pairs applies to `L`.

The bracket of `L` is the commutator of the mixed second derivative of the product. The
derivative of the action in both directions gives the vector fields and their first derivatives at
`o`. The equations of the action then give the hypotheses of `exists_pair_of_jet`. No compactness
is assumed.

`exists_pair_of_effective_action`: it is enough that no element of `L` other than `0` has a vector
field that vanishes near `o`, because a vector field that preserves a metric is determined by its
value and its first derivative at `o` (`killing_eq_zero`).

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §5.
-/

namespace MathlibExt.LocalAction

open Filter Topology Module MathlibExt.ThreeSymmetric

variable {V E : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup E]
  [NormedSpace ℝ E]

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

variable {A : V × E → E} {m : V × V → V} {o : E} {L : Type*} [LieRing L] [LieAlgebra ℝ L]
  {g : E → E →L[ℝ] E →L[ℝ] ℝ} {J : E → E →L[ℝ] E}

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

/-- An element of the group's tangent space whose vector field vanishes at `o` to first order has a
vector field that vanishes near `o`, if the action preserves a metric. -/
theorem field_eq_zero [FiniteDimensional ℝ E] (hA : ContDiffAt ℝ 3 A (0, o))
    (h0 : ∀ᶠ u in 𝓝 o, A (0, u) = u) (hg : ContDiffAt ℝ 2 g o)
    (hsymm : ∀ᶠ u in 𝓝 o, ∀ v w, g u v w = g u w v) (hpos : ∀ v, v ≠ 0 → 0 < g o v v)
    (hinvg : ∀ᶠ p in 𝓝 ((0, o) : V × E), ∀ v w, g (A p) (fderiv ℝ A p (0, v))
      (fderiv ℝ A p (0, w)) = g p.2 v w) {a : V} (h1 : field A a o = 0)
    (h2 : ∀ v, fieldDeriv A o a v = 0) : ∀ᶠ u in 𝓝 o, field A a u = 0 := by
  have hA2 : ContDiffAt ℝ 2 A (0, o) := hA.of_le (by norm_num)
  have ti : ContDiffAt ℝ 2 (fun u : E => ((0, u) : V × E)) o :=
    contDiffAt_const.prodMk contDiffAt_id
  have hY : ContDiffAt ℝ 2 (field A a) o :=
    (ContDiffAt.comp o (hA.fderiv_right (m := 2) (by norm_num)) ti).clm_apply contDiffAt_const
  have hnear : ∀ᶠ u in 𝓝 o, ContDiffAt ℝ 2 A (0, u) :=
    ti.continuousAt.eventually (hA2.eventually (by simp))
  have hinv : ∀ᶠ u in 𝓝 o, ∀ᶠ h in 𝓝 (0 : V), ∀ v w, g (A (h, u)) (fderiv ℝ A (h, u) (0, v))
      (fderiv ℝ A (h, u) (0, w)) = g u v w :=
    Eventually.curry_nhds ((continuous_swap.tendsto ((o, 0) : E × V)).eventually hinvg)
  refine killing_eq_zero (H := E →L[ℝ] E →L[ℝ] ℝ) (T := ContinuousLinearMap.id ℝ _) one_pos
    (fun h v w => ?_) hg hsymm hpos hY ?_ h1 ?_
  · rw [one_mul, ← Real.norm_eq_abs]
    exact ContinuousLinearMap.le_opNorm₂ h v w
  · filter_upwards [hnear, hinv, hg.eventually (by simp), h0.eventually_nhds] with u k1 k2 k3 k4 v w
    have h := metric_invariant k1 k4 (k3.differentiableAt one_le_two) k2 a v w
    rw [← fderiv_field k1, ← fderiv_field k1] at h
    exact h
  · ext v
    rw [fderiv_field hA2, h2]; rfl

/-- **The Lie algebra of an almost effective group of nearly Kähler automorphisms.** The group acts
almost effectively: only `0` in its Lie algebra has a vector field that vanishes near `o`. -/
theorem exists_pair_of_effective_action [FiniteDimensional ℝ E] [FiniteDimensional ℝ L]
    -- the local group and its Lie algebra
    (hm : ContDiffAt ℝ 2 m (0, 0)) (hm0 : ∀ᶠ h in 𝓝 (0 : V), m (0, h) = h)
    (hm1 : ∀ᶠ h in 𝓝 (0 : V), m (h, 0) = h) (e : L →ₗ[ℝ] V)
    (he : ∀ a b, e ⁅a, b⁆ = mixed m (e a) (e b) - mixed m (e b) (e a))
    -- the action
    (hA : ContDiffAt ℝ 3 A (0, o)) (h0 : ∀ᶠ u in 𝓝 o, A (0, u) = u)
    (hact : ∀ᶠ p in 𝓝 ((0, 0) : V × V), A (p.1, A (p.2, o)) = A (m p, o))
    -- the metric and the almost complex structure
    (hg : ContDiffAt ℝ 2 g o) (hsymm : ∀ᶠ u in 𝓝 o, ∀ v w, g u v w = g u w v)
    (hpos : ∀ v, v ≠ 0 → 0 < g o v v) (hJ : DifferentiableAt ℝ J o)
    (hsq : ∀ v, J o (J o v) = -v) (hskew : ∀ v w, g o (J o v) w = -g o v (J o w))
    -- invariance
    (hinvg : ∀ᶠ p in 𝓝 ((0, o) : V × E), ∀ v w, g (A p) (fderiv ℝ A p (0, v))
      (fderiv ℝ A p (0, w)) = g p.2 v w)
    (hinvJ : ∀ᶠ h in 𝓝 (0 : V), ∀ v, J (A (h, o)) (fderiv ℝ A (h, o) (0, v)) =
      fderiv ℝ A (h, o) (0, J o v))
    -- the derivative of `J` for the Levi-Civita connection
    {nJ : E →ₗ[ℝ] End ℝ E}
    (hnJ : ∀ u v w, g o (nJ u v) w = g o (fderiv ℝ J o u v) w +
      christoffel (formMap ∘ₗ (fderiv ℝ g o).toLinearMap) u (J o v) w +
      christoffel (formMap ∘ₗ (fderiv ℝ g o).toLinearMap) u v (J o w))
    (nearly : ∀ u, nJ u u = 0) (strict : nJ ≠ 0)
    -- transitivity and effectiveness
    (htrans : ∀ v, ∃ a, field A (e a) o = v)
    (heff : ∀ a, (∀ᶠ u in 𝓝 o, field A (e a) u = 0) → a = 0) :
    ∃ (ι : E →ₗ[ℝ] L) (Λ : E →ₗ[ℝ] End ℝ E),
      IsNearlyKahlerPair (formMap (g o)) (endoMap (J o)) Λ ι (fieldMap A o ∘ₗ e) ∧
        ∀ x y, covDerivJ (endoMap (J o)) Λ x y = nJ x y :=
  exists_pair_of_action hm hm0 hm1 e he (hA.of_le (by norm_num)) h0 hact
    (hg.differentiableAt one_le_two) hsymm hpos hJ hsq hskew
    (Tendsto.eventually (tendsto_id.prodMk_nhds tendsto_const_nhds) hinvg) hinvJ hnJ nearly strict
    htrans fun a h1 h2 => heff a (field_eq_zero hA h0 hg hsymm hpos hinvg h1 h2)

end MathlibExt.LocalAction

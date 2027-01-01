import QOU.Transcendental.MathlibExt.ThreeSymmetricAction.FieldEqZero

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

Archimedean step: T3 `MathlibExt.LocalAction.exists_pair_of_effective_action`
-/

namespace MathlibExt.LocalAction

open Filter Topology Module MathlibExt.ThreeSymmetric

variable {V E : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup E]
  [NormedSpace ℝ E]

variable {A : V × E → E} {m : V × V → V} {o : E} {L : Type*} [LieRing L] [LieAlgebra ℝ L]
  {g : E → E →L[ℝ] E →L[ℝ] ℝ} {J : E → E →L[ℝ] E}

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
    (hg.differentiableAt two_ne_zero) hsymm hpos hJ hsq hskew
    (Tendsto.eventually (tendsto_id.prodMk_nhds tendsto_const_nhds) hinvg) hinvJ hnJ nearly strict
    htrans fun a h1 h2 => heff a (field_eq_zero hA h0 hg hsymm hpos hinvg h1 h2)

end MathlibExt.LocalAction

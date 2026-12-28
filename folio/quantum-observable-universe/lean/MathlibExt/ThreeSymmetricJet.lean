import MathlibExt.ThreeSymmetricComplement

/-!
# Nearly Kähler pairs from vector fields at one point

Let `𝔤` be a Lie algebra of vector fields `a*` on an open set of a vector space `T`, with
`[a, b]* = -[a*, b*]`, as for the action of a Lie group from the left. Let the fields preserve a
metric `g` and an almost complex structure `J`. This file uses only the values and the first
derivatives of these data at one point `o`:

* `X a` is `a*` at `o`, and `D a` is its derivative;
* `dg u` and `dJ u` are the derivatives of `g` and `J` in the direction `u`.

`christoffel dg u v w = g(∇_u v, w)` is Koszul's formula for constant fields `u, v, w`. The
operators `∇ a*` at `o` are skew, they have the bracket as torsion, and their commutator with `J` is
the derivative `∇ J` in the direction of `a*` (`exists_nomizu`).

`exists_pair_of_jet`: if `g` and `J` are nearly Kähler at `o` and not Kähler, the values `X a` span
`T`, and only `a = 0` has `X a = 0` and `D a = 0`, then `𝔤` is a nearly Kähler pair, and the tensor
`∇ J` of the pair is that of `g` and `J` at `o`.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §1 and §5.
-/

namespace MathlibExt.ThreeSymmetric

open Module

variable {L T : Type*} [LieRing L] [LieAlgebra ℝ L] [AddCommGroup T] [Module ℝ T]

/-- Koszul's formula `g(∇_u v, w) = ½ (∂_u g(v, w) + ∂_v g(u, w) - ∂_w g(u, v))` for constant
fields. -/
noncomputable def christoffel (dg : T →ₗ[ℝ] LinearMap.BilinForm ℝ T) (u v w : T) : ℝ :=
  (dg u v w + dg v u w - dg w u v) / 2

variable {dg : T →ₗ[ℝ] LinearMap.BilinForm ℝ T} (hdg : ∀ u v w, dg u v w = dg u w v)

include hdg in
theorem christoffel_symm (u v w : T) : christoffel dg u v w = christoffel dg v u w := by
  rw [christoffel, christoffel, hdg w u v]; ring

include hdg in
/-- The connection preserves the metric. -/
theorem christoffel_add (u v w : T) :
    christoffel dg u v w + christoffel dg u w v = dg u v w := by
  rw [christoffel, christoffel, hdg u w v]; ring

/-- The formula as a linear map in all arguments. -/
noncomputable def christoffelMap (dg : T →ₗ[ℝ] LinearMap.BilinForm ℝ T) (v : T) :
    T →ₗ[ℝ] Dual ℝ T :=
  LinearMap.mk₂ ℝ (fun u w => christoffel dg u v w)
    (fun u u' w => by simp only [christoffel, map_add, LinearMap.add_apply]; ring)
    (fun c u w => by simp only [christoffel, map_smul, LinearMap.smul_apply, smul_eq_mul]; ring)
    (fun u w w' => by simp only [christoffel, map_add, LinearMap.add_apply]; ring)
    fun c u w => by simp only [christoffel, map_smul, LinearMap.smul_apply, smul_eq_mul]; ring

variable {g : LinearMap.BilinForm ℝ T} {J : End ℝ T} {dJ : T →ₗ[ℝ] End ℝ T} {X : L →ₗ[ℝ] T}
  {D : L →ₗ[ℝ] End ℝ T}

/-- **The operators `∇ a*` at one point.** -/
theorem exists_nomizu [FiniteDimensional ℝ T] (hsymm : ∀ x y, g x y = g y x)
    (hpos : ∀ x, x ≠ 0 → 0 < g x x) (hJ : ∀ x y, g (J x) y = -g x (J y))
    (hdg : ∀ u v w, dg u v w = dg u w v)
    (hbr : ∀ a b, X ⁅a, b⁆ = D a (X b) - D b (X a))
    (hkill : ∀ a v w, dg (X a) v w + g (D a v) w + g v (D a w) = 0)
    (hhol : ∀ a v, dJ (X a) v = D a (J v) - J (D a v)) :
    ∃ N : L →ₗ[ℝ] End ℝ T,
      (∀ a v w, g (N a v) w = g (D a v) w + christoffel dg v (X a) w) ∧
      (∀ a b, N a (X b) - N b (X a) = X ⁅a, b⁆) ∧ (∀ a x y, g (N a x) y = -g x (N a y)) ∧
      ∀ a v w, g (N a (J v) - J (N a v)) w =
        g (dJ (X a) v) w + christoffel dg (X a) (J v) w + christoffel dg (X a) v (J w) := by
  have hinj : Function.Injective g := (injective_iff_map_eq_zero g).mpr fun x hx => by
    by_contra h
    exact (hpos x h).ne' (by rw [hx, LinearMap.zero_apply])
  let e := LinearEquiv.ofInjectiveOfFinrankEq g hinj Subspace.dual_finrank_eq.symm
  have he : ∀ (φ : Dual ℝ T) w, g (e.symm φ) w = φ w := fun φ w =>
    LinearMap.congr_fun (e.apply_symm_apply φ) w
  let N : L →ₗ[ℝ] End ℝ T := LinearMap.mk₂ ℝ
    (fun a v => D a v + e.symm (christoffelMap dg (X a) v))
    (fun a a' v => by
      have : christoffelMap dg (X (a + a')) v = christoffelMap dg (X a) v +
          christoffelMap dg (X a') v := LinearMap.ext fun w => by
        change christoffel dg v (X (a + a')) w =
          christoffel dg v (X a) w + christoffel dg v (X a') w
        simp only [christoffel, map_add, LinearMap.add_apply]; ring
      beta_reduce; rw [this, map_add, map_add, LinearMap.add_apply]; abel)
    (fun c a v => by
      have : christoffelMap dg (X (c • a)) v = c • christoffelMap dg (X a) v :=
        LinearMap.ext fun w => by
          change christoffel dg v (X (c • a)) w = c * christoffel dg v (X a) w
          simp only [christoffel, map_smul, LinearMap.smul_apply, smul_eq_mul]; ring
      beta_reduce; rw [this, map_smul, map_smul, LinearMap.smul_apply, smul_add])
    (fun a v v' => by beta_reduce; rw [map_add, map_add, map_add]; abel)
    fun c a v => by beta_reduce; rw [map_smul, map_smul, map_smul, smul_add]
  have hN : ∀ a v w, g (N a v) w = g (D a v) w + christoffel dg v (X a) w := fun a v w => by
    change g (D a v + e.symm (christoffelMap dg (X a) v)) w = _
    rw [map_add, LinearMap.add_apply, he]; rfl
  refine ⟨N, hN, fun a b => hinj (LinearMap.ext fun w => ?_), fun a x y => ?_, fun a v w => ?_⟩
  · rw [map_sub, LinearMap.sub_apply, hN, hN, hbr, map_sub, LinearMap.sub_apply,
      christoffel_symm hdg (X a)]
    ring
  · rw [hsymm x, hN, hN, christoffel_symm hdg x, christoffel_symm hdg y]
    have h1 := christoffel_add hdg (X a) x y
    have h2 := hkill a x y
    rw [hsymm x] at h2
    linarith
  · rw [map_sub, LinearMap.sub_apply, hJ, hN, hN, hhol, map_sub, LinearMap.sub_apply, hJ,
      christoffel_symm hdg (J v), christoffel_symm hdg v]
    ring

/-- **A nearly Kähler pair from vector fields at one point.** -/
theorem exists_pair_of_jet [FiniteDimensional ℝ L] [FiniteDimensional ℝ T] {nJ : T →ₗ[ℝ] End ℝ T}
    (hsymm : ∀ x y, g x y = g y x) (hpos : ∀ x, x ≠ 0 → 0 < g x x) (hsq : ∀ x, J (J x) = -x)
    (hJ : ∀ x y, g (J x) y = -g x (J y)) (hdg : ∀ u v w, dg u v w = dg u w v)
    (hnJ : ∀ u v w, g (nJ u v) w =
      g (dJ u v) w + christoffel dg u (J v) w + christoffel dg u v (J w))
    (nearly : ∀ u, nJ u u = 0) (strict : nJ ≠ 0) (hX : Function.Surjective X)
    (hbr : ∀ a b, X ⁅a, b⁆ = D a (X b) - D b (X a))
    (hkill : ∀ a v w, dg (X a) v w + g (D a v) w + g v (D a w) = 0)
    (hhol : ∀ a v, dJ (X a) v = D a (J v) - J (D a v))
    (hfaith : ∀ a, X a = 0 → D a = 0 → a = 0) :
    ∃ (ι : T →ₗ[ℝ] L) (Λ : T →ₗ[ℝ] End ℝ T), IsNearlyKahlerPair g J Λ ι X ∧
      ∀ x y, covDerivJ J Λ x y = nJ x y := by
  have hinj : Function.Injective g := (injective_iff_map_eq_zero g).mpr fun x hx => by
    by_contra h
    exact (hpos x h).ne' (by rw [hx, LinearMap.zero_apply])
  obtain ⟨N, -, h1, h2, h3⟩ := exists_nomizu hsymm hpos hJ hdg hbr hkill hhol
  have h4 : ∀ a v, N a (J v) - J (N a v) = nJ (X a) v := fun a v =>
    hinj (LinearMap.ext fun w => by rw [h3, hnJ])
  obtain ⟨ι, h⟩ := exists_isNearlyKahlerPair hX hsymm hpos hsq hJ h1 h2
    (fun a ha x => by
      rw [← sub_eq_zero, h4, ha, map_zero, LinearMap.zero_apply])
    (fun a ha h => hfaith a ha (LinearMap.ext fun x => by
      obtain ⟨b, rfl⟩ := hX x
      have := h b
      rwa [hbr, ha, map_zero, sub_zero] at this))
    (fun a => by rw [← sub_eq_zero, h4, nearly])
    fun h => strict (LinearMap.ext fun u => LinearMap.ext fun v => by
      obtain ⟨a, rfl⟩ := hX u
      rw [← h4, h, sub_self]; rfl)
  refine ⟨ι, N ∘ₗ ι, h, fun x y => ?_⟩
  have h5 := h4 (ι x) y
  rw [h.pair.red.proj] at h5
  exact h5

end MathlibExt.ThreeSymmetric

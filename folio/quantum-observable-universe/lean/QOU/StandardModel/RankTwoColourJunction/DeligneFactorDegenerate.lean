import QOU.StandardModel.RankTwoColourJunction.DeligneFactorInstance

/-!
# The Deligne-factor class fails for empty gauge families

Bean `qou-ijqk`. `RankTwoColourIsDeligneFactor` is claimed only for the intended gauge families
(`deligneFactor_intended_of_domain`). This module shows it is not vacuous: with both gauge families empty,
every gauge-commutation hypothesis is void, and a braided invertible crossing that is not a
scalar times a product crossing exists.

The crossing is a twisted flip on two quark strands. With strand labels `x = (v, w)`,
`v : Fin 2`, `w : Fin 3`, it sends `f` to `(x₁, x₂) ↦ λ(x₁, x₂) · f(x₂, x₁)`, with
`λ = -1` when both strands carry label `(0, 0)` and `λ = 1` otherwise.

* It satisfies the braid relation: both sides send `f` to
  `(x₁, x₂, x₃) ↦ λ(x₁,x₂) λ(x₁,x₃) λ(x₂,x₃) f(x₃, x₂, x₁)`. Any flip twisted by a function
  `λ` braids.
* It squares to `1`, since `λ` is symmetric and `λ² = 1`.
* It is not `c · (X ⊗ Y)`. A product crossing has matrix entries `c · A(u,u') · B(w,w')` in
  the flavour indices `u` and colour indices `w`, so its entries at the flipped positions
  satisfy `λ(u,w) λ(u',w') = λ(u,w') λ(u',w)`. At `u = w = 0`, `u' = (0,1)`, `w' = (0,1)` the
  left side is `-1` and the right side is `1`.

The only hypothesis on the ring is `2 ≠ 0`. Over a ring with `2 = 0` the twist is the plain
flip, which is a product crossing.
-/

namespace QOU.StandardModel.RankTwoColourJunction

open TensorProduct QOU.StandardModel.GaugeCommutantOperatorTensor
  QOU.StandardModel.RankTwoProductFormGlue
open QOU.StandardModel.GaugeCommutantHighestWeight (VV WW)

section Degenerate

variable {R : Type*} [CommRing R]

/-- Exchange of the two strands, on flavour and colour indices together. -/
def strandSwap (z : VV × WW) : VV × WW := ((z.1.2, z.1.1), (z.2.2, z.2.1))

/-- The twist: `-1` when both strands carry label `(0, 0)`, `1` otherwise. -/
def twist (R : Type*) [CommRing R] (z : VV × WW) : R :=
  if z.1 = (0, 0) ∧ z.2 = (0, 0) then -1 else 1

theorem twist_strandSwap (z : VV × WW) : twist R (strandSwap z) = twist R z := by
  obtain ⟨⟨a, b⟩, ⟨c, d⟩⟩ := z
  simp only [twist, strandSwap, Prod.mk.injEq]
  congr 1
  apply propext
  tauto

theorem twist_mul_self (z : VV × WW) : twist R z * twist R z = 1 := by
  unfold twist; split_ifs <;> ring

/-- The twisted flip on the function-space model of two quark strands. -/
def twistedFlip (R : Type*) [CommRing R] : Module.End R (VV × WW → R) where
  toFun f z := twist R z * f (strandSwap z)
  map_add' f g := by funext z; simp [mul_add]
  map_smul' c f := by funext z; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem twistedFlip_apply (f : VV × WW → R) (z : VV × WW) :
    twistedFlip R f z = twist R z * f (strandSwap z) := rfl

theorem twistedFlip_mul_self : twistedFlip R * twistedFlip R = 1 := by
  refine LinearMap.ext fun f => funext fun z => ?_
  change twist R z * (twist R (strandSwap z) * f (strandSwap (strandSwap z))) = f z
  rw [twist_strandSwap, ← mul_assoc, twist_mul_self, one_mul]
  rfl

/-- The twisted flip satisfies the braid relation on the three-strand model. -/
theorem twistedFlip_braid :
    E12 (twistedFlip R) * E23 (twistedFlip R) * E12 (twistedFlip R) =
      E23 (twistedFlip R) * E12 (twistedFlip R) * E23 (twistedFlip R) := by
  refine LinearMap.ext fun f => funext fun z => ?_
  simp only [Module.End.mul_apply, E12, E23, LinearMap.coe_mk, AddHom.coe_mk, twistedFlip_apply,
    strandSwap]
  ring

/-- The twisted flip, transported to two quark strands `(V ⊗ W) ⊗ (V ⊗ W)`. -/
noncomputable def twistedCrossing (R : Type*) [CommRing R] :
    Module.End R (Strand R ⊗[R] Strand R) :=
  (e2 R).conj.symm (twistedFlip R)

/-- A product crossing evaluated on a product of indicator vectors. -/
theorem otens_indicator (T : Module.End R (VV → R)) (U : Module.End R (WW → R)) (a : VV)
    (b : WW) (z : VV × WW) :
    otens T U (fun y => (if y.1 = a then (1 : R) else 0) * (if y.2 = b then 1 else 0)) z =
      T (fun y => if y = a then 1 else 0) z.1 * U (fun y => if y = b then 1 else 0) z.2 := by
  rw [otens_prod (f := fun y => if y = a then (1 : R) else 0)
    (g := fun y => if y = b then (1 : R) else 0)]

/-- **The Deligne-factor class fails for empty gauge families.** Over any commutative ring with
`2 ≠ 0`, with both gauge families empty, the twisted flip is an invertible braided crossing that
commutes with every (absent) gauge operator and is not a scalar times a product crossing. -/
theorem not_deligneFactor_empty (h2 : (2 : R) ≠ 0) :
    ¬ RankTwoColourIsDeligneFactor R (Colour R)
      (fun e : Empty => (e.elim : Module.End R (Fibre R ⊗[R] Fibre R)))
      (fun e : Empty => (e.elim : Module.End R (Colour R ⊗[R] Colour R))) := by
  intro hD
  have hconj : (e2 R).conj (twistedCrossing R) = twistedFlip R := by
    simp [twistedCrossing]
  have hunit : IsUnit (twistedCrossing R) := by
    have h : twistedCrossing R * twistedCrossing R = 1 := (e2 R).conj.injective (by
      rw [conj_mul, hconj, twistedFlip_mul_self]; exact (LinearEquiv.conj_id _).symm)
    exact ⟨⟨twistedCrossing R, twistedCrossing R, h, h⟩, rfl⟩
  have hYB : YangBaxter R (Strand R) (twistedCrossing R) := by
    show (twistedCrossing R).rTensor (Strand R) * _ * _ = _
    apply (e3 R).conj.injective
    simp only [conj_mul, conj_e3_rTensor, conj_e3_lTensor, hconj]
    exact twistedFlip_braid
  obtain ⟨c, X, Y, hS⟩ := hD.product_form (twistedCrossing R) hunit hYB
    (fun e => e.elim) (fun e => e.elim)
  have hS' : twistedFlip R = (c : R) • otens ((eV R).conj X) ((eW R).conj Y) := by
    rw [← hconj, hS, map_smul, conj_e2_productCrossing]
  -- Matrix entries at the flipped positions.
  set A : VV → VV → R := fun u u' => (eV R).conj X (fun y => if y = u' then 1 else 0) u
  set B : WW → WW → R := fun w w' => (eW R).conj Y (fun y => if y = w' then 1 else 0) w
  have entry : ∀ u : VV, ∀ w : WW,
      twist R (u, w) = (c : R) * (A u (u.2, u.1) * B w (w.2, w.1)) := by
    intro u w
    have := LinearMap.congr_fun hS'
      (fun y => (if y.1 = (u.2, u.1) then (1 : R) else 0) * (if y.2 = (w.2, w.1) then 1 else 0))
    have := congrFun this (u, w)
    rw [LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul, otens_indicator,
      twistedFlip_apply] at this
    simpa [strandSwap, A, B, LinearEquiv.conj_apply] using this
  have key := congrArg₂ (· * ·) (entry (0, 0) (0, 0)) (entry (0, 1) (0, 1))
  have key' := congrArg₂ (· * ·) (entry (0, 0) (0, 1)) (entry (0, 1) (0, 0))
  have hl : twist R ((0, 0), (0, 0)) * twist R ((0, 1), (0, 1)) = -1 := by
    simp [twist]
  have hr : twist R ((0, 0), (0, 1)) * twist R ((0, 1), (0, 0)) = 1 := by
    simp [twist]
  simp only at key key'
  have : (-1 : R) = 1 := by
    rw [← hl, ← hr, key, key']
    ring
  apply h2
  linear_combination -this

end Degenerate

end QOU.StandardModel.RankTwoColourJunction

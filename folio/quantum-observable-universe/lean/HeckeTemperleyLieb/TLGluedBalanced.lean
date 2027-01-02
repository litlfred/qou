import HeckeTemperleyLieb.TLGluedBraided

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# The balancing twist on the glued Temperley–Lieb category

On the glued Temperley–Lieb category `GObj T hε` (quotient by negligibles, `δ = A² + A⁻²`) and its
idempotent completion `TLMonObj T hε`, this file builds the balancing twist and the
`MathlibExt.BalancedCategory` instance over the braiding of `TLGluedBraided`.

The twist on `[a]` (that is, `a + 1` strands) is `ι^{(a+1)²} θ_a`, where `θ_a` is the framed full
twist `TLQuotientBraiding.twistQ` and `ι² = -1`. The extra scalar matches the scaling
`ι^{(a+1)(b+1)}` of the braiding: since `(a+b+2)² = (a+1)² + (b+1)² + 2(a+1)(b+1)`, the balancing
identity `θ_{X⊗Y} = β_{X,Y} β_{Y,X} (θ_X ⊗ θ_Y)` follows from `twistQ_balance`. Because `ι⁴ = 1`,
`ι^{(a+3)²} = ι^{(a+1)²}`, so the scaled twist still commutes with the cup map (`twistQ_capQ`) and
is natural on every glued morphism.

## Main results

* `θG_nat`: naturality of the twist on every glued morphism.
* `θG_tensor`: the balancing identity on `GObj`.
* `θG_unit`: the twist fixes the zero-strand idempotent `δ⁻¹ e₀`; the framing `(A³)²` cancels the
  curl `σ² e₀ = A⁻⁶ e₀`.
* `balancedCategory`: `MathlibExt.BalancedCategory (TLMonObj T hε)`.

## References

-- Ref: [kauffman1987] https://doi.org/10.1016/0040-9383(87)90009-7
-- Ref: [turaev1994] https://doi.org/10.1515/9783110435221
-- Ref: [leitner2026] Ch. braids-and-knots (glued Temperley–Lieb category)
-/

namespace QOU.HeckeTemperleyLieb.TLGluedBraided

open CategoryTheory
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLCableBraiding QOU.HeckeTemperleyLieb.TLZigzag
open QOU.HeckeTemperleyLieb.TLRectHom QOU.HeckeTemperleyLieb.TLQuotientTensor
open QOU.HeckeTemperleyLieb.TLQuotientBraiding QOU.HeckeTemperleyLieb.TLGluedAssoc
open QOU.HeckeTemperleyLieb.TLSlideIso QOU.HeckeTemperleyLieb.TLCupCap
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLNegligible QOU.HeckeTemperleyLieb.TLQuotientModular

section Balanced

variable {K : Type*} [CommRing K] {δ ε : K} {T : MarkovTower δ ε} {hε : δ * ε = 1}

variable (T) in
/-- The scaled twist `ι^{(n+1)²} θ_n` on the quotient. -/
noncomputable def zθ (A ι : K) (n : ℕ) : Q T n := ι ^ ((n + 1) * (n + 1)) • twistQ A T n

variable {A : K} (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) {ι : K} (hι : ι ^ 2 = -1)

include hι in
theorem iota_four : ι ^ 4 = 1 := by
  rw [show 4 = 2 * 2 from rfl, pow_mul, hι]; norm_num

include hι in
theorem iota_sq_shift (n : ℕ) :
    ι ^ ((n + 1 + 1 + 1) * (n + 1 + 1 + 1)) = ι ^ ((n + 1) * (n + 1)) := by
  rw [show (n + 1 + 1 + 1) * (n + 1 + 1 + 1) = (n + 1) * (n + 1) + 4 * (n + 2) by ring, pow_add,
    pow_mul ι 4, iota_four hι, one_pow, mul_one]

include hA hδ in
theorem zθ_comm (n : ℕ) (φ : Q T n) : zθ T A ι n * φ = φ * zθ T A ι n := by
  rw [zθ, smul_mul_assoc, mul_smul_comm, twistQ_comm hA hδ]

include hA hδ hι in
theorem zθ_capQ (n : ℕ) (φ : Q T n) :
    zθ T A ι (n + 1 + 1) * capQ T hε n φ = capQ T hε n (zθ T A ι n * φ) := by
  rw [zθ, zθ, smul_mul_assoc, twistQ_capQ hA hδ, smul_mul_assoc, capQ_smul, iota_sq_shift hι]

variable (hε) in
/-- **The balancing twist on the glued category**: `ι^{(a+1)²} θ_a : [a] ⟶ [a]`. -/
noncomputable def θG (A ι : K) (X : GObj T hε) : X ⟶ X :=
  gl T hε X.a le_rfl rfl le_rfl rfl (zθ T A ι X.a) (mem_top X.a _)

include hA hδ hι in
theorem θG_cup (M : ℕ) :
    θG hε A ι (GObj.mk M) ≫ gl T hε (M + 1 + 1) (a := M) (b := M + 1 + 1) (by omega) (by omega)
      le_rfl rfl (PQ T M (M + 1 + 1)) (PQ_mem_up (hε := hε) M _) =
    gl T hε (M + 1 + 1) (a := M) (b := M + 1 + 1) (by omega) (by omega)
      le_rfl rfl (PQ T M (M + 1 + 1)) (PQ_mem_up (hε := hε) M _) ≫
        θG hε A ι (GObj.mk (M + 1 + 1)) := by
  unfold θG
  rw [gl_lift M, gl_comp, gl_comp]
  refine gl_congr _ _ _ _ _ _ _ ?_
  dsimp only
  rw [← capQ_PQ T hε (a := M) (n := M) (by omega), PQ_self, ← capQ_mul, zθ_capQ hA hδ hι,
    one_mul, mul_one]

include hA hδ hι in
theorem θG_cap (M : ℕ) :
    θG hε A ι (GObj.mk (M + 1 + 1)) ≫ gl T hε (M + 1 + 1) (a := M + 1 + 1) (b := M) le_rfl rfl
      (by omega) (by omega) (PQ T M (M + 1 + 1)) (PQ_mem_down (hε := hε) M _) =
    gl T hε (M + 1 + 1) (a := M + 1 + 1) (b := M) le_rfl rfl
      (by omega) (by omega) (PQ T M (M + 1 + 1)) (PQ_mem_down (hε := hε) M _) ≫
        θG hε A ι (GObj.mk M) := by
  unfold θG
  rw [gl_lift M, gl_comp, gl_comp]
  refine gl_congr _ _ _ _ _ _ _ ?_
  dsimp only
  rw [← capQ_PQ T hε (a := M) (n := M) (by omega), PQ_self, ← zθ_comm hA hδ, zθ_capQ hA hδ hι,
    ← capQ_mul]

include hA hδ in
theorem θG_base (N : ℕ) (φ : Q T N) :
    θG hε A ι (GObj.mk N) ≫ gl T hε N le_rfl rfl le_rfl rfl φ (mem_top N φ) =
      gl T hε N le_rfl rfl le_rfl rfl φ (mem_top N φ) ≫ θG hε A ι (GObj.mk N) := by
  unfold θG
  rw [gl_comp, gl_comp]
  exact gl_congr _ _ _ _ _ _ _ (zθ_comm hA hδ N φ).symm

include hA hδ hι in
/-- **Naturality of the twist** on every glued morphism. -/
theorem θG_nat {X Y : GObj T hε} (f : X ⟶ Y) : θG hε A ι X ≫ f = f ≫ θG hε A ι Y :=
  glued_induction (P := fun {X Y} (f : X ⟶ Y) => θG hε A ι X ≫ f = f ≫ θG hε A ι Y)
    (fun X => by (try dsimp only); rw [Category.comp_id, Category.id_comp])
    (by intro X Y; rw [Limits.comp_zero, Limits.zero_comp])
    (fun {X Y Z} {f g} h1 h2 => by
      try dsimp only at h1 h2 ⊢
      rw [← Category.assoc, h1, Category.assoc, h2, Category.assoc])
    (fun M => θG_cup hA hδ hι M) (fun M => θG_cap hA hδ hι M)
    (fun N φ => θG_base hA hδ N φ) f


/-! ### Inverse, unit and balancing on the glued category -/

variable (hε) in
/-- The inverse twist `ι^{-(a+1)²} θ_a⁻¹`, with `ι⁻¹ = -ι`. -/
noncomputable def θGi (A ι : K) (X : GObj T hε) : X ⟶ X :=
  gl T hε X.a le_rfl rfl le_rfl rfl ((-ι) ^ ((X.a + 1) * (X.a + 1)) • twistInvQ A T X.a)
    (mem_top X.a _)

include hA hδ hι in
theorem θG_θGi (X : GObj T hε) : θG hε A ι X ≫ θGi hε A ι X = 𝟙 X := by
  unfold θG θGi
  rw [gl_comp]
  refine (gl_congr _ _ _ _ _ _ (mem_top _ 1) ?_).trans (gl_id _)
  rw [zθ, smul_mul_smul_comm, inv_mul_twistQ hA hδ, mul_comm,
    iota_pow_mul_neg_pow hι, one_smul]

include hA hδ hι in
theorem θGi_θG (X : GObj T hε) : θGi hε A ι X ≫ θG hε A ι X = 𝟙 X := by
  unfold θG θGi
  rw [gl_comp]
  refine (gl_congr _ _ _ _ _ _ (mem_top _ 1) ?_).trans (gl_id _)
  rw [zθ, smul_mul_smul_comm, twistQ_mul_inv hA hδ,
    iota_pow_mul_neg_pow hι, one_smul]

include hA hδ hι in
theorem θGi_nat {X Y : GObj T hε} (f : X ⟶ Y) : θGi hε A ι X ≫ f = f ≫ θGi hε A ι Y := by
  calc θGi hε A ι X ≫ f = θGi hε A ι X ≫ (f ≫ θG hε A ι Y) ≫ θGi hε A ι Y := by
        rw [Category.assoc, θG_θGi hA hδ hι, Category.comp_id]
    _ = f ≫ θGi hε A ι Y := by
        rw [← θG_nat hA hδ hι, ← Category.assoc, ← Category.assoc, θGi_θG hA hδ hι,
          Category.id_comp]

include hA hδ in
/-- The framed full twist fixes the zero-strand idempotent: the framing `(A³)²` cancels the curl
`σ² e = A⁻⁶ e`. -/
theorem twist_vacTL : twist δ A 1 * TLGluedMonoidal.vacTL δ = TLGluedMonoidal.vacTL δ := by
  have hX : Θ δ A 1 0 1 = X δ A 1 0 * X δ A 1 0 := by simp [Θ, D, C, H]
  have hg : gen δ 1 0 = E δ 1 0 := rfl
  have h1 := X_mul_E_self (N := 1) (i := 0) hA hδ (by omega)
  rw [twist, TLGluedMonoidal.vacTL, hX, hg]
  simp only [mul_smul_comm, smul_mul_assoc, mul_assoc, h1, smul_smul]
  congr 1
  linear_combination (Ring.inverse δ * (A * Ring.inverse A + 1) *
    (A ^ 2 * Ring.inverse A ^ 2 - A * Ring.inverse A + 1) *
    (A ^ 2 * Ring.inverse A ^ 2 + A * Ring.inverse A + 1)) * Ring.inverse_mul_cancel A hA

include hA hδ hι in
theorem θG_unit : TLGluedMonoidal.vacIdem (T := T) (hε := hε) ≫ θG hε A ι (GObj.mk 1) =
    TLGluedMonoidal.vacIdem := by
  unfold θG TLGluedMonoidal.vacIdem
  rw [gl_comp]
  refine gl_congr _ _ _ _ _ _ _ ?_
  rw [zθ, show (1 + 1) * (1 + 1) = 4 from rfl, iota_four hι, one_smul, twistQ,
    TLGluedMonoidal.vacQ, ← RingCon.coe_mul, twist_vacTL hA hδ]

theorem recastQ_rfl {N : ℕ} (h : N = N) (φ : Q T N) : recastQ T h φ = φ := rfl

theorem recastQ_smul' {N N' : ℕ} (h : N = N') (c : K) (φ : Q T N) :
    recastQ T h (c • φ) = c • recastQ T h φ := by
  subst h; rfl

include hA hδ in
theorem zθ_balance (a b : ℕ) (h : b + a + 1 = a + b + 1) :
    zθ T A ι (a + b + 1) =
      tensQ T (zθ T A ι a) (zθ T A ι b) * recastQ T h (brQ T A ι b a) * brQ T A ι a b := by
  rw [zθ, zθ, zθ, brQ_eq, brQ_eq, twistQ_balance hA hδ, tensQ_smul_left, tensQ_smul_right,
    recastQ_smul']
  simp only [smul_mul_assoc, mul_smul_comm, smul_smul]
  congr 1
  simp only [← pow_add]
  congr 1
  ring

include hA hδ in
/-- **The balancing identity on the glued category**:
`θ_{X ⊗ Y} = β_{X,Y} ≫ β_{Y,X} ≫ (θ_X ⊗ θ_Y)`. -/
theorem θG_tensor (X Y : GObj T hε) :
    θG hε A ι (tensObj X Y) =
      βG hε A ι X Y ≫ βG hε A ι Y X ≫ tensHom (θG hε A ι X) (θG hε A ι Y) := by
  obtain ⟨a⟩ := X
  obtain ⟨b⟩ := Y
  unfold θG βG
  rw [tensHom_gl, gl_comp' (T := T) (hε := hε) (h := ?h1),
    gl_comp' (T := T) (hε := hε) (h := ?h2)]
  rotate_left
  all_goals try (first | rfl | (dsimp only [tensObj]; omega))
  refine gl_congr (T := T) (hε := hε) _ _ _ _ _ _ _ ?_
  dsimp only
  rw [tensLvl_base T _ (mem_top _ _), recastQ_rfl]
  exact zθ_balance hA hδ a b _


/-! ### The balanced structure on the idempotent completion -/

open QOU.HeckeTemperleyLieb.TLGluedMonoidal

include hA hδ hι in
theorem corner_θG (P : TLMonObj T hε) :
    P.p ≫ (P.p ≫ θG hε A ι P.X) ≫ P.p = P.p ≫ θG hε A ι P.X := by
  rw [Category.assoc, θG_nat hA hδ hι P.p, ← Category.assoc, P.idem, ← Category.assoc, P.idem]

include hA hδ hι in
theorem corner_θGi (P : TLMonObj T hε) :
    P.p ≫ (P.p ≫ θGi hε A ι P.X) ≫ P.p = P.p ≫ θGi hε A ι P.X := by
  rw [Category.assoc, θGi_nat hA hδ hι P.p, ← Category.assoc, P.idem, ← Category.assoc, P.idem]

/-- The twist on the idempotent completion. -/
noncomputable def mTwist (P : TLMonObj T hε) : P ⟶ P :=
  ⟨P.p ≫ θG hε A ι P.X, corner_θG hA hδ hι P⟩

/-- The inverse twist on the idempotent completion. -/
noncomputable def mTwistInv (P : TLMonObj T hε) : P ⟶ P :=
  ⟨P.p ≫ θGi hε A ι P.X, corner_θGi hA hδ hι P⟩

theorem mTwist_hom_inv (P : TLMonObj T hε) :
    mTwist hA hδ hι P ≫ mTwistInv hA hδ hι P = 𝟙 P := TLMonHom.ext (by
  show (P.p ≫ θG hε A ι P.X) ≫ (P.p ≫ θGi hε A ι P.X) = P.p
  rw [Category.assoc, ← Category.assoc (θG _ _ _ _), θG_nat hA hδ hι P.p, Category.assoc,
    θG_θGi hA hδ hι, Category.comp_id, P.idem])

theorem mTwist_inv_hom (P : TLMonObj T hε) :
    mTwistInv hA hδ hι P ≫ mTwist hA hδ hι P = 𝟙 P := TLMonHom.ext (by
  show (P.p ≫ θGi hε A ι P.X) ≫ (P.p ≫ θG hε A ι P.X) = P.p
  rw [Category.assoc, ← Category.assoc (θGi _ _ _ _), θGi_nat hA hδ hι P.p, Category.assoc,
    θGi_θG hA hδ hι, Category.comp_id, P.idem])

/-- **The balanced (ribbon-twist) structure** on the idempotent-completed glued Temperley–Lieb
category, for `δ = A² + A⁻²` and `ι² = -1`: the twist is `ι^{(a+1)²}` times the framed full twist
of `TLQuotientBraiding`, and it satisfies `θ_{X⊗Y} = β_{X,Y} β_{Y,X} (θ_X ⊗ θ_Y)` for the braiding
`braidedCategory`. -/
noncomputable def balancedCategory :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.BalancedCategory (TLMonObj T hε) :=
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  { twist := mTwist hA hδ hι
    twist_isIso := fun P => ⟨⟨mTwistInv hA hδ hι P, mTwist_hom_inv hA hδ hι P,
      mTwist_inv_hom hA hδ hι P⟩⟩
    twist_unit := TLMonHom.ext (by
      show vacIdem ≫ θG hε A ι (GObj.mk 1) = vacIdem
      exact θG_unit hA hδ hι)
    twist_naturality := fun {X Y} f => TLMonHom.ext (by
      show (X.p ≫ θG hε A ι X.X) ≫ f.f = f.f ≫ Y.p ≫ θG hε A ι Y.X
      rw [Category.assoc, θG_nat hA hδ hι, ← Category.assoc, f.comm_left, ← Category.assoc,
        f.comm_right])
    twist_tensor := fun X Y => TLMonHom.ext (by
      show tensHom X.p Y.p ≫ θG hε A ι (tensObj X.X Y.X) =
        (tensHom X.p Y.p ≫ βG hε A ι X.X Y.X) ≫ (tensHom Y.p X.p ≫ βG hε A ι Y.X X.X) ≫
          tensHom (X.p ≫ θG hε A ι X.X) (Y.p ≫ θG hε A ι Y.X)
      have h1 : tensHom Y.p X.p ≫ tensHom Y.p X.p = tensHom Y.p X.p := by
        rw [← tensHom_comp, X.idem, Y.idem]
      have h2 : tensHom X.p Y.p ≫ tensHom X.p Y.p = tensHom X.p Y.p := by
        rw [← tensHom_comp, X.idem, Y.idem]
      rw [θG_tensor hA hδ, tensHom_comp]
      simp only [Category.assoc]
      rw [βG_nat_assoc hA hδ hι Y.p X.p, reassoc_of% h1, βG_nat_assoc hA hδ hι X.p Y.p,
        reassoc_of% h2]) }

end Balanced

end QOU.HeckeTemperleyLieb.TLGluedBraided

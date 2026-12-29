import BraidKnotOctonion.G2SixSphere

/-!
# BraidKnotOctonion.SixSphereProjection — the central projection of the six-sphere

The algebra of the central projection `(t, v) ↦ v / t` of `ℝ⁷ = ℝ ⊕ ℝ⁶` (`proj`) and of its
differential (`dproj`), and the action of `G₂` on the unit sphere of `ℝ⁷` (`Sphere`).

The vector `(1, u)` is `aff u`. The differential at `y` is `0` on `y`, and it changes by the factor
`1 / c` when `y` changes to `c y`. By these rules a linear map of `ℝ⁷` acts in the projection.

`QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6` uses this file for the nearly Kähler
structure of `S⁶`.
-/

namespace QOU.Eightfold.ButruilleNK.S6

open MathlibExt.CrossSeven

/-! ## `ℝ⁷ = ℝ ⊕ ℝ⁶` -/

/-- The inclusion `v ↦ (0, v)`. -/
def ins : E6 →ₗ[ℝ] V7 ℝ where
  toFun v := Fin.cons 0 fun i => v i
  map_add' v w := by ext i; refine Fin.cases ?_ (fun j => ?_) i <;> simp
  map_smul' c v := by ext i; refine Fin.cases ?_ (fun j => ?_) i <;> simp

/-- The projection `(t, v) ↦ v`. -/
def tl : V7 ℝ →ₗ[ℝ] E6 where
  toFun y := WithLp.toLp 2 fun i => y i.succ
  map_add' v w := by ext i; simp
  map_smul' c v := by ext i; simp

theorem ins_zero (v : E6) : ins v 0 = 0 := rfl

theorem ins_succ (v : E6) (i : Fin 6) : ins v i.succ = v i := rfl

theorem tl_apply (y : V7 ℝ) (i : Fin 6) : tl y i = y i.succ := rfl

theorem tl_ins (v : E6) : tl (ins v) = v := by ext i; rfl

theorem ins_tl (y : V7 ℝ) : ins (tl y) = y - y 0 • e1 := by
  ext i; refine Fin.cases ?_ (fun j => ?_) i <;> simp [ins, tl, e1]

theorem tl_e1 : tl e1 = 0 := by ext i; simp [tl, e1]

theorem e1_dot (y : V7 ℝ) : e1 ⬝ᵥ y = y 0 := by simp [e1]

/-- The vector `(1, u)`. -/
def aff (u : E6) : V7 ℝ := e1 + ins u

theorem aff_zero (u : E6) : aff u 0 = 1 := by simp [aff, ins_zero, e1]

theorem tl_aff (u : E6) : tl (aff u) = u := by rw [aff, map_add, tl_e1, zero_add, tl_ins]

/-! ## The central projection and its differential -/

/-- The central projection `(t, v) ↦ v / t`. -/
noncomputable def proj (y : V7 ℝ) : E6 := (y 0)⁻¹ • tl y

/-- The differential of `proj` at `y`. -/
noncomputable def dproj (y : V7 ℝ) : V7 ℝ →ₗ[ℝ] E6 where
  toFun w := (y 0)⁻¹ • (tl w - (w 0 * (y 0)⁻¹) • tl y)
  map_add' v w := by simp only [map_add, Pi.add_apply]; module
  map_smul' c v := by simp only [map_smul, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; module

theorem dproj_apply (y w : V7 ℝ) :
    dproj y w = (y 0)⁻¹ • (tl w - (w 0 * (y 0)⁻¹) • tl y) := rfl

theorem dproj_self {y : V7 ℝ} (h : y 0 ≠ 0) : dproj y y = 0 := by
  rw [dproj_apply, mul_inv_cancel₀ h, one_smul, sub_self, smul_zero]

theorem dproj_smul {c : ℝ} (hc : c ≠ 0) (y w : V7 ℝ) : dproj (c • y) w = c⁻¹ • dproj y w := by
  rw [dproj_apply, dproj_apply, map_smul, Pi.smul_apply, smul_eq_mul, mul_inv, smul_smul,
    smul_smul]
  congr 3
  linear_combination (w 0 * (y 0)⁻¹) * inv_mul_cancel₀ hc

theorem ins_dproj {y : V7 ℝ} (h : y 0 ≠ 0) (w : V7 ℝ) :
    ins (dproj y w) = (y 0)⁻¹ • w - ((y 0)⁻¹ * (w 0 * (y 0)⁻¹)) • y := by
  rw [dproj_apply, map_smul, map_sub, map_smul, ins_tl, ins_tl]
  have h1 : (w 0 * (y 0)⁻¹) * y 0 = w 0 := inv_mul_cancel_right₀ h _
  have h2 : ((w 0 * (y 0)⁻¹) * y 0) • e1 = w 0 • e1 := by rw [h1]
  linear_combination (norm := module) (y 0)⁻¹ • h2

theorem aff_proj {y : V7 ℝ} (h : y 0 ≠ 0) : aff (proj y) = (y 0)⁻¹ • y := by
  rw [aff, proj, map_smul, ins_tl, smul_sub, smul_smul, inv_mul_cancel₀ h]
  module

theorem proj_smul {c : ℝ} (hc : c ≠ 0) (y : V7 ℝ) : proj (c • y) = proj y := by
  rw [proj, proj, map_smul, Pi.smul_apply, smul_eq_mul, mul_inv, smul_smul]
  congr 1
  linear_combination (y 0)⁻¹ * inv_mul_cancel₀ hc

theorem proj_aff (u : E6) : proj (aff u) = u := by rw [proj, aff_zero, tl_aff, inv_one, one_smul]

theorem aff_dot (u v : E6) : aff u ⬝ᵥ ins v = ins u ⬝ᵥ ins v := by
  rw [aff, add_dotProduct, e1_dot, ins_zero, zero_add]

theorem aff_dot_aff (u : E6) : aff u ⬝ᵥ aff u = 1 + ins u ⬝ᵥ ins u := by
  rw [← aff_dot]
  nth_rewrite 2 [aff]
  rw [dotProduct_add, dotProduct_comm, e1_dot, aff_zero]

theorem aff_pos (u : E6) : 0 < aff u ⬝ᵥ aff u := by
  rw [aff_dot_aff]
  have : 0 ≤ ins u ⬝ᵥ ins u := Finset.sum_nonneg fun i _ => mul_self_nonneg _
  linarith

theorem e1_dot_e1 : e1 ⬝ᵥ e1 = 1 := by simp [e1]

theorem cross7_e1_zero (y : V7 ℝ) : cross7 e1 y 0 = 0 := by
  rw [← e1_dot (cross7 e1 y), dotProduct_comm]; exact cross7_dot_left e1 y

theorem met_aux {a b f n : ℝ} (h1 : a * b = 1) (h2 : f * f * n = 1) (p q s k l : ℝ) :
    b * f * (b * f) * (a * (a * s) - a * l * p - a * k * q + k * l * n) -
        b * f * (b * f) * (b * f * (b * f)) *
          (a * (a * p - k * n) * (a * (a * q - l * n))) =
      f * f * s - f * f * (f * f) * (p * q) := by
  have h3 : b * f * (b * f) * (a * (a * s) - a * l * p - a * k * q + k * l * n) =
      f * f * ((a * b) * (a * b) * s - a * b * (l * b) * p - a * b * (k * b) * q +
        k * b * (l * b) * n) := by ring
  have h4 : b * f * (b * f) * (b * f * (b * f)) * (a * (a * p - k * n) * (a * (a * q - l * n))) =
      f * f * (f * f) * ((a * b) * (a * b)) * ((a * b * p - k * b * n) *
        (a * b * q - l * b * n)) := by ring
  rw [h3, h4, h1]
  linear_combination (f * f * (l * b * p + k * b * q) - f * f * (k * b * (l * b)) * n) * h2

/-! ## The sphere -/

/-- The unit sphere of `ℝ⁷`. -/
def Sphere : Type := {x : V7 ℝ // x ⬝ᵥ x = 1}

instance : MulAction G2 Sphere where
  smul g x := ⟨G2.lin g x.1, (G2.dot_lin g _ _).trans x.2⟩
  one_smul x := Subtype.ext (by
    change G2.lin 1 x.1 = x.1
    rw [G2.lin_one]; rfl)
  mul_smul g h x := Subtype.ext (G2.lin_mul g h x.1)

theorem smul_val (g : G2) (x : Sphere) : (g • x).1 = G2.lin g x.1 := rfl

/-- The base point `e₁`. -/
def pt : Sphere := ⟨e1, by simp [e1]⟩

theorem exists_smul (x : Sphere) : ∃ g : G2, g • pt = x :=
  (G2.exists_lin_eq x.2).imp fun _ h => Subtype.ext h

theorem lin_dot_aff (g : G2) (u : E6) : G2.lin g (aff u) ⬝ᵥ G2.lin g (aff u) = aff u ⬝ᵥ aff u :=
  G2.dot_lin g _ _

end QOU.Eightfold.ButruilleNK.S6

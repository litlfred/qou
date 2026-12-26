import MathlibExt.DGBimodule.CompareCohomology
import MathlibExt.DGBimodule.Descend
import MathlibExt.DGBimodule.RigidSame

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The comparison map for the complex of maps into `F ⊗ F`

* `shJ`: the isomorphism between `M ⊗ M`, shifted by `-2`, and `M[-1] ⊗ M[-1]`.
* `exists_cmpMap`: the map from `homOuter P F` to the same complex at `t = 1`, for `P` and `F[-1]` at `t = 1`. It takes `ψ` to
  the class of `ψ ∘ η`, where `η` is a homotopy between left and right multiplication by `t` on `P`.
-/

set_option autoImplicit false

open TensorProduct DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

section Shift

variable {R L : Type u} {G : Type v} [CommRing R] [Ring L] [Algebra R L] [AddCommGroup G] [DecidableEq G]
  {𝓛 : G → Submodule R L} (M : Bi 𝓛)

/-- The map `x ⊗ y ↦ (-1)^p x ⊗ y`, for `x` of degree `p`, from `M ⊗ M` to `M[-1] ⊗ M[-1]`. -/
def shJ : TenX M M →ₗ[R] TenX (M.shift (-1)) (M.shift (-1)) := TensorProduct.map M.sgn LinearMap.id
/-- The inverse of `shJ`. -/
def shK : TenX (M.shift (-1)) (M.shift (-1)) →ₗ[R] TenX M M := TensorProduct.map M.sgn LinearMap.id

theorem shJ_tn (x y : M.X) : shJ M (tn x y) = tn (X := M.shift (-1)) (Y := M.shift (-1)) (M.sgn x) y := rfl
theorem shK_tn (x y : M.X) : shK M (tn (X := M.shift (-1)) (Y := M.shift (-1)) x y) = tn (M.sgn x) y := rfl

theorem shK_shJ (z : TenX M M) : shK M (shJ M z) = z :=
  LinearMap.congr_fun (ten_ext (f := shK M ∘ₗ shJ M) (g := LinearMap.id) fun x y => by
    rw [LinearMap.comp_apply, shJ_tn, shK_tn, M.sgn_sgn]; rfl) z
theorem shJ_shK (z : TenX (M.shift (-1)) (M.shift (-1))) : shJ M (shK M z) = z :=
  LinearMap.congr_fun (ten_ext (f := shJ M ∘ₗ shK M) (g := LinearMap.id) fun x y => by
    refine (congrArg (tn (X := M.shift (-1)) (Y := M.shift (-1)) · y) (M.sgn_sgn x))) z

theorem eps_neg_one : (eps (-1) : R) = -1 := eps_odd rfl

theorem shift_sgn (x : M.X) : (M.shift (-1)).sgn x = -M.sgn x :=
  LinearMap.congr_fun (hom_ext (M.shift (-1)).internal (f := (M.shift (-1)).sgn) (g := -M.sgn) fun i x hx => by
    refine ((M.shift (-1)).sgn_apply hx).trans ?_
    refine Eq.trans ?_ (congrArg Neg.neg (M.sgn_apply (i := (i.1 + -1, i.2)) hx)).symm
    change (eps i.1 : R) • x = -((eps (i.1 - 1) : R) • x)
    rw [eps_pred, neg_smul, neg_neg]) x

theorem shJ_d (z : TenX M M) : tenD (M.shift (-1)) (M.shift (-1)) (shJ M z) = shJ M (tenD M M z) :=
  LinearMap.congr_fun (ten_ext (f := tenD (M.shift (-1)) (M.shift (-1)) ∘ₗ shJ M) (g := shJ M ∘ₗ tenD M M) fun x y => by
    rw [LinearMap.comp_apply, LinearMap.comp_apply, shJ_tn, tenD_tn, tenD_tn, map_add, shJ_tn, shJ_tn, M.sgn_d, M.sgn_sgn,
      shift_sgn, M.sgn_sgn]
    change tn (X := M.shift (-1)) (Y := M.shift (-1)) ((eps (-1) : R) • M.d (M.sgn x)) y +
      tn (X := M.shift (-1)) (Y := M.shift (-1)) (-x) ((eps (-1) : R) • M.d y) = _
    rw [eps_neg_one, neg_one_smul, neg_one_smul]
    exact congrArg₂ (· + ·) rfl ((TensorProduct.neg_tmul _ _).trans ((congrArg Neg.neg (TensorProduct.tmul_neg _ _)).trans (neg_neg _)))) z

theorem shK_d (z : TenX (M.shift (-1)) (M.shift (-1))) : tenD M M (shK M z) = shK M (tenD (M.shift (-1)) (M.shift (-1)) z) := by
  rw [← shK_shJ M (tenD M M (shK M z)), ← shJ_d, shJ_shK]

theorem shJ_left (hL : IsInternal 𝓛) (a : L) (z : TenX M M) : shJ M (a • z) = a • shJ M z :=
  LinearMap.congr_fun (ten_ext (f := shJ M ∘ₗ Algebra.lsmul R R (TenX M M) a)
    (g := Algebra.lsmul R R (TenX (M.shift (-1)) (M.shift (-1))) a ∘ₗ shJ M) fun x y =>
      congrArg (tn (X := M.shift (-1)) (Y := M.shift (-1)) · y) (M.sgn_left hL a x)) z
theorem shJ_right (a : Lᵐᵒᵖ) (z : TenX M M) : shJ M (a • z) = a • shJ M z :=
  LinearMap.congr_fun (ten_ext (f := shJ M ∘ₗ Algebra.lsmul R R (TenX M M) a)
    (g := Algebra.lsmul R R (TenX (M.shift (-1)) (M.shift (-1))) a ∘ₗ shJ M) fun _ _ => rfl) z
theorem shK_left (hL : IsInternal 𝓛) (a : L) (z : TenX (M.shift (-1)) (M.shift (-1))) : shK M (a • z) = a • shK M z := by
  rw [← shK_shJ M (a • shK M z), shJ_left M hL, shJ_shK]
theorem shK_right (a : Lᵐᵒᵖ) (z : TenX (M.shift (-1)) (M.shift (-1))) : shK M (a • z) = a • shK M z := by
  rw [← shK_shJ M (a • shK M z), shJ_right, shJ_shK]

theorem shJ_mem {p : ℤ} {g : G} {z : TenX M M} (hz : z ∈ tenGr M M (p, g)) :
    shJ M z ∈ tenGr (M.shift (-1)) (M.shift (-1)) (p + 2, g) :=
  tenGr_induction (f := shJ M) (fun i j hij x hx y hy => by
    refine tn_mem (X := M.shift (-1)) (Y := M.shift (-1)) (k := (p + 2, g)) (i := (i.1 + 1, i.2)) (j := (j.1 + 1, j.2))
      (Prod.ext (show i.1 + 1 + (j.1 + 1) = p + 2 by have : i.1 + j.1 = p := (Prod.ext_iff.1 hij).1; omega)
        (Prod.ext_iff.1 hij).2) ?_ ?_
    · change M.sgn x ∈ M.gr (i.1 + 1 + -1, i.2)
      rw [show i.1 + 1 + -1 = i.1 by ring]; exact M.sgn_mem hx
    · change y ∈ M.gr (j.1 + 1 + -1, j.2)
      rw [show j.1 + 1 + -1 = j.1 by ring]; exact hy) hz
theorem shK_mem {p : ℤ} {g : G} {z : TenX (M.shift (-1)) (M.shift (-1))}
    (hz : z ∈ tenGr (M.shift (-1)) (M.shift (-1)) (p, g)) : shK M z ∈ tenGr M M (p - 2, g) :=
  tenGr_induction (k := (p, g)) (f := shK M) (fun i j hij x hx y hy =>
    tn_mem (X := M) (Y := M) (k := (p - 2, g)) (i := (i.1 + -1, i.2)) (j := (j.1 + -1, j.2))
      (Prod.ext (show i.1 + -1 + (j.1 + -1) = p - 2 by have : i.1 + j.1 = p := (Prod.ext_iff.1 hij).1; omega)
        (Prod.ext_iff.1 hij).2) (M.sgn_mem hx) hy) hz

/-- The inner action, on both sides at once. -/
theorem shJ_inner (hL' : IsInternal (opGr 𝓛)) (a : L) (b : Lᵐᵒᵖ) (z : TenX M M) :
    shJ M (tmap (X' := M) (Y' := M) (Algebra.lsmul R R M.X b) (Algebra.lsmul R R M.X a) z) =
      tmap (X' := M.shift (-1)) (Y' := M.shift (-1)) (Algebra.lsmul R R M.X b) (Algebra.lsmul R R M.X a) (shJ M z) :=
  LinearMap.congr_fun (ten_ext (f := shJ M ∘ₗ tmap (X' := M) (Y' := M) (Algebra.lsmul R R M.X b) (Algebra.lsmul R R M.X a))
    (g := tmap (X' := M.shift (-1)) (Y' := M.shift (-1)) (Algebra.lsmul R R M.X b) (Algebra.lsmul R R M.X a) ∘ₗ shJ M)
      fun x y => congrArg (tn (X := M.shift (-1)) (Y := M.shift (-1)) · (a • y)) (M.sgn_right hL' b x)) z

end Shift

section Norm

variable {R S T A B S' T' A' B' : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [Ring A] [Algebra R A]
  [Ring B] [Algebra R B] [Ring S'] [Algebra R S'] [Ring T'] [Algebra R T'] [Ring A'] [Algebra R A'] [Ring B'] [Algebra R B']
  {𝒮 : ℤ → Submodule R S} {𝒯 : ℤ → Submodule R T} {𝒜 : Unit → Submodule R A} {ℬ : Unit → Submodule R B}
  {𝒮' : ℤ → Submodule R S'} {𝒯' : ℤ → Submodule R T'} {𝒜' : Unit → Submodule R A'} {ℬ' : Unit → Submodule R B'}
  {s : S} {t : T} {πS : S →ₐ[R] A} {πT : T →ₐ[R] B} {s' : S'} {t' : T'} {πS' : S' →ₐ[R] A'} {πT' : T' →ₐ[R] B'}
  {X : BiCpx 𝒮 𝒯'} {Y : BiCpx 𝒮' 𝒯} {X₁ : BiCpx 𝒜 ℬ'} {Y₁ : BiCpx 𝒜' ℬ} {κ : ℤ → X.X →ₗ[R] X₁.X} {κ' : ℤ → Y.X →ₗ[R] Y₁.X}

theorem normT_one (n g g' : ℤ) (z : TenX X Y) :
    normT (X₁ := X₁) (Y₁ := Y₁) κ κ' (fun _ => 1) n g z = normT κ κ' (fun _ => 1) n g' z := by
  rw [normT, normT, wt_one, wt_one]

theorem normT_inner (hκ : IsNormal s t' πS πT' X X₁ κ) (hκ' : IsNormal t s' πT πS' Y.swap Y₁.swap κ') (j g : ℤ) (n : ℕ)
    {v : T'} (hv : v ∈ 𝒯' n) {w : S'} (hw : w ∈ 𝒮' n) (z : TenX X Y) :
    normT κ κ' (fun _ => 1) (j + n) g (tmap (X' := X) (Y' := Y) (Algebra.lsmul R R X.X v) (Algebra.lsmul R R Y.X w) z) =
      tmap (X' := X₁) (Y' := Y₁) (Algebra.lsmul R R X₁.X (πT' v)) (Algebra.lsmul R R Y₁.X (πS' w))
        (normT κ κ' (fun _ => 1) j g z) :=
  LinearMap.congr_fun (ten_ext (f := normT κ κ' (fun _ => 1) (j + n) g ∘ₗ
      tmap (X' := X) (Y' := Y) (Algebra.lsmul R R X.X v) (Algebra.lsmul R R Y.X w))
    (g := tmap (X' := X₁) (Y' := Y₁) (Algebra.lsmul R R X₁.X (πT' v)) (Algebra.lsmul R R Y₁.X (πS' w)) ∘ₗ
      normT κ κ' (fun _ => 1) j g) fun x y => by
      rw [LinearMap.comp_apply, LinearMap.comp_apply, tmap_tn, normT_tn, normT_tn, tmap_tn, wt_one]
      have a := hκ.right (j + n) n v hv x
      have b := hκ'.right (j + n) n w hw y
      rw [add_sub_cancel_right] at a b
      exact congrArg₂ tn a b) z

end Norm

end MathlibExt.DGBimodule

import BraidKnotOctonion.QuantumSl2FiniteDimBraiding
import BraidKnotOctonion.QuantumSl2PBW

/-!
# `U_q(sl₂)` and its tensor powers lie in the completions of the universal R-matrix

`universalR` (`QuantumSl2UniversalR`) is an element of `Hat2`, the algebra of compatible families
indexed by pairs of weight algebras. Here `s` is a unit of a commutative ring `R`, `q = s²`,
`c (q − q⁻¹) = 1`, and `U = Uq q c` is `U_q(sl₂)`.

* `toHat1 : U → Hat1`, `toHat2 : U ⊗ U → Hat2`, `toHat3 : (U ⊗ U) ⊗ U → Hat3` are algebra maps;
* `comulHat_toHat1`, `comulLeft_toHat2`, `comulRight_toHat2`: they carry the coproduct of `U` to
  that of the completion;
* `toHat1_injective`, `toHat2_injective`, `toHat3_injective`: they are injective when no `q^k − 1`,
  `k ≥ 1`, is a zero divisor in `R`. The modules `V_{m+1}` already separate the elements
  (`separates_one`, `separates_two`, `separates_three`).

So `Hat2` is a completion of `U ⊗ U` that contains the universal R-matrix, and
`universalR_comul_toHat1` is the first axiom `R Δ(x) = Δ^op(x) R` for `x ∈ U`.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Def. VIII.2.2, Ch. XVII
-/

universe u

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2 QOU.UqSl2
open scoped TensorProduct

noncomputable section

section Embedding

variable {R : Type u} [CommRing R] {s si : R}

/-- `q = s²` as a unit of a commutative ring. -/
def sqUnit (hsi : s * si = 1) : Rˣ :=
  ⟨s ^ 2, si ^ 2, sq_mul_sq hsi, by rw [mul_comm]; exact sq_mul_sq hsi⟩

/-- Associativity of the tensor product is natural in algebra maps. -/
lemma asc_symm_map {A B C A' B' C' : Type*} [Ring A] [Ring B] [Ring C] [Ring A'] [Ring B']
    [Ring C'] [Algebra R A] [Algebra R B] [Algebra R C] [Algebra R A'] [Algebra R B']
    [Algebra R C'] (f : A →ₐ[R] A') (g : B →ₐ[R] B') (h : C →ₐ[R] C')
    (t : A ⊗[R] (B ⊗[R] C)) :
    (asc R A' B' C').symm (Algebra.TensorProduct.map f (Algebra.TensorProduct.map g h) t) =
      Algebra.TensorProduct.map (Algebra.TensorProduct.map f g) h ((asc R A B C).symm t) := by
  have e : (asc R A' B' C').symm.toLinearMap ∘ₗ
      TensorProduct.map f.toLinearMap (TensorProduct.map g.toLinearMap h.toLinearMap) =
      TensorProduct.map (TensorProduct.map f.toLinearMap g.toLinearMap) h.toLinearMap ∘ₗ
        (asc R A B C).symm.toLinearMap :=
    TensorProduct.ext (LinearMap.ext fun _ => TensorProduct.ext' fun _ _ => rfl)
  exact LinearMap.congr_fun e t

variable (hsi : s * si = 1) {c : R} (hc : c * (s ^ 2 - si ^ 2) = 1)

local notation "U" => Uq (sqUnit hsi) c

/-- The action of `U` in a weight algebra. -/
def toWt (X : WtAlg hsi) : U →ₐ[R] X.A := ofRepIn rfl rfl hc X.rep.toRepIn

@[simp] lemma toWt_E (X : WtAlg hsi) : toWt hsi hc X (E _ c) = X.rep.E := ofRepIn_E rfl rfl hc _
@[simp] lemma toWt_F (X : WtAlg hsi) : toWt hsi hc X (F _ c) = X.rep.F := ofRepIn_F rfl rfl hc _
@[simp] lemma toWt_K (X : WtAlg hsi) : toWt hsi hc X (K _ c) = X.rep.Kp := ofRepIn_K rfl rfl hc _
@[simp] lemma toWt_Kinv (X : WtAlg hsi) : toWt hsi hc X (Kinv _ c) = X.rep.Km :=
  ofRepIn_Kinv rfl rfl hc _

lemma toWt_hom {X Y : WtAlg hsi} (φ : WtAlg.Hom X Y) :
    φ.f.comp (toWt hsi hc X) = toWt hsi hc Y := by
  apply hom_ext <;> simp [φ.E, φ.F, φ.Kp, φ.Km]

/-- The action in a tensor product is the coproduct followed by the two actions. -/
lemma toWt_tensor (X Y : WtAlg hsi) : toWt hsi hc (X.tensor Y) =
    (Algebra.TensorProduct.map (toWt hsi hc X) (toWt hsi hc Y)).comp (comul (sqUnit hsi) c) := by
  apply hom_ext
  · refine (toWt_E hsi hc _).trans (Eq.trans ?_ (congrArg (Algebra.TensorProduct.map
      (toWt hsi hc X) (toWt hsi hc Y)) (comul_E (sqUnit hsi) c)).symm)
    simp; rfl
  · refine (toWt_F hsi hc _).trans (Eq.trans ?_ (congrArg (Algebra.TensorProduct.map
      (toWt hsi hc X) (toWt hsi hc Y)) (comul_F (sqUnit hsi) c)).symm)
    simp; rfl
  · refine (toWt_K hsi hc _).trans (Eq.trans ?_ (congrArg (Algebra.TensorProduct.map
      (toWt hsi hc X) (toWt hsi hc Y)) (comul_K (sqUnit hsi) c)).symm)
    simp; rfl
  · refine (toWt_Kinv hsi hc _).trans (Eq.trans ?_ (congrArg (Algebra.TensorProduct.map
      (toWt hsi hc X) (toWt hsi hc Y)) (comul_Kinv (sqUnit hsi) c)).symm)
    simp; rfl

/-- The action of `U ⊗ U` on a pair of weight algebras. -/
def toWt2 (X Y : WtAlg hsi) : U ⊗[R] U →ₐ[R] X.A ⊗[R] Y.A :=
  Algebra.TensorProduct.map (toWt hsi hc X) (toWt hsi hc Y)

/-- The action of `(U ⊗ U) ⊗ U` on three weight algebras. -/
def toWt3 (X Y Z : WtAlg hsi) : (U ⊗[R] U) ⊗[R] U →ₐ[R] (X.A ⊗[R] Y.A) ⊗[R] Z.A :=
  Algebra.TensorProduct.map (toWt2 hsi hc X Y) (toWt hsi hc Z)

lemma toWt2_hom {X X' Y Y' : WtAlg hsi} (φ : WtAlg.Hom X X') (ψ : WtAlg.Hom Y Y') :
    (Algebra.TensorProduct.map φ.f ψ.f).comp (toWt2 hsi hc X Y) = toWt2 hsi hc X' Y' := by
  rw [toWt2, ← Algebra.TensorProduct.map_comp, toWt_hom, toWt_hom]; rfl

lemma toWt3_hom {X X' Y Y' Z Z' : WtAlg hsi} (φ : WtAlg.Hom X X') (ψ : WtAlg.Hom Y Y')
    (χ : WtAlg.Hom Z Z') :
    (Algebra.TensorProduct.map (Algebra.TensorProduct.map φ.f ψ.f) χ.f).comp
      (toWt3 hsi hc X Y Z) = toWt3 hsi hc X' Y' Z' := by
  rw [toWt3, ← Algebra.TensorProduct.map_comp, toWt2_hom, toWt_hom]; rfl

/-- `U → Hat1`. -/
def toHat1 : U →ₐ[R] Hat1 hsi :=
  famHom (Hat1 hsi) (toWt hsi hc) fun x _ _ φ => AlgHom.congr_fun (toWt_hom hsi hc φ) x

/-- `U ⊗ U → Hat2`. -/
def toHat2 : U ⊗[R] U →ₐ[R] Hat2 hsi :=
  famHom (Hat2 hsi) (fun X => toWt2 hsi hc X.1 X.2)
    fun x _ _ _ _ φ ψ => AlgHom.congr_fun (toWt2_hom hsi hc φ ψ) x

/-- `(U ⊗ U) ⊗ U → Hat3`. -/
def toHat3 : (U ⊗[R] U) ⊗[R] U →ₐ[R] Hat3 hsi :=
  famHom (Hat3 hsi) (fun X => toWt3 hsi hc X.1 X.2.1 X.2.2)
    fun x _ _ _ _ _ _ φ ψ χ => AlgHom.congr_fun (toWt3_hom hsi hc φ ψ χ) x

/-! ### The coproduct -/

/-- **The coproduct of the completion extends that of `U`.** -/
theorem comulHat_toHat1 (x : U) :
    comulHat (toHat1 hsi hc x) = toHat2 hsi hc (comul (sqUnit hsi) c x) :=
  Subtype.ext (funext fun X => AlgHom.congr_fun (toWt_tensor hsi hc X.1 X.2) x)

/-- `Δ ⊗ id` of the completion extends that of `U ⊗ U`. -/
theorem comulLeft_toHat2 (x : U ⊗[R] U) : comulLeft (toHat2 hsi hc x) =
    toHat3 hsi hc (Algebra.TensorProduct.map (comul (sqUnit hsi) c) (.id R U) x) := by
  have key : ∀ X Y Z : WtAlg hsi, toWt2 hsi hc (X.tensor Y) Z =
      (toWt3 hsi hc X Y Z).comp (Algebra.TensorProduct.map (comul (sqUnit hsi) c) (.id R U)) :=
    fun X Y Z => by
      rw [toWt3, ← Algebra.TensorProduct.map_comp, AlgHom.comp_id, toWt2, toWt_tensor]; rfl
  exact Subtype.ext (funext fun ⟨X, Y, Z⟩ => AlgHom.congr_fun (key X Y Z) x)

/-- `id ⊗ Δ` of the completion extends that of `U ⊗ U`. -/
theorem comulRight_toHat2 (x : U ⊗[R] U) : comulRight (toHat2 hsi hc x) =
    toHat3 hsi hc ((asc R U U U).symm
      (Algebra.TensorProduct.map (.id R U) (comul (sqUnit hsi) c) x)) := by
  have h2 : ∀ X Y Z : WtAlg hsi, toWt2 hsi hc X (Y.tensor Z) =
      (Algebra.TensorProduct.map (toWt hsi hc X) (toWt2 hsi hc Y Z)).comp
        (Algebra.TensorProduct.map (.id R U) (comul (sqUnit hsi) c)) := fun X Y Z => by
    rw [← Algebra.TensorProduct.map_comp, AlgHom.comp_id, toWt2, toWt_tensor]; rfl
  exact Subtype.ext (funext fun ⟨X, Y, Z⟩ => (congrArg (asc R X.A Y.A Z.A).symm
    (AlgHom.congr_fun (h2 X Y Z) x)).trans (asc_symm_map _ _ _ _))

/-! ### Injectivity -/

variable (hq : GenericOn (sqUnit hsi) R)
include hq

/-- **`U_q(sl₂)` embeds in its completion** when no `q^k − 1`, `k ≥ 1`, is a zero divisor. -/
theorem toHat1_injective : Function.Injective (toHat1 hsi hc) :=
  (injective_iff_map_eq_zero _).mpr fun x hx => separates_one hc hq x fun m =>
    congrFun (congrArg Subtype.val hx) ⟨Module.End R (V R m), irrepWt hsi m⟩

/-- **`U ⊗ U` embeds in the completed tensor square.** -/
theorem toHat2_injective : Function.Injective (toHat2 hsi hc) :=
  (injective_iff_map_eq_zero _).mpr fun x hx => separates_two hc hq x fun m m' =>
    congrFun (congrArg Subtype.val hx)
      (⟨Module.End R (V R m), irrepWt hsi m⟩, ⟨Module.End R (V R m'), irrepWt hsi m'⟩)

/-- **`(U ⊗ U) ⊗ U` embeds in the completed tensor cube.** -/
theorem toHat3_injective : Function.Injective (toHat3 hsi hc) :=
  injective_of_ker (toHat3 hsi hc).toLinearMap fun x hx =>
    separates_three hc hq x fun m m' m'' =>
      congrFun (congrArg Subtype.val hx) (⟨Module.End R (V R m), irrepWt hsi m⟩,
        ⟨Module.End R (V R m'), irrepWt hsi m'⟩, ⟨Module.End R (V R m''), irrepWt hsi m''⟩)

end Embedding

/-! ### The two channels on the fundamental module -/

section Fundamental

variable {R : Type*} [CommRing R] {s si : R} (hsi : s * si = 1)

open Quasitriangular

local notation "v0" => vb (R := R) 1 0
local notation "v1" => vb (R := R) 1 1

/-- `s Ř` on `V_2 ⊗ V_2`, where `V_2` is the fundamental module: the normalised braiding. -/
def heckeR : V R 1 ⊗[R] V R 1 →ₗ[R] V R 1 ⊗[R] V R 1 :=
  s • rCheckWt (irrepWt hsi 1) (irrepWt hsi 1) 1

lemma theta_vb (i j : Fin 2) :
    endTensor (V R 1) (V R 1) (theta (irrepWt hsi 1) (irrepWt hsi 1)) (vb 1 i ⊗ₜ[R] vb 1 j) =
      zpowOf s si hsi (wt 1 i * wt 1 j) • (vb 1 i ⊗ₜ[R] vb 1 j) := by
  have hP : endTensor (V R 1) (V R 1)
      ((irrepWt hsi 1).P (wt 1 i) ⊗ₜ[R] (irrepWt hsi 1).P (wt 1 j)) (vb 1 i ⊗ₜ[R] vb 1 j) =
      vb 1 i ⊗ₜ[R] vb 1 j :=
    congrArg₂ (· ⊗ₜ[R] ·) ((opOn_vb 1 _ i).trans (if_pos rfl)) ((opOn_vb 1 _ j).trans (if_pos rfl))
  have h := congrArg (fun X => endTensor (V R 1) (V R 1) X (vb 1 i ⊗ₜ[R] vb 1 j))
    (theta_P (irrepWt (R := R) hsi 1) (irrepWt hsi 1) (wt 1 i) (wt 1 j))
  simp only [map_mul, map_smul, Module.End.mul_apply, LinearMap.smul_apply] at h
  rwa [hP] at h

lemma rSum_apply (x y : V R 1) :
    endTensor (V R 1) (V R 1)
        (rSum s si (irrepWt (R := R) hsi 1).E (irrepWt (R := R) hsi 1).F 1) (x ⊗ₜ[R] y) =
      x ⊗ₜ[R] y + (s ^ 2 - si ^ 2) •
        (irrepE (s ^ 2) (si ^ 2) 1 x ⊗ₜ[R] irrepF (s ^ 2) (si ^ 2) 1 y) := by
  have h1 : rcoefOf s si 1 = s ^ 2 - si ^ 2 := by simp [rcoefOf, qfactOf]
  rw [rSum, Finset.sum_range_succ, Finset.sum_range_one, rcoefOf_zero, h1, one_smul, pow_zero,
    pow_zero, pow_one, pow_one, map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply]
  rfl

lemma heckeR_apply (x y : V R 1) : heckeR hsi (x ⊗ₜ[R] y) =
    s • TensorProduct.comm R _ _ (endTensor (V R 1) (V R 1)
      (theta (irrepWt hsi 1) (irrepWt hsi 1)) (x ⊗ₜ[R] y + (s ^ 2 - si ^ 2) •
        (irrepE (s ^ 2) (si ^ 2) 1 x ⊗ₜ[R] irrepF (s ^ 2) (si ^ 2) 1 y))) := by
  rw [← rSum_apply]
  change s • TensorProduct.comm R _ _ (endTensor (V R 1) (V R 1) (rmat _ _ 1) _) = _
  rw [rmat, map_mul, Module.End.mul_apply]

/-- `s Ř` on the four basis vectors. -/
lemma heckeR_basis :
    heckeR hsi (v0 ⊗ₜ v0) = s ^ 2 • (v0 ⊗ₜ[R] v0) ∧ heckeR hsi (v1 ⊗ₜ v1) = s ^ 2 • (v1 ⊗ₜ[R] v1) ∧
    heckeR hsi (v0 ⊗ₜ v1) = v1 ⊗ₜ[R] v0 ∧
    heckeR hsi (v1 ⊗ₜ v0) = v0 ⊗ₜ[R] v1 + (s ^ 2 - si ^ 2) • (v1 ⊗ₜ[R] v0) := by
  have hE0 : irrepE (s ^ 2) (si ^ 2) 1 v0 = 0 := irrepE_vb_zero 1 0 rfl
  have hE1 : irrepE (s ^ 2) (si ^ 2) 1 v1 = v0 := by
    have := irrepE_vb_succ (q := s ^ 2) (qi := si ^ 2) 1 0 (by omega)
    simpa using this
  have hF0 : irrepF (s ^ 2) (si ^ 2) 1 v0 = v1 := by
    have := irrepF_vb (q := s ^ 2) (qi := si ^ 2) 1 0
    simpa using this
  have hF1 : irrepF (s ^ 2) (si ^ 2) 1 v1 = 0 := by
    have := irrepF_vb (q := s ^ 2) (qi := si ^ 2) 1 1
    simpa using this
  have z1 : zpowOf s si hsi 1 = s := by simpa using zpowOf_natCast s si hsi 1
  have zm : zpowOf s si hsi (-1) = si := by simpa using zpowOf_neg_natCast s si hsi 1
  have t00 := theta_vb hsi 0 0
  have t11 := theta_vb hsi 1 1
  have t01 := theta_vb hsi 0 1
  have t10 := theta_vb hsi 1 0
  rw [show wt 1 ((0 : Fin 2) : ℕ) * wt 1 ((0 : Fin 2) : ℕ) = 1 by simp [wt], z1] at t00
  rw [show wt 1 ((1 : Fin 2) : ℕ) * wt 1 ((1 : Fin 2) : ℕ) = 1 by simp [wt], z1] at t11
  rw [show wt 1 ((0 : Fin 2) : ℕ) * wt 1 ((1 : Fin 2) : ℕ) = -1 by simp [wt], zm] at t01
  rw [show wt 1 ((1 : Fin 2) : ℕ) * wt 1 ((0 : Fin 2) : ℕ) = -1 by simp [wt], zm] at t10
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [heckeR_apply, hE0, TensorProduct.zero_tmul, smul_zero, add_zero, t00, map_smul,
      TensorProduct.comm_tmul, smul_smul, pow_two]
  · rw [heckeR_apply, hF1, TensorProduct.tmul_zero, smul_zero, add_zero, t11, map_smul,
      TensorProduct.comm_tmul, smul_smul, pow_two]
  · rw [heckeR_apply, hE0, TensorProduct.zero_tmul, smul_zero, add_zero, t01, map_smul,
      TensorProduct.comm_tmul, smul_smul, hsi, one_smul]
  · rw [heckeR_apply, hE1, hF0, map_add, map_smul, t10, t01, map_add, map_smul, map_smul, map_smul,
      TensorProduct.comm_tmul, TensorProduct.comm_tmul, smul_add, smul_comm s (s ^ 2 - si ^ 2),
      smul_smul s si, smul_smul s si, hsi, one_smul, one_smul]

/-- **The two channels.** On `V_2 ⊗ V_2` the normalised braiding `T = s Ř` satisfies
`T² = (q − q⁻¹) T + 1`, `q = s²`; it has the eigenvector `v₀ ⊗ v₀` with eigenvalue `q` and the
eigenvector `v₀ ⊗ v₁ − q⁻¹ v₁ ⊗ v₀` with eigenvalue `−q⁻¹` [jimbo1986]. -/
theorem heckeR_channels :
    heckeR hsi ∘ₗ heckeR hsi = (s ^ 2 - si ^ 2) • heckeR hsi + LinearMap.id ∧
    heckeR hsi (v0 ⊗ₜ v0) = s ^ 2 • (v0 ⊗ₜ[R] v0) ∧
    heckeR hsi (v0 ⊗ₜ v1 - si ^ 2 • (v1 ⊗ₜ v0)) =
      (-si ^ 2) • (v0 ⊗ₜ[R] v1 - si ^ 2 • (v1 ⊗ₜ v0)) := by
  obtain ⟨h00, h11, h01, h10⟩ := heckeR_basis hsi
  have hq : s ^ 2 * si ^ 2 = 1 := sq_mul_sq hsi
  refine ⟨?_, h00, ?_⟩
  · refine TensorProduct.ext ((Pi.basisFun R (Fin 2)).ext fun i =>
      (Pi.basisFun R (Fin 2)).ext fun j => ?_)
    rw [Pi.basisFun_apply, Pi.basisFun_apply]
    change heckeR hsi (heckeR hsi (vb 1 i ⊗ₜ vb 1 j)) =
      (s ^ 2 - si ^ 2) • heckeR hsi (vb 1 i ⊗ₜ vb 1 j) + vb 1 i ⊗ₜ vb 1 j
    fin_cases i <;> fin_cases j
    · change heckeR hsi (heckeR hsi (v0 ⊗ₜ v0)) = _ • heckeR hsi (v0 ⊗ₜ v0) + v0 ⊗ₜ v0
      rw [h00, map_smul, h00]
      linear_combination (norm := module) (hq) • (v0 ⊗ₜ[R] v0)
    · change heckeR hsi (heckeR hsi (v0 ⊗ₜ v1)) = _ • heckeR hsi (v0 ⊗ₜ v1) + v0 ⊗ₜ v1
      rw [h01, h10]; exact add_comm _ _
    · change heckeR hsi (heckeR hsi (v1 ⊗ₜ v0)) = _ • heckeR hsi (v1 ⊗ₜ v0) + v1 ⊗ₜ v0
      rw [h10, map_add, map_smul, h01, h10]; exact add_comm _ _
    · change heckeR hsi (heckeR hsi (v1 ⊗ₜ v1)) = _ • heckeR hsi (v1 ⊗ₜ v1) + v1 ⊗ₜ v1
      rw [h11, map_smul, h11]
      linear_combination (norm := module) (hq) • (v1 ⊗ₜ[R] v1)
  · rw [map_sub, map_smul, h01, h10]
    linear_combination (norm := module) (-hq) • (v1 ⊗ₜ[R] v0)

end Fundamental

/-! ### The block theorem -/

section Block

universe w

variable {𝕜 : Type w} [Field 𝕜] {s si : 𝕜}

/-- Over a field, `s` not a root of unity gives the hypothesis of the embedding theorems. -/
lemma Generic.genericOn (hs : Generic s) (hsi : s * si = 1) : GenericOn (sqUnit hsi) 𝕜 :=
  fun k hk => smul_right_injective 𝕜 (sub_ne_zero.mpr (by
    change (s ^ 2) ^ k ≠ 1
    rw [← pow_mul]; exact hs _ (by omega)))

/-- **The first axiom on `U_q(sl₂)`**: `R Δ(x) = Δ^op(x) R` in the completed tensor square. -/
theorem universalR_comul_toHat1 {R : Type u} [CommRing R] {s si : R} (hsi : s * si = 1) {c : R}
    (hc : c * (s ^ 2 - si ^ 2) = 1) (hfact : ∀ n, IsUnit (qfactOf (s ^ 2) (si ^ 2) n))
    (x : Uq (sqUnit hsi) c) :
    universalR hsi * toHat2 hsi hc (comul (sqUnit hsi) c x) =
      flipHat (toHat2 hsi hc (comul (sqUnit hsi) c x)) * universalR hsi := by
  rw [← comulHat_toHat1]
  exact universalR_comul (isUnit_iff_exists_inv'.mpr ⟨c, hc⟩) hfact _

/-- **The R-matrix braiding of `U_q(sl₂)`.** Let `q = s²` in a field of characteristic other than
`2`, `s` not a root of unity, `U = U_q(sl₂)`.
1. `U`, `U ⊗ U` and `(U ⊗ U) ⊗ U` embed in `Hat1`, `Hat2` and `Hat3`, and the embeddings carry `Δ`
   to `Δ`: `Hat2` is a completion of `U ⊗ U`.
2. The universal R-matrix `R ∈ Hat2` is invertible, satisfies the three quasitriangularity axioms
   and `R₁₂ R₁₃ R₂₃ = R₂₃ R₁₃ R₁₂`.
3. On every finite-dimensional type-1 module `M`, `σ_i ↦ Ř = P R` represents the braid group on
   `n + 2` strands on `M^{⊗(n+2)}`.
4. On `V_2 ⊗ V_2` the normalised braiding `T = s Ř` satisfies `T² = (q − q⁻¹) T + 1`, with
   eigenvalues `q` and `−q⁻¹`. -/
theorem uq_rMatrix_braiding_structure (h2 : (2 : 𝕜) ≠ 0) (hs : Generic s) (hsi : s * si = 1)
    {c : 𝕜} (hc : c * (s ^ 2 - si ^ 2) = 1) :
    (Function.Injective (toHat1 hsi hc) ∧ Function.Injective (toHat2 hsi hc) ∧
      Function.Injective (toHat3 hsi hc) ∧
      ∀ x, comulHat (toHat1 hsi hc x) = toHat2 hsi hc (comul (sqUnit hsi) c x)) ∧
    (IsUnit (universalR hsi) ∧
      (∀ x, universalR hsi * comulHat x = flipHat (comulHat x) * universalR hsi) ∧
      comulLeft (universalR hsi) = leg13 (universalR hsi) * leg23 (universalR hsi) ∧
      comulRight (universalR hsi) = leg13 (universalR hsi) * leg12 (universalR hsi) ∧
      leg12 (universalR hsi) * leg13 (universalR hsi) * leg23 (universalR hsi) =
        leg23 (universalR hsi) * leg13 (universalR hsi) * leg12 (universalR hsi)) ∧
    (∀ (M : Type w) [AddCommGroup M] [Module 𝕜 M] [FiniteDimensional 𝕜 M]
      (ρ : RepIn (s ^ 2) (si ^ 2) (Module.End 𝕜 M)), IsTypeOne ρ →
      ∃ (ρ' : WtRep hsi (Module.End 𝕜 M)) (k : ℕ), ρ'.toRepIn = ρ ∧
        rmat ρ' ρ' k = (universalR hsi).1 (⟨Module.End 𝕜 M, ρ'⟩, ⟨Module.End 𝕜 M, ρ'⟩) ∧
        ∀ n, ∃ β : QOU.MathlibExt.Braid.BraidGroup (n + 1) →*
            (Module.End 𝕜 (HeckeTemperleyLieb.YangBaxterBraidAction.TPow 𝕜 M (n + 2)))ˣ,
          ∀ i : Fin (n + 1), ((β (QOU.MathlibExt.Braid.σ i) : (Module.End 𝕜 _)ˣ) : Module.End 𝕜 _) =
            HeckeTemperleyLieb.YangBaxterBraidAction.strand (rCheckWt ρ' ρ' k) n i) ∧
    (heckeR hsi ∘ₗ heckeR hsi = (s ^ 2 - si ^ 2) • heckeR hsi + LinearMap.id ∧
      heckeR hsi (vb 1 0 ⊗ₜ vb 1 0) = s ^ 2 • (vb 1 0 ⊗ₜ[𝕜] vb 1 0) ∧
      heckeR hsi (vb 1 0 ⊗ₜ vb 1 1 - si ^ 2 • (vb 1 1 ⊗ₜ vb 1 0)) =
        (-si ^ 2) • (vb 1 0 ⊗ₜ[𝕜] vb 1 1 - si ^ 2 • (vb 1 1 ⊗ₜ vb 1 0))) :=
  have hq := hs.genericOn hsi
  have h := rMatrix_braiding_structure h2 hs hsi
  ⟨⟨toHat1_injective hsi hc hq, toHat2_injective hsi hc hq, toHat3_injective hsi hc hq,
    comulHat_toHat1 hsi hc⟩, h.1, h.2, heckeR_channels hsi⟩

end Block

end

end QOU.Mass.QuantumSl2.Alg

import BraidKnotOctonion.QuantumSl2WeightRMatrix
import BraidKnotOctonion.QuantumSl2IrrepEnd
import HeckeTemperleyLieb.YangBaxterBraidAction

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Hexagons, and the braid group action on tensor powers of any weight module of `U_q(sl₂)`

`QuantumSl2WeightRMatrix` builds the R-matrix `R_{ρσ}` of a pair of weight representations and
proves `R Δ(x) = Δ^op(x) R` and Yang–Baxter. This file adds, over any commutative ring:

* `WtRep.tensor`: the tensor product of weight representations, weights adding;
* `hexagon_left`, `hexagon_right`: `R_{ρ⊗σ,τ} = R₁₃ R₂₃`, `R_{ρ,σ⊗τ} = R₁₃ R₁₂`, the other two
  quasitriangularity axioms on modules [kassel1995, Def. VIII.2.2];
* `WtRep.map`, `rmat_map`, `WtRep.dsum`: change of algebra, and direct sums of modules;
* `rmat_natural`: `R` commutes with maps of weight modules, so on `(M ⊕ N) ⊗ (M ⊕ N)` it restricts
  to `R_{MN}` on `M ⊗ N`: tensor products of different modules are covered;
* `rCheck_intertwines`: `Ř = P R` is a module map;
* `weightBraidAction`: for a weight module `M`, `σ_i ↦ Ř` on the factors `i, i+1` is a homomorphism
  from the braid group on `n + 2` strands to `GL(M^{⊗(n+2)})`;
* `irrepWt`: the irreducible `V_{m+1}` is a weight module, so the hypotheses are not vacuous.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VII–VIII, X.6
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2
open scoped TensorProduct
open Algebra.TensorProduct (tmul_mul_tmul tmul_pow)

variable {R : Type*} [CommRing R] {s si : R} {hsi : s * si = 1}

local notation "z" => zpowOf s si hsi

/-! ### The tensor product of weight representations -/

section Tensor

variable {A B : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B]
  (ρ : WtRep hsi A) (σ : WtRep hsi B)

/-- The projection of `ρ ⊗ σ` to weight `d`: `Σ_a P_a ⊗ Q_{d−a}`. -/
noncomputable def tensorP (d : ℤ) : A ⊗[R] B := ∑ a ∈ ρ.S, ρ.P a ⊗ₜ[R] σ.P (d - a)

lemma tensorP_mul (d a b : ℤ) :
    tensorP ρ σ d * (ρ.P a ⊗ₜ[R] σ.P b) = if d = a + b then ρ.P a ⊗ₜ[R] σ.P b else 0 := by
  rw [tensorP, Finset.sum_mul]
  by_cases ha : a ∈ ρ.S
  · rw [Finset.sum_eq_single_of_mem a ha fun a' _ h => by
      rw [tmul_mul_tmul, ρ.P_mul, if_neg h, TensorProduct.zero_tmul]]
    rw [tmul_mul_tmul, ρ.P_self, σ.P_mul]
    by_cases h : d = a + b
    · rw [if_pos (by omega), if_pos h, show d - a = b by omega]
    · rw [if_neg (by omega), if_neg h, TensorProduct.tmul_zero]
  · rw [ρ.P_eq_zero ha]; simp

lemma tensorP_shift {x : A} {y : B} {i j : ℤ} (hx : ∀ a, x * ρ.P a = ρ.P (a + i) * x)
    (hy : ∀ b, y * σ.P b = σ.P (b + j) * y) (d a b : ℤ) :
    tensorP ρ σ d * (x ⊗ₜ[R] y) * (ρ.P a ⊗ₜ[R] σ.P b) =
      if d = a + b + (i + j) then (x ⊗ₜ[R] y) * (ρ.P a ⊗ₜ[R] σ.P b) else 0 := by
  have h : (x ⊗ₜ[R] y) * (ρ.P a ⊗ₜ[R] σ.P b) = (ρ.P (a + i) ⊗ₜ[R] σ.P (b + j)) * (x ⊗ₜ[R] y) := by
    rw [tmul_mul_tmul, tmul_mul_tmul, hx, hy]
  rw [mul_assoc, h, ← mul_assoc, tensorP_mul]
  by_cases hd : d = a + b + (i + j)
  · rw [if_pos (by omega), if_pos hd]
  · rw [if_neg (by omega), if_neg hd, zero_mul]

/-- `X P_d = P_{d+k} X` when `X = x ⊗ y` shifts the weights by `(i, j)`, `i + j = k`. -/
lemma shift_tensorP {x : A} {y : B} {i j k : ℤ} (hx : ∀ a, x * ρ.P a = ρ.P (a + i) * x)
    (hy : ∀ b, y * σ.P b = σ.P (b + j) * y) (hk : i + j = k) (d : ℤ) :
    (x ⊗ₜ[R] y) * tensorP ρ σ d = tensorP ρ σ (d + k) * (x ⊗ₜ[R] y) :=
  ext_PP ρ σ fun a b => by
    rw [tensorP_shift ρ σ hx hy, mul_assoc, tensorP_mul]
    by_cases hd : d = a + b
    · rw [if_pos hd, if_pos (by omega)]
    · rw [if_neg hd, if_neg (by omega), mul_zero]

/-- **The tensor product `ρ ⊗ σ`** (coproduct of `RepIn.tensor`), weights adding. -/
noncomputable def WtRep.tensor : WtRep hsi (A ⊗[R] B) where
  toRepIn := ρ.toRepIn.tensor (sq_mul_sq hsi) σ.toRepIn
  S := (ρ.S ×ˢ σ.S).image fun x => x.1 + x.2
  P := tensorP ρ σ
  P_mul d e := ext_PP ρ σ fun a b => by
    rw [mul_assoc, tensorP_mul]
    by_cases he : e = a + b
    · rw [if_pos he, tensorP_mul]
      by_cases hd : d = a + b
      · rw [if_pos hd, if_pos (hd.trans he.symm), tensorP_mul, if_pos hd]
      · rw [if_neg hd, if_neg (by omega), zero_mul]
    · rw [if_neg he, mul_zero]
      by_cases hd : d = e
      · rw [if_pos hd, tensorP_mul, if_neg (by omega)]
      · rw [if_neg hd, zero_mul]
  P_sum := ext_PP ρ σ fun a b => by
    rw [Finset.sum_mul, one_mul]
    simp only [tensorP_mul]
    rw [Finset.sum_ite_eq']
    by_cases h : a + b ∈ (ρ.S ×ˢ σ.S).image fun x => x.1 + x.2
    · rw [if_pos h]
    · rw [if_neg h]
      by_cases ha : a ∈ ρ.S
      · by_cases hb : b ∈ σ.S
        · exact absurd (Finset.mem_image.mpr ⟨(a, b), Finset.mem_product.mpr ⟨ha, hb⟩, rfl⟩) h
        · rw [σ.P_eq_zero hb, TensorProduct.tmul_zero]
      · rw [ρ.P_eq_zero ha, TensorProduct.zero_tmul]
  Kp_P d := ext_PP ρ σ fun a b => by
    change (ρ.Kp ⊗ₜ[R] σ.Kp) * tensorP ρ σ d * _ = _
    rw [mul_assoc, smul_mul_assoc, tensorP_mul]
    by_cases hd : d = a + b
    · rw [if_pos hd, tmul_mul_tmul, ρ.Kp_P, σ.Kp_P, TensorProduct.tmul_smul,
        ← TensorProduct.smul_tmul', smul_smul, zpowOf_mul]
      congr 2; omega
    · rw [if_neg hd, mul_zero, smul_zero]
  E_P d := by
    change (ρ.E ⊗ₜ[R] σ.Kp + 1 ⊗ₜ[R] σ.E) * tensorP ρ σ d =
      tensorP ρ σ (d + 2) * (ρ.E ⊗ₜ[R] σ.Kp + 1 ⊗ₜ[R] σ.E)
    rw [add_mul, mul_add, shift_tensorP ρ σ ρ.E_P (Kp_shift σ) (add_zero 2),
      shift_tensorP ρ σ (one_shift ρ) σ.E_P (zero_add 2)]
  F_P d := by
    change (ρ.F ⊗ₜ[R] 1 + ρ.Km ⊗ₜ[R] σ.F) * tensorP ρ σ d =
      tensorP ρ σ (d + -2) * (ρ.F ⊗ₜ[R] 1 + ρ.Km ⊗ₜ[R] σ.F)
    rw [add_mul, mul_add, shift_tensorP ρ σ (F_shift ρ) (one_shift σ) (add_zero (-2)),
      shift_tensorP ρ σ (Km_shift ρ) (F_shift σ) (zero_add (-2))]

lemma tensor_E : (ρ.tensor σ).E = ρ.E ⊗ₜ[R] σ.Kp + 1 ⊗ₜ[R] σ.E := rfl
lemma tensor_F : (ρ.tensor σ).F = ρ.F ⊗ₜ[R] 1 + ρ.Km ⊗ₜ[R] σ.F := rfl

end Tensor

/-! ### The hexagons -/

section Hexagon

variable {A B C : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B] [Ring C] [Algebra R C]
  (ρ : WtRep hsi A) (σ : WtRep hsi B) (τ : WtRep hsi C)

/-- `Θ_{ρ⊗σ,τ} = Θ₁₃ Θ₂₃`. -/
lemma theta_tensor_left :
    theta (ρ.tensor σ) τ = l13 (theta ρ τ) * l23 (theta σ τ) :=
  ext_PPP ρ σ τ fun a b c => by
    have h : ((ρ.P a ⊗ₜ[R] σ.P b) ⊗ₜ[R] τ.P c) =
        ((ρ.tensor σ).P (a + b) ⊗ₜ[R] τ.P c) * ((ρ.P a ⊗ₜ[R] σ.P b) ⊗ₜ[R] τ.P c) := by
      rw [tmul_mul_tmul, τ.P_self]
      change _ = (tensorP ρ σ (a + b) * _) ⊗ₜ[R] _
      rw [tensorP_mul, if_pos rfl]
    rw [theta13_mul_theta23]
    conv_lhs => rw [h, ← mul_assoc, theta_P, smul_mul_assoc, ← h]
    rw [add_mul]

/-- **First hexagon**: `(Δ ⊗ id)(R) = R₁₃ R₂₃` on weight modules. -/
theorem hexagon_left {M : ℕ} (hF : τ.F ^ (M + 1) = 0)
    (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * M))) :
    rmat (ρ.tensor σ) τ M = l13 (rmat ρ τ M) * l23 (rmat σ τ M) := by
  rw [← rmat_eq_of_le (ρ.tensor σ) τ (show M ≤ 2 * M by omega) (Or.inr hF),
    r13_mul_r23 ρ σ τ hF hfact, rmat, rSum_eq_psumW, theta_tensor_left, tensor_E,
    TensorProduct.add_tmul]

variable (R A B C) in
/-- `(A ⊗ B) ⊗ C ≃ A ⊗ (B ⊗ C)`. -/
noncomputable abbrev asc : (A ⊗[R] B) ⊗[R] C ≃ₐ[R] A ⊗[R] (B ⊗[R] C) :=
  Algebra.TensorProduct.assoc R R R A B C

/-- `Θ_{ρ,σ⊗τ} = Θ₁₂ Θ₁₃`. -/
lemma theta_tensor_right :
    (asc R A B C).symm (theta ρ (σ.tensor τ)) = l13 (theta ρ τ) * l12 (theta ρ σ) :=
  ext_PPP ρ σ τ fun a b c => by
    have h : (ρ.P a ⊗ₜ[R] (σ.P b ⊗ₜ[R] τ.P c)) =
        (ρ.P a ⊗ₜ[R] (σ.tensor τ).P (b + c)) * (ρ.P a ⊗ₜ[R] (σ.P b ⊗ₜ[R] τ.P c)) := by
      rw [tmul_mul_tmul, ρ.P_self]
      change _ = _ ⊗ₜ[R] (tensorP σ τ (b + c) * _)
      rw [tensorP_mul, if_pos rfl]
    have h' : ((ρ.P a ⊗ₜ[R] σ.P b) ⊗ₜ[R] τ.P c) =
        (asc R A B C).symm (ρ.P a ⊗ₜ[R] (σ.P b ⊗ₜ[R] τ.P c)) := rfl
    have h2 : theta ρ (σ.tensor τ) * (ρ.P a ⊗ₜ[R] (σ.P b ⊗ₜ[R] τ.P c)) =
        z (a * (b + c)) • (ρ.P a ⊗ₜ[R] (σ.P b ⊗ₜ[R] τ.P c)) := by
      conv_lhs => rw [h, ← mul_assoc, theta_P, smul_mul_assoc, ← h]
    rw [mul_assoc, l12_theta, mul_smul_comm, l13_theta, smul_smul, zpowOf_mul, h', ← map_mul, h2,
      map_smul, mul_add]

/-- `Θ₁₂ (E ⊗ K⁻¹ ⊗ F) = (E ⊗ 1 ⊗ F) Θ₁₂`. -/
lemma theta12_EKF : l12 (theta ρ σ) * ((ρ.E ⊗ₜ[R] σ.Km) ⊗ₜ[R] τ.F) =
    ((ρ.E ⊗ₜ[R] (1 : B)) ⊗ₜ[R] τ.F) * l12 (theta ρ σ) := by
  change (theta ρ σ ⊗ₜ[R] (1 : C)) * _ = _ * (theta ρ σ ⊗ₜ[R] (1 : C))
  rw [tmul_mul_tmul, tmul_mul_tmul, theta_E_Km, one_mul, mul_one]

/-- **Second hexagon**: `(id ⊗ Δ)(R) = R₁₃ R₁₂` on weight modules. -/
theorem hexagon_right {M : ℕ} (hE : ρ.E ^ (M + 1) = 0)
    (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * M))) :
    (asc R A B C).symm (rmat ρ (σ.tensor τ) M) = l13 (rmat ρ τ M) * l12 (rmat ρ σ M) := by
  have hY : ((ρ.E ⊗ₜ[R] σ.F) ⊗ₜ[R] (1 : C)) * ((ρ.E ⊗ₜ[R] σ.Km) ⊗ₜ[R] τ.F) =
      (si ^ 2) ^ 2 • (((ρ.E ⊗ₜ[R] σ.Km) ⊗ₜ[R] τ.F) * ((ρ.E ⊗ₜ[R] σ.F) ⊗ₜ[R] (1 : C))) := by
    have hFK : σ.F * σ.Km = (si ^ 2) ^ 2 • (σ.Km * σ.F) := by
      have h := congrArg (fun x => σ.Km * x * σ.Km) σ.toRepIn.Kp_F
      simp only [mul_smul_comm, smul_mul_assoc] at h
      rw [← mul_assoc, σ.Km_Kp, one_mul, ← mul_assoc, mul_assoc, σ.Kp_Km, mul_one] at h
      exact h
    simp only [tmul_mul_tmul, one_mul, mul_one]
    rw [hFK, TensorProduct.tmul_smul, ← TensorProduct.smul_tmul']
  have hn1 : ((ρ.E ⊗ₜ[R] σ.Km) ⊗ₜ[R] τ.F) ^ (M + 1) = 0 := by
    rw [tmul_pow, tmul_pow, hE, TensorProduct.zero_tmul, TensorProduct.zero_tmul]
  have hn2 : ((ρ.E ⊗ₜ[R] σ.F) ⊗ₜ[R] (1 : C)) ^ (M + 1) = 0 := by
    rw [tmul_pow, tmul_pow, hE, TensorProduct.zero_tmul, TensorProduct.zero_tmul]
  rw [← rmat_eq_of_le ρ (σ.tensor τ) (show M ≤ 2 * M by omega) (Or.inl hE), rmat, map_mul,
    theta_tensor_right, rSum_eq_psumW, l13_rmat, l12_rmat]
  have hm : (asc R A B C).symm (psumW s si (ρ.E ⊗ₜ[R] (σ.tensor τ).F) (2 * M)) =
      psumW s si ((ρ.E ⊗ₜ[R] σ.Km) ⊗ₜ[R] τ.F + (ρ.E ⊗ₜ[R] σ.F) ⊗ₜ[R] (1 : C)) (2 * M) := by
    rw [tensor_F, add_comm, TensorProduct.tmul_add]
    exact (map_psumW (asc R A B C).symm.toAlgHom _ _).trans (congrArg (psumW s si · _) (map_add _ _ _))
  rw [hm]
  symm
  calc _ = l13 (theta ρ τ) * (psumW s si ((ρ.E ⊗ₜ[R] (1 : B)) ⊗ₜ[R] τ.F) M * l12 (theta ρ σ)) *
        psumW s si ((ρ.E ⊗ₜ[R] σ.F) ⊗ₜ[R] (1 : C)) M := by simp only [mul_assoc]
    _ = l13 (theta ρ τ) * l12 (theta ρ σ) * (psumW s si ((ρ.E ⊗ₜ[R] σ.Km) ⊗ₜ[R] τ.F) M *
        psumW s si ((ρ.E ⊗ₜ[R] σ.F) ⊗ₜ[R] (1 : C)) M) := by
        rw [← psumW_semiconj (theta12_EKF ρ σ τ)]; simp only [mul_assoc]
    _ = _ := congrArg _ (qexp_mul hsi hY M hn1 hn2 hfact)

end Hexagon

/-! ### Change of algebra, direct sums, naturality -/

section Functorial

variable {A B A' B' : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B] [Ring A'] [Algebra R A']
  [Ring B'] [Algebra R B']

/-- Transport along an algebra map. -/
def WtRep.map (f : A →ₐ[R] A') (ρ : WtRep hsi A) : WtRep hsi A' where
  toRepIn := ρ.toRepIn.map f
  S := ρ.S
  P a := f (ρ.P a)
  P_mul a b := by rw [← map_mul, ρ.P_mul]; split_ifs <;> simp
  P_sum := by rw [← map_sum, ρ.P_sum, map_one]
  Kp_P a := by
    change f ρ.Kp * _ = _
    rw [← map_mul, ρ.Kp_P, map_smul]
  E_P a := by
    change f ρ.E * _ = _ * f ρ.E
    rw [← map_mul, ρ.E_P, map_mul]
  F_P a := by
    change f ρ.F * _ = _ * f ρ.F
    rw [← map_mul, ρ.F_P, map_mul]

theorem rmat_map (f : A →ₐ[R] A') (g : B →ₐ[R] B') (ρ : WtRep hsi A) (σ : WtRep hsi B) (M : ℕ) :
    Algebra.TensorProduct.map f g (rmat ρ σ M) = rmat (ρ.map f) (σ.map g) M := by
  rw [rmat, map_mul, RepIn.map_rSum]
  congr 1
  simp only [theta, map_sum, map_smul, Algebra.TensorProduct.map_tmul]
  rfl

/-- The pair of two weight representations, in `A × B`. -/
def WtRep.prod (ρ : WtRep hsi A) (σ : WtRep hsi B) : WtRep hsi (A × B) where
  E := (ρ.E, σ.E)
  F := (ρ.F, σ.F)
  Kp := (ρ.Kp, σ.Kp)
  Km := (ρ.Km, σ.Km)
  Kp_Km := Prod.ext ρ.Kp_Km σ.Kp_Km
  Km_Kp := Prod.ext ρ.Km_Kp σ.Km_Kp
  KE := Prod.ext ρ.KE σ.KE
  KF := Prod.ext ρ.KF σ.KF
  EF := Prod.ext ρ.EF σ.EF
  S := ρ.S ∪ σ.S
  P a := (ρ.P a, σ.P a)
  P_mul a b := by
    refine Prod.ext ?_ ?_
    · change ρ.P a * ρ.P b = _; rw [ρ.P_mul]; split_ifs <;> rfl
    · change σ.P a * σ.P b = _; rw [σ.P_mul]; split_ifs <;> rfl
  P_sum := by
    refine Prod.ext ?_ ?_
    · rw [Prod.fst_sum]
      exact (Finset.sum_subset Finset.subset_union_left fun a _ ha => ρ.P_eq_zero ha).symm.trans
        ρ.P_sum
    · rw [Prod.snd_sum]
      exact (Finset.sum_subset Finset.subset_union_right fun a _ ha => σ.P_eq_zero ha).symm.trans
        σ.P_sum
  Kp_P a := Prod.ext (ρ.Kp_P a) (σ.Kp_P a)
  E_P a := Prod.ext (ρ.E_P a) (σ.E_P a)
  F_P a := Prod.ext (ρ.F_P a) (σ.F_P a)

end Functorial

section Modules

open HeckeTemperleyLieb.YangBaxterBraidAction Quasitriangular
  QOU.MathlibExt.Braid

variable {M N M' N' : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]
  [AddCommGroup M'] [Module R M'] [AddCommGroup N'] [Module R N']

/-- **The direct sum of weight modules.** -/
noncomputable def WtRep.dsum (ρ : WtRep hsi (Module.End R M)) (σ : WtRep hsi (Module.End R N)) :
    WtRep hsi (Module.End R (M × N)) :=
  (ρ.prod σ).map (LinearMap.prodMapAlgHom R M N)

/-- A map of weight modules: it commutes with `E`, `F` and the weight projections (hence with
`K^{±1}`). -/
structure IsWtHom (ρ : WtRep hsi (Module.End R M)) (ρ' : WtRep hsi (Module.End R M'))
    (f : M →ₗ[R] M') : Prop where
  E : f ∘ₗ ρ.E = ρ'.E ∘ₗ f
  F : f ∘ₗ ρ.F = ρ'.F ∘ₗ f
  P : ∀ a, f ∘ₗ ρ.P a = ρ'.P a ∘ₗ f

/-- The operator of `R_{ρσ}` on `M ⊗ N`. -/
noncomputable def rOp (ρ : WtRep hsi (Module.End R M)) (σ : WtRep hsi (Module.End R N)) (k : ℕ) :
    Module.End R (M ⊗[R] N) :=
  endTensor M N (rmat ρ σ k)

lemma apply_pow_of_comp {f : M →ₗ[R] M'} {e : Module.End R M} {e' : Module.End R M'}
    (he : f ∘ₗ e = e' ∘ₗ f) (n : ℕ) (x : M) : f ((e ^ n) x) = (e' ^ n) (f x) := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    rw [pow_succ, Module.End.mul_apply, ih, pow_succ, Module.End.mul_apply]
    exact congrArg _ (LinearMap.congr_fun he x)

/-- **Naturality**: `R` commutes with maps of weight modules in each factor. -/
theorem rOp_natural {ρ : WtRep hsi (Module.End R M)} {ρ' : WtRep hsi (Module.End R M')}
    {σ : WtRep hsi (Module.End R N)} {σ' : WtRep hsi (Module.End R N')} {f : M →ₗ[R] M'}
    {g : N →ₗ[R] N'} (hf : IsWtHom ρ ρ' f) (hg : IsWtHom σ σ' g) (k : ℕ) :
    TensorProduct.map f g ∘ₗ rOp ρ σ k = rOp ρ' σ' k ∘ₗ TensorProduct.map f g := by
  have hS : TensorProduct.map f g ∘ₗ endTensor M N (rSum s si ρ.E σ.F k) =
      endTensor M' N' (rSum s si ρ'.E σ'.F k) ∘ₗ TensorProduct.map f g := by
    refine TensorProduct.ext' fun x y => ?_
    simp only [rSum, map_sum, map_smul, LinearMap.comp_apply, LinearMap.sum_apply,
      LinearMap.smul_apply]
    refine Finset.sum_congr rfl fun n _ => ?_
    change _ • (f ((ρ.E ^ n) x) ⊗ₜ[R] g ((σ.F ^ n) y)) =
      _ • ((ρ'.E ^ n) (f x) ⊗ₜ[R] (σ'.F ^ n) (g y))
    rw [apply_pow_of_comp hf.E, apply_pow_of_comp hg.F]
  have hT : TensorProduct.map f g ∘ₗ endTensor M N (theta ρ σ) =
      endTensor M' N' (theta ρ' σ') ∘ₗ TensorProduct.map f g := by
    have h1 : (1 : Module.End R M ⊗[R] Module.End R N) =
        ∑ a ∈ ρ.S, ∑ b ∈ σ.S, ρ.P a ⊗ₜ[R] σ.P b := by
      simp only [← TensorProduct.tmul_sum, ← TensorProduct.sum_tmul, ρ.P_sum, σ.P_sum]; rfl
    refine LinearMap.ext fun x => ?_
    have hx : x = ∑ a ∈ ρ.S, ∑ b ∈ σ.S, endTensor M N (ρ.P a ⊗ₜ[R] σ.P b) x := by
      have h2 := LinearMap.congr_fun (congrArg (endTensor M N) h1) x
      simp only [map_sum, LinearMap.sum_apply] at h2
      have h0 : endTensor M N (1 : Module.End R M ⊗[R] Module.End R N) = 1 :=
        TensorProduct.ext' fun _ _ => rfl
      exact (LinearMap.congr_fun h0 x).symm.trans h2
    have key : ∀ a b, TensorProduct.map f g (endTensor M N (theta ρ σ)
        (endTensor M N (ρ.P a ⊗ₜ[R] σ.P b) x)) = endTensor M' N' (theta ρ' σ')
        (TensorProduct.map f g (endTensor M N (ρ.P a ⊗ₜ[R] σ.P b) x)) := by
      intro a b
      have hp : ∀ y, TensorProduct.map f g (endTensor M N (ρ.P a ⊗ₜ[R] σ.P b) y) =
          endTensor M' N' (ρ'.P a ⊗ₜ[R] σ'.P b) (TensorProduct.map f g y) := by
        intro y
        refine LinearMap.congr_fun (f := TensorProduct.map f g ∘ₗ endTensor M N (ρ.P a ⊗ₜ σ.P b))
          (g := endTensor M' N' (ρ'.P a ⊗ₜ σ'.P b) ∘ₗ TensorProduct.map f g)
          (TensorProduct.ext' fun u v => ?_) y
        change f (ρ.P a u) ⊗ₜ[R] g (σ.P b v) = ρ'.P a (f u) ⊗ₜ[R] σ'.P b (g v)
        rw [show f (ρ.P a u) = _ from LinearMap.congr_fun (hf.P a) u,
          show g (σ.P b v) = _ from LinearMap.congr_fun (hg.P b) v]; rfl
      rw [← Module.End.mul_apply, ← map_mul, theta_P, map_smul, LinearMap.smul_apply, map_smul,
        hp, ← Module.End.mul_apply, ← map_mul, theta_P, map_smul, LinearMap.smul_apply]
    rw [LinearMap.comp_apply, LinearMap.comp_apply, hx]
    simp only [map_sum, key]
  rw [rOp, rOp, rmat, rmat, map_mul, map_mul]
  change (TensorProduct.map f g ∘ₗ endTensor M N (theta ρ σ)) ∘ₗ _ = _ ∘ₗ (_ ∘ₗ _)
  rw [hT, LinearMap.comp_assoc, hS]

lemma isWtHom_inl (ρ : WtRep hsi (Module.End R M)) (σ : WtRep hsi (Module.End R N)) :
    IsWtHom ρ (ρ.dsum σ) (LinearMap.inl R M N) :=
  ⟨LinearMap.ext fun _ => Prod.ext rfl (map_zero σ.E).symm,
    LinearMap.ext fun _ => Prod.ext rfl (map_zero σ.F).symm,
    fun a => LinearMap.ext fun _ => Prod.ext rfl (map_zero (σ.P a)).symm⟩

lemma isWtHom_inr (ρ : WtRep hsi (Module.End R M)) (σ : WtRep hsi (Module.End R N)) :
    IsWtHom σ (ρ.dsum σ) (LinearMap.inr R M N) :=
  ⟨LinearMap.ext fun _ => Prod.ext (map_zero ρ.E).symm rfl,
    LinearMap.ext fun _ => Prod.ext (map_zero ρ.F).symm rfl,
    fun a => LinearMap.ext fun _ => Prod.ext (map_zero (ρ.P a)).symm rfl⟩

/-- **Different factors**: on `(M ⊕ N) ⊗ (M ⊕ N)` the R-matrix restricts to `R_{MN}` on
`M ⊗ N`. -/
theorem rOp_dsum (ρ : WtRep hsi (Module.End R M)) (σ : WtRep hsi (Module.End R N)) (k : ℕ) :
    TensorProduct.map (LinearMap.inl R M N) (LinearMap.inr R M N) ∘ₗ rOp ρ σ k =
      rOp (ρ.dsum σ) (ρ.dsum σ) k ∘ₗ
        TensorProduct.map (LinearMap.inl R M N) (LinearMap.inr R M N) :=
  rOp_natural (isWtHom_inl ρ σ) (isWtHom_inr ρ σ) k

/-- **`Ř = P R : M ⊗ N → N ⊗ M`.** -/
noncomputable def rCheckWt (ρ : WtRep hsi (Module.End R M)) (σ : WtRep hsi (Module.End R N))
    (k : ℕ) : M ⊗[R] N →ₗ[R] N ⊗[R] M :=
  (TensorProduct.comm R M N).toLinearMap ∘ₗ rOp ρ σ k

lemma comm_endTensor (X : Module.End R M ⊗[R] Module.End R N) :
    (TensorProduct.comm R M N).toLinearMap ∘ₗ endTensor M N X =
      endTensor N M (TensorProduct.comm R _ _ X) ∘ₗ (TensorProduct.comm R M N).toLinearMap := by
  induction X using TensorProduct.induction_on with
  | zero => simp only [map_zero, LinearMap.comp_zero, LinearMap.zero_comp]
  | tmul a b => exact TensorProduct.ext' fun x y => rfl
  | add x y hx hy => simp only [map_add, LinearMap.comp_add, LinearMap.add_comp, hx, hy]

/-- **`Ř` is a module map** `M ⊗ N → N ⊗ M` for the coproduct action of `E`, `F`, `K`. -/
theorem rCheckWt_intertwines (ρ : WtRep hsi (Module.End R M)) (σ : WtRep hsi (Module.End R N))
    (hu : IsUnit (s ^ 2 - si ^ 2)) {k : ℕ} (hE : ρ.E ^ (k + 1) = 0) (hF : σ.F ^ (k + 1) = 0)
    (hint : ∀ j < k, IsUnit (qfactOf (s ^ 2) (si ^ 2) (j + 1))) :
    rCheckWt ρ σ k ∘ₗ endTensor M N (ρ.tensor σ).E =
        endTensor N M (σ.tensor ρ).E ∘ₗ rCheckWt ρ σ k ∧
      rCheckWt ρ σ k ∘ₗ endTensor M N (ρ.tensor σ).F =
        endTensor N M (σ.tensor ρ).F ∘ₗ rCheckWt ρ σ k ∧
      rCheckWt ρ σ k ∘ₗ endTensor M N (ρ.tensor σ).Kp =
        endTensor N M (σ.tensor ρ).Kp ∘ₗ rCheckWt ρ σ k := by
  have key : ∀ {X Y : Module.End R M ⊗[R] Module.End R N}, rmat ρ σ k * X = Y * rmat ρ σ k →
      rCheckWt ρ σ k ∘ₗ endTensor M N X =
        endTensor N M (TensorProduct.comm R _ _ Y) ∘ₗ rCheckWt ρ σ k := by
    intro X Y h
    have e : rOp ρ σ k ∘ₗ endTensor M N X = endTensor M N Y ∘ₗ rOp ρ σ k :=
      (map_mul (endTensor M N) _ _).symm.trans
        ((congrArg (endTensor M N) h).trans (map_mul (endTensor M N) _ _))
    calc _ = (TensorProduct.comm R M N).toLinearMap ∘ₗ (endTensor M N Y ∘ₗ rOp ρ σ k) :=
          congrArg ((TensorProduct.comm R M N).toLinearMap ∘ₗ ·) e
      _ = ((TensorProduct.comm R M N).toLinearMap ∘ₗ endTensor M N Y) ∘ₗ rOp ρ σ k := rfl
      _ = _ := by rw [comm_endTensor]; rfl
  exact ⟨key (rmat_E ρ σ hu hE hint), key (rmat_F ρ σ hu hF hint), key (rmat_Kp ρ σ k)⟩

end Modules

/-! ### The braid group action -/

section Action

open HeckeTemperleyLieb.YangBaxterBraidAction Quasitriangular
  QOU.MathlibExt.Braid

universe u

variable {R : Type u} [CommRing R] {s si : R} {hsi : s * si = 1} {M : Type u} [AddCommGroup M]
  [Module R M]

/-- **The braid group acts on every tensor power of every weight module** `M` of `U_q(sl₂)`:
`σ_i ↦ Ř = P R` on the factors `i, i + 1` [kassel1995, Ch. X.6]. `M` is any module over any
commutative ring with finitely many integral weights; `k` bounds the nilpotency of `E` and `F`
(`WtRep.exists_nil`), and `s² − s⁻²`, `[2k]!` are units. -/
noncomputable def weightBraidAction (ρ : WtRep hsi (Module.End R M))
    (hu : IsUnit (s ^ 2 - si ^ 2)) {k : ℕ} (hk : ρ.Nil k)
    (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * k))) (n : ℕ) :
    BraidGroup (n + 1) →* (Module.End R (TPow R M (n + 2)))ˣ :=
  yangBaxterBraidAction (AlgHom.id R (Module.End R M)) (isUnit_rmat ρ ρ hk.1)
    (yang_baxter ρ ρ ρ hu hk.1 hk.2 hfact) n

theorem weightBraidAction_σ (ρ : WtRep hsi (Module.End R M))
    (hu : IsUnit (s ^ 2 - si ^ 2)) {k : ℕ} (hk : ρ.Nil k)
    (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * k))) (n : ℕ) (i : Fin (n + 1)) :
    ((weightBraidAction ρ hu hk hfact n (σ i) : (Module.End R (TPow R M (n + 2)))ˣ) :
      Module.End R (TPow R M (n + 2))) = strand (rCheckWt ρ ρ k) n i := by
  rw [weightBraidAction, yangBaxterBraidAction_σ, rCheckOf, Algebra.TensorProduct.map_id]
  rfl

end Action

/-! ### The irreducibles -/

section Irrep

/-- **`V_{m+1}` is a weight module**, with weights `m, m − 2, …, −m`. -/
noncomputable def irrepWt (hsi : s * si = 1) (m : ℕ) : WtRep hsi (Module.End R (V R m)) where
  toRepIn := irrepEnd (sq_mul_sq hsi) m
  S := Finset.univ.image fun j : Fin (m + 1) => wt m j
  P a := opOn m fun j => if wt m j = a then vb m j else 0
  P_mul a b := ext_vb fun j => by
    rw [Module.End.mul_apply, opOn_vb]
    by_cases hb : wt m j = b
    · rw [if_pos hb, opOn_vb]
      by_cases ha : wt m j = a
      · rw [if_pos ha, if_pos (ha.symm.trans hb), opOn_vb, if_pos ha]
      · rw [if_neg ha, if_neg (fun h => ha (hb.trans h.symm)), LinearMap.zero_apply]
    · rw [if_neg hb, map_zero]
      by_cases h : a = b
      · rw [if_pos h, opOn_vb, if_neg (fun h' => hb (h'.trans h))]
      · rw [if_neg h, LinearMap.zero_apply]
  P_sum := ext_vb fun j => by
    rw [LinearMap.sum_apply]
    simp only [opOn_vb]
    rw [Finset.sum_ite_eq, if_pos (Finset.mem_image_of_mem _ (Finset.mem_univ j)),
      Module.End.one_apply]
  Kp_P a := ext_vb fun j => by
    rw [Module.End.mul_apply, LinearMap.smul_apply, opOn_vb]
    by_cases h : wt m j = a
    · rw [if_pos h]
      change irrepKp _ _ m (vb m j) = _
      rw [irrepKp_vb, ← h]
      exact congrArg (· • vb m j) (irrepKpOf_diag_eq (R := R) s si hsi (Nat.le_of_lt_succ j.isLt))
    · rw [if_neg h, map_zero, smul_zero]
  E_P a := ext_vb fun j => by
    rw [Module.End.mul_apply, Module.End.mul_apply, opOn_vb]
    change irrepE _ _ m _ = opOn m _ (irrepE _ _ m _)
    obtain ⟨j, hj⟩ := j
    cases j with
    | zero =>
      rw [irrepE_vb_zero m _ rfl, map_zero]
      split_ifs
      · exact irrepE_vb_zero m _ rfl
      · exact map_zero _
    | succ j =>
      rw [irrepE_vb_succ, map_smul, opOn_vb]
      have hw : wt m j = wt m (j + 1) + 2 := by unfold wt; push_cast; ring
      by_cases h : wt m (j + 1) = a
      · rw [if_pos h, if_pos (by simp only; omega), irrepE_vb_succ]
      · rw [if_neg h, if_neg (by simp only; omega), map_zero, smul_zero]
  F_P a := ext_vb fun j => by
    rw [Module.End.mul_apply, Module.End.mul_apply, opOn_vb]
    change irrepF _ _ m _ = opOn m _ (irrepF _ _ m _)
    rw [irrepF_vb]
    by_cases hj : (j : ℕ) < m
    · rw [dif_pos hj, map_smul, opOn_vb]
      have hw : wt m (j + 1) = wt m j - 2 := by unfold wt; push_cast; ring
      by_cases h : wt m j = a
      · rw [if_pos h, if_pos (by simp only; omega), irrepF_vb, dif_pos hj]
      · rw [if_neg h, if_neg (by simp only; omega), map_zero, smul_zero]
    · rw [dif_neg hj, map_zero]
      split_ifs
      · rw [irrepF_vb, dif_neg hj]
      · exact map_zero _

/-- `E^{m+1} = F^{m+1} = 0` on `V_{m+1}`. -/
theorem irrepWt_nil (hsi : s * si = 1) (m : ℕ) : (irrepWt (R := R) hsi m).Nil m :=
  ⟨irrepE_pow_nil m, irrepF_pow_nil m⟩

end Irrep

end QOU.Mass.QuantumSl2.Alg

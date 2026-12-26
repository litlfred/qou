import MathlibExt.QuantumCasimir.QuasiR
import MathlibExt.QuantumCasimir.Simplicity
import Mathlib.RingTheory.Nilpotent.Basic

/-!
# The R-matrix for every Cartan matrix

Let `κ` be a bimultiplicative pairing on weights with `κ(α_i, ν) = q_i^{ν_i}` and `κ(μ, α_i) = q_i^{μ_i}`
(`WeightPairing`), which plays the role of `q^{(μ, ν)}`. For weight modules `ρ`, `σ` put

  `R = Θ · κ⁻¹ ∈ 𝓔₁ ⊗ 𝓔₂`,

where `Θ` is the quasi-R-matrix (`MathlibExt/QuantumCasimir/QuasiR.lean`) and `κ⁻¹` acts on `M_μ ⊗ N_ν` by
`κ(μ, ν)⁻¹`.

**Theorem.** `R Δ(x) = Δ^op(x) R` for `x = E_i, F_i` and for the weight projections (`rmat_E`, `rmat_F`,
`rmat_P`), and `R` is invertible (`isUnit_rmat`).

*Proof.* `κ⁻¹ Δ(E_i) = (E_i ⊗ 1 + K_i⁻¹ ⊗ E_i) κ⁻¹`, and similarly for `F_i`; then use `theta_E` and `theta_F`.
`Θ − 1` is nilpotent, because its first factors are words of positive length in the `F_i`. ∎

-- Ref: [lusztig1993introduction] Lusztig, "Introduction to Quantum Groups", Ch. 4, §32.1
-/

open TensorProduct

namespace QuantumWeight

open WordForm

variable {I : Type*} [DecidableEq I] [Fintype I] {A : Type*} [CommRing A] {q : Aˣ}
  {a : I → I → ℤ} {d : I → ℕ}

variable (q a d) in
/-- A pairing on weights that extends `(α_i, ν) ↦ q_i^{ν_i}`. -/
structure WeightPairing where
  κ : (I → ℤ) → (I → ℤ) → Aˣ
  add_left : ∀ μ μ' ν, κ (μ + μ') ν = κ μ ν * κ μ' ν
  add_right : ∀ μ ν ν', κ μ (ν + ν') = κ μ ν * κ μ ν'
  root_left : ∀ i ν, κ (root a i) ν = (q ^ d i) ^ ν i
  root_right : ∀ μ i, κ μ (root a i) = (q ^ d i) ^ μ i

namespace WeightPairing

variable (κ : WeightPairing q a d)

omit [DecidableEq I] [Fintype I] in
lemma sub_right (μ ν : I → ℤ) (i : I) : κ.κ μ (ν - root a i) = κ.κ μ ν * ((q ^ d i) ^ μ i)⁻¹ := by
  rw [eq_mul_inv_iff_mul_eq, ← root_right, ← add_right, sub_add_cancel]

omit [DecidableEq I] [Fintype I] in
lemma sub_left (μ ν : I → ℤ) (i : I) : κ.κ (μ - root a i) ν = κ.κ μ ν * ((q ^ d i) ^ ν i)⁻¹ := by
  rw [eq_mul_inv_iff_mul_eq, ← root_left, ← add_left, sub_add_cancel]

end WeightPairing

namespace QWt

variable {𝓔₁ 𝓔₂ : Type*} [Ring 𝓔₁] [Algebra A 𝓔₁] [Ring 𝓔₂] [Algebra A 𝓔₂]
  (ρ : QWt q a d 𝓔₁) (σ : QWt q a d 𝓔₂) (D : DualSystem (bichar q a d)) (κ : WeightPairing q a d)

/-- `κ⁻¹`: it acts on `M_μ ⊗ N_ν` by `κ(μ, ν)⁻¹`. -/
def kap : 𝓔₁ ⊗[A] 𝓔₂ := ∑ μ ∈ ρ.S, ∑ ν ∈ σ.S, (((κ.κ μ ν)⁻¹ : Aˣ) : A) • (ρ.P μ ⊗ₜ[A] σ.P ν)

/-- A sum of weight projections, on one weight space. -/
lemma sum_PP_mul (f : (I → ℤ) → (I → ℤ) → A) (μ ν : I → ℤ) :
    (∑ μ' ∈ ρ.S, ∑ ν' ∈ σ.S, f μ' ν' • (ρ.P μ' ⊗ₜ[A] σ.P ν')) * (ρ.P μ ⊗ₜ σ.P ν) =
      f μ ν • (ρ.P μ ⊗ₜ[A] σ.P ν) := by
  have h : ∀ μ' ν', (f μ' ν' • (ρ.P μ' ⊗ₜ[A] σ.P ν')) * (ρ.P μ ⊗ₜ σ.P ν) =
      if μ' = μ then (if ν' = ν then f μ ν • (ρ.P μ ⊗ₜ[A] σ.P ν) else 0) else 0 := fun μ' ν' => by
    rw [smul_mul_assoc, Algebra.TensorProduct.tmul_mul_tmul, ρ.P_mul, σ.P_mul]
    by_cases h1 : μ' = μ
    · by_cases h2 : ν' = ν
      · rw [if_pos h1, if_pos h1, if_pos h2, if_pos h2, h1, h2]
      · rw [if_pos h1, if_pos h1, if_neg h2, if_neg h2, tmul_zero, smul_zero]
    · rw [if_neg h1, if_neg h1, zero_tmul, smul_zero]
  simp only [Finset.sum_mul, h]
  have h3 : ∀ μ' ∈ ρ.S, (∑ ν' ∈ σ.S, if μ' = μ then (if ν' = ν then f μ ν • (ρ.P μ ⊗ₜ[A] σ.P ν) else 0)
      else 0) = if μ' = μ then f μ ν • (ρ.P μ ⊗ₜ[A] σ.P ν) else 0 := fun μ' _ => by
    by_cases h1 : μ' = μ
    · simp only [if_pos h1, Finset.sum_ite_eq']
      split_ifs with h2
      · rfl
      · have h4 : σ.P ν = 0 := σ.toPre.P_eq_zero h2
        rw [h4, tmul_zero, smul_zero]
    · simp only [if_neg h1, Finset.sum_const_zero]
  rw [Finset.sum_congr rfl h3, Finset.sum_ite_eq']
  split_ifs with h2
  · rfl
  · have h4 : ρ.P μ = 0 := ρ.toPre.P_eq_zero h2
    rw [h4, zero_tmul, smul_zero]

lemma kap_P (μ ν : I → ℤ) :
    kap ρ σ κ * (ρ.P μ ⊗ₜ σ.P ν) = (((κ.κ μ ν)⁻¹ : Aˣ) : A) • (ρ.P μ ⊗ₜ[A] σ.P ν) :=
  sum_PP_mul ρ σ (fun μ ν => (((κ.κ μ ν)⁻¹ : Aˣ) : A)) μ ν

/-- `κ⁻¹ (x ⊗ y)` on a weight space, if `x`, `y` shift the weights. -/
lemma kap_shift {x : 𝓔₁} {y : 𝓔₂} {μ ν μ' ν' : I → ℤ} (hx : x * ρ.P μ = ρ.P μ' * x)
    (hy : y * σ.P ν = σ.P ν' * y) : kap ρ σ κ * ((x * ρ.P μ) ⊗ₜ (y * σ.P ν)) =
      (((κ.κ μ' ν')⁻¹ : Aˣ) : A) • ((x * ρ.P μ) ⊗ₜ[A] (y * σ.P ν)) := by
  rw [hx, hy, ← Algebra.TensorProduct.tmul_mul_tmul, ← mul_assoc, kap_P, smul_mul_assoc]

/-- An operator applied to a weight space, one letter in the first factor. -/
lemma kap_left {x : 𝓔₁} {μ μ' : I → ℤ} (hx : x * ρ.P μ = ρ.P μ' * x) (ν : I → ℤ) :
    kap ρ σ κ * ((x * ρ.P μ) ⊗ₜ σ.P ν) = (((κ.κ μ' ν)⁻¹ : Aˣ) : A) • ((x * ρ.P μ) ⊗ₜ[A] σ.P ν) := by
  simpa only [one_mul] using kap_shift ρ σ κ hx (show (1 : 𝓔₂) * σ.P ν = σ.P ν * 1 by rw [one_mul, mul_one])

/-- An operator applied to a weight space, one letter in the second factor. -/
lemma kap_right {y : 𝓔₂} {ν ν' : I → ℤ} (hy : y * σ.P ν = σ.P ν' * y) (μ : I → ℤ) :
    kap ρ σ κ * (ρ.P μ ⊗ₜ (y * σ.P ν)) = (((κ.κ μ ν')⁻¹ : Aˣ) : A) • (ρ.P μ ⊗ₜ[A] (y * σ.P ν)) := by
  simpa only [one_mul] using kap_shift ρ σ κ (show (1 : 𝓔₁) * ρ.P μ = ρ.P μ * 1 by rw [one_mul, mul_one]) hy

/-- `κ⁻¹` is a unit. -/
lemma isUnit_kap : IsUnit (kap ρ σ κ) := by
  let k' : 𝓔₁ ⊗[A] 𝓔₂ := ∑ μ ∈ ρ.S, ∑ ν ∈ σ.S, ((κ.κ μ ν : Aˣ) : A) • (ρ.P μ ⊗ₜ[A] σ.P ν)
  have hk : ∀ μ ν, k' * (ρ.P μ ⊗ₜ σ.P ν) = ((κ.κ μ ν : Aˣ) : A) • (ρ.P μ ⊗ₜ[A] σ.P ν) :=
    sum_PP_mul ρ σ fun μ ν => ((κ.κ μ ν : Aˣ) : A)
  refine ⟨⟨kap ρ σ κ, k', ext_tP ρ σ fun μ ν => ?_, ext_tP ρ σ fun μ ν => ?_⟩, rfl⟩
  · rw [mul_assoc, hk, mul_smul_comm, kap_P, smul_smul, Units.mul_inv, one_smul, one_mul]
  · rw [mul_assoc, kap_P, mul_smul_comm, hk, smul_smul, Units.inv_mul, one_smul, one_mul]

/-- `κ⁻¹ Δ(E_i) = (E_i ⊗ 1 + K_i⁻¹ ⊗ E_i) κ⁻¹`. -/
lemma kap_tE (i : I) : kap ρ σ κ * tE ρ σ i =
    (ρ.E i ⊗ₜ 1 + ρ.Kz i (-1) ⊗ₜ σ.E i) * kap ρ σ κ := ext_tP ρ σ fun μ ν => by
  rw [mul_assoc _ (kap ρ σ κ), kap_P, mul_smul_comm, mul_assoc, tE, add_mul, add_mul]
  simp only [Algebra.TensorProduct.tmul_mul_tmul, one_mul, Kz_P, tmul_smul, ← smul_tmul', mul_add, mul_smul_comm]
  rw [kap_left ρ σ κ (ρ.E_P i μ), kap_right ρ σ κ (σ.E_P i ν), smul_smul, smul_add, smul_smul,
    κ.add_left, κ.add_right, κ.root_left, κ.root_right, neg_one_mul, zpow_neg, ← Units.val_mul,
    ← Units.val_mul, mul_inv, mul_inv, mul_left_comm, mul_inv_cancel, mul_one]

/-- `κ⁻¹ Δ(F_i) = (1 ⊗ F_i + F_i ⊗ K_i) κ⁻¹`. -/
lemma kap_tF (i : I) : kap ρ σ κ * tF ρ σ i =
    (1 ⊗ₜ σ.F i + ρ.F i ⊗ₜ σ.Kz i 1) * kap ρ σ κ := ext_tP ρ σ fun μ ν => by
  rw [mul_assoc _ (kap ρ σ κ), kap_P, mul_smul_comm, mul_assoc, tF, add_mul, add_mul]
  simp only [Algebra.TensorProduct.tmul_mul_tmul, one_mul, Kz_P, tmul_smul, ← smul_tmul', mul_add, mul_smul_comm]
  rw [kap_left ρ σ κ (ρ.F_P i μ), kap_right ρ σ κ (σ.F_P i ν), smul_smul, smul_add, smul_smul,
    κ.sub_left, κ.sub_right, neg_one_mul, zpow_neg, ← Units.val_mul,
    ← Units.val_mul, mul_inv, mul_inv, inv_inv, inv_inv, add_comm, mul_left_comm, inv_mul_cancel, mul_one]

/-! ### The R-matrix -/

/-- **The R-matrix** `R = Θ κ⁻¹`. -/
noncomputable def rmat (N : ℕ) : 𝓔₁ ⊗[A] 𝓔₂ := theta ρ σ D N * kap ρ σ κ

variable {ρ σ} {N : ℕ} (hρ : ρ.toPre.Kills N) (hσ : σ.toPre.flip.Kills N)
  (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) (ha : ∀ i, a i i = 2)
  (hδ : ∀ i, IsUnit (dl (A := A) q d i))
include hρ hσ hs ha hδ

/-- `R Δ(E_i) = Δ^op(E_i) R`. -/
theorem rmat_E (i : I) : rmat ρ σ D κ N * tE ρ σ i =
    Algebra.TensorProduct.comm A 𝓔₂ 𝓔₁ (tE σ ρ i) * rmat ρ σ D κ N := by
  rw [rmat, mul_assoc, kap_tE, ← mul_assoc, ← theta_E D hρ.rad hσ.rad hs ha hδ hσ.nil, mul_assoc, tE, map_add,
    Algebra.TensorProduct.comm_tmul, Algebra.TensorProduct.comm_tmul, add_comm (ρ.Kz i 1 ⊗ₜ[A] σ.E i)]

/-- `R Δ(F_i) = Δ^op(F_i) R`. -/
theorem rmat_F (i : I) : rmat ρ σ D κ N * tF ρ σ i =
    Algebra.TensorProduct.comm A 𝓔₂ 𝓔₁ (tF σ ρ i) * rmat ρ σ D κ N := by
  rw [rmat, mul_assoc, kap_tF, ← mul_assoc, ← theta_F D hρ.rad hσ.rad hs ha hδ hρ.nil, mul_assoc, tF, map_add,
    Algebra.TensorProduct.comm_tmul, Algebra.TensorProduct.comm_tmul]

omit hρ hσ hs ha hδ

variable (ρ σ) in
/-- The weight projections of `ρ ⊗ σ` and of `σ ⊗ ρ` agree. -/
lemma comm_tP (μ : I → ℤ) : Algebra.TensorProduct.comm A 𝓔₂ 𝓔₁ (tP σ ρ μ) = tP ρ σ μ :=
  ext_tP ρ σ fun ν κ => by
    have h := congrArg (Algebra.TensorProduct.comm A 𝓔₂ 𝓔₁) (tP_mul' σ ρ μ κ ν)
    rw [map_mul, Algebra.TensorProduct.comm_tmul] at h
    rw [h, tP_mul', add_comm κ ν]
    split_ifs
    · rw [Algebra.TensorProduct.comm_tmul]
    · rw [map_zero]

/-- `tP` commutes with operators of weight `0`. -/
lemma tP_comm_of_shift {x : 𝓔₁} {y : 𝓔₂} {β : I → ℤ} (hx : ∀ μ, x * ρ.P μ = ρ.P (μ - β) * x)
    (hy : ∀ μ, y * σ.P μ = σ.P (μ + β) * y) (μ : I → ℤ) :
    Commute (tP ρ σ μ) (x ⊗ₜ y) := ext_tP ρ σ fun ν κ => by
  rw [mul_assoc, mul_assoc, tP_mul', Algebra.TensorProduct.tmul_mul_tmul, hx, hy, tP_mul,
    show ν - β + (κ + β) = ν + κ by abel]
  split_ifs
  · rw [Algebra.TensorProduct.tmul_mul_tmul, hx, hy]
  · rw [mul_zero]

lemma eu_P {w : List I} {x : List I →₀ A} (hx : x ∈ G A w) (μ : I → ℤ) :
    σ.eu x * σ.P μ = σ.P (μ + rt a w) * σ.eu x := by
  have h := σ.toPre.flip.fw_P hx (-μ)
  change σ.eu x * σ.P (- -μ) = σ.P (-(-μ - rt a w)) * σ.eu x at h
  rwa [neg_neg, neg_sub, sub_neg_eq_add, add_comm (rt a w)] at h

lemma thetaL_tP (n : ℕ) (μ : I → ℤ) : Commute (tP ρ σ μ) (thetaL ρ σ D n) :=
  Commute.sum_right _ _ _ fun w _ => (tP_comm_of_shift (fun μ => ρ.toPre.fw_P (wd_mem (.refl w)) μ)
    (fun μ => eu_P (D.mem w) μ) μ).smul_right _

lemma kap_tP (μ : I → ℤ) : Commute (tP ρ σ μ) (kap ρ σ κ) :=
  Commute.sum_right _ _ _ fun ν _ => Commute.sum_right _ _ _ fun κ' _ => by
    refine Commute.smul_right (ext_tP ρ σ fun ν₁ κ₁ => ?_) _
    rw [tP_mul', mul_assoc, tP_mul']
    by_cases h : μ = ν₁ + κ₁
    · rw [if_pos h, Algebra.TensorProduct.tmul_mul_tmul, ρ.P_mul, σ.P_mul]
      by_cases h1 : ν = ν₁
      · by_cases h2 : κ' = κ₁
        · rw [h1, h2, if_pos h, Algebra.TensorProduct.tmul_mul_tmul, ρ.P_mul, σ.P_mul]
        · rw [if_neg h2, tmul_zero, ite_mul, zero_mul, Algebra.TensorProduct.tmul_mul_tmul, σ.P_mul,
            if_neg h2, tmul_zero, ite_self]
      · rw [if_neg h1, zero_tmul, ite_mul, zero_mul, Algebra.TensorProduct.tmul_mul_tmul, ρ.P_mul,
          if_neg h1, zero_tmul, ite_self]
    · rw [if_neg h, mul_zero, ite_mul, zero_mul, Algebra.TensorProduct.tmul_mul_tmul, ρ.P_mul, σ.P_mul]
      by_cases h1 : ν = ν₁
      · by_cases h2 : κ' = κ₁
        · rw [h1, h2, if_neg h]
        · rw [if_neg h2, tmul_zero, ite_self]
      · rw [if_neg h1, zero_tmul, ite_self]

/-- `R` preserves the total weight. -/
theorem rmat_P (N : ℕ) (μ : I → ℤ) : Commute (tP ρ σ μ) (rmat ρ σ D κ N) :=
  (Commute.sum_right _ _ _ fun n _ => thetaL_tP D n μ).mul_right (kap_tP κ μ)

/-! ### Invertibility -/

variable (ρ) (𝓔₂) in
/-- The span of the `F_x ⊗ y` with `x` in the span of the words of length `≥ k`. -/
def wF (k : ℕ) : Submodule A (𝓔₁ ⊗[A] 𝓔₂) :=
  Submodule.span A {t | ∃ n, k ≤ n ∧ ∃ x ∈ Len A I n, ∃ y : 𝓔₂, t = ρ.fw x ⊗ₜ y}

lemma fw_cat (x y : List I →₀ A) : ρ.fw (cat x y) = ρ.fw x * ρ.fw y := by
  suffices h : ρ.toPre.fw ∘ₗ cat.flip y = LinearMap.mulRight A (ρ.fw y) ∘ₗ ρ.toPre.fw from
    LinearMap.congr_fun h x
  refine hom_ext fun u => ?_
  rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.flip_apply, LinearMap.mulRight_apply]
  suffices h : ρ.toPre.fw ∘ₗ cat (wd A u) = LinearMap.mulLeft A (ρ.fw (wd A u)) ∘ₗ ρ.toPre.fw from
    LinearMap.congr_fun h y
  refine hom_ext fun v => ?_
  rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.mulLeft_apply, cat_wd, fw, QPre.fw_wd, QPre.fw_wd,
    QPre.fw_wd, List.map_append, List.prod_append]

lemma wF_mul {k l : ℕ} {s t : 𝓔₁ ⊗[A] 𝓔₂} (hs : s ∈ wF 𝓔₂ ρ k) (ht : t ∈ wF 𝓔₂ ρ l) :
    s * t ∈ wF 𝓔₂ ρ (k + l) := by
  refine Submodule.span_induction₂ (p := fun s t _ _ => s * t ∈ wF 𝓔₂ ρ (k + l)) ?_ ?_ ?_ ?_ ?_ ?_ ?_ hs ht
  · rintro _ _ ⟨m, hm, x, hx, y, rfl⟩ ⟨n, hn, x', hx', y', rfl⟩
    rw [Algebra.TensorProduct.tmul_mul_tmul, ← fw_cat]
    exact Submodule.subset_span ⟨m + n, by omega, _, cat_len hx hx', _, rfl⟩
  · intro t _; rw [zero_mul]; exact Submodule.zero_mem _
  · intro s _; rw [mul_zero]; exact Submodule.zero_mem _
  · intro x y z _ _ _ h1 h2; rw [add_mul]; exact Submodule.add_mem _ h1 h2
  · intro x y z _ _ _ h1 h2; rw [mul_add]; exact Submodule.add_mem _ h1 h2
  · intro r x y _ _ h; rw [smul_mul_assoc]; exact Submodule.smul_mem _ _ h
  · intro r x y _ _ h; rw [mul_smul_comm]; exact Submodule.smul_mem _ _ h

/-- `Θ − 1` is nilpotent. -/
theorem isNilpotent_theta (hN : ∀ n, N ≤ n → ∀ x ∈ Len A I n, ρ.fw x = 0) (n : ℕ) :
    IsNilpotent (theta ρ σ D (n + 1) - 1) := by
  have h1 : theta ρ σ D (n + 1) - 1 ∈ wF 𝓔₂ ρ 1 := by
    rw [theta, Finset.sum_range_succ', thetaL_zero, D.b_nil]
    have e : ρ.fw (wd A []) ⊗ₜ[A] σ.eu (wd A []) = 1 := by
      rw [fw, eu, QPre.fw_wd, QPre.fw_wd]; rfl
    rw [e, add_sub_cancel_right]
    refine Submodule.sum_mem _ fun m _ => Submodule.sum_mem _ fun w hw => Submodule.smul_mem _ _ ?_
    exact Submodule.subset_span ⟨m + 1, by omega, _, mem_words.mp hw ▸ wd_len w, _, rfl⟩
  have h2 : ∀ k, (theta ρ σ D (n + 1) - 1) ^ (k + 1) ∈ wF 𝓔₂ ρ (k + 1) := fun k => by
    induction k with
    | zero => rwa [zero_add, pow_one]
    | succ k ih => rw [pow_succ]; exact wF_mul ih h1
  have h3 : wF 𝓔₂ ρ (N + 1) = ⊥ := by
    rw [wF, Submodule.span_eq_bot]
    rintro _ ⟨m, hm, x, hx, y, rfl⟩
    rw [hN m (by omega) x hx, zero_tmul]
  exact ⟨N + 1, (Submodule.mem_bot A).mp (h3 ▸ h2 N)⟩

/-- **The R-matrix is invertible.** -/
theorem isUnit_rmat (hN : ∀ n, N ≤ n → ∀ x ∈ Len A I n, ρ.fw x = 0) (n : ℕ) :
    IsUnit (rmat ρ σ D κ (n + 1)) := by
  have h := (isNilpotent_theta (σ := σ) D hN n).isUnit_add_one
  rw [sub_add_cancel] at h
  exact h.mul (isUnit_kap ρ σ κ)

end QWt

end QuantumWeight

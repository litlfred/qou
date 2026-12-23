import MathlibExt.QuantumCasimir.RMatrix
import MathlibExt.QuantumCasimir.Tensor

/-!
# The coproduct rule of the R-matrix, and the Yang–Baxter equation, for every Cartan matrix

Let `R_{ρσ}` be the R-matrix of `MathlibExt/QuantumCasimir/RMatrix.lean` for the weight modules `ρ`, `σ`.

* `rmat_tensor_left`: `R_{ρ⊗σ,τ} = R₁₃ R₂₃`;
* `yang_baxter`: `R₁₂ R₁₃ R₂₃ = R₂₃ R₁₃ R₁₂`.

*Proof.* On a weight space, `Δ(F_x)` is the image of the coproduct `cp x` of words (`tens_fw`). The coproduct of the
canonical element (`DualSystem.sum_cp`) turns `∑_w Δ(F_w) ⊗ E'_{b_w}` into `∑_{u,v} F_u ⊗ F_v ⊗ E'_{b_u} E'_{b_v}`,
up to the powers of `q` that `κ⁻¹` produces when it passes `E'_{b_v}`. For the second statement, `R₁₂` turns
`Δ(F_x)` into `Δ^op(F_x)`, so it turns `R_{ρ⊗σ,τ} = R₁₃ R₂₃` into `R₂₃ R₁₃`. ∎

-- Ref: [lusztig1993introduction] Lusztig, "Introduction to Quantum Groups", §4.2, §32.2
-/

open TensorProduct

namespace QuantumWeight

open WordForm

variable {I : Type*} [DecidableEq I] [Fintype I] {A : Type*} [CommRing A] {q : Aˣ}
  {a : I → I → ℤ} {d : I → ℕ}

omit [DecidableEq I] [Fintype I] in
lemma WordForm.cat_mem {u v : List I} {x y : List I →₀ A} (hx : x ∈ G A u) (hy : y ∈ G A v) :
    cat x y ∈ G A (u ++ v) := by
  refine mem_of_words (cat.flip y) _ (fun u' hu => ?_) hx
  refine mem_of_words (cat (wd A u')) _ (fun v' hv => ?_) hy
  rw [cat_wd]
  exact wd_mem (hu.append hv)

omit [DecidableEq I] [Fintype I] in
lemma rt_append (u v : List I) : rt a (u ++ v) = rt a u + rt a v := by
  funext i; simp [rt]

/-- A double sum over a square that is supported below the diagonal. -/
lemma sum_square_eq {N : Type*} [AddCommMonoid N] (n : ℕ) (f : ℕ → ℕ → N) (hf : ∀ k l, n ≤ k + l → f k l = 0) :
    ∑ m ∈ Finset.range n, ∑ p ∈ Finset.antidiagonal m, f p.1 p.2 =
      ∑ k ∈ Finset.range n, ∑ l ∈ Finset.range n, f k l := by
  rw [← Finset.sum_product', Finset.sum_sigma']
  refine Finset.sum_bij_ne_zero (fun x _ _ => x.2) ?_ ?_ ?_ ?_
  · rintro ⟨m, k, l⟩ h _
    simp only [Finset.mem_sigma, Finset.mem_range, Finset.mem_antidiagonal, Finset.mem_product] at h ⊢
    omega
  · rintro ⟨m, k, l⟩ h _ ⟨m', k', l'⟩ h' _ he
    simp only [Finset.mem_sigma, Finset.mem_antidiagonal] at h h'
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
    obtain rfl : m = m' := by omega
    rfl
  · rintro ⟨k, l⟩ _ h
    have hkl : k + l < n := by
      by_contra hc
      exact h (hf k l (by omega))
    exact ⟨⟨k + l, k, l⟩, by simp [hkl], h, rfl⟩
  · intros; rfl

namespace QWt

variable {𝓔₁ 𝓔₂ 𝓔₃ : Type*} [Ring 𝓔₁] [Algebra A 𝓔₁] [Ring 𝓔₂] [Algebra A 𝓔₂] [Ring 𝓔₃] [Algebra A 𝓔₃]

/-- The tensor product of two weight modules, in the tensor product of the algebras. -/
def tensR (ρ : QWt q a d 𝓔₁) (σ : QWt q a d 𝓔₂) (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i)
    (hT : TensorSerre ρ σ) : QWt q a d (𝓔₁ ⊗[A] 𝓔₂) :=
  { ρ.tensorPre σ hs with
    serre_E := fun i j hij => (hT i j hij).1
    serre_F := fun i j hij => (hT i j hij).2 }

variable (ρ : QWt q a d 𝓔₁) (σ : QWt q a d 𝓔₂) (τ : QWt q a d 𝓔₃) (D : DualSystem (bichar q a d))
  (κ : WeightPairing q a d)

/-! ### `Δ(F_x)` on a weight space -/

variable (q d) in
/-- `∏_{j ∈ w} q_j^{−μ_j}`. -/
def gw (μ : I → ℤ) : List I → A
  | [] => 1
  | j :: w => qi q d j (-μ j) * gw μ w

omit [DecidableEq I] [Fintype I] in
lemma gw_perm (μ : I → ℤ) {u w : List I} (h : u.Perm w) : gw (A := A) q d μ u = gw q d μ w := by
  induction h with
  | nil => rfl
  | cons j h ih => rw [gw, gw, ih]
  | swap i j w => simp only [gw]; ring
  | trans _ _ h1 h2 => exact h1.trans h2

/-- `x ⊗ y ↦ F_x P_μ ⊗ F_{g y} P_ν`. -/
noncomputable def tFF (μ ν : I → ℤ) : (List I →₀ A) ⊗[A] (List I →₀ A) →ₗ[A] 𝓔₁ ⊗[A] 𝓔₂ :=
  TensorProduct.map (LinearMap.mulRight A (ρ.P μ) ∘ₗ ρ.toPre.fw)
    (LinearMap.mulRight A (σ.P ν) ∘ₗ σ.toPre.fw ∘ₗ diag (gw q d μ))

lemma tFF_tmul (μ ν : I → ℤ) (x y : List I →₀ A) : tFF ρ σ μ ν (x ⊗ₜ y) =
    (ρ.fw x * ρ.P μ) ⊗ₜ (σ.fw (diag (gw q d μ) y) * σ.P ν) := rfl

variable (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) (hT : TensorSerre ρ σ)

/-- **`Δ(F_x)` on a weight space is given by the coproduct of `x`.** -/
theorem tens_fw (μ ν : I → ℤ) (x : List I →₀ A) :
    (ρ.tensR σ hs hT).fw x * (ρ.P μ ⊗ₜ σ.P ν) = tFF ρ σ μ ν (cp (bichar q a d) x) := by
  suffices h : LinearMap.mulRight A (ρ.P μ ⊗ₜ[A] σ.P ν) ∘ₗ (ρ.tensR σ hs hT).toPre.fw =
      tFF ρ σ μ ν ∘ₗ cp (bichar q a d) from LinearMap.congr_fun h x
  refine hom_ext fun w => ?_
  rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.mulRight_apply]
  induction w with
  | nil =>
    rw [cp_wd, cpW, tFF_tmul, diag_wd, gw, one_smul, fw, fw, QPre.fw_wd, QPre.fw_wd, QPre.fw_wd]
    simp
  | cons j w ih =>
    rw [← cons_wd, QPre.fw_cons, mul_assoc, ih, cp_cons, map_add]
    change tF ρ σ j * _ = _
    generalize cp (bichar q a d) (wd A w) = t
    suffices h : LinearMap.mulLeft A (tF ρ σ j) ∘ₗ tFF ρ σ μ ν =
        tFF ρ σ μ ν ∘ₗ TensorProduct.map (cons j) LinearMap.id +
          tFF ρ σ μ ν ∘ₗ TensorProduct.map (chiD (bichar q a d) j) (cons j) from LinearMap.congr_fun h t
    refine TensorProduct.ext (hom_ext fun u => hom_ext fun v => ?_)
    change tF ρ σ j * tFF ρ σ μ ν (wd A u ⊗ₜ wd A v) = tFF ρ σ μ ν (cons j (wd A u) ⊗ₜ wd A v) +
      tFF ρ σ μ ν (chiD (bichar q a d) j (wd A u) ⊗ₜ cons j (wd A v))
    have h1 : ∀ x, ρ.fw (cons j x) = ρ.F j * ρ.fw x := ρ.toPre.fw_cons j
    have h2 : ∀ x, σ.fw (cons j x) = σ.F j * σ.fw x := σ.toPre.fw_cons j
    have h3 : ∀ (c : A) x, ρ.fw (c • x) = c • ρ.fw x := fun c x => map_smul _ _ _
    have h4 : ∀ (c : A) x, σ.fw (c • x) = c • σ.fw x := fun c x => map_smul _ _ _
    rw [tFF_tmul, tFF_tmul, tFF_tmul, h1, chiD_wd, cons_wd, diag_wd, diag_wd, ← cons_wd, tF, add_mul,
      Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_assoc (ρ.F j),
      ρ.Kz_fw j (-1) (wd_mem (.refl u)), h3, h4, h4, h2, gw]
    congr 1
    rw [smul_mul_assoc, smul_mul_assoc, smul_mul_assoc, mul_smul_comm, mul_assoc (σ.F j)]
    simp only [← smul_tmul', tmul_smul, smul_smul]
    congr 1
    rw [QPre.chi_bichar, show -1 * (μ j - rt a u j) = -μ j + rt a u j by ring, qi_add]
    simp only [qi]; ring

/-! ### The coproduct rule -/

/-- `R₁₂` in `(𝓔₁ ⊗ 𝓔₂) ⊗ 𝓔₃`. -/
noncomputable def e12 : 𝓔₁ ⊗[A] 𝓔₂ →ₐ[A] (𝓔₁ ⊗[A] 𝓔₂) ⊗[A] 𝓔₃ := Algebra.TensorProduct.includeLeft

/-- `R₁₃` in `(𝓔₁ ⊗ 𝓔₂) ⊗ 𝓔₃`. -/
noncomputable def e13 : 𝓔₁ ⊗[A] 𝓔₃ →ₐ[A] (𝓔₁ ⊗[A] 𝓔₂) ⊗[A] 𝓔₃ :=
  Algebra.TensorProduct.map Algebra.TensorProduct.includeLeft (AlgHom.id A 𝓔₃)

/-- `R₂₃` in `(𝓔₁ ⊗ 𝓔₂) ⊗ 𝓔₃`. -/
noncomputable def e23 : 𝓔₂ ⊗[A] 𝓔₃ →ₐ[A] (𝓔₁ ⊗[A] 𝓔₂) ⊗[A] 𝓔₃ :=
  Algebra.TensorProduct.map Algebra.TensorProduct.includeRight (AlgHom.id A 𝓔₃)

lemma e13_tmul (x : 𝓔₁) (z : 𝓔₃) : e13 (𝓔₂ := 𝓔₂) (x ⊗ₜ[A] z) = (x ⊗ₜ 1) ⊗ₜ z := rfl

lemma e23_tmul (y : 𝓔₂) (z : 𝓔₃) : e23 (𝓔₁ := 𝓔₁) (y ⊗ₜ[A] z) = (1 ⊗ₜ y) ⊗ₜ z := rfl

variable {ρ σ τ}

lemma ext_three {x y : (𝓔₁ ⊗[A] 𝓔₂) ⊗[A] 𝓔₃}
    (h : ∀ μ ν l, x * ((ρ.P μ ⊗ₜ σ.P ν) ⊗ₜ τ.P l) = y * ((ρ.P μ ⊗ₜ σ.P ν) ⊗ₜ τ.P l)) : x = y := by
  have h1 : (1 : (𝓔₁ ⊗[A] 𝓔₂) ⊗[A] 𝓔₃) =
      ∑ μ ∈ ρ.S, ∑ ν ∈ σ.S, ∑ l ∈ τ.S, (ρ.P μ ⊗ₜ σ.P ν) ⊗ₜ τ.P l := by
    simp_rw [← TensorProduct.tmul_sum, ← TensorProduct.sum_tmul, ← TensorProduct.tmul_sum,
      ← TensorProduct.sum_tmul]
    rw [ρ.P_sum, σ.P_sum, τ.P_sum]; rfl
  rw [← mul_one x, ← mul_one y, h1]
  simp only [Finset.mul_sum]
  exact Finset.sum_congr rfl fun μ _ => Finset.sum_congr rfl fun ν _ => Finset.sum_congr rfl fun l _ => h μ ν l

omit [DecidableEq I] [Fintype I] in
/-- `κ(μ, ν + β)⁻¹ = κ(μ, ν)⁻¹ ∏ q_j^{−μ_j}`. -/
lemma kappa_add_rt (μ ν : I → ℤ) (w : List I) :
    (((κ.κ μ (ν + rt a w))⁻¹ : Aˣ) : A) = (((κ.κ μ ν)⁻¹ : Aˣ) : A) * gw q d μ w := by
  induction w with
  | nil => simp [gw]
  | cons j w ih =>
    rw [rt_cons, add_left_comm, κ.add_right, κ.root_right, mul_inv, Units.val_mul, ih, gw, qi, zpow_neg]
    ring

variable {N : ℕ} (hρ : ρ.toPre.Kills N) (hσ : σ.toPre.Kills N) (hτ : τ.toPre.flip.Kills N)

/-- `R_{στ}` on a weight space. -/
lemma rmat_apply (μ ν : I → ℤ) : rmat ρ σ D κ N * (ρ.P μ ⊗ₜ σ.P ν) = (((κ.κ μ ν)⁻¹ : Aˣ) : A) •
    ∑ n ∈ Finset.range N, ∑ w ∈ words I n, tw q d w • ((ρ.fw (wd A w) * ρ.P μ) ⊗ₜ[A] (σ.eu (D.b w) * σ.P ν)) := by
  rw [rmat, mul_assoc, kap_P, mul_smul_comm, theta, Finset.sum_mul]
  refine congrArg _ (Finset.sum_congr rfl fun n _ => ?_)
  rw [thetaL, Finset.sum_mul]
  exact Finset.sum_congr rfl fun w _ => by rw [smul_mul_assoc, Algebra.TensorProduct.tmul_mul_tmul]

lemma tensR_P_mul (μ ν : I → ℤ) : (ρ.tensR σ hs hT).P (μ + ν) * (ρ.P μ ⊗ₜ σ.P ν) = ρ.P μ ⊗ₜ σ.P ν :=
  (tP_mul' ρ σ (μ + ν) μ ν).trans (if_pos rfl)

include hρ hσ hτ in
/-- `R_{ρ⊗σ,τ}` on a weight space. -/
lemma rmat_tens_apply (μ ν l : I → ℤ) : rmat (ρ.tensR σ hs hT) τ D κ N * ((ρ.P μ ⊗ₜ σ.P ν) ⊗ₜ τ.P l) = (((κ.κ (μ + ν) l)⁻¹ : Aˣ) : A) •
    ∑ k ∈ Finset.range N, ∑ m ∈ Finset.range N, ∑ u ∈ words I k, ∑ v ∈ words I m,
      (tw q d u * tw q d v) • (tFF ρ σ μ ν (wd A u ⊗ₜ wd A v) ⊗ₜ[A] (τ.eu (D.b u) * τ.eu (D.b v) * τ.P l)) := by
  have e1 : (ρ.P μ ⊗ₜ[A] σ.P ν) ⊗ₜ[A] τ.P l = ((ρ.tensR σ hs hT).P (μ + ν) ⊗ₜ τ.P l) *
      ((ρ.P μ ⊗ₜ σ.P ν) ⊗ₜ 1) := by
    rw [Algebra.TensorProduct.tmul_mul_tmul, tensR_P_mul, mul_one]
  rw [e1, ← mul_assoc, rmat_apply, smul_mul_assoc]
  refine congrArg _ ?_
  let γ : (List I →₀ A) ⊗[A] (List I →₀ A) →ₗ[A] (List I →₀ A) →ₗ[A] (𝓔₁ ⊗[A] 𝓔₂) ⊗[A] 𝓔₃ :=
    (TensorProduct.mk A (𝓔₁ ⊗[A] 𝓔₂) 𝓔₃).compl₁₂ (tFF ρ σ μ ν)
      (LinearMap.mulRight A (τ.P l) ∘ₗ τ.toPre.flip.fw ∘ₗ diag (tw q d))
  have hγ : ∀ t z, γ t z = tFF ρ σ μ ν t ⊗ₜ (τ.eu (diag (tw q d) z) * τ.P l) := fun t z => rfl
  have hγb : ∀ t w, ∀ z ∈ G A w, γ t z = tw q d w • (tFF ρ σ μ ν t ⊗ₜ[A] (τ.eu z * τ.P l)) := fun t w z hz => by
    rw [hγ, diag_eq (fun u w h => tw_perm h) hz,
      show τ.eu (tw q d w • z) = tw q d w • τ.eu z from map_smul _ _ _, smul_mul_assoc, tmul_smul]
  have key := fun n => D.sum_cp (bichar_symm q hs) (γ := γ)
    (fun x hx y z => by rw [hγ, tFF_tmul, show ρ.fw x = 0 from hρ.rad x hx, zero_mul, zero_tmul, zero_tmul])
    (fun y hy x z => by
      have h0 : σ.fw (diag (gw q d μ) y) = 0 :=
        hσ.rad _ fun z => by rw [form_diag _ (fun u w h => gw_perm μ h), hy]
      rw [hγ, tFF_tmul, h0, zero_mul, tmul_zero, zero_tmul])
    (fun z hz t => by
      have h0 : τ.eu (diag (tw q d) z) = 0 :=
        hτ.rad _ fun y => by rw [form_diag _ (fun u w h => tw_perm h), hz]
      rw [hγ, h0, zero_mul, tmul_zero]) n
  have e2 : ∀ n, (∑ w ∈ words I n, tw q d w • (((ρ.tensR σ hs hT).fw (wd A w) * (ρ.tensR σ hs hT).P (μ + ν)) ⊗ₜ[A]
      (τ.eu (D.b w) * τ.P l))) * ((ρ.P μ ⊗ₜ σ.P ν) ⊗ₜ 1) =
        ∑ p ∈ Finset.antidiagonal n, ∑ u ∈ words I p.1, ∑ v ∈ words I p.2, (tw q d u * tw q d v) •
          (tFF ρ σ μ ν (wd A u ⊗ₜ wd A v) ⊗ₜ[A] (τ.eu (D.b u) * τ.eu (D.b v) * τ.P l)) := fun n => by
    rw [Finset.sum_mul]
    refine Eq.trans (Finset.sum_congr rfl fun w _ => ?_) ((key n).trans ?_)
    · rw [smul_mul_assoc, Algebra.TensorProduct.tmul_mul_tmul, mul_one, mul_assoc, tensR_P_mul, tens_fw,
        hγb _ w _ (D.mem w)]
    · refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun u _ => Finset.sum_congr rfl fun v _ => ?_
      rw [hγb _ (u ++ v) _ (cat_mem (D.mem u) (D.mem v)), tw_append]
      have h := fw_cat (ρ := τ.flip) (D.b u) (D.b v)
      change τ.eu _ = τ.eu _ * τ.eu _ at h
      rw [h]
  rw [Finset.sum_mul, Finset.sum_congr rfl fun n _ => e2 n]
  refine sum_square_eq N (fun k m => ∑ u ∈ words I k, ∑ v ∈ words I m, (tw q d u * tw q d v) •
    (tFF ρ σ μ ν (wd A u ⊗ₜ wd A v) ⊗ₜ[A] (τ.eu (D.b u) * τ.eu (D.b v) * τ.P l))) fun k m hkm => ?_
  refine Finset.sum_eq_zero fun u hu => Finset.sum_eq_zero fun v hv => ?_
  have h := fw_cat (ρ := τ.flip) (D.b u) (D.b v)
  change τ.eu _ = τ.eu _ * τ.eu _ at h
  have h0 : τ.eu (cat (D.b u) (D.b v)) = 0 := hτ.nil (k + m) hkm _ (cat_len (D.b_len hu) (D.b_len hv))
  rw [← h, h0, zero_mul, tmul_zero, smul_zero]

/-- `R₂₃` on a weight space. -/
lemma e23_rmat_apply (μ ν l : I → ℤ) : e23 (𝓔₁ := 𝓔₁) (rmat σ τ D κ N) * ((ρ.P μ ⊗ₜ σ.P ν) ⊗ₜ τ.P l) = (((κ.κ ν l)⁻¹ : Aˣ) : A) •
    ∑ m ∈ Finset.range N, ∑ v ∈ words I m, tw q d v •
      ((ρ.P μ ⊗ₜ (σ.fw (wd A v) * σ.P ν)) ⊗ₜ[A] (τ.eu (D.b v) * τ.P l)) := by
  have e1 : (ρ.P μ ⊗ₜ[A] σ.P ν) ⊗ₜ[A] τ.P l = e23 (σ.P ν ⊗ₜ τ.P l) * ((ρ.P μ ⊗ₜ 1) ⊗ₜ 1) := by
    rw [e23_tmul, Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one,
      mul_one]
  rw [e1, ← mul_assoc, ← map_mul, rmat_apply, map_smul, smul_mul_assoc]
  refine congrArg _ ?_
  rw [map_sum, Finset.sum_mul]
  refine Finset.sum_congr rfl fun m _ => ?_
  rw [map_sum, Finset.sum_mul]
  refine Finset.sum_congr rfl fun v _ => ?_
  rw [map_smul, smul_mul_assoc, e23_tmul, Algebra.TensorProduct.tmul_mul_tmul,
    Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one, mul_one]

/-- `R₁₃` after a term of `R₂₃`. -/
lemma e13_rmat_apply (μ ν l : I → ℤ) (v : List I) : e13 (𝓔₂ := 𝓔₂) (rmat ρ τ D κ N) *
    ((ρ.P μ ⊗ₜ (σ.fw (wd A v) * σ.P ν)) ⊗ₜ[A] (τ.eu (D.b v) * τ.P l)) =
      (((κ.κ μ l)⁻¹ : Aˣ) : A) • ∑ k ∈ Finset.range N, ∑ u ∈ words I k, tw q d u •
        (tFF ρ σ μ ν (wd A u ⊗ₜ wd A v) ⊗ₜ[A] (τ.eu (D.b u) * τ.eu (D.b v) * τ.P l)) := by
  have e1 : (ρ.P μ ⊗ₜ[A] (σ.fw (wd A v) * σ.P ν)) ⊗ₜ[A] (τ.eu (D.b v) * τ.P l) =
      e13 (ρ.P μ ⊗ₜ τ.P (l + rt a v)) * ((1 ⊗ₜ (σ.fw (wd A v) * σ.P ν)) ⊗ₜ τ.eu (D.b v)) := by
    rw [e13_tmul, Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one,
      eu_P (D.mem v)]
  rw [e1, ← mul_assoc, ← map_mul, rmat_apply, map_smul, smul_mul_assoc, kappa_add_rt, mul_smul]
  refine congrArg _ ?_
  rw [map_sum, Finset.sum_mul, Finset.smul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [map_sum, Finset.sum_mul, Finset.smul_sum]
  refine Finset.sum_congr rfl fun u _ => ?_
  rw [map_smul, smul_mul_assoc, e13_tmul, Algebra.TensorProduct.tmul_mul_tmul,
    Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one, tFF_tmul, diag_wd,
      show σ.fw (gw q d μ v • wd A v) = gw q d μ v • σ.fw (wd A v) from map_smul _ _ _, smul_mul_assoc,
    tmul_smul, ← smul_tmul', smul_comm, mul_assoc (τ.eu (D.b u)), mul_assoc (τ.eu (D.b u)), eu_P (D.mem v)]

include hρ hσ hτ in
/-- **`R_{ρ⊗σ,τ} = R₁₃ R₂₃`.** -/
theorem rmat_tensor_left : rmat (ρ.tensR σ hs hT) τ D κ N =
    e13 (rmat ρ τ D κ N) * e23 (rmat σ τ D κ N) := by
  refine ext_three (ρ := ρ) (σ := σ) (τ := τ) fun μ ν l => ?_
  rw [rmat_tens_apply D κ hs hT hρ hσ hτ, mul_assoc, e23_rmat_apply, mul_smul_comm, Finset.mul_sum, κ.add_left, mul_inv, Units.val_mul, mul_smul, smul_comm]
  refine congrArg _ ?_
  have e3 : ∀ m ∈ Finset.range N, e13 (𝓔₂ := 𝓔₂) (rmat ρ τ D κ N) * (∑ v ∈ words I m, tw q d v •
      ((ρ.P μ ⊗ₜ (σ.fw (wd A v) * σ.P ν)) ⊗ₜ[A] (τ.eu (D.b v) * τ.P l))) = (((κ.κ μ l)⁻¹ : Aˣ) : A) •
        ∑ k ∈ Finset.range N, ∑ u ∈ words I k, ∑ v ∈ words I m, (tw q d u * tw q d v) •
          (tFF ρ σ μ ν (wd A u ⊗ₜ wd A v) ⊗ₜ[A] (τ.eu (D.b u) * τ.eu (D.b v) * τ.P l)) := fun m _ => by
    rw [Finset.mul_sum]
    have e4 : ∀ v ∈ words I m, e13 (𝓔₂ := 𝓔₂) (rmat ρ τ D κ N) * (tw q d v •
        ((ρ.P μ ⊗ₜ (σ.fw (wd A v) * σ.P ν)) ⊗ₜ[A] (τ.eu (D.b v) * τ.P l))) = (((κ.κ μ l)⁻¹ : Aˣ) : A) •
          ∑ k ∈ Finset.range N, ∑ u ∈ words I k, (tw q d u * tw q d v) •
            (tFF ρ σ μ ν (wd A u ⊗ₜ wd A v) ⊗ₜ[A] (τ.eu (D.b u) * τ.eu (D.b v) * τ.P l)) := fun v _ => by
      rw [mul_smul_comm, e13_rmat_apply, smul_comm]
      refine congrArg _ ?_
      rw [Finset.smul_sum]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [Finset.smul_sum]
      exact Finset.sum_congr rfl fun u _ => by rw [smul_smul, mul_comm (tw q d v)]
    rw [Finset.sum_congr rfl e4, ← Finset.smul_sum, Finset.sum_comm]
    exact congrArg _ (Finset.sum_congr rfl fun k _ => Finset.sum_comm)
  rw [Finset.sum_congr rfl e3, ← Finset.smul_sum, Finset.sum_comm]

/-! ### The Yang–Baxter equation -/

/-- The exchange of the first two factors. -/
noncomputable def sw12 : (𝓔₂ ⊗[A] 𝓔₁) ⊗[A] 𝓔₃ →ₐ[A] (𝓔₁ ⊗[A] 𝓔₂) ⊗[A] 𝓔₃ :=
  Algebra.TensorProduct.map (Algebra.TensorProduct.comm A 𝓔₂ 𝓔₁).toAlgHom (AlgHom.id A 𝓔₃)

lemma sw12_tmul (x : 𝓔₂ ⊗[A] 𝓔₁) (z : 𝓔₃) :
    sw12 (x ⊗ₜ[A] z) = Algebra.TensorProduct.comm A 𝓔₂ 𝓔₁ x ⊗ₜ z := rfl

lemma sw12_e13 (x : 𝓔₂ ⊗[A] 𝓔₃) : sw12 (𝓔₁ := 𝓔₁) (e13 x) = e23 x := by
  suffices h : (sw12 (A := A) (𝓔₁ := 𝓔₁)).comp (e13 (𝓔₁ := 𝓔₂) (𝓔₃ := 𝓔₃)) = e23 from DFunLike.congr_fun h x
  ext y <;> rfl

lemma sw12_e23 (x : 𝓔₁ ⊗[A] 𝓔₃) : sw12 (𝓔₂ := 𝓔₂) (e23 x) = e13 x := by
  suffices h : (sw12 (A := A) (𝓔₂ := 𝓔₂)).comp (e23 (𝓔₂ := 𝓔₁) (𝓔₃ := 𝓔₃)) = e13 from DFunLike.congr_fun h x
  ext y <;> rfl

variable (hσ' : σ.toPre.flip.Kills N) (ha : ∀ i, a i i = 2)
  (hδ : ∀ i, IsUnit (dl (A := A) q d i)) (hT' : TensorSerre σ ρ)

include hρ hσ' hs ha hδ in
/-- `R` turns `Δ(F_x)` into `Δ^op(F_x)`. -/
lemma rmat_fw (x : List I →₀ A) : rmat ρ σ D κ N * (ρ.tensR σ hs hT).fw x =
    Algebra.TensorProduct.comm A 𝓔₂ 𝓔₁ ((σ.tensR ρ hs hT').fw x) * rmat ρ σ D κ N := by
  suffices h : LinearMap.mulLeft A (rmat ρ σ D κ N) ∘ₗ (ρ.tensR σ hs hT).toPre.fw =
      LinearMap.mulRight A (rmat ρ σ D κ N) ∘ₗ (Algebra.TensorProduct.comm A 𝓔₂ 𝓔₁).toLinearMap ∘ₗ
        (σ.tensR ρ hs hT').toPre.fw from LinearMap.congr_fun h x
  refine hom_ext fun w => ?_
  change rmat ρ σ D κ N * (ρ.tensR σ hs hT).toPre.fw (wd A w) =
    Algebra.TensorProduct.comm A 𝓔₂ 𝓔₁ ((σ.tensR ρ hs hT').toPre.fw (wd A w)) * rmat ρ σ D κ N
  induction w with
  | nil => simp [QPre.fw_wd]
  | cons j w ih =>
    rw [← cons_wd, QPre.fw_cons, QPre.fw_cons, ← mul_assoc]
    change rmat ρ σ D κ N * tF ρ σ j * _ = Algebra.TensorProduct.comm A 𝓔₂ 𝓔₁ (tF σ ρ j * _) * _
    rw [rmat_F D κ hρ hσ' hs ha hδ, mul_assoc, ih, map_mul, mul_assoc]

lemma kap_tens_apply (μ ν l : I → ℤ) : kap (ρ.tensR σ hs hT) τ κ * ((ρ.P μ ⊗ₜ σ.P ν) ⊗ₜ τ.P l) =
    (((κ.κ (μ + ν) l)⁻¹ : Aˣ) : A) • ((ρ.P μ ⊗ₜ σ.P ν) ⊗ₜ[A] τ.P l) := by
  have e1 : (ρ.P μ ⊗ₜ[A] σ.P ν) ⊗ₜ[A] τ.P l = ((ρ.tensR σ hs hT).P (μ + ν) ⊗ₜ τ.P l) *
      ((ρ.P μ ⊗ₜ σ.P ν) ⊗ₜ 1) := by
    rw [Algebra.TensorProduct.tmul_mul_tmul, tensR_P_mul, mul_one]
  rw [e1, ← mul_assoc, kap_P, smul_mul_assoc]

/-- `κ⁻¹` on `(M ⊗ N) ⊗ L` does not depend on the order of `M` and `N`. -/
lemma sw12_kap : sw12 (kap (σ.tensR ρ hs hT') τ κ) = kap (ρ.tensR σ hs hT) τ κ := by
  refine ext_three (ρ := ρ) (σ := σ) (τ := τ) fun μ ν l => ?_
  have h1 := congrArg sw12 (kap_tens_apply (ρ := σ) (σ := ρ) (τ := τ) κ hs hT' ν μ l)
  rw [map_mul, map_smul, sw12_tmul, Algebra.TensorProduct.comm_tmul] at h1
  rw [h1, kap_tens_apply, add_comm]

lemma e12_mul (x y : 𝓔₁ ⊗[A] 𝓔₂) (z : 𝓔₃) : e12 x * (y ⊗ₜ[A] z) = (x * y) ⊗ₜ z :=
  (Algebra.TensorProduct.tmul_mul_tmul x y 1 z).trans (by rw [one_mul])

lemma mul_e12 (x y : 𝓔₁ ⊗[A] 𝓔₂) (z : 𝓔₃) : (y ⊗ₜ[A] z) * e12 x = (y * x) ⊗ₜ z :=
  (Algebra.TensorProduct.tmul_mul_tmul y x z 1).trans (by rw [mul_one])

include hρ hσ' hs ha hδ in
lemma e12_thetaL (n : ℕ) : e12 (rmat ρ σ D κ N) * thetaL (ρ.tensR σ hs hT) τ D n =
    sw12 (thetaL (σ.tensR ρ hs hT') τ D n) * e12 (rmat ρ σ D κ N) := by
  rw [thetaL, thetaL, map_sum, Finset.mul_sum, Finset.sum_mul]
  refine Finset.sum_congr rfl fun w _ => ?_
  rw [map_smul, mul_smul_comm, smul_mul_assoc, sw12_tmul, e12_mul, mul_e12,
    rmat_fw D κ hs hT hρ hσ' ha hδ hT']

lemma e12_kap : Commute (e12 (rmat ρ σ D κ N)) (kap (ρ.tensR σ hs hT) τ κ) :=
  Commute.sum_right _ _ _ fun μ _ => Commute.sum_right _ _ _ fun ν _ => by
    refine Commute.smul_right ?_ _
    have h : rmat ρ σ D κ N * (ρ.tensR σ hs hT).P μ = (ρ.tensR σ hs hT).P μ * rmat ρ σ D κ N :=
      (rmat_P D κ N μ).eq.symm
    rw [Commute, SemiconjBy, e12_mul, mul_e12, h]

include hρ hσ' hs ha hδ in
/-- `R₁₂ R_{ρ⊗σ,τ} = R^{op}_{σ⊗ρ,τ} R₁₂`. -/
lemma e12_rmat_tens : e12 (rmat ρ σ D κ N) * rmat (ρ.tensR σ hs hT) τ D κ N =
    sw12 (rmat (σ.tensR ρ hs hT') τ D κ N) * e12 (rmat ρ σ D κ N) := by
  have h1 : e12 (rmat ρ σ D κ N) * theta (ρ.tensR σ hs hT) τ D N =
      sw12 (theta (σ.tensR ρ hs hT') τ D N) * e12 (rmat ρ σ D κ N) := by
    rw [theta, theta, map_sum, Finset.mul_sum, Finset.sum_mul]
    exact Finset.sum_congr rfl fun n _ => e12_thetaL D κ hs hT hρ hσ' ha hδ hT' n
  have h2 := e12_kap (τ := τ) (N := N) (ρ := ρ) (σ := σ) D κ hs hT
  rw [show rmat (ρ.tensR σ hs hT) τ D κ N = theta _ τ D N * kap _ τ κ from rfl,
    show rmat (σ.tensR ρ hs hT') τ D κ N = theta _ τ D N * kap _ τ κ from rfl, ← mul_assoc, h1, mul_assoc,
    h2.eq, ← mul_assoc, map_mul, sw12_kap (hT := hT)]

include hρ hσ hτ hσ' hs ha hδ hT hT' in
/-- **The Yang–Baxter equation** `R₁₂ R₁₃ R₂₃ = R₂₃ R₁₃ R₁₂`. -/
theorem yang_baxter : e12 (rmat ρ σ D κ N) * e13 (rmat ρ τ D κ N) * e23 (rmat σ τ D κ N) =
    e23 (rmat σ τ D κ N) * e13 (rmat ρ τ D κ N) * e12 (rmat ρ σ D κ N) := by
  rw [mul_assoc, ← rmat_tensor_left D κ hs hT hρ hσ hτ, e12_rmat_tens D κ hs hT hρ hσ' ha hδ hT',
    rmat_tensor_left D κ hs hT' hσ hρ hτ, map_mul, sw12_e13, sw12_e23]

end QWt

end QuantumWeight

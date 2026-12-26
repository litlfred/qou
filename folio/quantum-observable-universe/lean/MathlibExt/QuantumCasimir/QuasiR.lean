import MathlibExt.QuantumCasimir.Casimir
import MathlibExt.QuantumCasimir.LoweringVanish
import MathlibExt.QuantumCasimir.WordCoproduct

/-!
# The quasi-R-matrix for every Cartan matrix

Let `ρ`, `σ` be weight modules of the quantum group, in algebras `𝓔₁`, `𝓔₂`. With a dual system `w ↦ b_w` for
Lusztig's form and `δ_i = q_i − q_i⁻¹` put

  `Θ = ∑_w (∏_{j ∈ w} −δ_j) F_w ⊗ E'_{b_w} ∈ 𝓔₁ ⊗ 𝓔₂`,  `E'_{i_1 ⋯ i_r} = E_{i_1} ⋯ E_{i_r}`.

The sum is finite, because long words act by `0`.

**Theorem** (`theta_E`, `theta_F`).

  `(E_i ⊗ 1 + K_i ⊗ E_i) Θ = Θ (E_i ⊗ 1 + K_i⁻¹ ⊗ E_i)`,
  `(1 ⊗ F_i + F_i ⊗ K_i⁻¹) Θ = Θ (1 ⊗ F_i + F_i ⊗ K_i)`.

*Proof.* Commute `E_i` past `F_w` by `QPre.comm_fw`. This gives `F_{L_i w}` and `F_{R_i w}`. The adjoints of `L_i` and
`R_i` are multiplication by `i` on the left and on the right, so `DualSystem.sum_adjoint` turns the two sums into
sums with `E_i E'_{b_u}` and `E'_{b_u} E_i`. The relation for `F_i` is the one for `E_i` after exchange of `E` and `F`
and of the two factors, where the canonical element is the same (`DualSystem.sum_swap`). ∎

-- Ref: [lusztig1993introduction] Lusztig, "Introduction to Quantum Groups", Thm. 4.1.2
-/

open TensorProduct

namespace QuantumWeight

open WordForm

variable {I : Type*} [DecidableEq I] [Fintype I] {A : Type*} [CommRing A] {q : Aˣ}
  {a : I → I → ℤ} {d : I → ℕ}

/-- The radical of the form acts by `0` through the `F_i`, and so do the words of length `≥ N`. -/
structure QPre.Kills {𝓔 : Type*} [Ring 𝓔] [Algebra A 𝓔] (ρ : QPre q a d 𝓔) (N : ℕ) : Prop where
  rad : ∀ x, (∀ z, form (bichar q a d) x z = 0) → ρ.fw x = 0
  nil : ∀ n, N ≤ n → ∀ x ∈ Len A I n, ρ.fw x = 0

variable (q d) in
/-- `∏_{j ∈ w} −δ_j`. -/
def tw : List I → A
  | [] => 1
  | j :: w => -dl q d j * tw w

omit [DecidableEq I] [Fintype I] in
lemma tw_perm {u w : List I} (h : u.Perm w) : tw q d u = tw q d w := by
  induction h with
  | nil => rfl
  | cons j h ih => rw [tw, tw, ih]
  | swap i j w => rw [tw, tw, tw, tw]; ring
  | trans _ _ h1 h2 => exact h1.trans h2

omit [DecidableEq I] [Fintype I] in
lemma tw_append (u w : List I) : tw q d (u ++ w) = tw q d u * tw q d w := by
  induction u with
  | nil => rw [List.nil_append, tw, one_mul]
  | cons j u ih => rw [List.cons_append, tw, tw, ih, mul_assoc]

namespace QWt

section Flip

variable {𝓔 : Type*} [Ring 𝓔] [Algebra A 𝓔] (ρ : QWt q a d 𝓔)

/-- Exchange of `E_i` and `F_i` with `μ ↦ −μ`. -/
def flip : QWt q a d 𝓔 where
  E := ρ.F
  F := ρ.E
  S := ρ.toPre.flip.S
  P := ρ.toPre.flip.P
  P_mul := ρ.toPre.flip.P_mul
  P_sum := ρ.toPre.flip.P_sum
  E_P := ρ.toPre.flip.E_P
  F_P := ρ.toPre.flip.F_P
  EF := ρ.toPre.flip.EF
  serre_E := ρ.serre_F
  serre_F := ρ.serre_E

lemma flip_P (μ : I → ℤ) : ρ.flip.P μ = ρ.P (-μ) := rfl

lemma flip_Kz (i : I) (z : ℤ) : ρ.flip.Kz i z = ρ.Kz i (-z) :=
  ρ.flip.ext_right fun μ => by
    rw [Kz_P, flip_P, Kz_P, Pi.neg_apply, neg_mul_neg]

/-- `F_x`. -/
noncomputable abbrev fw (x : List I →₀ A) : 𝓔 := ρ.toPre.fw x

/-- `E'_x`: `E'_w = E_{i_1} ⋯ E_{i_r}`. -/
noncomputable abbrev eu (x : List I →₀ A) : 𝓔 := ρ.toPre.flip.fw x

lemma flip_fw (x : List I →₀ A) : ρ.flip.fw x = ρ.eu x := rfl

lemma flip_eu (x : List I →₀ A) : ρ.flip.eu x = ρ.fw x := rfl

/-- `K_i F_x P_μ = q_i^{μ_i − β_i} F_x P_μ` for `x` of weight `−β`. -/
lemma Kz_fw (i : I) (z : ℤ) {w : List I} {x : List I →₀ A} (hx : x ∈ G A w) (μ : I → ℤ) :
    ρ.Kz i z * (ρ.fw x * ρ.P μ) = qi q d i (z * (μ i - rt a w i)) • (ρ.fw x * ρ.P μ) := by
  have h : ρ.fw x * ρ.P μ = ρ.P (μ - rt a w) * ρ.fw x := ρ.toPre.fw_P hx μ
  rw [h, ← mul_assoc, Kz_P, smul_mul_assoc]
  rfl

end Flip

variable {𝓔₁ 𝓔₂ : Type*} [Ring 𝓔₁] [Algebra A 𝓔₁] [Ring 𝓔₂] [Algebra A 𝓔₂]
  (ρ : QWt q a d 𝓔₁) (σ : QWt q a d 𝓔₂) (D : DualSystem (bichar q a d))

/-- The part of `Θ` from words of length `n`. -/
noncomputable def thetaL (n : ℕ) : 𝓔₁ ⊗[A] 𝓔₂ :=
  ∑ w ∈ words I n, tw q d w • (ρ.fw (wd A w) ⊗ₜ[A] σ.eu (D.b w))

/-- **The quasi-R-matrix**, from words of length less than `N`. -/
noncomputable def theta (N : ℕ) : 𝓔₁ ⊗[A] 𝓔₂ := ∑ n ∈ Finset.range N, thetaL ρ σ D n

/-- The bilinear map `(x, y) ↦ F_{f x} X ⊗ E'_y`, for a function `f` of the class of a word. -/
noncomputable def bilT (f : List I → A) (X : 𝓔₁) :
    (List I →₀ A) →ₗ[A] (List I →₀ A) →ₗ[A] 𝓔₁ ⊗[A] 𝓔₂ :=
  (TensorProduct.mk A 𝓔₁ 𝓔₂).compl₁₂ (LinearMap.mulRight A X ∘ₗ ρ.toPre.fw ∘ₗ diag f) σ.toPre.flip.fw

lemma bilT_apply (f : List I → A) (X : 𝓔₁) (x y : List I →₀ A) :
    bilT ρ σ f X x y = (ρ.fw (diag f x) * X) ⊗ₜ σ.eu y := rfl

variable {ρ σ}
variable (hF : ∀ x, (∀ z, form (bichar q a d) x z = 0) → ρ.fw x = 0)
  (hE : ∀ x, (∀ z, form (bichar q a d) x z = 0) → σ.eu x = 0)

include hF in
omit hE in
lemma bilT_left {f : List I → A} (hf : ∀ u w, u.Perm w → f u = f w) (X : 𝓔₁) (x : List I →₀ A)
    (hx : ∀ z, form (bichar q a d) x z = 0) (y : List I →₀ A) : bilT ρ σ f X x y = 0 := by
  rw [bilT_apply, hF _ fun z => by rw [form_diag _ hf, hx], zero_mul, zero_tmul]

include hE in
omit hF in
lemma bilT_right (f : List I → A) (X : 𝓔₁) (y : List I →₀ A)
    (hy : ∀ z, form (bichar q a d) y z = 0) (x : List I →₀ A) : bilT ρ σ f X x y = 0 := by
  rw [bilT_apply, hE _ hy, tmul_zero]

lemma thetaL_P (n : ℕ) (μ : I → ℤ) : thetaL ρ σ D n * (ρ.P μ ⊗ₜ 1) =
    ∑ w ∈ words I n, tw q d w • ((ρ.fw (wd A w) * ρ.P μ) ⊗ₜ[A] σ.eu (D.b w)) := by
  rw [thetaL, Finset.sum_mul]
  exact Finset.sum_congr rfl fun w _ => by
    rw [smul_mul_assoc, Algebra.TensorProduct.tmul_mul_tmul, mul_one]

lemma ext_left {x y : 𝓔₁ ⊗[A] 𝓔₂} (h : ∀ μ, x * (ρ.P μ ⊗ₜ 1) = y * (ρ.P μ ⊗ₜ 1)) : x = y := by
  have h1 : (1 : 𝓔₁ ⊗[A] 𝓔₂) = ∑ μ ∈ ρ.S, ρ.P μ ⊗ₜ 1 := by
    rw [← TensorProduct.sum_tmul, ρ.P_sum]; rfl
  rw [← mul_one x, ← mul_one y, h1, Finset.mul_sum, Finset.mul_sum]
  exact Finset.sum_congr rfl fun μ _ => h μ

variable (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) (ha : ∀ i, a i i = 2)
include hs hF hE

/-- The sum over `F_{L_i w}`. -/
lemma sumT_lD (i : I) (n : ℕ) (μ : I → ℤ) :
    ∑ w ∈ words I (n + 1), (tw q d w * qi q d i (μ i + 2 - rt a w i)) •
        ((ρ.fw (lD (bichar q a d) i (wd A w)) * ρ.P μ) ⊗ₜ[A] σ.eu (D.b w)) =
      -(dl q d i • ∑ u ∈ words I n, (tw q d u * qi q d i (μ i + 2 - rt a (i :: u) i)) •
        ((ρ.fw (wd A u) * ρ.P μ) ⊗ₜ[A] (σ.E i * σ.eu (D.b u)))) := by
  let f : List I → A := fun u => tw q d (i :: u) * qi q d i (μ i + 2 - rt a (i :: u) i)
  have hf : ∀ u w : List I, u.Perm w → f u = f w := fun u w h => by
    simp only [f, tw_perm (h.cons i), rt_perm a (h.cons i)]
  have h := D.sum_adjoint (bichar_symm q hs) (T := lD (bichar q a d) i) (T' := cons i)
    (β := bilT ρ σ f (ρ.P μ)) (bilT_left hF hf _) (bilT_right hE _ _)
    (m := n + 1) (n := n) (fun x hx => lD_len i hx) (fun x hx => cons_len i hx)
    (fun x y => (form_cons_right _ (bichar_symm q hs) i x y).symm)
  refine Eq.trans (Finset.sum_congr rfl fun w _ => ?_) (h.trans ?_)
  · rw [bilT_apply]
    by_cases hi : i ∈ w
    · have h1 := List.perm_cons_erase hi
      rw [diag_eq hf (lD_mem _ (wd_mem h1)), fw, fw, map_smul, smul_mul_assoc, ← smul_tmul']
      simp only [f, tw_perm h1, rt_perm a h1]
    · rw [lD_eq_zero _ hi (wd_mem (.refl w))]; simp
  · rw [Finset.smul_sum, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun u _ => ?_
    rw [bilT_apply, diag_wd, fw, map_smul, eu, QPre.fw_cons, smul_mul_assoc, ← smul_tmul', smul_smul,
      ← neg_smul]
    simp only [f, tw]
    rw [neg_mul, neg_mul, mul_assoc]
    rfl

/-- The sum over `F_{R_i w}`. -/
lemma sumT_rD (i : I) (n : ℕ) (μ : I → ℤ) :
    ∑ w ∈ words I (n + 1), tw q d w •
        ((ρ.fw (rD (bichar q a d) i (wd A w)) * ρ.P μ) ⊗ₜ[A] σ.eu (D.b w)) =
      -(dl q d i • ∑ u ∈ words I n, tw q d u •
        ((ρ.fw (wd A u) * ρ.P μ) ⊗ₜ[A] (σ.eu (D.b u) * σ.E i))) := by
  let f : List I → A := fun u => tw q d (i :: u)
  have hf : ∀ u w : List I, u.Perm w → f u = f w := fun u w h => tw_perm (h.cons i)
  have h := D.sum_adjoint (bichar_symm q hs) (T := rD (bichar q a d) i) (T' := snoc i)
    (β := bilT ρ σ f (ρ.P μ)) (bilT_left hF hf _) (bilT_right hE _ _)
    (m := n + 1) (n := n) (fun x hx => rD_len i hx) (fun x hx => snoc_len i hx)
    (fun x y => (form_snoc_right _ (bichar_symm q hs) i x y).symm)
  refine Eq.trans (Finset.sum_congr rfl fun w _ => ?_) (h.trans ?_)
  · rw [bilT_apply]
    by_cases hi : i ∈ w
    · have h1 := List.perm_cons_erase hi
      rw [diag_eq hf (rD_mem _ (wd_mem h1)), fw, fw, map_smul, smul_mul_assoc, ← smul_tmul']
      simp only [f, tw_perm h1]
    · rw [rD_eq_zero _ hi (wd_mem (.refl w))]; simp
  · rw [Finset.smul_sum, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun u _ => ?_
    rw [bilT_apply, diag_wd, fw, map_smul, eu, QPre.fw_snoc, smul_mul_assoc, ← smul_tmul', smul_smul,
      ← neg_smul]
    simp only [f, tw]
    rw [neg_mul]
    rfl

include ha in
/-- `E_i ⊗ 1` passes one layer. -/
lemma thetaL_E (hδ : ∀ i, IsUnit (dl (A := A) q d i)) (i : I) (n : ℕ) :
    (ρ.E i ⊗ₜ 1) * thetaL ρ σ D (n + 1) - thetaL ρ σ D (n + 1) * (ρ.E i ⊗ₜ 1) =
      thetaL ρ σ D n * (ρ.Kz i (-1) ⊗ₜ σ.E i) - (ρ.Kz i 1 ⊗ₜ σ.E i) * thetaL ρ σ D n := by
  refine ext_left (ρ := ρ) fun μ => (hδ i).smul_left_cancel.mp ?_
  have h1 := sumT_lD D hF hE hs i n μ
  have h2 := sumT_rD D hF hE hs i n μ
  have e1 : dl q d i • (((ρ.E i ⊗ₜ 1) * thetaL ρ σ D (n + 1) - thetaL ρ σ D (n + 1) * (ρ.E i ⊗ₜ 1)) *
      (ρ.P μ ⊗ₜ 1)) = (∑ w ∈ words I (n + 1), (tw q d w * qi q d i (μ i + 2 - rt a w i)) •
        ((ρ.fw (lD (bichar q a d) i (wd A w)) * ρ.P μ) ⊗ₜ[A] σ.eu (D.b w))) -
      qi q d i (-μ i) • ∑ w ∈ words I (n + 1), tw q d w •
        ((ρ.fw (rD (bichar q a d) i (wd A w)) * ρ.P μ) ⊗ₜ[A] σ.eu (D.b w)) := by
    rw [thetaL, Finset.mul_sum, Finset.sum_mul, ← Finset.sum_sub_distrib, Finset.sum_mul, Finset.smul_sum,
      Finset.smul_sum, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun w _ => ?_
    have h3 : dl q d i • ((ρ.E i * ρ.fw (wd A w) - ρ.fw (wd A w) * ρ.E i) * ρ.P μ) =
        (qi q d i (μ i + 2 - rt a w i) • ρ.fw (lD (bichar q a d) i (wd A w)) -
          qi q d i (-μ i) • ρ.fw (rD (bichar q a d) i (wd A w))) * ρ.P μ :=
      ρ.toPre.comm_fw ha i (wd_mem (.refl w)) μ
    rw [mul_smul_comm, smul_mul_assoc, ← smul_sub, smul_mul_assoc, Algebra.TensorProduct.tmul_mul_tmul,
      Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one, ← sub_tmul,
      Algebra.TensorProduct.tmul_mul_tmul, mul_one, smul_comm, smul_tmul', h3, sub_mul, smul_mul_assoc,
      smul_mul_assoc, sub_tmul, ← smul_tmul', ← smul_tmul', smul_sub, smul_smul, smul_smul, smul_smul,
      mul_comm (tw q d w) (qi q d i (-μ i))]
  have e2 : (thetaL ρ σ D n * (ρ.Kz i (-1) ⊗ₜ σ.E i)) * (ρ.P μ ⊗ₜ 1) = qi q d i (-μ i) •
      ∑ u ∈ words I n, tw q d u • ((ρ.fw (wd A u) * ρ.P μ) ⊗ₜ[A] (σ.eu (D.b u) * σ.E i)) := by
    rw [mul_assoc, Algebra.TensorProduct.tmul_mul_tmul, mul_one, Kz_P, ← smul_tmul', mul_smul_comm,
      neg_one_mul, thetaL, Finset.sum_mul]
    refine congrArg _ (Finset.sum_congr rfl fun u _ => ?_)
    rw [smul_mul_assoc, Algebra.TensorProduct.tmul_mul_tmul]
  have e3 : ((ρ.Kz i 1 ⊗ₜ σ.E i) * thetaL ρ σ D n) * (ρ.P μ ⊗ₜ 1) =
      ∑ u ∈ words I n, (tw q d u * qi q d i (μ i + 2 - rt a (i :: u) i)) •
        ((ρ.fw (wd A u) * ρ.P μ) ⊗ₜ[A] (σ.E i * σ.eu (D.b u))) := by
    rw [mul_assoc, thetaL_P, Finset.mul_sum]
    refine Finset.sum_congr rfl fun u _ => ?_
    rw [mul_smul_comm, Algebra.TensorProduct.tmul_mul_tmul, ρ.Kz_fw i 1 (wd_mem (.refl u)), ← smul_tmul',
      smul_smul, rt_cons, Pi.add_apply, root, ha, one_mul,
      show μ i + 2 - (2 + rt a u i) = μ i - rt a u i by ring]
  rw [e1, h1, h2, sub_mul, e2, e3, smul_sub, smul_neg, sub_neg_eq_add, smul_comm (qi q d i (-μ i))]
  abel

omit hs hF hE in
lemma thetaL_zero : thetaL ρ σ D 0 = ρ.fw (wd A []) ⊗ₜ σ.eu (D.b []) := by
  have hw : words I 0 = {[]} := by ext w; simp [List.length_eq_zero_iff]
  rw [thetaL, hw, Finset.sum_singleton, tw, one_smul]

include ha in
/-- **`(E_i ⊗ 1 + K_i ⊗ E_i) Θ = Θ (E_i ⊗ 1 + K_i⁻¹ ⊗ E_i)`.** -/
theorem theta_E (hδ : ∀ i, IsUnit (dl (A := A) q d i)) {N : ℕ} (hN : ∀ n, N ≤ n → ∀ x ∈ Len A I n, σ.eu x = 0)
    (i : I) : (ρ.E i ⊗ₜ 1 + ρ.Kz i 1 ⊗ₜ σ.E i) * theta ρ σ D N =
      theta ρ σ D N * (ρ.E i ⊗ₜ 1 + ρ.Kz i (-1) ⊗ₜ σ.E i) := by
  have key : ∀ n, (ρ.E i ⊗ₜ 1) * theta ρ σ D (n + 1) - theta ρ σ D (n + 1) * (ρ.E i ⊗ₜ 1) =
      theta ρ σ D n * (ρ.Kz i (-1) ⊗ₜ σ.E i) - (ρ.Kz i 1 ⊗ₜ σ.E i) * theta ρ σ D n := by
    intro n
    induction n with
    | zero =>
      simp only [theta, Finset.sum_range_succ, Finset.sum_range_zero, zero_add, zero_mul, mul_zero, sub_zero]
      rw [thetaL_zero, Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul]
      simp [QPre.fw_wd]
    | succ n ih =>
      have h := thetaL_E D hF hE hs ha hδ i n
      rw [theta, Finset.sum_range_succ, ← theta, mul_add, add_mul, add_sub_add_comm, ih, h]
      conv_rhs => rw [theta, Finset.sum_range_succ, ← theta, mul_add, add_mul]
      abel
  cases N with
  | zero => simp [theta]
  | succ n =>
    have hb : ∀ w ∈ words I n, D.b w ∈ Len A I n := fun w hw => D.b_len hw
    have h1 : thetaL ρ σ D n * (ρ.Kz i (-1) ⊗ₜ σ.E i) = 0 := by
      rw [thetaL, Finset.sum_mul]
      refine Finset.sum_eq_zero fun w hw => ?_
      have h : σ.eu (D.b w) * σ.E i = 0 :=
        (σ.toPre.flip.fw_snoc i _).symm.trans (hN (n + 1) le_rfl _ (snoc_len i (hb w hw)))
      rw [smul_mul_assoc, Algebra.TensorProduct.tmul_mul_tmul, h, tmul_zero, smul_zero]
    have h2 : (ρ.Kz i 1 ⊗ₜ σ.E i) * thetaL ρ σ D n = 0 := by
      rw [thetaL, Finset.mul_sum]
      refine Finset.sum_eq_zero fun w hw => ?_
      have h : σ.E i * σ.eu (D.b w) = 0 :=
        (σ.toPre.flip.fw_cons i _).symm.trans (hN (n + 1) le_rfl _ (cons_len i (hb w hw)))
      rw [mul_smul_comm, Algebra.TensorProduct.tmul_mul_tmul, h, tmul_zero, smul_zero]
    have h3 := key n
    have h4 : theta ρ σ D (n + 1) = theta ρ σ D n + thetaL ρ σ D n := Finset.sum_range_succ _ _
    rw [add_mul, mul_add, ← sub_eq_zero, add_sub_add_comm, h3, h4, mul_add, add_mul, h1, h2]
    abel

/-! ### The relation for `F_i` -/

/-- `Θ` is the same after exchange of `E` and `F` and of the factors. -/
lemma comm_thetaL (n : ℕ) : Algebra.TensorProduct.comm A 𝓔₂ 𝓔₁ (thetaL σ.flip ρ.flip D n) =
    thetaL ρ σ D n := by
  have h := D.sum_swap (bichar_symm q hs) (β := bilT ρ σ (tw q d) 1)
    (bilT_left hF (fun u w h => tw_perm h) _) (bilT_right hE _ _) n
  rw [thetaL, thetaL, map_sum]
  refine Eq.trans (Finset.sum_congr rfl fun w _ => ?_) (h.trans (Finset.sum_congr rfl fun w _ => ?_))
  · rw [bilT_apply, map_smul, Algebra.TensorProduct.comm_tmul, diag_eq (fun u w h => tw_perm h) (D.mem w),
      mul_one, show ρ.fw (tw q d w • D.b w) = tw q d w • ρ.fw (D.b w) from map_smul _ _ _, ← smul_tmul']
    rfl
  · rw [bilT_apply, diag_wd, mul_one, fw, map_smul, ← smul_tmul']

lemma comm_theta (N : ℕ) : Algebra.TensorProduct.comm A 𝓔₂ 𝓔₁ (theta σ.flip ρ.flip D N) =
    theta ρ σ D N := by
  rw [theta, theta, map_sum]
  exact Finset.sum_congr rfl fun n _ => comm_thetaL D hF hE hs n

include ha in
/-- **`(1 ⊗ F_i + F_i ⊗ K_i⁻¹) Θ = Θ (1 ⊗ F_i + F_i ⊗ K_i)`.** -/
theorem theta_F (hδ : ∀ i, IsUnit (dl (A := A) q d i)) {N : ℕ} (hN : ∀ n, N ≤ n → ∀ x ∈ Len A I n, ρ.fw x = 0)
    (i : I) : (1 ⊗ₜ σ.F i + ρ.F i ⊗ₜ σ.Kz i (-1)) * theta ρ σ D N =
      theta ρ σ D N * (1 ⊗ₜ σ.F i + ρ.F i ⊗ₜ σ.Kz i 1) := by
  have h := congrArg (Algebra.TensorProduct.comm A 𝓔₂ 𝓔₁)
    (theta_E (ρ := σ.flip) (σ := ρ.flip) D hE hF hs ha hδ (N := N) hN i)
  rw [map_mul, map_mul, map_add, map_add, comm_theta D hF hE hs, Algebra.TensorProduct.comm_tmul,
    Algebra.TensorProduct.comm_tmul, Algebra.TensorProduct.comm_tmul, flip_Kz, flip_Kz, neg_neg] at h
  exact h

end QWt

end QuantumWeight

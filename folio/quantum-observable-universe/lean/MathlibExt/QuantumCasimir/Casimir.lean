import MathlibExt.QuantumCasimir.PreModule

/-!
# The quantum Casimir element

Let `w ↦ b_w` be a dual system for Lusztig's form (`DualSystem`), and let `𝓔` be a weight module of
the quantum group in which the radical of the form acts by `0` and words of length `≥ N` in the `E_i`
act by `0`. With `δ_i = q_i − q_i⁻¹` put

  `Ω P_μ = ∑_w c_μ(w) F_w E_{b_w} P_μ`,
  `c_μ(∅) = 1`,  `c_μ(j w) = c_μ(w) δ_j q_j^{μ_j + β_j + 2}`  for `w` of weight `β`.

In Lusztig's notation `c_μ(w) = (∏_{j ∈ w} δ_j) q^{(μ, β) + (β, β)/2 + (ρ, β)}`.

**Theorem** (`E_omega`, `omega_F`). If the `δ_i` are units, then

  `E_i Ω P_μ = q_i^{2μ_i + 4} Ω E_i P_μ`,  `Ω F_i P_μ = q_i^{2μ_i} F_i Ω P_μ`.

So `Ω · q^{(μ, μ + 2ρ)}` commutes with the quantum group. The statement here needs no form on the
weights, only the exponents above, which are integers.

*Proof.* Commute `E_i` past `F_w`. By `comm_fw` this produces `F_{L_i w}` and `F_{R_i w}`. The adjoint
of `L_i` is multiplication by `i` on the left, and that of `R_i` multiplication on the right, so
`sum_adjoint` turns the two sums into sums over words `u` with `E_{b_u} E_i` and with `E_i E_{b_u}`. The
second cancels the sum in which `E_i` has passed `F_u`. The relation for `F_i` is the one for `E_i` in
the opposite algebra, where the canonical element is the same (`sum_swap`). ∎

-- Ref: [lusztig1993introduction] Lusztig, "Introduction to Quantum Groups", §6.1
-/

namespace QuantumWeight

open WordForm

variable {I : Type*} [DecidableEq I] [Fintype I] {A : Type*} [CommRing A] (q : Aˣ)
  (a : I → I → ℤ) (d : I → ℕ)

/-- `δ_i = q_i − q_i⁻¹`. -/
def dl (i : I) : A := ((q ^ d i : Aˣ) : A) - (((q ^ d i)⁻¹ : Aˣ) : A)

/-- `q_i^m`. -/
def qi (i : I) (m : ℤ) : A := (((q ^ d i) ^ m : Aˣ) : A)

omit [DecidableEq I] [Fintype I] in
lemma qi_add (i : I) (m n : ℤ) : qi q d i (m + n) = qi q d i m * qi q d i n := by
  rw [qi, zpow_add, Units.val_mul]; rfl

omit [DecidableEq I] [Fintype I] in
variable {a d} in
lemma qi_symm (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) (i j : I) :
    qi q d i (a i j) = qi q d j (a j i) := congrArg Units.val (bichar_symm q hs i j)

/-- The coefficients `c_μ(w)`. -/
def cw (μ : I → ℤ) : List I → A
  | [] => 1
  | j :: w => cw μ w * (dl q d j * qi q d j (μ j + rt a w j + 2))

variable {a d} (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i)

omit [DecidableEq I] [Fintype I] in
include hs in
lemma cw_perm (μ : I → ℤ) {u w : List I} (h : u.Perm w) : cw q a d μ u = cw q a d μ w := by
  induction h with
  | nil => rfl
  | cons j h ih => rw [cw, cw, ih, rt_perm a h]
  | swap i j w =>
    simp only [cw, rt_cons, Pi.add_apply, root]
    rw [show μ j + (a j i + rt a w j) + 2 = a j i + (μ j + rt a w j + 2) by ring,
      show μ i + (a i j + rt a w i) + 2 = a i j + (μ i + rt a w i + 2) by ring,
      qi_add q d j (a j i), qi_add q d i (a i j), qi_symm q hs i j]
    ring
  | trans _ _ h1 h2 => exact h1.trans h2

omit [DecidableEq I] [Fintype I] in
include hs in
lemma cw_add_root (μ : I → ℤ) (i : I) (w : List I) :
    cw q a d (μ + root a i) w = cw q a d μ w * qi q d i (rt a w i) := by
  induction w with
  | nil => simp [cw, qi]
  | cons j w ih =>
    rw [cw, cw, ih, rt_cons, Pi.add_apply, Pi.add_apply, root, root, qi_add q d i,
      qi_symm q hs i j, show μ j + a j i + rt a w j + 2 = a j i + (μ j + rt a w j + 2) by ring,
      qi_add]
    ring

variable {q}

namespace QPre

variable {𝓔 : Type*} [Ring 𝓔] [Algebra A 𝓔] (ρ : QPre q a d 𝓔) (D : DualSystem (bichar q a d))

/-- The part of `Ω P_μ` from words of length `n`. -/
noncomputable def layer (n : ℕ) (μ : I → ℤ) : 𝓔 :=
  ∑ w ∈ words I n, cw q a d μ w • (ρ.fw (wd A w) * ρ.ew (D.b w) * ρ.P μ)

/-- `Ω`, from words of length less than `N`. -/
noncomputable def omega (N : ℕ) : 𝓔 := ∑ μ ∈ ρ.S, ∑ n ∈ Finset.range N, ρ.layer D n μ

lemma layer_P (n : ℕ) (μ ν : I → ℤ) :
    ρ.layer D n μ * ρ.P ν = if μ = ν then ρ.layer D n μ else 0 := by
  rw [layer, Finset.sum_mul]
  split_ifs with h
  · subst h
    exact Finset.sum_congr rfl fun w _ => by rw [smul_mul_assoc, mul_assoc, ρ.P_mul, if_pos rfl]
  · exact Finset.sum_eq_zero fun w _ => by
      rw [smul_mul_assoc, mul_assoc, ρ.P_mul, if_neg h, mul_zero, smul_zero]

lemma omega_P (N : ℕ) (μ : I → ℤ) :
    ρ.omega D N * ρ.P μ = ∑ n ∈ Finset.range N, ρ.layer D n μ := by
  have h1 : ∀ ν, (∑ n ∈ Finset.range N, ρ.layer D n ν) * ρ.P μ
      = if ν = μ then ∑ n ∈ Finset.range N, ρ.layer D n μ else 0 := fun ν => by
    rw [Finset.sum_mul]
    split_ifs with h
    · subst h; exact Finset.sum_congr rfl fun n _ => by rw [layer_P, if_pos rfl]
    · exact Finset.sum_eq_zero fun n _ => by rw [layer_P, if_neg h]
  rw [omega, Finset.sum_mul, Finset.sum_congr rfl fun ν _ => h1 ν, Finset.sum_ite_eq']
  split_ifs with h
  · rfl
  · refine (Finset.sum_eq_zero fun n _ => ?_).symm
    exact Finset.sum_eq_zero fun w _ => by rw [ρ.P_eq_zero h, mul_zero, smul_zero]

variable (hF : ∀ x, (∀ z, form (bichar q a d) x z = 0) → ρ.fw x = 0)
  (hE : ∀ x, (∀ z, form (bichar q a d) x z = 0) → ρ.ew x = 0)

/-- The bilinear map `(x, y) ↦ F_{f x} E_y X`, for a function `f` of the class of a word. -/
noncomputable def bil (f : List I → A) (X : 𝓔) :
    (List I →₀ A) →ₗ[A] (List I →₀ A) →ₗ[A] 𝓔 :=
  ((LinearMap.mul A 𝓔).compl₁₂ (ρ.fw ∘ₗ diag f) (LinearMap.mulRight A X ∘ₗ ρ.ew))

lemma bil_apply (f : List I → A) (X : 𝓔) (x y : List I →₀ A) :
    ρ.bil f X x y = ρ.fw (diag f x) * (ρ.ew y * X) := rfl

include hF in
omit hE in
lemma bil_left {f : List I → A} (hf : ∀ u w, u.Perm w → f u = f w) (X : 𝓔) (x : List I →₀ A)
    (hx : ∀ z, form (bichar q a d) x z = 0) (y : List I →₀ A) : ρ.bil f X x y = 0 := by
  rw [bil_apply, hF _ fun z => by rw [form_diag _ hf, hx], zero_mul]

include hE in
omit hF in
lemma bil_right (f : List I → A) (X : 𝓔) (y : List I →₀ A)
    (hy : ∀ z, form (bichar q a d) y z = 0) (x : List I →₀ A) : ρ.bil f X x y = 0 := by
  rw [bil_apply, hE _ hy, zero_mul, mul_zero]

omit [Fintype I] in
lemma _root_.QuantumWeight.WordForm.lD_len {χ : I → I → Aˣ} (i : I) {n : ℕ} {x : List I →₀ A}
    (hx : x ∈ Len A I (n + 1)) : lD χ i x ∈ Len A I n := by
  refine len_mem (fun u hu => ?_) hx
  by_cases hi : i ∈ u
  · have h1 := G_le_len _ (lD_mem χ (wd_mem (A := A) (List.perm_cons_erase hi)))
    rwa [List.length_erase_of_mem hi, hu] at h1
  · rw [lD_eq_zero χ hi (wd_mem (.refl u))]; exact Submodule.zero_mem _

omit [Fintype I] in
lemma _root_.QuantumWeight.WordForm.rD_len {χ : I → I → Aˣ} (i : I) {n : ℕ} {x : List I →₀ A}
    (hx : x ∈ Len A I (n + 1)) : rD χ i x ∈ Len A I n := by
  refine len_mem (fun u hu => ?_) hx
  by_cases hi : i ∈ u
  · have h1 := G_le_len _ (rD_mem χ (wd_mem (A := A) (List.perm_cons_erase hi)))
    rwa [List.length_erase_of_mem hi, hu] at h1
  · rw [rD_eq_zero χ hi (wd_mem (.refl u))]; exact Submodule.zero_mem _

omit [DecidableEq I] [Fintype I] in
lemma _root_.QuantumWeight.WordForm.cons_len (i : I) {n : ℕ} {x : List I →₀ A}
    (hx : x ∈ Len A I n) : cons i x ∈ Len A I (n + 1) :=
  len_mem (fun u hu => by rw [cons_wd, ← hu]; exact wd_len (i :: u)) hx

omit [DecidableEq I] [Fintype I] in
lemma _root_.QuantumWeight.WordForm.snoc_len (i : I) {n : ℕ} {x : List I →₀ A}
    (hx : x ∈ Len A I n) : snoc i x ∈ Len A I (n + 1) :=
  len_mem (fun u hu => by
    rw [snoc_wd, ← hu, show u.length + 1 = (u ++ [i]).length by simp]; exact wd_len _) hx

/-- `∑_w c_μ(w) F_w E_i E_{b_w} P_μ`, over the words of length `n`. -/
noncomputable def mid (n : ℕ) (i : I) (μ : I → ℤ) : 𝓔 :=
  ∑ w ∈ words I n, cw q a d μ w • (ρ.fw (wd A w) * (ρ.E i * ρ.ew (D.b w) * ρ.P μ))

variable (ha : ∀ i, a i i = 2)
include hs hF hE

/-- The sum over `F_{L_i w}`. -/
lemma sum_lD (i : I) (n : ℕ) (μ : I → ℤ) :
    ∑ w ∈ words I (n + 1), cw q a d μ w •
        (ρ.fw (lD (bichar q a d) i (wd A w)) * (ρ.ew (D.b w) * ρ.P μ)) =
      (dl q d i * qi q d i (μ i + 2)) • (ρ.layer D n (μ + root a i) * ρ.E i) := by
  have hf : ∀ u w : List I, u.Perm w → cw q a d μ (i :: u) = cw q a d μ (i :: w) :=
    fun u w h => cw_perm q hs μ (h.cons i)
  have h := D.sum_adjoint (bichar_symm q hs) (T := lD (bichar q a d) i) (T' := cons i)
    (β := ρ.bil (fun u => cw q a d μ (i :: u)) (ρ.P μ)) (ρ.bil_left hF hf _) (ρ.bil_right hE _ _)
    (m := n + 1) (n := n) (fun x hx => lD_len i hx) (fun x hx => cons_len i hx)
    (fun x y => (form_cons_right _ (bichar_symm q hs) i x y).symm)
  refine Eq.trans (Finset.sum_congr rfl fun w _ => ?_) (h.trans ?_)
  · rw [bil_apply]
    by_cases hi : i ∈ w
    · have h1 := List.perm_cons_erase hi
      rw [diag_eq hf (lD_mem _ (wd_mem h1)), map_smul, smul_mul_assoc, cw_perm q hs μ h1]
    · rw [lD_eq_zero _ hi (wd_mem (.refl w))]; simp
  · rw [layer, Finset.sum_mul, Finset.smul_sum]
    refine Finset.sum_congr rfl fun u _ => ?_
    rw [bil_apply, diag_wd, map_smul, ew_cons, cw_add_root q hs, smul_mul_assoc, smul_mul_assoc,
      smul_smul, mul_assoc (ρ.ew _), ρ.E_P, cw,
      show μ i + rt a u i + 2 = μ i + 2 + rt a u i by ring, qi_add q d i (μ i + 2)]
    simp only [mul_assoc]
    congr 1; ring

include ha in
/-- The sum over `F_{R_i w}`. -/
lemma sum_rD (i : I) (n : ℕ) (μ : I → ℤ) :
    ∑ w ∈ words I (n + 1), (cw q a d μ w * qi q d i (-(μ + rt a w) i)) •
        (ρ.fw (rD (bichar q a d) i (wd A w)) * (ρ.ew (D.b w) * ρ.P μ)) =
      dl q d i • ρ.mid D n i μ := by
  let f : List I → A := fun u => cw q a d μ (i :: u) * qi q d i (-(μ + rt a (i :: u)) i)
  have hf : ∀ u w : List I, u.Perm w → f u = f w := fun u w h => by
    simp only [f, cw_perm q hs μ (h.cons i), rt_perm a (h.cons i)]
  have h := D.sum_adjoint (bichar_symm q hs) (T := rD (bichar q a d) i) (T' := snoc i)
    (β := ρ.bil f (ρ.P μ)) (ρ.bil_left hF hf _) (ρ.bil_right hE _ _)
    (m := n + 1) (n := n) (fun x hx => rD_len i hx) (fun x hx => snoc_len i hx)
    (fun x y => (form_snoc_right _ (bichar_symm q hs) i x y).symm)
  refine Eq.trans (Finset.sum_congr rfl fun w _ => ?_) (h.trans ?_)
  · rw [bil_apply]
    by_cases hi : i ∈ w
    · have h1 := List.perm_cons_erase hi
      rw [diag_eq hf (rD_mem _ (wd_mem h1)), map_smul, smul_mul_assoc]
      simp only [f, cw_perm q hs μ h1, rt_perm a h1]
    · rw [rD_eq_zero _ hi (wd_mem (.refl w))]; simp
  · rw [mid, Finset.smul_sum]
    refine Finset.sum_congr rfl fun u _ => ?_
    rw [bil_apply, diag_wd, map_smul, ew_snoc, smul_mul_assoc, smul_smul]
    congr 1
    simp only [f]
    rw [cw, mul_assoc, mul_assoc, ← qi_add, rt_cons, show μ i + rt a u i + 2
      + -(μ + (root a i + rt a u)) i = 0 by simp [root, ha]; ring]
    simp [qi, mul_comm]

include ha in
/-- `E_i` passes one layer. -/
lemma E_layer (i : I) (n : ℕ) (μ : I → ℤ) :
    dl q d i • (ρ.E i * ρ.layer D (n + 1) μ) = dl q d i • ρ.mid D (n + 1) i μ
      + (dl q d i * qi q d i (2 * μ i + 4)) • (ρ.layer D n (μ + root a i) * ρ.E i)
      - dl q d i • ρ.mid D n i μ := by
  have h1 := ρ.sum_lD hs D hF hE i n μ
  have h2 := ρ.sum_rD hs D hF hE ha i n μ
  have h3 : (dl q d i * qi q d i (2 * μ i + 4)) • (ρ.layer D n (μ + root a i) * ρ.E i)
      = qi q d i (μ i + 2) • ((dl q d i * qi q d i (μ i + 2)) •
          (ρ.layer D n (μ + root a i) * ρ.E i)) := by
    rw [smul_smul, show 2 * μ i + 4 = (μ i + 2) + (μ i + 2) by ring, qi_add]; congr 1; ring
  rw [h3, ← h1, ← h2, layer, mid, Finset.mul_sum, Finset.smul_sum, Finset.smul_sum,
    Finset.smul_sum, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun w _ => ?_
  have hQ : ρ.ew (D.b w) * ρ.P μ = ρ.P (μ + rt a w) * (ρ.ew (D.b w) * ρ.P μ) := by
    rw [← mul_assoc, ← ρ.ew_P (D.mem w), mul_assoc, ρ.P_mul, if_pos rfl]
  have h4 := congrArg (· * (ρ.ew (D.b w) * ρ.P μ))
    (ρ.comm_fw ha i (wd_mem (A := A) (.refl w)) (μ + rt a w))
  simp only [smul_mul_assoc, mul_assoc] at h4
  rw [← hQ] at h4
  change dl q d i • _ = (qi q d i _ • _ - qi q d i _ • _) * _ at h4
  rw [Pi.add_apply, show μ i + rt a w i + 2 - rt a w i = μ i + 2 by ring] at h4
  have h5 : dl q d i • (ρ.E i * (cw q a d μ w • (ρ.fw (wd A w) * ρ.ew (D.b w) * ρ.P μ)))
      = cw q a d μ w • (dl q d i • (ρ.fw (wd A w) * (ρ.E i * ρ.ew (D.b w) * ρ.P μ)))
        + cw q a d μ w • (dl q d i • ((ρ.E i * ρ.fw (wd A w) - ρ.fw (wd A w) * ρ.E i) *
            (ρ.ew (D.b w) * ρ.P μ))) := by
    rw [← smul_add, ← smul_add, sub_mul, mul_smul_comm, smul_comm]
    simp only [mul_assoc]
    rw [add_sub_cancel]
  rw [h5, h4, sub_mul, smul_mul_assoc, smul_mul_assoc, smul_sub, smul_smul, smul_smul, smul_smul,
    smul_smul, smul_smul, mul_comm (qi q d i (μ i + 2)) (cw q a d μ w), mul_comm (dl q d i) (cw q a d μ w),
    Pi.add_apply]
  abel

omit hs hF hE in
lemma E_layer_zero (i : I) (μ : I → ℤ) : ρ.E i * ρ.layer D 0 μ = ρ.mid D 0 i μ := by
  have hw : words I 0 = {[]} := by ext w; simp [List.length_eq_zero_iff]
  rw [layer, mid, hw, Finset.sum_singleton, Finset.sum_singleton]
  simp [fw_wd, mul_assoc]

variable {N : ℕ} (hN : ∀ n, N ≤ n → ∀ x ∈ Len A I n, ρ.ew x = 0)

include ha hN in
/-- **`E_i Ω P_μ = q_i^{2μ_i + 4} Ω E_i P_μ`.** -/
theorem E_omega (hδ : ∀ i, IsUnit (dl q d i)) (i : I) (μ : I → ℤ) :
    ρ.E i * (ρ.omega D N * ρ.P μ)
      = qi q d i (2 * μ i + 4) • (ρ.omega D N * (ρ.E i * ρ.P μ)) := by
  have hb : ∀ w, D.b w ∈ Len A I w.length := fun w => G_le_len w (D.mem w)
  refine (hδ i).smul_left_cancel.mp ?_
  have key : ∀ n, dl q d i • (ρ.E i * ∑ m ∈ Finset.range (n + 1), ρ.layer D m μ)
      = dl q d i • ρ.mid D n i μ + (dl q d i * qi q d i (2 * μ i + 4)) •
          ((∑ m ∈ Finset.range n, ρ.layer D m (μ + root a i)) * ρ.E i) := by
    intro n
    induction n with
    | zero => simp [ρ.E_layer_zero D]
    | succ n ih =>
      rw [Finset.sum_range_succ, mul_add, smul_add, ih, ρ.E_layer hs D hF hE ha,
        Finset.sum_range_succ _ n, add_mul, smul_add]
      abel
  rw [ρ.E_P, ← mul_assoc (ρ.omega D N), omega_P, omega_P, smul_smul]
  cases N with
  | zero => simp
  | succ n =>
    have h1 : ρ.mid D n i μ = 0 := Finset.sum_eq_zero fun w hw => by
      rw [← ew_snoc, hN (n + 1) le_rfl _ (snoc_len i (mem_words.mp hw ▸ hb w)), zero_mul, mul_zero,
        smul_zero]
    have h2 : ρ.layer D n (μ + root a i) * ρ.E i = 0 := by
      rw [layer, Finset.sum_mul]
      refine Finset.sum_eq_zero fun w hw => ?_
      rw [smul_mul_assoc, mul_assoc, ← ρ.E_P, ← mul_assoc, mul_assoc (ρ.fw _), ← ew_cons,
        hN (n + 1) le_rfl _ (cons_len i (mem_words.mp hw ▸ hb w)), mul_zero, zero_mul, smul_zero]
    rw [key, h1, smul_zero, zero_add, Finset.sum_range_succ _ n, add_mul, h2, add_zero]

/-! ### The relation for `F_i` -/

/-- `Ω` is the same for the opposite algebra. -/
lemma op_layer (n : ℕ) (μ : I → ℤ) :
    ρ.op.layer D n μ = MulOpposite.op (ρ.layer D n μ) := by
  have h := D.sum_swap (bichar_symm q hs) (β := ρ.bil (cw q a d μ) (ρ.P μ))
    (ρ.bil_left hF (fun u w h => cw_perm q hs μ h) _) (ρ.bil_right hE _ _) n
  have e1 : ∀ w, ρ.bil (cw q a d μ) (ρ.P μ) (wd A w) (D.b w)
      = cw q a d μ w • (ρ.fw (wd A w) * ρ.ew (D.b w) * ρ.P μ) := fun w => by
    rw [bil_apply, diag_wd, map_smul, smul_mul_assoc, mul_assoc]
  have e2 : ∀ w, ρ.bil (cw q a d μ) (ρ.P μ) (D.b w) (wd A w)
      = cw q a d μ w • (ρ.P μ * (ρ.fw (D.b w) * ρ.ew (wd A w))) := fun w => by
    rw [bil_apply, diag_eq (fun u w h => cw_perm q hs μ h) (D.mem w), map_smul, smul_mul_assoc,
      ρ.ew_P (wd_mem (.refl w)), ← mul_assoc, ρ.fw_P (D.mem w), add_sub_cancel_right, mul_assoc]
  rw [layer, layer, ← Finset.sum_congr rfl fun w _ => e1 w, ← h, Finset.op_sum]
  refine Finset.sum_congr rfl fun w _ => ?_
  rw [e2, op_fw, op_ew]
  rfl

lemma op_omega : ρ.op.omega D N = MulOpposite.op (ρ.omega D N) := by
  rw [omega, omega, Finset.op_sum]
  refine Finset.sum_congr rfl fun μ _ => ?_
  rw [Finset.op_sum]
  exact Finset.sum_congr rfl fun n _ => ρ.op_layer hs D hF hE n μ

/-- `Ω` preserves weights. -/
lemma P_omega (μ : I → ℤ) : ρ.P μ * ρ.omega D N = ρ.omega D N * ρ.P μ := by
  have h := ρ.op.omega_P D N μ
  rw [ρ.op_omega hs D hF hE, Finset.sum_congr rfl fun n _ => ρ.op_layer hs D hF hE n μ,
    ← Finset.op_sum, ← omega_P] at h
  exact MulOpposite.op_injective h

variable (hN' : ∀ n, N ≤ n → ∀ x ∈ Len A I n, ρ.fw x = 0)

include ha hN' in
/-- **`Ω F_i P_μ = q_i^{2μ_i} F_i Ω P_μ`.** -/
theorem omega_F (hδ : ∀ i, IsUnit (dl q d i)) (i : I) (μ : I → ℤ) :
    ρ.omega D N * (ρ.F i * ρ.P μ) = qi q d i (2 * μ i) • (ρ.F i * (ρ.omega D N * ρ.P μ)) := by
  have h := ρ.op.E_omega hs D (fun x hx => by rw [op_fw, hE x hx, MulOpposite.op_zero])
    (fun x hx => by rw [op_ew, hF x hx, MulOpposite.op_zero]) ha
    (fun n hn x hx => by rw [op_ew, hN' n hn x hx, MulOpposite.op_zero]) hδ i (μ - root a i)
  rw [ρ.op_omega hs D hF hE] at h
  have h1 : ρ.P (μ - root a i) * ρ.omega D N * ρ.F i = qi q d i (2 * (μ - root a i) i + 4) •
      (ρ.P (μ - root a i) * ρ.F i * ρ.omega D N) := MulOpposite.op_injective h
  rw [ρ.P_omega hs D hF hE, mul_assoc, ← ρ.F_P, mul_assoc, ρ.P_omega hs D hF hE] at h1
  rw [h1]
  congr 2
  simp [root, ha]; ring

end QPre

end QuantumWeight

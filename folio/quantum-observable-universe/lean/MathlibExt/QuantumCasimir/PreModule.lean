import MathlibExt.QuantumCasimir.CanonicalElement
import MathlibExt.QuantumWeightTensor
import Mathlib.Algebra.Algebra.Opposite

/-!
# Weight modules without the Serre relations

`QPre` is the structure `QWt` of `MathlibExt/QuantumWeightModule.lean` without the quantum Serre
relations. Exchange of `E_i` and `F_i` makes the opposite algebra a structure of the same kind
(`QPre.op`), so each statement on the `F_i` gives one on the `E_i`.

For a word `w = i_1 ⋯ i_r` let `F_w = F_{i_1} ⋯ F_{i_r}` and `E_w = E_{i_r} ⋯ E_{i_1}`, extended
linearly to the free module on words. With `χ_{ij} = q^{d_i a_{ij}}` and the operators `L_i`, `R_i` of
`MathlibExt/QuantumCasimir/WordForm.lean` (`comm_fw`): for `x` of weight `−β`,

  `(q_i − q_i⁻¹) [E_i, F_x] P_μ = (q_i^{μ_i + 2 − β_i} F_{L_i x} − q_i^{−μ_i} F_{R_i x}) P_μ`.

-- Ref: [lusztig1993introduction] Lusztig, "Introduction to Quantum Groups", Prop. 3.1.6
-/

open MulOpposite

namespace QuantumWeight

open WordForm

variable {I : Type*} [DecidableEq I] [Fintype I]

/-- A weight module of the quantum group without Serre relations, in an `A`-algebra `𝓔`. -/
structure QPre {A : Type*} [CommRing A] (q : Aˣ) (a : I → I → ℤ) (d : I → ℕ)
    (𝓔 : Type*) [Ring 𝓔] [Algebra A 𝓔] where
  E : I → 𝓔
  F : I → 𝓔
  /-- A finite set containing the weights. -/
  S : Finset (I → ℤ)
  /-- The projection to weight `μ`. -/
  P : (I → ℤ) → 𝓔
  P_mul : ∀ μ ν, P μ * P ν = if μ = ν then P μ else 0
  P_sum : ∑ μ ∈ S, P μ = 1
  E_P : ∀ i μ, E i * P μ = P (μ + root a i) * E i
  F_P : ∀ i μ, F i * P μ = P (μ - root a i) * F i
  EF : ∀ i j μ, (E i * F j - F j * E i) * P μ =
    if i = j then qIntZ (q ^ d i) (μ i) • P μ else 0

/-- The weight module without its Serre relations. -/
def QWt.toPre {A : Type*} [CommRing A] {q : Aˣ} {a : I → I → ℤ} {d : I → ℕ}
    {𝓔 : Type*} [Ring 𝓔] [Algebra A 𝓔] (ρ : QWt q a d 𝓔) : QPre q a d 𝓔 where
  E := ρ.E
  F := ρ.F
  S := ρ.S
  P := ρ.P
  P_mul := ρ.P_mul
  P_sum := ρ.P_sum
  E_P := ρ.E_P
  F_P := ρ.F_P
  EF := ρ.EF

/-- `β_i` for `β = ∑_{j ∈ w} α_j`. -/
def rt (a : I → I → ℤ) (w : List I) (i : I) : ℤ := (w.map (a i)).sum

omit [DecidableEq I] [Fintype I] in
@[simp] lemma rt_nil (a : I → I → ℤ) : rt a [] = 0 := rfl

omit [DecidableEq I] [Fintype I] in
lemma rt_cons (a : I → I → ℤ) (i : I) (w : List I) : rt a (i :: w) = root a i + rt a w := by
  funext j; simp [rt, root]

omit [DecidableEq I] [Fintype I] in
lemma rt_perm (a : I → I → ℤ) {u w : List I} (h : u.Perm w) : rt a u = rt a w :=
  funext fun i => (h.map (a i)).sum_eq

/-- `χ_{ij} = q^{d_i a_{ij}}`. -/
def bichar {A : Type*} [CommRing A] (q : Aˣ) (a : I → I → ℤ) (d : I → ℕ) (i j : I) : Aˣ :=
  (q ^ d i) ^ a i j

omit [DecidableEq I] [Fintype I] in
lemma bichar_symm {A : Type*} [CommRing A] (q : Aˣ) {a : I → I → ℤ} {d : I → ℕ}
    (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) (i j : I) :
    bichar q a d i j = bichar q a d j i := by
  rw [bichar, bichar, ← zpow_natCast, ← zpow_natCast, ← zpow_mul, ← zpow_mul, hs]

namespace QPre

variable {A : Type*} [CommRing A] {q : Aˣ} {a : I → I → ℤ} {d : I → ℕ}
  {𝓔 : Type*} [Ring 𝓔] [Algebra A 𝓔] (ρ : QPre q a d 𝓔)

lemma P_eq_zero {μ : I → ℤ} (h : μ ∉ ρ.S) : ρ.P μ = 0 := by
  rw [← mul_one (ρ.P μ), ← ρ.P_sum, Finset.mul_sum]
  exact Finset.sum_eq_zero fun ν hν => by rw [ρ.P_mul, if_neg (by rintro rfl; exact h hν)]

lemma ext_P {x y : 𝓔} (h : ∀ μ, x * ρ.P μ = y * ρ.P μ) : x = y := by
  rw [← mul_one x, ← mul_one y, ← ρ.P_sum, Finset.mul_sum, Finset.mul_sum]
  exact Finset.sum_congr rfl fun μ _ => h μ

lemma P_E (i : I) (μ : I → ℤ) : ρ.P μ * ρ.E i = ρ.E i * ρ.P (μ - root a i) := by
  rw [ρ.E_P, sub_add_cancel]

lemma P_F (i : I) (μ : I → ℤ) : ρ.P μ * ρ.F i = ρ.F i * ρ.P (μ + root a i) := by
  rw [ρ.F_P, add_sub_cancel_right]

lemma P_EF (i j : I) (μ : I → ℤ) : ρ.P μ * (ρ.E i * ρ.F j - ρ.F j * ρ.E i) =
    if i = j then qIntZ (q ^ d i) (μ i) • ρ.P μ else 0 := by
  have hc : ρ.P μ * (ρ.E i * ρ.F j - ρ.F j * ρ.E i)
      = (ρ.E i * ρ.F j - ρ.F j * ρ.E i) * ρ.P (μ - root a i + root a j) := by
    have h1 : ρ.P μ * (ρ.E i * ρ.F j) = ρ.E i * ρ.F j * ρ.P (μ - root a i + root a j) := by
      rw [← mul_assoc, P_E, mul_assoc, P_F, mul_assoc]
    have h2 : ρ.P μ * (ρ.F j * ρ.E i) = ρ.F j * ρ.E i * ρ.P (μ - root a i + root a j) := by
      rw [← mul_assoc, P_F, mul_assoc, P_E, mul_assoc, add_sub_right_comm]
    rw [mul_sub, sub_mul, h1, h2]
  rw [hc, ρ.EF]
  split_ifs with h
  · subst h; rw [sub_add_cancel]
  · rfl

/-- Exchange of `E_i` and `F_i`, in the opposite algebra. -/
def op : QPre q a d 𝓔ᵐᵒᵖ where
  E i := MulOpposite.op (ρ.F i)
  F i := MulOpposite.op (ρ.E i)
  S := ρ.S
  P μ := MulOpposite.op (ρ.P μ)
  P_mul μ ν := by
    rw [← MulOpposite.op_mul, ρ.P_mul]
    by_cases h : μ = ν
    · subst h; simp
    · rw [if_neg h, if_neg (Ne.symm h), MulOpposite.op_zero]
  P_sum := by rw [← Finset.op_sum, ρ.P_sum, MulOpposite.op_one]
  E_P i μ := by rw [← MulOpposite.op_mul, ← MulOpposite.op_mul, P_F]
  F_P i μ := by rw [← MulOpposite.op_mul, ← MulOpposite.op_mul, P_E]
  EF i j μ := by
    rw [← MulOpposite.op_mul, ← MulOpposite.op_mul, ← MulOpposite.op_sub, ← MulOpposite.op_mul,
      P_EF]
    by_cases h : i = j
    · subst h; simp
    · rw [if_neg h, if_neg (Ne.symm h), MulOpposite.op_zero]

/-! ### Words -/

/-- `F_x`: `F_w = F_{i_1} ⋯ F_{i_r}`. -/
noncomputable def fw : (List I →₀ A) →ₗ[A] 𝓔 :=
  Finsupp.lift _ A _ fun w => (w.map ρ.F).prod

/-- `E_x`: `E_w = E_{i_r} ⋯ E_{i_1}`. -/
noncomputable def ew : (List I →₀ A) →ₗ[A] 𝓔 :=
  Finsupp.lift _ A _ fun w => (w.reverse.map ρ.E).prod

lemma fw_wd (w : List I) : ρ.fw (wd A w) = (w.map ρ.F).prod := by simp [fw, wd]

lemma ew_wd (w : List I) : ρ.ew (wd A w) = (w.reverse.map ρ.E).prod := by simp [ew, wd]

lemma op_fw (x : List I →₀ A) : ρ.op.fw x = MulOpposite.op (ρ.ew x) := by
  suffices h : ρ.op.fw = (opLinearEquiv A).toLinearMap ∘ₗ ρ.ew from LinearMap.congr_fun h x
  refine hom_ext fun w => ?_
  rw [LinearMap.comp_apply, ew_wd, fw_wd]
  change _ = MulOpposite.op _
  rw [MulOpposite.op_list_prod, List.map_map, ← List.map_reverse, List.reverse_reverse]; rfl

lemma op_ew (x : List I →₀ A) : ρ.op.ew x = MulOpposite.op (ρ.fw x) := by
  suffices h : ρ.op.ew = (opLinearEquiv A).toLinearMap ∘ₗ ρ.fw from LinearMap.congr_fun h x
  refine hom_ext fun w => ?_
  rw [LinearMap.comp_apply, ew_wd, fw_wd]
  change _ = MulOpposite.op _
  rw [MulOpposite.op_list_prod, List.map_map, ← List.map_reverse]; rfl

lemma fw_cons (i : I) (x : List I →₀ A) : ρ.fw (cons i x) = ρ.F i * ρ.fw x := by
  suffices h : ρ.fw ∘ₗ cons i = LinearMap.mulLeft A (ρ.F i) ∘ₗ ρ.fw from LinearMap.congr_fun h x
  refine hom_ext fun w => ?_
  simp [fw_wd]

lemma fw_snoc (i : I) (x : List I →₀ A) : ρ.fw (snoc i x) = ρ.fw x * ρ.F i := by
  suffices h : ρ.fw ∘ₗ snoc i = LinearMap.mulRight A (ρ.F i) ∘ₗ ρ.fw from LinearMap.congr_fun h x
  refine hom_ext fun w => ?_
  simp [fw_wd]

lemma ew_cons (i : I) (x : List I →₀ A) : ρ.ew (cons i x) = ρ.ew x * ρ.E i := by
  have h := ρ.op.fw_cons i x
  rw [op_fw, op_fw] at h
  exact MulOpposite.op_injective h

lemma ew_snoc (i : I) (x : List I →₀ A) : ρ.ew (snoc i x) = ρ.E i * ρ.ew x := by
  have h := ρ.op.fw_snoc i x
  rw [op_fw, op_fw] at h
  exact MulOpposite.op_injective h

/-- `F_x` lowers weights by the weight of `x`. -/
lemma fw_P {w : List I} {x : List I →₀ A} (hx : x ∈ G A w) (μ : I → ℤ) :
    ρ.fw x * ρ.P μ = ρ.P (μ - rt a w) * ρ.fw x := by
  refine eq_of_words (f := LinearMap.mulRight A (ρ.P μ) ∘ₗ ρ.fw)
    (g := LinearMap.mulLeft A (ρ.P (μ - rt a w)) ∘ₗ ρ.fw) (fun u hu => ?_) hx
  rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.mulRight_apply, LinearMap.mulLeft_apply,
    ← rt_perm a hu]
  clear hu hx x w
  induction u with
  | nil => simp [fw_wd]
  | cons i u ih =>
    rw [← cons_wd, fw_cons, mul_assoc, ih, ← mul_assoc, ρ.F_P, mul_assoc, rt_cons, sub_sub,
      add_comm (rt a u)]

/-- `E_x` raises weights by the weight of `x`. -/
lemma ew_P {w : List I} {x : List I →₀ A} (hx : x ∈ G A w) (μ : I → ℤ) :
    ρ.ew x * ρ.P μ = ρ.P (μ + rt a w) * ρ.ew x := by
  have h := ρ.op.fw_P hx (μ + rt a w)
  rw [op_fw, add_sub_cancel_right] at h
  exact (MulOpposite.op_injective h).symm

omit [DecidableEq I] [Fintype I] in
lemma chi_bichar (i : I) (w : List I) : chi (bichar q a d) i w = (q ^ d i) ^ rt a w i := by
  induction w with
  | nil => simp
  | cons j w ih => rw [chi_cons, ih, rt_cons, Pi.add_apply, zpow_add]; rfl

/-- `(q_i − q_i⁻¹) [E_i, F_x] P_μ = (q_i^{μ_i + 2 − β_i} F_{L_i x} − q_i^{−μ_i} F_{R_i x}) P_μ`. -/
theorem comm_fw (ha : ∀ i, a i i = 2) (i : I) {w : List I} {x : List I →₀ A} (hx : x ∈ G A w)
    (μ : I → ℤ) :
    (((q ^ d i : Aˣ) : A) - (((q ^ d i)⁻¹ : Aˣ) : A)) •
        ((ρ.E i * ρ.fw x - ρ.fw x * ρ.E i) * ρ.P μ) =
      ((((q ^ d i) ^ (μ i + 2 - rt a w i) : Aˣ) : A) • ρ.fw (lD (bichar q a d) i x)
        - (((q ^ d i) ^ (-μ i) : Aˣ) : A) • ρ.fw (rD (bichar q a d) i x)) * ρ.P μ := by
  set δ : A := ((q ^ d i : Aˣ) : A) - (((q ^ d i)⁻¹ : Aˣ) : A) with hδ
  let f : (List I →₀ A) →ₗ[A] 𝓔 := δ • (LinearMap.mulRight A (ρ.P μ) ∘ₗ
    (LinearMap.mulLeft A (ρ.E i) - LinearMap.mulRight A (ρ.E i)) ∘ₗ ρ.fw)
  let g : (List I →₀ A) →ₗ[A] 𝓔 := LinearMap.mulRight A (ρ.P μ) ∘ₗ
    ((((q ^ d i) ^ (μ i + 2 - rt a w i) : Aˣ) : A) • (ρ.fw ∘ₗ lD (bichar q a d) i)
      - (((q ^ d i) ^ (-μ i) : Aˣ) : A) • (ρ.fw ∘ₗ rD (bichar q a d) i))
  refine eq_of_words (f := f) (g := g) (fun u hu => ?_) hx
  change δ • ((ρ.E i * ρ.fw (wd A u) - ρ.fw (wd A u) * ρ.E i) * ρ.P μ) =
    ((((q ^ d i) ^ (μ i + 2 - rt a w i) : Aˣ) : A) • ρ.fw (lD (bichar q a d) i (wd A u))
      - (((q ^ d i) ^ (-μ i) : Aˣ) : A) • ρ.fw (rD (bichar q a d) i (wd A u))) * ρ.P μ
  rw [← rt_perm a hu, lD_wd, rD_wd]
  clear hu hx x f g w
  induction u with
  | nil => simp [fw_wd, lW, rW]
  | cons j u ih =>
    have e0 : (ρ.E i * ρ.fw (wd A (j :: u)) - ρ.fw (wd A (j :: u)) * ρ.E i) * ρ.P μ
        = (ρ.E i * ρ.F j - ρ.F j * ρ.E i) * ρ.P (μ - rt a u) * ρ.fw (wd A u)
          + ρ.F j * ((ρ.E i * ρ.fw (wd A u) - ρ.fw (wd A u) * ρ.E i) * ρ.P μ) := by
      rw [mul_assoc (_ - _), ← ρ.fw_P (wd_mem (.refl u)) μ, ← cons_wd, fw_cons]
      noncomm_ring
    rw [e0, smul_add, ← mul_smul_comm δ (ρ.F j), ih, ρ.EF, lW, rW, map_add, map_add, map_smul, fw_cons,
      fw_cons, rt_cons, Pi.add_apply, root]
    have e1 : (((q ^ d i) ^ (μ i + 2 - (a i j + rt a u i)) : Aˣ) : A) * (bichar q a d i j : A)
        = (((q ^ d i) ^ (μ i + 2 - rt a u i) : Aˣ) : A) := by
      rw [bichar, ← Units.val_mul, ← zpow_add]; congr 2; ring
    by_cases h : i = j
    · subst h
      have e2 := sub_mul_qIntZ (q ^ d i) ((μ - rt a u) i)
      rw [← hδ] at e2
      have e3 : (((q ^ d i) ^ (-μ i) : Aˣ) : A) * (chi (bichar q a d) i u : A)
          = (((q ^ d i) ^ (-(μ - rt a u) i) : Aˣ) : A) := by
        rw [chi_bichar, ← Units.val_mul, ← zpow_add]; congr 2; simp; ring
      have e4 : μ i + 2 - (a i i + rt a u i) = (μ - rt a u) i := by
        rw [ha, Pi.sub_apply]; ring
      rw [if_pos rfl, if_pos rfl, if_pos rfl, map_smul, smul_mul_assoc, smul_smul, e2,
        ← ρ.fw_P (wd_mem (.refl u)) μ, smul_add, smul_smul, e1, smul_add, smul_smul, e3, e4,
        sub_smul]
      simp only [sub_mul, add_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_assoc]
      abel
    · rw [if_neg h, if_neg h, if_neg h, map_zero, zero_mul, smul_zero, zero_add, zero_add,
        add_zero, smul_smul, e1]
      simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_assoc]

end QPre

end QuantumWeight

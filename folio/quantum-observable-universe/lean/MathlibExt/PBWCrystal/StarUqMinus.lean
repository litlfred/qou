import MathlibExt.PBWCrystal.StarOperators
import MathlibExt.PBWCrystal.Sigma

/-!
# The relations between left and right multiplication hold in `U_q^-`

For any symmetrizable Cartan matrix, let `σ` be the anti-automorphism of `U_q^-` that fixes every `F_i`, and `e'_i* = σ e'_i σ`. For a tuple `w` of integers, `gr w` is the algebra map with
`F_j ↦ q^{w_j} F_j`; it is `q^{⟨w, μ⟩}` in weight `-μ`. With `w_j = −(α_i, α_j)` it is the operator `K_i`.

* `e_mul_F`: `e'_i (x F_j) = e'_i(x) F_j + δ_{ij} K_i x`;
* `e_es`: `e'_i` and `e'_j*` commute, for all `i`, `j`;
* `starOps`: the relations `StarOps` hold for `F_i`.

-- Ref: Kashiwara, Duke Math. J. 63 (1991), §3.4; Lusztig, *Introduction to quantum groups*, 1.2.13
-/

namespace QuantumWeight.PBWCrystal

open UqMinus G2

variable {I : Type*} [DecidableEq I] (C : SymmCartan I) {K : Type*} [CommRing K] (q : Kˣ)

theorem serre_smul {A : Type*} [Ring A] [Algebra K A] (p : Kˣ) (n : ℕ) (a b : K) (x y : A) :
    serre p n (a • x) (b • y) = (a ^ n * b) • serre p n x y := by
  simp only [serre, Finset.smul_sum]
  refine Finset.sum_congr rfl fun r hr => ?_
  have hr : r ≤ n := by have := Finset.mem_range.1 hr; omega
  have h1 : a ^ n = a ^ (n - r) * a ^ r := by rw [← pow_add]; congr 1; omega
  simp only [smul_pow, smul_mul_assoc, mul_smul_comm, smul_smul]
  congr 1; rw [h1]; ring

/-- The algebra map `F_j ↦ q^{w_j} F_j`. -/
noncomputable def gr (w : I → ℤ) : UqMinus C q →ₐ[K] UqMinus C q :=
  UqMinus.lift C q (fun j => v q (w j) • F C q j) fun i j h => by
    have := UqMinus.serre C q h
    rw [serreElt] at this ⊢
    rw [serre_smul, this, smul_zero]

variable {C q}

omit [DecidableEq I] in
theorem gr_F_mul (w : I → ℤ) (j : I) (x : UqMinus C q) : gr C q w (F C q j * x) = v q (w j) • (F C q j * gr C q w x) := by
  rw [map_mul, gr, lift_F, smul_mul_assoc]

omit [DecidableEq I] in
theorem gr_mul_F (w : I → ℤ) (j : I) (x : UqMinus C q) : gr C q w (x * F C q j) = v q (w j) • (gr C q w x * F C q j) := by
  rw [map_mul, gr, lift_F, mul_smul_comm]

omit [DecidableEq I] in
theorem gr_gr (w w' : I → ℤ) (x : UqMinus C q) : gr C q w (gr C q w' x) = gr C q w' (gr C q w x) := by
  refine LinearMap.congr_fun (linear_ext C q (f := (gr C q w).toLinearMap ∘ₗ (gr C q w').toLinearMap)
    (g := (gr C q w').toLinearMap ∘ₗ (gr C q w).toLinearMap) (by simp) fun j x hx => ?_) x
  simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply] at hx ⊢
  simp only [gr_F_mul, map_smul, hx]
  rw [smul_comm]

omit [DecidableEq I] in
theorem sig_gr (w : I → ℤ) (x : UqMinus C q) : sig C q (gr C q w x) = gr C q w (sig C q x) := by
  refine LinearMap.congr_fun (linear_ext C q (f := sig C q ∘ₗ (gr C q w).toLinearMap)
    (g := (gr C q w).toLinearMap ∘ₗ sig C q) (by simp) fun j x hx => ?_) x
  simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply] at hx ⊢
  rw [gr_F_mul, map_smul, sig_mul, hx, sig_mul, sig_F, gr_mul_F]

variable (C q) in
/-- The operator `K_i`, with `F_j ↦ q^{−(α_i, α_j)} F_j`. -/
noncomputable def KK (i : I) : UqMinus C q →ₐ[K] UqMinus C q := gr C q fun j => -((C.d i : ℤ) * C.A i j)

variable {i j : I} (k : KashiwaraOps C q i) (k' : KashiwaraOps C q j)

theorem e_F_mul' (l : I) (x : UqMinus C q) :
    k.e (F C q l * x) = (if i = l then x else 0) + v q (-((C.d i : ℤ) * C.A i l)) • (F C q l * k.e x) := k.e_F_mul l x

theorem e_gr (w : I → ℤ) (x : UqMinus C q) : k.e (gr C q w x) = v q (w i) • gr C q w (k.e x) := by
  refine LinearMap.congr_fun (linear_ext C q (f := k.e ∘ₗ (gr C q w).toLinearMap)
    (g := v q (w i) • ((gr C q w).toLinearMap ∘ₗ k.e)) (by simp [k.e_one]) fun l x hx => ?_) x
  simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, LinearMap.smul_apply] at hx ⊢
  rw [gr_F_mul, map_smul, e_F_mul', e_F_mul', hx, map_add, map_smul, gr_F_mul]
  by_cases h : i = l
  · subst h; simp only [if_true, mul_smul_comm]
  · simp only [h, if_false, mul_smul_comm, map_zero]; module

theorem e_mul_F (l : I) (x : UqMinus C q) : k.e (x * F C q l) = k.e x * F C q l + if i = l then KK C q i x else 0 := by
  refine LinearMap.congr_fun (linear_ext C q (f := k.e ∘ₗ LinearMap.mulRight K (F C q l))
    (g := LinearMap.mulRight K (F C q l) ∘ₗ k.e + if i = l then (KK C q i).toLinearMap else 0) ?_ fun m x hx => ?_) x |>.trans ?_
  · have := e_F_mul' k l 1
    rw [mul_one, k.e_one, mul_zero, smul_zero, add_zero] at this
    simp only [LinearMap.comp_apply, LinearMap.add_apply, LinearMap.mulRight_apply, one_mul, this, k.e_one, zero_mul, zero_add]
    split_ifs <;> simp
  · have h0 : ∀ y, (if i = l then (KK C q i).toLinearMap else 0) y = if i = l then KK C q i y else 0 := fun y => by split_ifs <;> rfl
    simp only [LinearMap.comp_apply, LinearMap.add_apply, LinearMap.mulRight_apply, h0] at hx ⊢
    rw [mul_assoc, e_F_mul', hx, e_F_mul', KK, gr_F_mul]
    split_ifs <;> simp only [mul_add, add_mul, smul_add, smul_mul_assoc, mul_assoc, mul_zero, zero_mul, smul_zero]
    all_goals abel
  · simp only [LinearMap.add_apply, LinearMap.comp_apply, LinearMap.mulRight_apply]
    split_ifs <;> rfl

/-- `e'_i* = σ e'_i σ`. -/
noncomputable def es : Module.End K (UqMinus C q) := sig C q ∘ₗ k.e ∘ₗ sig C q

theorem es_apply (x : UqMinus C q) : es k x = sig C q (k.e (sig C q x)) := rfl

theorem es_F_mul (l : I) (x : UqMinus C q) : es k (F C q l * x) = F C q l * es k x + if i = l then KK C q i x else 0 := by
  rw [es_apply, sig_mul, sig_F, e_mul_F, map_add, sig_mul, sig_F, ← es_apply]
  congr 1
  split_ifs
  · rw [KK, sig_gr, sig_sig]
  · exact map_zero _

theorem es_mul_F (l : I) (x : UqMinus C q) :
    es k (x * F C q l) = (if i = l then x else 0) + v q (-((C.d i : ℤ) * C.A i l)) • (es k x * F C q l) := by
  rw [es_apply, sig_mul, sig_F, e_F_mul', map_add, map_smul, sig_mul, sig_F, ← es_apply]
  congr 1
  split_ifs
  · exact sig_sig C q x
  · exact map_zero _

theorem es_gr (w : I → ℤ) (x : UqMinus C q) : es k (gr C q w x) = v q (w i) • gr C q w (es k x) := by
  rw [es_apply, sig_gr, e_gr, map_smul, sig_gr, ← es_apply]

theorem e_es (x : UqMinus C q) : k.e (es k' x) = es k' (k.e x) := by
  refine LinearMap.congr_fun (linear_ext C q (f := k.e ∘ₗ es k') (g := es k' ∘ₗ k.e) (by simp [k.e_one, es_apply, k'.e_one]) fun l x hx => ?_) x
  simp only [LinearMap.comp_apply] at hx ⊢
  rw [es_F_mul, map_add, e_F_mul', e_F_mul', hx, map_add, map_smul, es_F_mul]
  by_cases h' : j = l
  · subst h'
    have h1 : k.e (KK C q j x) = v q (-((C.d i : ℤ) * C.A i j)) • KK C q j (k.e x) := by rw [KK, e_gr, C.symm j i]
    simp only [if_true, h1]
    split_ifs <;> simp only [smul_add, map_zero] <;> abel
  · simp only [h', if_false, map_zero, add_zero]
    split_ifs <;> simp only [map_zero]

/-- **The relations between left and right multiplication by `F_i`.** -/
theorem starOps : StarOps (q ^ C.d i) (LinearMap.mulLeft K (F C q i)) (LinearMap.mulRight K (F C q i)) k.e (es k) (KK C q i).toLinearMap := by
  have h1 : v q (-((C.d i : ℤ) * C.A i i)) = v (q ^ C.d i) (-2) := by
    rw [C.diag, v, v, ← zpow_natCast, ← zpow_mul]; congr 2
  have h2 : ∀ x, v (q ^ C.d i) 2 • v (q ^ C.d i) (-2) • x = (x : UqMinus C q) := fun x => by rw [smul_smul, v_mul]; simp [v]
  refine ⟨fun x => ?_, fun x => ?_, fun x => ?_, fun x => ?_, e_es k k, fun x => ?_, fun x => ?_, fun x => ?_, fun x => ?_, fun x => ?_⟩ <;>
    simp only [LinearMap.mulLeft_apply, LinearMap.mulRight_apply, AlgHom.toLinearMap_apply]
  · rw [e_F_mul', if_pos rfl, h1]
  · rw [es_mul_F, if_pos rfl, h1]
  · rw [e_mul_F, if_pos rfl]
  · rw [es_F_mul, if_pos rfl]
  · rw [mul_assoc]
  · rw [KK, gr_F_mul, h1]
  · rw [KK, gr_mul_F, h1]
  · rw [KK, e_gr, h1, h2]
  · rw [KK, es_gr, h1, h2]

end QuantumWeight.PBWCrystal

import MathlibExt.WeightedGraph.Cheeger
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.RCLike.Basic
import Mathlib.Analysis.NormedSpace.OperatorNorm.NormedSpace

/-!
# The norm of a weighted graph and the isoperimetric condition

Let `N` be a symmetric, non-negative, locally finite matrix with a positive eigenvector `d` for
the eigenvalue `D`. It acts on `ℓ²(I)` as a bounded operator of norm at most `D`.

* `WeightedGraph.isLUB_quotients`: the norm is the supremum of the Rayleigh quotients of the
  finitely supported vectors;
* `WeightedGraph.norm_eq_iff`: the norm equals `D` exactly when there are non-empty finite sets
  whose boundary is an arbitrarily small part of their mass.

-- Ref: [kesten1959]; [popa1994].
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.WeightedGraph

variable {I : Type*} (G : WeightedGraph I ℝ) (𝕜 : Type*) [RCLike 𝕜]

/-- `(N x)_a = ∑_b N_{ab} x_b` for an arbitrary vector; the sum is finite. -/
noncomputable def act (x : I → 𝕜) (a : I) : 𝕜 := (G.N a).sum fun b n => (n : 𝕜) * x b

variable {𝕜}

theorem act_eq (x : I → 𝕜) {a : I} {V : Finset I} (h : (G.N a).support ⊆ V) :
    G.act 𝕜 x a = ∑ b ∈ V, (G.N a b : 𝕜) * x b :=
  Finsupp.sum_of_support_subset (G.N a) h (fun b n => (n : 𝕜) * x b) fun _ _ => by simp

/-- A bound for the quadratic form on finitely supported vectors bounds every finite part of
`N x`. -/
theorem sum_act_le [DecidableEq I] {r : ℝ} (hr : 0 < r)
    (h : ∀ x : I →₀ ℝ, ip x (G.op x) ≤ r * ip x x) (x : I → 𝕜) {C : ℝ}
    (hC : ∀ V : Finset I, ∑ b ∈ V, ‖x b‖ ^ 2 ≤ C) (F : Finset I) :
    ∑ a ∈ F, ‖G.act 𝕜 x a‖ ^ 2 ≤ r ^ 2 * C := by
  set V := G.nbhd F
  let z : I →₀ ℝ := ∑ b ∈ V, Finsupp.single b ‖x b‖
  have hz : ∀ b, z b = if b ∈ V then ‖x b‖ else 0 := fun b => by
    simp [z, Finsupp.finset_sum_apply, Finsupp.single_apply]
  have hzV : z.support ⊆ V := fun b hb => by
    by_contra h
    exact Finsupp.mem_support_iff.1 hb (by rw [hz, if_neg h])
  have h1 : ip z z = ∑ b ∈ V, ‖x b‖ ^ 2 := by
    rw [ip_eq _ hzV]
    exact sum_congr rfl fun b hb => by rw [hz, if_pos hb, sq]
  have h2 : ∀ a ∈ F, ‖G.act 𝕜 x a‖ ≤ G.op z a := fun a ha => by
    rw [G.act_eq x (G.support_subset_nbhd ha), G.op_apply hzV]
    refine (norm_sum_le _ _).trans (sum_le_sum fun b hb => ?_)
    rw [norm_mul, RCLike.norm_ofReal, abs_of_nonneg (G.nonneg a b), hz, if_pos hb]
  have h3 : ∑ a ∈ F, G.op z a ^ 2 ≤ ip (G.op z) (G.op z) := by
    rw [ip_eq _ (subset_union_left (s₂ := F))]
    simp only [← sq]
    exact sum_le_sum_of_subset_of_nonneg subset_union_right fun _ _ _ => sq_nonneg _
  calc ∑ a ∈ F, ‖G.act 𝕜 x a‖ ^ 2 ≤ ∑ a ∈ F, G.op z a ^ 2 :=
        sum_le_sum fun a ha => pow_le_pow_left₀ (norm_nonneg _) (h2 a ha) 2
    _ ≤ r ^ 2 * ip z z := h3.trans (by simpa using G.normSq_op_le zero_le_one hr (by simpa using h) z)
    _ ≤ _ := mul_le_mul_of_nonneg_left (h1 ▸ hC V) (sq_nonneg r)

theorem sum_sq_le_normSq (x : lp (fun _ : I => 𝕜) 2) (V : Finset I) :
    ∑ b ∈ V, ‖x b‖ ^ 2 ≤ ‖x‖ ^ 2 := by
  have := lp.sum_rpow_le_norm_rpow (p := 2) (by norm_num) x V
  simpa using this

theorem form_le_of_le {r s : ℝ} (hrs : r ≤ s) (h : ∀ x : I →₀ ℝ, ip x (G.op x) ≤ r * ip x x)
    (x : I →₀ ℝ) : ip x (G.op x) ≤ s * ip x x :=
  (h x).trans (mul_le_mul_of_nonneg_right hrs (ip_self_nonneg x))

theorem D_lt [DecidableEq I] (x : I →₀ ℝ) : ip x (G.op x) ≤ (|G.D| + 1) * ip x x :=
  G.form_le_of_le ((le_abs_self _).trans (by linarith)) G.form_le_D x

theorem memℓp_act [DecidableEq I] (x : lp (fun _ : I => 𝕜) 2) : Memℓp (G.act 𝕜 x) 2 := by
  refine memℓp_gen' (C := (|G.D| + 1) ^ 2 * ‖x‖ ^ 2) fun F => ?_
  simpa using G.sum_act_le (by positivity) G.D_lt x (sum_sq_le_normSq x) F

theorem norm_act_le [DecidableEq I] {r : ℝ} (hr : 0 < r)
    (h : ∀ x : I →₀ ℝ, ip x (G.op x) ≤ r * ip x x) (x : lp (fun _ : I => 𝕜) 2) :
    ‖(⟨G.act 𝕜 x, G.memℓp_act x⟩ : lp (fun _ : I => 𝕜) 2)‖ ≤ r * ‖x‖ := by
  refine lp.norm_le_of_forall_sum_le (by norm_num) (by positivity) fun F => ?_
  have := G.sum_act_le hr h x (sum_sq_le_normSq x) F
  rw [← mul_pow] at this
  simpa using this

variable (𝕜) in
/-- The matrix `N` as a bounded operator on `ℓ²(I)`. -/
noncomputable def l2op [DecidableEq I] : lp (fun _ : I => 𝕜) 2 →L[𝕜] lp (fun _ : I => 𝕜) 2 :=
  LinearMap.mkContinuous
    { toFun := fun x => ⟨G.act 𝕜 x, G.memℓp_act x⟩
      map_add' := fun x y => by
        ext a
        simp only [lp.coeFn_add, Pi.add_apply, act, Finsupp.sum, mul_add, sum_add_distrib]
      map_smul' := fun t x => by
        ext a
        simp only [lp.coeFn_smul, Pi.smul_apply, act, Finsupp.sum, smul_eq_mul, mul_sum,
          RingHom.id_apply]
        exact sum_congr rfl fun b _ => mul_left_comm _ _ _ }
    (|G.D| + 1) fun x => G.norm_act_le (by positivity) G.D_lt x

variable [DecidableEq I]

theorem l2op_apply (x : lp (fun _ : I => 𝕜) 2) (a : I) :
    G.l2op 𝕜 x a = (G.N a).sum fun b n => (n : 𝕜) * x b := rfl

/-- The operator depends only on the matrix. -/
theorem l2op_congr (H : WeightedGraph I ℝ) (h : G.N = H.N) : G.l2op 𝕜 = H.l2op 𝕜 := by
  ext x a
  rw [l2op_apply, l2op_apply, h]

/-- A finitely supported real vector in `ℓ²(I)`. -/
noncomputable def toL2 (x : I →₀ ℝ) : lp (fun _ : I => 𝕜) 2 :=
  ⟨fun a => (x a : 𝕜), memℓp_gen' (C := ∑ a ∈ x.support, ‖(x a : 𝕜)‖ ^ (2 : ENNReal).toReal)
    fun F => by
      have h0 : ∀ a, 0 ≤ ‖(x a : 𝕜)‖ ^ (2 : ENNReal).toReal := fun a => by positivity
      refine (sum_le_sum_of_subset_of_nonneg (subset_union_left (s₂ := x.support))
        fun a _ _ => h0 a).trans (sum_subset subset_union_right fun a _ ha => ?_).ge
      simp [Finsupp.notMem_support_iff.1 ha]⟩

theorem norm_toL2_sq (x : I →₀ ℝ) : ‖(toL2 x : lp (fun _ : I => 𝕜) 2)‖ ^ 2 = ip x x := by
  refine le_antisymm ?_ ?_
  · have : ‖(toL2 x : lp (fun _ : I => 𝕜) 2)‖ ≤ √(ip x x) := by
      refine lp.norm_le_of_forall_sum_le (by norm_num) (Real.sqrt_nonneg _) fun F => ?_
      have e : ∑ a ∈ F, ‖(x a : 𝕜)‖ ^ 2 ≤ ip x x := by
        rw [ip_eq _ (subset_union_left (s₂ := F))]
        simp only [RCLike.norm_ofReal, sq_abs, ← sq]
        exact sum_le_sum_of_subset_of_nonneg subset_union_right fun _ _ _ => sq_nonneg _
      simpa [toL2, Real.sq_sqrt (ip_self_nonneg x)] using e
    calc _ ≤ √(ip x x) ^ 2 := pow_le_pow_left₀ (norm_nonneg _) this 2
      _ = _ := Real.sq_sqrt (ip_self_nonneg x)
  · have := sum_sq_le_normSq (toL2 x : lp (fun _ : I => 𝕜) 2) x.support
    refine le_trans (le_of_eq ?_) this
    rw [ip_eq _ subset_rfl]
    exact sum_congr rfl fun a _ => by
      change x a * x a = ‖(x a : 𝕜)‖ ^ 2
      rw [RCLike.norm_ofReal, sq_abs, sq]

theorem l2op_toL2 (x : I →₀ ℝ) :
    G.l2op 𝕜 (toL2 x) = (toL2 (G.op x) : lp (fun _ : I => 𝕜) 2) := by
  ext a
  change G.act 𝕜 (fun a => (x a : 𝕜)) a = ((G.op x a : ℝ) : 𝕜)
  rw [G.act_eq _ (subset_union_left (s₂ := x.support)), G.op_apply subset_union_right]
  push_cast; rfl

/-- **The norm is the numerical radius on finitely supported vectors.** -/
theorem norm_le_iff {r : ℝ} (hr : 0 ≤ r) :
    ‖G.l2op 𝕜‖ ≤ r ↔ ∀ x : I →₀ ℝ, ip x (G.op x) ≤ r * ip x x := by
  constructor
  · intro h x
    rcases eq_or_ne x 0 with rfl | hx
    · simp [ip]
    have h1 : ip (G.op x) (G.op x) ≤ r ^ 2 * ip x x := by
      rw [← norm_toL2_sq (𝕜 := 𝕜), ← norm_toL2_sq (𝕜 := 𝕜), ← l2op_toL2, ← mul_pow]
      exact pow_le_pow_left₀ (norm_nonneg _) ((G.l2op 𝕜).le_of_opNorm_le h _) 2
    have h2 : ip x (G.op x) ^ 2 ≤ ip x x * ip (G.op x) (G.op x) := by
      have hV := subset_union_left (s₁ := x.support) (s₂ := (G.op x).support)
      rw [ip_eq _ hV, ip_eq _ hV, ip_eq (x := G.op x) _ subset_union_right]
      simpa only [sq] using sum_mul_sq_le_sq_mul_sq (x.support ∪ (G.op x).support) x (G.op x)
    refine le_of_sq_le_sq ?_ (mul_nonneg hr (ip_self_nonneg x))
    calc _ ≤ _ := h2
      _ ≤ ip x x * (r ^ 2 * ip x x) := mul_le_mul_of_nonneg_left h1 (ip_self_nonneg x)
      _ = _ := by ring
  · intro h
    refine le_of_forall_pos_le_add fun ε hε => ?_
    exact ContinuousLinearMap.opNorm_le_bound _ (by positivity) fun x =>
      G.norm_act_le (by positivity) (G.form_le_of_le (by linarith) h) x

theorem norm_le_D [Nonempty I] : ‖G.l2op 𝕜‖ ≤ G.D := (G.norm_le_iff G.D_nonneg).2 G.form_le_D

/-- The norm is the supremum of the Rayleigh quotients of finitely supported vectors. -/
theorem isLUB_quotients [Nonempty I] :
    IsLUB {t : ℝ | ∃ x : I →₀ ℝ, x ≠ 0 ∧ t = ip x (G.op x) / ip x x} ‖G.l2op 𝕜‖ := by
  constructor
  · rintro _ ⟨x, hx, rfl⟩
    exact (div_le_iff₀ (ip_self_pos hx)).2 ((G.norm_le_iff (norm_nonneg _)).1 le_rfl x)
  · intro r hr
    obtain ⟨a⟩ := ‹Nonempty I›
    have h0 : 0 ≤ r := by
      have hs : Finsupp.single a (1 : ℝ) ≠ 0 := by simp
      refine le_trans ?_ (hr ⟨_, hs, rfl⟩)
      refine div_nonneg ?_ (ip_self_nonneg _)
      rw [ip_eq _ Finsupp.support_single_subset, sum_singleton,
        G.op_apply Finsupp.support_single_subset, sum_singleton]
      simp [G.nonneg a a]
    refine (G.norm_le_iff h0).2 fun x => ?_
    rcases eq_or_ne x 0 with rfl | hx
    · simp [ip]
    · exact (div_le_iff₀ (ip_self_pos hx)).1 (hr ⟨x, hx, rfl⟩)

/-- **The isoperimetric condition** (Følner): there are non-empty finite sets whose boundary is an
arbitrarily small part of their mass. -/
def Amenable (G : WeightedGraph I ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ S : Finset I, S.Nonempty ∧ G.boundary S ≤ ε * G.mass S

/-- **Kesten's theorem for weighted graphs.** The norm on `ℓ²(I)` equals the eigenvalue `D`
exactly when the graph is amenable. -/
theorem norm_eq_iff [Nonempty I] : ‖G.l2op 𝕜‖ = G.D ↔ G.Amenable := by
  constructor
  · intro h
    by_contra hA
    simp only [Amenable, not_forall, not_exists, not_and, not_le] at hA
    obtain ⟨δ, hδ, hS⟩ := hA
    have hS' : ∀ S : Finset I, δ * G.mass S ≤ G.boundary S := fun S => by
      rcases S.eq_empty_or_nonempty with rfl | hne
      · simp [mass, boundary]
      · exact (hS S hne).le
    have hD : 0 < G.D := by
      obtain ⟨a⟩ := ‹Nonempty I›
      have h1 := hS' {a}
      have h2 := G.form_indicator {a}
      have h3 := G.mass_pos (singleton_nonempty a)
      have h4 : 0 ≤ ip (G.indicator {a}) (G.op (G.indicator {a})) := by
        rw [ip_eq _ (G.indicator_support _)]
        refine sum_nonneg fun b hb => ?_
        rw [G.op_apply (G.indicator_support _), indicator_apply, if_pos hb]
        refine mul_nonneg (G.d_pos b).le (sum_nonneg fun c hc => mul_nonneg (G.nonneg _ _) ?_)
        rw [indicator_apply, if_pos hc]; exact (G.d_pos c).le
      have h5 : 0 < G.D * G.mass {a} := by nlinarith [mul_pos hδ h3]
      exact pos_of_mul_pos_left h5 h3.le
    have hform : ∀ x, ip x (G.op x) ≤ (G.D - δ ^ 2 / (2 * G.D)) * ip x x := fun x => by
      have h1 := G.form_le hδ.le hD hS' x
      refine le_of_mul_le_mul_left (a := 2 * G.D) (h1.trans_eq ?_) (by positivity)
      have h2 : 2 * G.D * (δ ^ 2 / (2 * G.D)) = δ ^ 2 := mul_div_cancel₀ _ (by positivity)
      linear_combination ip x x * h2
    set r := max (G.D - δ ^ 2 / (2 * G.D)) 0
    have := (G.norm_le_iff (𝕜 := 𝕜) (le_max_right _ _ : 0 ≤ r)).2
      (G.form_le_of_le (le_max_left _ _) hform)
    have hlt : r < G.D := max_lt (sub_lt_self _ (by positivity)) hD
    exact absurd h (this.trans_lt hlt).ne
  · intro hA
    refine le_antisymm G.norm_le_D (le_of_forall_pos_le_add fun ε hε => ?_)
    obtain ⟨S, hne, hS⟩ := hA ε hε
    have h1 := (G.norm_le_iff (𝕜 := 𝕜) (norm_nonneg _)).1 le_rfl (G.indicator S)
    rw [G.form_indicator, G.ip_indicator] at h1
    have h2 := G.mass_pos hne
    refine le_of_mul_le_mul_right ?_ h2
    linarith

/-! ## Relabelling the vertices -/

/-- The same graph on another set of labels. -/
noncomputable def relabel {J : Type*} (e : I ≃ J) : WeightedGraph J ℝ where
  N j := (G.N (e.symm j)).equivMapDomain e
  d j := G.d (e.symm j)
  D := G.D
  nonneg _ _ := G.nonneg _ _
  symm _ _ := G.symm _ _
  d_pos _ := G.d_pos _
  eigen j := by
    rw [Finsupp.sum_equivMapDomain, ← G.eigen]
    simp only [Equiv.symm_apply_apply]

theorem Amenable.of_relabel {J : Type*} [DecidableEq J] (e : I ≃ J) (h : (G.relabel e).Amenable) :
    G.Amenable := by
  intro ε hε
  obtain ⟨S, hne, hS⟩ := h ε hε
  refine ⟨S.map e.symm.toEmbedding, hne.map, ?_⟩
  have h1 : G.mass (S.map e.symm.toEmbedding) = (G.relabel e).mass S := by
    rw [mass, sum_map]; rfl
  have h2 : G.boundary (S.map e.symm.toEmbedding) = (G.relabel e).boundary S := by
    rw [boundary, sum_map]
    refine sum_congr rfl fun a _ => ?_
    refine sum_nbij' e e.symm (fun b hb => ?_) (fun b hb => ?_) (fun b _ => e.symm_apply_apply b)
      (fun b _ => e.apply_symm_apply b) fun b _ => ?_
    · rw [mem_sdiff, Finsupp.mem_support_iff] at hb ⊢
      refine ⟨?_, fun h => hb.2 (mem_map.2 ⟨e b, h, e.symm_apply_apply b⟩)⟩
      change G.N (e.symm a) (e.symm (e b)) ≠ 0
      rw [e.symm_apply_apply]; exact hb.1
    · rw [mem_sdiff, Finsupp.mem_support_iff] at hb ⊢
      refine ⟨hb.1, fun h => hb.2 ?_⟩
      obtain ⟨c, hc, hce⟩ := mem_map.1 h
      exact e.symm.injective hce ▸ hc
    · change _ = G.N (e.symm a) (e.symm (e b)) * _ * G.d (e.symm (e b))
      rw [e.symm_apply_apply]; rfl
  rw [h1, h2]; exact hS

end MathlibExt.WeightedGraph

import QOU.Transcendental.MathlibExt.Kesten.Operator

/-!
# The norm of a weighted graph and the isoperimetric condition

Let `N` be a symmetric, non-negative, locally finite matrix with a positive eigenvector `d` for the eigenvalue `D`. It acts on `ℓ²(I)`
as a bounded operator (`WeightedGraph.l2op`). `WeightedGraph.kesten_norm`:

1. the norm is the supremum of the Rayleigh quotients of the finitely supported vectors, and it is at most `D`;
2. it equals `D` exactly when there are non-empty finite sets whose boundary is an arbitrarily small part of their mass.

The norm enters only through "the norm is the numerical radius on finitely supported vectors". The rest is
`WeightedGraph.amenable_iff_form`, over an ordered commutative ring.

Archimedean step: T3 kesten_norm

-- Ref: [kesten1959]; [popa1994].
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.WeightedGraph

variable {I : Type*} [DecidableEq I] (G : WeightedGraph I ℝ) {𝕜 : Type*} [RCLike 𝕜]

/-- A finitely supported real vector in `ℓ²(I)`. -/
noncomputable def toL2 (x : I →₀ ℝ) : lp (fun _ : I => 𝕜) 2 :=
  ⟨fun a => (x a : 𝕜), memℓp_gen' (C := ∑ a ∈ x.support, ‖(x a : 𝕜)‖ ^ (2 : ENNReal).toReal)
    fun F => by
      have h0 : ∀ a, 0 ≤ ‖(x a : 𝕜)‖ ^ (2 : ENNReal).toReal := fun a => by positivity
      refine (sum_le_sum_of_subset_of_nonneg (subset_union_left (s₂ := x.support))
        fun a _ _ => h0 a).trans (sum_subset subset_union_right fun a _ ha => ?_).ge
      simp [Finsupp.notMem_support_iff.1 ha]⟩

/-- **Kesten's theorem for weighted graphs.** The norm on `ℓ²(I)` is the supremum of the Rayleigh quotients, it is at most the
eigenvalue `D`, and it equals `D` exactly when the graph is amenable. -/
theorem kesten_norm [Nonempty I] :
    (IsLUB {t : ℝ | ∃ x : I →₀ ℝ, x ≠ 0 ∧ t = ip x (G.op x) / ip x x} ‖G.l2op 𝕜‖ ∧ ‖G.l2op 𝕜‖ ≤ G.D) ∧
      (‖G.l2op 𝕜‖ = G.D ↔ G.Amenable) := by
  have sum_sq_le_normSq : ∀ (x : lp (fun _ : I => 𝕜) 2) (V : Finset I), ∑ b ∈ V, ‖x b‖ ^ 2 ≤ ‖x‖ ^ 2 := fun x V => by
    simpa using lp.sum_rpow_le_norm_rpow (p := 2) (by norm_num) x V
  have norm_toL2_sq : ∀ x : I →₀ ℝ, ‖(toL2 x : lp (fun _ : I => 𝕜) 2)‖ ^ 2 = ip x x := fun x => by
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
  have l2op_toL2 : ∀ x : I →₀ ℝ, G.l2op 𝕜 (toL2 x) = (toL2 (G.op x) : lp (fun _ : I => 𝕜) 2) := fun x => by
    ext a
    change (G.N a).sum (fun b n => (n : 𝕜) * (x b : 𝕜)) = ((G.op x a : ℝ) : 𝕜)
    rw [Finsupp.sum_of_support_subset (G.N a) (subset_union_left (s₂ := x.support)) _ fun _ _ => by simp,
      G.op_apply subset_union_right]
    push_cast; rfl
  -- the norm is the numerical radius on finitely supported vectors
  have norm_le_iff : ∀ {r : ℝ}, 0 ≤ r → (‖G.l2op 𝕜‖ ≤ r ↔ ∀ x : I →₀ ℝ, ip x (G.op x) ≤ r * ip x x) := fun {r} hr => by
    constructor
    · intro h x
      rcases eq_or_ne x 0 with rfl | hx
      · simp [ip]
      have h1 : ip (G.op x) (G.op x) ≤ r ^ 2 * ip x x := by
        rw [← norm_toL2_sq, ← norm_toL2_sq, ← l2op_toL2, ← mul_pow]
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
        (G.memℓp_act (by positivity) (G.form_le_of_le (by linarith) h) x).2
  have norm_le_D : ‖G.l2op 𝕜‖ ≤ G.D := (norm_le_iff G.D_nonneg).2 G.form_le_D
  refine ⟨⟨?_, norm_le_D⟩, ?_⟩
  · constructor
    · rintro _ ⟨x, hx, rfl⟩
      exact (div_le_iff₀ (ip_self_pos hx)).2 ((norm_le_iff (norm_nonneg _)).1 le_rfl x)
    · intro r hr
      obtain ⟨a⟩ := ‹Nonempty I›
      have h0 : 0 ≤ r := by
        have hs : Finsupp.single a (1 : ℝ) ≠ 0 := by simp
        refine le_trans ?_ (hr ⟨_, hs, rfl⟩)
        refine div_nonneg ?_ (ip_self_nonneg _)
        rw [ip_eq _ Finsupp.support_single_subset, sum_singleton,
          G.op_apply Finsupp.support_single_subset, sum_singleton]
        simp [G.nonneg a a]
      refine (norm_le_iff h0).2 fun x => ?_
      rcases eq_or_ne x 0 with rfl | hx
      · simp [ip]
      · exact (div_le_iff₀ (ip_self_pos hx)).1 (hr ⟨x, hx, rfl⟩)
  · rw [G.amenable_iff_form]
    constructor
    · intro h ε m hε hm
      by_contra hn
      simp only [not_exists, not_and, not_le] at hn
      obtain ⟨δ, hδ, rfl⟩ : ∃ δ, 0 < δ ∧ ε = m * δ := ⟨ε / m, div_pos hε hm, (mul_div_cancel₀ _ hm.ne').symm⟩
      replace hn : ∀ x : I →₀ ℝ, x ≠ 0 → ip x (G.op x) < (G.D - δ) * ip x x := fun x hx =>
        lt_of_mul_lt_mul_left (by linarith [hn x hx]) hm.le
      have hform : ∀ x, ip x (G.op x) ≤ (G.D - δ) * ip x x := fun x => by
        rcases eq_or_ne x 0 with rfl | hx
        · simp [ip]
        · exact (hn x hx).le
      have h1 := (norm_le_iff (le_max_right _ _ : 0 ≤ max (G.D - δ) 0)).2 (G.form_le_of_le (le_max_left _ _) hform)
      rw [h] at h1
      rcases le_max_iff.1 h1 with h2 | h2
      · linarith
      · obtain ⟨a⟩ := ‹Nonempty I›
        have h3 := hn (Finsupp.single a 1) (by simp)
        have h4 := G.form_single_nonneg a
        nlinarith [ip_self_nonneg (Finsupp.single a (1 : ℝ))]
    · intro h
      refine le_antisymm norm_le_D (le_of_forall_pos_le_add fun ε hε => ?_)
      obtain ⟨x, hx, h1⟩ := h ε 1 hε one_pos
      rw [one_mul, one_mul] at h1
      have := le_of_mul_le_mul_right (h1.trans ((norm_le_iff (norm_nonneg _)).1 le_rfl x)) (ip_self_pos hx)
      linarith

end MathlibExt.WeightedGraph

import Mathlib.Analysis.Complex.Basic
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Topology.MetricSpace.Contracting
import QOU.Transcendental.BraidsAndKnots.ConfigurationSpace.Unordered

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Fadell–Neuwirth: forgetting the last point of `Conf_{n+1}(ℂ)` is locally trivial

Audit: `docs/audits/2026-12-08-bridge-a-p1-from-aether.md` §3b (bean `qou-xp08`, open item 4).

`forgetLast : Conf (n + 1) ℂ → Conf n ℂ` drops the last point. The theorem
`fadellNeuwirth_locallyTrivial` says it is locally trivial with fibre the plane minus `n`
points: every `x` has an open neighbourhood `U` with `forgetLast⁻¹ U ≃ₜ U × (ℂ ∖ {x₀, …, xₙ₋₁})`
over `U` (Fadell–Neuwirth 1962, Theorem 1, for the plane).

Why. Let `R > 0` be at most the least distance between the `xᵢ`, and `U` the configurations `y`
with `∑ᵢ |yᵢ − xᵢ| < R/2`. For `y ∈ U` the push map `h_y(z) = z + pushShift x y R z` (tents of
radius `R` about the `xᵢ`) sends `xᵢ` to `yᵢ`, moves points by a map of Lipschitz constant below
`½` (so it is injective), and is onto (Banach's fixed point theorem). The trivialisation is
`(y, z) ↦ (y, h_y(z))`; its inverse is continuous because
`|h_y⁻¹(w) − h_{y'}⁻¹(w')| ≤ 2 (|w − w'| + ∑ᵢ |yᵢ − y'ᵢ|)`.

Archimedean step: T3 fadellNeuwirth_locallyTrivial (an explicit trivialisation by push maps).
-/

namespace QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

variable {n : ℕ}

/-- The tent of radius `R` about `c`: `max(0, 1 − |z − c|/R)`. -/
noncomputable def tent (c : ℂ) (R : ℝ) (z : ℂ) : ℝ := max 0 (1 - ‖z - c‖ / R)

/-- The displacement of the push map. -/
noncomputable def pushShift (x y : Fin n → ℂ) (R : ℝ) (z : ℂ) : ℂ :=
  ∑ i, (tent (x i) R z : ℂ) * (y i - x i)

/-- Forget the last point. -/
def forgetLast (c : Conf (n + 1) ℂ) : Conf n ℂ :=
  ⟨fun i => c.1 i.castSucc, c.2.comp (Fin.castSucc_injective n)⟩

/-- **Fadell–Neuwirth for the plane.** `forgetLast` is locally trivial with fibre `ℂ` minus the
base configuration. -/
theorem fadellNeuwirth_locallyTrivial (x : Conf n ℂ) :
    ∃ U : Set (Conf n ℂ), IsOpen U ∧ x ∈ U ∧
      ∃ Φ : {c : Conf (n + 1) ℂ // forgetLast c ∈ U} ≃ₜ (U × {z : ℂ // ∀ i, z ≠ x.1 i}),
        ∀ c, ((Φ c).1 : Conf n ℂ) = forgetLast c.1 := by
  -- the push map: estimates for a tent function, and ontoness by Banach's fixed point
  have pushShift_estimates : ∀ (x y : Fin n → ℂ) (R : ℝ) (hR : 0 < R),
      (∀ z z', ‖pushShift x y R z - pushShift x y R z'‖ ≤ (∑ i, ‖y i - x i‖) / R * ‖z - z'‖) ∧
      (∀ (y' : Fin n → ℂ) z, ‖pushShift x y R z - pushShift x y' R z‖ ≤ ∑ i, ‖y i - y' i‖) ∧
      (∀ i, (∀ k, k ≠ i → R ≤ ‖x i - x k‖) → pushShift x y R (x i) = y i - x i) := by
    intro x y R hR
    have t01 : ∀ c z, 0 ≤ tent c R z ∧ tent c R z ≤ 1 := by
      intro c z
      refine ⟨le_max_left _ _, max_le zero_le_one ?_⟩
      have : 0 ≤ ‖z - c‖ / R := div_nonneg (norm_nonneg _) hR.le
      linarith
    have tlip : ∀ c z z', |tent c R z - tent c R z'| ≤ ‖z - z'‖ / R := by
      intro c z z'
      unfold tent
      rw [max_comm 0, max_comm 0]
      refine (abs_max_sub_max_le_abs _ _ _).trans ?_
      rw [show 1 - ‖z - c‖ / R - (1 - ‖z' - c‖ / R) = -((‖z - c‖ - ‖z' - c‖) / R) by ring, abs_neg,
        abs_div, abs_of_pos hR]
      gcongr
      refine (abs_norm_sub_norm_le _ _).trans (le_of_eq ?_)
      congr 1; ring
    refine ⟨?_, ?_, ?_⟩
    · intro z z'
      unfold pushShift
      rw [← Finset.sum_sub_distrib, Finset.sum_div, Finset.sum_mul]
      refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ => ?_)
      rw [← sub_mul, norm_mul, ← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs]
      calc |tent (x i) R z - tent (x i) R z'| * ‖y i - x i‖ ≤ ‖z - z'‖ / R * ‖y i - x i‖ :=
            mul_le_mul_of_nonneg_right (tlip _ _ _) (norm_nonneg _)
        _ = ‖y i - x i‖ / R * ‖z - z'‖ := by ring
    · intro y' z
      unfold pushShift
      rw [← Finset.sum_sub_distrib]
      refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ => ?_)
      rw [← mul_sub, norm_mul, Complex.norm_real, Real.norm_eq_abs,
        abs_of_nonneg (t01 _ _).1, show y i - x i - (y' i - x i) = y i - y' i by ring]
      calc tent (x i) R z * ‖y i - y' i‖ ≤ 1 * ‖y i - y' i‖ :=
            mul_le_mul_of_nonneg_right (t01 _ _).2 (norm_nonneg _)
        _ = ‖y i - y' i‖ := one_mul _
    · intro i hsep
      unfold pushShift
      rw [Finset.sum_eq_single i]
      · simp [tent]
      · intro k _ hk
        have h0 : tent (x k) R (x i) = 0 := by
          unfold tent
          apply max_eq_left
          have := hsep k hk
          rw [sub_nonpos, le_div_iff₀ hR]; linarith
        rw [h0]; simp
      · intro h; exact absurd (Finset.mem_univ i) h

  have push_surjective : ∀ (x y : Fin n → ℂ) (R : ℝ) (hR : 0 < R)
      (hy : ∑ i, ‖y i - x i‖ ≤ R / 2) (w : ℂ), ∃ z, z + pushShift x y R z = w := by
    intro x y R hR hy w
    have hc : (∑ i, ‖y i - x i‖) / R ≤ 1 / 2 := by
      rw [div_le_iff₀ hR]; linarith
    have hlip : LipschitzWith (1 / 2 : NNReal) (fun z => w - pushShift x y R z) := by
      refine LipschitzWith.of_dist_le_mul fun z z' => ?_
      rw [dist_eq_norm, dist_eq_norm, show w - pushShift x y R z - (w - pushShift x y R z') =
        -(pushShift x y R z - pushShift x y R z') by ring, norm_neg]
      refine ((pushShift_estimates x y R hR).1 z z').trans ?_
      push_cast
      exact mul_le_mul_of_nonneg_right hc (norm_nonneg _)
    have hcon : ContractingWith (1 / 2 : NNReal) (fun z => w - pushShift x y R z) :=
      ⟨by rw [← NNReal.coe_lt_coe]; push_cast; norm_num, hlip⟩
    refine ⟨ContractingWith.fixedPoint _ hcon, ?_⟩
    have h := ContractingWith.fixedPoint_isFixedPt (f := fun z => w - pushShift x y R z) hcon
    have h' : w - pushShift x y R (ContractingWith.fixedPoint _ hcon) =
        ContractingWith.fixedPoint _ hcon := h
    linear_combination -h'

  -- a separation radius
  obtain ⟨R, hR, hsep⟩ : ∃ R : ℝ, 0 < R ∧ ∀ i k, i ≠ k → R ≤ ‖x.1 i - x.1 k‖ := by
    let S := (Finset.univ.offDiag : Finset (Fin n × Fin n)).image (fun p => ‖x.1 p.1 - x.1 p.2‖)
    by_cases hS : S.Nonempty
    · refine ⟨S.min' hS, ?_, fun i k hik => S.min'_le _ (Finset.mem_image.2
        ⟨(i, k), Finset.mem_offDiag.2 ⟨Finset.mem_univ _, Finset.mem_univ _, hik⟩, rfl⟩)⟩
      obtain ⟨p, hp, hpe⟩ := Finset.mem_image.1 (S.min'_mem hS)
      rw [← hpe]
      exact norm_pos_iff.2 (sub_ne_zero.2 fun e => (Finset.mem_offDiag.1 hp).2.2 (x.2 e))
    · refine ⟨1, one_pos, fun i k hik => absurd ⟨_, Finset.mem_image.2
        ⟨(i, k), Finset.mem_offDiag.2 ⟨Finset.mem_univ _, Finset.mem_univ _, hik⟩, rfl⟩⟩ hS⟩
  let d : Conf n ℂ → ℝ := fun y => ∑ i, ‖y.1 i - x.1 i‖
  have hd : Continuous d := by
    unfold d
    exact continuous_finset_sum _ fun i _ =>
      ((continuous_apply i).comp continuous_subtype_val |>.sub continuous_const).norm
  let U : Set (Conf n ℂ) := {y | d y < R / 2}
  have hU : IsOpen U := isOpen_lt hd continuous_const
  have hxU : x ∈ U := by
    show d x < R / 2
    simp only [d, sub_self, norm_zero, Finset.sum_const_zero]; linarith
  -- the push map and its properties on `U`
  let h : (Fin n → ℂ) → ℂ → ℂ := fun y z => z + pushShift x.1 y R z
  have hlip : ∀ y : Conf n ℂ, y ∈ U → ∀ z z',
      ‖pushShift x.1 y.1 R z - pushShift x.1 y.1 R z'‖ ≤ 1 / 2 * ‖z - z'‖ := by
    intro y hy z z'
    refine ((pushShift_estimates x.1 y.1 R hR).1 z z').trans ?_
    have : (∑ i, ‖y.1 i - x.1 i‖) / R ≤ 1 / 2 := by
      rw [div_le_iff₀ hR]; have : d y < R / 2 := hy; simp only [d] at this; linarith
    exact mul_le_mul_of_nonneg_right this (norm_nonneg _)
  have hinj : ∀ y : Conf n ℂ, y ∈ U → Function.Injective (h y.1) := by
    intro y hy z z' e
    have e' : z - z' = pushShift x.1 y.1 R z' - pushShift x.1 y.1 R z := by
      simp only [h] at e; linear_combination e
    have := hlip y hy z' z
    rw [← e', norm_sub_rev] at this
    have h0 : ‖z' - z‖ = 0 := by linarith [norm_nonneg (z' - z)]
    exact (sub_eq_zero.1 (norm_eq_zero.1 h0)).symm
  have hbase : ∀ (y : Fin n → ℂ) i, h y (x.1 i) = y i := by
    intro y i
    simp only [h]
    rw [(pushShift_estimates x.1 y R hR).2.2 i (fun k hk => hsep i k (Ne.symm hk))]; ring
  have hcont : Continuous fun p : (Fin n → ℂ) × ℂ => h p.1 p.2 := by
    simp only [h, pushShift, tent]
    fun_prop
  -- the trivialisation `(y, z) ↦ (y, h_y z)`
  let Ψ : (U × {z : ℂ // ∀ i, z ≠ x.1 i}) → {c : Conf (n + 1) ℂ // forgetLast c ∈ U} :=
    fun p => ⟨⟨Fin.snoc (α := fun _ => ℂ) p.1.1.1 (h p.1.1.1 p.2.1),
      Fin.snoc_injective_of_injective p.1.1.2 (by
        rintro ⟨i, hi⟩
        have := hbase p.1.1.1 i
        rw [hi] at this
        exact p.2.2 i (hinj p.1.1 p.1.2 this).symm)⟩, by
      convert p.1.2 using 1
      exact Subtype.ext (funext fun i => Fin.snoc_castSucc (α := fun _ => ℂ) _ _ _)⟩
  have hΨ1 : ∀ p, forgetLast (Ψ p).1 = p.1.1 := fun p =>
    Subtype.ext (funext fun i => Fin.snoc_castSucc (α := fun _ => ℂ) _ _ _)
  have hΨ2 : ∀ p, (Ψ p).1.1 (Fin.last n) = h p.1.1.1 p.2.1 := fun p =>
    Fin.snoc_last (α := fun _ => ℂ) _ _
  have hΨc : Continuous Ψ := by
    refine continuous_induced_rng.2 (continuous_induced_rng.2 (continuous_pi fun j => ?_))
    show Continuous fun p : (U × {z : ℂ // ∀ i, z ≠ x.1 i}) =>
      Fin.snoc (α := fun _ => ℂ) p.1.1.1 (h p.1.1.1 p.2.1) j
    refine Fin.lastCases ?_ (fun i => ?_) j
    · simp only [Fin.snoc_last]
      exact hcont.comp ((continuous_subtype_val.comp (continuous_subtype_val.comp
        continuous_fst)).prodMk (continuous_subtype_val.comp continuous_snd))
    · simp only [Fin.snoc_castSucc]
      exact (continuous_apply i).comp (continuous_subtype_val.comp
        (continuous_subtype_val.comp continuous_fst))
  have hΨb : Function.Bijective Ψ := by
    constructor
    · rintro ⟨⟨y, hy⟩, ⟨z, hz⟩⟩ ⟨⟨y', hy'⟩, ⟨z', hz'⟩⟩ e
      have ey : y = y' := by
        have := congrArg (fun c => forgetLast c.1) e
        simpa only [hΨ1] using this
      subst ey
      have ez : h y.1 z = h y.1 z' := by
        have := congrArg (fun c => c.1.1 (Fin.last n)) e
        simpa only [hΨ2] using this
      have := hinj y hy ez
      subst this; rfl
    · rintro ⟨c, hc⟩
      obtain ⟨z, hz⟩ := push_surjective x.1 (forgetLast c).1 R hR (by
        have : d (forgetLast c) < R / 2 := hc; simp only [d] at this; linarith) (c.1 (Fin.last n))
      have hz' : ∀ i, z ≠ x.1 i := by
        intro i e
        have h1 : h (forgetLast c).1 z = c.1 (Fin.last n) := hz
        rw [e, hbase] at h1
        exact absurd (c.2 h1) (Fin.castSucc_ne_last i)
      refine ⟨⟨⟨forgetLast c, hc⟩, ⟨z, hz'⟩⟩, Subtype.ext (Subtype.ext ?_)⟩
      show Fin.snoc (α := fun _ => ℂ) (Fin.init c.1) (h (forgetLast c).1 z) = c.1
      rw [show h (forgetLast c).1 z = c.1 (Fin.last n) from hz]
      exact Fin.snoc_init_self (α := fun _ => ℂ) c.1
  let e := Equiv.ofBijective Ψ hΨb
  have he1 : ∀ c, ((e.symm c).1 : Conf n ℂ) = forgetLast c.1 := by
    intro c
    have := hΨ1 (e.symm c)
    rw [show Ψ (e.symm c) = c from e.apply_symm_apply c] at this
    exact this.symm
  have he2 : ∀ c, h (forgetLast c.1).1 (e.symm c).2.1 = c.1.1 (Fin.last n) := by
    intro c
    have := hΨ2 (e.symm c)
    rw [show Ψ (e.symm c) = c from e.apply_symm_apply c, he1] at this
    exact this.symm
  -- the inverse is continuous: a Lipschitz-type estimate
  have hζ : Continuous fun c : {c : Conf (n + 1) ℂ // forgetLast c ∈ U} => (e.symm c).2.1 := by
    let L : {c : Conf (n + 1) ℂ // forgetLast c ∈ U} → Fin (n + 1) → ℂ := fun c => c.1.1
    have hL : Continuous L := continuous_subtype_val.comp continuous_subtype_val
    rw [continuous_iff_continuousAt]
    intro c
    rw [ContinuousAt, tendsto_iff_norm_sub_tendsto_zero]
    have bound : ∀ c', ‖(e.symm c').2.1 - (e.symm c).2.1‖ ≤
        2 * (‖L c' (Fin.last n) - L c (Fin.last n)‖ +
          ∑ i : Fin n, ‖L c' i.castSucc - L c i.castSucc‖) := by
      intro c'
      set z' := (e.symm c').2.1
      set z := (e.symm c).2.1
      have E' := he2 c'
      have E := he2 c
      simp only [h] at E' E
      have hy' : forgetLast c'.1 ∈ U := c'.2
      have key : z' - z = (L c' (Fin.last n) - L c (Fin.last n)) -
          (pushShift x.1 (forgetLast c'.1).1 R z' - pushShift x.1 (forgetLast c'.1).1 R z) -
          (pushShift x.1 (forgetLast c'.1).1 R z - pushShift x.1 (forgetLast c.1).1 R z) := by
        simp only [L]; linear_combination E' - E
      have h1 := hlip _ hy' z' z
      have h2 := (pushShift_estimates x.1 (forgetLast c'.1).1 R hR).2.1 (forgetLast c.1).1 z
      have h3 : ‖z' - z‖ ≤ ‖L c' (Fin.last n) - L c (Fin.last n)‖ + 1 / 2 * ‖z' - z‖ +
          ∑ i : Fin n, ‖L c' i.castSucc - L c i.castSucc‖ := by
        nth_rewrite 1 [key]
        refine (norm_sub_le _ _).trans ?_
        refine add_le_add ((norm_sub_le _ _).trans (add_le_add le_rfl h1)) ?_
        exact h2
      linarith
    refine squeeze_zero (fun _ => norm_nonneg _) bound ?_
    have hc : Continuous fun c' : {c : Conf (n + 1) ℂ // forgetLast c ∈ U} =>
        2 * (‖L c' (Fin.last n) - L c (Fin.last n)‖ + ∑ i : Fin n, ‖L c' i.castSucc - L c i.castSucc‖) := by
      fun_prop
    have := hc.tendsto c
    simpa using this
  let Φ : {c : Conf (n + 1) ℂ // forgetLast c ∈ U} ≃ₜ (U × {z : ℂ // ∀ i, z ≠ x.1 i}) :=
    { toEquiv := e.symm
      continuous_toFun := by
        have : (e.symm : _ → _) = fun c => (⟨forgetLast c.1, c.2⟩, ⟨(e.symm c).2.1, (e.symm c).2.2⟩) := by
          funext c; ext1
          · exact Subtype.ext (he1 c)
          · rfl
        show Continuous (e.symm : _ → _)
        rw [this]
        refine Continuous.prodMk ?_ (continuous_induced_rng.2 hζ)
        refine continuous_induced_rng.2 (continuous_induced_rng.2 (continuous_pi fun i => ?_))
        exact (continuous_apply i.castSucc).comp (continuous_subtype_val.comp continuous_subtype_val)
      continuous_invFun := hΨc }
  exact ⟨U, hU, hxU, Φ, he1⟩

end QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

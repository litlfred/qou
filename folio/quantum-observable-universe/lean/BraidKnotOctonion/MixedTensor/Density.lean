import BraidKnotOctonion.MixedTensor.TraceFormula
import BraidKnotOctonion.QuantumGLHWDensity
import BraidKnotOctonion.QuantumGLHWDimEq
import HeckeTemperleyLieb.NumSYTPos

/-!
# Density on the highest-weight spaces of a summand

Let `S` be a direct summand of a tensor power of `V = K^d`, `q` not a root of unity, and `com S` the operators that commute
with `U_q(gl_d)`.

* `exists_hwEnd_eq`: every family of endomorphisms of the spaces `hw S μ` comes from an operator in `com S`.
* `eq_zero_of_hwEnd`: an operator in `com S` that vanishes on all `hw S μ` is `0`.
* `IsMU T μ u φ`: `T` is `φ ⊗ u` on `hw S μ` and `0` on the other highest-weight spaces. There is exactly one
  such operator (`exists_isMU`), and these operators span `com S` (`mem_of_isMU`).
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MixedTensor

open Finset QOU.IwahoriHecke.TensorEmbedGL QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.QuantumGL QOU.SchurWeyl
open GenericParameter

variable {K : Type*} [Field K] {d : ℕ} [NeZero d] {A : Type*} {S : URep K d A} {q : K} (hq : q ≠ 0)
  (hgen : NotRootOfUnity q)

include hq hgen

omit [NeZero d] in
theorem hw_word_of (M : ℕ) (μ : Fin d → ℕ) : hw (word q q⁻¹ (M + 1)) μ = hwSpaceOf q q⁻¹ M μ := by
  rw [hw_word hq hgen, hwSpaceOf_inv_eq]

omit [NeZero d] in
theorem hw_eq_bot_of_not_occ {M : ℕ} (e : Summand S (word q q⁻¹ (M + 1))) {μ : Fin d → ℕ} (hμ : μ ∉ occWeights d M) :
    hw S μ = ⊥ := by
  have h1 : hwSpace q M μ = ⊥ := by
    by_contra h; exact hμ (mem_occWeights_of_ne_bot h)
  refine (Submodule.eq_bot_iff _).2 fun v hv => ?_
  have h2 := e.inc_hom.map_hw hv
  rw [hw_word hq hgen, h1, Submodule.mem_bot] at h2
  rw [← e.prj_inc v, h2, map_zero]

theorem exists_hwEnd_eq_succ {M : ℕ} (e : Summand S (word q q⁻¹ (M + 1))) (F : ∀ μ, Module.End K (hw S μ)) :
    ∃ T : com S, ∀ μ, hwEnd S μ T = F μ := by
  have hi : ∀ (μ : Fin d → ℕ) v, v ∈ hw S μ → e.inc v ∈ hwSpaceOf q q⁻¹ M μ := fun μ v hv => by
    rw [← hw_word_of hq hgen]; exact e.inc_hom.map_hw hv
  have hp : ∀ (μ : Fin d → ℕ) v, v ∈ hwSpaceOf q q⁻¹ M μ → e.prj v ∈ hw S μ := fun μ v hv => by
    rw [← hw_word_of hq hgen] at hv; exact e.prj_hom.map_hw hv
  obtain ⟨x, hx⟩ := hwRes_surjective (d := d) q hq hgen M fun μ =>
    (e.inc.restrict (hi μ.1)) ∘ₗ F μ.1 ∘ₗ (e.prj.restrict (hp μ.1))
  have hx' : IsHom (word (d := d) q q⁻¹ (M + 1)) (word q q⁻¹ (M + 1)) (rho d q hq M x) :=
    ⟨fun i j hij v => LinearMap.congr_fun (rhoGL_commute_raise q q⁻¹ _ M hij x) v,
      fun i j hij v => LinearMap.congr_fun (rhoGL_commute_lower q q⁻¹ _ M hij x) v,
      fun h v => LinearMap.congr_fun (rhoGL_commute_cartan q q⁻¹ _ M h x) v⟩
  refine ⟨⟨e.prj ∘ₗ rho d q hq M x ∘ₗ e.inc, e.prj_hom.comp (hx'.comp e.inc_hom)⟩, fun μ => ?_⟩
  refine LinearMap.ext fun v => Subtype.ext ?_
  by_cases hμ : μ ∈ occWeights d M
  · have h1 := congrArg (fun g => ((g ⟨μ, hμ⟩) ⟨e.inc v, hi μ v v.2⟩ : Tensor K d (M + 1))) hx
    change e.prj (rho d q hq M x (e.inc v)) = _
    refine (congrArg e.prj h1).trans ?_
    change e.prj (e.inc (F μ ⟨e.prj (e.inc v), _⟩)) = _
    rw [e.prj_inc]
    exact congrArg (fun w => (F μ w : A → K)) (Subtype.ext (e.prj_inc v))
  · have h1 := hw_eq_bot_of_not_occ hq hgen e hμ
    have h2 : ∀ w : hw S μ, w = 0 := fun w => Subtype.ext ((Submodule.mem_bot K).1 (h1.le w.2))
    rw [h2 (hwEnd S μ _ v), h2 (F μ v)]

theorem eq_zero_of_hwEnd_succ {M : ℕ} (e : Summand S (word q q⁻¹ (M + 1))) (T : com S) (h : ∀ μ, hwEnd S μ T = 0) :
    T = 0 := by
  obtain ⟨a, ha⟩ := exists_hecke hq hgen M e T
  have h1 : hwRes (d := d) q hq M a = 0 := by
    funext μ
    refine LinearMap.ext fun v => Subtype.ext ?_
    rw [hwRes_apply]
    refine (LinearMap.congr_fun ha (v : Tensor K d (M + 1))).trans ?_
    have hv := (hw_word_of hq hgen M μ.1).ge v.2
    have h2 := congrArg Subtype.val (LinearMap.congr_fun (h μ.1) ⟨_, e.prj_hom.map_hw hv⟩)
    change T.1 (e.prj v) = 0 at h2
    change e.inc (T.1 (e.prj v)) = 0
    rw [h2, map_zero]
  have h2 := rho_eq_zero_of_hwRes q hq hgen M h1
  refine Subtype.ext (LinearMap.ext fun v => ?_)
  have h3 := LinearMap.congr_fun (ha.symm.trans h2) (e.inc v)
  change e.inc (T.1 (e.prj (e.inc v))) = 0 at h3
  rw [e.prj_inc] at h3
  rw [← e.prj_inc (T.1 v), h3, map_zero]; rfl

omit [NeZero d] hq hgen in
theorem hw_word_zero {S : URep K d A} (e : Summand S (word q q⁻¹ 0)) : hw S 0 = ⊤ := by
  have hinj : Function.Injective e.inc := Function.LeftInverse.injective e.prj_inc
  refine eq_top_iff.2 fun v _ => ⟨fun h a => ?_, fun i j hij => hinj ?_⟩
  · have h1 : (fun a => S.wt h a * v a) = v := hinj <| by
      rw [e.inc_hom.wt]
      funext a
      change (∏ k : Fin 0, h (a k)) * _ = _
      rw [Fin.prod_univ_zero, one_mul]
    simp only [Pi.zero_apply, pow_zero, prod_const_one, one_mul]
    exact congrFun h1 a
  · rw [e.inc_hom.up i j hij, map_zero]
    change endOf K d 0 (raiseOp q q⁻¹ i j) _ = 0
    rw [endOf_raiseOp_zero, LinearMap.zero_apply]

omit [NeZero d] in
theorem hw_word_zero_ne {S : URep K d A} (e : Summand S (word q q⁻¹ 0)) {μ : Fin d → ℕ} (hμ : μ ≠ 0) : hw S μ = ⊥ := by
  refine (Submodule.eq_bot_iff _).2 fun v hv => funext fun a => ?_
  by_contra hne
  obtain ⟨x, hx⟩ := Function.ne_iff.1 hμ
  have h0 : v ∈ hw S 0 := by rw [hw_word_zero e]; trivial
  have h1 := mul_right_cancel₀ hne ((h0.1 (fun y => if y = x then q else 1) a).symm.trans
    (hv.1 (fun y => if y = x then q else 1) a))
  simp only [Pi.zero_apply, pow_zero, ite_pow, one_pow, prod_ite_eq', mem_univ, if_true] at h1
  exact hx (pow_left_injective hq hgen ((h1.symm.trans (pow_zero q).symm : q ^ μ x = q ^ 0)))

/-- **Density.** -/
theorem exists_hwEnd_eq : ∀ {N : ℕ} (_ : Summand S (word q q⁻¹ N)) (F : ∀ μ, Module.End K (hw S μ)),
    ∃ T : com S, ∀ μ, hwEnd S μ T = F μ
  | M + 1, e, F => exists_hwEnd_eq_succ hq hgen e F
  | 0, e, F => by
    have h0 := hw_word_zero e
    have hinj : Function.Injective e.inc := Function.LeftInverse.injective e.prj_inc
    have hup : ∀ i j : Fin d, (j : ℕ) = i + 1 → ∀ v, S.up i j v = 0 := fun i j hij v =>
      (show v ∈ hw S 0 by rw [h0]; trivial).2 i j hij
    have hdn : ∀ i j : Fin d, (j : ℕ) = i + 1 → ∀ v, S.dn i j v = 0 := fun i j hij v => hinj <| by
      rw [e.inc_hom.dn i j hij, map_zero]
      change endOf K d 0 (lowerOp q q⁻¹ i j) _ = 0
      rw [endOf_lowerOp_zero, LinearMap.zero_apply]
    have hwt : ∀ h (v : A → K), (fun a => S.wt h a * v a) = v := fun h v => funext fun a => by
      have := (show v ∈ hw S 0 by rw [h0]; trivial).1 h a
      simpa only [Pi.zero_apply, pow_zero, prod_const_one, one_mul] using this
    let i : (A → K) →ₗ[K] hw S 0 := LinearMap.codRestrict _ LinearMap.id fun v => by rw [h0]; trivial
    refine ⟨⟨(hw S 0).subtype ∘ₗ F 0 ∘ₗ i, fun i j hij v => by rw [hup i j hij, hup i j hij, map_zero],
      fun i j hij v => by rw [hdn i j hij, hdn i j hij, map_zero], fun h v => by rw [hwt, hwt]⟩, fun μ => ?_⟩
    by_cases hμ : μ = 0
    · subst hμ; exact LinearMap.ext fun v => rfl
    · have h1 := hw_word_zero_ne hq hgen e hμ
      have h2 : ∀ w : hw S μ, w = 0 := fun w => Subtype.ext ((Submodule.mem_bot K).1 (h1.le w.2))
      exact LinearMap.ext fun v => (h2 _).trans (h2 _).symm

/-- **Faithfulness.** -/
theorem eq_zero_of_hwEnd : ∀ {N : ℕ} (_ : Summand S (word q q⁻¹ N)) (T : com S), (∀ μ, hwEnd S μ T = 0) → T = 0
  | _ + 1, e, T, h => eq_zero_of_hwEnd_succ hq hgen e T h
  | 0, e, T, h => Subtype.ext <| LinearMap.ext fun v =>
    congrArg Subtype.val (LinearMap.congr_fun (h 0) ⟨v, by rw [hw_word_zero e]; trivial⟩)

omit [NeZero d] hq hgen

/-- `T` is `x ↦ φ(x) u` on `hw S μ` and `0` on the other highest-weight spaces. -/
def IsMU (T : com S) (μ : Fin d → ℕ) (u : hw S μ) (φ : hw S μ →ₗ[K] K) : Prop :=
  hwEnd S μ T = φ.smulRight u ∧ ∀ ν, ν ≠ μ → hwEnd S ν T = 0

theorem IsMU.apply {T : com S} {μ : Fin d → ℕ} {u : hw S μ} {φ : hw S μ →ₗ[K] K} (h : IsMU T μ u φ) (x : hw S μ) :
    T.1 x = φ x • (u : A → K) := congrArg Subtype.val (LinearMap.congr_fun h.1 x)

include hq hgen in
theorem exists_isMU [NeZero d] {N : ℕ} (e : Summand S (word q q⁻¹ N)) (μ : Fin d → ℕ) (u : hw S μ) (φ : hw S μ →ₗ[K] K) :
    ∃ T : com S, IsMU T μ u φ := by
  obtain ⟨T, hT⟩ := exists_hwEnd_eq hq hgen e (Pi.single μ (φ.smulRight u))
  exact ⟨T, by rw [hT, Pi.single_eq_same], fun ν hν => by rw [hT, Pi.single_eq_of_ne hν]⟩

include hq hgen in
theorem IsMU.unique [NeZero d] {N : ℕ} (e : Summand S (word q q⁻¹ N)) {μ : Fin d → ℕ} {u : hw S μ} {φ : hw S μ →ₗ[K] K}
    {T T' : com S} (h : IsMU T μ u φ) (h' : IsMU T' μ u φ) : T = T' := by
  refine sub_eq_zero.1 (eq_zero_of_hwEnd hq hgen e _ fun ν => ?_)
  rw [map_sub, sub_eq_zero]
  by_cases hν : ν = μ
  · subst hν; rw [h.1, h'.1]
  · rw [h.2 ν hν, h'.2 ν hν]

include hq hgen in
/-- **The operators of `IsMU` span**: an operator `T` lies in a subspace `B` if `B` contains these operators for the weights
where `T` is not `0`. -/
theorem mem_of_isMU [NeZero d] [Finite A] {N : ℕ} (e : Summand S (word q q⁻¹ N)) (W : Finset (Fin d → ℕ))
    (hW : ∀ μ ∉ W, hw S μ = ⊥) (B : Submodule K (com S)) (T : com S)
    (hB : ∀ μ ∈ W, hwEnd S μ T ≠ 0 → ∀ (u : hw S μ) (φ : hw S μ →ₗ[K] K) (E : com S), IsMU E μ u φ → E ∈ B) : T ∈ B := by
  have hfin : ∀ μ, Module.Finite K (hw S μ) := fun μ => by
    have := Module.Finite.pi (R := K) (M := fun _ : A => K); infer_instance
  let b : ∀ μ, Module.Basis (Module.Free.ChooseBasisIndex K (hw S μ)) K (hw S μ) := fun μ => Module.Free.chooseBasis K _
  choose E hE using fun (μ : Fin d → ℕ) (i : Module.Free.ChooseBasisIndex K (hw S μ)) =>
    exists_isMU hq hgen e μ (b μ i) ((b μ).coord i ∘ₗ hwEnd S μ T)
  have h1 : T = ∑ μ ∈ W, ∑ i, E μ i := by
    refine sub_eq_zero.1 (eq_zero_of_hwEnd hq hgen e _ fun ν => ?_)
    rw [map_sub, sub_eq_zero, map_sum]
    by_cases hν : ν ∈ W
    · rw [sum_eq_single_of_mem ν hν fun μ _ hμ => by
        rw [map_sum]; exact sum_eq_zero fun i _ => (hE μ i).2 ν (Ne.symm hμ), map_sum]
      refine LinearMap.ext fun x => ?_
      rw [LinearMap.sum_apply]
      conv_lhs => rw [← (b ν).sum_repr (hwEnd S ν T x)]
      exact sum_congr rfl fun i _ => by rw [(hE ν i).1]; rfl
    · have h2 : ∀ w : hw S ν, w = 0 := fun w => Subtype.ext ((Submodule.mem_bot K).1 ((hW ν hν).le w.2))
      exact LinearMap.ext fun v => (h2 _).trans (h2 _).symm
  rw [h1]
  refine sum_mem fun μ hμ => ?_
  by_cases h0 : hwEnd S μ T = 0
  · have h2 : ∀ i, E μ i = 0 := fun i => eq_zero_of_hwEnd hq hgen e _ fun ν => by
      by_cases hν : ν = μ
      · subst hν
        rw [(hE ν i).1, h0, LinearMap.comp_zero]
        exact LinearMap.ext fun x => zero_smul K _
      · exact (hE μ i).2 ν hν
    rw [sum_eq_zero fun i _ => h2 i]; exact zero_mem _
  · exact sum_mem fun i _ => hB μ hμ h0 _ _ _ (hE μ i)

include hq hgen in
/-- Over a field, `V^{⊗n}` has highest-weight vectors of every dominant weight of size `n`: the
dimension count `finrank_hwSpace_eq_numSYT`. The field input of
`MixedTensor.hw_word_ne_bot`, which holds over a domain. -/
theorem hw_word_ne_bot_field [NeZero d] (n : ℕ) {μ : Fin d → ℕ} (hμ : IsDom μ) (hs : ∑ x, μ x = n) :
    hw (word q q⁻¹ n) μ ≠ ⊥ := by
  cases n with
  | zero =>
    have h0 : μ = 0 := funext fun x => (sum_eq_zero_iff.1 hs) x (mem_univ x)
    subst h0
    rw [hw_word_zero (Summand.refl _)]
    intro h
    have h1 : (fun _ => 1 : (Fin 0 → Fin d) → K) ∈ (⊥ : Submodule K _) := h ▸ Submodule.mem_top
    exact one_ne_zero (congrFun ((Submodule.mem_bot K).1 h1) Fin.elim0)
  | succ M =>
    rw [hw_word_of hq hgen]
    intro h
    have h1 := finrank_hwSpace_eq_numSYT q hq hgen M μ hμ hs
    rw [h, finrank_bot] at h1
    exact (QOU.Mathlib.numStandardYoungTableaux_pos _).ne h1

end QOU.SchurWeyl.MixedTensor

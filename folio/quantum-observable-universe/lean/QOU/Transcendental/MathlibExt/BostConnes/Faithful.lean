import QOU.Transcendental.MathlibExt.BostConnes.TorusMean
import QOU.Transcendental.MathlibExt.BostConnes.Mean
import QOU.Transcendental.MathlibExt.BostConnes.TypeOne

/-!
# The trace-like state of the Hecke algebra is faithful on the C*-algebra

Let `φ` be the state of the C*-algebra with the value `1` at the unit and `0` at the other reduced monomials.
Then `φ (x* x) = 0` only for `x = 0` (`faithful`). The proof goes through the representation on `ℓ²(ℕ*)`:

* `φ` is a mean over the diagonal coefficients of that representation, so `φ (x* x) = 0` makes the image of `x` zero
  (`fock_eq_zero`);
* the mean of a state over the torus of phases is bounded by these diagonal coefficients, so the representation on
  `ℓ²(ℕ*)` is faithful (`eq_zero_of_fock`).
-/

set_option autoImplicit false

namespace BostConnes

open Enveloping Env Per MeasureTheory Filter Topology
open scoped ComplexOrder ComplexConjugate

variable {H : Type} [Ring H] [StarRing H] [Algebra ℚ H] [StarModule ℚ H] {μ : ℕ → H} {e : QmodZ → H}
  {hb : ∀ a : H, IsBdd a}

/-- The periodic function of an element of the Hecke algebra. -/
noncomputable def avgH (B : HeckeBasis μ e) (x : H) : Per :=
  (B.basis.repr x).sum fun i q => (q : ℂ) • if i.1.1.1 = i.1.1.2 then wave i.2 else 0

/-- The periodic function of a complex combination. -/
noncomputable def avg (B : HeckeBasis μ e) : (H →₀ ℂ) →ₗ[ℂ] Per := Finsupp.linearCombination ℂ (avgH B)

theorem lin_eq_avg (B : HeckeBasis μ e) (L : Env hb →ₗ[ℂ] ℂ) (M : Per →ₗ[ℂ] ℂ)
    (h : ∀ i : RedIdx, L (ι hb (redMon μ e i)) = M (if i.1.1.1 = i.1.1.2 then wave i.2 else 0)) (v : H →₀ ℂ) :
    L (lin hb v) = M (avg B v) := by
  have h1 : ∀ x : H, L (ι hb x) = M (avgH B x) := fun x => by
    let L' : H →+ ℂ := L.toAddMonoidHom.comp (ι hb).toAddMonoidHom
    have h2 : ∀ (q : ℚ) (x : H), L' (q • x) = (q : ℂ) * L' x := fun q x =>
      (map_rat_smul L' q x).trans (Rat.smul_def q _)
    show L' x = _
    conv_lhs => rw [← B.basis.linearCombination_repr x]
    rw [Finsupp.linearCombination_apply, map_finsuppSum, avgH, map_finsuppSum]
    refine Finsupp.sum_congr fun i _ => ?_
    rw [h2, map_smul, smul_eq_mul, B.basis_apply]
    exact congrArg _ (h i)
  induction v using Finsupp.induction_linear with
  | zero => rw [map_zero, map_zero, map_zero, map_zero]
  | add v w hv hw => rw [map_add, map_add, map_add, map_add, hv, hw]
  | single x c =>
    rw [lin_single, map_smul, h1, avg, Finsupp.linearCombination_single, map_smul]

section fock

variable {π : Env hb →⋆ₐ[ℂ] (Fock →L[ℂ] Fock)}

/-- The diagonal coefficient. -/
noncomputable def diagF (hc : Continuous π) (m : ℕ+) : Env hb →L[ℂ] ℂ :=
  (innerSL ℂ (dl m)).comp ((ContinuousLinearMap.apply ℂ Fock (dl m)).comp ⟨π.toAlgHom.toLinearMap, hc⟩)

theorem diagF_apply (hc : Continuous π) (m : ℕ+) (x : Env hb) : diagF hc m x = π x (dl m) m := inner_dl m _

theorem diagF_star_mul (hc : Continuous π) (m : ℕ+) (x : Env hb) :
    diagF hc m (star x * x) = ((‖π x (dl m)‖ ^ 2 : ℝ) : ℂ) := by
  show inner ℂ (dl m) (π (star x * x) (dl m)) = _
  rw [map_mul, map_star, ContinuousLinearMap.star_eq_adjoint]
  refine (ContinuousLinearMap.adjoint_inner_right (π x) (dl m) (π x (dl m))).trans ?_
  rw [inner_self_eq_norm_sq_to_K]
  push_cast; rfl

theorem norm_diagF_le (hc : Continuous π) (m : ℕ+) (x : Env hb) : ‖diagF hc m x‖ ≤ ‖x‖ := by
  rw [diagF_apply]
  calc ‖π x (dl m) m‖ ≤ ‖π x (dl m)‖ := lp.norm_apply_le_norm two_ne_zero _ _
    _ ≤ ‖π x‖ * ‖dl m‖ := (π x).le_opNorm _
    _ ≤ ‖x‖ := by rw [norm_dl, mul_one]; exact NonUnitalStarAlgHom.norm_apply_le π x

end fock

/-- The representation on `ℓ²(ℕ*)`, extended to the C*-algebra. -/
theorem exists_fockEnv (B : HeckeBasis μ e) (hb : ∀ a : H, IsBdd a) (h18 : BostConnesProp18 H μ e) :
    ∃ (π : Env hb →⋆ₐ[ℂ] (Fock →L[ℂ] Fock)) (hc : Continuous π), ∀ (m : ℕ+) (v : H →₀ ℂ),
      diagF hc m (lin hb v) = avg B v (m : ℕ) := by
  obtain ⟨π₀, hs, hμ, he⟩ := exists_fockRep h18 Qcyc.val
  obtain ⟨π, hc, hπ⟩ := exists_extension hb π₀ hs
  refine ⟨π, hc, fun m v => lin_eq_avg B (diagF hc m).toLinearMap (ev (m : ℕ)).toLinearMap (fun i => ?_) v⟩
  show diagF hc m (ι hb (redMon μ e i)) = _
  rw [diagF_apply, hπ, fock_redMon hs hμ he]
  split_ifs
  · exact (zpow_natCast _ _).symm
  · rfl

/-- A state of the C*-algebra restricts to a state of the Hecke algebra. -/
theorem nonneg_res {P : Env hb →L[ℂ] ℂ} (hP : ∀ x, 0 ≤ P (star x * x)) (n : ℕ) (c : Fin n → ℂ) (x : Fin n → H) :
    0 ≤ ∑ i, ∑ j, conj (c i) * c j * res P (star (x i) * x j) := by
  have h1 := hP (∑ i, c i • ι hb (x i))
  rw [← sum_star_mul] at h1
  simpa only [res_apply, map_mul, ι_star] using h1

theorem redMon_eq {i : RedIdx} (B : HeckeBasis μ e) (h : i.1.1.1 = i.1.1.2) : redMon μ e i = e i.2 := by
  obtain ⟨⟨⟨a, b⟩, ha, hb, hab⟩, γ⟩ := i
  obtain rfl : a = b := h
  obtain rfl : a = 1 := by simpa using hab
  exact mon_one_one B γ

section

variable {π : Env hb →⋆ₐ[ℂ] (Fock →L[ℂ] Fock)} {hc : Continuous π}

/-- **The mean of the diagonal coefficients controls them.** -/
theorem fock_eq_zero {B : HeckeBasis μ e} {φ : Env hb →L[ℂ] ℂ} (h0 : ∀ v, φ (lin hb v) = meanP (avg B v))
    (hπ : ∀ (m : ℕ+) (v : H →₀ ℂ), diagF hc m (lin hb v) = avg B v (m : ℕ))
    {x : Env hb} (hx : φ (star x * x) = 0) (m : ℕ+) : π x (dl m) = 0 := by
  have h1 : ‖π x (dl m)‖ ^ 2 = 0 := by
    refine eq_zero_of_mean (g := fun k => ‖π x (dl k)‖ ^ 2) (fun k => sq_nonneg _) (norm_nonneg φ) (fun ε hε => ?_) m
    obtain ⟨v, hv⟩ := (denseRange_lin hb).exists_dist_lt (star x * x) hε
    rw [dist_eq_norm] at hv
    refine ⟨avg B v, fun k => ?_, ?_⟩
    · show |‖π x (dl k)‖ ^ 2 - _| < ε
      rw [← hπ, ← Complex.ofReal_re (‖π x (dl k)‖ ^ 2), ← diagF_star_mul hc, ← Complex.sub_re, ← map_sub]
      exact ((Complex.abs_re_le_norm _).trans (norm_diagF_le hc k _)).trans_lt hv
    · have h7 : φ (lin hb v) = - φ (star x * x - lin hb v) := by rw [map_sub, hx, zero_sub, neg_neg]
      rw [← h0, h7]
      refine (Complex.re_le_norm _).trans ?_
      rw [norm_neg]
      exact (φ.le_opNorm _).trans (mul_le_mul_of_nonneg_left hv.le (norm_nonneg _))
  exact norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h1)

end

/-! ### The mean over the torus -/

/-- The torus acts on the C*-algebra. -/
theorem exists_torus (B : HeckeBasis μ e) (hb : ∀ a : H, IsBdd a) (h18 : BostConnesProp18 H μ e) :
    ∃ θ : Torus → Env hb →⋆ₐ[ℂ] Env hb, (∀ x, Continuous fun z => θ z x) ∧
      ∀ z (a b : ℕ) (_ : 0 < a) (_ : 0 < b) (γ : QmodZ),
        θ z (ι hb (mon μ e a b γ)) = ((ph z a : ℂ) * conj (ph z b : ℂ)) • ι hb (mon μ e a b γ) := by
  choose θ h1 h2 using fun z => exists_twist hb h18 (isPhase_ph z)
  refine ⟨θ, fun x => mem_of_mon B (orbitSub θ) isClosed_orbitSub (fun a b ha hb' γ => ?_) x, h2⟩
  show Continuous fun z => θ z _
  simp only [h2 _ a b ha hb' γ]
  exact Continuous.smul ((continuous_subtype_val.comp (continuous_ph a)).mul
    (Complex.continuous_conj.comp (continuous_subtype_val.comp (continuous_ph b)))) continuous_const

section

variable (P : Env hb →L[ℂ] ℂ) {θ : Torus → Env hb →⋆ₐ[ℂ] Env hb} (hθ : ∀ x, Continuous fun z => θ z x)

variable (B : HeckeBasis μ e) (h : ∀ z (a b : ℕ) (_ : 0 < a) (_ : 0 < b) (γ : QmodZ),
    θ z (ι hb (mon μ e a b γ)) = ((ph z a : ℂ) * conj (ph z b : ℂ)) • ι hb (mon μ e a b γ))
include h


theorem torusMean_mon {a b : ℕ} (ha : 0 < a) (hb' : 0 < b) (γ : QmodZ) : torusMean P hθ (ι hb (mon μ e a b γ)) =
    ((Measure.haar (G := Torus)).real Set.univ : ℂ) * if a = b then P (ι hb (mon μ e a b γ)) else 0 := by
  refine (torusMean_eigen P hθ (a := a) (b := b) fun z => h z a b ha hb' γ).trans ?_
  by_cases hab : a = b
  · subst hab
    rw [if_pos rfl]
    exact congrArg (· * _) integral_ph_self
  · rw [if_neg hab, integral_ph ha hb' hab, zero_mul, mul_zero]

include B in
theorem torusMean_redMon (i : RedIdx) : torusMean P hθ (ι hb (redMon μ e i)) =
    ((Measure.haar (G := Torus)).real Set.univ : ℂ) *
      toPer e (res P) (if i.1.1.1 = i.1.1.2 then wave i.2 else 0) := by
  refine (torusMean_mon P hθ h i.1.2.1 i.1.2.2.1 i.2).trans (congrArg _ ?_)
  by_cases hab : i.1.1.1 = i.1.1.2
  · rw [if_pos hab, if_pos hab, toPer_wave, res_apply]
    exact congrArg (fun y => P (ι hb y)) (redMon_eq B hab)
  · rw [if_neg hab, if_neg hab, map_zero]

/-- The mean of a state depends only on the periodic function. -/
theorem torusMean_lin (v : H →₀ ℂ) : torusMean P hθ (lin hb v) =
    ((Measure.haar (G := Torus)).real Set.univ : ℂ) * toPer e (res P) (avg B v) :=
  lin_eq_avg B (torusMean P hθ) (((Measure.haar (G := Torus)).real Set.univ : ℂ) • toPer e (res P))
    (torusMean_redMon P hθ B h) v

end

/-- An operator that is zero on the vectors `a · cyc s` is zero. -/
theorem eq_zero_of_cyc {T : Hil H →L[ℂ] Hil H}
    (h4 : ∀ (s : States H) (a : H), T ((MathlibExt.GNS.act a (cyc s) : Pre H) : Hil H) = 0) : T = 0 := by
  let T' : Pre H →ₗ[ℂ] Hil H := T.toLinearMap.comp (UniformSpace.Completion.toComplₗᵢ (𝕜 := ℂ) (E := Pre H)).toLinearMap
  have hT' : ∀ u : Pre H, T' u = T (u : Hil H) := fun _ => rfl
  have h7 : ∀ (s : States H) (a : H) (c : ℂ),
      (Finsupp.single s (Finsupp.single a c) : Pre H) = c • MathlibExt.GNS.act a (cyc s) := fun s a c => by
    refine MathlibExt.GNS.Pre.ext' fun φ => ?_
    rw [MathlibExt.GNS.Pre.at_smul, MathlibExt.GNS.at_act]
    by_cases hφ : s = φ
    · subst hφ
      have h8 : (cyc s).at s = Finsupp.single 1 1 := Finsupp.single_eq_same
      rw [h8, MathlibExt.GNS.lmul_single, mul_one, Finsupp.smul_single, smul_eq_mul, mul_one]
      exact Finsupp.single_eq_same
    · have h8 : (cyc s).at φ = 0 := Finsupp.single_eq_of_ne' hφ
      rw [h8, map_zero, smul_zero]
      exact Finsupp.single_eq_of_ne' hφ
  have h6 : T' = 0 := by
    refine Finsupp.lhom_ext' (M := H →₀ ℂ) (R := ℂ) fun s => Finsupp.lhom_ext fun a c => ?_
    show T' (Finsupp.single s (Finsupp.single a c) : Pre H) = 0
    rw [h7, map_smul, hT', h4, smul_zero]
  refine ContinuousLinearMap.ext fun u => ?_
  exact UniformSpace.Completion.induction_on u (isClosed_eq (by fun_prop) continuous_const)
    fun u => DFunLike.congr_fun h6 u

/-- An element that every state maps to zero, also after multiplication from the right, is zero. -/
theorem eq_zero_of_states {x : Env hb}
    (h : ∀ (s : States H) (a : H), extState hb s (star (x * ι hb a) * (x * ι hb a)) = 0) : x = 0 := by
  refine Subtype.ext (eq_zero_of_cyc fun s a => ?_)
  have h3 : inner ℂ (cyc s : Hil H) ((star ((x * ι hb a : Env hb) : Hil H →L[ℂ] Hil H))
      (((x * ι hb a : Env hb) : Hil H →L[ℂ] Hil H) (cyc s : Hil H))) = 0 := h s a
  rw [ContinuousLinearMap.star_eq_adjoint, ContinuousLinearMap.adjoint_inner_right] at h3
  rw [← rep_coe hb]
  exact inner_self_eq_zero.1 h3

section

variable {π : Env hb →⋆ₐ[ℂ] (Fock →L[ℂ] Fock)} {hc : Continuous π} {B : HeckeBasis μ e}

/-- The periodic function is as small as the diagonal coefficients. -/
theorem norm_avg_le (hπ : ∀ (m : ℕ+) (v : H →₀ ℂ), diagF hc m (lin hb v) = avg B v (m : ℕ))
    {y : Env hb} (hy : π y = 0) {v : H →₀ ℂ} {δ : ℝ} (hv : ‖y - lin hb v‖ < δ) (z : ℤ) : ‖avg B v z‖ ≤ δ := by
  obtain ⟨k, -, hk⟩ := exists_pos_class (avg B v) one_pos z
  have h3 : diagF hc k y = 0 := by rw [diagF_apply, hy]; rfl
  rw [← hk, ← hπ, ← sub_zero (diagF hc k _), ← h3, ← map_sub]
  exact (norm_diagF_le hc k _).trans (by rw [norm_sub_rev]; exact hv.le)

/-- The mean of a state is zero on the kernel of the representation on `ℓ²(ℕ*)`. -/
theorem torusMean_of_fock (hπ : ∀ (m : ℕ+) (v : H →₀ ℂ), diagF hc m (lin hb v) = avg B v (m : ℕ))
    {P : Env hb →L[ℂ] ℂ} (h1 : P 1 = 1) (hP : ∀ x, 0 ≤ P (star x * x))
    {θ : Torus → Env hb →⋆ₐ[ℂ] Env hb} (hθ : ∀ x, Continuous fun z => θ z x)
    (h : ∀ z (a b : ℕ) (_ : 0 < a) (_ : 0 < b) (γ : QmodZ),
      θ z (ι hb (mon μ e a b γ)) = ((ph z a : ℂ) * conj (ph z b : ℂ)) • ι hb (mon μ e a b γ))
    {y : Env hb} (hy : π y = 0) : torusMean P hθ y = 0 := by
  have hs : IsState (toPer e (res P)) := isState_toPer' B (by rw [res_apply, map_one, h1]) (nonneg_res hP)
  refine torusMean_eq_zero P hθ (C := (Measure.haar (G := Torus)).real Set.univ) measureReal_nonneg fun ε hε => ?_
  obtain ⟨v, hv⟩ := (denseRange_lin hb).exists_dist_lt y hε
  rw [dist_eq_norm] at hv
  refine ⟨lin hb v, hv, ?_⟩
  rw [torusMean_lin P hθ B h, norm_mul, Complex.norm_real, Real.norm_of_nonneg measureReal_nonneg]
  exact mul_le_mul_of_nonneg_left (hs.norm_le (norm_avg_le hπ hy hv)) measureReal_nonneg

/-- The trivial phase acts trivially. -/
theorem apply_one_torus (B : HeckeBasis μ e) (P : Env hb →L[ℂ] ℂ) {θ : Torus → Env hb →⋆ₐ[ℂ] Env hb}
    (h : ∀ z (a b : ℕ) (_ : 0 < a) (_ : 0 < b) (γ : QmodZ),
      θ z (ι hb (mon μ e a b γ)) = ((ph z a : ℂ) * conj (ph z b : ℂ)) • ι hb (mon μ e a b γ)) (y : Env hb) :
    P (θ 1 y) = P y := by
  have h4 : Continuous (θ 1) := AddMonoidHomClass.continuous_of_bound (θ 1) 1 fun y => by
    rw [one_mul]; exact NonUnitalStarAlgHom.norm_apply_le (θ 1) y
  have h5 : P.comp ⟨(θ 1).toAlgHom.toLinearMap, h4⟩ = P := ext_mon hb B fun a b ha hb' γ => by
    show P (θ 1 _) = _
    rw [h 1 a b ha hb' γ, ph_one, ph_one, Circle.coe_one, map_one, one_mul, one_smul]
  exact DFunLike.congr_fun h5 y

/-- Every state vanishes on the kernel of the representation on `ℓ²(ℕ*)`. -/
theorem state_eq_zero (h18 : BostConnesProp18 H μ e)
    (hπ : ∀ (m : ℕ+) (v : H →₀ ℂ), diagF hc m (lin hb v) = avg B v (m : ℕ))
    {P : Env hb →L[ℂ] ℂ} (h1 : P 1 = 1) (hP : ∀ x, 0 ≤ P (star x * x)) {x : Env hb} (hx : π x = 0) :
    P (star x * x) = 0 :=
  Exists.elim (exists_torus B hb h18) fun _ h => (apply_one_torus B P h.2 _).symm.trans
    (eq_zero_of_torusMean hP h.1 (torusMean_of_fock hπ h1 hP h.1 h.2 (by rw [map_mul, hx, mul_zero])) 1)

/-- **The representation on `ℓ²(ℕ*)` is faithful on the C*-algebra.** -/
theorem eq_zero_of_fock (h18 : BostConnesProp18 H μ e)
    (hπ : ∀ (m : ℕ+) (v : H →₀ ℂ), diagF hc m (lin hb v) = avg B v (m : ℕ))
    {x : Env hb} (hx : π x = 0) : x = 0 :=
  eq_zero_of_states fun s a => state_eq_zero h18 hπ
    (by rw [← map_one (ι hb), extState_ι]; exact s.2.one) (extState_nonneg hb s) (by rw [map_mul, hx, zero_mul])

/-- **The state with the value `1` at the unit and `0` at the other reduced monomials is faithful.** -/
theorem eq_zero_of_state (h18 : BostConnesProp18 H μ e)
    (hπ : ∀ (m : ℕ+) (v : H →₀ ℂ), diagF hc m (lin hb v) = avg B v (m : ℕ)) {φ : Env hb →L[ℂ] ℂ}
    (hφ : ∀ i, φ (ι hb (redMon μ e i)) = if i.1.1.1 = i.1.1.2 ∧ i.2 = 0 then 1 else 0)
    {x : Env hb} (hx : φ (star x * x) = 0) : x = 0 := by
  have h0 : ∀ v, φ (lin hb v) = meanP (avg B v) := lin_eq_avg B φ.toLinearMap meanP fun i => by
    refine (hφ i).trans ?_
    by_cases h1 : i.1.1.1 = i.1.1.2
    · rw [if_pos h1, meanP_wave]
      by_cases h2 : i.2 = 0
      · rw [if_pos ⟨h1, h2⟩, if_pos h2]
      · rw [if_neg fun h => h2 h.2, if_neg h2]
    · rw [if_neg h1, map_zero, if_neg fun h => h1 h.1]
  refine eq_zero_of_fock h18 hπ (ext_dl fun m => ?_)
  rw [fock_eq_zero h0 hπ hx m]; rfl

end

end BostConnes

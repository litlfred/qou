/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.DirectSum.Module
import Mathlib.LinearAlgebra.Finsupp.LSum
import MathlibExt.QuantumStrings

/-!
# Kashiwara operators on integrable weight modules, over a commutative ring

`R` is a commutative ring, `q ∈ Rˣ`, and `M` a direct sum of weight spaces `V μ`, `μ ∈ Λ`, with operators `E i`,
`F i`, `i ∈ I`, that raise and lower the weight by the simple root `α i`, are locally nilpotent, and satisfy
`E i F i − F i E i = [⟨h i, μ⟩]_{qᵢ}` on `V μ`, where `qᵢ = q^{d i}`. The quantum integers `[n]_{qᵢ}`, `n ≥ 1`, are
units. Every integrable module of `U_q(𝔤)`, `𝔤` a symmetrisable Kac–Moody algebra, over `ℚ(q)` is of this form. The
relations between different `i` are not used.

* `dF i n = F iⁿ / [n]!`, the divided power.
* `fT i`, `eT i`: the Kashiwara operators, linear on `M`. `fT_strings`, `eT_strings`: if `v = Σ F⁽ⁿ⁾ uₙ` is the string
  decomposition of `v ∈ V μ`, then `f̃ v = Σ F⁽ⁿ⁺¹⁾ uₙ` and `ẽ v = Σ F⁽ⁿ⁻¹⁾ uₙ`.
* `Bar.fT`, `Bar.eT`: the Kashiwara operators commute with every bar involution of `M`.
-/

set_option autoImplicit false

namespace QuantumStrings

open UqSl2Mod QuantumWeight Finset Sl2

variable {R M I Λ : Type*} [CommRing R] [AddCommGroup M] [Module R M] [AddCommGroup Λ]

/-- An integrable weight module. -/
structure Integrable (q : Rˣ) (d : I → ℕ) (α : I → Λ) (h : I → Λ →+ ℤ) (V : Λ → Submodule R M)
    (E F : I → M →ₗ[R] M) : Prop where
  cartan : ∀ i, h i (α i) = 2
  unit : ∀ i, Units' (q ^ d i)
  E_mem : ∀ {i μ x}, x ∈ V μ → E i x ∈ V (μ + α i)
  F_mem : ∀ {i μ x}, x ∈ V μ → F i x ∈ V (μ - α i)
  E_F : ∀ {i μ x}, x ∈ V μ → E i (F i x) = F i (E i x) + qIntZ (q ^ d i) (h i μ) • x
  E_nil : ∀ i x, ∃ N, (E i ^ N) x = 0
  F_nil : ∀ i x, ∃ N, (F i ^ N) x = 0

/-- `[n]!`. -/
def fac (q : Rˣ) (n : ℕ) : R := ∏ k ∈ range n, qInt q (k + 1)

theorem fac_succ (q : Rˣ) (n : ℕ) : fac q (n + 1) = fac q n * qInt q (n + 1) := prod_range_succ _ _

theorem fac_isUnit {q : Rˣ} (hq : Units' q) (n : ℕ) : IsUnit (fac q n) := by
  induction n with
  | zero => exact isUnit_one
  | succ n ih => rw [fac_succ]; exact ih.mul (hq _ n.succ_pos)

noncomputable section

/-- The divided power `F⁽ⁿ⁾ = Fⁿ / [n]!`. -/
def divPow (q : Rˣ) (F : M →ₗ[R] M) (n : ℕ) : M →ₗ[R] M := Ring.inverse (fac q n) • F ^ n

theorem divPow_fac {q : Rˣ} (hq : Units' q) (F : M →ₗ[R] M) (n : ℕ) (x : M) :
    divPow q F n (fac q n • x) = (F ^ n) x := by
  rw [divPow, map_smul, LinearMap.smul_apply, smul_smul, Ring.mul_inverse_cancel _ (fac_isUnit hq n), one_smul]

namespace Integrable

variable {q : Rˣ} {d : I → ℕ} {α : I → Λ} {h : I → Λ →+ ℤ} {V : Λ → Submodule R M} {E F : I → M →ₗ[R] M}

/-- The weight spaces along the line `μ + ℤ α i`, as weights of quantum `sl₂`. -/
def line (H : Integrable q d α h V E F) (i : I) (μ : Λ) : Sl2 (q ^ d i) M where
  E := E i
  F := F i
  W := fun m => if (m - h i μ) % 2 = 0 then V (μ + ((m - h i μ) / 2) • α i) else ⊥
  E_mem := fun {m x} hx => by
    have h1 : (m + 2 - h i μ) % 2 = (m - h i μ) % 2 := by omega
    have h2 : (m + 2 - h i μ) / 2 = (m - h i μ) / 2 + 1 := by omega
    rw [h1, h2, add_smul, one_smul, ← add_assoc]
    split_ifs at hx ⊢
    · exact H.E_mem hx
    · rw [(Submodule.mem_bot R).1 hx, map_zero]; exact Submodule.zero_mem _
  F_mem := fun {m x} hx => by
    have h1 : (m - 2 - h i μ) % 2 = (m - h i μ) % 2 := by omega
    have h2 : (m - 2 - h i μ) / 2 = (m - h i μ) / 2 - 1 := by omega
    rw [h1, h2, sub_smul, one_smul, ← add_sub_assoc]
    split_ifs at hx ⊢
    · exact H.F_mem hx
    · rw [(Submodule.mem_bot R).1 hx, map_zero]; exact Submodule.zero_mem _
  E_F := fun {m x} hx => by
    split_ifs at hx with hm
    · rw [H.E_F hx, map_add, map_zsmul, H.cartan, smul_eq_mul]
      congr 3; omega
    · rw [(Submodule.mem_bot R).1 hx]; simp

theorem line_W (H : Integrable q d α h V E F) (i : I) (μ : Λ) (n : ℕ) :
    (H.line i μ).W (h i μ + 2 * n) = V (μ + n • α i) := by
  change (if _ then _ else _) = _
  rw [if_pos (by omega), show (h i μ + 2 * (n : ℤ) - h i μ) / 2 = n by omega, natCast_zsmul]

theorem line_W_zero (H : Integrable q d α h V E F) (i : I) (μ : Λ) : (H.line i μ).W (h i μ) = V μ := by
  have := H.line_W i μ 0; simpa using this

/-- The string family of a weight vector. -/
def str (H : Integrable q d α h V E F) (i : I) (μ : Λ) : V μ →ₗ[R] (ℕ →₀ M) :=
  have ex : ∀ v : V μ, ∃ u, (H.line i μ).IsStrings (h i μ) u (v : M) := fun v =>
    strings_exist (H.unit i) (by rw [H.line_W_zero]; exact v.2) (H.E_nil i) (H.F_nil i)
  { toFun := fun v => (ex v).choose
    map_add' := fun v w => strings_unique (H.unit i).regular (ex (v + w)).choose_spec
      ((ex v).choose_spec.add (ex w).choose_spec)
    map_smul' := fun r v => strings_unique (H.unit i).regular (ex (r • v)).choose_spec
      ((ex v).choose_spec.smul r) }

theorem str_spec (H : Integrable q d α h V E F) (i : I) (μ : Λ) (v : V μ) :
    (H.line i μ).IsStrings (h i μ) (H.str i μ v) (v : M) :=
  (strings_exist (S := H.line i μ) (H.unit i) (by rw [H.line_W_zero]; exact v.2) (H.E_nil i)
    (H.F_nil i)).choose_spec

theorem str_eq (H : Integrable q d α h V E F) {i : I} {μ : Λ} {v : V μ} {u : ℕ →₀ M}
    (hu : (H.line i μ).IsStrings (h i μ) u (v : M)) : H.str i μ v = u :=
  strings_unique (H.unit i).regular (H.str_spec i μ v) hu

/-- `Σ Fⁿ uₙ ↦ Σ G n ([n]! uₙ)` on `V μ`. -/
def shiftOp (H : Integrable q d α h V E F) (G : ℕ → M →ₗ[R] M) (i : I) (μ : Λ) : V μ →ₗ[R] M :=
  (Finsupp.lsum R fun n => fac (q ^ d i) n • G n) ∘ₗ H.str i μ

theorem divPow_eq_zero (H : Integrable q d α h V E F) (i : I) (n : ℕ) (x : M) :
    divPow (q ^ d i) (F i) n x = 0 ↔ (F i ^ n) x = 0 := by
  rw [divPow, LinearMap.smul_apply]
  exact (fac_isUnit (H.unit i) n).ringInverse.smul_eq_zero

/-- A string decomposition `v = Σ F⁽ⁿ⁾ uₙ` with divided powers. -/
structure IsDivStrings (V : Λ → Submodule R M) (E F : I → M →ₗ[R] M) (q : Rˣ) (d : I → ℕ) (α : I → Λ)
    (i : I) (μ : Λ) (u : ℕ →₀ M) (v : M) : Prop where
  mem : ∀ n : ℕ, u n ∈ V (μ + n • α i)
  highest : ∀ n : ℕ, E i (u n) = 0
  zero : ∀ n : ℕ, divPow (q ^ d i) (F i) n (u n) = 0 → u n = 0
  sum : (u.sum fun n x => divPow (q ^ d i) (F i) n x) = v

theorem unDiv (H : Integrable q d α h V E F) {i : I} {μ : Λ} {u : ℕ →₀ M} {v : M}
    (hu : IsDivStrings V E F q d α i μ u v) : ∃ w : ℕ →₀ M, (H.line i μ).IsStrings (h i μ) w v ∧
      (∀ n, fac (q ^ d i) n • w n = u n) ∧ w.support ⊆ u.support := by
  have hc : ∀ n, fac (q ^ d i) n * Ring.inverse (fac (q ^ d i) n) = 1 := fun n =>
    Ring.mul_inverse_cancel _ (fac_isUnit (H.unit i) n)
  set w : ℕ →₀ M := Finsupp.onFinset u.support (fun n => Ring.inverse (fac (q ^ d i) n) • u n) fun n hn =>
    Finsupp.mem_support_iff.2 fun h0 => hn (by change _ • u n = 0; rw [h0, smul_zero]) with hw
  have hwn : ∀ n, w n = Ring.inverse (fac (q ^ d i) n) • u n := fun n => rfl
  have hwE : ∀ n, E i (w n) = 0 := fun n => by rw [hwn, map_smul, hu.highest, smul_zero]
  have hwm : ∀ n : ℕ, w n ∈ (H.line i μ).W (h i μ + 2 * n) := fun n => by
    rw [H.line_W, hwn]; exact Submodule.smul_mem _ _ (hu.mem n)
  refine ⟨w, ⟨hwm, hwE, fun n hn => ?_, ?_⟩, fun n => by rw [hwn, smul_smul, hc, one_smul],
    Finsupp.support_onFinset_subset⟩
  · have h1 : (F i ^ n) (w n) = 0 :=
      (pow_F_eq_zero_iff (S := H.line i μ) (H.unit i).regular (H.F_nil i) (hwm n) (hwE n)).2 (Or.inl hn)
    rw [hwn, map_smul] at h1
    rw [hwn, hu.zero n h1, smul_zero]
  · rw [← hu.sum, hw, Finsupp.onFinset_sum _ fun n => map_zero _]
    exact sum_congr rfl fun n _ => map_smul _ _ _

/-- **Every weight vector has exactly one string decomposition.** -/
theorem existsUnique_strings (H : Integrable q d α h V E F) (i : I) {μ : Λ} {v : M} (hv : v ∈ V μ) :
    ∃! u, IsDivStrings V E F q d α i μ u v := by
  have hs := H.str_spec i μ ⟨v, hv⟩
  have hw : ∀ w', (H.line i μ).IsStrings (h i μ) w' v → H.str i μ ⟨v, hv⟩ = w' := fun w' hw' =>
    H.str_eq (v := ⟨v, hv⟩) hw'
  generalize H.str i μ ⟨v, hv⟩ = w at hs hw
  refine ⟨Finsupp.onFinset w.support (fun n => fac (q ^ d i) n • w n) fun n hn => Finsupp.mem_support_iff.2 fun h0 =>
    hn (by change _ • w n = 0; rw [h0, smul_zero]), ⟨fun n => ?_, fun n => ?_, fun n hn => ?_, ?_⟩, fun u hu => ?_⟩
  · have := hs.mem n
    rw [H.line_W] at this; exact Submodule.smul_mem _ (fac (q ^ d i) n) this
  · change E i (fac (q ^ d i) n • w n) = 0
    have h1 : E i (w n) = 0 := hs.highest n
    rw [map_smul, h1, smul_zero]
  · change divPow _ _ n (fac (q ^ d i) n • w n) = 0 at hn
    change fac (q ^ d i) n • w n = 0
    rw [divPow_fac (H.unit i)] at hn
    rcases (pow_F_eq_zero_iff (S := H.line i μ) (H.unit i).regular (H.F_nil i) (hs.mem n) (hs.highest n)).1 hn
      with h1 | h1
    · rw [hs.zero n h1, smul_zero]
    · rw [h1, smul_zero]
  · rw [Finsupp.onFinset_sum _ fun n => map_zero _]
    exact (sum_congr rfl fun n _ => divPow_fac (H.unit i) _ _ _).trans hs.sum
  · obtain ⟨w', hw', h1, _⟩ := H.unDiv hu
    refine Finsupp.ext fun n => ?_
    rw [← h1, ← hw w' hw']; rfl

theorem str_mem (H : Integrable q d α h V E F) (i : I) {μ : Λ} (v : V μ) (n : ℕ) :
    H.str i μ v n ∈ V (μ + n • α i) := by
  rw [← H.line_W]; exact (H.str_spec i μ v).mem n

theorem F_pow_mem (H : Integrable q d α h V E F) (i : I) {μ : Λ} {x : M} (hx : x ∈ V μ) (n : ℕ) :
    (F i ^ n) x ∈ V (μ - n • α i) := by
  induction n with
  | zero => simpa using hx
  | succ n ih =>
    rw [pow_succ', Module.End.mul_apply, succ_nsmul, ← sub_sub]; exact H.F_mem ih

variable [DecidableEq Λ]

/-- The extension of `shiftOp` to `M = ⊕ V μ`. -/
def ext (H : Integrable q d α h V E F) (hV : DirectSum.IsInternal V) (G : ℕ → M →ₗ[R] M) (i : I) : M →ₗ[R] M :=
  DirectSum.toModule R Λ M (H.shiftOp G i) ∘ₗ (LinearEquiv.ofBijective (DirectSum.coeLinearMap V) hV).symm

theorem ext_apply (H : Integrable q d α h V E F) (hV : DirectSum.IsInternal V) (G : ℕ → M →ₗ[R] M) (i : I)
    {μ : Λ} (v : V μ) : H.ext hV G i v = H.shiftOp G i μ v := by
  have h1 : (LinearEquiv.ofBijective (DirectSum.coeLinearMap V) hV).symm (v : M) =
      DirectSum.lof R Λ (fun μ => V μ) μ v := by
    rw [LinearEquiv.symm_apply_eq]; exact (DirectSum.coeLinearMap_of V μ v).symm
  rw [ext, LinearMap.comp_apply, LinearEquiv.coe_coe, h1, DirectSum.toModule_lof]

/-- The Kashiwara operator `f̃ i`. -/
def fT (H : Integrable q d α h V E F) (hV : DirectSum.IsInternal V) (i : I) : M →ₗ[R] M :=
  H.ext hV (fun n => divPow (q ^ d i) (F i) (n + 1)) i

/-- The Kashiwara operator `ẽ i`. -/
def eT (H : Integrable q d α h V E F) (hV : DirectSum.IsInternal V) (i : I) : M →ₗ[R] M :=
  H.ext hV (fun n => if n = 0 then 0 else divPow (q ^ d i) (F i) (n - 1)) i

theorem ext_strings (H : Integrable q d α h V E F) (hV : DirectSum.IsInternal V) (G : ℕ → M →ₗ[R] M) {i : I}
    {μ : Λ} {u : ℕ →₀ M} {v : M} (hv : v ∈ V μ) (hu : IsDivStrings V E F q d α i μ u v) :
    H.ext hV G i v = u.sum fun n x => G n x := by
  obtain ⟨w, hw, h1, h2⟩ := H.unDiv hu
  rw [H.ext_apply hV G i ⟨v, hv⟩, shiftOp, LinearMap.comp_apply, H.str_eq (v := ⟨v, hv⟩) hw, Finsupp.lsum_apply,
    Finsupp.sum_of_support_subset _ h2 _ fun n _ => map_zero _]
  refine sum_congr rfl fun n _ => ?_
  rw [LinearMap.smul_apply, ← map_smul, h1]

/-- `f̃ Σ F⁽ⁿ⁾ uₙ = Σ F⁽ⁿ⁺¹⁾ uₙ`. -/
theorem fT_strings (H : Integrable q d α h V E F) (hV : DirectSum.IsInternal V) {i : I} {μ : Λ} {u : ℕ →₀ M} {v : M}
    (hv : v ∈ V μ) (hu : IsDivStrings V E F q d α i μ u v) :
    H.fT hV i v = u.sum fun n x => divPow (q ^ d i) (F i) (n + 1) x := H.ext_strings hV _ hv hu

/-- `ẽ Σ F⁽ⁿ⁾ uₙ = Σ_{n ≥ 1} F⁽ⁿ⁻¹⁾ uₙ`. -/
theorem eT_strings (H : Integrable q d α h V E F) (hV : DirectSum.IsInternal V) {i : I} {μ : Λ} {u : ℕ →₀ M} {v : M}
    (hv : v ∈ V μ) (hu : IsDivStrings V E F q d α i μ u v) :
    H.eT hV i v = u.sum fun n x => if n = 0 then 0 else divPow (q ^ d i) (F i) (n - 1) x := by
  rw [eT, H.ext_strings hV _ hv hu]
  refine Finsupp.sum_congr fun n _ => ?_
  split_ifs <;> rfl

/-- `f̃ i` lowers the weight by `α i`. -/
theorem fT_mem (H : Integrable q d α h V E F) (hV : DirectSum.IsInternal V) {i : I} {μ : Λ} {v : M} (hv : v ∈ V μ) :
    H.fT hV i v ∈ V (μ - α i) := by
  rw [fT, H.ext_apply hV _ i ⟨v, hv⟩, shiftOp, LinearMap.comp_apply, Finsupp.lsum_apply]
  refine Submodule.sum_mem _ fun n _ => Submodule.smul_mem _ _ (Submodule.smul_mem _ _ ?_)
  have := H.F_pow_mem i (H.str_mem i ⟨v, hv⟩ n) (n + 1)
  rwa [show μ + n • α i - (n + 1) • α i = μ - α i by rw [succ_nsmul]; abel] at this

/-- `ẽ i` raises the weight by `α i`. -/
theorem eT_mem (H : Integrable q d α h V E F) (hV : DirectSum.IsInternal V) {i : I} {μ : Λ} {v : M} (hv : v ∈ V μ) :
    H.eT hV i v ∈ V (μ + α i) := by
  rw [eT, H.ext_apply hV _ i ⟨v, hv⟩, shiftOp, LinearMap.comp_apply, Finsupp.lsum_apply]
  refine Submodule.sum_mem _ fun n _ => Submodule.smul_mem _ _ ?_
  cases n with
  | zero => rw [if_pos rfl]; exact Submodule.zero_mem _
  | succ n =>
    rw [if_neg n.succ_ne_zero, Nat.add_sub_cancel]
    refine Submodule.smul_mem _ _ ?_
    have := H.F_pow_mem i (H.str_mem i ⟨v, hv⟩ (n + 1)) n
    rwa [show μ + (n + 1) • α i - n • α i = μ + α i by rw [succ_nsmul]; abel] at this

/-! ### The bar involution -/

/-- A bar map of `M`: additive, semilinear for a ring automorphism `σ` with `σ q = q⁻¹`, commuting with `E i` and
`F i`, and preserving weights. -/
structure Bar (V : Λ → Submodule R M) (E F : I → M →ₗ[R] M) (q : Rˣ) (σ : R ≃+* R) (ψ : M ≃+ M) : Prop where
  q_inv : σ q = ((q⁻¹ : Rˣ) : R)
  smul : ∀ r x, ψ (r • x) = σ r • ψ x
  E : ∀ i x, ψ (E i x) = E i (ψ x)
  F : ∀ i x, ψ (F i x) = F i (ψ x)
  mem : ∀ {μ x}, x ∈ V μ → ψ x ∈ V μ

theorem map_qInt_inv {q : Rˣ} {σ : R ≃+* R} (hσ : σ q = ((q⁻¹ : Rˣ) : R)) (k n : ℕ) :
    σ (qInt (q ^ k) n) = qInt (q ^ k) n := by
  have h1 : σ ((q ^ k : Rˣ) : R) = (((q ^ k)⁻¹ : Rˣ) : R) := by
    rw [Units.val_pow_eq_pow_val, map_pow, hσ, ← inv_pow, Units.val_pow_eq_pow_val]
  have h2 : σ (((q ^ k)⁻¹ : Rˣ) : R) = ((q ^ k : Rˣ) : R) := by
    have h3 : σ (((q ^ k)⁻¹ : Rˣ) : R) * (((q ^ k)⁻¹ : Rˣ) : R) = 1 := by
      have h4 := congrArg σ (Units.inv_mul (q ^ k)).symm
      rw [map_mul, h1, map_one] at h4; exact h4.symm
    calc _ = σ (((q ^ k)⁻¹ : Rˣ) : R) * ((((q ^ k)⁻¹ : Rˣ) : R) * ((q ^ k : Rˣ) : R)) := by
          rw [Units.inv_mul, mul_one]
      _ = _ := by rw [← mul_assoc, h3, one_mul]
  induction n with
  | zero => exact map_zero σ
  | succ n ih =>
    conv_lhs => rw [qInt_succ]
    rw [map_add, map_mul, map_pow, h1, h2, ih, qInt_succ']

theorem map_fac {q : Rˣ} {σ : R ≃+* R} (hσ : σ q = ((q⁻¹ : Rˣ) : R)) (k n : ℕ) :
    σ (fac (q ^ k) n) = fac (q ^ k) n := by
  rw [fac, map_prod]; exact prod_congr rfl fun j _ => map_qInt_inv hσ k _

namespace Bar

variable {σ : R ≃+* R} {ψ : M ≃+ M}

omit [DecidableEq Λ] [AddCommGroup Λ] in
theorem F_pow (B : Bar V E F q σ ψ) (i : I) (n : ℕ) (x : M) : ψ ((F i ^ n) x) = (F i ^ n) (ψ x) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pow_succ', Module.End.mul_apply, B.F, ih, Module.End.mul_apply]

omit [DecidableEq Λ] in
/-- The divided powers are bar-invariant. -/
theorem divPow (H : Integrable q d α h V E F) (B : Bar V E F q σ ψ) (i : I) (n : ℕ) (x : M) :
    ψ (divPow (q ^ d i) (F i) n x) = QuantumStrings.divPow (q ^ d i) (F i) n (ψ x) := by
  have hu := fac_isUnit (H.unit i) n
  have h1 : σ (Ring.inverse (fac (q ^ d i) n)) = Ring.inverse (fac (q ^ d i) n) := by
    refine hu.mul_left_cancel ?_
    rw [Ring.mul_inverse_cancel _ hu]
    have h2 := congrArg σ (Ring.mul_inverse_cancel _ hu)
    rwa [map_mul, map_fac B.q_inv, map_one] at h2
  rw [QuantumStrings.divPow, LinearMap.smul_apply, B.smul, h1, B.F_pow]; rfl

omit [DecidableEq Λ] in
/-- The bar map carries the string decomposition of `v` to that of `ψ v`. -/
theorem strings (H : Integrable q d α h V E F) (B : Bar V E F q σ ψ) {i : I} {μ : Λ} {u : ℕ →₀ M} {v : M}
    (hu : IsDivStrings V E F q d α i μ u v) : IsDivStrings V E F q d α i μ (u.mapRange ψ (map_zero ψ)) (ψ v) where
  mem n := by rw [Finsupp.mapRange_apply]; exact B.mem (hu.mem n)
  highest n := by rw [Finsupp.mapRange_apply, ← B.E, hu.highest, map_zero]
  zero n hn := by
    rw [Finsupp.mapRange_apply, ← B.divPow H] at hn
    rw [Finsupp.mapRange_apply, hu.zero n ((map_eq_zero_iff ψ ψ.injective).1 hn), map_zero]
  sum := by
    rw [Finsupp.sum_mapRange_index fun n => map_zero _, ← hu.sum, map_finsuppSum]
    exact Finsupp.sum_congr fun n _ => (B.divPow H i n _).symm

theorem ext_comm (H : Integrable q d α h V E F) (hV : DirectSum.IsInternal V) (B : Bar V E F q σ ψ)
    (G : ℕ → M →ₗ[R] M) (hG : ∀ n x, ψ (G n x) = G n (ψ x)) (i : I) (x : M) :
    ψ (H.ext hV G i x) = H.ext hV G i (ψ x) := by
  have hx : x ∈ ⨆ μ, V μ := by rw [hV.submodule_iSup_eq_top]; exact Submodule.mem_top
  induction hx using Submodule.iSup_induction' with
  | zero => rw [map_zero, map_zero, map_zero]
  | add x y _ _ hx hy => rw [map_add, map_add, map_add, map_add, hx, hy]
  | mem μ v hv =>
    obtain ⟨u, hu, -⟩ := H.existsUnique_strings i hv
    rw [H.ext_strings hV G hv hu, H.ext_strings hV G (B.mem hv) (B.strings H hu),
      Finsupp.sum_mapRange_index fun n => map_zero _, map_finsuppSum]
    exact Finsupp.sum_congr fun n _ => hG n _

/-- **The bar map commutes with `f̃ i`.** -/
theorem fT (H : Integrable q d α h V E F) (hV : DirectSum.IsInternal V) (B : Bar V E F q σ ψ) (i : I) (x : M) :
    ψ (H.fT hV i x) = H.fT hV i (ψ x) := B.ext_comm H hV _ (fun n x => B.divPow H i (n + 1) x) i x

/-- **The bar map commutes with `ẽ i`.** -/
theorem eT (H : Integrable q d α h V E F) (hV : DirectSum.IsInternal V) (B : Bar V E F q σ ψ) (i : I) (x : M) :
    ψ (H.eT hV i x) = H.eT hV i (ψ x) := by
  refine B.ext_comm H hV _ (fun n x => ?_) i x
  split_ifs
  · exact map_zero ψ
  · exact B.divPow H i _ x

end Bar

end Integrable

end

end QuantumStrings

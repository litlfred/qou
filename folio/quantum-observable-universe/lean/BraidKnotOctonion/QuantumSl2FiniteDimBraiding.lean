import BraidKnotOctonion.QuantumSl2CompletionEmbedding
import MathlibExt.UqSl2CompleteReducibility
import Mathlib.LinearAlgebra.Lagrange
import Mathlib.Data.Int.Interval

/-!
# The R-matrix braiding on finite-dimensional type-1 modules of `U_q(sl₂)`

Let `𝕜` be a field with `2 ≠ 0`, `q = s²` with `s ∈ 𝕜ˣ` not a root of unity. By complete
reducibility, `k` is diagonalisable on every finite-dimensional module, so a module of type 1 (no
weight `−qⁿ`) is a weight module (`exists_wtRep`). The results of `QuantumSl2WeightRMatrix` and
`QuantumSl2WeightBraidAction` then hold with no hypothesis beyond "finite-dimensional of type 1":

* `finiteDim_yang_baxter`: `R₁₂ R₁₃ R₂₃ = R₂₃ R₁₃ R₁₂` on any three such modules;
* `finiteDim_braiding`: `σ_i ↦ Ř = P R` on the factors `i, i + 1` is a homomorphism from the braid
  group on `n + 2` strands to `GL(M^{⊗(n+2)})`, for every such `M` and every `n`
  [kassel1995, Ch. X.6 and XVII]. Different factors are the case `M = M₁ ⊕ ⋯ ⊕ M_r` (`rOp_dsum`);
* `rMatrix_braiding_structure`: the universal R-matrix, one element of the completed tensor square,
  is quasitriangular and satisfies Yang–Baxter, and `Ř` above is the flip of its action;
* `uq_rMatrix_braiding_structure`: the previous theorem together with the embedding of `U_q(sl₂)` and
  its tensor powers in the completions and the two Hecke channels on the fundamental module.

The field is used only here, to produce the weight decomposition that the ring theorems take as
their hypothesis. Over `ℤ[q, q⁻¹]` it can fail: in `V_0 ⊕ V_2`, with weight vectors `v` and
`w₂, w₀, w₋₂`, the submodule spanned by `v + w₂`, `(q² − 1) w₂`, `[2] w₂`, `w₀`, `w₋₂` is stable but does
not contain `w₂`, so it is not the sum of its weight spaces.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VII–VIII, X.6, XVII
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2 UqSl2Mod
open scoped TensorProduct

variable {𝕜 : Type*} [Field 𝕜] {s si : 𝕜} {W : Type*} [AddCommGroup W] [Module 𝕜 W]

/-- `q = s²` as a unit. -/
def qUnit (hsi : s * si = 1) : 𝕜ˣ :=
  ⟨s ^ 2, si ^ 2, sq_mul_sq hsi, by rw [mul_comm]; exact sq_mul_sq hsi⟩

/-- `RepIn` data on a module, as the structure `QRep` of `MathlibExt`. -/
def RepIn.toQRep (hsi : s * si = 1) (ρ : RepIn (s ^ 2) (si ^ 2) (Module.End 𝕜 W)) :
    QRep (qUnit hsi) W where
  e := ρ.E
  f := ρ.F
  k := ρ.Kp
  kinv := ρ.Km
  k_kinv := ρ.Kp_Km
  kinv_k := ρ.Km_Kp
  ke := by
    change _ = (s ^ 2) ^ 2 • _
    rw [← smul_mul_assoc, ← ρ.KE, mul_assoc, ρ.Km_Kp, mul_one]
  kf := by
    change (s ^ 2) ^ 2 • _ = _
    rw [ρ.Kp_F, smul_smul, ← mul_pow, sq_mul_sq hsi, one_pow, one_smul]
  ef := ρ.EF

/-- `s` is not a root of unity. -/
def Generic (s : 𝕜) : Prop := ∀ n : ℕ, 0 < n → s ^ n ≠ 1

/-- **Type 1**: no weight is `−qⁿ`, `n ≥ 0`. -/
def IsTypeOne (ρ : RepIn (s ^ 2) (si ^ 2) (Module.End 𝕜 W)) : Prop :=
  ∀ (n : ℕ) (x : W), ρ.Kp x = (-(s ^ 2) ^ n) • x → x = 0

lemma Generic.sq (hs : Generic s) (hsi : s * si = 1) :
    ∀ n : ℕ, 0 < n → ((qUnit hsi : 𝕜ˣ) : 𝕜) ^ n ≠ 1 := fun n hn => by
  change (s ^ 2) ^ n ≠ 1
  rw [← pow_mul]; exact hs _ (by omega)

lemma zpowOf_inj (hs : Generic s) (hsi : s * si = 1) {a b : ℤ}
    (h : zpowOf s si hsi a = zpowOf s si hsi b) : a = b := by
  have key : ∀ {a b : ℤ}, a < b → zpowOf s si hsi a ≠ zpowOf s si hsi b := by
    intro a b hab h
    obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ b - a by omega)
    refine hs n (by omega) ?_
    have h1 : zpowOf s si hsi (b - a) = 1 := by
      rw [sub_eq_add_neg, ← zpowOf_mul, ← h, zpowOf_mul, add_neg_cancel, zpowOf_zero]
    rw [hn] at h1
    rwa [← zpowOf_natCast s si hsi n]
  rcases lt_trichotomy a b with h1 | h1 | h1
  · exact absurd h (key h1)
  · exact h1
  · exact absurd h.symm (key h1)

variable [FiniteDimensional 𝕜 W]

open Polynomial in
/-- **Every finite-dimensional type-1 module is a weight module.** -/
theorem exists_wtRep (h2 : (2 : 𝕜) ≠ 0) (hs : Generic s) (hsi : s * si = 1)
    (ρ : RepIn (s ^ 2) (si ^ 2) (Module.End 𝕜 W)) (h1 : IsTypeOne ρ) :
    ∃ ρ' : WtRep hsi (Module.End 𝕜 W), ρ'.toRepIn = ρ := by
  have hq := hs.sq hsi
  set σ := ρ.toQRep hsi
  set d := Module.finrank 𝕜 W
  set S : Finset ℤ := Finset.Icc (-(d : ℤ)) d
  set v : ℤ → 𝕜 := fun a => zpowOf s si hsi (2 * a)
  have hv : Set.InjOn v S := fun a _ b _ h => by have := zpowOf_inj hs hsi h; omega
  -- eigenvectors with weight in `S` span
  have hspan : Submodule.span 𝕜 {x : W | ∃ c ∈ S, ρ.Kp x = v c • x} = ⊤ := by
    rw [eq_top_iff, ← QRep.hwSpan_eq_top hq h2 σ]
    refine Submodule.span_le.mpr ?_
    rintro _ ⟨ε, n, w, l, h, rfl⟩
    by_cases hx : (σ.f ^ l) w = 0
    · rw [hx]; exact Submodule.zero_mem _
    refine Submodule.subset_span ⟨(n : ℤ) - 2 * l, ?_, ?_⟩
    · have hw : w ≠ 0 := by rintro rfl; exact hx (map_zero _)
      have hln : l ≤ n := by
        by_contra hlt
        obtain ⟨j, rfl⟩ : ∃ j, l = j + (n + 1) := ⟨l - (n + 1), by omega⟩
        exact hx (by rw [pow_add, Module.End.mul_apply,
          QRep.f_pow_succ_eq_zero hq h.sq h.e h.k, map_zero])
      have hd : n + 1 ≤ d := by
        have := LinearMap.finrank_le_finrank_of_injective
          (QRep.hwMap_injective hq h.sq hw h.e h.k)
        rwa [Module.finrank_fin_fun] at this
      rw [Finset.mem_Icc]; omega
    · have hε : ε = 1 := by
        rcases mul_self_eq_one_iff.mp h.sq with h3 | h3
        · exact h3
        · exfalso
          have h4 : ρ.Kp w = (-(s ^ 2) ^ n) • w := by
            have h5 : ρ.Kp w = (ε * (s ^ 2) ^ n) • w := h.k
            rw [h5, h3, neg_one_mul]
          exact hx (by rw [h1 n w h4, map_zero])
      have h4 := σ.k_f_pow_apply l w
      rw [h.k, hε, one_mul, map_smul, smul_smul] at h4
      refine h4.trans (congrArg (· • (σ.f ^ l) w) ?_)
      change (si ^ 2) ^ (2 * l) * (s ^ 2) ^ n = zpowOf s si hsi (2 * ((n : ℤ) - 2 * l))
      rw [show 2 * ((n : ℤ) - 2 * l) = -((4 * l : ℕ) : ℤ) + ((2 * n : ℕ) : ℤ) by push_cast; ring,
        ← zpowOf_mul, zpowOf_neg_natCast, zpowOf_natCast, ← pow_mul, ← pow_mul]
      congr 2; ring
  have hext : ∀ {X Y : Module.End 𝕜 W},
      (∀ c x, ρ.Kp x = v c • x → X x = Y x) → X = Y := fun {X Y} h => by
    refine LinearMap.ext_on hspan ?_
    rintro x ⟨c, -, hc⟩
    exact h c x hc
  have haev : ∀ (f : 𝕜[X]) (c : ℤ) (x : W), ρ.Kp x = v c • x →
      aeval ρ.Kp f x = f.eval (v c) • x := by
    intro f c x hc
    induction f using Polynomial.induction_on' with
    | add f g hf hg => rw [map_add, LinearMap.add_apply, hf, hg, eval_add, add_smul]
    | monomial n a =>
      have hpow : ∀ n : ℕ, (ρ.Kp ^ n) x = v c ^ n • x := by
        intro n
        induction n with
        | zero => simp
        | succ n ih => rw [pow_succ', Module.End.mul_apply, ih, map_smul, hc, smul_smul, pow_succ]
      rw [aeval_monomial, eval_monomial, Module.End.mul_apply, hpow, Module.algebraMap_end_apply,
        smul_smul]
  -- an eigenvector with weight outside `S` is zero
  have hout : ∀ c x, ρ.Kp x = v c • x → c ∉ S → x = 0 := by
    intro c x hc hcS
    have h0 : aeval ρ.Kp (∏ b ∈ S, (X - C (v b))) = 0 := by
      refine LinearMap.ext_on hspan ?_
      rintro y ⟨b, hb, hy⟩
      rw [haev _ b y hy, eval_prod, Finset.prod_eq_zero hb (by simp), zero_smul]; rfl
    have h3 := haev (∏ b ∈ S, (X - C (v b))) c x hc
    rw [h0, LinearMap.zero_apply, eq_comm, smul_eq_zero, eval_prod, Finset.prod_eq_zero_iff] at h3
    refine h3.resolve_left ?_
    rintro ⟨b, hb, hb0⟩
    rw [eval_sub, eval_X, eval_C, sub_eq_zero] at hb0
    have := zpowOf_inj hs hsi hb0
    exact hcS (by rwa [show c = b by omega])
  set P : ℤ → Module.End 𝕜 W := fun a =>
    if a ∈ S then aeval ρ.Kp (Lagrange.basis S v a) else 0
  have hP : ∀ a c x, ρ.Kp x = v c • x → P a x = if a = c then x else 0 := by
    intro a c x hc
    by_cases hcS : c ∈ S
    · by_cases ha : a ∈ S
      · simp only [P, if_pos ha]
        rw [haev _ c x hc]
        by_cases hac : a = c
        · subst hac; rw [Lagrange.eval_basis_self hv ha, one_smul, if_pos rfl]
        · rw [Lagrange.eval_basis_of_ne hac hcS, zero_smul, if_neg hac]
      · simp only [P, if_neg ha]
        rw [if_neg (by rintro rfl; exact ha hcS)]; rfl
    · rw [hout c x hc hcS, map_zero, ite_self]
  have hE : ∀ c x, ρ.Kp x = v c • x → ρ.Kp (ρ.E x) = v (c + 2) • ρ.E x := by
    intro c x hc
    have h3 : ρ.Kp (ρ.E x) = (s ^ 2) ^ 2 • ρ.E (ρ.Kp x) := LinearMap.congr_fun σ.ke x
    rw [h3, hc, map_smul, smul_smul]
    congr 1
    change _ * zpowOf s si hsi (2 * c) = zpowOf s si hsi (2 * (c + 2))
    rw [show 2 * (c + 2) = ((4 : ℕ) : ℤ) + 2 * c by push_cast; ring, ← zpowOf_mul, zpowOf_natCast,
      ← pow_mul]
  have hF : ∀ c x, ρ.Kp x = v c • x → ρ.Kp (ρ.F x) = v (c - 2) • ρ.F x := by
    intro c x hc
    have h3 : ρ.Kp (ρ.F x) = (si ^ 2) ^ 2 • ρ.F (ρ.Kp x) := LinearMap.congr_fun ρ.Kp_F x
    rw [h3, hc, map_smul, smul_smul]
    congr 1
    change _ * zpowOf s si hsi (2 * c) = zpowOf s si hsi (2 * (c - 2))
    rw [show 2 * (c - 2) = -((4 : ℕ) : ℤ) + 2 * c by push_cast; ring, ← zpowOf_mul,
      zpowOf_neg_natCast, ← pow_mul]
  refine ⟨{ toRepIn := ρ, S := S, P := P, P_mul := ?_, P_sum := ?_, Kp_P := ?_, E_P := ?_,
            F_P := ?_ }, rfl⟩
  · intro a b
    refine hext fun c x hc => ?_
    rw [Module.End.mul_apply, hP b c x hc]
    by_cases hb : b = c
    · rw [if_pos hb, hP a c x hc]
      by_cases ha : a = b
      · rw [if_pos (ha.trans hb), if_pos ha, hP a c x hc, if_pos (ha.trans hb)]
      · rw [if_neg (fun h => ha (h.trans hb.symm)), if_neg ha]; rfl
    · rw [if_neg hb, map_zero]
      by_cases ha : a = b
      · rw [if_pos ha, hP a c x hc, if_neg (fun h => hb (ha.symm.trans h))]
      · rw [if_neg ha]; rfl
  · refine hext fun c x hc => ?_
    rw [LinearMap.sum_apply, Finset.sum_congr rfl fun a _ => hP a c x hc, Finset.sum_ite_eq',
      Module.End.one_apply]
    by_cases hcS : c ∈ S
    · rw [if_pos hcS]
    · rw [if_neg hcS, hout c x hc hcS]
  · intro a
    refine hext fun c x hc => ?_
    rw [Module.End.mul_apply, LinearMap.smul_apply, hP a c x hc]
    by_cases ha : a = c
    · rw [if_pos ha, hc, ha]
    · rw [if_neg ha, map_zero, smul_zero]
  · intro a
    refine hext fun c x hc => ?_
    rw [Module.End.mul_apply, Module.End.mul_apply, hP a c x hc, hP _ _ _ (hE c x hc)]
    by_cases ha : a = c
    · rw [if_pos ha, if_pos (by omega)]
    · rw [if_neg ha, if_neg (by omega), map_zero]
  · intro a
    refine hext fun c x hc => ?_
    rw [Module.End.mul_apply, Module.End.mul_apply, hP a c x hc, hP _ _ _ (hF c x hc)]
    by_cases ha : a = c
    · rw [if_pos ha, if_pos (by omega)]
    · rw [if_neg ha, if_neg (by omega), map_zero]

omit [FiniteDimensional 𝕜 W] in
/-- The quantum factorials are units when `s` is not a root of unity. -/
lemma isUnit_qfactOf (hs : Generic s) (hsi : s * si = 1) (n : ℕ) :
    IsUnit (qfactOf (s ^ 2) (si ^ 2) n) := by
  refine isUnit_iff_ne_zero.mpr (Finset.prod_ne_zero_iff.mpr fun k _ hk => ?_)
  have h1 := qintOf_mul_sub (s ^ 2) (si ^ 2) (k + 1)
  rw [hk, zero_mul, eq_comm, sub_eq_zero] at h1
  refine hs (4 * (k + 1)) (by omega) ?_
  calc s ^ (4 * (k + 1)) = (s ^ 2) ^ (k + 1) * (s ^ 2) ^ (k + 1) := by ring
    _ = (s ^ 2) ^ (k + 1) * (si ^ 2) ^ (k + 1) := congrArg _ h1
    _ = (s * si) ^ (2 * (k + 1)) := by ring
    _ = 1 := by rw [hsi, one_pow]

lemma isUnit_sub (hs : Generic s) (hsi : s * si = 1) : IsUnit (s ^ 2 - si ^ 2) := by
  refine isUnit_iff_ne_zero.mpr fun h => hs 4 (by omega) ?_
  rw [sub_eq_zero] at h
  calc s ^ 4 = s ^ 2 * s ^ 2 := by ring
    _ = s ^ 2 * si ^ 2 := by rw [← h]
    _ = 1 := sq_mul_sq hsi

/-- **The Yang–Baxter equation on finite-dimensional type-1 modules**: there are weight
decompositions of the three modules and a bound `k` for which the truncated R-matrices are
invertible, intertwine `Δ` with `Δ^op`, and satisfy `R₁₂ R₁₃ R₂₃ = R₂₃ R₁₃ R₁₂`
[kassel1995, §VIII.2–3, Ch. XVII]. -/
theorem finiteDim_yang_baxter {U V : Type*} [AddCommGroup U] [Module 𝕜 U] [FiniteDimensional 𝕜 U]
    [AddCommGroup V] [Module 𝕜 V] [FiniteDimensional 𝕜 V] (h2 : (2 : 𝕜) ≠ 0) (hs : Generic s)
    (hsi : s * si = 1) (ρ : RepIn (s ^ 2) (si ^ 2) (Module.End 𝕜 U))
    (σ : RepIn (s ^ 2) (si ^ 2) (Module.End 𝕜 V)) (τ : RepIn (s ^ 2) (si ^ 2) (Module.End 𝕜 W))
    (hρ : IsTypeOne ρ) (hσ : IsTypeOne σ) (hτ : IsTypeOne τ) :
    ∃ (ρ' : WtRep hsi (Module.End 𝕜 U)) (σ' : WtRep hsi (Module.End 𝕜 V))
      (τ' : WtRep hsi (Module.End 𝕜 W)) (k : ℕ),
      ρ'.toRepIn = ρ ∧ σ'.toRepIn = σ ∧ τ'.toRepIn = τ ∧ IsUnit (rmat ρ' σ' k) ∧
      rmat ρ' σ' k * (ρ.E ⊗ₜ[𝕜] σ.Kp + 1 ⊗ₜ[𝕜] σ.E) =
        (ρ.Kp ⊗ₜ[𝕜] σ.E + ρ.E ⊗ₜ[𝕜] 1) * rmat ρ' σ' k ∧
      rmat ρ' σ' k * (ρ.F ⊗ₜ[𝕜] 1 + ρ.Km ⊗ₜ[𝕜] σ.F) =
        (1 ⊗ₜ[𝕜] σ.F + ρ.F ⊗ₜ[𝕜] σ.Km) * rmat ρ' σ' k ∧
      rmat ρ' σ' k * (ρ.Kp ⊗ₜ[𝕜] σ.Kp) = (ρ.Kp ⊗ₜ[𝕜] σ.Kp) * rmat ρ' σ' k ∧
      l12 (rmat ρ' σ' k) * l13 (rmat ρ' τ' k) * l23 (rmat σ' τ' k) =
        l23 (rmat σ' τ' k) * l13 (rmat ρ' τ' k) * l12 (rmat ρ' σ' k) := by
  obtain ⟨ρ', rfl⟩ := exists_wtRep h2 hs hsi ρ hρ
  obtain ⟨σ', rfl⟩ := exists_wtRep h2 hs hsi σ hσ
  obtain ⟨τ', rfl⟩ := exists_wtRep h2 hs hsi τ hτ
  obtain ⟨a, ha⟩ := ρ'.exists_nil
  obtain ⟨b, hb⟩ := σ'.exists_nil
  obtain ⟨c, hc⟩ := τ'.exists_nil
  have hu := isUnit_sub hs hsi
  have hE := (ha.mono (show a ≤ a + b + c by omega)).1
  have hF := (hb.mono (show b ≤ a + b + c by omega)).2
  have hi : ∀ j < a + b + c, IsUnit (qfactOf (s ^ 2) (si ^ 2) (j + 1)) := fun j _ =>
    isUnit_qfactOf hs hsi _
  exact ⟨ρ', σ', τ', a + b + c, rfl, rfl, rfl, isUnit_rmat ρ' σ' hE, rmat_E ρ' σ' hu hE hi,
    rmat_F ρ' σ' hu hF hi, rmat_Kp ρ' σ' _,
    yang_baxter ρ' σ' τ' hu hE (hc.mono (by omega)).2 (isUnit_qfactOf hs hsi _)⟩

section Braid

open HeckeTemperleyLieb.YangBaxterBraidAction QOU.MathlibExt.Braid QOU.UqSl2

universe u

variable {𝕜 : Type u} [Field 𝕜] {s si : 𝕜}

/-- **The braid representation on finite-dimensional type-1 modules**: for every such `M` and
every `n`, `σ_i ↦ Ř = P R` on the factors `i, i + 1` is a homomorphism from the braid group on
`n + 2` strands to `GL(M^{⊗(n+2)})`, and `Ř` is a map of `U_q(sl₂)`-modules
[kassel1995, Ch. X.6 and XVII]. -/
theorem finiteDim_braiding {M : Type u} [AddCommGroup M]
    [Module 𝕜 M] [FiniteDimensional 𝕜 M] (h2 : (2 : 𝕜) ≠ 0) (hs : Generic s) (hsi : s * si = 1)
    (ρ : RepIn (s ^ 2) (si ^ 2) (Module.End 𝕜 M)) (hρ : IsTypeOne ρ) :
    ∃ (ρ' : WtRep hsi (Module.End 𝕜 M)) (k : ℕ), ρ'.toRepIn = ρ ∧ ρ'.Nil k ∧
      (rCheckWt ρ' ρ' k ∘ₗ Quasitriangular.endTensor M M (ρ'.tensor ρ').E =
          Quasitriangular.endTensor M M (ρ'.tensor ρ').E ∘ₗ rCheckWt ρ' ρ' k ∧
        rCheckWt ρ' ρ' k ∘ₗ Quasitriangular.endTensor M M (ρ'.tensor ρ').F =
          Quasitriangular.endTensor M M (ρ'.tensor ρ').F ∘ₗ rCheckWt ρ' ρ' k ∧
        rCheckWt ρ' ρ' k ∘ₗ Quasitriangular.endTensor M M (ρ'.tensor ρ').Kp =
          Quasitriangular.endTensor M M (ρ'.tensor ρ').Kp ∘ₗ rCheckWt ρ' ρ' k) ∧
      ∀ n, ∃ β : BraidGroup (n + 1) →* (Module.End 𝕜 (TPow 𝕜 M (n + 2)))ˣ,
        ∀ i : Fin (n + 1), ((β (σ i) : (Module.End 𝕜 (TPow 𝕜 M (n + 2)))ˣ) :
          Module.End 𝕜 (TPow 𝕜 M (n + 2))) = strand (rCheckWt ρ' ρ' k) n i := by
  obtain ⟨ρ', rfl⟩ := exists_wtRep h2 hs hsi ρ hρ
  obtain ⟨k, hk⟩ := ρ'.exists_nil
  have hu := isUnit_sub hs hsi
  have hf := isUnit_qfactOf hs hsi (2 * k)
  exact ⟨ρ', k, rfl, hk,
    rCheckWt_intertwines ρ' ρ' hu hk.1 hk.2 fun j _ => isUnit_qfactOf hs hsi _,
    fun n => ⟨weightBraidAction ρ' hu hk hf n, weightBraidAction_σ ρ' hu hk hf n⟩⟩

/-- **The braiding structure of the universal R-matrix.** For `q = s²`, `s` not a root of unity,
the element `R` of the completed tensor square of `U_q(sl₂)` is invertible, satisfies the three
quasitriangularity axioms and `R₁₂ R₁₃ R₂₃ = R₂₃ R₁₃ R₁₂`; and on every finite-dimensional type-1
module `M`, `σ_i ↦ Ř = P R` represents the braid group on `n + 2` strands on `M^{⊗(n+2)}`
[kassel1995, §VIII.2, Ch. X.6, XVII]. -/
theorem rMatrix_braiding_structure (h2 : (2 : 𝕜) ≠ 0)
    (hs : Generic s) (hsi : s * si = 1) :
    (IsUnit (universalR hsi) ∧
      (∀ x, universalR hsi * comulHat x = flipHat (comulHat x) * universalR hsi) ∧
      comulLeft (universalR hsi) = leg13 (universalR hsi) * leg23 (universalR hsi) ∧
      comulRight (universalR hsi) = leg13 (universalR hsi) * leg12 (universalR hsi) ∧
      leg12 (universalR hsi) * leg13 (universalR hsi) * leg23 (universalR hsi) =
        leg23 (universalR hsi) * leg13 (universalR hsi) * leg12 (universalR hsi)) ∧
    ∀ (M : Type u) [AddCommGroup M] [Module 𝕜 M] [FiniteDimensional 𝕜 M]
      (ρ : RepIn (s ^ 2) (si ^ 2) (Module.End 𝕜 M)), IsTypeOne ρ →
      ∃ (ρ' : WtRep hsi (Module.End 𝕜 M)) (k : ℕ), ρ'.toRepIn = ρ ∧
        rmat ρ' ρ' k = (universalR hsi).1 (⟨Module.End 𝕜 M, ρ'⟩, ⟨Module.End 𝕜 M, ρ'⟩) ∧
        ∀ n, ∃ β : BraidGroup (n + 1) →* (Module.End 𝕜 (TPow 𝕜 M (n + 2)))ˣ,
          ∀ i : Fin (n + 1), ((β (σ i) : (Module.End 𝕜 (TPow 𝕜 M (n + 2)))ˣ) :
            Module.End 𝕜 (TPow 𝕜 M (n + 2))) = strand (rCheckWt ρ' ρ' k) n i := by
  refine ⟨universalR_quasitriangular (isUnit_sub hs hsi) (isUnit_qfactOf hs hsi), ?_⟩
  intro M _ _ _ ρ hρ
  obtain ⟨ρ', k, h1, hk, -, h3⟩ := finiteDim_braiding h2 hs hsi ρ hρ
  exact ⟨ρ', k, h1, (rAt_eq ⟨Module.End 𝕜 M, ρ'⟩ ⟨Module.End 𝕜 M, ρ'⟩ (Or.inl hk.1)).symm, h3⟩

/-- Over a field, `s` not a root of unity gives the hypothesis of the embedding theorems. -/
lemma Generic.genericOn (hs : Generic s) (hsi : s * si = 1) : GenericOn (sqUnit hsi) 𝕜 :=
  fun k hk => smul_right_injective 𝕜 (sub_ne_zero.mpr (by
    change (s ^ 2) ^ k ≠ 1
    rw [← pow_mul]; exact hs _ (by omega)))

/-- **The R-matrix braiding of `U_q(sl₂)`.** Let `q = s²` in a field of characteristic other than
`2`, `s` not a root of unity, `U = U_q(sl₂)`.
1. `U`, `U ⊗ U` and `(U ⊗ U) ⊗ U` embed in `Hat1`, `Hat2` and `Hat3`, and the embeddings carry `Δ`
   to `Δ`: `Hat2` is a completion of `U ⊗ U`.
2. The universal R-matrix `R ∈ Hat2` is invertible, satisfies the three quasitriangularity axioms
   and `R₁₂ R₁₃ R₂₃ = R₂₃ R₁₃ R₁₂`.
3. On every finite-dimensional type-1 module `M`, `σ_i ↦ Ř = P R` represents the braid group on
   `n + 2` strands on `M^{⊗(n+2)}`.
4. On `V_2 ⊗ V_2` the normalised braiding `T = s Ř` satisfies `T² = (q − q⁻¹) T + 1`, with
   eigenvalues `q` and `−q⁻¹`. -/
theorem uq_rMatrix_braiding_structure (h2 : (2 : 𝕜) ≠ 0) (hs : Generic s) (hsi : s * si = 1)
    {c : 𝕜} (hc : c * (s ^ 2 - si ^ 2) = 1) :
    (Function.Injective (toHat1 hsi hc) ∧ Function.Injective (toHat2 hsi hc) ∧
      Function.Injective (toHat3 hsi hc) ∧
      ∀ x, comulHat (toHat1 hsi hc x) = toHat2 hsi hc (comul (sqUnit hsi) c x)) ∧
    (IsUnit (universalR hsi) ∧
      (∀ x, universalR hsi * comulHat x = flipHat (comulHat x) * universalR hsi) ∧
      comulLeft (universalR hsi) = leg13 (universalR hsi) * leg23 (universalR hsi) ∧
      comulRight (universalR hsi) = leg13 (universalR hsi) * leg12 (universalR hsi) ∧
      leg12 (universalR hsi) * leg13 (universalR hsi) * leg23 (universalR hsi) =
        leg23 (universalR hsi) * leg13 (universalR hsi) * leg12 (universalR hsi)) ∧
    (∀ (M : Type u) [AddCommGroup M] [Module 𝕜 M] [FiniteDimensional 𝕜 M]
      (ρ : RepIn (s ^ 2) (si ^ 2) (Module.End 𝕜 M)), IsTypeOne ρ →
      ∃ (ρ' : WtRep hsi (Module.End 𝕜 M)) (k : ℕ), ρ'.toRepIn = ρ ∧
        rmat ρ' ρ' k = (universalR hsi).1 (⟨Module.End 𝕜 M, ρ'⟩, ⟨Module.End 𝕜 M, ρ'⟩) ∧
        ∀ n, ∃ β : BraidGroup (n + 1) →*
            (Module.End 𝕜 (TPow 𝕜 M (n + 2)))ˣ,
          ∀ i : Fin (n + 1), ((β (σ i) : (Module.End 𝕜 _)ˣ) : Module.End 𝕜 _) =
            strand (rCheckWt ρ' ρ' k) n i) ∧
    (heckeR hsi ∘ₗ heckeR hsi = (s ^ 2 - si ^ 2) • heckeR hsi + LinearMap.id ∧
      heckeR hsi (vb 1 0 ⊗ₜ vb 1 0) = s ^ 2 • (vb 1 0 ⊗ₜ[𝕜] vb 1 0) ∧
      heckeR hsi (vb 1 0 ⊗ₜ vb 1 1 - si ^ 2 • (vb 1 1 ⊗ₜ vb 1 0)) =
        (-si ^ 2) • (vb 1 0 ⊗ₜ[𝕜] vb 1 1 - si ^ 2 • (vb 1 1 ⊗ₜ vb 1 0))) :=
  have hq := hs.genericOn hsi
  have h := rMatrix_braiding_structure h2 hs hsi
  ⟨⟨toHat1_injective hsi hc hq, toHat2_injective hsi hc hq, toHat3_injective hsi hc hq,
    comulHat_toHat1 hsi hc⟩, h.1, h.2, heckeR_channels hsi⟩

end Braid

end QOU.Mass.QuantumSl2.Alg

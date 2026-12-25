import BraidKnotOctonion.QuantumSl2TypeOne
import MathlibExt.UqSl2CompleteReducibility
import Mathlib.Data.Int.Interval
import Mathlib.LinearAlgebra.Eigenspace.Minpoly

/-!
# The R-matrix braiding on type-1 modules of `U_q(sl₂)`

Let `R` be a commutative ring, `q = s²` with `s ∈ Rˣ`, and let every `qⁿ − 1`, `n ≥ 1`, be a unit. A
module is of type 1 when `∏_{a ∈ S} (K − q^a) = 0` for some finite `S ⊂ ℤ`; no finiteness over `R` is
assumed. By `QuantumSl2TypeOne` it is a weight module, so the results of `QuantumSl2WeightRMatrix` and
`QuantumSl2WeightBraidAction` hold for it:

* `typeOne_yang_baxter`: `R₁₂ R₁₃ R₂₃ = R₂₃ R₁₃ R₁₂` on any three such modules;
* `typeOne_braiding`: `σ_i ↦ Ř = P R` on the factors `i, i + 1` is a homomorphism from the braid
  group on `n + 2` strands to `GL(M^{⊗(n+2)})`, for every such `M` and every `n`
  [kassel1995, Ch. X.6 and XVII]. Different factors are the case `M = M₁ ⊕ ⋯ ⊕ M_r` (`rOp_dsum`);
* `uq_rMatrix_braiding_structure`: the embedding of `U_q(sl₂)` and its tensor powers in the
  completions, the quasitriangularity and Yang–Baxter equation of the universal R-matrix, the braid
  representations, and the two Hecke channels on the fundamental module.

Over a field with `2 ≠ 0` complete reducibility gives the hypothesis for every finite-dimensional
module on which the eigenvalues of `K` are integer powers of `q` (`isTypeOneRing_of_eigenvalues`). For
`2 = 0` this fails: `K = (1 1; 0 1)`, `E = F = 0` is a module, and `K` is not diagonalisable.

The units `qⁿ − 1` cannot be dropped either: over `ℤ[q, q⁻¹]`, in `V_0 ⊕ V_2` with weight vectors `v` and
`w₂, w₀, w₋₂`, the submodule spanned by `v + w₂`, `(q² − 1) w₂`, `[2] w₂`, `w₀`, `w₋₂` is stable and satisfies
the product condition, but it does not contain `w₂`, so it is not the sum of its weight spaces.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VII–VIII, X.6, XVII
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2 UqSl2Mod
open scoped TensorProduct

section Field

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

/-- `s` not a root of unity in a field makes every `qⁿ − 1` a unit. -/
lemma Generic.unitGeneric (hs : Generic s) : UnitGeneric s := fun n hn =>
  isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr (by rw [← pow_mul]; exact hs _ (by omega)))

open Polynomial in
/-- **Every finite-dimensional module with no weight `−qⁿ` is of type 1**: `K` is killed by
`∏ (X − q^a)`, `|a| ≤ dim W`. -/
theorem isTypeOneRing_of_field (h2 : (2 : 𝕜) ≠ 0) (hs : Generic s) (hsi : s * si = 1)
    (ρ : RepIn (s ^ 2) (si ^ 2) (Module.End 𝕜 W)) (h1 : IsTypeOne ρ) : IsTypeOneRing hsi ρ := by
  have hq := hs.sq hsi
  set σ := ρ.toQRep hsi
  set d := Module.finrank 𝕜 W
  set S : Finset ℤ := Finset.Icc (-(d : ℤ)) d
  set v : ℤ → 𝕜 := fun a => zpowOf s si hsi (2 * a)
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
  refine ⟨S, LinearMap.ext_on hspan ?_⟩
  rintro x ⟨c, hcS, hc⟩
  rw [LinearMap.zero_apply]
  by_cases hx : x = 0
  · rw [hx, map_zero]
  · refine (Module.End.aeval_apply_of_hasEigenvector
      ⟨Module.End.mem_eigenspace_iff.mpr hc, hx⟩).trans ?_
    rw [eval_prod, Finset.prod_eq_zero hcS
      (by rw [eval_sub, eval_X, eval_C, sub_self]), zero_smul]

/-- **Over a field with `2 ≠ 0`**, a finite-dimensional module on which every eigenvalue of `K` is an
integer power of `q` is of type 1. -/
theorem isTypeOneRing_of_eigenvalues (h2 : (2 : 𝕜) ≠ 0) (hs : Generic s) (hsi : s * si = 1)
    (ρ : RepIn (s ^ 2) (si ^ 2) (Module.End 𝕜 W))
    (h1 : ∀ (c : 𝕜) (x : W), x ≠ 0 → ρ.Kp x = c • x → ∃ a : ℤ, c = zpowOf s si hsi (2 * a)) :
    IsTypeOneRing hsi ρ := by
  refine isTypeOneRing_of_field h2 hs hsi ρ fun n x hx => ?_
  by_contra hx0
  obtain ⟨a, ha⟩ := h1 _ x hx0 hx
  have hn : (s ^ 2) ^ n = zpowOf s si hsi (2 * (n : ℤ)) := by
    rw [← pow_mul, ← zpowOf_natCast s si hsi]; push_cast; rfl
  have h3 : zpowOf s si hsi (2 * (n : ℤ) + 2 * n) = zpowOf s si hsi (2 * a + 2 * a) := by
    rw [← zpowOf_mul, ← zpowOf_mul, ← ha, ← hn]; ring
  have h4 : a = n := by have := zpowOf_inj hs hsi h3; omega
  rw [h4, ← hn] at ha
  have h5 : (2 : 𝕜) * (s ^ 2) ^ n = 0 := by linear_combination -ha
  have hs0 : s ≠ 0 := left_ne_zero_of_mul_eq_one hsi
  exact mul_ne_zero h2 (pow_ne_zero _ (pow_ne_zero _ hs0)) h5

end Field

section Ring

variable {R : Type*} [CommRing R] {s si : R}

/-- **The Yang–Baxter equation on type-1 representations**, in three algebras over a commutative
ring: there are weight decompositions and a bound `k` for which the truncated R-matrices are
invertible, intertwine `Δ` with `Δ^op`, and satisfy `R₁₂ R₁₃ R₂₃ = R₂₃ R₁₃ R₁₂`
[kassel1995, §VIII.2–3, Ch. XVII]. A module is the case `A = Module.End R M`. -/
theorem typeOne_yang_baxter {A B C : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B]
    [Ring C] [Algebra R C] (hs : UnitGeneric s) (hsi : s * si = 1)
    (ρ : RepIn (s ^ 2) (si ^ 2) A) (σ : RepIn (s ^ 2) (si ^ 2) B) (τ : RepIn (s ^ 2) (si ^ 2) C)
    (hρ : IsTypeOneRing hsi ρ) (hσ : IsTypeOneRing hsi σ) (hτ : IsTypeOneRing hsi τ) :
    ∃ (ρ' : WtRep hsi A) (σ' : WtRep hsi B) (τ' : WtRep hsi C) (k : ℕ),
      ρ'.toRepIn = ρ ∧ σ'.toRepIn = σ ∧ τ'.toRepIn = τ ∧ IsUnit (rmat ρ' σ' k) ∧
      rmat ρ' σ' k * (ρ.E ⊗ₜ[R] σ.Kp + 1 ⊗ₜ[R] σ.E) =
        (ρ.Kp ⊗ₜ[R] σ.E + ρ.E ⊗ₜ[R] 1) * rmat ρ' σ' k ∧
      rmat ρ' σ' k * (ρ.F ⊗ₜ[R] 1 + ρ.Km ⊗ₜ[R] σ.F) =
        (1 ⊗ₜ[R] σ.F + ρ.F ⊗ₜ[R] σ.Km) * rmat ρ' σ' k ∧
      rmat ρ' σ' k * (ρ.Kp ⊗ₜ[R] σ.Kp) = (ρ.Kp ⊗ₜ[R] σ.Kp) * rmat ρ' σ' k ∧
      l12 (rmat ρ' σ' k) * l13 (rmat ρ' τ' k) * l23 (rmat σ' τ' k) =
        l23 (rmat σ' τ' k) * l13 (rmat ρ' τ' k) * l12 (rmat ρ' σ' k) := by
  obtain ⟨ρ', rfl⟩ := exists_wtRep_of_typeOne hs hsi ρ hρ
  obtain ⟨σ', rfl⟩ := exists_wtRep_of_typeOne hs hsi σ hσ
  obtain ⟨τ', rfl⟩ := exists_wtRep_of_typeOne hs hsi τ hτ
  obtain ⟨a, ha⟩ := ρ'.exists_nil
  obtain ⟨b, hb⟩ := σ'.exists_nil
  obtain ⟨c, hc⟩ := τ'.exists_nil
  have hu := hs.sub hsi
  have hE := (ha.mono (show a ≤ a + b + c by omega)).1
  have hF := (hb.mono (show b ≤ a + b + c by omega)).2
  have hi : ∀ j < a + b + c, IsUnit (qfactOf (s ^ 2) (si ^ 2) (j + 1)) := fun j _ =>
    hs.qfactOf hsi _
  exact ⟨ρ', σ', τ', a + b + c, rfl, rfl, rfl, isUnit_rmat ρ' σ' hE, rmat_E ρ' σ' hu hE hi,
    rmat_F ρ' σ' hu hF hi, rmat_Kp ρ' σ' _,
    yang_baxter ρ' σ' τ' hu hE (hc.mono (by omega)).2 (hs.qfactOf hsi _)⟩

end Ring

section Braid

open HeckeTemperleyLieb.YangBaxterBraidAction QOU.MathlibExt.Braid QOU.UqSl2

universe u

variable {R : Type u} [CommRing R] {s si : R}

/-- **The braid representation on type-1 modules**: for every such `M` and every `n`,
`σ_i ↦ Ř = P R` on the factors `i, i + 1` is a homomorphism from the braid group on `n + 2` strands to
`GL(M^{⊗(n+2)})`, and `Ř` is a map of `U_q(sl₂)`-modules [kassel1995, Ch. X.6 and XVII]. -/
theorem typeOne_braiding {M : Type u} [AddCommGroup M] [Module R M] (hs : UnitGeneric s)
    (hsi : s * si = 1) (ρ : RepIn (s ^ 2) (si ^ 2) (Module.End R M)) (hρ : IsTypeOneRing hsi ρ) :
    ∃ (ρ' : WtRep hsi (Module.End R M)) (k : ℕ), ρ'.toRepIn = ρ ∧ ρ'.Nil k ∧
      (rCheckWt ρ' ρ' k ∘ₗ Quasitriangular.endTensor M M (ρ'.tensor ρ').E =
          Quasitriangular.endTensor M M (ρ'.tensor ρ').E ∘ₗ rCheckWt ρ' ρ' k ∧
        rCheckWt ρ' ρ' k ∘ₗ Quasitriangular.endTensor M M (ρ'.tensor ρ').F =
          Quasitriangular.endTensor M M (ρ'.tensor ρ').F ∘ₗ rCheckWt ρ' ρ' k ∧
        rCheckWt ρ' ρ' k ∘ₗ Quasitriangular.endTensor M M (ρ'.tensor ρ').Kp =
          Quasitriangular.endTensor M M (ρ'.tensor ρ').Kp ∘ₗ rCheckWt ρ' ρ' k) ∧
      ∀ n, ∃ β : BraidGroup (n + 1) →* (Module.End R (TPow R M (n + 2)))ˣ,
        ∀ i : Fin (n + 1), ((β (σ i) : (Module.End R (TPow R M (n + 2)))ˣ) :
          Module.End R (TPow R M (n + 2))) = strand (rCheckWt ρ' ρ' k) n i := by
  obtain ⟨ρ', rfl⟩ := exists_wtRep_of_typeOne hs hsi ρ hρ
  obtain ⟨k, hk⟩ := ρ'.exists_nil
  have hu := hs.sub hsi
  have hf := hs.qfactOf hsi (2 * k)
  exact ⟨ρ', k, rfl, hk,
    rCheckWt_intertwines ρ' ρ' hu hk.1 hk.2 fun j _ => hs.qfactOf hsi _,
    fun n => ⟨weightBraidAction ρ' hu hk hf n, weightBraidAction_σ ρ' hu hk hf n⟩⟩

/-- `isTypeOneRing_of_eigenvalues` for a commutative ring that is a field. -/
theorem isTypeOneRing_of_isField (hR : IsField R) (h2 : (2 : R) ≠ 0) (hs : UnitGeneric s)
    (hsi : s * si = 1) (M : Type u) [AddCommGroup M] [Module R M] [Module.Finite R M]
    (ρ : RepIn (s ^ 2) (si ^ 2) (Module.End R M))
    (h1 : ∀ (c : R) (x : M), x ≠ 0 → ρ.Kp x = c • x → ∃ a : ℤ, c = zpowOf s si hsi (2 * a)) :
    IsTypeOneRing hsi ρ := by
  obtain ⟨F, hF⟩ : ∃ F : Field R, F.toCommRing = ‹CommRing R› := ⟨hR.toField, rfl⟩
  subst hF
  refine isTypeOneRing_of_eigenvalues h2 (fun n hn h => ?_) hsi ρ h1
  have h3 := hs n hn
  rw [← pow_mul, mul_comm, pow_mul, h, one_pow, sub_self] at h3
  exact not_isUnit_zero h3

/-- **The R-matrix braiding of `U_q(sl₂)`.** Let `R` be a commutative ring, `q = s²` with `s` a unit,
every `qⁿ − 1`, `n ≥ 1`, a unit, and `U = U_q(sl₂)` over `R`.
1. `U`, `U ⊗ U` and `(U ⊗ U) ⊗ U` embed in `Hat1`, `Hat2` and `Hat3`, and the embeddings carry `Δ`
   to `Δ`: `Hat2` is a completion of `U ⊗ U`.
2. The universal R-matrix `R ∈ Hat2` is invertible, satisfies the three quasitriangularity axioms
   and `R₁₂ R₁₃ R₂₃ = R₂₃ R₁₃ R₁₂`.
3. On every module `M` of type 1, `σ_i ↦ Ř = P R` represents the braid group on `n + 2` strands on
   `M^{⊗(n+2)}`. If `R` is a field with `2 ≠ 0`, every finite-dimensional module on which the
   eigenvalues of `K` are integer powers of `q` is of type 1.
4. On `V_2 ⊗ V_2` the normalised braiding `T = s Ř` satisfies `T² = (q − q⁻¹) T + 1`, with
   eigenvalues `q` and `−q⁻¹`. -/
theorem uq_rMatrix_braiding_structure (hs : UnitGeneric s) (hsi : s * si = 1)
    {c : R} (hc : c * (s ^ 2 - si ^ 2) = 1) :
    (Function.Injective (toHat1 hsi hc) ∧ Function.Injective (toHat2 hsi hc) ∧
      Function.Injective (toHat3 hsi hc) ∧
      ∀ x, comulHat (toHat1 hsi hc x) = toHat2 hsi hc (comul (sqUnit hsi) c x)) ∧
    (IsUnit (universalR hsi) ∧
      (∀ x, universalR hsi * comulHat x = flipHat (comulHat x) * universalR hsi) ∧
      comulLeft (universalR hsi) = hatLeg13 (universalR hsi) * hatLeg23 (universalR hsi) ∧
      comulRight (universalR hsi) = hatLeg13 (universalR hsi) * hatLeg12 (universalR hsi) ∧
      hatLeg12 (universalR hsi) * hatLeg13 (universalR hsi) * hatLeg23 (universalR hsi) =
        hatLeg23 (universalR hsi) * hatLeg13 (universalR hsi) * hatLeg12 (universalR hsi)) ∧
    ((∀ (M : Type u) [AddCommGroup M] [Module R M] (ρ : RepIn (s ^ 2) (si ^ 2) (Module.End R M)),
        IsTypeOneRing hsi ρ →
        ∃ (ρ' : WtRep hsi (Module.End R M)) (k : ℕ), ρ'.toRepIn = ρ ∧
          rmat ρ' ρ' k = (universalR hsi).1 (⟨Module.End R M, ρ'⟩, ⟨Module.End R M, ρ'⟩) ∧
          ∀ n, ∃ β : BraidGroup (n + 1) →* (Module.End R (TPow R M (n + 2)))ˣ,
            ∀ i : Fin (n + 1), ((β (σ i) : (Module.End R _)ˣ) : Module.End R _) =
              strand (rCheckWt ρ' ρ' k) n i) ∧
      (IsField R → (2 : R) ≠ 0 → ∀ (M : Type u) [AddCommGroup M] [Module R M] [Module.Finite R M]
        (ρ : RepIn (s ^ 2) (si ^ 2) (Module.End R M)),
        (∀ (c : R) (x : M), x ≠ 0 → ρ.Kp x = c • x → ∃ a : ℤ, c = zpowOf s si hsi (2 * a)) →
        IsTypeOneRing hsi ρ)) ∧
    (heckeR hsi ∘ₗ heckeR hsi = (s ^ 2 - si ^ 2) • heckeR hsi + LinearMap.id ∧
      heckeR hsi (vb 1 0 ⊗ₜ vb 1 0) = s ^ 2 • (vb 1 0 ⊗ₜ[R] vb 1 0) ∧
      heckeR hsi (vb 1 0 ⊗ₜ vb 1 1 - si ^ 2 • (vb 1 1 ⊗ₜ vb 1 0)) =
        (-si ^ 2) • (vb 1 0 ⊗ₜ[R] vb 1 1 - si ^ 2 • (vb 1 1 ⊗ₜ vb 1 0))) := by
  have hq := hs.genericOn hsi
  refine ⟨⟨toHat1_injective hsi hc hq, toHat2_injective hsi hc hq, toHat3_injective hsi hc hq,
    comulHat_toHat1 hsi hc⟩, universalR_quasitriangular (hs.sub hsi) (hs.qfactOf hsi), ⟨?_, ?_⟩,
    heckeR_channels hsi⟩
  · intro M _ _ ρ hρ
    obtain ⟨ρ', k, h1, hk, -, h3⟩ := typeOne_braiding hs hsi ρ hρ
    exact ⟨ρ', k, h1, (rAt_eq ⟨Module.End R M, ρ'⟩ ⟨Module.End R M, ρ'⟩ (Or.inl hk.1)).symm, h3⟩
  · intro hR h2 M _ _ _ ρ h1
    exact isTypeOneRing_of_isField hR h2 hs hsi M ρ h1

end Braid

end QOU.Mass.QuantumSl2.Alg

import MathlibExt.UqSl2Classification
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.RingTheory.SimpleModule.Basic
import Mathlib.RingTheory.Artinian.Module

/-!
# Complete reducibility for `U_q(sl₂)` at generic `q`

Let `𝕜` be a field with `2 ≠ 0` and `q ∈ 𝕜ˣ` not a root of unity. Every finite-dimensional
`U_q(sl₂)`-module is a direct sum of the simple modules `V_{ε,n}`
[kassel1995, Th. VII.2.2; rosso1988, Th. 2; chari1994guide, §10.1].

The proof uses the quantum Casimir `C = (q − q⁻¹)² f e + q k + q⁻¹ k⁻¹`, which is central and acts
on a highest-weight vector of weight `ε qⁿ` by `ε (q^{n+1} + q^{−n−1})`. These scalars separate the
pairs `(ε, n)` (`casVal_inj`), so a Fitting decomposition reduces to the case where `C − c` is
nilpotent for one `c = c(ε, n)`. There

* `k = ε qⁿ` on `ker e` (`k_of_ker_e`);
* `e^{n+1} = 0`, since a longer `e`-string would have a lowest vector of the wrong weight
  (`e_pow_eq_zero`);
* so every vector is a sum of `f^l w` with `w` a highest-weight vector (`hwSpan_eq_top_of_nil`).

Each `w` spans a copy of the simple module `V_{ε,n}`, and a sum of simple modules is semisimple.

No diagonalisability of `k` is assumed: it is a consequence. The hypothesis `2 ≠ 0` cannot be
dropped: in characteristic `2`, `k = [[1,1],[0,1]]`, `e = f = 0` is a module, and it does not split.

* `hwSpan_eq_top`: every module is spanned by the strings of its highest-weight vectors.
* `isSemisimpleModule`, `exists_stable_isCompl`: every stable subspace has a stable complement.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VI–VII
-/

namespace UqSl2Mod

namespace QRep

section Ring

variable {R : Type*} [CommRing R] {q : Rˣ} {M : Type*} [AddCommGroup M] [Module R M]
  (ρ : QRep q M)

local notation "p" => ((q⁻¹ : Rˣ) : R)

/-- **The quantum Casimir** `C = (q − q⁻¹)² f e + q k + q⁻¹ k⁻¹`. -/
def cas : Module.End R M :=
  ((q : R) - p) ^ 2 • (ρ.f * ρ.e) + (q : R) • ρ.k + p • ρ.kinv

lemma cas_apply (x : M) :
    ρ.cas x = ((q : R) - p) ^ 2 • ρ.f (ρ.e x) + (q : R) • ρ.k x + p • ρ.kinv x := rfl

/-- The Casimir is unchanged when `e` and `f` are exchanged. -/
lemma cas_symm : ρ.symm.cas = ρ.cas := by
  refine LinearMap.ext fun x => ?_
  rw [cas_apply, cas_apply]
  change ((q : R) - p) ^ 2 • ρ.e (ρ.f x) + (q : R) • ρ.kinv x + p • ρ.k x = _
  linear_combination (norm := module) ((q : R) - p) • ρ.ef_apply x

lemma cas_e (x : M) : ρ.cas (ρ.e x) = ρ.e (ρ.cas x) := by
  have hqp : (q : R) * p = 1 := q.mul_inv
  rw [cas_apply, cas_apply, map_add, map_add, map_smul, map_smul, map_smul, e_k_apply,
    e_kinv_apply]
  linear_combination (norm := module) (-((q : R) - p)) • ρ.ef_apply (ρ.e x) +
    (-p * hqp) • ρ.k (ρ.e x) + (-(q : R) * hqp) • ρ.kinv (ρ.e x)

lemma cas_f (x : M) : ρ.cas (ρ.f x) = ρ.f (ρ.cas x) := by
  have h := ρ.symm.cas_e x
  rw [cas_symm] at h
  exact h

lemma cas_k (x : M) : ρ.cas (ρ.k x) = ρ.k (ρ.cas x) := by
  rw [cas_apply, cas_apply, map_add, map_add, map_smul, map_smul, map_smul, e_k_apply, k_f_apply,
    map_smul, k_kinv_apply, kinv_k_apply]

lemma cas_kinv (x : M) : ρ.cas (ρ.kinv x) = ρ.kinv (ρ.cas x) := by
  rw [← ρ.kinv_k_apply (ρ.cas (ρ.kinv x)), ← cas_k, k_kinv_apply]

/-- The restriction of a module to a stable subspace. -/
def restrict (S : Submodule R M) (hS : ρ.Stable S) : QRep q S where
  e := ρ.e.restrict fun x hx => (hS x hx).1
  f := ρ.f.restrict fun x hx => (hS x hx).2.1
  k := ρ.k.restrict fun x hx => (hS x hx).2.2.1
  kinv := ρ.kinv.restrict fun x hx => (hS x hx).2.2.2
  k_kinv := LinearMap.ext fun x => Subtype.ext (LinearMap.congr_fun ρ.k_kinv x)
  kinv_k := LinearMap.ext fun x => Subtype.ext (LinearMap.congr_fun ρ.kinv_k x)
  ke := LinearMap.ext fun x => Subtype.ext (LinearMap.congr_fun ρ.ke x)
  kf := LinearMap.ext fun x => Subtype.ext (LinearMap.congr_fun ρ.kf x)
  ef := LinearMap.ext fun x => Subtype.ext (LinearMap.congr_fun ρ.ef x)

/-- `w` is a highest-weight vector (possibly `0`) of weight `ε qⁿ`, `ε² = 1`. -/
structure IsHW (ε : R) (n : ℕ) (w : M) : Prop where
  sq : ε * ε = 1
  e : ρ.e w = 0
  k : ρ.k w = (ε * (q : R) ^ n) • w

/-- The span of the strings `f^l w` of all highest-weight vectors. -/
def hwSpan : Submodule R M :=
  Submodule.span R {x | ∃ ε n w l, ρ.IsHW ε n w ∧ x = (ρ.f ^ l) w}

lemma mem_hwSpan {ε : R} {n : ℕ} {w : M} (h : ρ.IsHW ε n w) (l : ℕ) :
    (ρ.f ^ l) w ∈ ρ.hwSpan := Submodule.subset_span ⟨ε, n, w, l, h, rfl⟩

lemma hwSpan_restrict {S : Submodule R M} (hS : ρ.Stable S) {x : S}
    (hx : x ∈ (ρ.restrict S hS).hwSpan) : (x : M) ∈ ρ.hwSpan := by
  have hpow : ∀ (l : ℕ) (y : S), ((((ρ.restrict S hS).f ^ l) y : S) : M) = (ρ.f ^ l) (y : M) := by
    intro l
    induction l with
    | zero => intro y; rfl
    | succ l ih => intro y; rw [pow_succ, Module.End.mul_apply, ih, pow_succ]; rfl
  have hle : (ρ.restrict S hS).hwSpan ≤ ρ.hwSpan.comap S.subtype := Submodule.span_le.mpr ?_
  · exact hle hx
  rintro _ ⟨ε, n, w, l, h, rfl⟩
  change (((ρ.restrict S hS).f ^ l) w : M) ∈ ρ.hwSpan
  rw [hpow]
  exact ρ.mem_hwSpan ⟨h.sq, congrArg Subtype.val h.e, congrArg Subtype.val h.k⟩ l

/-- The kernel of an operator commuting with the action is stable. -/
lemma stable_ker {T : Module.End R M} (he : ∀ x, T (ρ.e x) = ρ.e (T x))
    (hf : ∀ x, T (ρ.f x) = ρ.f (T x)) (hk : ∀ x, T (ρ.k x) = ρ.k (T x))
    (hki : ∀ x, T (ρ.kinv x) = ρ.kinv (T x)) : ρ.Stable (LinearMap.ker T) := by
  intro x hx
  rw [LinearMap.mem_ker] at hx
  simp only [LinearMap.mem_ker, he, hf, hk, hki, hx, map_zero, and_self]

lemma stable_range {T : Module.End R M} (he : ∀ x, T (ρ.e x) = ρ.e (T x))
    (hf : ∀ x, T (ρ.f x) = ρ.f (T x)) (hk : ∀ x, T (ρ.k x) = ρ.k (T x))
    (hki : ∀ x, T (ρ.kinv x) = ρ.kinv (T x)) : ρ.Stable (LinearMap.range T) := by
  rintro _ ⟨x, rfl⟩
  exact ⟨⟨_, he x⟩, ⟨_, hf x⟩, ⟨_, hk x⟩, ⟨_, hki x⟩⟩

/-- An operator commuting with `g` has powers `(T − c)^N` commuting with `g`. -/
lemma sub_pow_comm {T g : Module.End R M} (h : ∀ x, T (g x) = g (T x)) (c : R) (N : ℕ) (x : M) :
    ((T - c • 1) ^ N) (g x) = g (((T - c • 1) ^ N) x) := by
  have hc : Commute T g := LinearMap.ext h
  have h1 : Commute (T - c • 1) g := hc.sub_left ((Commute.one_left g).smul_left c)
  exact LinearMap.congr_fun (h1.pow_left N).eq x

end Ring

section Field

variable {𝕜 : Type*} [Field 𝕜] {q : 𝕜ˣ} (hq : ∀ n : ℕ, 0 < n → (q : 𝕜) ^ n ≠ 1)
  {W : Type*} [AddCommGroup W] [Module 𝕜 W]

local notation "p" => ((q⁻¹ : 𝕜ˣ) : 𝕜)

variable (q) in
/-- The Casimir value `ε (q^{n+1} + q^{−n−1})` on highest weight `ε qⁿ`. -/
def casVal (ε : 𝕜) (n : ℕ) : 𝕜 := ε * ((q : 𝕜) ^ (n + 1) + p ^ (n + 1))

lemma cas_hw {ρ : QRep q W} {ε : 𝕜} {n : ℕ} {w : W} (h : ρ.IsHW ε n w) :
    ρ.cas w = casVal q ε n • w := by
  rw [cas_apply, h.e, map_zero, smul_zero, zero_add, h.k, kinv_of_k h.sq h.k, casVal]
  module

include hq

/-- **The Casimir separates highest weights.** -/
theorem casVal_inj {ε δ : 𝕜} {n m : ℕ} (hε : ε * ε = 1) (hδ : δ * δ = 1)
    (h : casVal q ε n = casVal q δ m) : n = m ∧ ε = δ := by
  have ha : (q : 𝕜) ^ (n + 1) * p ^ (n + 1) = 1 := by rw [← mul_pow, q.mul_inv, one_pow]
  have hb : (q : 𝕜) ^ (m + 1) * p ^ (m + 1) = 1 := by rw [← mul_pow, q.mul_inv, one_pow]
  have hq0 : ∀ k : ℕ, (q : 𝕜) ^ k ≠ 0 := fun k => pow_ne_zero _ q.ne_zero
  unfold casVal at h
  have key : (ε * (q : 𝕜) ^ (n + 1) - δ * (q : 𝕜) ^ (m + 1)) *
      (ε * (q : 𝕜) ^ (n + 1) * (δ * (q : 𝕜) ^ (m + 1)) - 1) = 0 := by
    linear_combination (ε * δ * (q : 𝕜) ^ (n + 1) * (q : 𝕜) ^ (m + 1)) * h -
      (δ * (q : 𝕜) ^ (m + 1)) * (ε * ε * ha + hε) + (ε * (q : 𝕜) ^ (n + 1)) * (δ * δ * hb + hδ)
  rcases mul_eq_zero.mp key with h1 | h1
  · have h2 : ε * (q : 𝕜) ^ (n + 1) = δ * (q : 𝕜) ^ (m + 1) := sub_eq_zero.mp h1
    have h3 : (q : 𝕜) ^ (2 * (n + 1)) = (q : 𝕜) ^ (2 * (m + 1)) := by
      have h4 := congrArg (fun x => x * x) h2
      (try simp only at h4)
      rw [two_mul, two_mul, pow_add, pow_add]
      linear_combination h4 - (q : 𝕜) ^ (n + 1) * (q : 𝕜) ^ (n + 1) * hε +
        (q : 𝕜) ^ (m + 1) * (q : 𝕜) ^ (m + 1) * hδ
    have hnm : n = m := by
      by_contra hne
      exact pow_ne_pow hq (show 2 * (n + 1) ≠ 2 * (m + 1) by omega) h3
    subst hnm
    exact ⟨rfl, mul_right_cancel₀ (hq0 _) h2⟩
  · exfalso
    have h2 : (ε * (q : 𝕜) ^ (n + 1) * (δ * (q : 𝕜) ^ (m + 1))) = 1 := sub_eq_zero.mp h1
    refine hq (2 * (n + 1 + (m + 1))) (by omega) ?_
    have h4 := congrArg (fun x => x * x) h2
    (try simp only at h4)
    rw [two_mul, pow_add, pow_add]
    linear_combination h4 - (δ * δ * ((q : 𝕜) ^ (n + 1) * (q : 𝕜) ^ (m + 1)) ^ 2) * hε -
      ((q : 𝕜) ^ (n + 1) * (q : 𝕜) ^ (m + 1)) ^ 2 * hδ

variable [FiniteDimensional 𝕜 W] {ρ : QRep q W} {ε : 𝕜} {n : ℕ} {N : ℕ}

omit hq [FiniteDimensional 𝕜 W] in
/-- If `C − c(ε,n)` is nilpotent, every highest-weight vector has weight `ε qⁿ`. -/
lemma hw_unique (hq : ∀ n : ℕ, 0 < n → (q : 𝕜) ^ n ≠ 1) (hε : ε * ε = 1)
    (hN : (ρ.cas - casVal q ε n • 1) ^ N = 0) {δ : 𝕜} {m : ℕ} {w : W} (h : ρ.IsHW δ m w)
    (hw : w ≠ 0) : m = n ∧ δ = ε := by
  have h1 : ∀ k : ℕ, ((ρ.cas - casVal q ε n • 1) ^ k) w =
      (casVal q δ m - casVal q ε n) ^ k • w := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      rw [pow_succ', Module.End.mul_apply, ih, map_smul, LinearMap.sub_apply, cas_hw h,
        LinearMap.smul_apply, Module.End.one_apply, ← sub_smul, smul_smul, pow_succ]
  have h2 := h1 N
  rw [hN, LinearMap.zero_apply, eq_comm, smul_eq_zero] at h2
  exact casVal_inj hq h.sq hε (sub_eq_zero.mp (eq_zero_of_pow_eq_zero (h2.resolve_right hw)))

omit hq [FiniteDimensional 𝕜 W] in
/-- A nonzero `y ∈ ker e` killed by `q^{−j} k − q^j k⁻¹` gives a highest-weight vector of weight
`± q^j`. -/
lemma exists_hw_of_kOp {y : W} {j : ℕ} (hy : y ≠ 0) (he : ρ.e y = 0) (hA : ρ.kOp j y = 0) :
    ∃ δ w, w ≠ 0 ∧ ρ.IsHW δ j w := by
  have h2 := congrArg ρ.k hA
  simp only [kOp, LinearMap.sub_apply, LinearMap.smul_apply, map_sub, map_smul, k_kinv_apply,
    map_zero] at h2
  have hqj : (q : 𝕜) ^ j * p ^ j = 1 := by rw [← mul_pow, q.mul_inv, one_pow]
  have hkk : ρ.k (ρ.k y) = ((q : 𝕜) ^ j * (q : 𝕜) ^ j) • y := by
    linear_combination (norm := module) ((q : 𝕜) ^ j) • h2 - hqj • ρ.k (ρ.k y)
  by_cases hz : ρ.k y + (q : 𝕜) ^ j • y = 0
  · refine ⟨-1, y, hy, by ring, he, ?_⟩
    linear_combination (norm := module) hz
  · refine ⟨1, ρ.k y + (q : 𝕜) ^ j • y, hz, by ring, ?_, ?_⟩
    · simp [e_k_apply, he]
    · rw [map_add, map_smul, hkk]
      module

/-- If `C − c(ε,n)` is nilpotent, then `k = ε qⁿ` on `ker e`. -/
theorem k_of_ker_e (h2 : (2 : 𝕜) ≠ 0) (hε : ε * ε = 1)
    (hN : (ρ.cas - casVal q ε n • 1) ^ N = 0) {x : W} (hx : ρ.e x = 0) :
    ρ.k x = (ε * (q : 𝕜) ^ n) • x := by
  -- the factors `j ≠ n` of `P_r` are injective on `ker e`
  have hinj : ∀ j, j ≠ n → ∀ y, ρ.e y = 0 → ρ.kOp j y = 0 → y = 0 := by
    intro j hj y hy hA
    by_contra hy0
    obtain ⟨δ, w, hw, h⟩ := exists_hw_of_kOp hy0 hy hA
    exact hj (hw_unique hq hε hN h hw).1
  have hsmall : ∀ r, r ≤ n → ∀ y, ρ.e y = 0 → ρ.kPoly r y = 0 → y = 0 := by
    intro r
    induction r with
    | zero => intro _ y _ h; simpa [kPoly] using h
    | succ r ih =>
      intro hr y hy h
      rw [kPoly, Module.End.mul_apply] at h
      exact hinj r (by omega) y hy (ih (by omega) _ (ρ.e_kOp_of_e y hy r) h)
  have hcomm : ∀ i j y, ρ.kOp i (ρ.kOp j y) = ρ.kOp j (ρ.kOp i y) := by
    intro i j y
    simp only [kOp, LinearMap.sub_apply, LinearMap.smul_apply, map_sub, map_smul, k_kinv_apply,
      kinv_k_apply]
    module
  have hall : ∀ r y, ρ.e y = 0 → ρ.kPoly r y = 0 → ρ.kOp n y = 0 := by
    intro r
    induction r with
    | zero => intro y _ h; rw [show y = 0 by simpa [kPoly] using h, map_zero]
    | succ r ih =>
      intro y hy h
      rw [kPoly, Module.End.mul_apply] at h
      have hy' := ρ.e_kOp_of_e y hy r
      by_cases hr : r = n
      · subst hr
        exact hsmall r le_rfl _ hy' h
      · have h3 := ih _ hy' h
        rw [hcomm] at h3
        exact hinj r hr _ (ρ.e_kOp_of_e y hy n) h3
  obtain ⟨m, hm⟩ := ρ.isNilpotent_f hq
  have h1 := ρ.e_pow_f_pow m x hx
  rw [hm, LinearMap.zero_apply, map_zero, smul_zero, eq_comm, smul_eq_zero] at h1
  have hA := hall m x hx (h1.resolve_left (qFact_ne_zero hq m))
  have h3 := congrArg ρ.k hA
  simp only [kOp, LinearMap.sub_apply, LinearMap.smul_apply, map_sub, map_smul, k_kinv_apply,
    map_zero] at h3
  have hqn : (q : 𝕜) ^ n * p ^ n = 1 := by rw [← mul_pow, q.mul_inv, one_pow]
  have hkk : ρ.k (ρ.k x) = ((q : 𝕜) ^ n * (q : 𝕜) ^ n) • x := by
    linear_combination (norm := module) ((q : 𝕜) ^ n) • h3 - hqn • ρ.k (ρ.k x)
  by_contra hne
  have hy0 : ρ.k x - (ε * (q : 𝕜) ^ n) • x ≠ 0 := sub_ne_zero.mpr hne
  have hhw : ρ.IsHW (-ε) n (ρ.k x - (ε * (q : 𝕜) ^ n) • x) := by
    refine ⟨by linear_combination hε, by simp [e_k_apply, hx], ?_⟩
    rw [map_sub, map_smul, hkk]
    linear_combination (norm := module) (-((q : 𝕜) ^ n * (q : 𝕜) ^ n) * hε) • x
  have h4 := (hw_unique hq hε hN hhw hy0).2
  have h5 : (2 : 𝕜) * ε = 0 := by linear_combination -h4
  have hε0 : ε ≠ 0 := by rintro rfl; simp at hε
  exact (mul_ne_zero h2 hε0) h5

omit hq [FiniteDimensional 𝕜 W] in
/-- The last nonzero vector of a string of a nilpotent operator. -/
lemma exists_last {T : Module.End 𝕜 W} (hT : IsNilpotent T) {x : W} (hx : x ≠ 0) :
    ∃ i, (T ^ i) x ≠ 0 ∧ T ((T ^ i) x) = 0 := by
  obtain ⟨m, hm⟩ := hT
  induction m generalizing x with
  | zero => exact absurd (by simpa using LinearMap.congr_fun hm x) hx
  | succ m ih =>
    by_cases h : ∃ i, (T ^ i) x ≠ 0 ∧ T ((T ^ i) x) = 0
    · exact h
    · push_neg at h
      exfalso
      have hall : ∀ i, (T ^ i) x ≠ 0 := by
        intro i
        induction i with
        | zero => simpa using hx
        | succ i ih' => rw [pow_succ', Module.End.mul_apply]; exact h i ih'
      exact hall _ (by rw [hm]; rfl)

/-- If `C − c(ε,n)` is nilpotent, then `e^{n+1} = 0`. -/
theorem e_pow_eq_zero (h2 : (2 : 𝕜) ≠ 0) (hε : ε * ε = 1)
    (hN : (ρ.cas - casVal q ε n • 1) ^ N = 0) : ρ.e ^ (n + 1) = 0 := by
  -- if `e^{r+1} = 0 ≠ e^r` then `r ≤ n`
  have key : ∀ r, ρ.e ^ (r + 1) = 0 → ρ.e ^ r ≠ 0 → r ≤ n := by
    intro r hr hr0
    set b : 𝕜 := p ^ (2 * r) * (ε * (q : 𝕜) ^ n) with hb
    have hpq : p ^ (2 * r) * (q : 𝕜) ^ (2 * r) = 1 := by rw [← mul_pow, q.inv_mul, one_pow]
    have hfac : ∀ x, (ρ.e ^ r) ((ρ.k - b • 1) x) = 0 := by
      intro x
      have h3 : ρ.k ((ρ.e ^ r) x) = (ε * (q : 𝕜) ^ n) • (ρ.e ^ r) x :=
        k_of_ker_e hq h2 hε hN (by rw [← Module.End.mul_apply, ← pow_succ', hr]; rfl)
      have h4 : ρ.k ((ρ.e ^ r) x) = (q : 𝕜) ^ (2 * r) • (ρ.e ^ r) (ρ.k x) :=
        LinearMap.congr_fun (ρ.k_e_pow r) x
      rw [LinearMap.sub_apply, LinearMap.smul_apply, Module.End.one_apply, map_sub, map_smul, hb]
      linear_combination (norm := module) p ^ (2 * r) • h3 - p ^ (2 * r) • h4 -
        hpq • (ρ.e ^ r) (ρ.k x)
    have hker : ¬ Function.Injective (ρ.k - b • 1 : Module.End 𝕜 W) := by
      intro hi
      refine hr0 (LinearMap.ext fun y => ?_)
      obtain ⟨x, rfl⟩ := LinearMap.injective_iff_surjective.mp hi y
      exact hfac x
    rw [injective_iff_map_eq_zero] at hker
    push_neg at hker
    obtain ⟨v, hv, hv0⟩ := hker
    have hkv : ρ.k v = b • v := by
      rw [LinearMap.sub_apply, LinearMap.smul_apply, Module.End.one_apply] at hv
      exact sub_eq_zero.mp hv
    obtain ⟨i, hi, hfi⟩ := exists_last (ρ.isNilpotent_f hq) hv0
    set u := (ρ.f ^ i) v
    have hku : ρ.k u = (p ^ (2 * i) * b) • u := by rw [k_f_pow_apply, hkv, map_smul, smul_smul]
    have hkiu : ρ.kinv u = (ε * (q : 𝕜) ^ n) • u :=
      k_of_ker_e (ρ := ρ.symm) (n := n) (N := N) hq h2 hε (by rw [cas_symm]; exact hN) hfi
    have h5 : ((ε * (q : 𝕜) ^ n) * (p ^ (2 * i) * b) - 1) • u = 0 := by
      have h6 := congrArg ρ.k hkiu
      rw [k_kinv_apply, map_smul, hku, smul_smul] at h6
      rw [sub_smul, one_smul, ← h6, sub_self]
    have h7 := sub_eq_zero.mp ((smul_eq_zero.1 h5).resolve_right hi)
    have hpi : p ^ (2 * i) * (q : 𝕜) ^ (2 * i) = 1 := by rw [← mul_pow, q.inv_mul, one_pow]
    have h8 : (q : 𝕜) ^ (2 * n) = (q : 𝕜) ^ (2 * i + 2 * r) := by
      rw [hb] at h7
      rw [two_mul, pow_add, pow_add]
      linear_combination ((q : 𝕜) ^ (2 * i) * (q : 𝕜) ^ (2 * r)) * h7 -
        ((q : 𝕜) ^ n * (q : 𝕜) ^ n) * (p ^ (2 * i) * (q : 𝕜) ^ (2 * i)) *
          (p ^ (2 * r) * (q : 𝕜) ^ (2 * r)) * hε -
        ((q : 𝕜) ^ n * (q : 𝕜) ^ n) * (p ^ (2 * r) * (q : 𝕜) ^ (2 * r)) * hpi -
        ((q : 𝕜) ^ n * (q : 𝕜) ^ n) * hpq
    by_contra hlt
    exact pow_ne_pow hq (show 2 * n ≠ 2 * i + 2 * r by omega) h8
  by_contra h0
  obtain ⟨m, hm⟩ := ρ.isNilpotent_e hq
  have hall : ∀ j, ρ.e ^ (n + 1 + j) ≠ 0 := by
    intro j
    induction j with
    | zero => exact h0
    | succ j ih => intro h; have := key (n + 1 + j) h ih; omega
  exact hall m (by rw [pow_add, hm, mul_zero])

/-- If `C − c(ε,n)` is nilpotent, the strings of the highest-weight vectors span. -/
theorem hwSpan_eq_top_of_nil (h2 : (2 : 𝕜) ≠ 0) (hε : ε * ε = 1)
    (hN : (ρ.cas - casVal q ε n • 1) ^ N = 0) : ρ.hwSpan = ⊤ := by
  have hε0 : ε ≠ 0 := by rintro rfl; simp at hε
  have key : ∀ r, r ≤ n + 1 → ∀ x, (ρ.e ^ r) x = 0 → x ∈ ρ.hwSpan := by
    intro r
    induction r with
    | zero => intro _ x hx; rw [show x = 0 by simpa using hx]; exact Submodule.zero_mem _
    | succ r ih =>
      intro hr x hx
      set w := (ρ.e ^ r) x with hw
      have hew : ρ.e w = 0 := by rw [hw, ← Module.End.mul_apply, ← pow_succ', hx]
      have hhw : ρ.IsHW ε n w := ⟨hε, hew, k_of_ker_e hq h2 hε hN hew⟩
      have h3 := ρ.e_pow_f_pow r w hew
      rw [ρ.kPoly_eigen hhw.k (kinv_of_k hε hhw.k), smul_smul] at h3
      have hγ : qFact q r * kPolyC q (ε * (q : 𝕜) ^ n) (ε * p ^ n) r ≠ 0 := by
        refine mul_ne_zero (qFact_ne_zero hq r) (kPolyC_ne_zero r fun j hj => ?_)
        rw [show p ^ j * (ε * (q : 𝕜) ^ n) - (q : 𝕜) ^ j * (ε * p ^ n) =
          ε * (p ^ j * (q : 𝕜) ^ n - (q : 𝕜) ^ j * p ^ n) by ring]
        exact mul_ne_zero hε0 (sub_ne_zero.mpr (cross_ne hq (by omega)))
      set γ := qFact q r * kPolyC q (ε * (q : 𝕜) ^ n) (ε * p ^ n) r
      have h4 : (ρ.e ^ r) (x - (γ⁻¹ * ((q : 𝕜) - p) ^ r) • (ρ.f ^ r) w) = 0 := by
        rw [map_sub, map_smul, mul_smul, h3, smul_smul, inv_mul_cancel₀ hγ, one_smul, ← hw,
          sub_self]
      have h5 := ih (by omega) _ h4
      have h6 := ρ.hwSpan.add_mem h5
        (ρ.hwSpan.smul_mem (γ⁻¹ * ((q : 𝕜) - p) ^ r) (ρ.mem_hwSpan hhw r))
      rwa [sub_add_cancel] at h6
  refine eq_top_iff.mpr fun x _ => key (n + 1) le_rfl x ?_
  rw [e_pow_eq_zero hq h2 hε hN]; rfl

omit [FiniteDimensional 𝕜 W] in
/-- **Every finite-dimensional module is spanned by the strings of its highest-weight vectors.** -/
theorem hwSpan_eq_top (h2 : (2 : 𝕜) ≠ 0) [FiniteDimensional 𝕜 W] (ρ : QRep q W) :
    ρ.hwSpan = ⊤ := by
  induction hd : Module.finrank 𝕜 W using Nat.strong_induction_on generalizing W with
  | _ d ih =>
    rcases subsingleton_or_nontrivial W with hs | hnt
    · exact Subsingleton.elim _ _
    obtain ⟨w, n, ε, hε1, hw, he, hk⟩ := ρ.exists_highest_weight hq
    have hε : ε * ε = 1 := by rcases hε1 with rfl | rfl <;> norm_num
    set T : Module.End 𝕜 W := ρ.cas - casVal q ε n • 1 with hT
    obtain ⟨N, hN, hN1⟩ := (T.eventually_isCompl_ker_pow_range_pow.and
      (Filter.eventually_ge_atTop 1)).exists
    have hwT : T w = 0 := by
      rw [hT, LinearMap.sub_apply, cas_hw ⟨hε, he, hk⟩, LinearMap.smul_apply, Module.End.one_apply,
        sub_self]
    have hwK : w ∈ LinearMap.ker (T ^ N) := by
      obtain ⟨N', rfl⟩ : ∃ k, N = k + 1 := ⟨N - 1, by omega⟩
      rw [LinearMap.mem_ker, pow_succ, Module.End.mul_apply, hwT, map_zero]
    by_cases hr : LinearMap.range (T ^ N) = ⊥
    · exact hwSpan_eq_top_of_nil hq h2 hε (LinearMap.range_eq_bot.mp hr)
    have ce := sub_pow_comm ρ.cas_e (casVal q ε n) N
    have cf := sub_pow_comm ρ.cas_f (casVal q ε n) N
    have ck := sub_pow_comm ρ.cas_k (casVal q ε n) N
    have cki := sub_pow_comm ρ.cas_kinv (casVal q ε n) N
    have hK := ρ.stable_ker ce cf ck cki
    have hR := ρ.stable_range ce cf ck cki
    have hK1 : LinearMap.ker (T ^ N) ≠ ⊤ := fun h => hr (hN.disjoint.symm.eq_bot_of_le (h ▸ le_top))
    have hR1 : LinearMap.range (T ^ N) ≠ ⊤ := by
      intro h
      have : LinearMap.ker (T ^ N) = ⊥ := hN.disjoint.eq_bot_of_le (h ▸ le_top)
      rw [this, Submodule.mem_bot] at hwK
      exact hw hwK
    have iK := ih _ (hd ▸ Submodule.finrank_lt hK1) (ρ.restrict _ hK) rfl
    have iR := ih _ (hd ▸ Submodule.finrank_lt hR1) (ρ.restrict _ hR) rfl
    refine eq_top_iff.mpr (hN.codisjoint.eq_top ▸ sup_le ?_ ?_)
    · exact fun x hx => ρ.hwSpan_restrict hK (x := ⟨x, hx⟩) (iK ▸ Submodule.mem_top)
    · exact fun x hx => ρ.hwSpan_restrict hR (x := ⟨x, hx⟩) (iR ▸ Submodule.mem_top)

/-! ### Semisimplicity -/

omit hq in
variable (ρ) in
/-- The algebra of operators generated by the action. -/
def opAlg : Subalgebra 𝕜 (Module.End 𝕜 W) := Algebra.adjoin 𝕜 {ρ.e, ρ.f, ρ.k, ρ.kinv}

omit hq [FiniteDimensional 𝕜 W] in
variable (ρ) in
/-- A stable subspace as a submodule over the operator algebra. -/
def toOpSub (S : Submodule 𝕜 W) (hS : ρ.Stable S) : Submodule ρ.opAlg W where
  carrier := S
  add_mem' := S.add_mem
  zero_mem' := S.zero_mem
  smul_mem' := by
    rintro ⟨a, ha⟩ x hx
    change a x ∈ S
    induction ha using Algebra.adjoin_induction generalizing x with
    | mem a ha =>
      rcases ha with rfl | rfl | rfl | rfl
      exacts [(hS x hx).1, (hS x hx).2.1, (hS x hx).2.2.1, (hS x hx).2.2.2]
    | algebraMap r => exact S.smul_mem r hx
    | add a b _ _ iha ihb => exact S.add_mem (iha hx) (ihb hx)
    | mul a b _ _ iha ihb => exact iha (ihb hx)

omit hq [FiniteDimensional 𝕜 W] in
variable (ρ) in
/-- A submodule over the operator algebra as a subspace. -/
def ofOpSub (S : Submodule ρ.opAlg W) : Submodule 𝕜 W where
  carrier := S
  add_mem' := S.add_mem
  zero_mem' := S.zero_mem
  smul_mem' r _ hx := S.smul_mem (algebraMap 𝕜 ρ.opAlg r) hx

omit hq [FiniteDimensional 𝕜 W] in
lemma stable_ofOpSub (S : Submodule ρ.opAlg W) : ρ.Stable (ρ.ofOpSub S) := fun x hx =>
  ⟨S.smul_mem (⟨ρ.e, Algebra.subset_adjoin (by simp)⟩ : ρ.opAlg) hx,
    S.smul_mem (⟨ρ.f, Algebra.subset_adjoin (by simp)⟩ : ρ.opAlg) hx,
    S.smul_mem (⟨ρ.k, Algebra.subset_adjoin (by simp)⟩ : ρ.opAlg) hx,
    S.smul_mem (⟨ρ.kinv, Algebra.subset_adjoin (by simp)⟩ : ρ.opAlg) hx⟩

omit hq [FiniteDimensional 𝕜 W] in
/-- The image of a map of modules is stable. -/
lemma stable_range_of_intertwines {X : Type*} [AddCommGroup X] [Module 𝕜 X] {σ : QRep q X}
    {φ : X →ₗ[𝕜] W} (h : QIntertwines σ ρ φ) : ρ.Stable (LinearMap.range φ) := by
  rintro _ ⟨x, rfl⟩
  exact ⟨⟨_, LinearMap.congr_fun h.e x⟩, ⟨_, LinearMap.congr_fun h.f x⟩,
    ⟨_, LinearMap.congr_fun h.k x⟩, ⟨_, LinearMap.congr_fun h.kinv x⟩⟩

/-- The submodule generated by a nonzero highest-weight vector is simple. -/
lemma isSimpleModule_hw {ε : 𝕜} {n : ℕ} {w : W} (h : ρ.IsHW ε n w) (hw : w ≠ 0) :
    IsSimpleModule ρ.opAlg (ρ.toOpSub _
      (stable_range_of_intertwines (hwMap_intertwines hq h.sq h.e h.k))) := by
  have hint := hwMap_intertwines hq h.sq h.e h.k
  have hinj := hwMap_injective hq h.sq hw h.e h.k
  rw [isSimpleModule_iff_isAtom]
  refine ⟨fun h0 => ?_, fun P hP => ?_⟩
  · have h1 : w ∈ ρ.toOpSub _ (stable_range_of_intertwines hint) :=
      ⟨Pi.single 0 1, by rw [hwMap_single]; simp [qFact]⟩
    rw [h0] at h1
    exact hw h1
  · -- pull `P` back to `V_{ε,n}`
    have hst : (V q n h.sq).Stable ((ρ.ofOpSub P).comap (ρ.hwMap w n)) := by
      intro x hx
      have h2 := ρ.stable_ofOpSub P _ hx
      refine ⟨?_, ?_, ?_, ?_⟩
      · rw [Submodule.mem_comap, show ρ.hwMap w n _ = _ from LinearMap.congr_fun hint.e x]
        exact h2.1
      · rw [Submodule.mem_comap, show ρ.hwMap w n _ = _ from LinearMap.congr_fun hint.f x]
        exact h2.2.1
      · rw [Submodule.mem_comap, show ρ.hwMap w n _ = _ from LinearMap.congr_fun hint.k x]
        exact h2.2.2.1
      · rw [Submodule.mem_comap, show ρ.hwMap w n _ = _ from LinearMap.congr_fun hint.kinv x]
        exact h2.2.2.2
    rcases (isSimple_V hq n h.sq).2 _ hst with h3 | h3
    · refine eq_bot_iff.mpr fun x hx => ?_
      obtain ⟨c, rfl⟩ := hP.le hx
      have h4 : c ∈ (ρ.ofOpSub P).comap (ρ.hwMap w n) := hx
      rw [h3, Submodule.mem_bot] at h4
      rw [h4, map_zero]; exact Submodule.zero_mem _
    · exfalso
      refine hP.not_ge ?_
      rintro _ ⟨c, rfl⟩
      have h4 : c ∈ (ρ.ofOpSub P).comap (ρ.hwMap w n) := h3 ▸ Submodule.mem_top
      exact h4

/-- **Complete reducibility**: every finite-dimensional module is semisimple over the algebra of
operators generated by `e, f, k, k⁻¹` [kassel1995, Th. VII.2.2; rosso1988, Th. 2]. -/
theorem isSemisimpleModule (h2 : (2 : 𝕜) ≠ 0) (ρ : QRep q W) :
    IsSemisimpleModule ρ.opAlg W := by
  refine .of_sSup_simples_eq_top (eq_top_iff.mpr fun x _ => ?_)
  set U : Submodule ρ.opAlg W := sSup {m | IsSimpleModule ρ.opAlg m}
  have hle : ρ.hwSpan ≤ ρ.ofOpSub U := by
    refine Submodule.span_le.mpr ?_
    rintro _ ⟨ε, n, w, l, h, rfl⟩
    by_cases hw : w = 0
    · rw [hw, map_zero]; exact Submodule.zero_mem _
    have hwU : w ∈ ρ.ofOpSub U := by
      have h3 : ρ.toOpSub _ (stable_range_of_intertwines
          (hwMap_intertwines hq h.sq h.e h.k)) ≤ U :=
        le_sSup (Set.mem_setOf_eq ▸ isSimpleModule_hw hq h hw)
      exact h3 ⟨Pi.single 0 1, by rw [hwMap_single]; simp [qFact]⟩
    change (ρ.f ^ l) w ∈ ρ.ofOpSub U
    induction l with
    | zero => exact hwU
    | succ l ih => rw [pow_succ', Module.End.mul_apply]; exact (ρ.stable_ofOpSub U _ ih).2.1
  exact hle (hwSpan_eq_top hq h2 ρ ▸ Submodule.mem_top)

/-- **Complete reducibility**: every stable subspace has a stable complement. -/
theorem exists_stable_isCompl (h2 : (2 : 𝕜) ≠ 0) (ρ : QRep q W) {S : Submodule 𝕜 W}
    (hS : ρ.Stable S) : ∃ S' : Submodule 𝕜 W, ρ.Stable S' ∧ IsCompl S S' := by
  haveI := isSemisimpleModule hq h2 ρ
  obtain ⟨P, hP⟩ := exists_isCompl (ρ.toOpSub S hS)
  refine ⟨ρ.ofOpSub P, ρ.stable_ofOpSub P, ?_, ?_⟩
  · rw [Submodule.disjoint_def]
    exact fun x hx hx' => (Submodule.disjoint_def.mp hP.disjoint) x hx hx'
  · rw [codisjoint_iff, eq_top_iff]
    intro x _
    have hx : x ∈ ρ.toOpSub S hS ⊔ P := hP.codisjoint.eq_top ▸ Submodule.mem_top
    obtain ⟨y, hy, y', hy', rfl⟩ := Submodule.mem_sup.mp hx
    exact Submodule.add_mem_sup hy hy'

end Field

end QRep

end UqSl2Mod

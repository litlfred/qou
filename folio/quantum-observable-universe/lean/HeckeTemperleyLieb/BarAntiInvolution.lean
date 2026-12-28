import HeckeTemperleyLieb.BarFixedNormalForms
import HeckeTemperleyLieb.MarkovTraceDescent

/-!
# The bar anti-involution of the Hecke algebra, and its Markov trace

`H = Hecke K q qi n` is the Iwahori–Hecke algebra on the generators `σ₀, …, σ_{n-1}` over a
commutative ring `K`, with `q · qi = 1` and `σ_i² = (q - qi) σ_i + 1`. Let `τ` be an involution of
`K` that exchanges `q` and `qi`.

* `existsUnique_barAnti`: if there is a generator, exactly one map `S : H → H` is additive, reverses
  products, is semilinear over `τ` and sends `σ_i` to `σ_i⁻¹`. It is `barAnti`, the bar involution
  followed by the reversal of words, and it is an involution (`barAnti_involutive`).
* `two_mul_eq_zero_of_linear`: a `K`-linear map that reverses products and sends one `σ_i` to
  `σ_i⁻¹` forces `2 (q - qi) = 0`. So the twist by `τ` cannot be left out.
* `trace_barAnti`: for the Markov trace with parameter `z` and `τ z = z - (q - qi)`,
  `tr (S x) = τ (tr x)` for **every** `x`, not only for the generators. The map
  `x ↦ τ (tr (S x))` is again a Markov trace with parameter `z`, and the Markov trace is unique.
* `tau_param`: the hypothesis on `z` holds for `(q² + 1) z = q³` when `q² + 1` is a unit.
* `barAnti_baseMap`: the anti-involution commutes with a change of the coefficient ring.

Ref: [kazhdan-lusztig1979] §1, the involution of the Hecke algebra.
-/

namespace HeckeTemperleyLieb.BarAntiInvolution

open QOU.SchurWeyl HeckeCarrierInstancesAndFormalDischarge BarFixedNormalForms MulOpposite
open QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.HeckeInclusion

variable {K : Type*} [CommRing K] {q qi : K} {n : ℕ}

/-! ### Reversal of words -/

/-- The algebra map to the opposite algebra that fixes the generators. -/
def revHom (K : Type*) [CommRing K] (q qi : K) (n : ℕ) : Hecke K q qi n →ₐ[K] (Hecke K q qi n)ᵐᵒᵖ :=
  Hecke.lift K q qi n (fun i => op (Hecke.σ K q qi n i))
    (fun i => by
      rw [← op_mul, Hecke.σ_quadratic, op_add, op_smul, op_smul, op_one])
    (fun i hi => by
      simp only [← op_mul]
      rw [← mul_assoc, ← mul_assoc, Hecke.σ_braid])
    (fun i j h => by rw [← op_mul, ← op_mul, Hecke.σ_commute K q qi n i j h])

/-- The reversal of words: `σ_{i₁} ⋯ σ_{i_k} ↦ σ_{i_k} ⋯ σ_{i₁}`. -/
def rev (x : Hecke K q qi n) : Hecke K q qi n := unop (revHom K q qi n x)

theorem rev_add (x y : Hecke K q qi n) : rev (x + y) = rev x + rev y := by simp [rev]

theorem rev_mul (x y : Hecke K q qi n) : rev (x * y) = rev y * rev x := by simp [rev]

theorem rev_smul (c : K) (x : Hecke K q qi n) : rev (c • x) = c • rev x := by simp [rev]

theorem rev_sigma (i : Fin n) : rev (Hecke.σ K q qi n i) = Hecke.σ K q qi n i := by
  have h : revHom K q qi n (Hecke.σ K q qi n i) = op (Hecke.σ K q qi n i) :=
    Hecke.lift_σ K q qi n _ _ _ _ i
  rw [rev, h, unop_op]

theorem rev_one : rev (1 : Hecke K q qi n) = 1 := by simp [rev]

theorem rev_sigmaInv (i : Fin n) : rev (Hecke.σInv K q qi n i) = Hecke.σInv K q qi n i := by
  have h : Hecke.σInv K q qi n i = Hecke.σ K q qi n i + (-(q - qi)) • 1 := by
    rw [Hecke.σInv, neg_smul, sub_eq_add_neg]
  rw [h, rev_add, rev_smul, rev_sigma, rev_one]

/-- Induction over the Hecke algebra: scalars, generators, products and sums. -/
theorem hecke_induction {P : Hecke K q qi n → Prop} (scalar : ∀ c : K, P (algebraMap K _ c))
    (sigma : ∀ i, P (Hecke.σ K q qi n i)) (mul : ∀ x y, P x → P y → P (x * y))
    (add : ∀ x y, P x → P y → P (x + y)) (x : Hecke K q qi n) : P x := by
  obtain ⟨y, rfl⟩ := RingQuot.mkAlgHom_surjective K (HeckeRel K q qi n) x
  change P (Hecke.mk K q qi n y)
  induction y using FreeAlgebra.induction with
  | grade0 c => rw [AlgHom.commutes]; exact scalar c
  | grade1 i => exact sigma i
  | mul a b ha hb => rw [map_mul]; exact mul _ _ ha hb
  | add a b ha hb => rw [map_add]; exact add _ _ ha hb

/-! ### The anti-involution -/

/-- What is asked of the bar anti-involution over an endomorphism `τ` of the coefficients. -/
structure IsBarAnti (τ : K →+* K) (S : Hecke K q qi n → Hecke K q qi n) : Prop where
  add : ∀ x y, S (x + y) = S x + S y
  mul : ∀ x y, S (x * y) = S y * S x
  smul : ∀ (c : K) x, S (c • x) = τ c • S x
  sigma : ∀ i, S (Hecke.σ K q qi n i) = Hecke.σInv K q qi n i

/-- Two such maps compose to the identity, over an involution `τ`. -/
theorem IsBarAnti.comp_eq (hqi : q * qi = 1) {τ : K →+* K} (hτ : Function.Involutive τ)
    (hτq : τ q = qi) (hτqi : τ qi = q) {S S' : Hecke K q qi n → Hecke K q qi n}
    (hS : IsBarAnti τ S) (hS' : IsBarAnti τ S') (i₀ : Fin n) (x : Hecke K q qi n) :
    S (S' x) = x := by
  have one : ∀ {S : Hecke K q qi n → Hecke K q qi n}, IsBarAnti τ S → S 1 = 1 := by
    intro S hS
    have h := hS.mul (Hecke.σ K q qi n i₀) 1
    rw [mul_one, hS.sigma] at h
    have h2 := congrArg (· * Hecke.σ K q qi n i₀) h
    simp only [mul_assoc, Hecke.σInv_mul_σ K q qi n hqi i₀, mul_one] at h2
    exact h2.symm
  have zero : ∀ {S : Hecke K q qi n → Hecke K q qi n}, IsBarAnti τ S → S 0 = 0 := by
    intro S hS
    have h := hS.smul 0 0
    rwa [zero_smul, map_zero, zero_smul] at h
  let f : Hecke K q qi n →ₐ[K] Hecke K q qi n :=
    { toFun := fun x => S (S' x)
      map_one' := by rw [one hS', one hS]
      map_mul' := fun x y => by rw [hS'.mul, hS.mul]
      map_zero' := by rw [zero hS', zero hS]
      map_add' := fun x y => by rw [hS'.add, hS.add]
      commutes' := fun c => by
        rw [Algebra.algebraMap_eq_smul_one, hS'.smul, hS.smul, hτ, one hS', one hS] }
  have hf : f = AlgHom.id K _ := by
    apply Hecke.hom_ext
    intro i
    change S (S' (Hecke.σ K q qi n i)) = Hecke.σ K q qi n i
    have h : Hecke.σInv K q qi n i = Hecke.σ K q qi n i + (-(q - qi)) • 1 := by
      rw [Hecke.σInv, neg_smul, sub_eq_add_neg]
    rw [hS'.sigma, h, hS.add, hS.smul, hS.sigma, one hS, map_neg, map_sub, hτq, hτqi, h,
      add_assoc, ← add_smul]
    simp
  exact AlgHom.congr_fun hf x

section Bar

variable (hqi : q * qi = 1) (τ : K →+* K) (hτq : τ q = qi) (hτqi : τ qi = q)

/-- **The bar anti-involution** `S`: the bar involution followed by the reversal of words. -/
def barAnti (n : ℕ) (x : Hecke K q qi n) : Hecke K q qi n :=
  rev (heckeBarRingHom hqi τ hτq hτqi n x)

theorem barAnti_isBarAnti : IsBarAnti τ (barAnti hqi τ hτq hτqi n) where
  add x y := by rw [barAnti, map_add, rev_add]; rfl
  mul x y := by rw [barAnti, map_mul, rev_mul]; rfl
  smul c x := by rw [barAnti, hecke_bar_ring_hom_smul, rev_smul]; rfl
  sigma i := by rw [barAnti, hecke_bar_ring_hom_sigma, rev_sigmaInv]

theorem barAnti_one : barAnti hqi τ hτq hτqi n 1 = 1 := by rw [barAnti, map_one, rev_one]

/-- `S (c) = τ c` on scalars; in particular `S q = q⁻¹` and `S (q - q⁻¹) = -(q - q⁻¹)`. -/
theorem barAnti_algebraMap (c : K) :
    barAnti hqi τ hτq hτqi n (algebraMap K _ c) = algebraMap K _ (τ c) := by
  rw [Algebra.algebraMap_eq_smul_one, (barAnti_isBarAnti hqi τ hτq hτqi).smul, barAnti_one,
    Algebra.algebraMap_eq_smul_one]

theorem barAnti_sigmaInv (i : Fin n) :
    barAnti hqi τ hτq hτqi n (Hecke.σInv K q qi n i) = Hecke.σ K q qi n i := by
  have h := bar_letter hqi τ hτq hτqi (n := n) (i, false)
  simp only [letter, Bool.false_eq_true, if_false, Bool.not_false, if_true] at h
  rw [barAnti, h, rev_sigma]

/-- **`S` is an involution.** -/
theorem barAnti_involutive (hτ : Function.Involutive τ) :
    Function.Involutive (barAnti hqi τ hτq hτqi n) := by
  intro x
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · let f : Hecke K q qi 0 →ₐ[K] Hecke K q qi 0 :=
      { toFun := fun x => barAnti hqi τ hτq hτqi 0 (barAnti hqi τ hτq hτqi 0 x)
        map_one' := by rw [barAnti_one, barAnti_one]
        map_mul' := fun x y => by
          rw [(barAnti_isBarAnti hqi τ hτq hτqi).mul, (barAnti_isBarAnti hqi τ hτq hτqi).mul]
        map_zero' := by simp [barAnti, rev]
        map_add' := fun x y => by
          rw [(barAnti_isBarAnti hqi τ hτq hτqi).add, (barAnti_isBarAnti hqi τ hτq hτqi).add]
        commutes' := fun c => by rw [barAnti_algebraMap, barAnti_algebraMap, hτ] }
    have hf : f = AlgHom.id K _ := Hecke.hom_ext K q qi 0 fun i => i.elim0
    exact AlgHom.congr_fun hf x
  · exact (barAnti_isBarAnti hqi τ hτq hτqi).comp_eq hqi hτ hτq hτqi
      (barAnti_isBarAnti hqi τ hτq hτqi) ⟨0, hn⟩ x

include hqi hτq hτqi in
/-- **Existence and uniqueness of the bar anti-involution**, as soon as there is a generator. -/
theorem existsUnique_barAnti (hτ : Function.Involutive τ) (i₀ : Fin n) :
    ∃! S : Hecke K q qi n → Hecke K q qi n, IsBarAnti τ S := by
  refine ⟨barAnti hqi τ hτq hτqi n, barAnti_isBarAnti hqi τ hτq hτqi, fun S' hS' => ?_⟩
  funext x
  have h := (barAnti_isBarAnti hqi τ hτq hτqi).comp_eq hqi hτ hτq hτqi hS' i₀ x
  exact (barAnti_involutive hqi τ hτq hτqi hτ).injective
    (h.trans (barAnti_involutive hqi τ hτq hτqi hτ x).symm)

/-- The elements `x + S x` are fixed by `S`. -/
theorem barAnti_add_self (hτ : Function.Involutive τ) (x : Hecke K q qi n) :
    barAnti hqi τ hτq hτqi n (x + barAnti hqi τ hτq hτqi n x) =
      x + barAnti hqi τ hτq hτqi n x := by
  rw [(barAnti_isBarAnti hqi τ hτq hτqi).add, barAnti_involutive hqi τ hτq hτqi hτ, add_comm]

/-- For a generator the fixed element is `σ_i + σ_i⁻¹ = 2 σ_i - (q - q⁻¹)`. -/
theorem sigma_add_barAnti (i : Fin n) :
    Hecke.σ K q qi n i + barAnti hqi τ hτq hτqi n (Hecke.σ K q qi n i) =
      (2 : K) • Hecke.σ K q qi n i - (q - qi) • 1 := by
  rw [(barAnti_isBarAnti hqi τ hτq hτqi).sigma, Hecke.σInv, two_smul]; abel

/-! ### The Markov trace -/

theorem barAnti_heckeIncl (x : Hecke K q qi n) :
    barAnti hqi τ hτq hτqi (n + 1) (heckeIncl K q qi n x) =
      heckeIncl K q qi n (barAnti hqi τ hτq hτqi n x) := by
  have hS := barAnti_isBarAnti (n := n) hqi τ hτq hτqi
  have hS' := barAnti_isBarAnti (n := n + 1) hqi τ hτq hτqi
  induction x using hecke_induction with
  | scalar c => rw [AlgHom.commutes, barAnti_algebraMap, barAnti_algebraMap, AlgHom.commutes]
  | sigma i => rw [heckeIncl_σ, hS'.sigma, hS.sigma, Hecke.σInv, Hecke.σInv,
      map_sub, map_smul, map_one, heckeIncl_σ]
  | mul x y hx hy => rw [map_mul, hS'.mul, hx, hy, hS.mul, map_mul]
  | add x y hx hy => rw [map_add, hS'.add, hx, hy, hS.add, map_add]

/-- **The anti-involution commutes with a change of the coefficient ring** that respects the two
involutions of the coefficients. -/
theorem barAnti_baseMap {L : Type*} [CommRing L] (φ : K →+* L) (τ' : L →+* L)
    (hφ : ∀ c, τ' (φ c) = φ (τ c)) (hqi' : φ q * φ qi = 1) (hτq' : τ' (φ q) = φ qi)
    (hτqi' : τ' (φ qi) = φ q) (x : Hecke K q qi n) :
    barAnti hqi' τ' hτq' hτqi' n (baseMap φ q qi n x) =
      baseMap φ q qi n (barAnti hqi τ hτq hτqi n x) := by
  have hS := barAnti_isBarAnti (n := n) hqi τ hτq hτqi
  have hS' := barAnti_isBarAnti (n := n) hqi' τ' hτq' hτqi'
  induction x using hecke_induction with
  | scalar c => rw [baseMap_algebraMap, barAnti_algebraMap, barAnti_algebraMap, baseMap_algebraMap, hφ]
  | sigma i => rw [baseMap_σ, hS'.sigma, hS.sigma, Hecke.σInv, Hecke.σInv, map_sub,
      Algebra.smul_def, Algebra.smul_def, map_mul, baseMap_algebraMap, map_one, baseMap_σ, map_sub, map_sub φ, map_sub]
  | mul x y hx hy => rw [map_mul, hS'.mul, hx, hy, hS.mul, map_mul]
  | add x y hx hy => rw [map_add, hS'.add, hx, hy, hS.add, map_add]

/-- `x ↦ τ (tr (S x))` is a Markov trace with the same parameter. -/
def barTrace (hτ : Function.Involutive τ) {z : K} (hz : τ z = z - (q - qi))
    (T : MarkovTraceFamily K q qi z) : MarkovTraceFamily K q qi z where
  tr n :=
    { toFun := fun x => τ (T.tr n (barAnti hqi τ hτq hτqi n x))
      map_add' := fun x y => by
        rw [(barAnti_isBarAnti hqi τ hτq hτqi).add, map_add, map_add]
      map_smul' := fun c x => by
        rw [(barAnti_isBarAnti hqi τ hτq hτqi).smul, map_smul, smul_eq_mul, map_mul, hτ]; rfl }
  tr_one n := by
    change τ (T.tr n (barAnti hqi τ hτq hτqi n 1)) = 1
    rw [barAnti_one, T.tr_one, map_one]
  tr_cyclic n x y := by
    change τ (T.tr n _) = τ (T.tr n _)
    rw [(barAnti_isBarAnti hqi τ hτq hτqi).mul, (barAnti_isBarAnti hqi τ hτq hτqi).mul,
      T.tr_cyclic]
  tr_incl n x := by
    change τ (T.tr (n + 1) _) = τ (T.tr n _)
    rw [barAnti_heckeIncl, T.tr_incl]
  tr_markov n x := by
    change τ (T.tr (n + 1) _) = z * τ (T.tr n _)
    rw [(barAnti_isBarAnti hqi τ hτq hτqi).mul, T.tr_cyclic, barAnti_heckeIncl,
      (barAnti_isBarAnti hqi τ hτq hτqi).sigma, Hecke.σInv, mul_sub, mul_smul_comm, mul_one,
      map_sub, map_smul, T.tr_markov, T.tr_incl, smul_eq_mul, ← sub_mul, map_mul, ← hz, hτ]

/-- **`tr (S x) = τ (tr x)` for every `x`:** the bar anti-involution inverts `q` in the trace. -/
theorem trace_barAnti (hτ : Function.Involutive τ) {z : K} (hz : τ z = z - (q - qi))
    (T : MarkovTraceFamily K q qi z) (n : ℕ) (x : Hecke K q qi n) :
    T.tr n (barAnti hqi τ hτq hτqi n x) = τ (T.tr n x) := by
  have h := markovTrace_unique (barTrace hqi τ hτq hτqi hτ hz T) T n x
  change τ (T.tr n (barAnti hqi τ hτq hτqi n x)) = _ at h
  rw [← h, hτ]

end Bar

/-- The trace of every generator is the Markov parameter. -/
theorem trace_sigma {z : K} (T : MarkovTraceFamily K q qi z) :
    ∀ (n : ℕ) (i : Fin n), T.tr n (Hecke.σ K q qi n i) = z := by
  intro n
  induction n with
  | zero => exact fun i => i.elim0
  | succ n ih =>
    intro i
    refine Fin.lastCases ?_ (fun j => ?_) i
    · have h := T.tr_markov n 1
      rwa [map_one, one_mul, T.tr_one, mul_one] at h
    · rw [← heckeIncl_σ, T.tr_incl, ih]

/-- The trace of every inverse generator is `z - (q - q⁻¹)`. -/
theorem trace_sigmaInv {z : K} (T : MarkovTraceFamily K q qi z) (n : ℕ) (i : Fin n) :
    T.tr n (Hecke.σInv K q qi n i) = z - (q - qi) := by
  rw [Hecke.σInv, map_sub, map_smul, trace_sigma, T.tr_one, smul_eq_mul, mul_one]

/-- For `(q² + 1) z = q³` with `q² + 1` invertible, inverting `q` turns `z` into `z - (q - q⁻¹)`,
which is also `q⁻⁴ z`. -/
theorem tau_param (hqi : q * qi = 1) (τ : K →+* K) (hτq : τ q = qi) {z : K}
    (hu : IsUnit (q ^ 2 + 1)) (hz : (q ^ 2 + 1) * z = q ^ 3) :
    τ z = z - (q - qi) ∧ z - (q - qi) = qi ^ 4 * z := by
  have h1 : (qi ^ 2 + 1) * τ z = qi ^ 3 := by
    have h := congrArg τ hz
    simpa [hτq] using h
  have h2 : (q ^ 2 + 1) * τ z = qi := by
    linear_combination q ^ 2 * h1 + (-(q * qi + 1) * τ z + q * qi ^ 2 + qi) * hqi
  constructor
  · refine hu.mul_left_cancel ?_
    linear_combination h2 - hz - q * hqi
  · refine hu.mul_left_cancel ?_
    linear_combination (1 - qi ^ 4) * hz - (q ^ 2 * qi ^ 3 + q * qi ^ 2 + qi - q) * hqi

/-! ### The twist cannot be left out -/

/-- **No linear version.** A `K`-linear map that reverses products and sends one `σ_i` to `σ_i⁻¹`
exists only if `2 (q - q⁻¹) = 0` in `K`. -/
theorem two_mul_eq_zero_of_linear (hqi : q * qi = 1) (φ : Hecke K q qi n →ₗ[K] Hecke K q qi n)
    (hmul : ∀ x y, φ (x * y) = φ y * φ x) (i : Fin n)
    (hσ : φ (Hecke.σ K q qi n i) = Hecke.σInv K q qi n i) : 2 * (q - qi) = 0 := by
  have hone : φ 1 = 1 := by
    have h := hmul (Hecke.σ K q qi n i) 1
    rw [mul_one, hσ] at h
    have h2 := congrArg (· * Hecke.σ K q qi n i) h
    simp only [mul_assoc, Hecke.σInv_mul_σ K q qi n hqi i, mul_one] at h2
    exact h2.symm
  have h := congrArg φ (Hecke.σ_quadratic K q qi n i)
  rw [hmul, hσ, map_add, map_smul, map_smul, hσ, hone] at h
  have hc : character K q qi n (Hecke.σ K q qi n i) = q := Hecke.lift_σ K q qi n _ _ _ _ i
  have hci : character K q qi n (Hecke.σInv K q qi n i) = qi := by
    rw [Hecke.σInv, map_sub, map_smul, hc, map_one, smul_eq_mul, mul_one, sub_sub_cancel]
  have h2 := congrArg (character K q qi n) h
  simp only [map_mul, map_add, map_smul, map_one, hci, smul_eq_mul, mul_one] at h2
  linear_combination -2 * (q - qi) * hqi - q * h2

end HeckeTemperleyLieb.BarAntiInvolution

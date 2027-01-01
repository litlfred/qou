import HeckeTemperleyLieb.TLPositiveTraceReality
import HeckeTemperleyLieb.TLSpinChainMarkovTrace

/-!
# A real parameter has a strictly positive Markov trace

The converse of `real_of_faithful`. For real `q` the matrices of the generators in the spin chain are
symmetric, so `ρ (rev x)` is the conjugate transpose of `ρ x`, and the normalised quantum trace of
`rev x · x` is a sum of squares with weights that are products of the numbers `ε q` and `ε q⁻¹`.
For real `q` of either sign both are positive. Hence the trace is positive (`positive_spin`).

It is strictly positive because the trace form is nondegenerate: for real `q` one has `4 ≤ δ²`, so no
quantum integer vanishes (`normInt_pos`).

Together with `real_of_faithful` this gives `exists_strictlyPositive_iff_real`: a strictly positive
Markov trace exists exactly when `q` is real.

-- Ref: [jones1983] V. F. R. Jones, Index for subfactors, Invent. Math. 72 (1983) 1–25
-/

namespace QOU.MathlibExt.TemperleyLiebMarkov

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebSpinChainTwo
open QOU.HeckeTemperleyLieb.TLSpinChainMarkov

/-! ## The generators are symmetric -/

section Symmetric

variable {K : Type*} [CommRing K] [StarRing K] {q qi : K} {n : ℕ}

omit [StarRing K] in
theorem end_mul_entry (f h : Module.End K (Spin n → K)) (σ τ : Spin n) :
    (f * h) (Pi.single τ 1) σ = ∑ ρ, h (Pi.single τ 1) ρ * f (Pi.single ρ 1) σ := by
  rw [Module.End.mul_apply]
  generalize h (Pi.single τ 1) = v
  have hv : v = ∑ ρ, v ρ • (Pi.single ρ 1 : Spin n → K) := by
    funext s; simp [Finset.sum_apply, Pi.single_apply]
  conv_lhs => rw [hv]
  simp only [map_sum, map_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]

omit [StarRing K] in
theorem put_eq_iff (σ τ : Spin n) (i : Fin n) (x y : Fin 2) :
    put σ i x y = τ ↔ (τ i.castSucc = x ∧ τ i.succ = y ∧ ∀ t, t ≠ i.castSucc → t ≠ i.succ → σ t = τ t) := by
  constructor
  · rintro rfl
    refine ⟨by simp, by simp, fun t h1 h2 => by simp [put, h1, h2]⟩
  · rintro ⟨h1, h2, h3⟩
    funext t
    by_cases e2 : t = i.succ
    · subst e2; simp [h2]
    · by_cases e1 : t = i.castSucc
      · subst e1; simp [h1]
      · simp [put, e1, e2, h3 t e1 e2]

theorem Eq_symm (hq : q * qi = 1) (hs : star q = q) (hsi : star qi = qi) (i : Fin n) (σ τ : Spin n) :
    Eq q qi i (Pi.single τ 1) σ = star (Eq q qi i (Pi.single σ 1) τ) := by
  have hsymm : (∀ t, t ≠ i.castSucc → t ≠ i.succ → σ t = τ t) ↔
      (∀ t, t ≠ i.castSucc → t ≠ i.succ → τ t = σ t) :=
    ⟨fun h t a b => (h t a b).symm, fun h t a b => (h t a b).symm⟩
  simp only [Eq_apply, Pi.single_apply, put_eq_iff, hsymm]
  have hq' : qi * q = 1 := by rw [mul_comm, hq]
  by_cases h : ∀ t, t ≠ i.castSucc → t ≠ i.succ → τ t = σ t
  · simp only [eq_true h]
    rcases fin_two_cases (σ i.castSucc) with a | a <;> rcases fin_two_cases (σ i.succ) with b | b <;>
    rcases fin_two_cases (τ i.castSucc) with c | c <;> rcases fin_two_cases (τ i.succ) with d | d <;>
    simp [aq, a, b, c, d, hs, hsi, hq']
  · simp [h]

/-- **`ρ (rev x)` is the conjugate transpose of `ρ x`** for real `q`. -/
theorem spinRepQ_rev (hq : q * qi = 1) (hs : star q = q) (hsi : star qi = qi)
    {δ : K} (hd : δ = q + qi) (hδ : star δ = δ) (x : TLFin K δ n) : ∀ σ τ : Spin n,
    spinRepQ hq hd n (rev hδ x) (Pi.single τ 1) σ = star (spinRepQ hq hd n x (Pi.single σ 1) τ) := by
  induction mem_adjoin_e x using Algebra.adjoin_induction with
  | mem y hy =>
    obtain ⟨i, rfl⟩ := hy
    intro σ τ
    rw [rev_e, spinRepQ_e]; exact Eq_symm hq hs hsi i σ τ
  | algebraMap c =>
    intro σ τ
    rw [rev_algebraMap, AlgHom.commutes, AlgHom.commutes]
    by_cases h : σ = τ
    · subst h; simp [Module.algebraMap_end_apply]
    · simp [Module.algebraMap_end_apply, h, Ne.symm h]
  | add y z _ _ hy hz =>
    intro σ τ
    simp only [map_add, LinearMap.add_apply, Pi.add_apply, star_add, hy, hz]
  | mul y z _ _ hy hz =>
    intro σ τ
    rw [rev_mul, map_mul, map_mul, end_mul_entry, end_mul_entry, star_sum]
    exact Finset.sum_congr rfl fun ρ _ => by rw [hy, hz, star_mul]

end Symmetric

/-! ## Positivity -/

section Positivity

variable {K : Type*} [CommRing K] [StarRing K] [PartialOrder K] [StarOrderedRing K]
  {q qi δ ε : K}

private theorem nonneg_mul {a b : K} (ha : 0 ≤ a) (hb : 0 ≤ b) :
    0 ≤ a * b := by
  rw [StarOrderedRing.nonneg_iff] at hb
  induction hb using AddSubmonoid.closure_induction with
  | mem y hy =>
    obtain ⟨s, rfl⟩ := hy
    convert star_left_conjugate_nonneg ha s using 1; dsimp only; ring
  | zero => rw [mul_zero]
  | add y z _ _ hy hz => rw [mul_add]; exact add_nonneg hy hz

/-- **The spin-chain Markov trace is positive** when `q` is real and `ε q`, `ε q⁻¹` are not
negative. -/
theorem positive_spin (hq : q * qi = 1) (hs : star q = q) (hsi : star qi = qi) (hd : δ = q + qi)
    (hε : δ * ε = 1) (hδ : star δ = δ) (h0 : 0 ≤ ε * q) (h1 : 0 ≤ ε * qi) (n : ℕ) :
    Positive (spinMarkovTower hq hd hε) hδ n := by
  intro x
  have hw : ∀ τ : Spin n, 0 ≤ ε ^ (n + 1) * wt q qi τ := fun τ => by
    have : ε ^ (n + 1) * wt q qi τ = ∏ t, ε * g q qi (τ t) := by
      rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin]; rfl
    rw [this]
    have hg : ∀ y : Fin 2, 0 ≤ ε * g q qi y := fun y => by
      rcases fin_two_cases y with h | h <;> simp [h, g, h0, h1]
    exact Finset.prod_induction _ (0 ≤ ·) (fun _ _ => nonneg_mul) (by simp)
      fun t _ => hg _
  show 0 ≤ ε ^ (n + 1) • trw q qi n (spinRepQ hq hd n (rev hδ x * x))
  rw [map_mul]
  show 0 ≤ ε ^ (n + 1) • ∑ τ, wt q qi τ * (spinRepQ hq hd n (rev hδ x) * spinRepQ hq hd n x) (Pi.single τ 1) τ
  rw [smul_eq_mul, Finset.mul_sum]
  refine Finset.sum_nonneg fun τ _ => ?_
  rw [end_mul_entry, ← mul_assoc, Finset.mul_sum]
  refine Finset.sum_nonneg fun ρ _ => ?_
  rw [spinRepQ_rev hq hs hsi hd hδ]
  convert star_left_conjugate_nonneg (hw τ) (spinRepQ hq hd n x (Pi.single τ 1) ρ) using 1
  ring

end Positivity

/-! ## Strict positivity -/

section Strict

variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]

/-- **The converse of `four_mul_le_one`**: if `4 c² ≤ 1`, all normalised quantum integers are
positive, since each is at least half its predecessor. -/
theorem normInt_pos {d c : F} (h : d * c = 1) (h4 : 4 * c ^ 2 ≤ 1) (k : ℕ) : 0 < normInt d c k := by
  have key : ∀ k, 0 < normInt d c k ∧ normInt d c k ≤ 2 * normInt d c (k + 1) := by
    intro k
    induction k with
    | zero => rw [normInt_zero, normInt_one h]; norm_num
    | succ k ih =>
      have hb : 0 < normInt d c (k + 1) := by linarith [ih.1, ih.2]
      refine ⟨hb, ?_⟩
      rw [normInt_add_two h]
      have h1 := mul_le_mul_of_nonneg_right h4 ih.1.le
      linarith [ih.2]
  exact (key k).1

variable [Archimedean F]
variable {K : Type*} [CommRing K] [StarRing K] [PartialOrder K] [StarOrderedRing K]
  [NoZeroDivisors K] [Nontrivial K]

/-- A Markov trace is **strictly positive** when `τ (rev x · x) ≥ 0` for every `x` on every number
of strands, with equality only at `x = 0`. -/
def StrictlyPositive {δ ε : K} (T : MarkovTower δ ε) (hδ : star δ = δ) : Prop :=
  (∀ n, Positive T hδ n) ∧ ∀ n (x : TLFin K δ n), T.τ n (rev hδ x * x) = 0 → x = 0

variable (r : F →+* K) (hr : ∀ x, 0 ≤ r x ↔ 0 ≤ x) (hsa : ∀ a : K, star a = a → ∃ x, r x = a)
  (hU : ∀ x : F, 0 < x → IsUnit x) {q qi ε : K} (hq : q * qi = 1) (hε : (q + qi) * ε = 1)
  (hδ : star (q + qi) = q + qi)

include hr hsa hU in
omit [Archimedean F] [Nontrivial K] in
/-- **For real `q` the spin-chain Markov trace is strictly positive.** -/
theorem strictlyPositive_spin (hs : star q = q) : StrictlyPositive (spinMarkovTower hq rfl hε) hδ := by
  have hsi : star qi = qi := by
    have h2 : q * star qi = 1 := by
      have := congrArg star hq
      rwa [star_mul, hs, star_one, mul_comm] at this
    linear_combination qi * h2 - star qi * hq
  have hsε : star ε = ε := by
    have h2 : (q + qi) * star ε = 1 := by
      have := congrArg star hε
      rwa [star_mul, hδ, star_one, mul_comm] at this
    linear_combination ε * h2 - star ε * hε
  obtain ⟨a, ha⟩ := hsa _ hs
  obtain ⟨b, hb⟩ := hsa _ hsi
  obtain ⟨c, hc⟩ := hsa _ hsε
  have hinj : Function.Injective r := (injective_iff_map_eq_zero r).mpr fun x hx =>
    le_antisymm (neg_nonneg.mp ((hr _).mp (by rw [map_neg, hx, neg_zero])))
      ((hr _).mp (by rw [hx]))
  have hab : a * b = 1 := hinj (by rw [map_mul, ha, hb, hq, map_one])
  have hdc : (a + b) * c = 1 := hinj (by rw [map_mul, map_add, ha, hb, hc, hε, map_one])
  -- the two weights are positive
  have hca : 0 ≤ c * a := by
    have h1 : c * a * (a ^ 2 + 1) = a ^ 2 := by linear_combination a ^ 2 * hdc - c * a * hab
    by_contra hn
    nlinarith [sq_nonneg a, mul_pos (neg_pos.mpr (not_le.mp hn)) (show 0 < a ^ 2 + 1 by positivity)]
  have hcb : 0 ≤ c * b := by
    have h1 : c * b * (b ^ 2 + 1) = b ^ 2 := by linear_combination b ^ 2 * hdc - c * b * hab
    by_contra hn
    nlinarith [sq_nonneg b, mul_pos (neg_pos.mpr (not_le.mp hn)) (show 0 < b ^ 2 + 1 by positivity)]
  have hP : ∀ n, Positive (spinMarkovTower hq rfl hε) hδ n :=
    positive_spin hq hs hsi rfl hε hδ (by rw [← hc, ← ha, ← map_mul, hr]; exact hca)
      (by rw [← hc, ← hb, ← map_mul, hr]; exact hcb)
  -- no quantum integer vanishes
  have h4 : 4 * c ^ 2 ≤ 1 := by
    have h1 : (a + b) ^ 2 * c ^ 2 = 1 := by rw [← mul_pow, hdc, one_pow]
    have h2 : 1 - 4 * c ^ 2 = ((a - b) * c) ^ 2 := by linear_combination -h1 + 4 * c ^ 2 * hab
    linarith [sq_nonneg ((a - b) * c)]
  have hu : ∀ k, IsUnit (qint (q + qi) (k + 1)) := fun k => by
    rw [← ha, ← hb, ← map_add, ← (map_qint r (a + b) k).2]
    exact (isUnit_of_mul_isUnit_left (hU _ (normInt_pos hdc h4 k))).map r
  have hN : ∀ n, Nondegenerate (spinMarkovTower hq rfl hε) n := by
    intro n
    induction n with
    | zero => exact nondegenerate_zero _
    | succ n ih =>
      exact nondegenerate_succ_of_isUnit _ hε n ih (fun k _ => hu k) (hu _).mem_nonZeroDivisors
  exact ⟨hP, fun n x hx => hN n x ((hP n).radical hsε hx)⟩

include hr hsa hU hq hε in
/-- **A strictly positive Markov trace exists exactly when `q` is real.** -/
theorem exists_strictlyPositive_iff_real :
    (∃ T : MarkovTower (q + qi) ε, StrictlyPositive T hδ) ↔ star q = q :=
  ⟨fun ⟨T, hT⟩ => real_of_faithful r hr hsa hU hq hε T hδ hT.1 hT.2,
    fun hs => ⟨_, strictlyPositive_spin r hr hsa hU hq hε hδ hs⟩⟩

include hr hsa hU hq hε in
/-- **Positivity of the Markov trace and the reality of `q`.** If a Markov trace is positive on every
number of strands, then `q` is real, or `q ^ (2k) = 1` for some `k ≥ 3` and on `k - 1` strands there
is a `p ≠ 0` with `τ (rev p · p) = 0`. A strictly positive Markov trace exists exactly when `q` is
real. -/
theorem positive_trace_and_real_parameter :
    (∀ T : MarkovTower (q + qi) ε, (∀ n, Positive T hδ n) → star q = q ∨
      ∃ n, q ^ (2 * (n + 3)) = 1 ∧
        ∃ p : TLFin K (q + qi) (n + 1), p ≠ 0 ∧ T.τ (n + 1) (rev hδ p * p) = 0) ∧
    ((∃ T : MarkovTower (q + qi) ε, StrictlyPositive T hδ) ↔ star q = q) := by
  refine ⟨fun T hT => ?_, exists_strictlyPositive_iff_real r hr hsa hU hq hε hδ⟩
  rcases null_or_real r hr hsa hU hq hε T hδ hT with ⟨n, h0, hp⟩ | h
  · exact Or.inr ⟨n, pow_two_mul_eq_one hq h0, hp⟩
  · exact Or.inl h

end Strict

end QOU.MathlibExt.TemperleyLiebMarkov

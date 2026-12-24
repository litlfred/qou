import QOU.MathlibExt.RiemannHurwitz.QuotientByGroup

/-!
# Orders of automorphisms that fix an ordinary point

`E` is the function field of a curve of genus `g` over an algebraically closed field of
characteristic zero.

* `hurwitz_cyclic`: if an automorphism `σ` of order `n` fixes a point that is not a Weierstrass
  point, then `2 g - 2 = n (2 ⌊g / n⌋ - 2) + Σ_{0 < i < n} |Fix σⁱ|`.
* `no_order_six`, `no_order_nine`: in genus 3 such an automorphism has order neither 6 nor 9.
* `no_order_fifteen`, `no_order_ten`: in genus 4 not 15, in genus 5 not 10.

For example, in genus 3 the formula for `σ³`, `σ²` and `σ`, with `σ` of order 6, gives
`|Fix σ³| = 4`, `|Fix σ²| = 2` and `|Fix σ| = 4`, although `Fix σ ⊆ Fix σ²`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction

namespace RiemannRoch

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]

/-- The number of points that `σ` fixes. -/
noncomputable def fixCount (σ : E ≃ₐ[k] E) : ℕ := (fixedBy (curvePoints k E) σ).ncard

theorem fixedBy_subset_pow (σ : E ≃ₐ[k] E) (i : ℕ) :
    fixedBy (curvePoints k E) σ ⊆ fixedBy (curvePoints k E) (σ ^ i) :=
  fixedBy_subset_fixedBy_zpow _ σ i

/-- Powers that generate the same group fix the same points. -/
theorem fixCount_pow_eq {σ : E ≃ₐ[k] E} {n : ℕ} (hσ : orderOf σ = n) {i j : ℕ} (a b : ℕ)
    (hi : i * a % n = j % n) (hj : j * b % n = i % n) :
    fixCount (σ ^ i) = fixCount (σ ^ j) := by
  have h1 : (σ ^ i) ^ a = σ ^ j := by
    rw [← pow_mul, ← pow_mod_orderOf, hσ, hi, ← hσ, pow_mod_orderOf]
  have h2 : (σ ^ j) ^ b = σ ^ i := by
    rw [← pow_mul, ← pow_mod_orderOf, hσ, hj, ← hσ, pow_mod_orderOf]
  exact congrArg Set.ncard (Set.Subset.antisymm (h1 ▸ fixedBy_subset_pow _ a)
    (h2 ▸ fixedBy_subset_pow _ b))

variable [IsAlgClosed k] [CharZero k] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

/-- **Fixed points of the powers of an automorphism**, with `g'` the genus of the quotient. -/
theorem hurwitz_powers {σ : E ≃ₐ[k] E} {n : ℕ} (hn : 0 < n) (hσ : orderOf σ = n) :
    ∃ g', IsQuotientGenus k (Subgroup.zpowers σ) (genus k E) g' ∧
      (∀ i ∈ Finset.Ico 1 n, (fixedBy (curvePoints k E) (σ ^ i)).Finite) ∧
      (2 * genus k E - 2 : ℤ) = n * (2 * g' - 2) +
        ∑ i ∈ Finset.Ico 1 n, (fixCount (σ ^ i) : ℤ) := by
  have hfin : IsOfFinOrder σ := orderOf_pos_iff.1 (hσ ▸ hn)
  haveI : Finite (Subgroup.zpowers σ) := hfin.finite_zpowers
  obtain ⟨g', h⟩ := exists_quotient (k := k) (E := E) (Subgroup.zpowers σ)
  obtain ⟨T, hT, hRH⟩ := h.hurwitz
  have hne : ∀ i ∈ Finset.Ico 1 n, σ ^ i ≠ 1 := fun i hi => by
    rw [Finset.mem_Ico] at hi
    exact pow_ne_one_of_lt_orderOf (by omega) (hσ ▸ hi.2)
  refine ⟨g', h, fun i hi => T.finite_toSet.subset fun μ hμ => ?_, ?_⟩
  · by_contra hμT
    have h1 : (⟨σ ^ i, i, by simp⟩ : Subgroup.zpowers σ) ∈
        stabilizer (Subgroup.zpowers σ) μ := hμ
    rw [hT μ hμT, Subgroup.mem_bot] at h1
    exact hne i hi (congrArg Subtype.val h1)
  · haveI := Fintype.ofFinite {τ : Subgroup.zpowers σ // τ ≠ 1}
    rw [hRH, Nat.card_zpowers, hσ, sum_card_stabilizer_sub_one T hT, ← Nat.cast_sum]
    congr 2
    symm
    refine Finset.sum_bij (fun i hi => (⟨⟨σ ^ i, i, by simp⟩,
        fun h => hne i hi (congrArg Subtype.val h)⟩ : {τ : Subgroup.zpowers σ // τ ≠ 1}))
      (fun i hi => Finset.mem_univ _) (fun i hi j hj hij => ?_) (fun τ _ => ?_) fun i _ => rfl
    · rw [Finset.mem_Ico] at hi hj
      exact pow_injOn_Iio_orderOf (hσ ▸ hi.2 : i < orderOf σ) (hσ ▸ hj.2 : j < orderOf σ)
        (congrArg (fun τ => τ.1.1) hij)
    · obtain ⟨⟨τ, h1⟩, h2⟩ := τ
      obtain ⟨i, hi⟩ := (hfin.mem_powers_iff_mem_zpowers.2 h1 : τ ∈ Submonoid.powers σ)
      have hi' : σ ^ (i % n) = τ := by rw [← hσ, pow_mod_orderOf]; exact hi
      have h0 : i % n ≠ 0 := fun h0 => h2 (Subtype.ext
        (hi'.symm.trans (by rw [h0, pow_zero]; rfl)))
      exact ⟨i % n, Finset.mem_Ico.2 ⟨by omega, Nat.mod_lt _ hn⟩, Subtype.ext (Subtype.ext hi')⟩

/-- The genus of the quotient is `⌊g / n⌋` if `σ` fixes a point that is not a Weierstrass point. -/
theorem hurwitz_cyclic {σ : E ≃ₐ[k] E} {n : ℕ} (hn : 0 < n) (hσ : orderOf σ = n)
    {ν : curvePoints k E} (hν : ν.1 ∉ weierstrassSet k E (genus k E)) (hf : σ • ν = ν) :
    (∀ i ∈ Finset.Ico 1 n, (fixedBy (curvePoints k E) (σ ^ i)).Finite) ∧
      (2 * genus k E - 2 : ℤ) = n * (2 * (genus k E / n : ℕ) - 2) +
        ∑ i ∈ Finset.Ico 1 n, (fixCount (σ ^ i) : ℤ) := by
  obtain ⟨g', h, h1, h2⟩ := hurwitz_powers (k := k) hn hσ
  have hg' := h.eq_div ν hν (by
    rw [eq_top_iff]
    rintro ⟨_, i, rfl⟩ _
    exact (stabilizer (E ≃ₐ[k] E) ν).zpow_mem hf i)
  rw [Nat.card_zpowers, hσ] at hg'
  exact ⟨h1, hg' ▸ h2⟩

/-- **Involutions.** If there are more than `2 g + 2` Weierstrass points, the quotient by an
involution has positive genus `g'`, and `2 g - 2 = 2 (2 g' - 2) + |Fix t|`. -/
theorem hurwitz_involution {t : E ≃ₐ[k] E} (ht : orderOf t = 2)
    (hW : 2 * genus k E + 2 < (weierstrassSet k E (genus k E)).ncard) :
    (fixedBy (curvePoints k E) t).Finite ∧
      ∃ g' : ℕ, 1 ≤ g' ∧ (2 * genus k E - 2 : ℤ) = 2 * (2 * g' - 2) + fixCount t := by
  obtain ⟨g', h, h1, h2⟩ := hurwitz_powers (k := k) (by norm_num) ht
  have hfin := h1 1 (by simp)
  rw [pow_one] at hfin
  simp only [Finset.sum_singleton, pow_one, show Finset.Ico 1 2 = {1} from rfl, Nat.cast_ofNat] at h2
  refine ⟨hfin, g', Nat.one_le_iff_ne_zero.2 fun h0 => ?_, h2⟩
  have h3 := h.double (by rw [Nat.card_zpowers, ht]) h0
  have h4 : weierstrassSet k E (genus k E) ⊆ Subtype.val '' fixedBy (curvePoints k E) t :=
    fun ν hν => ⟨⟨ν, hν.1⟩, by
      have h5 : (⟨t, Subgroup.mem_zpowers t⟩ : Subgroup.zpowers t) ∈
          stabilizer (Subgroup.zpowers t) (⟨ν, hν.1⟩ : curvePoints k E) := by
        rw [h3 ⟨ν, hν.1⟩ hν]; exact Subgroup.mem_top _
      exact h5, rfl⟩
  have h5 := Set.ncard_le_ncard h4 (hfin.image _)
  rw [Set.ncard_image_of_injective _ Subtype.val_injective] at h5
  change _ ≤ fixCount t at h5
  rw [h0] at h2
  push_cast at h2
  omega

/-- If `u` of prime order `p` commutes with `t` and fixes no fixed point of `t`, then `p` divides
the number of fixed points of `t`. -/
theorem dvd_fixCount {t u : E ≃ₐ[k] E} {p : ℕ} [hp : Fact p.Prime] (hu : u ^ p = 1)
    (htu : t * u = u * t) (hfin : (fixedBy (curvePoints k E) t).Finite)
    (hfix : ∀ ν : curvePoints k E, t • ν = ν → u • ν ≠ ν) : p ∣ fixCount t := by
  haveI := hfin.to_subtype
  have hcomm : ∀ v ∈ Subgroup.zpowers u, t * v = v * t := fun v hv => by
    obtain ⟨i, rfl⟩ := hv
    exact (show Commute t u from htu).zpow_right i
  have hmem : ∀ v : E ≃ₐ[k] E, t * v = v * t → ∀ ν ∈ fixedBy (curvePoints k E) t,
      v • ν ∈ fixedBy (curvePoints k E) t := fun v hv ν hν => by
    rw [mem_fixedBy, ← mul_smul, hv, mul_smul, mem_fixedBy.1 hν]
  letI : MulAction (Subgroup.zpowers u) (fixedBy (curvePoints k E) t) :=
    { smul := fun v ν => ⟨v.1 • ν.1, hmem v.1 (hcomm v.1 v.2) ν.1 ν.2⟩
      one_smul := fun ν => Subtype.ext (one_smul _ ν.1)
      mul_smul := fun v w ν => Subtype.ext (mul_smul v.1 w.1 ν.1) }
  have hP : IsPGroup p (Subgroup.zpowers u) := fun v => ⟨1, by
    obtain ⟨_, i, rfl⟩ := v
    refine Subtype.ext ?_
    change (u ^ i) ^ p ^ 1 = 1
    rw [pow_one, ← zpow_natCast, ← zpow_mul, mul_comm, zpow_mul, zpow_natCast, hu, one_zpow]⟩
  have h2 := hP.card_modEq_card_fixedPoints (fixedBy (curvePoints k E) t)
  haveI : IsEmpty (fixedPoints (Subgroup.zpowers u) (fixedBy (curvePoints k E) t)) :=
    ⟨fun ν => hfix ν.1.1 ν.1.2
      (congrArg Subtype.val (ν.2 ⟨u, Subgroup.mem_zpowers u⟩))⟩
  have h3 : Nat.card (fixedPoints (Subgroup.zpowers u) (fixedBy (curvePoints k E) t)) = 0 :=
    Nat.card_of_isEmpty
  rw [h3] at h2
  rw [fixCount, ← Nat.card_coe_set_eq]
  exact Nat.modEq_zero_iff_dvd.1 h2

section orders

variable {σ : E ≃ₐ[k] E} {ν : curvePoints k E}
  (hν : ν.1 ∉ weierstrassSet k E (genus k E)) (hf : σ • ν = ν)
include hν hf

theorem pow_fixes (i : ℕ) : σ ^ i • ν = ν := fixedBy_subset_pow σ i hf

theorem fixCount_le_pow {n : ℕ} (hn : 0 < n) (hσ : orderOf σ = n) {i : ℕ} (h1 : 1 ≤ i)
    (hi : i < n) : fixCount σ ≤ fixCount (σ ^ i) :=
  Set.ncard_le_ncard (fixedBy_subset_pow σ i)
    ((hurwitz_cyclic hn hσ hν hf).1 i (Finset.mem_Ico.2 ⟨h1, hi⟩))

/-- The formula for the power `σᵈ`, of order `m = n / d`. -/
theorem hurwitz_pow {n : ℕ} (hσ : orderOf σ = n) (d m : ℕ) (hd : 0 < d) (hm : 0 < m)
    (hn : n = d * m) : (2 * genus k E - 2 : ℤ) = m * (2 * (genus k E / m : ℕ) - 2) +
      ∑ i ∈ Finset.Ico 1 m, (fixCount (σ ^ (d * i)) : ℤ) := by
  have h1 : orderOf (σ ^ d) = m := by
    rw [orderOf_pow_of_dvd hd.ne' (by rw [hσ, hn]; exact dvd_mul_right _ _), hσ, hn,
      Nat.mul_div_cancel_left _ hd]
  have h2 := (hurwitz_cyclic hm h1 hν (pow_fixes hν hf d)).2
  simpa only [← pow_mul] using h2

theorem no_order_six (hg : genus k E = 3) : orderOf σ ≠ 6 := by
  intro hσ
  have h1 := hurwitz_pow hν hf hσ 1 6 (by norm_num) (by norm_num) rfl
  have h2 := hurwitz_pow hν hf hσ 2 3 (by norm_num) (by norm_num) rfl
  have h3 := hurwitz_pow hν hf hσ 3 2 (by norm_num) (by norm_num) rfl
  have h4 := fixCount_le_pow hν hf (by norm_num) hσ (i := 2) (by norm_num) (by norm_num)
  have e5 := fixCount_pow_eq hσ (i := 5) (j := 1) 5 5 rfl rfl
  have e4 := fixCount_pow_eq hσ (i := 4) (j := 2) 2 2 rfl rfl
  rw [hg] at h1 h2 h3
  simp [Finset.sum_Ico_succ_top] at h1 h2 h3
  simp only [pow_one] at *
  omega

theorem no_order_nine (hg : genus k E = 3) : orderOf σ ≠ 9 := by
  intro hσ
  have h1 := hurwitz_pow hν hf hσ 1 9 (by norm_num) (by norm_num) rfl
  have h2 := hurwitz_pow hν hf hσ 3 3 (by norm_num) (by norm_num) rfl
  have h4 := fixCount_le_pow hν hf (by norm_num) hσ (i := 3) (by norm_num) (by norm_num)
  have e2 := fixCount_pow_eq hσ (i := 2) (j := 1) 5 2 rfl rfl
  have e4 := fixCount_pow_eq hσ (i := 4) (j := 1) 7 4 rfl rfl
  have e5 := fixCount_pow_eq hσ (i := 5) (j := 1) 2 5 rfl rfl
  have e7 := fixCount_pow_eq hσ (i := 7) (j := 1) 4 7 rfl rfl
  have e8 := fixCount_pow_eq hσ (i := 8) (j := 1) 8 8 rfl rfl
  have e6 := fixCount_pow_eq hσ (i := 6) (j := 3) 2 2 rfl rfl
  rw [hg] at h1 h2
  simp [Finset.sum_Ico_succ_top] at h1 h2
  simp only [pow_one] at *
  omega

theorem no_order_ten (hg : genus k E = 5) : orderOf σ ≠ 10 := by
  intro hσ
  have h1 := hurwitz_pow hν hf hσ 1 10 (by norm_num) (by norm_num) rfl
  have h2 := hurwitz_pow hν hf hσ 2 5 (by norm_num) (by norm_num) rfl
  have h5 := hurwitz_pow hν hf hσ 5 2 (by norm_num) (by norm_num) rfl
  have h4 := fixCount_le_pow hν hf (by norm_num) hσ (i := 2) (by norm_num) (by norm_num)
  have e3 := fixCount_pow_eq hσ (i := 3) (j := 1) 7 3 rfl rfl
  have e7 := fixCount_pow_eq hσ (i := 7) (j := 1) 3 7 rfl rfl
  have e9 := fixCount_pow_eq hσ (i := 9) (j := 1) 9 9 rfl rfl
  have e4 := fixCount_pow_eq hσ (i := 4) (j := 2) 3 2 rfl rfl
  have e6 := fixCount_pow_eq hσ (i := 6) (j := 2) 2 3 rfl rfl
  have e8 := fixCount_pow_eq hσ (i := 8) (j := 2) 4 4 rfl rfl
  rw [hg] at h1 h2 h5
  simp [Finset.sum_Ico_succ_top] at h1 h2 h5
  simp only [pow_one] at *
  omega

theorem no_order_fifteen (hg : genus k E = 4) : orderOf σ ≠ 15 := by
  intro hσ
  have h1 := hurwitz_pow hν hf hσ 1 15 (by norm_num) (by norm_num) rfl
  have h3 := hurwitz_pow hν hf hσ 3 5 (by norm_num) (by norm_num) rfl
  have h5 := hurwitz_pow hν hf hσ 5 3 (by norm_num) (by norm_num) rfl
  have e2 := fixCount_pow_eq hσ (i := 2) (j := 1) 8 2 rfl rfl
  have e4 := fixCount_pow_eq hσ (i := 4) (j := 1) 4 4 rfl rfl
  have e7 := fixCount_pow_eq hσ (i := 7) (j := 1) 13 7 rfl rfl
  have e8 := fixCount_pow_eq hσ (i := 8) (j := 1) 2 8 rfl rfl
  have e11 := fixCount_pow_eq hσ (i := 11) (j := 1) 11 11 rfl rfl
  have e13 := fixCount_pow_eq hσ (i := 13) (j := 1) 7 13 rfl rfl
  have e14 := fixCount_pow_eq hσ (i := 14) (j := 1) 14 14 rfl rfl
  have e6 := fixCount_pow_eq hσ (i := 6) (j := 3) 3 2 rfl rfl
  have e9 := fixCount_pow_eq hσ (i := 9) (j := 3) 2 3 rfl rfl
  have e12 := fixCount_pow_eq hσ (i := 12) (j := 3) 4 4 rfl rfl
  have e10 := fixCount_pow_eq hσ (i := 10) (j := 5) 2 2 rfl rfl
  rw [hg] at h1 h3 h5
  simp [Finset.sum_Ico_succ_top] at h1 h3 h5
  simp only [pow_one] at *
  omega

end orders

end RiemannRoch

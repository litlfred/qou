import BraidKnotOctonion.MixedTensor.Frobenius
import BraidKnotOctonion.MixedTensor.Density
import BraidKnotOctonion.MixedTensor.Bend
import BraidKnotOctonion.QuantumGLHWDimEq
import HeckeTemperleyLieb.NumSYTPos
import Mathlib.RingTheory.Localization.Integer
import Mathlib.RingTheory.Localization.FractionRing

/-!
# Highest-weight vectors of the mixed tensor space

Over a commutative ring, `q` is a unit with inverse `qi` and `1 − qᵏ` a unit for `k ≠ 0`
(`GenericUnits`; over a field: `q ≠ 0` not a root of unity). The existence statements ask for a domain:
they are transferred from the fraction field by clearing denominators. For a weight `μ` let `μ⁺ = μ − n` and `μ⁻ = n − μ` (truncated subtraction), so that the
staircase `μ − n` is `μ⁺ − μ⁻`.

* `hw_word_ne_bot`, `hw_dword_ne_bot`: `V^{⊗k}` has highest-weight vectors of each dominant weight of size `k`, and `W^{⊗l}`
  of each weight `l − β`, `β` antidominant of size `l`.
* `hw_mixed_ne_bot`: if `μ⁺` has size `k` and `μ⁻` size `l`, then `V^{⊗k} ⊗ W^{⊗l}` has highest-weight vectors of weight
  `μ⁺ + l − μ⁻`, and `V^{⊗(k+s)} ⊗ W^{⊗(l+s)}` of weight `μ⁺ + l + s − μ⁻`.
* `rows_of_top`: if `μ⁺` has size `m`, the highest-weight vectors of weight `μ` in `V^{⊗m} ⊗ W^{⊗n}` are highest-weight vectors
  in each of the two factors.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MixedTensor

open Finset QOU.IwahoriHecke.TensorEmbedGL QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.QuantumGL QOU.SchurWeyl
open GenericParameter

variable {K : Type*} [CommRing K] {d : ℕ} {m n : ℕ}

/-! ## Reversal of the letters -/

theorem lowerEnd_rev {R : Type*} [CommRing R] (q qi : R) {i j : Fin d} (hij : (j : ℕ) = i + 1) :
    ∀ {n : ℕ} (v : Tensor R d n) (a : Fin n → Fin d),
      lowerEnd qi q n i j (fun b => v (Fin.rev ∘ b)) a = raiseEnd q qi n j.rev i.rev v (Fin.rev ∘ a)
  | 0, v, a => by rw [lowerEnd, raiseEnd, endOf_lowerOp_zero, endOf_raiseOp_zero]; rfl
  | n + 1, v, a => by
    obtain ⟨⟨a, x⟩, rfl⟩ := (snocE d n).surjective a
    have h : ∀ (b : Fin n → Fin d) y, (Fin.rev ∘ (Fin.snoc b y : Fin (n + 1) → Fin d) : Fin (n + 1) → Fin d) =
        Fin.snoc (Fin.rev ∘ b) y.rev := fun b y => by
      funext k
      refine Fin.lastCases ?_ (fun k => ?_) k
      · simp only [Function.comp_apply, Fin.snoc_last]
      · simp only [Function.comp_apply, Fin.snoc_castSucc]
    have hk : kap qi q i j x = kap q qi j.rev i.rev x.rev := by
      have := ne_of_succ hij
      simp only [kap, Fin.rev_inj]
      split_ifs <;> simp_all
    rw [snocE_apply, h, lowerEnd_snoc', raiseEnd_snoc', hk]
    simp only [h, Fin.rev_inj]
    rw [lowerEnd_rev q qi hij fun b => v (Fin.snoc b x.rev)]

theorem content_rev (b : Fin n → Fin d) (x : Fin d) : content (Fin.rev ∘ b) x = content b x.rev := by
  rw [content_eq_sum, content_eq_sum]
  exact sum_congr rfl fun k _ => by rw [Function.comp_apply]; simp only [Fin.rev_eq_iff]

theorem exponent_eq (b : Fin n → Fin d) (x : Fin d) : (∑ k, if x = b k then 0 else 1) = n - content b x := by
  have h : (∑ k, if x = b k then 0 else 1) + content b x = n := by
    rw [content_eq_sum, ← sum_add_distrib]
    refine (sum_congr rfl fun k _ => ?_).trans (by rw [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one]; rfl : ∑ _k : Fin n, 1 = n)
    by_cases h : x = b k
    · rw [if_pos h, if_pos h.symm]
    · rw [if_neg h, if_neg (Ne.symm h)]
  omega

theorem content_le (a : Fin n → Fin d) (x : Fin d) : content a x ≤ n := by
  rw [content]; exact (card_filter_le _ _).trans (by rw [card_univ, Fintype.card_fin])

/-! ## The two factors -/

section Ring

/-- For a unit generic `q`, `q^k c = q^l c` with `c ≠ 0` forces `k = l`. -/
private theorem pow_inj_of_mul_eq {q c : K} (hq : IsUnit q) (hgen : GenericUnits q) (hc : c ≠ 0)
    {k l : ℕ} (h : q ^ k * c = q ^ l * c) : k = l := by
  have key : ∀ k l : ℕ, k ≤ l → q ^ k * c = q ^ l * c → k = l := by
    intro k l hkl h
    obtain ⟨e, rfl⟩ := Nat.exists_eq_add_of_le hkl
    rcases Nat.eq_zero_or_pos e with rfl | he
    · rfl
    have hu : IsUnit (1 - q ^ e) := by
      have := hgen (e : ℤ) (by exact_mod_cast he.ne')
      rwa [rzpow_natCast] at this
    have h0 : (q ^ k * (1 - q ^ e)) * c = 0 := by linear_combination h
    exact absurd ((((hq.pow k).mul hu).mul_right_eq_zero).1 h0) hc
  rcases le_total k l with hkl | hkl
  · exact key k l hkl h
  · exact (key l k hkl h.symm).symm

/-- The raising operators commute with a change of base ring. -/
theorem map_raiseEnd {S : Type*} [CommRing S] (φ : K →+* S) (q qi : K) (i j : Fin d)
    (v : Tensor K d n) (a : Fin n → Fin d) :
    φ (raiseEnd q qi n i j v a) = raiseEnd (φ q) (φ qi) n i j (fun c => φ (v c)) a := by
  change φ (∑ b, raiseOp q qi i j a b * v b) = ∑ b, raiseOp (φ q) (φ qi) i j a b * φ (v b)
  rw [map_sum, ← raiseOp_map φ q qi i j]
  exact sum_congr rfl fun c _ => map_mul φ _ _

variable {q qi : K} (hqi : q * qi = 1) (hgen : GenericUnits q)

include hqi hgen

omit hqi in
/-- `[d]_{q²} = ∑_{k < d} q^{2k}` is a unit for `d ≠ 0`. -/
theorem sum_pow_isUnit {k : ℕ} (hk : k ≠ 0) : IsUnit (∑ j ∈ range k, (q ^ 2) ^ j) := by
  have h1 := geom_sum_mul (q ^ 2) k
  have h2 : IsUnit (1 - q ^ (2 * k)) := by
    have := hgen ((2 * k : ℕ) : ℤ) (by exact_mod_cast (by omega : 2 * k ≠ 0))
    rwa [rzpow_natCast] at this
  have h3 : IsUnit ((∑ j ∈ range k, (q ^ 2) ^ j) * (q ^ 2 - 1)) := by
    rw [h1, ← pow_mul, ← neg_sub]; exact h2.neg
  exact isUnit_of_mul_isUnit_left h3

/-- Weights of highest-weight vectors in `V^{⊗n}`. -/
theorem content_of_hw_word {μ : Fin d → ℕ} {v : Tensor K d n} (hv : v ∈ hw (word q qi n) μ)
    {a : Fin n → Fin d} (ha : v a ≠ 0) : content a = μ := funext fun x => by
  have h1 := hv.1 (fun y => if y = x then q else 1) a
  change (∏ k, (fun y => if y = x then q else (1 : K)) (a k)) * v a = _ at h1
  rw [prod_eq_prod_pow_content (fun y => if y = x then q else (1 : K)) a] at h1
  simp only [ite_pow, one_pow, prod_ite_eq', mem_univ, if_true] at h1
  exact pow_inj_of_mul_eq (IsUnit.of_mul_eq_one (a := q) qi hqi) hgen ha h1

omit hqi hgen in
theorem mem_hw_word {q qi : K} {μ : Fin d → ℕ} {v : Tensor K d n} (h : ∀ a, v a ≠ 0 → content a = μ)
    (h' : ∀ i j : Fin d, (j : ℕ) = i + 1 → raiseEnd q qi n i j v = 0) : v ∈ hw (word q qi n) μ := by
  refine ⟨fun g a => ?_, h'⟩
  by_cases ha : v a = 0
  · rw [ha, mul_zero, mul_zero]
  · change (∏ k, g (a k)) * _ = _
    rw [prod_eq_prod_pow_content, h a ha]

omit hqi hgen in
theorem mem_hw_dword {q qi : K} {β : Fin d → ℕ} {v : Tensor K d n} (h : ∀ a, v a ≠ 0 → content a = β)
    (h' : ∀ i j : Fin d, (j : ℕ) = i + 1 → lowerEnd qi q n i j v = 0) : v ∈ hw (dword q qi n) fun x => n - β x := by
  refine ⟨fun g a => ?_, h'⟩
  by_cases ha : v a = 0
  · rw [ha, mul_zero, mul_zero]
  · rw [dword_wt]
    simp only [exponent_eq, h a ha]

/-- **`V^{⊗n}` has highest-weight vectors of every dominant weight of size `n`**, over a domain.
Over the fraction field this is `hw_word_ne_bot_field`; a nonzero vector there, with its
denominators cleared, is a nonzero highest-weight vector over `K`. -/
theorem hw_word_ne_bot [IsDomain K] [NeZero d] {μ : Fin d → ℕ} (hμ : IsDom μ) (hs : ∑ x, μ x = n) :
    hw (word q qi n) μ ≠ ⊥ := by
  let φ := algebraMap K (FractionRing K)
  have hinj : Function.Injective φ := IsFractionRing.injective K (FractionRing K)
  have hφ : φ q * φ qi = 1 := by rw [← map_mul, hqi, map_one]
  have hq0 : φ q ≠ 0 := left_ne_zero_of_mul_eq_one hφ
  have hφqi : φ qi = (φ q)⁻¹ := eq_inv_of_mul_eq_one_right hφ
  have hgenF : NotRootOfUnity (φ q) := fun m hm h1 => by
    have hu := (hgen (m : ℤ) (by exact_mod_cast hm.ne')).map φ
    rw [rzpow_natCast, map_sub, map_one, map_pow, h1, sub_self] at hu
    exact not_isUnit_zero hu
  have hF := hw_word_ne_bot_field hq0 hgenF n hμ hs
  rw [← hφqi] at hF
  obtain ⟨w, hwF, hw0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hF
  obtain ⟨b, hb⟩ := IsLocalization.exist_integer_multiples (nonZeroDivisors K) Finset.univ w
  choose v hv using fun a => hb a (mem_univ a)
  have hv' : ∀ a, φ (v a) = φ b * w a := fun a => (hv a).trans (Algebra.smul_def _ _)
  have hb0 : φ b ≠ 0 := IsFractionRing.to_map_ne_zero_of_mem_nonZeroDivisors b.2
  have hmem : v ∈ hw (word q qi n) μ := by
    refine mem_hw_word (fun a ha => content_of_hw_word hφ
      ((notRootOfUnity_iff_genericUnits).1 hgenF) hwF fun h0 => ha (hinj ?_))
      fun i j hij => funext fun a => hinj ?_
    · rw [map_zero, ← mul_eq_zero_of_right (φ b) h0, ← hv' a]
    · rw [map_raiseEnd, Pi.zero_apply, map_zero]
      rw [show (fun c => φ (v c)) = φ b • w from funext fun c => hv' c, map_smul,
        show raiseEnd (φ q) (φ qi) n i j w = 0 from hwF.2 i j hij, smul_zero, Pi.zero_apply]
  obtain ⟨a, ha⟩ := Function.ne_iff.1 hw0
  intro h
  have h1 : v = 0 := (Submodule.mem_bot K).1 (h ▸ hmem)
  have h2 := hv' a
  rw [h1, Pi.zero_apply, map_zero] at h2
  exact mul_ne_zero hb0 ha h2.symm

theorem hw_dword_ne_bot [IsDomain K] [NeZero d] {β : Fin d → ℕ}
    (hβ : ∀ i j : Fin d, (j : ℕ) = i + 1 → β j ≤ β i) (hs : ∑ x, β x = n) :
    ∃ v ∈ hw (dword q qi n) fun x => n - β x, v ≠ 0 := by
  have h1 : hw (word q qi n) (fun x => β x.rev) ≠ ⊥ := hw_word_ne_bot hqi hgen
    (fun i j hij => hβ j.rev i.rev (by rw [Fin.val_rev, Fin.val_rev]; omega))
    ((Equiv.sum_comp Fin.revPerm β).trans hs)
  obtain ⟨v, hv, hv0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot h1
  refine ⟨fun b => v (Fin.rev ∘ b), mem_hw_dword (fun b hb => funext fun x => ?_)
    (fun i j hij => funext fun b => ?_), fun h => hv0 ?_⟩
  · have h2 := congrFun (content_of_hw_word hqi hgen hv hb) x.rev
    rwa [content_rev, Fin.rev_rev] at h2
  · rw [lowerEnd_rev q qi hij]
    exact congrFun (hv.2 j.rev i.rev (by rw [Fin.val_rev, Fin.val_rev]; omega)) _
  · funext b
    have h2 := congrFun h (Fin.rev ∘ b)
    have e1 : Fin.rev ∘ (Fin.rev ∘ b) = b := by
      rw [← Function.comp_assoc, Fin.rev_involutive.comp_self, Function.id_comp]
    exact (congrArg v e1).symm.trans h2

/-! ## The mixed tensor space -/

theorem weight_of_mem {μ : Fin d → ℕ} {v : (Fin m → Fin d) × (Fin n → Fin d) → K}
    (hv : v ∈ hw (mixed q qi m n) μ) {a : Fin m → Fin d} {b : Fin n → Fin d} (hab : v (a, b) ≠ 0)
    (x : Fin d) : μ x + content b x = content a x + n := by
  have h1 := hv.1 (fun y => if y = x then q else 1) (a, b)
  rw [mixed_wt] at h1
  simp only [ite_pow, one_pow, prod_ite_eq', mem_univ, if_true] at h1
  have h3 := pow_inj_of_mul_eq (IsUnit.of_mul_eq_one (a := q) qi hqi) hgen hab h1
  have h4 := exponent_eq b x
  have h5 := content_le b x
  omega

omit hgen in
theorem cup_mem_hw {μ : Fin d → ℕ} {v : (Fin m → Fin d) × (Fin n → Fin d) → K}
    (hv : v ∈ hw (mixed q qi m n) μ) :
    cup q m n v ∈ hw (mixed q qi (m + 1) (n + 1)) fun x => μ x + 1 := by
  refine ⟨fun h p => ?_, fun i j hij => ?_⟩
  · have h1 := congrFun (cup_wt q qi h v) p
    rw [show (fun p => (mixed q qi m n).wt h p * v p) = (∏ x, h x ^ μ x) • v from
      funext fun p => hv.1 h p, map_smul] at h1
    refine h1.trans ?_
    change (∏ y, h y) * ((∏ x, h x ^ μ x) * _) = _
    rw [← mul_assoc, ← prod_mul_distrib]
    exact congrArg (· * _) (prod_congr rfl fun x _ => (pow_succ' _ _).symm)
  · rw [← cup_up hqi hij, hv.2 i j hij, map_zero]

theorem cup_ne_zero [NeZero d] {v : (Fin m → Fin d) × (Fin n → Fin d) → K} (hv : v ≠ 0) :
    cup q m n v ≠ 0 := fun h => hv <| by
  have h1 := cap_cup (q := q) v
  rw [h, map_zero] at h1
  exact (sum_pow_isUnit hgen (NeZero.ne d)).smul_left_cancel.1 (h1.symm.trans (smul_zero _).symm)

theorem hw_mixed_ne_bot [IsDomain K] [NeZero d] {α β : Fin d → ℕ} (hα : IsDom α)
    (hβ : ∀ i j : Fin d, (j : ℕ) = i + 1 → β j ≤ β i) (hm : ∑ x, α x = m) (hn : ∑ x, β x = n) :
    ∀ s, ∃ v ∈ hw (mixed q qi (m + s) (n + s)) (fun x => α x + (n - β x) + s), v ≠ 0
  | 0 => by
    obtain ⟨v, hv, hv0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot (hw_word_ne_bot hqi hgen hα hm)
    obtain ⟨w, hw', hw0⟩ := hw_dword_ne_bot hqi hgen hβ hn
    refine ⟨fun p => v p.1 * w p.2, ⟨fun h p => ?_, fun i j hij => ?_⟩, fun h => ?_⟩
    · have h1 := hv.1 h p.1
      have h2 := hw'.1 h p.2
      change (word q qi m).wt h p.1 * (dword q qi n).wt h p.2 * (v p.1 * w p.2) = _
      simp only [add_zero, pow_add, prod_mul_distrib]
      linear_combination (dword q qi n).wt h p.2 * w p.2 * h1 + (∏ x, h x ^ α x) * v p.1 * h2
    · funext ⟨a, b⟩
      have h1 : raiseEnd q qi m i j v = 0 := hv.2 i j hij
      have h2 : lowerEnd qi q n i j w = 0 := hw'.2 i j hij
      rw [mixed_up_apply hqi hij]
      have h3 : raiseEnd q qi m i j (fun a => v a * w b) = 0 := by
        rw [show (fun a => v a * w b) = w b • v from funext fun a => mul_comm _ _, map_smul, h1, smul_zero]
      have h4 : lowerEnd qi q n i j (fun b => v a * w b) = 0 := by
        rw [show (fun b => v a * w b) = v a • w from rfl, map_smul, h2, smul_zero]
      exact (congrArg₂ (fun x y => _ * x + y) (congrFun h3 a) (congrFun h4 b)).trans (by simp)
    · obtain ⟨a, ha⟩ := Function.ne_iff.1 hv0
      obtain ⟨b, hb⟩ := Function.ne_iff.1 hw0
      exact mul_ne_zero ha hb (congrFun h (a, b))
  | s + 1 => by
    obtain ⟨v, hv, hv0⟩ := hw_mixed_ne_bot hα hβ hm hn s
    exact ⟨cup q (m + s) (n + s) v, cup_mem_hw hqi hv, cup_ne_zero hqi hgen hv0⟩

/-- `e` is not `0` on the highest-weight vectors of weight `μ` with `|μ⁺| ≤ m`. -/
theorem exists_e_ne_zero [IsDomain K] [NeZero d] {α β μ : Fin d → ℕ} (hα : IsDom α)
    (hβ : ∀ i j : Fin d, (j : ℕ) = i + 1 → β j ≤ β i) {s : ℕ}
    (hm : m = ∑ x, α x + s) (hn : n = ∑ x, β x + s) (hμ : ∀ x, μ x = α x + (∑ x, β x - β x) + s + 1) :
    ∃ x ∈ hw (mixed q qi (m + 1) (n + 1)) μ, con0 K d q (m + 1) (n + 1) x ≠ 0 := by
  obtain rfl : μ = _ := funext hμ
  subst hm hn
  obtain ⟨v, hv, hv0⟩ := hw_mixed_ne_bot hqi hgen hα hβ rfl rfl s
  refine ⟨_, cup_mem_hw hqi hv, ?_⟩
  change cup q _ _ (cap q _ _ (cup q _ _ v)) ≠ 0
  rw [cap_cup, map_smul]
  exact fun h => cup_ne_zero hqi hgen hv0
    ((sum_pow_isUnit hgen (NeZero.ne d)).smul_left_cancel.1 (h.trans (smul_zero _).symm))

omit hqi hgen in
theorem raise_ne_zero {q qi : K} {i j : Fin d} (hij : (j : ℕ) = i + 1) {v : Tensor K d n} {a : Fin n → Fin d}
    (h : raiseEnd q qi n i j v a ≠ 0) : ∃ c, v c ≠ 0 ∧ content a j = content c j + 1 := by
  change (∑ b, raiseOp q qi i j a b * v b) ≠ 0 at h
  obtain ⟨c, -, hc⟩ := exists_ne_zero_of_sum_ne_zero h
  exact ⟨c, right_ne_zero_of_mul hc, (content_of_raiseOp_ne_zero q qi hij (left_ne_zero_of_mul hc)).1⟩

/-- Highest-weight vectors of weight `μ` with `|μ⁺| = m` are highest-weight vectors in each factor. -/
theorem rows_of_top [IsDomain K] {μ : Fin d → ℕ} (hs : ∑ x, (μ x - n) = m) {v : (Fin m → Fin d) × (Fin n → Fin d) → K}
    (hv : v ∈ hw (mixed q qi m n) μ) :
    (∀ b, (fun a => v (a, b)) ∈ hw (word q qi m) fun x => μ x - n) ∧
      ∀ a, (fun b => v (a, b)) ∈ hw (dword q qi n) fun x => n - (n - μ x) := by
  have hc : ∀ a b, v (a, b) ≠ 0 → content a = fun x => μ x - n := fun a b hab => by
    have h1 : ∀ x ∈ univ, μ x - n ≤ content a x := fun x _ => by have := weight_of_mem hqi hgen hv hab x; omega
    exact funext fun x => ((sum_eq_sum_iff_of_le h1).1 (hs.trans (sum_content a).symm) x (mem_univ x)).symm
  have hc' : ∀ a b, v (a, b) ≠ 0 → content b = fun x => n - μ x := fun a b hab => funext fun x => by
    have h1 := weight_of_mem hqi hgen hv hab x
    have h2 := congrFun (hc a b hab) x
    omega
  have hu : ∀ i j : Fin d, (j : ℕ) = i + 1 → ∀ a b, raiseEnd q qi m i j (fun a => v (a, b)) a = 0 := fun i j hij a b => by
    by_contra h
    obtain ⟨c, h1, h2⟩ := raise_ne_zero hij h
    have h3 := congrFun (hv.2 i j hij) (a, b)
    rw [mixed_up_apply hqi hij] at h3
    have h4 : lowerEnd qi q n i j (fun b => v (a, b)) b ≠ 0 := fun h5 => by
      rw [h5, add_zero] at h3
      refine mul_ne_zero (prod_ne_zero_iff.2 fun k _ => ?_) h h3
      have hq0 : q ≠ 0 := (IsUnit.of_mul_eq_one (a := q) qi hqi).ne_zero
      have hqi0 : qi ≠ 0 := (IsUnit.of_mul_eq_one_right (b := qi) q hqi).ne_zero
      unfold kap; split_ifs <;> simp [hq0, hqi0]
    have h5 : ∃ c, v (a, c) ≠ 0 := by
      by_contra h6
      push_neg at h6
      exact h4 (by rw [show (fun b => v (a, b)) = 0 from funext h6, map_zero]; rfl)
    obtain ⟨c', h5⟩ := h5
    rw [hc a c' h5, hc c b h1] at h2
    simp only at h2
    omega
  refine ⟨fun b => mem_hw_word (fun a ha => hc a b ha) fun i j hij => funext fun a => hu i j hij a b,
    fun a => mem_hw_dword (β := fun x => n - μ x) (fun b hb => hc' a b hb) fun i j hij => funext fun b => ?_⟩
  have h3 := congrFun (hv.2 i j hij) (a, b)
  rwa [mixed_up_apply hqi hij, hu i j hij, mul_zero, zero_add] at h3

end Ring

end QOU.SchurWeyl.MixedTensor

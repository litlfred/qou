/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.LexMinimalCone
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.LinearAlgebra.Dual.Lemmas

/-!
# Half-open decomposition of a rational cone by a generic direction

Move a point `x` of the cone spanned by `v` a little in a generic direction `u`. The moved point has
a good representation, and its support is one fixed basis `F` for all small steps. So the points that
stay in the cone when moved along `u` fall into disjoint half-open simplicial cones, one for each
good basis; which walls of the cone on `F` are kept is read off from the signs of the coordinates of
`u` in `F`.
-/

set_option autoImplicit false

namespace MathlibExt.GenericConeDecomposition

open Finset LexMinimalCone

variable {n : ℕ} {W : Type*} [AddCommGroup W] [Module ℚ W]

/-- `a` is supported in `F`. -/
def SuppIn (F : Finset (Fin n)) (a : Fin n → ℚ) : Prop := ∀ i ∉ F, a i = 0

/-- The cone spanned by `v`. -/
def InCone (v : Fin n → W) (x : W) : Prop := ∃ a : Fin n → ℚ, (∀ i, 0 ≤ a i) ∧ comb v a = x

/-- The vectors with index in `F` span. -/
def Spans (v : Fin n → W) (F : Finset (Fin n)) : Prop := ∀ x, ∃ a, SuppIn F a ∧ comb v a = x

/-- A good set whose vectors span: a basis occurring in the decomposition. -/
def GoodBasis (v : Fin n → W) (F : Finset (Fin n)) : Prop := Good v F ∧ Spans v F

/-- `u` lies in no proper subspace spanned by some of the vectors. -/
def Generic (v : Fin n → W) (u : W) : Prop := ∀ F, (∃ c, SuppIn F c ∧ comb v c = u) → Spans v F

theorem Generic.neg {v : Fin n → W} {u : W} (hu : Generic v u) : Generic v (-u) := by
  rintro F ⟨c, hc, hcu⟩
  refine hu F ⟨-c, fun i hi => by simp [hc i hi], ?_⟩
  rw [← neg_one_smul ℚ c, comb_smul, hcu, neg_one_smul, neg_neg]

/-- `x` stays in the cone when it is moved by small steps along `u`. -/
def Stays (v : Fin n → W) (u x : W) : Prop :=
  ∃ N : ℕ, ∀ m ≥ N, InCone v (x + (1 / ((m : ℚ) + 1)) • u)

/-- The half-open cone on `F` cut out by the direction `u`. -/
def HalfOpenAt (v : Fin n → W) (F : Finset (Fin n)) (u x : W) : Prop :=
  ∃ a c : Fin n → ℚ, SuppIn F a ∧ SuppIn F c ∧ comb v a = x ∧ comb v c = u ∧
    ∀ i ∈ F, 0 ≤ a i ∧ (a i = 0 → 0 < c i)

theorem eventually_pos {α γ : ℚ} (h : 0 ≤ α ∧ (α = 0 → 0 < γ)) :
    ∃ N : ℕ, ∀ m ≥ N, 0 < α + 1 / ((m : ℚ) + 1) * γ := by
  rcases h.1.eq_or_lt with h0 | h0
  · refine ⟨0, fun m _ => ?_⟩
    have := h.2 h0.symm
    rw [← h0, zero_add]; positivity
  · obtain ⟨N, hN⟩ := exists_nat_gt (|γ| / α)
    refine ⟨N, fun m hm => ?_⟩
    have hm1 : (0 : ℚ) < m + 1 := by positivity
    have h1 : |γ| < α * (m + 1) := by
      rw [div_lt_iff₀ h0] at hN
      have : (N : ℚ) ≤ m := by exact_mod_cast hm
      nlinarith
    have h2 : -γ < α * (m + 1) := (neg_le_abs γ).trans_lt h1
    have : α + 1 / ((m : ℚ) + 1) * γ = (α * (m + 1) + γ) / (m + 1) := by
      rw [add_div, mul_div_cancel_right₀ _ hm1.ne', one_div, inv_mul_eq_div]
    rw [this]
    exact div_pos (by linarith) hm1

theorem of_frequently_pos {α γ : ℚ} (h : ∀ N : ℕ, ∃ m ≥ N, 0 < α + 1 / ((m : ℚ) + 1) * γ) :
    0 ≤ α ∧ (α = 0 → 0 < γ) := by
  constructor
  · by_contra hα
    obtain ⟨N, hN⟩ := eventually_pos (α := -α) (γ := -γ)
      ⟨by linarith, fun h0 => absurd h0 (by linarith)⟩
    obtain ⟨m, hm, hp⟩ := h N
    have := hN m hm
    linarith
  · rintro rfl
    obtain ⟨m, -, hp⟩ := h 0
    rw [zero_add] at hp
    exact (mul_pos_iff_of_pos_left (by positivity)).1 hp

theorem SuppIn.add {F : Finset (Fin n)} {a b : Fin n → ℚ} (ha : SuppIn F a) (hb : SuppIn F b) :
    SuppIn F (a + b) := fun i hi => by simp [ha i hi, hb i hi]

theorem SuppIn.smul {F : Finset (Fin n)} {a : Fin n → ℚ} (ha : SuppIn F a) (s : ℚ) :
    SuppIn F (s • a) := fun i hi => by simp [ha i hi]

theorem SuppIn.sub {F : Finset (Fin n)} {a b : Fin n → ℚ} (ha : SuppIn F a) (hb : SuppIn F b) :
    SuppIn F (a - b) := fun i hi => by simp [ha i hi, hb i hi]

/-- Coordinates in a good set are unique. -/
theorem coords_unique {v : Fin n → W} {F : Finset (Fin n)} (hF : Good v F) {a b : Fin n → ℚ}
    (ha : SuppIn F a) (hb : SuppIn F b) (h : comb v a = comb v b) : a = b :=
  sub_eq_zero.1 (hF.eq_zero (by rw [comb_sub, h, sub_self]) (ha.sub hb))

/-- A point of a half-open cone, moved a little, has all coordinates positive. -/
theorem HalfOpenAt.eventually {v : Fin n → W} {F : Finset (Fin n)} {u x : W}
    (h : HalfOpenAt v F u x) : ∃ N : ℕ, ∀ m ≥ N, ∃ b : Fin n → ℚ, (∀ i, 0 ≤ b i) ∧ supp b = F ∧
      comb v b = x + (1 / ((m : ℚ) + 1)) • u := by
  obtain ⟨a, c, ha, hc, hax, hcu, hpos⟩ := h
  choose! N hN using fun i hi => eventually_pos (hpos i hi)
  refine ⟨F.sup N, fun m hm => ⟨a + (1 / ((m : ℚ) + 1)) • c, fun i => ?_, ?_, ?_⟩⟩
  · by_cases hi : i ∈ F
    · exact (hN i hi m ((le_sup hi).trans hm)).le
    · simp [ha i hi, hc i hi]
  · ext i
    rw [mem_supp]
    by_cases hi : i ∈ F
    · exact ⟨fun _ => hi, fun _ => (hN i hi m ((le_sup hi).trans hm)).ne'⟩
    · exact ⟨fun h => absurd (by simp [ha i hi, hc i hi]) h, fun h => absurd h hi⟩
  · rw [comb_add, comb_smul, hax, hcu]

/-- The half-open cones on distinct good sets are disjoint. -/
theorem halfOpenAt_unique {v : Fin n → W} {F F' : Finset (Fin n)} {u x : W} (hF : Good v F)
    (hF' : Good v F') (h : HalfOpenAt v F u x) (h' : HalfOpenAt v F' u x) : F = F' := by
  obtain ⟨N, hN⟩ := h.eventually
  obtain ⟨N', hN'⟩ := h'.eventually
  obtain ⟨b, hb, hbF, hbx⟩ := hN (max N N') (le_max_left _ _)
  obtain ⟨b', hb', hbF', hbx'⟩ := hN' (max N N') (le_max_right _ _)
  rw [← hbF, ← hbF', eq_of_good hb hb' (hbx.trans hbx'.symm) (hbF ▸ hF) (hbF' ▸ hF')]

/-- **The decomposition.** For generic `u`, the points that stay in the cone along `u` are those of
the half-open cones on the good bases. -/
theorem stays_iff {v : Fin n → W} {u x : W} (hu : Generic v u) :
    Stays v u x ↔ ∃ F, GoodBasis v F ∧ HalfOpenAt v F u x := by
  constructor
  · rintro ⟨N, hN⟩
    have hrep : ∀ m ≥ N, ∃ b : Fin n → ℚ, (∀ i, 0 ≤ b i) ∧
        comb v b = x + (1 / ((m : ℚ) + 1)) • u ∧ Good v (supp b) := fun m hm => by
      obtain ⟨a, ha, hax⟩ := hN m hm
      obtain ⟨b, hb, hba, hg⟩ := exists_good v a ha
      exact ⟨b, hb, hba.trans hax, hg⟩
    choose! b hb hbx hbg using hrep
    obtain ⟨F, hF⟩ : ∃ F : Finset (Fin n), ∀ M : ℕ, ∃ m ≥ M, N ≤ m ∧ supp (b m) = F := by
      by_contra hcon
      push_neg at hcon
      choose M hM using hcon
      exact hM (supp (b (max N (univ.sup M)))) (max N (univ.sup M))
        ((le_sup (mem_univ _)).trans (le_max_right _ _)) (le_max_left _ _) rfl
    have hsupp : ∀ m, supp (b m) = F → SuppIn F (b m) := fun m h i hi => by
      rw [← h, mem_supp, not_not] at hi; exact hi
    obtain ⟨m₁, -, hm₁, hF₁⟩ := hF 0
    obtain ⟨m₂, hlt, hm₂, hF₂⟩ := hF (m₁ + 1)
    have hgood : Good v F := hF₁ ▸ hbg m₁ hm₁
    have hspan : Spans v F := by
      refine hu F ⟨(1 / ((m₁ : ℚ) + 1) - 1 / ((m₂ : ℚ) + 1))⁻¹ • (b m₁ - b m₂),
        ((hsupp _ hF₁).sub (hsupp _ hF₂)).smul _, ?_⟩
      have hne : (1 / ((m₁ : ℚ) + 1) - 1 / ((m₂ : ℚ) + 1)) ≠ 0 := by
        have : (m₁ : ℚ) + 1 < m₂ + 1 := by exact_mod_cast Nat.succ_lt_succ hlt
        exact (sub_pos.2 (one_div_lt_one_div_of_lt (by positivity) this)).ne'
      rw [comb_smul, comb_sub, hbx _ hm₁, hbx _ hm₂, add_sub_add_left_eq_sub, ← sub_smul,
        smul_smul, inv_mul_cancel₀ hne, one_smul]
    obtain ⟨a, ha, hax⟩ := hspan x
    obtain ⟨c, hc, hcu⟩ := hspan u
    refine ⟨F, ⟨hgood, hspan⟩, a, c, ha, hc, hax, hcu, fun i hi => of_frequently_pos fun M => ?_⟩
    obtain ⟨m, hm, hNm, hFm⟩ := hF M
    refine ⟨m, hm, ?_⟩
    have he : a + (1 / ((m : ℚ) + 1)) • c = b m :=
      coords_unique hgood (ha.add (hc.smul _)) (hsupp _ hFm)
        (by rw [comb_add, comb_smul, hax, hcu, hbx m hNm])
    have hi' : b m i ≠ 0 := mem_supp.1 (hFm ▸ hi)
    have : a i + 1 / ((m : ℚ) + 1) * c i = b m i := by rw [← he]; rfl
    rw [this]
    exact lt_of_le_of_ne (hb m hNm i) hi'.symm
  · rintro ⟨F, -, h⟩
    obtain ⟨N, hN⟩ := h.eventually
    refine ⟨N, fun m hm => ?_⟩
    obtain ⟨b, hb, -, hbx⟩ := hN m hm
    exact ⟨b, hb, hbx⟩

/-- A generic vector has no zero coordinate in a good basis. -/
theorem Generic.coord_ne_zero {v : Fin n → W} {u : W} (hu : Generic v u) {F : Finset (Fin n)}
    (hF : Good v F) {c : Fin n → ℚ} (hc : SuppIn F c) (hcu : comb v c = u) {i : Fin n}
    (hi : i ∈ F) : c i ≠ 0 := by
  intro h0
  obtain ⟨a, ha, hai⟩ := hu (F.erase i) ⟨c, fun j hj => by
    by_cases hji : j = i
    · rw [hji, h0]
    · exact hc j fun h => hj (mem_erase.2 ⟨hji, h⟩), hcu⟩ (v i)
  have hs : SuppIn F (Pi.single i (1 : ℚ)) := fun j hj => by
    rw [Pi.single_eq_of_ne]; rintro rfl; exact hj hi
  have he := coords_unique hF (fun j hj => ha j fun h => hj (mem_of_mem_erase h)) hs
    (hai.trans (by simp [comb, Pi.single_apply]))
  have := congrFun he i
  rw [ha i (notMem_erase i F), Pi.single_eq_same] at this
  exact zero_ne_one this

/-- If `u` itself lies in the cone, then a point stays in the cone along `u` when it lies in it. -/
theorem stays_of_inCone {v : Fin n → W} {u x : W} (hu : InCone v u) (hx : InCone v x) :
    Stays v u x := by
  obtain ⟨c, hc, hcu⟩ := hu
  obtain ⟨a, ha, hax⟩ := hx
  refine ⟨0, fun m _ => ⟨a + (1 / ((m : ℚ) + 1)) • c, fun i => ?_, by
    rw [comb_add, comb_smul, hax, hcu]⟩⟩
  exact add_nonneg (ha i) (mul_nonneg (by positivity) (hc i))

/-- Conversely, a point that stays in the cone along a generic direction lies in the cone. -/
theorem inCone_of_stays {v : Fin n → W} {u x : W} (hu : Generic v u) (h : Stays v u x) :
    InCone v x := by
  obtain ⟨F, -, a, c, ha, -, hax, -, hpos⟩ := (stays_iff hu).1 h
  refine ⟨a, fun i => ?_, hax⟩
  by_cases hi : i ∈ F
  · exact (hpos i hi).1
  · rw [ha i hi]

/-- The vectors of the subspace spanned by the `vᵢ` with `i ∈ F`. -/
def spanOn (v : Fin n → W) (F : Finset (Fin n)) : Submodule ℚ W where
  carrier := {x | ∃ a, SuppIn F a ∧ comb v a = x}
  zero_mem' := ⟨0, fun _ _ => rfl, by simp [comb]⟩
  add_mem' := by
    rintro _ _ ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩
    exact ⟨a + b, ha.add hb, comb_add v a b⟩
  smul_mem' := by
    rintro s _ ⟨a, ha, rfl⟩
    exact ⟨s • a, ha.smul s, comb_smul v s a⟩

/-- A family that does not span is killed by a polynomial test on `Σ sⁱ vᵢ`. -/
theorem exists_test {v : Fin n → W} (hv : Spans v univ) {F : Finset (Fin n)} (hF : ¬ Spans v F) :
    ∃ q : Polynomial ℚ, q ≠ 0 ∧ ∀ s : ℚ,
      (∃ c, SuppIn F c ∧ comb v c = comb v fun i => s ^ (i : ℕ)) → q.eval s = 0 := by
  have hlt : spanOn v F < ⊤ := lt_top_iff_ne_top.2 fun h => hF fun x => by
    have : x ∈ spanOn v F := h ▸ Submodule.mem_top
    exact this
  obtain ⟨φ, hφ, hker⟩ := Submodule.exists_le_ker_of_lt_top _ hlt
  have hcomb : ∀ a : Fin n → ℚ, φ (comb v a) = ∑ i, a i * φ (v i) := fun a => by simp [comb]
  refine ⟨∑ i : Fin n, Polynomial.C (φ (v i)) * Polynomial.X ^ (i : ℕ), fun h0 => hφ ?_,
    fun s hs => ?_⟩
  · have hvi : ∀ i, φ (v i) = 0 := fun i => by
      have := congrArg (fun p => p.coeff (i : ℕ)) h0
      simp only [Polynomial.finset_sum_coeff, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow,
        Fin.val_inj, mul_ite, mul_one, mul_zero, Polynomial.coeff_zero] at this
      rwa [sum_ite_eq univ i, if_pos (mem_univ i)] at this
    ext x
    obtain ⟨a, -, rfl⟩ := hv x
    rw [hcomb]; simp [hvi]
  · have : φ (comb v fun i => s ^ (i : ℕ)) = 0 := hker hs
    rw [hcomb] at this
    rw [Polynomial.eval_finset_sum, ← this]
    exact sum_congr rfl fun i _ => by
      rw [Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_pow, Polynomial.eval_X, mul_comm]

/-- **Generic positive vectors exist** when the vectors span. -/
theorem exists_generic {v : Fin n → W} (hv : Spans v univ) :
    ∃ c : Fin n → ℚ, (∀ i, 0 < c i) ∧ Generic v (comb v c) := by
  have hq : ∀ F : Finset (Fin n), ∃ q : Polynomial ℚ, q ≠ 0 ∧ (¬ Spans v F → ∀ s : ℚ,
      (∃ c, SuppIn F c ∧ comb v c = comb v fun i => s ^ (i : ℕ)) → q.eval s = 0) := fun F => by
    by_cases hF : Spans v F
    · exact ⟨1, one_ne_zero, fun h => absurd hF h⟩
    · obtain ⟨q, h1, h2⟩ := exists_test hv hF
      exact ⟨q, h1, fun _ => h2⟩
  choose q hq0 hq using hq
  obtain ⟨m, hm⟩ : ∃ m : ℕ, (∏ F, q F).eval ((m : ℚ) + 1) ≠ 0 := by
    by_contra hcon
    push_neg at hcon
    have hne : ∏ F, q F ≠ 0 := prod_ne_zero_iff.2 fun F _ => hq0 F
    refine hne (Polynomial.eq_zero_of_infinite_isRoot _ ?_)
    refine (Set.infinite_range_of_injective (f := fun m : ℕ => (m : ℚ) + 1) fun a b h => ?_).mono ?_
    · simpa using h
    · rintro _ ⟨m, rfl⟩; exact hcon m
  refine ⟨fun i => ((m : ℚ) + 1) ^ (i : ℕ), fun i => by positivity, fun F hF => ?_⟩
  by_contra hns
  refine hm ?_
  rw [Polynomial.eval_prod]
  exact prod_eq_zero (mem_univ F) (hq F hns _ hF)

end MathlibExt.GenericConeDecomposition

import QOU.BraidsAndKnots.RationalAssociator.AssociatorRealign
import QOU.BraidsAndKnots.RationalAssociator.NaturalDenominatorsLink
import QOU.BraidsAndKnots.RationalAssociator.PentagonObstruction

/-!
# Associators in the completed free algebra

Beans `qou-3fdg`, `qou-tnz5`. An element of the completed algebra `ℚ⟪X, Y⟫` is a function `φ` from the
words in two letters to `ℚ`; `seriesTrunc φ N` is the sum of its terms of length less than `N`.

* `IsFormalAssociator φ`: for every `N ≥ 2` the truncation is group-like and satisfies the inversion, the
  hexagon with `exp(x/2)` and the pentagon, modulo words of length `N`. These are Drinfeld's equations for
  one series, since an equation between series holds when it holds modulo words of every length.
* `AssocU4.second_hexagon`: Drinfeld's second hexagon, from the first.
* `exists_series`: a sequence of polynomials with `Φ (N + 1) ≡ Φ N` modulo words of length `N` is the
  sequence of truncations of one series.
* `exists_formal_extension_of_tower`: if there are associators over some nontrivial commutative
`ℚ`-algebra at every level, then every
  rational associator modulo words of length `d ≥ 3` extends to a formal one.

-- Ref: [drinfeld1991] Leningrad Math. J. 2 (1991) 829–860, §5
-/

namespace QOU.BraidsAndKnots.RationalAssociator

open TensorProduct Friedrichs Natural

local notation "F2" => FreeAlgebra ℚ (Fin 2)

/-- The words of length less than `N`. -/
def wordsBelow (N : ℕ) : Finset (List (Fin 2)) :=
  (Finset.range N).biUnion fun n => Finset.univ.image (List.ofFn : (Fin n → Fin 2) → List (Fin 2))

@[simp] theorem mem_wordsBelow {N : ℕ} {w : List (Fin 2)} : w ∈ wordsBelow N ↔ w.length < N := by
  simp only [wordsBelow, Finset.mem_biUnion, Finset.mem_range, Finset.mem_image, Finset.mem_univ, true_and]
  constructor
  · rintro ⟨n, hn, v, rfl⟩; simpa using hn
  · exact fun h => ⟨w.length, h, w.get, List.ofFn_get w⟩

/-- The polynomial of the terms of length less than `N` of the series `∑ φ(w) w`. -/
noncomputable def seriesTrunc (φ : List (Fin 2) → ℚ) (N : ℕ) : F2 :=
  ∑ w ∈ wordsBelow N, φ w • word w

/-- **A rational associator in the completed free algebra**, with coupling constant `1`. -/
def IsFormalAssociator (φ : List (Fin 2) → ℚ) : Prop :=
  ∀ N, 2 ≤ N → AssocU4 N (expHalfTrunc N) (seriesTrunc φ N) ∧
    QOU.BraidsAndKnots.RationalAssociator.GL N (seriesTrunc φ N)

/-- A polynomial is the truncation of its coefficients, up to words of length at least `N`. -/
theorem sub_seriesTrunc_mem (N : ℕ) (p : F2) : p - seriesTrunc (fun w => coeffW w p) N ∈ FF N := by
  induction p using word_induction with
  | hw v =>
    by_cases h : v.length < N
    · have : seriesTrunc (fun w => coeffW w (word v)) N = word v := by
        simp [seriesTrunc, coeffW_word, ite_smul, h]
      rw [this, sub_self]; exact zero_mem _
    · have : seriesTrunc (fun w => coeffW w (word v)) N = 0 := by
        simp [seriesTrunc, coeffW_word, ite_smul, h]
      rw [this, sub_zero]; exact word_mem_FF v (not_lt.1 h)
  | h0 => simp [seriesTrunc, coeffW_zero]
  | hadd p q hp hq =>
    have : seriesTrunc (fun w => coeffW w (p + q)) N =
        seriesTrunc (fun w => coeffW w p) N + seriesTrunc (fun w => coeffW w q) N := by
      simp [seriesTrunc, coeffW_add, add_smul, Finset.sum_add_distrib]
    rw [this, add_sub_add_comm]; exact add_mem hp hq
  | hsmul r p hp =>
    have : seriesTrunc (fun w => coeffW w (r • p)) N = r • seriesTrunc (fun w => coeffW w p) N := by
      simp [seriesTrunc, coeffW_smul, mul_smul, Finset.smul_sum]
    rw [this, ← smul_sub]; exact Submodule.smul_mem _ r hp

/-- **A compatible sequence of polynomials is one series.** -/
theorem exists_series {Φ : ℕ → F2} {d : ℕ} (h : ∀ N, d ≤ N → Φ (N + 1) - Φ N ∈ FF N) :
    ∃ φ : List (Fin 2) → ℚ, ∀ N, d ≤ N → Φ N - seriesTrunc φ N ∈ FF N := by
  have far : ∀ M N, d ≤ M → M ≤ N → Φ N - Φ M ∈ FF M := by
    intro M N hM hMN
    induction N, hMN using Nat.le_induction with
    | base => rw [sub_self]; exact zero_mem _
    | succ N hMN ih =>
      rw [← sub_add_sub_cancel (Φ (N + 1)) (Φ N) (Φ M)]
      exact add_mem (FF_anti hMN (h N (hM.trans hMN))) ih
  refine ⟨fun w => coeffW w (Φ (max d (w.length + 1))), fun N hN => ?_⟩
  have : seriesTrunc (fun w => coeffW w (Φ (max d (w.length + 1)))) N =
      seriesTrunc (fun w => coeffW w (Φ N)) N := by
    refine Finset.sum_congr rfl fun w hw => ?_
    have hw' : w.length < N := by simpa using hw
    have h0 := coeffW_eq_zero_of_mem_FF
      (far (max d (w.length + 1)) N (le_max_left _ _) (max_le hN hw'))
      (lt_of_lt_of_le (Nat.lt_succ_self w.length) (le_max_right _ _))
    have h1 := coeffW_add w (Φ N - Φ (max d (w.length + 1))) (Φ (max d (w.length + 1)))
    rw [sub_add_cancel, h0, zero_add] at h1
    simp only [h1]
  rw [this]; exact sub_seriesTrunc_mem N (Φ N)

theorem seriesTrunc_sub_mem (φ : List (Fin 2) → ℚ) {M N : ℕ} (h : N ≤ M) :
    seriesTrunc φ M - seriesTrunc φ N ∈ FF N := by
  have hs : wordsBelow N ⊆ wordsBelow M :=
    fun w hw => by simp only [mem_wordsBelow] at hw ⊢; omega
  rw [seriesTrunc, seriesTrunc, ← Finset.sum_sdiff hs, add_sub_cancel_right]
  refine sum_mem fun w hw => Submodule.smul_mem _ _ (word_mem_FF w ?_)
  simp only [Finset.mem_sdiff, mem_wordsBelow, not_lt] at hw
  exact hw.2

/-- In `U4 N` an associator matters only modulo words of length `N`. -/
theorem AssocU4.congr {N : ℕ} (hN : 1 ≤ N) {E Φ Ψ : F2} (hA : AssocU4 N E Φ) (h : Φ - Ψ ∈ FF N) :
    AssocU4 N E Ψ := by
  have ev : ∀ {a b : U4 N}, a ∈ Fil N 1 → b ∈ Fil N 1 → eval a b Ψ = eval a b Φ := fun ha hb =>
    (sub_eq_zero.1 (by rw [← map_sub]; exact eq_zero_of_mem_Fil (eval_mem_Fil ha hb h))).symm
  have ht : ∀ i, t N i ∈ Fil N 1 := fun i => t_mem_Fil_one i
  refine ⟨?_, fun a b ha hb => ?_, ?_, ?_⟩
  · have := algebraMapInv_eq_zero_of_mem_FF hN h
    rw [map_sub, hA.const, sub_eq_zero] at this
    exact this.symm
  · rw [ev ha hb, ev hb ha]; exact hA.inv a b ha hb
  · have := hA.hex
    unfold Hexagon at this ⊢
    simpa only [ev (ht _) (ht _)] using this
  · have := hA.pent
    unfold Pentagon at this ⊢
    simpa only [ev (ht _) (ht _), ev (ht _) (add_mem (ht _) (ht _)), ev (add_mem (ht _) (ht _)) (ht _),
      ev (add_mem (ht _) (ht _)) (add_mem (ht _) (ht _))] using this

/-- **Drinfeld's second hexagon.** It is the first one read on the strands in reverse order; the factors
`Φ(b, a)` are the inverses `Φ(a, b)⁻¹` by the inversion. -/
theorem AssocU4.second_hexagon {N : ℕ} {E Φ : F2} (hA : AssocU4 N E Φ) :
    eval (t N 1 + t N 0) 0 E = eval (t N 1) (t N 3) Φ * eval (t N 1) 0 E * eval (t N 0) (t N 1) Φ *
      eval (t N 0) 0 E * eval (t N 3) (t N 0) Φ :=
  hexagon_of_universal Φ E hA.hex dk3_310 (t_mem_Fil_one 3) (t_mem_Fil_one 1) (t_mem_Fil_one 0)

/-- Group-likeness modulo total length `N` depends only on the element modulo words of length `N`. -/
theorem GL.congr {N : ℕ} {Φ Ψ : F2} (hG : QOU.BraidsAndKnots.RationalAssociator.GL N Φ)
    (h : Φ - Ψ ∈ FF N) : QOU.BraidsAndKnots.RationalAssociator.GL N Ψ := by
  unfold QOU.BraidsAndKnots.RationalAssociator.GL at hG ⊢
  have e : cop Ψ - Ψ ⊗ₜ[ℚ] Ψ = cop Φ - Φ ⊗ₜ[ℚ] Φ - cop (Φ - Ψ) + (Φ - Ψ) ⊗ₜ[ℚ] Φ +
      Ψ ⊗ₜ[ℚ] (Φ - Ψ) := by
    rw [map_sub, TensorProduct.sub_tmul, TensorProduct.tmul_sub]; abel
  rw [e]
  refine add_mem (add_mem (sub_mem hG (cop_mem_FF2 h)) ?_) ?_
  · simpa using tmul_mem_FF2 h (mem_FF_zero Φ)
  · simpa using tmul_mem_FF2 (mem_FF_zero Ψ) h

/-- **Every rational associator extends to a formal one, given associators over a nontrivial
commutative `ℚ`-algebra at every level.**
If `Φ` is a group-like associator modulo words of length `d ≥ 3`, there is a formal associator that
agrees with `Φ` up to words of length `d`. -/
theorem exists_formal_extension_of_tower {K : Type*} [CommRing K] [Nontrivial K] [Algebra ℚ K]
    (hT : GroupLikeKAssociatorTower K expHalfTrunc) {d : ℕ} (hd : 3 ≤ d) {Φ : F2}
    (hA : AssocU4 d (expHalfTrunc d) Φ) (hG : QOU.BraidsAndKnots.RationalAssociator.GL d Φ) :
    ∃ φ, IsFormalAssociator φ ∧ Φ - seriesTrunc φ d ∈ FF d := by
  obtain ⟨f, h0, hf⟩ := exists_seq_of_step (α := F2)
    (fun k a => AssocU4 (d + k) (expHalfTrunc (d + k)) a ∧
      QOU.BraidsAndKnots.RationalAssociator.GL (d + k) a)
    (fun k a b => b - a ∈ FF (d + k)) ⟨hA, hG⟩ fun k a ha => by
      obtain ⟨x, hx, hA', hG'⟩ := exists_lift_expHalfTrunc_of_tower hT (by omega) ha.1 ha.2
      exact ⟨a + x, ⟨hA', hG'⟩, by simpa using hx⟩
  obtain ⟨φ, hφ⟩ := exists_series (Φ := fun N => f (N - d)) (d := d) fun N hN => by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hN
    simpa [Nat.add_assoc] using (hf k).2
  have top : ∀ N, d ≤ N → AssocU4 N (expHalfTrunc N) (seriesTrunc φ N) ∧
      QOU.BraidsAndKnots.RationalAssociator.GL N (seriesTrunc φ N) := fun N hN => by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hN
    have h := hφ _ hN
    rw [Nat.add_sub_cancel_left] at h
    exact ⟨(hf k).1.1.congr (by omega) h, GL.congr (hf k).1.2 h⟩
  refine ⟨φ, fun N hN => ?_, by simpa [h0] using hφ d le_rfl⟩
  rcases le_total d N with h | h
  · exact top N h
  · have e := seriesTrunc_sub_mem φ h
    obtain ⟨hA', hG'⟩ := top d le_rfl
    exact ⟨((expFamily_expHalfTrunc.assocU4_iff h).1 (hA'.trunc h)).congr (by omega) e,
      GL.congr (FF2_anti h hG') e⟩

end QOU.BraidsAndKnots.RationalAssociator

import MathlibExt.GarsiaProcesi.Ring
import HeckeTemperleyLieb.SpringerCorrespondenceProof

/-!
# The Hilbert series of the Garsia–Procesi ring counts fixed flags

For a nilpotent `N` of Jordan type `μ` on a space of dimension `n` over a field with `q` elements,
the number of complete flags fixed by `N` is `∑_d rank(R_μ^d) q^d`, `R_μ` the Garsia–Procesi ring
(`flagCount_eq`). Both sides satisfy the same recursion: the hyperplanes that contain the image of
`N` and lower the type in column `j` number `q^i` summed over `μ'_{j+1} ≤ i < μ'_j`.

If `R_μ` is the cohomology ring of the Springer fibre (De Concini–Procesi, Tanisaki; cited), this
is the trace formula for the fibre with Frobenius acting on `H^{2d}` by `q^d`.
-/

open scoped BigOperators
open Module QOU.Mathlib GarsiaProcesi

namespace QOU.Springer

/-- The columns of a Young diagram. -/
lemma isCols (μ : YoungDiagram) : IsCols μ.cells.card μ.colLen where
  anti := fun _ _ h => μ.colLen_anti _ _ h
  sum := sum_colLen_all μ le_rfl
  zero := fun _ h => colLen_eq_zero μ h

lemma isCols' {n : ℕ} {μ : YoungDiagram} (h : μ.cells.card = n) : IsCols n μ.colLen := h ▸ isCols μ

/-- The top degree is `n(μ)`. -/
lemma top_eq_nStat {n : ℕ} {μ : YoungDiagram} (h : μ.cells.card = n) :
    GP.top n μ.colLen = nStat μ := (nStat_eq_choose μ h.le).symm

section

variable {F V : Type} [Field F] [Finite F] [AddCommGroup V] [Module F V] [FiniteDimensional F V]
  (N : End F V)

lemma geom_Ico {q a b : ℕ} (hq : 0 < q) (h : a ≤ b) :
    (∑ i ∈ Finset.Ico a b, q ^ i) * (q - 1) + q ^ a = q ^ b := by
  obtain ⟨p, rfl⟩ : ∃ p, q = p + 1 := ⟨q - 1, by omega⟩
  induction b, h using Nat.le_induction with
  | base => simp
  | succ b h ih =>
    rw [Finset.sum_Ico_succ_top h, add_mul, add_right_comm, ih, Nat.add_sub_cancel, pow_succ]
    ring

/-- The number of hyperplanes at column `j`, as a geometric sum. -/
lemma card_hypAt_eq {W : Submodule F V} (hW : W.map N ≤ W) {c : ℕ → ℕ} (h : JType N W c)
    (hc : Antitone c) (j : ℕ) :
    Nat.card (HypAt N W j) = ∑ i ∈ Finset.Ico (c (j + 1)) (c j), Nat.card F ^ i := by
  have h1 := card_hypAt N hW h j
  have hq : 1 < Nat.card F := Finite.one_lt_card
  have h2 := geom_Ico (q := Nat.card F) (by omega) (hc (show j ≤ j + 1 by omega))
  exact Nat.eq_of_mul_eq_mul_right (show 0 < Nat.card F - 1 by omega) (by omega)

/-- **The number of fixed flags is the Hilbert series of the monomials of Garsia and Procesi.** -/
theorem flagCount_eq_hilb {σ : Type*} : ∀ (l : List σ) (c : ℕ → ℕ), IsCols l.length c →
    ∀ W : Submodule F V, W.map N ≤ W → JType N W c → finrank F W = l.length →
      flagCount N W (List.replicate l.length 1) = GP.hilb l c (Nat.card F)
  | [], c, _, W, _, _, hr => by
    have hW : W = ⊥ := Submodule.finrank_eq_zero.1 hr
    rw [GP.hilb_nil]
    unfold flagCount
    rw [List.length_nil, List.replicate_zero, Nat.card_congr (Equiv.subtypeEquivRight
      (q := fun l => l = []) fun l => by simp [IsStrictFlag, hW]), Nat.card_unique]
  | a :: l, c, hc, W, hW, hJ, hr => by
    haveI : Finite V := Module.finite_of_finite F
    haveI : Finite (Submodule F V) := finite_submodule
    have hc' : IsCols (l.length + 1) c := hc
    have hU : ∀ j, ∀ U ∈ HypAt N W j,
        c (j + 1) < c j ∧ flagCount N U (List.replicate l.length 1) =
          GP.hilb l (dec c j) (Nat.card F) := by
      intro j U hU
      obtain ⟨h1, _, h3⟩ := jType_of_hypAt N hJ hU
      have hlt : c (j + 1) < c j := by
        by_contra h
        haveI : Nonempty (HypAt N W j) := ⟨⟨U, hU⟩⟩
        have h4 : 0 < Nat.card (HypAt N W j) := Nat.card_pos
        rw [card_hypAt_eq N hW hJ hc.anti, Finset.Ico_eq_empty_of_le (not_lt.1 h),
          Finset.sum_empty] at h4
        exact lt_irrefl _ h4
      refine ⟨hlt, flagCount_eq_hilb l _ (IsCols.dec hc' hlt) U h1 ?_ ?_⟩
      · convert h3 using 1
        funext i
        unfold dec
        rcases eq_or_ne i j with rfl | hi
        · rw [Function.update_self, if_pos rfl]
        · rw [Function.update_of_ne hi, if_neg hi]
      · have := hU.1.2.2
        rw [List.length_cons] at hr
        omega
    rw [List.length_cons, List.replicate_succ, flagCount_one_cons, GP.hilb_cons,
      finsum_mem_eq_finite_toFinset_sum _ (Set.toFinite _)]
    have hsplit : (Set.toFinite (Hyper (W.map N) W)).toFinset =
        (Finset.range (l.length + 1)).disjiUnion
          (fun j => (Set.toFinite (HypAt N W j)).toFinset) (fun i _ j _ hij => by
            rw [Function.onFun, Set.Finite.disjoint_toFinset]
            exact hypAt_disjoint N W hij) := by
      ext U
      refine (Set.Finite.mem_toFinset _).trans (Iff.trans ?_ Finset.mem_disjiUnion.symm)
      constructor
      · intro h
        obtain ⟨j, hj⟩ := exists_hypAt N hJ h
        refine ⟨j, Finset.mem_range.2 ?_, (Set.Finite.mem_toFinset _).2 hj⟩
        by_contra h1
        have h2 := (hU j U hj).1
        rw [hc'.zero j (not_lt.1 h1)] at h2
        omega
      · rintro ⟨j, _, hj⟩
        have := ((Set.Finite.mem_toFinset _).1 hj).1
        exact ⟨le_sup_left.trans this.1, this.2⟩
    rw [hsplit]
    refine (Finset.sum_disjiUnion _ _ _).trans ?_
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Finset.sum_congr rfl fun U h => (hU j U ((Set.Finite.mem_toFinset _).1 h)).2,
      Finset.sum_const, smul_eq_mul, ← card_hypAt_eq N hW hJ hc.anti, Nat.card_coe_set_eq,
      Set.ncard_eq_toFinset_card _ (Set.toFinite _)]

/-- **The number of complete flags fixed by a nilpotent of type `μ` over a field with `q`
elements is `∑_d rank(R_μ^d) q^d`**, `R_μ` the Garsia–Procesi ring over any non-zero commutative
ring `R`. -/
theorem flagCount_eq (R : Type*) [CommRing R] [Nontrivial R] {n : ℕ} {μ : YoungDiagram}
    (hμ : μ.cells.card = n) (hV : finrank F V = n) (hJ : JType N ⊤ μ.colLen) :
    flagCount N ⊤ (List.replicate n 1) = ∑ d ∈ Finset.range (nStat μ + 1),
      finrank R (GP.deg (n := n) R μ.colLen d) * Nat.card F ^ d := by
  have hc := isCols' hμ
  have h := flagCount_eq_hilb N (List.finRange n) μ.colLen (by rwa [List.length_finRange]) ⊤ le_top
    hJ (by rw [finrank_top, hV, List.length_finRange])
  rw [List.length_finRange] at h
  rw [h, GP.sum_finrank hc _ _ fun k => Nat.lt_succ_of_le
    ((GP.ex_degree_le hc k).trans_eq (top_eq_nStat hμ))]

/-- The number of fixed flags is its leading term up to terms of lower degree. -/
theorem flagCount_bound (R : Type*) [CommRing R] [Nontrivial R] {n : ℕ} {μ : YoungDiagram}
    (hμ : μ.cells.card = n) (hV : finrank F V = n) (hJ : JType N ⊤ μ.colLen) :
    |(flagCount N ⊤ (List.replicate n 1) : ℤ) -
        finrank R (GP.deg (n := n) R μ.colLen (nStat μ)) * (Nat.card F : ℤ) ^ nStat μ| *
          Nat.card F ≤
      (∑ d ∈ Finset.range (nStat μ), (finrank R (GP.deg (n := n) R μ.colLen d) : ℤ)) *
        (Nat.card F : ℤ) ^ nStat μ := by
  have hq : (1 : ℤ) ≤ Nat.card F := by exact_mod_cast (Finite.one_lt_card (α := F)).le
  rw [flagCount_eq N R hμ hV hJ, Finset.sum_range_succ, Nat.cast_add, Nat.cast_mul, Nat.cast_pow,
    add_sub_cancel_right, abs_of_nonneg (Nat.cast_nonneg _), Nat.cast_sum, Finset.sum_mul,
    Finset.sum_mul]
  refine Finset.sum_le_sum fun d hd => ?_
  rw [Nat.cast_mul, Nat.cast_pow, mul_assoc, ← pow_succ]
  exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hq (Finset.mem_range.1 hd))
    (Nat.cast_nonneg _)

end

/-- **The rank in the top degree is the number of standard tableaux.** -/
theorem finrank_top_deg (R : Type*) [CommRing R] [Nontrivial R] {n : ℕ} {μ : YoungDiagram}
    (hμ : μ.cells.card = n) :
    finrank R (GP.deg (n := n) R μ.colLen (nStat μ)) = numStandardYoungTableaux μ := by
  obtain ⟨L, hL0, hL⟩ := card_fullFlag n μ hμ
  refine (leading_unique (a := finrank R (GP.deg (n := n) R μ.colLen (nStat μ)))
    (b := numStandardYoungTableaux μ) (d := nStat μ) (e := nStat μ) ?_
    (numStandardYoungTableaux_pos μ)
    (K := ∑ d ∈ Finset.range (nStat μ), (finrank R (GP.deg (n := n) R μ.colLen d) : ℤ))
    (Finset.sum_nonneg fun _ _ => Nat.cast_nonneg _) hL0 fun B => ?_).2
  · have h := GP.finrank_top_pos (R := R) (isCols' hμ)
    rwa [top_eq_nStat hμ] at h
  · obtain ⟨F, _, _, _, _, h⟩ := exists_finite_field ℚ 1 (by rw [ringChar.eq_zero]; omega) B
    obtain ⟨N, hN⟩ := exists_nilpotent F hμ
    exact ⟨Nat.card F, h, flagCount N ⊤ (List.replicate n 1),
      flagCount_bound N R hμ (finrank_fin_fun F) hN,
      hL F (Fin n → F) N ⊤ le_top hN (by rw [finrank_top, finrank_fin_fun])⟩

end QOU.Springer

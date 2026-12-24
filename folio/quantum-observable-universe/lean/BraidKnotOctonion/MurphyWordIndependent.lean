import BraidKnotOctonion.MurphyWordVector
import BraidKnotOctonion.CompositionDominanceBruhat

/-!
# The vectors `T_{d(u)}* ζ_λ` are linearly independent

The Hecke algebra `H_{n+1}(q)` acts on functions of words (`RowWords.rep`). Let `λ` be a shape of
`n + 1` and `ζ_λ = x_λ · w_λ` its row vector (`MurphyWords.rep_xComp_single`). Over a commutative
ring in which `q` is a unit, the vectors `T_{d(u)}* ζ_λ`, for `u` standard of shape `λ`, are
linearly independent (`eq_zero_of_sum_rep_zeta`).

## The argument

For a standard tableau `u` let `c_u` be the word whose letter at `y` is the column of `y` in `u`.

1. `T_{e⁻¹} v` at a word `f` is a combination of the values `v(f ∘ e')`, `e' ≤ e` in the Bruhat
   order, and the coefficient at `e` is a unit (`exists_expansion`).
2. If `c_u ∘ e'` has distinct letters in each row of `λ`, then `d(u) ⊵ e'`: in each column the
   entries of `u` stand in increasing order, so no arrangement with distinct rows has more of the
   small entries in the first rows (`dominates_of_injOn`).
3. So `T_{d(u)}* ζ_λ` at `c_{u'}` is `0` unless `d(u') ≤ d(u)`, and a unit for `u' = u`.

-- Ref: [mathas1999] A. Mathas, Iwahori–Hecke algebras and Schur algebras of the symmetric group,
--   Proposition 3.7 and Theorem 3.20
-/

set_option autoImplicit false

namespace QOU.BraidKnot.MurphyWords

open QOU.BraidKnot.CompositionYoung
open QOU.BraidKnot.CompositionMurphy (xComp)
open QOU.BraidKnot.CompositionMinimal (index_apply_of_mem)
open QOU.BraidKnot.CompositionDominanceBruhat
open QOU.BraidKnot.HeckeCellularYoungBridge
open QOU.BraidKnot.HeckeCellularCorollary38 (D)
open QOU.BraidKnot.HeckeMurphy
open QOU.BraidKnot.HeckeStarRing (hstar hstar_Tw)
open QOU.BraidKnot.RowStandardTableau (IsStandard)
open QOU.BraidKnot.TableauPerm
open QOU.Hecke.TwBasis QOU.Hecke.IwahoriHecke
open QOU.Hecke.SymmetricCoxeter QOU.Hecke.Inversions
open QOU.Machinery.CoxeterBruhat
open QOU.IwahoriHecke.BruhatSubword (bruhatLe_trans_An)
open QOU.Machinery.CoxeterBruhatOrder (bruhatLe_antisymm)
open QOU.BraidKnot.RowWords
open QOU.BraidKnot.PartitionLexWellFounded (PartOf)
open Equiv

variable {n : ℕ} {K : Type*} [CommRing K] {q : K}

/-! ### 1. The action at a word -/

theorem T_append (hq : IsUnit q) (x y : ℕ) : ∀ p r : List ℕ, ∃ a b : K, IsUnit a ∧
    ∀ v : List ℕ → K, T q p.length v (p ++ x :: y :: r)
      = a * v (p ++ y :: x :: r) + b * v (p ++ x :: y :: r)
  | [], r => by
    rcases lt_trichotomy x y with h | rfl | h
    · refine ⟨1, q - 1, isUnit_one, fun v => ?_⟩
      show tau q v (x :: y :: r) = _
      rw [tau, if_neg h.ne, if_pos h]; simp only [List.nil_append]; ring
    · refine ⟨-1, 0, isUnit_one.neg, fun v => ?_⟩
      show tau q v (x :: x :: r) = _
      rw [tau, if_pos rfl]; simp only [List.nil_append]; ring
    · refine ⟨q, 0, hq, fun v => ?_⟩
      show tau q v (x :: y :: r) = _
      rw [tau, if_neg h.ne', if_neg h.asymm]; simp only [List.nil_append]; ring
  | z :: p, r => by
    obtain ⟨a, b, ha, h⟩ := T_append hq x y p r
    exact ⟨a, b, ha, fun v => h fun l => v (z :: l)⟩

/-- `σ_i v` at `f` is a unit times `v(f ∘ s_i)` plus a multiple of `v(f)`. -/
theorem exists_gen (hq : IsUnit q) (i : Fin n) (f : Fin (n + 1) → ℕ) : ∃ a b : K, IsUnit a ∧
    ∀ v : List ℕ → K, rep K q n (σ K q n i) v (List.ofFn f)
      = a * v (List.ofFn (f ∘ sw i)) + b * v (List.ofFn f) := by
  obtain ⟨p, r, hp, h1, h2⟩ := ofFn_split f i
  obtain ⟨a, b, ha, h⟩ := T_append hq (f i.castSucc) (f i.succ) p r
  refine ⟨a, b, ha, fun v => ?_⟩
  rw [rep_σ, gen_of_length q _ _ (by simp), h2, h1, ← hp]
  exact h v

/-- **`T_{e⁻¹} v` at `f` is a combination of the `v(f ∘ e')` with `e' ≤ e`, and the coefficient at
`e` is a unit.** -/
theorem exists_expansion (hq : IsUnit q) (e : Perm (Fin (n + 1))) : ∀ f : Fin (n + 1) → ℕ,
    ∃ c : Perm (Fin (n + 1)) → K, IsUnit (c e) ∧
      (∀ e', c e' ≠ 0 → BruhatLe (permCoxeterSystem n) e' e) ∧
      ∀ v : List ℕ → K, rep K q n (Tw K q n e⁻¹) v (List.ofFn f)
        = ∑ e', c e' * v (List.ofFn (f ∘ e')) := by
  classical
  generalize hk : (permCoxeterSystem n).length e = k
  induction k using Nat.strong_induction_on generalizing e with
  | _ k ih =>
    intro f
    by_cases hone : e = 1
    · subst hone
      refine ⟨Pi.single 1 1, by simp, fun e' he' => ?_, fun v => ?_⟩
      · by_cases h : e' = 1
        · subst h; exact bruhatLe_refl _ _
        · exact absurd (Pi.single_eq_of_ne h _) he'
      · rw [inv_one, Tw_one, map_one, Finset.sum_eq_single 1]
        · simp
        · intro b _ hb; rw [Pi.single_eq_of_ne hb, zero_mul]
        · simp
    · obtain ⟨i, hi⟩ := (permCoxeterSystem n).exists_leftDescent_of_ne_one hone
      have hl := (permCoxeterSystem n).isLeftDescent_iff.mp hi
      rw [simple_eq_sw] at hl
      set e₁ := sw i * e with he₁
      have hs : sw i * sw i = 1 := swap_mul_self _ _
      have he : e = sw i * e₁ := by rw [he₁, ← mul_assoc, hs, one_mul]
      have hlen : (permCoxeterSystem n).length ((permCoxeterSystem n).simple i * e₁)
          = (permCoxeterSystem n).length e₁ + 1 := by rw [simple_eq_sw, ← he]; omega
      have hinv : e⁻¹ = e₁⁻¹ * sw i := by rw [he, mul_inv_rev]; rfl
      have hasc : e₁⁻¹ i.castSucc < e₁⁻¹ i.succ := by
        rcases invCount_mul_swap e₁⁻¹ i with ⟨h, -⟩ | ⟨-, hdown⟩
        · exact h
        · exfalso
          have h3 : invCount (e₁⁻¹ * sw i) = (permCoxeterSystem n).length e := by
            rw [← hinv, ← length_eq_invCount, (permCoxeterSystem n).length_inv]
          have h4 : invCount e₁⁻¹ = (permCoxeterSystem n).length e₁ := by
            rw [← length_eq_invCount, (permCoxeterSystem n).length_inv]
          rw [sw] at h3
          omega
      have hTw : Tw K q n e⁻¹ = σ K q n i * Tw K q n e₁⁻¹ := by
        rw [σ_mul_Tw_of_lt K q n i _ hasc, hinv]
      obtain ⟨a, b, ha, hab⟩ := exists_gen hq i f
      obtain ⟨c₁, hu₁, hc₁, h₁⟩ := ih _ (by omega) e₁ rfl (f ∘ sw i)
      obtain ⟨c₂, -, hc₂, h₂⟩ := ih _ (by omega) e₁ rfl f
      have hup : BruhatLe (permCoxeterSystem n) e₁ e := by
        have := bruhatLe_inv (permCoxeterSystem n) (bruhatLe_mul_simple (permCoxeterSystem n)
          (u := e₁⁻¹) (w := e₁⁻¹) i (bruhatLe_refl _ _) (by
            rw [simple_eq_sw, ← hinv, (permCoxeterSystem n).length_inv,
              (permCoxeterSystem n).length_inv]; omega))
        rwa [simple_eq_sw, ← hinv, inv_inv, inv_inv] at this
      refine ⟨fun e' => a * c₁ (sw i * e') + b * c₂ e', ?_, fun e' he' => ?_, fun v => ?_⟩
      · have h0 : c₂ e = 0 := by
          by_contra h
          have := length_le_of_bruhatLe _ (hc₂ e h)
          omega
        show IsUnit (a * c₁ (sw i * e) + b * c₂ e)
        rw [h0, mul_zero, add_zero]
        exact ha.mul hu₁
      · by_cases h : c₁ (sw i * e') = 0
        · have h' : c₂ e' ≠ 0 := by
            rintro h'; apply he'; show a * c₁ (sw i * e') + b * c₂ e' = 0
            rw [h, h', mul_zero, mul_zero, add_zero]
          exact bruhatLe_trans_An _ (hc₂ e' h') hup
        · have := bruhatLe_simple_mul_simple_mul (permCoxeterSystem n) i (hc₁ _ h) hlen
          rwa [simple_eq_sw, ← mul_assoc, hs, one_mul, ← he] at this
      · rw [hTw, map_mul]
        show rep K q n (σ K q n i) (rep K q n (Tw K q n e₁⁻¹) v) (List.ofFn f) = _
        rw [hab, h₁, h₂, Finset.mul_sum, Finset.mul_sum]
        simp only [add_mul, Finset.sum_add_distrib]
        congr 1
        · refine Finset.sum_nbij' (sw i * ·) (sw i * ·) (by simp) (by simp) ?_ ?_ ?_
          · intro x _; simp only [← mul_assoc, hs, one_mul]
          · intro x _; simp only [← mul_assoc, hs, one_mul]
          · intro x _
            simp only [← mul_assoc, hs, one_mul]
            rfl
        · exact Finset.sum_congr rfl fun x _ => by ring

/-! ### 2. The support of `ζ` -/

/-- Where `ζ_c` is not zero, the letters in a row are distinct. -/
theorem injOn_of_zeta_ne_zero (c : Composition (n + 1)) {g : Fin (n + 1) → ℕ}
    (h : zeta (K := K) c.blocks (List.ofFn g) ≠ 0) {x y : Fin (n + 1)}
    (hxy : c.index x = c.index y) (hg : g x = g y) : x = y := by
  classical
  rw [← rep_xComp_single K (1 : K) c, xComp, murphySum, map_sum, LinearMap.sum_apply,
    Finset.sum_apply] at h
  obtain ⟨v, hv, hv0⟩ := Finset.exists_ne_zero_of_sum_ne_zero h
  have hv' := (Finset.mem_filter.1 hv).2
  rw [rep_Tw_single K (1 : K) c hv'] at hv0
  have e : g = letter c ∘ v := by
    by_contra hne
    exact hv0 (if_neg fun h => hne (List.ofFn_injective h))
  rw [e] at hg
  exact v.injective (letter_injOn c (by
    rw [index_apply_of_mem hv', index_apply_of_mem hv', hxy]) hg)

/-- The word `0 1 ⋯ (l₁ − 1), 0 1 ⋯ (l₂ − 1), …`. -/
def up (l : List ℕ) : List ℕ := (l.map List.range).flatten

theorem up_getD : ∀ (l : List ℕ) (k j : ℕ), j < l.getD k 0 →
    (up l).getD ((l.take k).sum + j) 0 = j
  | [], _, _, h => by simp at h
  | a :: l, 0, j, h => by
    rw [List.getD_cons_zero] at h
    rw [up, List.map_cons, List.flatten_cons, List.take_zero, List.sum_nil, Nat.zero_add,
      List.getD_append _ _ _ _ (by rwa [List.length_range]),
      List.getD_eq_getElem _ _ (by rwa [List.length_range]), List.getElem_range]
  | a :: l, k + 1, j, h => by
    rw [List.getD_cons_succ] at h
    rw [up, List.map_cons, List.flatten_cons, List.take_succ_cons, List.sum_cons,
      List.getD_append_right _ _ _ _ (by rw [List.length_range]; omega), List.length_range,
      show a + (l.take k).sum + j - a = (l.take k).sum + j by omega]
    exact up_getD l k j h

theorem up_length : ∀ l : List ℕ, (up l).length = l.sum
  | [] => rfl
  | a :: l => by
    rw [up, List.map_cons, List.flatten_cons, List.length_append, List.length_range, List.sum_cons]
    exact congrArg _ (up_length l)

theorem isTab_up : ∀ l : List ℕ, IsTab l (up l)
  | [] => rfl
  | a :: l => by
    have h : (List.range a).length = a := List.length_range
    refine ⟨?_, ?_⟩
    · rw [up, List.map_cons, List.flatten_cons, List.take_append_of_le_length h.ge,
        List.take_of_length_le h.le]; rfl
    · rw [up, List.map_cons, List.flatten_cons, List.drop_append_of_le_length h.ge,
        List.drop_of_length_le h.le, List.nil_append]
      exact isTab_up l

/-! ### 3. The column word of a standard tableau -/

/-- The word whose letter at `y` is the column of `y` in `u`. -/
def colWord (μ : PartOf (n + 1)) (u : Specht.Tableau μ.1) (y : Fin (n + 1)) : ℕ :=
  Specht.colPattern u ((finCongr μ.2).symm y)

variable (μ : PartOf (n + 1)) (u : Specht.Tableau μ.1)

theorem apply_D (x : Fin (n + 1)) :
    u ((finCongr μ.2).symm (D μ.2 u x)) = refTab μ.1 ((finCongr μ.2).symm x) :=
  u.apply_symm_apply _

theorem refTab_D_inv (y : Fin (n + 1)) :
    refTab μ.1 ((finCongr μ.2).symm ((D μ.2 u)⁻¹ y)) = u ((finCongr μ.2).symm y) := by
  obtain ⟨x, rfl⟩ := (D μ.2 u).surjective y
  rw [Perm.inv_apply_self, apply_D]

theorem index_D_inv (y : Fin (n + 1)) : ((rowComp μ.1 μ.2).index ((D μ.2 u)⁻¹ y) : ℕ)
    = Specht.rowPattern u ((finCongr μ.2).symm y) := by
  rw [index_rowComp, Specht.rowPattern, refTab_D_inv, Specht.rowPattern]

theorem ofFn_colWord : List.ofFn (colWord μ u ∘ D μ.2 u) = up μ.1.rowLens := by
  have hsum : μ.1.rowLens.sum = n + 1 := (rowComp μ.1 μ.2).blocks_sum
  refine List.ext_getElem (by rw [List.length_ofFn, up_length, hsum]) fun i h1 h2 => ?_
  rw [List.length_ofFn] at h1
  set x : Fin (Specht.nOf μ.1) := (finCongr μ.2).symm ⟨i, h1⟩ with hx
  have e : colWord μ u (D μ.2 u ⟨i, h1⟩) = Specht.colPattern (refTab μ.1) x := by
    rw [colWord, Specht.colPattern, apply_D, ← hx, Specht.colPattern]
  rw [List.getElem_ofFn, Function.comp_apply, e, ← List.getD_eq_getElem _ 0 h2]
  have hv : i = QOU.BraidKnot.rowPrefix μ.1 (Specht.rowPattern (refTab μ.1) x)
      + Specht.colPattern (refTab μ.1) x := by
    have := QOU.BraidKnot.DominanceIsBruhat.refTab_val_eq x
    simpa [hx] using this
  have hc : Specht.colPattern (refTab μ.1) x
      < μ.1.rowLens.getD (Specht.rowPattern (refTab μ.1) x) 0 := by
    rw [rowLens_getD]; exact QOU.BraidKnot.DominanceIsBruhat.colPattern_refTab_lt x
  have h3 := up_getD μ.1.rowLens _ _ hc
  rw [show (μ.1.rowLens.take (Specht.rowPattern (refTab μ.1) x)).sum
    = QOU.BraidKnot.rowPrefix μ.1 (Specht.rowPattern (refTab μ.1) x) from
      sizeUpTo_rowComp μ.2 _, ← hv] at h3
  exact h3.symm

theorem zeta_colWord : zeta (K := K) μ.1.rowLens (List.ofFn (colWord μ u ∘ D μ.2 u)) = 1 := by
  rw [ofFn_colWord, zeta_eq_ite, if_pos (isTab_up _)]

variable {μ u}

/-- **If the columns of `u` have distinct rows in the arrangement `e`, then `d(u) ⊵ e`.** -/
theorem dominates_of_injOn (hu : IsStandard u) (e : Perm (Fin (n + 1)))
    (he : ∀ x y, (rowComp μ.1 μ.2).index x = (rowComp μ.1 μ.2).index y →
      colWord μ u (e x) = colWord μ u (e y) → x = y) :
    Dominates (rowComp μ.1 μ.2) (D μ.2 u) e := by
  classical
  intro i m
  set c := rowComp μ.1 μ.2 with hc
  unfold count
  set A := Finset.univ.filter fun y : Fin (n + 1) => (c.index (e⁻¹ y) : ℕ) ≤ i ∧ (y : ℕ) < m
  set B := Finset.univ.filter fun y : Fin (n + 1) =>
    (c.index ((D μ.2 u)⁻¹ y) : ℕ) ≤ i ∧ (y : ℕ) < m
  have hmaps : ∀ S : Finset (Fin (n + 1)), ∀ y ∈ S, colWord μ u y ∈ Finset.univ.image (colWord μ u) :=
    fun _ y _ => Finset.mem_image_of_mem _ (Finset.mem_univ y)
  rw [Finset.card_eq_sum_card_fiberwise (hmaps A), Finset.card_eq_sum_card_fiberwise (hmaps B)]
  refine Finset.sum_le_sum fun j _ => ?_
  by_cases hall : ∀ y : Fin (n + 1), colWord μ u y = j → (y : ℕ) < m →
      (c.index ((D μ.2 u)⁻¹ y) : ℕ) ≤ i
  · refine Finset.card_le_card fun y hy => ?_
    simp only [A, B, Finset.mem_filter, Finset.mem_univ, true_and] at hy ⊢
    exact ⟨⟨hall y hy.2 hy.1.2, hy.1.2⟩, hy.2⟩
  · push_neg at hall
    obtain ⟨y₀, hj, hm, hi⟩ := hall
    rw [index_D_inv] at hi
    -- the fibre of `A` has at most `i + 1` elements
    have h1 : (A.filter fun y => colWord μ u y = j).card ≤ (Finset.range (i + 1)).card := by
      refine Finset.card_le_card_of_injOn (fun y => (c.index (e⁻¹ y) : ℕ)) ?_ ?_
      · intro y hy
        simp only [A, Finset.coe_filter, Finset.mem_filter, Finset.mem_univ, true_and,
          Set.mem_setOf_eq] at hy
        exact Finset.mem_coe.2 (Finset.mem_range.2 (Nat.lt_succ_of_le hy.1.1))
      · intro y hy z hz hyz
        simp only [Finset.coe_filter, Set.mem_setOf_eq] at hy hz
        exact e⁻¹.injective (he _ _ (Fin.ext hyz) (by simp [hy.2, hz.2]))
    -- the fibre of `B` has at least `i + 1` elements
    refine h1.trans ?_
    have hcell : ∀ r ≤ i, (r, j) ∈ μ.1 := by
      intro r hr
      have hmem : (u ((finCongr μ.2).symm y₀) : ℕ × ℕ) ∈ μ.1 :=
        (YoungDiagram.mem_cells _).1 (u ((finCongr μ.2).symm y₀)).2
      refine μ.1.up_left_mem (hr.trans hi.le) (le_of_eq hj.symm) ?_
      exact hmem
    let f : ℕ → Fin (n + 1) := fun r =>
      if h : (r, j) ∈ μ.1 then finCongr μ.2 (u.symm ⟨(r, j), (YoungDiagram.mem_cells _).2 h⟩)
      else 0
    have hf : ∀ r (hr : r ≤ i), u ((finCongr μ.2).symm (f r))
        = ⟨(r, j), (YoungDiagram.mem_cells _).2 (hcell r hr)⟩ := by
      intro r hr
      simp only [f, dif_pos (hcell r hr), Equiv.symm_apply_apply, Equiv.apply_symm_apply]
    have hrow : ∀ r ≤ i, Specht.rowPattern u ((finCongr μ.2).symm (f r)) = r := fun r hr => by
      rw [Specht.rowPattern, hf r hr]
    have hcol : ∀ r ≤ i, Specht.colPattern u ((finCongr μ.2).symm (f r)) = j := fun r hr => by
      rw [Specht.colPattern, hf r hr]
    refine Finset.card_le_card_of_injOn f ?_ ?_
    · intro r hr
      have hr' : r ≤ i := by have := Finset.mem_range.1 (Finset.mem_coe.1 hr); omega
      simp only [B, Finset.coe_filter, Finset.mem_filter, Finset.mem_univ, true_and,
        Set.mem_setOf_eq]
      refine ⟨⟨by rw [index_D_inv, hrow r hr']; exact hr', ?_⟩, hcol r hr'⟩
      have := hu.2 ((finCongr μ.2).symm (f r)) ((finCongr μ.2).symm y₀)
        ((hcol r hr').trans hj.symm) (by rw [hrow r hr']; omega)
      have h4 : ((f r : Fin (n + 1)) : ℕ) < y₀ := this
      omega
    · intro r hr s hs hrs
      have hr' : r ≤ i := by have := Finset.mem_range.1 (Finset.mem_coe.1 hr); omega
      have hs' : s ≤ i := by have := Finset.mem_range.1 (Finset.mem_coe.1 hs); omega
      rw [← hrow r hr', ← hrow s hs', hrs]

/-! ### 4. Independence -/

theorem isRowStandard_D (hu : IsStandard u) : IsRowStandard (rowComp μ.1 μ.2) (D μ.2 u) :=
  (isRowStandard_iff_isDistinguishedL _ _).2 ((isDistinguishedL_iff_isRowStandard μ.2 u).2 hu.1)

/-- `T_{d(u)}* ζ_λ` at `c_{u'}` is `0` unless `d(u') ≤ d(u)`. -/
theorem bruhatLe_of_rep_zeta_ne_zero (hq : IsUnit q) {u' : Specht.Tableau μ.1}
    (hu' : IsStandard u')
    (h : rep K q n (hstar K q n (Tw K q n (D μ.2 u))) (zeta μ.1.rowLens)
      (List.ofFn (colWord μ u')) ≠ 0) :
    BruhatLe (permCoxeterSystem n) (D μ.2 u') (D μ.2 u) := by
  obtain ⟨c, -, hc, hexp⟩ := exists_expansion (K := K) hq (D μ.2 u) (colWord μ u')
  rw [hstar_Tw, hexp] at h
  obtain ⟨e', -, he'⟩ := Finset.exists_ne_zero_of_sum_ne_zero h
  have h1 : c e' ≠ 0 := left_ne_zero_of_mul he'
  have h2 := right_ne_zero_of_mul he'
  exact bruhatLe_trans_An _ (dominates_to_bruhatLe (isRowStandard_D hu') (dominates_of_injOn hu' e'
    fun x y hxy hg => injOn_of_zeta_ne_zero (rowComp μ.1 μ.2) h2 hxy hg)) (hc e' h1)

/-- `T_{d(u)}* ζ_λ` at `c_u` is a unit. -/
theorem isUnit_rep_zeta (hq : IsUnit q) (hu : IsStandard u) :
    IsUnit (rep K q n (hstar K q n (Tw K q n (D μ.2 u))) (zeta μ.1.rowLens)
      (List.ofFn (colWord μ u))) := by
  obtain ⟨c, hu1, hc, hexp⟩ := exists_expansion (K := K) hq (D μ.2 u) (colWord μ u)
  rw [hstar_Tw, hexp, Finset.sum_eq_single (D μ.2 u)]
  · rw [zeta_colWord, mul_one]; exact hu1
  · intro e' _ hne
    by_contra h
    have h1 : c e' ≠ 0 := left_ne_zero_of_mul h
    have h2 := right_ne_zero_of_mul h
    exact hne (bruhatLe_antisymm _ (hc e' h1) (dominates_to_bruhatLe (isRowStandard_D hu)
      (dominates_of_injOn hu e' fun x y hxy hg =>
        injOn_of_zeta_ne_zero (rowComp μ.1 μ.2) h2 hxy hg)))
  · intro h; exact absurd (Finset.mem_univ _) h

theorem D_injective {u' : Specht.Tableau μ.1} (h : D μ.2 u = D μ.2 u') : u = u' := by
  have h1 := (toFinSucc μ.2).injective h
  rw [← smul_refTab u, h1, smul_refTab]

/-- **The vectors `T_{d(u)}* ζ_λ`, `u` standard of shape `λ`, are linearly independent**, over
every commutative ring in which `q` is a unit. -/
theorem eq_zero_of_sum_rep_zeta (hq : IsUnit q) {ι : Type*} [Fintype ι]
    (t : ι → Specht.Tableau μ.1) (ht : Function.Injective t) (hs : ∀ i, IsStandard (t i))
    (r : ι → K) (h : ∀ i, ∑ j, r j * rep K q n (hstar K q n (Tw K q n (D μ.2 (t j))))
      (zeta μ.1.rowLens) (List.ofFn (colWord μ (t i))) = 0) : ∀ i, r i = 0 := by
  classical
  -- downward induction on the length of `d(t i)`
  have hbd : ∃ N, ∀ i, (permCoxeterSystem n).length (D μ.2 (t i)) ≤ N :=
    ⟨Finset.univ.sup fun i => (permCoxeterSystem n).length (D μ.2 (t i)), fun i =>
      Finset.le_sup (f := fun i => (permCoxeterSystem n).length (D μ.2 (t i))) (Finset.mem_univ i)⟩
  obtain ⟨N, hN⟩ := hbd
  have key : ∀ k i, N - (permCoxeterSystem n).length (D μ.2 (t i)) = k → r i = 0 := by
    intro k
    induction k using Nat.strong_induction_on with
    | _ k ih =>
      intro i hi
      have h1 := h i
      rw [Finset.sum_eq_single i] at h1
      · exact (isUnit_rep_zeta hq (hs i)).mul_left_eq_zero.1 h1
      · intro j _ hji
        by_contra hne
        have hle := bruhatLe_of_rep_zeta_ne_zero hq (hs i) (right_ne_zero_of_mul hne)
        have hl := length_le_of_bruhatLe _ hle
        have hNj := hN j
        rcases hl.lt_or_eq with hlt | heq
        · exact left_ne_zero_of_mul hne (ih _ (by omega) j rfl)
        · obtain ⟨w, w', h2, h3, h4, h5⟩ := hle
          have h6 : w' = w := h4.eq_of_length_le (by
            have := (permCoxeterSystem n).length_wordProd_le w'
            rw [h5, heq, ← h3, h2] at this
            exact this)
          subst h6
          exact hji (ht (D_injective (h3.symm.trans h5)))
      · intro h; exact absurd (Finset.mem_univ _) h
  exact fun i => key _ i rfl

end QOU.BraidKnot.MurphyWords

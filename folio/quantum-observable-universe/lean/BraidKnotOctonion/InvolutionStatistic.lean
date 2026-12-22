import BraidKnotOctonion.IdentityAArmLeg
import BraidKnotOctonion.MajSYTBridge
import BraidKnotOctonion.SchenstedRSKEquiv
import HeckeTemperleyLieb.SchenstedPermInjective
import MathlibExt.SchenstedDescents
import MathlibExt.SchenstedSymmetry

/-!
# The balanced dimension sum counts involutions by major index, for every `n`

For a partition `λ` of `n` let `D_λ = ∏_{k ≤ n} [k] / ∏_{c ∈ λ} [h(c)]` in balanced `q`-integers.
Then, with `w` running over the involutions of `{1, …, n}` and `λ(w)` the shape of its tableaux,

    q^{n(n-1)/2} Σ_λ D_λ = Σ_w q^{2 maj(w) + content(λ(w))}.

The steps are:

* `rskPair_inv`: inverting a permutation exchanges its insertion and recording tableaux. So an
  involution has equal tableaux, and involutions correspond to single standard tableaux
  (`involutionToTableau_bijective`);
* `maj_ofSYT_recording`: a permutation and its recording tableau have the same descents, hence the
  same major index;
* `balDim_mul_hook`: `D_λ` is `q^{content(λ) - n(n-1)/2}` times the generating function of the
  major index over the tableaux of shape `λ`, at `q²` (the `q`-hook-length formula
  `fmaj_mul_qHook`).

## Base ring (§7c)

`[CommRing R]` with `q` a unit. `D_λ` is defined as the Laurent polynomial of the third step, and
`balDim_mul_hook` says that it is the quotient; no hook product is inverted.

LaTeX label: `prop:binding-period-involution-statistic`
-/

namespace QOU.Mass.InvolutionStatistic

open Finset Polynomial YoungDiagram QOU.Mathlib Schensted MajStandardization
open QOU.Mathlib.MajFormula QOU.Mathlib.MajSYTBridge

/-! ### Inverting a permutation exchanges the two tableaux -/

theorem insertRec_shift : ∀ (P Q : List (List ℕ)) (x s : ℕ),
    insertRec P (shiftT Q) x (s + 1) = ((insertRec P Q x s).1, shiftT (insertRec P Q x s).2)
  | [], _, _, _ => rfl
  | prow :: prest, Q, x, s => by
      have hhead : (shiftT Q).headD [] = (Q.headD []).map (· + 1) := by cases Q <;> rfl
      have htail : (shiftT Q).tail = shiftT Q.tail := by cases Q <;> rfl
      rw [insertRec, insertRec]
      cases (rowInsert prow x).2 with
      | none => simp only [hhead, htail, shiftT_cons, List.map_append, List.map_cons, List.map_nil]
      | some y => simp only [hhead, htail, insertRec_shift prest Q.tail y s, shiftT_cons]

theorem insertWordRecAux_shift : ∀ (w : List ℕ) (s : ℕ) (P Q : List (List ℕ)),
    insertWordRecAux w (s + 1) P (shiftT Q)
      = ((insertWordRecAux w s P Q).1, shiftT (insertWordRecAux w s P Q).2)
  | [], _, _, _ => rfl
  | x :: w, s, P, Q => by
      rw [insertWordRecAux, insertWordRecAux, insertRec_shift, insertWordRecAux_shift w]

variable {n : ℕ}

theorem getElem?_wordOfPerm (σ : Equiv.Perm (Fin n)) (i x : ℕ) :
    (wordOfPerm σ)[i]? = some x ↔ ∃ h : i < n, (σ ⟨i, h⟩ : ℕ) + 1 = x := by
  rw [List.getElem?_eq_some_iff]
  simp [wordOfPerm]

theorem nodup_wordOfPerm (σ : Equiv.Perm (Fin n)) : (wordOfPerm σ).Nodup :=
  (List.nodup_finRange n).map fun _ _ h => σ.injective (Fin.ext (Nat.succ_injective h))

open SchenstedSymmetry in
theorem insertWordRec_wordOfPerm_inv (σ : Equiv.Perm (Fin n)) :
    (insertWordRec (wordOfPerm σ⁻¹)).1 = shiftT (insertWordRec (wordOfPerm σ)).2 ∧
      shiftT (insertWordRec (wordOfPerm σ⁻¹)).2 = (insertWordRec (wordOfPerm σ)).1 := by
  have key : ∀ τ : Equiv.Perm (Fin n),
      ((insertWordRec (wordOfPerm τ)).1, shiftT (insertWordRec (wordOfPerm τ)).2)
        = (tabP (n + 1) (n + 1) (points (wordOfPerm τ) 1),
            tabQ (n + 1) (n + 1) (points (wordOfPerm τ) 1)) := by
    intro τ
    have h := insertWordRecAux_tab (n + 1) (wordOfPerm τ) 1 ∅ ⟨by simp, by simp⟩ (by simp)
      (by simp) (nodup_wordOfPerm τ) (by simp)
    rw [(tab_empty _ _).1, (tab_empty _ _).2, empty_union] at h
    rw [← h]
    exact (insertWordRecAux_shift (wordOfPerm τ) 0 [] []).symm
  have hp : points (wordOfPerm σ⁻¹) 1 = SchenstedSymmetry.flip (points (wordOfPerm σ) 1) := by
    ext ⟨a, b⟩
    simp only [mem_flip, mem_points, Prod.swap_prod_mk, getElem?_wordOfPerm]
    constructor
    · rintro ⟨i, ⟨hi, rfl⟩, rfl⟩
      exact ⟨(σ⁻¹ ⟨i, hi⟩ : ℕ), ⟨(σ⁻¹ ⟨i, hi⟩).2, by simp [add_comm]⟩, by omega⟩
    · rintro ⟨i, ⟨hi, rfl⟩, rfl⟩
      exact ⟨(σ ⟨i, hi⟩ : ℕ), ⟨(σ ⟨i, hi⟩).2, by simp [add_comm]⟩, by omega⟩
  have hff : ∀ S : Finset (ℕ × ℕ), SchenstedSymmetry.flip (SchenstedSymmetry.flip S) = S :=
    fun S => by ext p; simp
  have h1 := key σ⁻¹
  have h2 := key σ
  rw [Prod.mk.injEq] at h1 h2
  rw [h1.1, h1.2, h2.1, h2.2, hp]
  refine ⟨tabP_flip _ _ _, ?_⟩
  rw [← tabP_flip, hff]

theorem entry_cast {μ ν : YoungDiagram} (h : μ = ν) (T : StandardYoungTableau μ) (i j : ℕ) :
    (h ▸ T).entry i j = T.entry i j := by cases h; rfl

theorem pair_ext {X Y : Σ μ : YoungDiagram, StandardYoungTableau μ × StandardYoungTableau μ}
    (h : X.1 = Y.1) (h1 : ∀ i j, X.2.1.entry i j = Y.2.1.entry i j)
    (h2 : ∀ i j, X.2.2.entry i j = Y.2.2.entry i j) : X = Y := by
  obtain ⟨μ, S, T⟩ := X
  obtain ⟨ν, S', T'⟩ := Y
  cases h
  have e1 : S = S' := syt_ext (SemistandardYoungTableau.ext h1)
  have e2 : T = T' := syt_ext (SemistandardYoungTableau.ext h2)
  rw [e1, e2]

theorem rskPair_P_entry (σ : Equiv.Perm (Fin n)) (i j : ℕ) :
    (rskPair σ).2.1.entry i j = ((insertWordRec (wordOfPerm σ)).1.getD i []).getD j 0 := by
  rw [insertWordRec_fst]; rfl

theorem rskPair_Q_entry (σ : Equiv.Perm (Fin n)) (i j : ℕ) :
    (rskPair σ).2.2.entry i j
      = ((shiftT (insertWordRec (wordOfPerm σ)).2).getD i []).getD j 0 :=
  entry_cast (recordingShape_eq_pShape _) (insertWordSYT (wordOfPerm σ)) i j

/-- **Schützenberger's symmetry.** The tableaux of `σ⁻¹` are those of `σ`, exchanged. -/
theorem rskPair_inv (σ : Equiv.Perm (Fin n)) :
    rskPair σ⁻¹ = ⟨(rskPair σ).1, (rskPair σ).2.2, (rskPair σ).2.1⟩ := by
  obtain ⟨h1, h2⟩ := insertWordRec_wordOfPerm_inv σ
  refine pair_ext ?_ (fun i j => ?_) (fun i j => ?_)
  · change pShape (wordOfPerm σ⁻¹) = pShape (wordOfPerm σ)
    rw [← recordingShape_eq_pShape (wordOfPerm σ)]
    unfold pShape recordingShape
    congr 1
    rw [← insertWordRec_fst, h1]
  · rw [rskPair_P_entry, h1]; exact (rskPair_Q_entry σ i j).symm
  · rw [rskPair_Q_entry, h2]; exact (rskPair_P_entry σ i j).symm

/-- A permutation is an involution exactly when its two tableaux agree. -/
theorem inv_eq_self_iff (σ : Equiv.Perm (Fin n)) :
    σ⁻¹ = σ ↔ (rskPair σ).2.1 = (rskPair σ).2.2 := by
  constructor
  · intro h
    have e := rskPair_inv σ
    rw [h] at e
    have := eq_of_heq (Sigma.mk.inj (show (⟨(rskPair σ).1, (rskPair σ).2⟩ :
      Σ μ : YoungDiagram, StandardYoungTableau μ × StandardYoungTableau μ)
        = ⟨(rskPair σ).1, (rskPair σ).2.2, (rskPair σ).2.1⟩ from e)).2
    exact congrArg Prod.fst this
  · intro h
    refine rskPair_injective ?_
    rw [rskPair_inv σ]
    refine pair_ext rfl (fun i j => ?_) (fun i j => ?_)
    · exact congrArg (fun T => StandardYoungTableau.entry T i j) h.symm
    · exact congrArg (fun T => StandardYoungTableau.entry T i j) h

/-! ### Descents -/

/-- `k` is a descent of `σ` (0-indexed): `σ(k+1) < σ(k)`. -/
def IsDescent (σ : Equiv.Perm (Fin n)) (k : ℕ) : Prop :=
  ∃ h : k + 1 < n, σ ⟨k + 1, h⟩ < σ ⟨k, by omega⟩

instance (σ : Equiv.Perm (Fin n)) (k : ℕ) : Decidable (IsDescent σ k) := by
  unfold IsDescent; infer_instance

/-- The major index of a permutation: the sum of its descents, counted from `1`. -/
def majPerm (σ : Equiv.Perm (Fin n)) : ℕ := ∑ k ∈ (range n).filter (IsDescent σ), (k + 1)

/-- The entry `k` of a recording tableau lies in the row where the `k`-th new cell appeared. -/
theorem rowN_recording (w : List ℕ) (k : ℕ) (hk : k < w.length) :
    (ofSYT (insertWordSYT w)).rowN k = (rowIndices [] w).getD k 0 := by
  have hc : k < (recordingShape w).cells.card := by rw [recordingCells_card]; exact hk
  rw [SYTe.rowN_of_lt _ hc]
  set c := (ofSYT (insertWordSYT w)).e.symm ⟨k, hc⟩ with hcdef
  have he : (insertWordSYT w).entry c.1.1 c.1.2 = k + 1 := by
    have h1 : (ofSYT (insertWordSYT w)).e c = ⟨k, hc⟩ := by rw [hcdef, Equiv.apply_symm_apply]
    have h2 : (insertWordSYT w).entry c.1.1 c.1.2 - 1 = k := congrArg Fin.val h1
    have := entry_pos (insertWordSYT w) c
    omega
  have he' : ((shiftT (insertWordRec w).2).getD c.1.1 []).getD c.1.2 0 = k + 1 := he
  have hrow : (shiftT (insertWordRec w).2).getD c.1.1 []
      = ((insertWordRec w).2.getD c.1.1 []).map (· + 1) := by
    simp only [shiftT, List.getD_eq_getElem?_getD, List.getElem?_map]
    cases (insertWordRec w).2[c.1.1]? <;> rfl
  have hmem : k ∈ (insertWordRec w).2.getD c.1.1 [] := by
    rw [hrow, List.getD_eq_getElem?_getD, List.getElem?_map] at he'
    cases hq : ((insertWordRec w).2.getD c.1.1 [])[c.1.2]? with
    | none => rw [hq] at he'; simp at he'
    | some v =>
        rw [hq] at he'
        have : v = k := by simpa using he'
        exact this ▸ List.mem_of_getElem? hq
  have hq := qRowOf_eq_of_mem _ _ _ (insertWordRec_snd_content_nodup w) hmem
  have hlen : k < (rowIndices [] w).length := by rw [rowIndices_length]; exact hk
  rw [insertWordRec_snd_eq_qAppendSteps, qRowOf_qAppendSteps_zero _ k hlen] at hq
  exact (Option.some.inj hq).symm

/-- **A permutation and its recording tableau have the same major index.** -/
theorem maj_recording (σ : Equiv.Perm (Fin n)) :
    (ofSYT (insertWordSYT (wordOfPerm σ))).maj = majPerm σ := by
  have hcard : (recordingShape (wordOfPerm σ)).cells.card = n := by
    rw [recordingCells_card, wordOfPerm_length]
  unfold SYTe.maj majPerm
  rw [hcard]
  congr 1
  refine filter_congr fun k _ => ?_
  unfold SYTe.IsDes IsDescent
  rw [hcard]
  constructor
  · rintro ⟨h, hlt⟩
    rw [rowN_recording _ _ (by simp; omega), rowN_recording _ _ (by simpa using h)] at hlt
    have := (rowIndices_lt_iff (wordOfPerm σ) [] rowsSorted_nil k _ _
      ((getElem?_wordOfPerm σ k _).mpr ⟨by omega, rfl⟩)
      ((getElem?_wordOfPerm σ (k + 1) _).mpr ⟨h, rfl⟩)).mp hlt
    exact ⟨h, Fin.lt_def.mpr (by omega)⟩
  · rintro ⟨h, hlt⟩
    refine ⟨h, ?_⟩
    rw [rowN_recording _ _ (by simp; omega), rowN_recording _ _ (by simpa using h)]
    refine (rowIndices_lt_iff (wordOfPerm σ) [] rowsSorted_nil k _ _
      ((getElem?_wordOfPerm σ k _).mpr ⟨by omega, rfl⟩)
      ((getElem?_wordOfPerm σ (k + 1) _).mpr ⟨h, rfl⟩)).mpr ?_
    have := Fin.lt_def.mp hlt
    omega

theorem maj_cast {μ ν : YoungDiagram} (h : μ = ν) (T : StandardYoungTableau μ) :
    (ofSYT (h ▸ T)).maj = (ofSYT T).maj := by cases h; rfl

theorem maj_ofSYT_recording (σ : Equiv.Perm (Fin n)) :
    (ofSYT (rskPair σ).2.2).maj = majPerm σ :=
  (maj_cast (recordingShape_eq_pShape _) (insertWordSYT (wordOfPerm σ))).trans (maj_recording σ)

/-! ### Involutions and standard tableaux -/

/-- The shape of a permutation: the common shape of its two tableaux. -/
noncomputable def shapeOf (σ : Equiv.Perm (Fin n)) : YoungDiagram := (rskPair σ).1

/-- An involution, sent to its tableau. -/
noncomputable def involutionToTableau (σ : {σ : Equiv.Perm (Fin n) // σ⁻¹ = σ}) :
    Σ μ : {μ : YoungDiagram // μ.cells.card = n}, SYTe μ.1 :=
  ⟨⟨shapeOf σ.1, rskPair_card σ.1⟩, ofSYT (rskPair σ.1).2.2⟩

theorem involutionToTableau_bijective :
    Function.Bijective (involutionToTableau (n := n)) := by
  constructor
  · intro σ τ h
    refine Subtype.ext (rskPair_injective ?_)
    have hs := (inv_eq_self_iff σ.1).mp σ.2
    have ht := (inv_eq_self_iff τ.1).mp τ.2
    have hshape : (rskPair σ.1).1 = (rskPair τ.1).1 := congrArg (fun X => X.1.1) h
    have hQ : ∀ i j, (rskPair σ.1).2.2.entry i j = (rskPair τ.1).2.2.entry i j := by
      have := congrArg (fun X : Σ μ : {μ : YoungDiagram // μ.cells.card = n}, SYTe μ.1 =>
        (toSYT X.2).entry) h
      have e : ∀ ρ : {σ : Equiv.Perm (Fin n) // σ⁻¹ = σ},
          toSYT (involutionToTableau ρ).2 = (rskPair ρ.1).2.2 :=
        fun ρ => (sytEquiv _).right_inv _
      intro i j
      rw [← e σ, ← e τ]
      exact congrFun (congrFun this i) j
    exact pair_ext hshape (fun i j => by rw [hs, ht]; exact hQ i j) hQ
  · rintro ⟨⟨μ, hμ⟩, S⟩
    obtain ⟨σ, hσ⟩ := exists_rskPair_eq_of_card (toSYT S) (toSYT S) hμ
    have hinv : σ⁻¹ = σ := (inv_eq_self_iff σ).mpr (by rw [hσ])
    refine ⟨⟨σ, hinv⟩, ?_⟩
    have key : ∀ (X : Σ μ : YoungDiagram, StandardYoungTableau μ × StandardYoungTableau μ)
        (hX : X.1.cells.card = n), X = ⟨μ, toSYT S, toSYT S⟩ →
        (⟨⟨X.1, hX⟩, ofSYT X.2.2⟩ : Σ μ : {μ : YoungDiagram // μ.cells.card = n}, SYTe μ.1)
          = ⟨⟨μ, hμ⟩, S⟩ := by
      rintro X hX rfl
      exact congrArg (fun T => (⟨⟨μ, hμ⟩, T⟩ :
        Σ μ : {μ : YoungDiagram // μ.cells.card = n}, SYTe μ.1)) ((sytEquiv μ).left_inv S)
    exact key (rskPair σ) (rskPair_card σ) hσ

/-! ### The balanced dimensions -/

section Balanced

variable {R : Type*} [CommRing R]

/-- The balanced quantum integer `[k] = q^{k-1} + q^{k-3} + ⋯ + q^{1-k}`. -/
def balInt (q : Rˣ) (k : ℕ) : R := ∑ i ∈ range k, ((q ^ ((k : ℤ) - 1 - 2 * i) : Rˣ) : R)

/-- `[k]·(q - q⁻¹) = q^k - q^{-k}`. -/
theorem balInt_mul (q : Rˣ) (k : ℕ) :
    balInt q k * ((q : R) - ((q⁻¹ : Rˣ) : R))
      = ((q ^ (k : ℤ) : Rˣ) : R) - ((q ^ (-(k : ℤ)) : Rˣ) : R) := by
  have step : ∀ i : ℕ, ((q ^ ((k : ℤ) - 1 - 2 * i) : Rˣ) : R) * ((q : R) - ((q⁻¹ : Rˣ) : R))
      = ((q ^ ((k : ℤ) - 2 * i) : Rˣ) : R) - ((q ^ ((k : ℤ) - 2 * (i + 1 : ℕ)) : Rˣ) : R) := by
    intro i
    rw [mul_sub, ← Units.val_mul, ← Units.val_mul, ← zpow_add_one, ← zpow_sub_one,
      show (k : ℤ) - 1 - 2 * i + 1 = k - 2 * i by ring,
      show (k : ℤ) - 1 - 2 * i - 1 = k - 2 * (i + 1 : ℕ) by push_cast; ring]
  rw [balInt, sum_mul, sum_congr rfl fun i _ => step i,
    sum_range_sub' (fun i : ℕ => ((q ^ ((k : ℤ) - 2 * i) : Rˣ) : R)) k,
    show (k : ℤ) - 2 * (0 : ℕ) = k by simp, show (k : ℤ) - 2 * k = -k by ring]

/-- `[k] = q^{-(k-1)} (1 + q² + ⋯ + q^{2(k-1)})`. -/
theorem balInt_eq (q : Rˣ) (k : ℕ) :
    balInt q k = ((q ^ (1 - (k : ℤ)) : Rˣ) : R)
      * (QOU.SchurWeyl.HookDivisibility.qIntPoly ℤ k).eval₂ (Int.castRingHom R) ((q : R) ^ 2) := by
  rw [QOU.SchurWeyl.HookDivisibility.qIntPoly, eval₂_finset_sum, mul_sum, balInt,
    ← sum_range_reflect]
  refine sum_congr rfl fun i hi => ?_
  have hi' := mem_range.mp hi
  rw [eval₂_X_pow, ← pow_mul, ← Units.val_pow_eq_pow_val, ← Units.val_mul, ← zpow_natCast,
    ← zpow_add]
  congr 2
  push_cast [show k - 1 - i = k - (1 + i) by omega, Nat.cast_sub (show 1 + i ≤ k by omega)]
  ring

/-- The sum of the contents of a shape. -/
def contentSum (μ : YoungDiagram) : ℤ := ∑ c ∈ μ.cells, ((c.2 : ℤ) - c.1)

/-- The balanced dimension of a shape, as a Laurent polynomial in `q`. By `balDim_mul_hook` it is
`∏ [k] / ∏ [h(c)]`. -/
noncomputable def balDim (q : Rˣ) (μ : YoungDiagram) : R :=
  ((q ^ (contentSum μ - ∑ m ∈ range μ.cells.card, (m : ℤ)) : Rˣ) : R)
    * (fmaj μ).eval₂ (Int.castRingHom R) ((q : R) ^ 2)

theorem prod_zpow_val {ι : Type*} (s : Finset ι) (q : Rˣ) (f : ι → ℤ) :
    ∏ i ∈ s, ((q ^ f i : Rˣ) : R) = ((q ^ ∑ i ∈ s, f i : Rˣ) : R) := by
  rw [← Units.coe_prod]
  congr 1
  induction s using Finset.cons_induction with
  | empty => simp
  | cons a s ha ih => rw [prod_cons, sum_cons, zpow_add, ih]

/-- `Σ_c (h(c) - 1) = content(μ) + 2 n(μ)`. -/
theorem sum_hook_sub_one (μ : YoungDiagram) :
    ∑ c ∈ μ.cells, (1 - (QOU.QBeta.WenzlWeight.hook μ c : ℤ))
      = -(contentSum μ + 2 * (QOU.QBeta.WenzlWeight.nPart μ : ℤ)) := by
  have h1 := QOU.BraidKnot.IdentityAArmLeg.sum_arm_eq_sum_col μ
  have h2 := QOU.BraidKnot.IdentityAArmLeg.sum_leg_eq_sum_row μ
  have h3 : ∑ c ∈ μ.cells, (1 - (QOU.QBeta.WenzlWeight.hook μ c : ℤ))
      = -(∑ c ∈ μ.cells, QOU.BraidKnot.IdentityAArmLeg.arm μ c
        + ∑ c ∈ μ.cells, QOU.BraidKnot.IdentityAArmLeg.leg μ c) := by
    rw [← sum_add_distrib, ← sum_neg_distrib]
    refine sum_congr rfl fun c hc => ?_
    have hr : c.2 < μ.rowLen c.1 := mem_iff_lt_rowLen.mp ((mem_cells _).mp hc)
    have hl : c.1 < μ.colLen c.2 := mem_iff_lt_colLen.mp ((mem_cells _).mp hc)
    unfold QOU.QBeta.WenzlWeight.hook QOU.BraidKnot.IdentityAArmLeg.arm
      QOU.BraidKnot.IdentityAArmLeg.leg
    omega
  rw [h3, h1, h2, contentSum, QOU.QBeta.WenzlWeight.nPart, sum_sub_distrib]
  push_cast
  ring

/-- **The balanced dimension is the quotient** `∏_{k ≤ n} [k] / ∏_c [h(c)]`. -/
theorem balDim_mul_hook (q : Rˣ) (μ : YoungDiagram) :
    (∏ c ∈ μ.cells, balInt q (QOU.QBeta.WenzlWeight.hook μ c)) * balDim q μ
      = ∏ m ∈ range μ.cells.card, balInt q (m + 1) := by
  have h := congrArg (eval₂ (Int.castRingHom R) ((q : R) ^ 2)) (fmaj_mul_qHook μ)
  rw [eval₂_mul, eval₂_mul, eval₂_finset_prod, eval₂_finset_prod, eval₂_X_pow] at h
  simp only [balInt_eq, prod_mul_distrib, prod_zpow_val, balDim]
  rw [mul_mul_mul_comm, h, ← Units.val_mul, ← zpow_add, sum_hook_sub_one, ← pow_mul, ← mul_assoc,
    ← Units.val_pow_eq_pow_val, ← Units.val_mul, ← zpow_natCast, ← zpow_add]
  congr 3
  simp only [Nat.cast_add, Nat.cast_one, sub_add_cancel_right, sum_neg_distrib]
  push_cast
  ring

/-- **The involution statistic, for every `n`.** Over any commutative ring with `q` a unit:

* for every shape `λ` with `n` cells, `D_λ ∏_c [h(c)] = [1][2]⋯[n]`;
* `q^{0+1+⋯+(n-1)} Σ_λ D_λ = Σ_w q^{2 maj(w) + content(λ(w))}`, over the permutations `w` of `n`
  letters with `w⁻¹ = w`. -/
theorem binding_period_involution_statistic (q : Rˣ) (n : ℕ) :
    (∀ μ : {μ : YoungDiagram // μ.cells.card = n},
      (∏ c ∈ μ.1.cells, balInt q (QOU.QBeta.WenzlWeight.hook μ.1 c)) * balDim q μ.1
        = ∏ m ∈ range n, balInt q (m + 1)) ∧
    (q : R) ^ (∑ m ∈ range n, m)
        * ∑ μ : {μ : YoungDiagram // μ.cells.card = n}, balDim q μ.1
      = ∑ σ : {σ : Equiv.Perm (Fin n) // σ⁻¹ = σ},
          ((q ^ (2 * (majPerm σ.1 : ℤ) + contentSum (shapeOf σ.1)) : Rˣ) : R) := by
  refine ⟨fun μ => by rw [balDim_mul_hook, μ.2], ?_⟩
  have h1 : ∀ σ : {σ : Equiv.Perm (Fin n) // σ⁻¹ = σ},
      ((q ^ (2 * (majPerm σ.1 : ℤ) + contentSum (shapeOf σ.1)) : Rˣ) : R)
        = (fun X : Σ μ : {μ : YoungDiagram // μ.cells.card = n}, SYTe μ.1 =>
            ((q ^ (2 * (X.2.maj : ℤ) + contentSum X.1.1) : Rˣ) : R)) (involutionToTableau σ) := by
    intro σ
    simp only [involutionToTableau, maj_ofSYT_recording]
  rw [sum_congr rfl fun σ _ => h1 σ, involutionToTableau_bijective.sum_comp
    (fun X : Σ μ : {μ : YoungDiagram // μ.cells.card = n}, SYTe μ.1 =>
      ((q ^ (2 * (X.2.maj : ℤ) + contentSum X.1.1) : Rˣ) : R)), Fintype.sum_sigma, mul_sum]
  refine sum_congr rfl fun μ _ => ?_
  rw [balDim, fmaj, eval₂_finset_sum, mul_sum, mul_sum, μ.2]
  refine sum_congr rfl fun S _ => ?_
  rw [eval₂_X_pow, ← pow_mul, ← Units.val_pow_eq_pow_val, ← Units.val_pow_eq_pow_val,
    ← Units.val_mul, ← Units.val_mul, ← zpow_natCast, ← zpow_natCast, ← zpow_add, ← zpow_add]
  congr 2
  push_cast
  ring

/-- At `q = 1` both sides count the involutions. -/
theorem sum_balDim_one (n : ℕ) :
    ∑ μ : {μ : YoungDiagram // μ.cells.card = n}, balDim (1 : Rˣ) μ.1
      = (Fintype.card {σ : Equiv.Perm (Fin n) // σ⁻¹ = σ} : R) := by
  have h := (binding_period_involution_statistic (1 : Rˣ) n).2
  simpa using h

end Balanced

end QOU.Mass.InvolutionStatistic

/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.AnnulusClassification
import QOU.BraidsAndKnots.GenBraid.SplitConway
import QOU.BraidsAndKnots.GenBraid.TwistKnotGenus
import BraidKnotOctonion.Topology.PL.Markov.ReadsReverse

set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# Links of which no orientation bounds an annulus

* `hasConway_twistWord` : the Conway polynomial of `T(2, n)` for positive and negative `n`,
* `BoundsAnnulus.coeff_eq_zero` : the Conway polynomial of the boundary of an annulus has degree at most `1`,
* `annulusIndex_eq_two_of_conway` : **a link with an unknotted component, whose Conway polynomial has a term of degree at least `2` and no
  term of degree `1`, has the orientation-annulus index `2`,**
* `annulusIndex_whitehead` : the index of the Whitehead link is `2`, and it is not split,
* `annulusIndex_values` : **on the non-split closed braids on three strands with two components the index takes each of the values `0`, `1`, `2`,**
* `annulusIndex_classification` : the classification and the three values in one statement.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure PolygonalLink QOU.LinkCarrier QOU.Observations.TorusLinkT2nConway Polynomial

local notation "∇₂" => QOU.Observations.TorusLinkT2nConway.conway

/-! ### The Conway polynomials of the torus links on two strands -/

lemma wordBraid_twistWord (n : ℕ) (b : Bool) : QOU.LinkCarrier.wordBraid (twistWord n b) = (bif b then σ 0 else (σ 0)⁻¹ : Braid 1) ^ n := by
  rw [QOU.LinkCarrier.wordBraid, twistWord, List.map_replicate, List.prod_replicate]
  cases b <;> rfl

/-- **The Conway polynomial of `T(2, n)`**, and of its mirror image. -/
theorem hasConway_twistWord.{u} (n : ℕ) (b : Bool) :
    HasConway.{u} ⟦closureLink (toBraidWord (twistWord n b))⟧ (bif b then ∇₂ n else (∇₂ n).comp (-X)) := by
  intro R _ s F hF
  rw [← braidLink_wordBraid, classF_braidLink, wordBraid_twistWord]
  have h0 : F (close ⟨1, (1 : Braid 1)⟩) = 0 := by
    have h := hF.stab 0 1
    rwa [_root_.map_one] at h
  cases b
  · simp only [cond_false]
    induction n using Nat.strong_induction_on with
    | _ n ih =>
    match n, ih with
    | 0, _ => rw [pow_zero, h0, show ∇₂ 0 = 0 from rfl, zero_comp, eval₂_zero]
    | 1, _ =>
      have h : close ⟨1, ((σ 0)⁻¹ : Braid 1)⟩ = QOU.LinkCarrier.unknot := by
        have := Quot.sound (MarkovStep.stabNeg 0 1)
        rw [_root_.map_one, one_mul] at this
        exact this
      rw [pow_one, h, hF.unknot, show ∇₂ 1 = 1 from rfl, one_comp, eval₂_one]
    | n + 2, ih =>
      have h := hF.skein 1 ((σ 0)⁻¹ ^ (n + 1)) 1 0
      rw [mul_one, mul_one, mul_one, ← pow_succ, pow_succ _ n, inv_mul_cancel_right, ih n (by omega), ← pow_succ, ih (n + 1) (by omega)] at h
      rw [conway_succ_succ, add_comp, mul_comp, X_comp, eval₂_add, eval₂_mul, eval₂_neg, eval₂_X]
      linear_combination -h
  · have h := hasConway_two_strand n R s F hF
    rwa [classF_braidLink, wordBraid_two_strand] at h

/-- The coefficient of degree `1` is the linking number. -/
lemma coeff_conway_one (k : ℕ) : (∇₂ (2 * k)).coeff 1 = k ∧ (∇₂ (2 * k + 1)).coeff 0 = 1 ∧ (∇₂ (2 * k)).coeff 0 = 0 := by
  induction k with
  | zero => rw [show ∇₂ (2 * 0) = 0 from rfl, show ∇₂ (2 * 0 + 1) = 1 from rfl]; simp
  | succ k ih =>
    obtain ⟨h1, h2, h3⟩ := ih
    have e : ∇₂ (2 * (k + 1)) = X * ∇₂ (2 * k + 1) + ∇₂ (2 * k) := rfl
    have e' : ∇₂ (2 * (k + 1) + 1) = X * ∇₂ (2 * (k + 1)) + ∇₂ (2 * k + 1) := rfl
    refine ⟨?_, ?_, ?_⟩
    · rw [e, coeff_add, show 1 = 0 + 1 from rfl, coeff_X_mul, h1, h2]; push_cast; ring
    · rw [e', coeff_add, mul_coeff_zero, coeff_X_zero, zero_mul, h2, zero_add]
    · rw [e, coeff_add, mul_coeff_zero, coeff_X_zero, zero_mul, h3, zero_add]

/-! ### Annuli -/

/-- **The Conway polynomial of the boundary of an annulus has degree at most `1`.** -/
theorem _root_.QOU.MathlibExt.PL.BoundsAnnulus.coeff_eq_zero {L : PolygonalLink ℝ (Fin 3 → ℝ)} (h : BoundsAnnulus L) {P : ℤ[X]} (hP : HasConway.{0} ⟦L⟧ P)
    {i : ℕ} (hi : 2 ≤ i) : P.coeff i = 0 := by
  obtain ⟨hk, L', S, e, hS⟩ := h
  have h6 : L'.k = 2 := (DeltaEquiv.card_eq e).symm.trans hk
  have hL : L'.dedges.Nonempty := dedges_nonempty (by omega)
  obtain ⟨P', h1, -, h2⟩ := SeifertSurface.exists_conway.{0} hS.1 hL
  rw [show (⟦L⟧ : LinkClass) = ⟦L'⟧ from Quotient.sound e] at hP
  rw [hP.unique h1]
  by_contra h3
  have h4 := h2 i h3
  have h5 := hS.2
  rw [h6] at h5
  push_cast at h5
  omega

/-- The closure depends only on the class of the word in the free group. -/
lemma closureLink_deltaEquiv {m : ℕ} {l l' : List (Fin m × Bool)} (h : FreeGroup.mk l = FreeGroup.mk l') :
    DeltaEquiv (closureLink (toBraidWord l)) (closureLink (toBraidWord l')) := by
  obtain ⟨A, e, -, r⟩ := exists_reads_closureLink (toBraidWord l)
  rw [toLetter_toBraidWord] at r
  exact e.trans _ _ _ (reads_deltaEquiv r h)

/-- Every torus link `T(2, 2 k)`, also for `k = 0`, is the closure of a non-empty word. -/
lemma exists_nonempty_word (k : ℕ) (b : Bool) : ∃ w : BraidWord 2, endPerm w = 1 ∧ 0 < w.length ∧
    DeltaEquiv (closureLink (toBraidWord (twistWord (2 * k) b))) (closureLink w) := by
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · refine ⟨toBraidWord [(0, true), (0, false)], by decide, by decide, closureLink_deltaEquiv ?_⟩
    exact (Quot.sound (FreeGroup.Red.Step.cons_not (L := []) (x := (0 : Fin 1)) (b := true))).symm
  · exact ⟨_, by rw [endPerm_eq_inv, closurePerm_twistWord, inv_one],
      by rw [toBraidWord, List.length_map, twistWord, List.length_replicate]; omega, .refl _⟩

/-- **Reversing exactly one component of a closed pure braid on two strands gives the boundary of an annulus.** -/
theorem boundsAnnulus_revComps_pure {w : BraidWord 2} (hw : endPerm w = 1) (hl : 0 < w.length) (s : Fin (closureLink w).k → Prop)
    [DecidablePred s] {i j} (hi : s i) (hj : ¬ s j) : BoundsAnnulus ((closureLink w).revComps s) := by
  have h := antiparallelClosure_boundsAnnulus w hw hl
  have h2 : (closureLink w).k = 2 := h.1
  unfold antiparallelClosure at h
  rw [boundsAnnulus_revComps_iff h2] at h ⊢
  have h3 : repOf w ⟨0, by change 0 < (closureLink _).k; omega⟩ < repOf w ⟨1, by change 1 < (closureLink _).k; omega⟩ :=
    ((reps _).orderEmbOfFin rfl).strictMono (by rw [Fin.lt_def]; exact one_pos)
  have h4 : ∀ x y : Fin 2, x < y → (!decide (x = 1 ↔ y = 1)) = true := by decide
  rw [h4 _ _ h3] at h
  have h5 : ¬ (s ⟨0, by omega⟩ ↔ s ⟨1, by omega⟩) := by
    intro h5
    have h6 : ∀ i, s i ↔ s ⟨0, by omega⟩ := by
      rintro ⟨i, hi⟩
      rcases (by omega : i = 0 ∨ i = 1) with rfl | rfl
      exacts [Iff.rfl, h5.symm]
    exact hj ((h6 j).2 ((h6 i).1 hi))
  rwa [decide_eq_false h5]

/-- **Reversing one component of `T(2, 2 k)` gives the boundary of an annulus**, also for `k = 0`. -/
theorem boundsAnnulus_revComps_twist (k : ℕ) (b : Bool) (s : Fin (closureLink (toBraidWord (twistWord (2 * k) b))).k → Prop) [DecidablePred s]
    {i j} (hi : s i) (hj : ¬ s j) : BoundsAnnulus ((closureLink (toBraidWord (twistWord (2 * k) b))).revComps s) := by
  obtain ⟨w, h1, h2, h3⟩ := exists_nonempty_word k b
  obtain ⟨e, he⟩ := DeltaEquiv.exists_revComps h3
  have h4 := he s (fun j => s (e.symm j)) fun i => by change s (e.symm (e i)) ↔ s i; rw [e.symm_apply_apply]
  exact (boundsAnnulus_congr h4).2 (boundsAnnulus_revComps_pure h1 h2 _ (i := e i) (j := e j)
    (by rwa [e.symm_apply_apply]) (by rwa [e.symm_apply_apply]))

/-- **A power of the generator on two strands is a reversible link**: reversing all components gives the same link. -/
theorem revComps_true_twist (n : ℕ) (b : Bool) :
    DeltaEquiv ((closureLink (toBraidWord (twistWord n b))).revComps fun _ => True) (closureLink (toBraidWord (twistWord n b))) := by
  obtain ⟨A, e, -, r⟩ := exists_reads_closureLink (toBraidWord (twistWord n b))
  rw [toLetter_toBraidWord] at r
  obtain ⟨_, he⟩ := DeltaEquiv.exists_revComps e
  obtain ⟨N, h1, h2⟩ := r.exists_reverse
  rw [twistWord, List.reverse_replicate] at h2
  exact ((he _ (fun _ => True) fun _ => Iff.rfl).trans _ _ _ h1).trans _ _ _ (reads_deltaEquiv h2 rfl)

/-! ### Links of index two -/

/-- **A link of which some orientation bounds an annulus, with an unknotted component**: its Conway polynomial has degree at most `1`, or it
is that of `T(2, 2 k)` or of its mirror image. -/
theorem conway_of_boundsAnnulus {L M : PolygonalLink ℝ (Fin 3 → ℝ)} (t : Fin L.k → Prop) [DecidablePred t] (h : BoundsAnnulus (L.revComps t))
    {i : Fin L.k} (hM : M.dedges = (L.comp i).dedges) (hu : DeltaEquiv PL.unknot M) {P : ℤ[X]} (hP : HasConway.{0} ⟦L⟧ P) :
    (∀ i, 2 ≤ i → P.coeff i = 0) ∨ ∃ k, P = ∇₂ (2 * k) ∨ P = (∇₂ (2 * k)).comp (-X) := by
  obtain ⟨k, b, s, _, e⟩ := exists_twist_of_boundsAnnulus t h hM hu
  by_cases h1 : ∃ i j, s i ∧ ¬ s j
  · obtain ⟨i, j, hi, hj⟩ := h1
    exact .inl fun n hn => ((boundsAnnulus_congr e).2 (boundsAnnulus_revComps_twist k b s hi hj)).coeff_eq_zero hP hn
  · push_neg at h1
    have h2 : DeltaEquiv L (closureLink (toBraidWord (twistWord (2 * k) b))) := by
      refine e.trans _ _ _ ?_
      by_cases h3 : ∃ i, s i
      · obtain ⟨i, hi⟩ := h3
        refine .trans _ _ _ (deltaEquiv_of_dedges_eq ?_) (revComps_true_twist _ b)
        ext ⟨x, y⟩; rw [mem_dedges_revComps, mem_dedges_revComps]
        simp only [h1 i _ hi]
      · push_neg at h3
        refine deltaEquiv_of_dedges_eq ?_
        ext ⟨x, y⟩; rw [mem_dedges_revComps]
        simp only [h3, false_and, false_or, not_false_eq_true, true_and]
        exact edge_mem_comp.symm
    rw [show (⟦L⟧ : LinkClass) = _ from Quotient.sound h2] at hP
    have h4 := hP.unique (hasConway_twistWord (2 * k) b)
    exact .inr ⟨k, by cases b; exacts [.inr h4, .inl h4]⟩

/-- **A criterion for the index `2`.** Let a link with two components have an unknotted component. If its Conway polynomial has no term of
degree `1`, that is the linking number is zero, and has a term of degree at least `2`, then no orientation of the link bounds an annulus. -/
theorem annulusIndex_eq_two_of_conway {L M : PolygonalLink ℝ (Fin 3 → ℝ)} {i : Fin L.k} (hM : M.dedges = (L.comp i).dedges)
    (hu : DeltaEquiv PL.unknot M) {P : ℤ[X]} (hP : HasConway.{0} ⟦L⟧ P) (h1 : P.coeff 1 = 0) {n : ℕ} (hn : 2 ≤ n) (h2 : P.coeff n ≠ 0) :
    annulusIndex L = 2 := by
  refine annulusIndex_eq_two fun ε h => ?_
  obtain h | ⟨k, h⟩ := conway_of_boundsAnnulus _ h hM hu hP
  · exact h2 (h n hn)
  · have hk : k = 0 := by
      obtain rfl | rfl := h
      · rw [(coeff_conway_one k).1] at h1; exact_mod_cast h1
      · rw [show (-X : ℤ[X]) = C (-1) * X by simp, comp_C_mul_X_coeff, (coeff_conway_one k).1] at h1
        simpa using h1
    subst hk
    have h3 : ∇₂ (2 * 0) = 0 := rfl
    rw [h3, zero_comp, or_self] at h
    exact h2 (by rw [h, coeff_zero])

/-- The braid word `σ₁² σ₂⁻¹ σ₁ σ₂⁻¹` of the Whitehead link. -/
def whiteheadWord : BraidWord 3 := Band.words (bandsB 2 0)

/-- **The Whitehead link** has two components and the Conway polynomial `-z³`. -/
theorem hasConway_whitehead : components whiteheadWord = 2 ∧ HasConway.{0} ⟦closureLink whiteheadWord⟧ (-X ^ 3) := by
  obtain ⟨h1, h2, -⟩ := genus_twistB (r := 2) two_pos 0
  refine ⟨(closureLink_k_eq_components _).symm.trans h1, ?_⟩
  have e : ∇₂ 2 - X * conwayA 2 0 = -X ^ 3 := by
    simp only [conwayA, QOU.Observations.TorusLinkT2nConway.conway]; push_cast; ring
  rwa [e] at h2

/-- **The orientation-annulus index of the Whitehead link is `2`**: no orientation of it bounds an annulus. -/
theorem annulusIndex_whitehead : annulusIndex (closureLink whiteheadWord) = 2 := by
  obtain ⟨h1, h2⟩ := hasConway_whitehead
  obtain ⟨i, M, h3, h4⟩ := exists_unknot_comp _ h1
  refine annulusIndex_eq_two_of_conway h3 h4 h2 ?_ (n := 3) (by norm_num) ?_ <;> rw [coeff_neg, coeff_X_pow] <;> norm_num

/-- **The Whitehead link is not split.** -/
theorem not_isSplit_whitehead : ¬ IsSplit (closureLink whiteheadWord) := fun h =>
  absurd (h.conway_eq_zero hasConway_whitehead.2) (neg_ne_zero.2 (pow_ne_zero _ X_ne_zero))

/-! ### All three values -/

/-- The braid `σ₁^{2 k} σ₂` on three strands. -/
def stabTwist (k : ℕ) : BraidWord 3 := toBraidWord (List.replicate (2 * k) ((0 : Fin 2), true) ++ [(1, true)])

/-- Its closure is `T(2, 2 k)`. -/
theorem stabTwist_deltaEquiv (k : ℕ) : DeltaEquiv (closureLink (stabTwist k)) (closureLink (toBraidWord (twistWord (2 * k) true))) := by
  refine Quotient.exact (?_ : (⟦_⟧ : LinkClass) = ⟦_⟧)
  rw [stabTwist, ← braidLink_wordBraid, ← braidLink_wordBraid]
  have e : QOU.LinkCarrier.wordBraid (List.replicate (2 * k) ((0 : Fin 2), true) ++ [(1, true)]) =
      stab 1 (QOU.LinkCarrier.wordBraid (twistWord (2 * k) true)) * σlast 1 := by
    rw [QOU.LinkCarrier.wordBraid_append, wordBraid_twistWord, QOU.LinkCarrier.wordBraid, List.map_replicate, List.prod_replicate, map_pow]
    simp [QOU.LinkCarrier.wordBraid, QOU.LinkCarrier.letterBraid, σlast]
  have h := congrArg closureClass (Quot.sound (MarkovStep.stabPos 1 (QOU.LinkCarrier.wordBraid (twistWord (2 * k) true))) : close _ = close _)
  rw [e]; exact h

/-- **The index takes each of the values `0`, `1` and `2`** on the closed braids on three strands that have two components and are not split:
for the Hopf link, `T(2, 4)` and the Whitehead link. -/
theorem annulusIndex_values {v : ℕ} (hv : v ≤ 2) :
    ∃ w : BraidWord 3, components w = 2 ∧ ¬ IsSplit (closureLink w) ∧ annulusIndex (closureLink w) = v := by
  have twist : ∀ k, k ≠ 0 → components (stabTwist k) = 2 ∧ ¬ IsSplit (closureLink (stabTwist k)) ∧
      annulusIndex (closureLink (stabTwist k)) = if k = 1 then 0 else 1 := fun k hk => by
    have e := stabTwist_deltaEquiv k
    have h2 : (closureLink (toBraidWord (twistWord (2 * k) true))).k = 2 := (boundsAnnulus_antiparallel hk true).1
    have h3 : (closureLink (stabTwist k)).k = 2 := (DeltaEquiv.card_eq e).trans h2
    refine ⟨(closureLink_k_eq_components _).symm.trans h3, fun h => ?_, ?_⟩
    · have h4 := (h.of_deltaEquiv (.symm _ _ e)).conway_eq_zero (hasConway_twistWord (2 * k) true)
      have h5 := (coeff_conway_one k).1
      rw [show ∇₂ (2 * k) = 0 from h4, coeff_zero] at h5
      exact hk (by exact_mod_cast h5.symm)
    · exact IsTorusTwo.annulusIndex_eq ⟨true, fun _ => False, inferInstance, e.trans _ _ _ (deltaEquiv_of_dedges_eq (by
        ext ⟨x, y⟩; rw [mem_dedges_revComps]
        simp only [false_and, false_or, not_false_eq_true, true_and]
        exact edge_mem_comp))⟩ h3 hk
  interval_cases v
  · exact ⟨_, twist 1 one_ne_zero⟩
  · exact ⟨_, twist 2 two_ne_zero⟩
  · exact ⟨_, hasConway_whitehead.1, not_isSplit_whitehead, annulusIndex_whitehead⟩

/-- **The classification of two-component links with an unknotted component by the orientation-annulus index.**
1. For a non-split link with two components, one of them unknotted, the index is `0` exactly for the Hopf link, `1` exactly for `T(2, 2 k)` with
   `k ≥ 2`, and `2` for all other links.
2. This holds for every closed braid on three strands that has two components and is not split.
3. On these closed braids the index takes each of its three values. -/
theorem annulusIndex_classification :
    (∀ (L M : PolygonalLink ℝ (Fin 3 → ℝ)) (i : Fin L.k), ¬ IsSplit L → L.k = 2 → M.dedges = (L.comp i).dedges → DeltaEquiv PL.unknot M →
      (annulusIndex L = 0 ↔ IsTorusTwo L 1) ∧ (annulusIndex L = 1 ↔ ∃ k, 2 ≤ k ∧ IsTorusTwo L k) ∧
        (annulusIndex L = 2 ↔ ∀ k, k ≠ 0 → ¬ IsTorusTwo L k)) ∧
    (∀ w : BraidWord 3, components w = 2 → ¬ IsSplit (closureLink w) →
      (annulusIndex (closureLink w) = 0 ↔ IsTorusTwo (closureLink w) 1) ∧
        (annulusIndex (closureLink w) = 1 ↔ ∃ k, 2 ≤ k ∧ IsTorusTwo (closureLink w) k) ∧
        (annulusIndex (closureLink w) = 2 ↔ ∀ k, k ≠ 0 → ¬ IsTorusTwo (closureLink w) k)) ∧
    ∀ v ≤ 2, ∃ w : BraidWord 3, components w = 2 ∧ ¬ IsSplit (closureLink w) ∧ annulusIndex (closureLink w) = v :=
  ⟨fun _ _ _ hs hk hM hu => annulusIndex_iff hs hk hM hu, annulusIndex_threeBraid, fun _ => annulusIndex_values⟩

end QOU.MathlibExt.PL.GeomBraid

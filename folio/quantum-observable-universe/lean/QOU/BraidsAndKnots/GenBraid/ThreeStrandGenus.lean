/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.BandSurface
import QOU.BraidsAndKnots.GenBraid.GenusFormula
import QOU.BringsSurface.EmbeddabilityClosure

set_option autoImplicit false

/-!
# The genus of `4₁`, of `5₂`, and of two families on three strands

* `seifertGenus_eq_of_conway`: if a connected Seifert surface `S` of a link has `1 - χ(S)` equal to the exponent of a nonzero coefficient
  of the Conway polynomial, then `S` has the least genus.
* `genus_fiveTwoFamily`: the closure of `σ₀ᵏ σ₁ σ₀⁻¹ σ₁`, `k ≥ 1`, has `gcd(2, k)` components and genus `g` with `2 g + gcd(2, k) = k`. For
  `k = 3` this is `5₂`, and its genus is `1` (`genus_fiveTwo`). The surface has the bands `σ₀, …, σ₀, σ₀ σ₁ σ₀⁻¹, σ₁`.
* `genus_fourOneFamily`: the closure of `σ₀ᵏ σ₁⁻¹ σ₀ σ₁⁻¹`, `k ≥ 0`, has `gcd(2, k)` components and genus `g` with `2 g + gcd(2, k) = k + 2`.
  For `k = 1` this is the figure-eight knot, and its genus is `1` (`genus_fourOne`).

-- Ref: [seifert1935] H. Seifert, Über das Geschlecht von Knoten, Math. Ann. 110 (1935) 571–592.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.BraidKnot QOU.LinkCarrier QOU.Knot.BraidClosure Polynomial

/-- **A surface with `1 - χ` in the support of the Conway polynomial has the least genus.** -/
theorem seifertGenus_eq_of_conway {L L' : PolygonalLink ℝ (Fin 3 → ℝ)} (e : DeltaEquiv L L') {S : SeifertSurface L'} {g i : ℕ}
    (hS : S.Connected) (hχ : S.euler = 1 - i) {P : ℤ[X]} (hP : HasConway.{0} ⟦L⟧ P) (hi : P.coeff i ≠ 0) (hk : 0 < L.k)
    (hg : 2 * g + L.k = i + 1) : seifertGenus L = g := by
  have hg' : (2 * g + L.k : ℤ) = i + 1 := by exact_mod_cast hg
  have h : S.HasGenus g := ⟨hS, by rw [hχ, ← e.card_eq]; linarith⟩
  refine le_antisymm (seifertGenus_le e S h) ?_
  unfold seifertGenus
  refine le_csInf ⟨g, L', S, e, h⟩ ?_
  rintro g' ⟨M, S', e', hc, h'⟩
  have hkM : L.k = M.k := e'.card_eq
  obtain ⟨P', h0, -, hd⟩ := SeifertSurface.exists_conway.{0} hc (dedges_nonempty (hkM ▸ hk))
  have hc : (⟦L⟧ : LinkClass) = ⟦M⟧ := Quotient.sound e'
  obtain rfl := h0.unique (hc ▸ hP)
  have h1 := hd i hi
  rw [h', ← hkM] at h1
  have : (g : ℤ) ≤ g' := by linarith
  exact_mod_cast this

/-! ## Conway polynomials on three strands -/

section Conway

private lemma F_comm {A : Type*} (F : BraidClosure → A) {m : ℕ} (a b : Braid m) : F (close ⟨m, a * b⟩) = F (close ⟨m, b * a⟩) :=
  congrArg F (close_mul_comm a b)

/-- `σ₀ᵃ σ₁^{±1}` closes to the two-strand braid `σ₀ᵃ`. -/
private lemma F_stab {A : Type*} (F : BraidClosure → A) (b : Braid 1) (c : Braid 2) (h : c = stab 1 b) :
    F (close ⟨2, c * σ 1⟩) = F (close ⟨1, b⟩) ∧ F (close ⟨2, c * (σ 1)⁻¹⟩) = F (close ⟨1, b⟩) := by
  subst h
  exact ⟨congrArg F (Quot.sound (MarkovStep.stabPos 1 b)), congrArg F (Quot.sound (MarkovStep.stabNeg 1 b))⟩

private lemma F_conj {A : Type*} (F : BraidClosure → A) {m : ℕ} (g b : Braid m) : F (close ⟨m, g * b * g⁻¹⟩) = F (close ⟨m, b⟩) :=
  congrArg F (Quot.sound (MarkovStep.conj m g b))

variable {R : Type*} [CommRing R] {s : Rˣ} {F : BraidClosure → R}

private lemma F_unknot (hF : IsConway s F) : F (close ⟨1, (σ 0 : Braid 1)⟩) = 1 ∧ F (close ⟨1, (σ 0 : Braid 1)⁻¹⟩) = 1 := by
  have h1 := Quot.sound (MarkovStep.stabPos 0 1)
  have h2 := Quot.sound (MarkovStep.stabNeg 0 1)
  rw [_root_.map_one, one_mul] at h1 h2
  exact ⟨(congrArg F h1).trans hF.unknot, (congrArg F h2).trans hF.unknot⟩

private lemma F_one (hF : IsConway s F) : F (close ⟨1, (1 : Braid 1)⟩) = 0 := by
  have h := hF.stab 0 1
  rwa [_root_.map_one] at h

private lemma F_hopf (hF : IsConway s F) : F (close ⟨1, (σ 0 : Braid 1) * σ 0⟩) = (s : R) - ((s⁻¹ : Rˣ) : R) ∧
    F (close ⟨1, (σ 0 : Braid 1)⁻¹ * (σ 0)⁻¹⟩) = -((s : R) - ((s⁻¹ : Rˣ) : R)) := by
  have h1 := hF.skein 1 (σ 0) 1 0
  have h2 := hF.skein 1 1 (σ 0)⁻¹ 0
  rw [mul_one, mul_one, mul_one, mul_inv_cancel, F_one hF, (F_unknot hF).1] at h1
  simp only [one_mul] at h2
  rw [mul_inv_cancel, F_one hF, (F_unknot hF).2] at h2
  exact ⟨by linear_combination h1, by linear_combination -h2⟩

/-- Consequences of the braid relation. -/
private lemma braid_rel {G : Type*} [Group G] {a b : G} (h : a * b * a = b * a * b) :
    (a * b * a) * (b * a⁻¹ * b) * (a * b * a)⁻¹ = a * b⁻¹ * a ∧ (a * b * a) * (b⁻¹ * a * b⁻¹) * (a * b * a)⁻¹ = a⁻¹ * b * a⁻¹ ∧
      a * b * a⁻¹ = b⁻¹ * a * b ∧ a⁻¹ * b⁻¹ * a = b * a⁻¹ * b⁻¹ := by
  have k1 : MulAut.conj (a * b * a) b = a := by
    rw [MulAut.conj_apply, mul_inv_eq_iff_eq_mul]
    calc a * b * a * b = a * (b * a * b) := by simp only [mul_assoc]
      _ = a * (a * b * a) := by rw [h]
  have k2 : MulAut.conj (a * b * a) a = b := by
    rw [MulAut.conj_apply, mul_inv_eq_iff_eq_mul]
    calc a * b * a * a = b * a * b * a := by rw [h]
      _ = b * (a * b * a) := by simp only [mul_assoc]
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [← MulAut.conj_apply, map_mul, map_mul, map_inv, k1, k2]
  · rw [← MulAut.conj_apply, map_mul, map_mul, map_inv, k1, k2]
  · rw [mul_inv_eq_iff_eq_mul, mul_assoc, mul_assoc, eq_inv_mul_iff_mul_eq, ← mul_assoc, ← mul_assoc, ← h]
  · rw [eq_mul_inv_iff_mul_eq, ← mul_inv_rev, mul_assoc, inv_mul_eq_iff_eq_mul, ← mul_assoc, eq_mul_inv_iff_mul_eq, ← h]

private lemma aba : (σ 0 : Braid 2) * σ 1 * σ 0 = σ 1 * σ 0 * σ 1 := σ_braid 0 1 rfl

private lemma stab0 : stab 1 (σ 0) = (σ 0 : Braid 2) := stab_σ 1 0

/-- `σ₁ σ₀⁻¹ σ₁` closes to the Hopf link, `σ₀ σ₁ σ₀⁻¹ σ₁` to the unknot. -/
private lemma F_five (hF : IsConway s F) : F (close ⟨2, (σ 1 : Braid 2) * (σ 0)⁻¹ * σ 1⟩) = (s : R) - ((s⁻¹ : Rˣ) : R) ∧
    F (close ⟨2, (σ 0 : Braid 2) * (σ 1 * (σ 0)⁻¹ * σ 1)⟩) = 1 := by
  obtain ⟨h1, -, h3, -⟩ := braid_rel aba
  constructor
  · rw [← F_conj F (σ 0 * σ 1 * σ 0), h1, F_comm F _ (σ 0 : Braid 2), ← mul_assoc,
      (F_stab F (σ 0 * σ 0) (σ 0 * σ 0) (by rw [_root_.map_mul, stab0])).2, (F_hopf hF).1]
  · have e : (σ 0 : Braid 2) * (σ 1 * (σ 0)⁻¹ * σ 1) = (σ 1)⁻¹ * (σ 0 * σ 1 * σ 1) := by
      rw [← mul_assoc, ← mul_assoc, h3]; simp only [mul_assoc]
    rw [e, F_comm F (σ 1)⁻¹, mul_inv_cancel_right, (F_stab F (σ 0) (σ 0) stab0.symm).1, (F_unknot hF).1]

/-- `σ₁⁻¹ σ₀ σ₁⁻¹` closes to a Hopf link, `σ₀⁻¹ σ₁⁻¹ σ₀ σ₁⁻¹` to the unknot. -/
private lemma F_four (hF : IsConway s F) : F (close ⟨2, (σ 1 : Braid 2)⁻¹ * σ 0 * (σ 1)⁻¹⟩) = -((s : R) - ((s⁻¹ : Rˣ) : R)) ∧
    F (close ⟨2, (σ 0 : Braid 2)⁻¹ * ((σ 1)⁻¹ * σ 0 * (σ 1)⁻¹)⟩) = 1 := by
  obtain ⟨-, h2, -, h4⟩ := braid_rel aba
  constructor
  · rw [← F_conj F (σ 0 * σ 1 * σ 0), h2, F_comm F _ (σ 0 : Braid 2)⁻¹, ← mul_assoc,
      (F_stab F ((σ 0)⁻¹ * (σ 0)⁻¹) ((σ 0)⁻¹ * (σ 0)⁻¹) (by rw [_root_.map_mul, _root_.map_inv, stab0])).1, (F_hopf hF).2]
  · have e : (σ 0 : Braid 2)⁻¹ * ((σ 1)⁻¹ * σ 0 * (σ 1)⁻¹) = σ 1 * ((σ 0)⁻¹ * (σ 1)⁻¹ * (σ 1)⁻¹) := by
      rw [← mul_assoc, ← mul_assoc, h4]; simp only [mul_assoc]
    rw [e, F_comm F (σ 1), inv_mul_cancel_right, (F_stab F (σ 0)⁻¹ (σ 0)⁻¹ (by rw [_root_.map_inv, stab0])).2, (F_unknot hF).2]

end Conway

/-- The polynomials with `P (k + 2) = P k + z P (k + 1)`. -/
noncomputable def skeinSeq (p q : ℤ[X]) : ℕ → ℤ[X]
  | 0 => p
  | 1 => q
  | k + 2 => skeinSeq p q k + X * skeinSeq p q (k + 1)

lemma skeinSeq_succ_succ (p q : ℤ[X]) (k : ℕ) : skeinSeq p q (k + 2) = skeinSeq p q k + X * skeinSeq p q (k + 1) := by
  rw [skeinSeq]

/-- **The Conway polynomials of the closures of `σᵢᵏ β`** follow from those for `k = 0` and `k = 1`. -/
theorem hasConway_pow_mul.{u} {m : ℕ} (i : Fin m) (β : Braid m) {p q : ℤ[X]} (h0 : HasConway.{u} (braidLink m β) p)
    (h1 : HasConway.{u} (braidLink m (σ i * β)) q) (k : ℕ) : HasConway.{u} (braidLink m (σ i ^ k * β)) (skeinSeq p q k) := by
  intro R _ s F hF
  have H0 := h0 R s F hF
  have H1 := h1 R s F hF
  rw [classF_braidLink] at H0 H1 ⊢
  induction k using Nat.strong_induction_on with
  | _ k ih =>
  match k, ih with
  | 0, _ => rw [pow_zero, one_mul]; exact H0
  | 1, _ => rw [pow_one]; exact H1
  | k + 2, ih =>
    have h := hF.skein m (σ i ^ (k + 1)) β i
    rw [← pow_succ, pow_succ (σ i) k, mul_inv_cancel_right, ← pow_succ, ih k (by omega), ih (k + 1) (by omega)] at h
    rw [skeinSeq_succ_succ, eval₂_add, eval₂_mul, eval₂_X]
    linear_combination h

/-- The word `σ₀ᵏ σ₁ σ₀⁻¹ σ₁`. For `k = 3` its closure is `5₂`. -/
def fiveTwoWord (k : ℕ) : List (Fin 2 × Bool) := List.replicate k (0, true) ++ [(1, true), (0, false), (1, true)]

/-- The word `σ₀ᵏ σ₁⁻¹ σ₀ σ₁⁻¹`. For `k = 1` its closure is the figure-eight knot. -/
def fourOneWord (k : ℕ) : List (Fin 2 × Bool) := List.replicate k (0, true) ++ [(1, false), (0, true), (1, false)]

/-- **The Conway polynomials of the first family**: `z`, `1`, `2 z`, `1 + 2 z²`, … -/
theorem hasConway_fiveTwoWord.{u} (k : ℕ) :
    HasConway.{u} (braidLink 2 (QOU.LinkCarrier.wordBraid (fiveTwoWord k))) (skeinSeq X 1 k) := by
  have e : QOU.LinkCarrier.wordBraid (fiveTwoWord k) = σ 0 ^ k * (σ 1 * (σ 0)⁻¹ * σ 1) := by
    simp [fiveTwoWord, QOU.LinkCarrier.wordBraid, QOU.LinkCarrier.letterBraid, mul_assoc]
  rw [e]
  refine hasConway_pow_mul 0 _ (fun R _ s F hF => ?_) (fun R _ s F hF => ?_) k
  · rw [classF_braidLink, eval₂_X]; exact (F_five hF).1
  · rw [classF_braidLink, eval₂_one]; exact (F_five hF).2

/-- **The Conway polynomials of the second family**: `-z`, `1 - z²`, … -/
theorem hasConway_fourOneWord.{u} (k : ℕ) :
    HasConway.{u} (braidLink 2 (QOU.LinkCarrier.wordBraid (fourOneWord k))) (skeinSeq (-X) (1 - X ^ 2) k) := by
  have e : QOU.LinkCarrier.wordBraid (fourOneWord k) = σ 0 ^ k * ((σ 1)⁻¹ * σ 0 * (σ 1)⁻¹) := by
    simp [fourOneWord, QOU.LinkCarrier.wordBraid, QOU.LinkCarrier.letterBraid, mul_assoc]
  rw [e]
  refine hasConway_pow_mul 0 _ (fun R _ s F hF => ?_) (fun R _ s F hF => ?_) k
  · rw [classF_braidLink, eval₂_neg, eval₂_X]; exact (F_four hF).1
  · have h := hF.skein 2 1 ((σ 1)⁻¹ * σ 0 * (σ 1)⁻¹) 0
    rw [one_mul, one_mul, one_mul, (F_four hF).1, (F_four hF).2] at h
    rw [classF_braidLink, eval₂_sub, eval₂_one, eval₂_pow, eval₂_X]
    linear_combination h

lemma coeff_skeinSeq_five (k : ℕ) : (∀ i, 0 ≤ (skeinSeq X 1 k).coeff i) ∧ (skeinSeq X 1 (k + 1)).coeff k ≠ 0 := by
  have h0 : ∀ k i, 0 ≤ (skeinSeq X 1 k).coeff i := by
    intro k
    induction k using Nat.strong_induction_on with
    | _ k ih =>
    match k, ih with
    | 0, _ => intro i; rw [skeinSeq, coeff_X]; split_ifs <;> norm_num
    | 1, _ => intro i; rw [skeinSeq, coeff_one]; split_ifs <;> norm_num
    | k + 2, ih =>
      intro i
      rw [skeinSeq_succ_succ, coeff_add]
      refine add_nonneg (ih k (by omega) i) ?_
      cases i with
      | zero => rw [mul_coeff_zero, coeff_X_zero, zero_mul]
      | succ i => rw [coeff_X_mul]; exact ih (k + 1) (by omega) i
  refine ⟨h0 k, ne_of_gt ?_⟩
  induction k with
  | zero => simp [skeinSeq]
  | succ k ih =>
    rw [skeinSeq_succ_succ, coeff_add, coeff_X_mul]
    have := h0 k (k + 1); omega

lemma coeff_skeinSeq_four (k : ℕ) :
    (∀ i, k + 1 < i → (skeinSeq (-X) (1 - X ^ 2) k).coeff i = 0) ∧ (skeinSeq (-X) (1 - X ^ 2) k).coeff (k + 1) = -1 := by
  induction k using Nat.strong_induction_on with
  | _ k ih =>
  match k, ih with
  | 0, _ =>
    refine ⟨fun i hi => ?_, ?_⟩
    · rw [skeinSeq, coeff_neg, coeff_X, if_neg (by omega), neg_zero]
    · simp [skeinSeq]
  | 1, _ =>
    refine ⟨fun i hi => ?_, ?_⟩
    · rw [skeinSeq, coeff_sub, coeff_one, coeff_X_pow, if_neg (by omega), if_neg (by omega), sub_zero]
    · rw [skeinSeq, coeff_sub, coeff_one, coeff_X_pow]; norm_num
  | k + 2, ih =>
    obtain ⟨a1, -⟩ := ih k (by omega)
    obtain ⟨b1, b2⟩ := ih (k + 1) (by omega)
    refine ⟨fun i hi => ?_, ?_⟩
    · obtain ⟨i, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
      rw [skeinSeq_succ_succ, coeff_add, coeff_X_mul, a1 _ (by omega), b1 _ (by omega), add_zero]
    · rw [skeinSeq_succ_succ, coeff_add, coeff_X_mul, a1 _ (by omega), b2, zero_add]

/-! ## Components -/

private lemma components_twist (v : List (Fin 2 × Bool)) (h0 : components (toBraidWord v) = 2)
    (h1 : components (toBraidWord ((0, true) :: v)) = 1) (k : ℕ) :
    components (toBraidWord (List.replicate k (0, true) ++ v)) = Nat.gcd 2 k := by
  induction k using Nat.strong_induction_on with
  | _ k ih =>
  match k, ih with
  | 0, _ => exact h0
  | 1, _ => exact h1
  | k + 2, ih =>
    rw [Nat.gcd_add_self_right, ← ih k (by omega), components_eq_numCycles, components_eq_numCycles]
    congr 1
    show closurePerm (_ :: _ :: toBraidWord (List.replicate k (0, true) ++ v)) = _
    rw [closurePerm_cons, closurePerm_cons]
    exact Equiv.swap_mul_self_mul _ _ _

lemma components_fiveTwoWord (k : ℕ) : components (toBraidWord (fiveTwoWord k)) = Nat.gcd 2 k :=
  components_twist _ (by decide) (by decide) k

lemma components_fourOneWord (k : ℕ) : components (toBraidWord (fourOneWord k)) = Nat.gcd 2 k :=
  components_twist _ (by decide) (by decide) k

private lemma exists_genus (k : ℕ) (hk : 0 < k) : ∃ g, 2 * g + Nat.gcd 2 k = k := by
  rcases Nat.even_or_odd' k with ⟨j, rfl | rfl⟩
  · exact ⟨j - 1, by rw [Nat.gcd_mul_right_right]; omega⟩
  · exact ⟨j, by simp⟩

/-! ## The genera -/

/-- The bands `σ₀, …, σ₀, σ₀ σ₁ σ₀⁻¹, σ₁`. -/
def fiveTwoBands (j : ℕ) : List (Band 3) :=
  List.replicate j ⟨0, 0, by norm_num, true⟩ ++ [⟨0, 1, by norm_num, true⟩, ⟨1, 0, by norm_num, true⟩]

lemma words_fiveTwoBands (j : ℕ) : Band.words (fiveTwoBands j) = toBraidWord (fiveTwoWord (j + 1)) := by
  induction j with
  | zero => rfl
  | succ j ih =>
    have h : Band.words (fiveTwoBands (j + 1)) = Band.word ⟨0, 0, by norm_num, true⟩ ++ Band.words (fiveTwoBands j) := rfl
    rw [h, ih]; rfl

/-- **The genus of the closure of `σ₀ᵏ σ₁ σ₀⁻¹ σ₁`**, `k ≥ 1`, which has `gcd(2, k)` components. -/
theorem genus_fiveTwoFamily {k : ℕ} (hk : 0 < k) : (closureLink (toBraidWord (fiveTwoWord k))).k = Nat.gcd 2 k ∧
    2 * seifertGenus (closureLink (toBraidWord (fiveTwoWord k))) + Nat.gcd 2 k = k := by
  have hc : (closureLink (toBraidWord (fiveTwoWord k))).k = Nat.gcd 2 k := by rw [closureLink_k_eq_components, components_fiveTwoWord]
  refine ⟨hc, ?_⟩
  obtain ⟨g, hg⟩ := exists_genus k hk
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  have hP := hasConway_fiveTwoWord.{0} (j + 1)
  rw [braidLink_wordBraid] at hP
  have e := Band.closureLink_words (fiveTwoBands j)
  rw [words_fiveTwoBands] at e
  have conn : ∀ p : Fin 3, Relation.EqvGen (fun a b => ∃ β ∈ fiveTwoBands j, a = β.lo ∧ b = β.hi) p 2 := by
    intro p
    fin_cases p
    · exact .rel _ _ ⟨⟨0, 1, by norm_num, true⟩, by simp [fiveTwoBands], rfl, rfl⟩
    · exact .rel _ _ ⟨⟨1, 0, by norm_num, true⟩, by simp [fiveTwoBands], rfl, rfl⟩
    · exact .refl _
  rw [seifertGenus_eq_of_conway e (S := Band.surface (fiveTwoBands j)) (g := g) (i := j)
    (Band.surface_connected _ (by norm_num) fun p q => (conn p).trans _ _ _ ((conn q).symm _ _)) ?_ hP (coeff_skeinSeq_five j).2
    (by rw [hc]; exact Nat.gcd_pos_of_pos_left _ two_pos) (by rw [hc]; exact hg)]
  · exact hg
  · rw [Band.surface_euler, fiveTwoBands, List.length_append, List.length_replicate]; simp only [List.length_cons, List.length_nil]
    push_cast; ring

/-- **The genus of the closure of `σ₀ᵏ σ₁⁻¹ σ₀ σ₁⁻¹`**, which has `gcd(2, k)` components. -/
theorem genus_fourOneFamily (k : ℕ) : (closureLink (toBraidWord (fourOneWord k))).k = Nat.gcd 2 k ∧
    2 * seifertGenus (closureLink (toBraidWord (fourOneWord k))) + Nat.gcd 2 k = k + 2 := by
  have hc : (closureLink (toBraidWord (fourOneWord k))).k = Nat.gcd 2 k := by rw [closureLink_k_eq_components, components_fourOneWord]
  refine ⟨hc, ?_⟩
  obtain ⟨g, hg⟩ := exists_genus (k + 2) (by omega)
  rw [Nat.gcd_add_self_right] at hg
  have hP := hasConway_fourOneWord.{0} k
  rw [braidLink_wordBraid] at hP
  have hgen : ∀ i : Fin (3 - 1), ∃ c ∈ toBraidWord (fourOneWord k), c.gen = i := by
    intro i
    have e : toBraidWord (fourOneWord k) = toBraidWord (List.replicate k (0, true)) ++ toBraidWord [(1, false), (0, true), (1, false)] :=
      toBraidWord_append _ _
    rw [e]
    obtain ⟨c, h1, h2⟩ : ∃ c ∈ toBraidWord ([(1, false), (0, true), (1, false)] : List (Fin 2 × Bool)), c.gen = i := by
      revert i; decide
    exact ⟨c, List.mem_append_right _ h1, h2⟩
  rw [seifertGenus_eq_of_conway (.refl _) (S := braidSurface (toBraidWord (fourOneWord k))) (g := g) (i := k + 1)
    (braidSurface_connected _ (by norm_num) hgen) ?_ hP (by rw [(coeff_skeinSeq_four k).2]; norm_num)
    (by rw [hc]; exact Nat.gcd_pos_of_pos_left _ two_pos) (by rw [hc]; omega)]
  · exact hg
  · rw [braidSurface_euler, toBraidWord, List.length_map, fourOneWord, List.length_append, List.length_replicate]
    simp only [List.length_cons, List.length_nil]
    push_cast; ring

/-- **The knot `5₂` has genus `1`.** -/
theorem genus_fiveTwo : LinkClass.genus (threeType fiveTwo) = 1 := by
  have h := (genus_fiveTwoFamily (k := 3) (by norm_num)).2
  have e : threeType fiveTwo = ⟦closureLink (toBraidWord (fiveTwoWord 3))⟧ := braidLink_wordBraid _
  rw [e, LinkClass.genus_mk]
  have : Nat.gcd 2 3 = 1 := rfl
  omega

/-- **The figure-eight knot has genus `1`.** -/
theorem genus_fourOne : LinkClass.genus (threeType fourOne) = 1 := by
  have h := (genus_fourOneFamily 1).2
  have e : threeType fourOne = ⟦closureLink (toBraidWord (fourOneWord 1))⟧ := braidLink_wordBraid _
  rw [e, LinkClass.genus_mk]
  have : Nat.gcd 2 1 = 1 := rfl
  omega

/-- **The Conway polynomial of `5₂` is `1 + 2 z²`.** -/
theorem hasConway_fiveTwo.{u} : HasConway.{u} (threeType fiveTwo) (1 + 2 * X ^ 2) := by
  have h := hasConway_fiveTwoWord.{u} 3
  have e : skeinSeq X 1 3 = 1 + 2 * X ^ 2 := by simp only [skeinSeq]; ring
  rwa [e] at h

/-- **The Conway polynomial of the figure-eight knot is `1 - z²`.** -/
theorem hasConway_fourOne.{u} : HasConway.{u} (threeType fourOne) (1 - X ^ 2) := hasConway_fourOneWord.{u} 1

end QOU.MathlibExt.PL.GeomBraid

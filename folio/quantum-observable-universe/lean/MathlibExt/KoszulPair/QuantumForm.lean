import MathlibExt.KoszulPair.CubeChain
import MathlibExt.QuantumAffinePBW

/-!
# The volume form of quantum affine space, in every degree

Let `p a b` be units of a commutative ring `K`, for letters `a < b` among `k`. The form `quantumForm p` of degree `k`
is zero on a word with a repeated letter, and on a word without one it is the product of `-p b a` over the
inversions, the pairs `b < a` with `a` before `b` (`partialForm_ofFn`).
The following holds for every `k` and all units `p`, with no number inverted.

* `span_partials`, `partialBasis`: the partials of length `j` have the basis `partialForm p I`, `I` the sets of `j`
  letters.
* `ringEquiv`: the ring of the form is the quantum affine space `xₐ x_b = p a b x_b xₐ`, `a < b`.
* `formChain_exact`: the chain of the form is exact (one volume, N2).
* `formChain_continuum`: the parts grow like a power of the degree (continuum, N0).

For `p a b = q` this is the `q`-antisymmetric form, `-q` to the number of inversions (`quantumForm_ofFn`).
-/

set_option autoImplicit false

namespace MathlibExt.RegularRank

open TensorProduct Module Finset QuantumAffine

open Finsupp (single)

variable {K : Type*} [CommRing K] {k : ℕ} (p : Fin k → Fin k → Kˣ)

/-- The sign and weight to move the letter `a` to the front of the letters `I`. -/
def frontUnit (I : Finset (Fin k)) (a : Fin k) : Kˣ := ∏ b ∈ I with b < a, -p b a

/-- The form of the letters `I`: words that use each letter of `I` once. -/
def partialForm : Finset (Fin k) → List (Fin k) → K
  | I, [] => if I = ∅ then 1 else 0
  | I, a :: w => if a ∈ I then frontUnit p I a * partialForm (I.erase a) w else 0

/-- **The volume form** of quantum affine space. -/
def quantumForm : List (Fin k) → K := partialForm p univ

theorem del_partialForm_mem {I : Finset (Fin k)} {a : Fin k} (h : a ∈ I) :
    del a (partialForm p I) = (frontUnit p I a : K) • partialForm p (I.erase a) := by
  funext w; simp [del, partialForm, h]

theorem del_partialForm_notMem {I : Finset (Fin k)} {a : Fin k} (h : a ∉ I) : del a (partialForm p I) = 0 := by
  funext w; simp [del, partialForm, h]

/-- **The form in closed shape**: a product over the inversions. -/
theorem partialForm_ofFn {n : ℕ} (v : Fin n → Fin k) (I : Finset (Fin k)) : partialForm p I (List.ofFn v) =
    if Function.Injective v ∧ univ.image v = I then
      ∏ s, ∏ t, if s < t ∧ v t < v s then -(p (v t) (v s) : K) else 1 else 0 := by
  induction n generalizing I with
  | zero => simp [partialForm, Function.injective_of_subsingleton, eq_comm]
  | succ n ih =>
    have him : univ.image v = insert (v 0) (univ.image fun i => v (Fin.succ i)) := by
      ext b; simp [Fin.exists_fin_succ, eq_comm]
    have hinj : Function.Injective v ↔ v 0 ∉ univ.image (fun i => v (Fin.succ i)) ∧
        Function.Injective fun i => v (Fin.succ i) := by
      rw [← Fin.cons_self_tail v, Fin.cons_injective_iff]; simp [Fin.tail_def]
    rw [List.ofFn_succ, partialForm, ih]
    by_cases h : Function.Injective v ∧ univ.image v = I
    · obtain ⟨hv, rfl⟩ := h
      obtain ⟨h0, h1⟩ := hinj.1 hv
      have e : (univ.image v).erase (v 0) = univ.image fun i => v (Fin.succ i) := by rw [him, erase_insert h0]
      have f : (frontUnit p (univ.image v) (v 0) : K) =
          ∏ t : Fin n, if v t.succ < v 0 then -(p (v t.succ) (v 0) : K) else 1 := by
        rw [frontUnit, Units.coe_prod, him, filter_insert, ite_eq_right (lt_irrefl _), prod_filter,
          prod_image fun a _ b _ hab => h1 hab]
        rfl
      rw [ite_eq_left (mem_image_of_mem v (mem_univ 0)), ite_eq_left ⟨h1, e.symm⟩, ite_eq_left ⟨hv, rfl⟩, f,
        Fin.prod_univ_succ]
      simp [Fin.prod_univ_succ]
    · rw [ite_eq_right h]
      by_cases ha : v 0 ∈ I
      · rw [ite_eq_left ha, ite_eq_right fun hc => h ?_, mul_zero]
        refine ⟨hinj.2 ⟨by rw [hc.2]; exact notMem_erase _ _, hc.1⟩, ?_⟩
        rw [him, hc.2, insert_erase ha]
      · rw [ite_eq_right ha]

/-- For one weight `q`, the form is `-q` to the number of inversions on permutations, and zero on other words. -/
theorem quantumForm_ofFn (q : Kˣ) (v : Fin k → Fin k) : quantumForm (fun _ _ => q) (List.ofFn v) =
    if Function.Injective v then
      (-(q : K)) ^ (univ.filter fun s : Fin k × Fin k => s.1 < s.2 ∧ v s.2 < v s.1).card else 0 := by
  rw [quantumForm, partialForm_ofFn]
  by_cases h : Function.Injective v
  · rw [ite_eq_left ⟨h, image_univ_of_surjective (Finite.surjective_of_injective h)⟩, ite_eq_left h,
      ← prod_const, prod_filter, Fintype.prod_prod_type]
  · rw [ite_eq_right fun hc => h hc.1, ite_eq_right h]

/-- The form is carried along by a map of rings. -/
theorem map_partialForm {K' : Type*} [CommRing K'] (f : K →+* K') (I : Finset (Fin k)) (w : List (Fin k)) :
    partialForm (fun a b => Units.map (f : K →* K') (p a b)) I w = f (partialForm p I w) := by
  induction w generalizing I with
  | nil => simp only [partialForm]; split_ifs <;> simp
  | cons a w ih =>
    simp only [partialForm]
    split_ifs
    · rw [ih, map_mul]; congr 1; simp [frontUnit, Units.coe_prod, map_prod]
    · rw [map_zero]

/-! ### The partials -/

/-- A partial of a form is zero, or a unit times the form of the remaining letters. -/
theorem partial_eq (v : List (Fin k)) (I : Finset (Fin k)) : (fun w => partialForm p I (v ++ w)) = 0 ∨
    ∃ (J : Finset (Fin k)) (r : Kˣ), v.length + J.card = I.card ∧
      (fun w => partialForm p I (v ++ w)) = (r : K) • partialForm p J := by
  induction v generalizing I with
  | nil => exact Or.inr ⟨I, 1, by simp, by simp⟩
  | cons a v ih =>
    by_cases h : a ∈ I
    · have e : (fun w => partialForm p I (a :: v ++ w)) =
          (frontUnit p I a : K) • fun w => partialForm p (I.erase a) (v ++ w) := by
        funext w; simp [partialForm, h]
      rcases ih (I.erase a) with h0 | ⟨J, r, hJ, hr⟩
      · exact Or.inl (by rw [e, h0, smul_zero])
      · refine Or.inr ⟨J, frontUnit p I a * r, ?_, by rw [e, hr, smul_smul, Units.val_mul]⟩
        have := card_erase_add_one h
        rw [List.length_cons]; omega
    · exact Or.inl (by funext w; simp [partialForm, h])

/-- Every set of letters remains after some partial. -/
theorem exists_partial {I J : Finset (Fin k)} (h : J ⊆ I) : ∃ (v : List (Fin k)) (r : Kˣ),
    v.length + J.card = I.card ∧ (fun w => partialForm p I (v ++ w)) = (r : K) • partialForm p J := by
  induction I using Finset.strongInduction with
  | H I ih =>
    rcases h.eq_or_ssubset with rfl | hs
    · exact ⟨[], 1, by simp, by simp⟩
    · obtain ⟨a, ha, haJ⟩ := exists_of_ssubset hs
      obtain ⟨v, r, hv, hr⟩ := ih (I.erase a) (erase_ssubset ha) (subset_erase.2 ⟨h, haJ⟩)
      refine ⟨a :: v, frontUnit p I a * r, ?_, ?_⟩
      · have := card_erase_add_one ha
        rw [List.length_cons]; omega
      · rw [Units.val_mul, ← smul_smul, ← hr]
        funext w; simp [partialForm, ha]

theorem partialForm_mem {j : ℕ} (J : Letters k j) : partialForm p J.1 ∈ L (quantumForm p) k j := by
  obtain ⟨v, r, hv, hr⟩ := exists_partial p (subset_univ J.1)
  have h : (r : K) • partialForm p J.1 ∈ L (quantumForm p) k j :=
    Submodule.subset_span ⟨v, by rw [J.2, card_univ, Fintype.card_fin] at hv; exact hv, hr.symm⟩
  have := Submodule.smul_mem _ ((r⁻¹ : Kˣ) : K) h
  rwa [smul_smul, Units.inv_mul, one_smul] at this

/-- **The partials of length `j`** are spanned by the forms of `j` letters. -/
theorem span_partials (j : ℕ) :
    L (quantumForm p) k j = Submodule.span K (Set.range fun J : Letters k j => partialForm p J.1) := by
  apply le_antisymm
  · refine Submodule.span_le.2 ?_
    rintro _ ⟨v, hv, rfl⟩
    rcases partial_eq p v univ with h | ⟨J, r, hJ, hr⟩
    · change (fun w => partialForm p univ (v ++ w)) ∈ _
      rw [h]; exact Submodule.zero_mem _
    · change (fun w => partialForm p univ (v ++ w)) ∈ _
      rw [hr]
      rw [card_univ, Fintype.card_fin] at hJ
      exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨⟨J, by omega⟩, rfl⟩)
  · refine Submodule.span_le.2 ?_
    rintro _ ⟨J, rfl⟩
    exact partialForm_mem p J

/-- A word that sees only the letters `J`. -/
theorem exists_word (J : Finset (Fin k)) : ∃ (w : List (Fin k)) (r : Kˣ),
    partialForm p J w = r ∧ ∀ I, I ≠ J → partialForm p I w = 0 := by
  induction J using Finset.induction_on with
  | empty => exact ⟨[], 1, by simp [partialForm], fun I h => by simp [partialForm, h]⟩
  | insert a J ha ih =>
    obtain ⟨w, r, h1, h2⟩ := ih
    refine ⟨a :: w, frontUnit p (insert a J) a * r, by simp [partialForm, erase_insert ha, h1], fun I hI => ?_⟩
    by_cases h : a ∈ I
    · have : I.erase a ≠ J := fun e => hI (by rw [← e, insert_erase h])
      simp [partialForm, h, h2 _ this]
    · simp [partialForm, h]

theorem partialForm_linearIndependent : LinearIndependent K (partialForm p) := by
  rw [linearIndependent_iff']
  intro s g hg J hJ
  obtain ⟨w, r, h1, h2⟩ := exists_word p J
  have h := congrFun hg w
  rw [Finset.sum_apply, sum_eq_single_of_mem J hJ fun I _ hI => by simp [h2 I hI]] at h
  simpa [h1] using h

/-- **The basis of the partials of length `j`.** -/
noncomputable def partialBasis (j : ℕ) : Basis (Letters k j) K (L (quantumForm p) k j) :=
  (Basis.span ((partialForm_linearIndependent p).comp (fun J : Letters k j => J.1) Subtype.val_injective)).map
    (LinearEquiv.ofEq _ _ (span_partials p j).symm)

@[simp] theorem coe_partialBasis {j : ℕ} (J : Letters k j) :
    (partialBasis p j J : List (Fin k) → K) = partialForm p J.1 := by
  rw [partialBasis, Basis.map_apply, LinearEquiv.coe_ofEq_apply, Basis.span_apply]; rfl

theorem delL_partialBasis {j : ℕ} {J : Letters k (j + 1)} {a : Fin k} (h : a ∈ J.1) :
    delL (quantumForm p) k j a (partialBasis p (j + 1) J) =
      (frontUnit p J.1 a : K) • partialBasis p j ⟨J.1.erase a, by rw [card_erase_of_mem h, J.2]; rfl⟩ := by
  apply Subtype.ext
  rw [Submodule.coe_smul, coe_partialBasis]
  change del a (partialBasis p (j + 1) J : List (Fin k) → K) = _
  rw [coe_partialBasis, del_partialForm_mem p h]

theorem delL_partialBasis_notMem {j : ℕ} {J : Letters k (j + 1)} {a : Fin k} (h : a ∉ J.1) :
    delL (quantumForm p) k j a (partialBasis p (j + 1) J) = 0 := by
  apply Subtype.ext
  change del a (partialBasis p (j + 1) J : List (Fin k) → K) = _
  rw [coe_partialBasis, del_partialForm_notMem p h]; rfl

/-! ### The ring -/

theorem partialForm_pair {i j a b : Fin k} (h : i < j) : partialForm p {i, j} [a, b] =
    (if a = i ∧ b = j then 1 else 0) + if a = j ∧ b = i then -(p i j : K) else 0 := by
  have e1 : ({i, j} : Finset (Fin k)).erase i = {j} := by ext l; simp; grind
  have e2 : ({i, j} : Finset (Fin k)).erase j = {i} := by ext l; simp; grind
  have f1 : frontUnit p {i, j} i = 1 := by
    rw [frontUnit, filter_eq_empty_iff.2 fun x hx => ?_, prod_empty]
    rw [mem_insert, mem_singleton] at hx; rcases hx with rfl | rfl <;> omega
  have f2 : frontUnit p {i, j} j = -p i j := by
    have : ({i, j} : Finset (Fin k)).filter (· < j) = {i} := by ext l; simp; grind
    rw [frontUnit, this, prod_singleton]
  have f3 : ∀ l : Fin k, frontUnit p {l} l = 1 := fun l => by
    rw [frontUnit, filter_eq_empty_iff.2 fun x hx => by rw [mem_singleton.1 hx]; exact lt_irrefl _, prod_empty]
  have hij := h.ne
  by_cases ha : a = i
  · subst ha
    by_cases hb : b = j
    · subst hb; simp [partialForm, e1, f1, f3, hij]
    · simp [partialForm, e1, hb, hij]
  · by_cases ha' : a = j
    · subst ha'
      by_cases hb : b = i
      · subst hb; simp [partialForm, e2, f2, f3, hij.symm]
      · simp [partialForm, e2, hb, ha]
    · simp [partialForm, ha, ha']

/-- The law of a pair of letters. -/
theorem law_pair {A : Type*} [Ring A] [Algebra K A] (x : Fin k → A) {i j : Fin k} (h : i < j) :
    ∑ a, ∑ b, partialForm p {i, j} [a, b] • (x a * x b) = x i * x j - (p i j : K) • (x j * x i) := by
  simp only [partialForm_pair p h, add_smul, sum_add_distrib, ite_and, ite_smul, one_smul, zero_smul, sum_ite_eq',
    sum_ite_irrel, sum_const_zero, mem_univ, ite_true, neg_smul, sub_eq_add_neg]

/-- The ring of the form maps to the quantum affine space. -/
noncomputable def toPres : FormRing (quantumForm p) k →ₐ[K] Pres p :=
  RingQuot.liftAlgHom K ⟨FreeAlgebra.lift K (pgen p), by
    rintro _ _ ⟨h⟩
    rw [span_partials] at h
    rw [map_zero]
    induction h using Submodule.span_induction with
    | mem r hr =>
      obtain ⟨⟨J, hJ⟩, rfl⟩ := hr
      obtain ⟨i, j, hij, rfl⟩ := card_eq_two.1 hJ
      simp only [map_sum, map_smul, map_mul, FreeAlgebra.lift_ι_apply]
      rcases lt_or_gt_of_ne hij with h | h
      · rw [law_pair p _ h, pgen_rel p i j h, sub_self]
      · rw [pair_comm, law_pair p _ h, pgen_rel p j i h, sub_self]
    | zero => simp
    | add r s _ _ hr hs =>
      simp only [Pi.add_apply, add_smul, sum_add_distrib, map_add, hr, hs, add_zero]
    | smul c r _ hr =>
      simp only [Pi.smul_apply, smul_eq_mul, mul_smul, ← smul_sum, map_smul, hr, smul_zero]⟩

/-- The quantum affine space maps to the ring of the form. -/
noncomputable def ofPres : Pres p →ₐ[K] FormRing (quantumForm p) k :=
  RingQuot.liftAlgHom K ⟨FreeAlgebra.lift K (FormRing.letter (quantumForm p) k), by
    rintro _ _ ⟨i, j, h⟩
    have h1 := RingQuot.mkAlgHom_rel K (FormRel.law (partialForm_mem p ⟨{i, j}, card_pair h.ne⟩))
    simp only [map_sum, map_smul, map_mul, map_zero] at h1
    have h2 := law_pair p (FormRing.letter (quantumForm p) k) h
    rw [show (∑ a, ∑ b, partialForm p {i, j} [a, b] •
      (FormRing.letter (quantumForm p) k a * FormRing.letter (quantumForm p) k b)) = 0 from h1] at h2
    simpa using sub_eq_zero.1 h2.symm⟩

@[simp] theorem toPres_letter (a : Fin k) : toPres p (FormRing.letter (quantumForm p) k a) = pgen p a := by
  simp [toPres, FormRing.letter]

@[simp] theorem ofPres_pgen (a : Fin k) : ofPres p (pgen p a) = FormRing.letter (quantumForm p) k a := by
  simp [ofPres, pgen]

/-- **The ring of the volume form is the quantum affine space.** -/
noncomputable def ringEquiv : FormRing (quantumForm p) k ≃ₐ[K] Pres p :=
  AlgEquiv.ofAlgHom (toPres p) (ofPres p)
    (RingQuot.ringQuot_ext' K _ _ (FreeAlgebra.hom_ext (funext fun a => by
      change toPres p (ofPres p (pgen p a)) = pgen p a
      rw [ofPres_pgen, toPres_letter])))
    (RingQuot.ringQuot_ext' K _ _ (FreeAlgebra.hom_ext (funext fun a => by
      change ofPres p (toPres p (FormRing.letter (quantumForm p) k a)) = FormRing.letter (quantumForm p) k a
      rw [toPres_letter, ofPres_pgen])))

/-- The basis of ordered monomials. -/
noncomputable def ringBasis : Basis (Fin k →₀ ℕ) K (FormRing (quantumForm p) k) :=
  (basis (coeffs p)).map ((ringEquiv p).trans (presEquiv p)).symm.toLinearEquiv

theorem ringBasis_apply (m : Fin k →₀ ℕ) :
    ringBasis p m = ((ringEquiv p).trans (presEquiv p)).symm (basis (coeffs p) m) := rfl

theorem ringBasis_zero : ringBasis p 0 = 1 := by rw [ringBasis_apply, basis_zero, map_one]

theorem letter_eq (i : Fin k) :
    FormRing.letter (quantumForm p) k i = ((ringEquiv p).trans (presEquiv p)).symm (x (coeffs p) i) := by
  rw [AlgEquiv.eq_symm_apply]
  change toQA p (toPres p _) = _
  rw [toPres_letter, toQA_pgen]

/-- A monomial times a letter. -/
theorem ringBasis_mul (m : Fin k →₀ ℕ) (i : Fin k) : ringBasis p m * FormRing.letter (quantumForm p) k i =
    (chi (coeffs p) m (single i 1) : K) • ringBasis p (m + single i 1) := by
  rw [ringBasis_apply, letter_eq, ← map_mul, x, basis_mul, map_smul, ringBasis_apply]

theorem word_eq (w : List (Fin k)) : ∃ (m : Fin k →₀ ℕ) (r : Kˣ), m.degree = w.length ∧
    (w.map (FormRing.letter (quantumForm p) k)).prod = (r : K) • ringBasis p m := by
  induction w using List.reverseRecOn with
  | nil => exact ⟨0, 1, by simp, by simp [ringBasis_zero]⟩
  | append_singleton w a ih =>
    obtain ⟨m, r, hm, hr⟩ := ih
    refine ⟨m + single a 1, r * chi (coeffs p) m (single a 1), by simp [hm], ?_⟩
    rw [List.map_append, List.prod_append, hr, List.map_singleton, List.prod_singleton, smul_mul_assoc,
      ringBasis_mul, smul_smul, Units.val_mul]

theorem ringBasis_mem (t : ℕ) : ∀ m : Fin k →₀ ℕ, m.degree = t →
    ringBasis p m ∈ part K (FormRing.letter (quantumForm p) k) t := by
  induction t with
  | zero =>
    intro m hm
    rw [(Finsupp.degree_eq_zero_iff _).1 hm, ringBasis_zero]
    exact Submodule.subset_span ⟨[], rfl, rfl⟩
  | succ t ih =>
    intro m hm
    have : m ≠ 0 := by rintro rfl; simp at hm
    obtain ⟨i, hi⟩ := Finsupp.support_nonempty_iff.2 this
    have hle : single i 1 ≤ m := by
      rw [Finsupp.single_le_iff]; exact Nat.one_le_iff_ne_zero.2 (Finsupp.mem_support_iff.1 hi)
    have hs := tsub_add_cancel_of_le hle
    have hd : (m - single i 1).degree = t := by
      have := congrArg Finsupp.degree hs
      rw [map_add, Finsupp.degree_single, hm] at this
      omega
    have h1 := mul_letter_mem _ (ih _ hd) i
    rw [ringBasis_mul, hs] at h1
    have := Submodule.smul_mem _ (((chi (coeffs p) (m - single i 1) (single i 1))⁻¹ : Kˣ) : K) h1
    rwa [smul_smul, Units.inv_mul, one_smul] at this

/-- The part of degree `t` is spanned by the monomials of degree `t`. -/
theorem span_part (t : ℕ) : part K (FormRing.letter (quantumForm p) k) t =
    Submodule.span K (Set.range fun m : Expo k t => ringBasis p m.1) := by
  apply le_antisymm
  · refine Submodule.span_le.2 ?_
    rintro _ ⟨w, hw, rfl⟩
    obtain ⟨m, r, hm, hr⟩ := word_eq p w
    rw [hr]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨⟨m, hm.trans hw⟩, rfl⟩)
  · refine Submodule.span_le.2 ?_
    rintro _ ⟨m, rfl⟩
    exact ringBasis_mem p t m.1 m.2

/-- **The basis of the part of degree `t`.** -/
noncomputable def partBasis (t : ℕ) : Basis (Expo k t) K (part K (FormRing.letter (quantumForm p) k) t) :=
  (Basis.span ((ringBasis p).linearIndependent.comp (fun m : Expo k t => m.1) Subtype.val_injective)).map
    (LinearEquiv.ofEq _ _ (span_part p t).symm)

@[simp] theorem coe_partBasis {t : ℕ} (m : Expo k t) :
    (partBasis p t m : FormRing (quantumForm p) k) = ringBasis p m.1 := by
  rw [partBasis, Basis.map_apply, LinearEquiv.coe_ofEq_apply, Basis.span_apply]; rfl

theorem mulLetter_partBasis {t : ℕ} (m : Expo k t) (i : Fin k) :
    mulLetter (FormRing.letter (quantumForm p) k) t i (partBasis p t m) = (chi (coeffs p) m.1 (single i 1) : K) •
      partBasis p (t + 1) ⟨m.1 + single i 1, by rw [map_add, m.2, Finsupp.degree_single]⟩ := by
  apply Subtype.ext
  rw [coe_mulLetter, coe_partBasis, ringBasis_mul, Submodule.coe_smul, coe_partBasis]

/-! ### The chain -/

/-- The coefficients of the chain in the monomials. -/
noncomputable def chainUnit (m : Fin k →₀ ℕ) (I : Finset (Fin k)) (i : Fin k) : Kˣ :=
  chi (coeffs p) m (single i 1) * frontUnit p I i

theorem frontUnit_erase_of_le {I : Finset (Fin k)} {i l : Fin k} (h : i ≤ l) :
    frontUnit p (I.erase l) i = frontUnit p I i := by
  unfold frontUnit
  congr 1; ext b; simp only [mem_filter, mem_erase]
  exact ⟨fun hb => ⟨hb.1.2, hb.2⟩, fun hb => ⟨⟨(hb.2.trans_le h).ne, hb.1⟩, hb.2⟩⟩

theorem frontUnit_erase_of_lt {I : Finset (Fin k)} {i l : Fin k} (h : i < l) (hi : i ∈ I) :
    frontUnit p I l = -p i l * frontUnit p (I.erase i) l := by
  unfold frontUnit
  have : ({b ∈ I | b < l} : Finset (Fin k)) = insert i {b ∈ I.erase i | b < l} := by
    ext b; simp only [mem_filter, mem_insert, mem_erase]; grind
  rw [this, prod_insert (by simp)]

/-- The two orders of moving two letters cancel. -/
theorem cancels : Cancels (chainUnit p) := by
  have key : ∀ (m : Fin k →₀ ℕ) (I : Finset (Fin k)) (i l : Fin k), i ∈ I → i < l →
      (chainUnit p m I i : K) * chainUnit p (m + single i 1) (I.erase i) l +
        chainUnit p m I l * chainUnit p (m + single l 1) (I.erase l) i = 0 := by
    intro m I i l hi h
    simp only [chainUnit, chi_add_left, chi_single_single, frontUnit_erase_of_le p h.le,
      frontUnit_erase_of_lt p h hi, coeffs, h, not_lt.2 h.le, ite_true, ite_false, Units.val_mul, Units.val_neg,
      Units.val_one]
    ring
  intro m I i l hi hl hil
  rcases lt_or_gt_of_ne hil with h | h
  · exact key m I i l hi h
  · rw [add_comm]; exact key m I l i hl h

/-- The map of the chain on monomials, for a map `T` that reads off the monomials. -/
theorem chain_monomial {t j : ℕ}
    (T : part K (FormRing.letter (quantumForm p) k) (t + 1) ⊗[K] L (quantumForm p) k j →ₗ[K] Cube K k) (hT : ∀ n J, T (partBasis p (t + 1) n ⊗ₜ partialBasis p j J) = single (n.1, J.1) 1)
    (m : Expo k t) (I : Letters k (j + 1)) :
    T (∑ a, mulLetter (FormRing.letter (quantumForm p) k) t a (partBasis p t m) ⊗ₜ
      delL (quantumForm p) k j a (partialBasis p (j + 1) I)) = cubeD (chainUnit p) (single (m.1, I.1) 1) := by
  rw [map_sum, cubeD_single, ← sum_subset (subset_univ I.1) fun a _ ha => by
    rw [delL_partialBasis_notMem p ha, tmul_zero, map_zero]]
  refine sum_congr rfl fun a ha => ?_
  rw [delL_partialBasis p ha, mulLetter_partBasis, smul_tmul_smul, map_smul, hT, Finsupp.smul_single, smul_eq_mul,
    mul_one, chainUnit, Units.val_mul]

variable [Nontrivial K]

/-- **One volume (N2)**: the chain of the volume form is exact, in every degree and for all unit weights. -/
theorem formChain_exact : (formChain (quantumForm p) k).Exact k := by
  refine exact_of_monomial (X := formChain (quantumForm p) k) (bB := partBasis p) (bP := partialBasis p)
    (cancels p) fun t j m I => ?_
  refine (congrArg (toCube (X := formChain (quantumForm p) k) (partBasis p) (partialBasis p) (t + 1) j)
    (dL_tmul (FormRing.letter (quantumForm p) k) (quantumForm p) k t j _ _)).trans ?_
  exact chain_monomial p (toCube (X := formChain (quantumForm p) k) (partBasis p) (partialBasis p) (t + 1) j)
    (toCube_tmul (X := formChain (quantumForm p) k) (partBasis p) (partialBasis p)) m I

/-- **Continuum (N0)**: the part of degree `t` has at most `(t + 1) ^ k` independent elements. -/
theorem formChain_continuum : (formChain (quantumForm p) k).Continuum :=
  ⟨1, k, fun t => by
    rw [one_mul]
    exact (finrank_eq_nat_card_basis (partBasis p t)).trans_le (card_expo_le k t)⟩

end MathlibExt.RegularRank

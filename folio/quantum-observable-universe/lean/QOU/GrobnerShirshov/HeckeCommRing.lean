import UGB.GrobnerShirshov.QuotientModel
import UGB.GrobnerShirshov.AlgOps
import HeckeTemperleyLieb.HeckeGroebnerShirshovNormalWords

/-!
# The Hecke algebra of type A: its Gröbner–Shirshov basis over any commutative ring

Letters `0, …, m − 1` stand for the generators `σ_0, …, σ_{m−1}` of the Hecke algebra `H_{m+1}`
over a commutative ring `K`, with `σ² = (q − qi)σ + q·qi` for arbitrary `q, qi : K`. At `q·qi = 1`
this is `σ² = (q − q⁻¹)σ + 1`. Words are ordered by length and then lexicographically. The rules
are

* `quadRule a` : `σ_a σ_a → (q − qi) σ_a + q·qi`;
* `farRule a b` for `b + 1 < a` : `σ_a σ_b → σ_b σ_a`;
* `runRule x y r` for a descending run `x, y, r` : `σ_x σ_y σ_r σ_x → σ_y σ_x σ_y σ_r`.

With `r` empty the third rule is the Yang–Baxter relation.

## Results

* `completed_isGrobnerShirshovBasis`: the three families form a Gröbner–Shirshov basis, for every
  `m`, every commutative ring `K` and all `q, qi`. The Hecke algebra itself is the model: its
  normal words are a basis (`QOU.SchurWeyl.HeckeGS.gsBasis`), so no composition is examined.
* `defining_isGrobnerShirshovBasis_iff`: the quadratic, far-commutation and Yang–Baxter rules alone
  form a Gröbner–Shirshov basis exactly when `m ≤ 2`, over every nonzero commutative ring.
* `defining_normalFormBasis_iff`: the words irreducible for the defining rules are a basis of the
  algebra that these rules present exactly when `m ≤ 2`. For `m ≥ 3` they are linearly dependent
  (`defining_not_linearIndependent`), because `σ₁σ₂σ₁σ₀` and `σ₂σ₁σ₀σ₂` are both irreducible and
  equal in the algebra.

## References

- S.-J. Kang, I.-S. Lee, K.-H. Lee, H. Oh, *Hecke algebras, Specht modules and Gröbner–Shirshov
  bases*, J. Algebra 252 (2002), §4.
- L. A. Bokut, L.-S. Shiao, *Gröbner–Shirshov bases for Coxeter groups*, Comm. Algebra 29 (2001).
-/

namespace QOU.GrobnerShirshov.HeckeCommRing

open UGB.GrobnerShirshov UGB.GrobnerShirshov.NFBasis
open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeGS

variable {K : Type*} [CommRing K] (q qi : K) {m : ℕ}

/-! ## The rules and their leading terms -/

/-- Words ordered by length, then lexicographically. -/
noncomputable def wordOrder (m : ℕ) : AdmissibleOrder (Fin m) :=
  mkDegLexOrder Fin.val Fin.val_injective

/-- `σ_a σ_a − (q − qi) σ_a − q·qi`. -/
def quadRule (a : Fin m) : ReductionRule (Fin m) K where
  relation := AlgElement.ofTerms [([a, a], 1), ([a], -(q - qi)), ([], -(q * qi))]
  nonzero := AlgElement.ofTerms_support_nonempty (by simp)

/-- `σ_a σ_b − σ_b σ_a`. -/
def farRule (a b : Fin m) : ReductionRule (Fin m) K where
  relation := AlgElement.ofTerms [([a, b], 1), ([b, a], -1)]
  nonzero := AlgElement.ofTerms_support_nonempty (by simp)

/-- `σ_x σ_y σ_r σ_x − σ_y σ_x σ_y σ_r`. -/
def runRule (x y : Fin m) (r : List (Fin m)) : ReductionRule (Fin m) K where
  relation := AlgElement.ofTerms [(x :: y :: r ++ [x], 1), (y :: x :: y :: r, -1)]
  nonzero := AlgElement.ofTerms_support_nonempty (by simp)

theorem quadRule_lm (a : Fin m) : (quadRule q qi a).lm (wordOrder m) = [a, a] := by
  apply leadingMonomial_eq_of_max
  · simp [quadRule, AlgElement.ofTerms]
  · intro w hw hne
    simp only [quadRule, AlgElement.ofTerms, List.map_cons, List.map_nil, List.toFinset_cons,
      List.toFinset_nil, Finset.mem_insert, insert_empty_eq, Finset.mem_singleton] at hw
    rcases hw with rfl | rfl | rfl
    · exact absurd rfl hne
    · exact Or.inl (by simp)
    · exact Or.inl (by simp)

theorem farRule_lm {a b : Fin m} (h : (b : ℕ) + 1 < a) :
    (farRule a b : ReductionRule (Fin m) K).lm (wordOrder m) = [a, b] := by
  apply leadingMonomial_eq_of_max
  · simp [farRule, AlgElement.ofTerms]
  · intro w hw hne
    simp only [farRule, AlgElement.ofTerms, List.map_cons, List.map_nil, List.toFinset_cons,
      List.toFinset_nil, Finset.mem_insert, insert_empty_eq, Finset.mem_singleton] at hw
    rcases hw with rfl | rfl
    · exact absurd rfl hne
    · exact Or.inr ⟨by simp, List.Lex.rel (by omega)⟩

theorem runRule_lm {x y : Fin m} (r : List (Fin m)) (h : (x : ℕ) = y + 1) :
    (runRule x y r : ReductionRule (Fin m) K).lm (wordOrder m) = x :: y :: r ++ [x] := by
  apply leadingMonomial_eq_of_max
  · simp [runRule, AlgElement.ofTerms]
  · intro w hw hne
    simp only [runRule, AlgElement.ofTerms, List.map_cons, List.map_nil, List.toFinset_cons,
      List.toFinset_nil, Finset.mem_insert, insert_empty_eq, Finset.mem_singleton] at hw
    rcases hw with rfl | rfl
    · exact absurd rfl hne
    · exact Or.inr ⟨by simp, List.Lex.rel (by omega)⟩

theorem quadRule_lc (a : Fin m) : (quadRule q qi a).lc (wordOrder m) = 1 := by
  show (quadRule q qi a).relation.coeff ((quadRule q qi a).lm (wordOrder m)) = 1
  rw [quadRule_lm]
  simp [quadRule, AlgElement.ofTerms_coeff]

theorem farRule_lc {a b : Fin m} (h : (b : ℕ) + 1 < a) :
    (farRule a b : ReductionRule (Fin m) K).lc (wordOrder m) = 1 := by
  show (farRule a b : ReductionRule (Fin m) K).relation.coeff
    ((farRule a b : ReductionRule (Fin m) K).lm (wordOrder m)) = 1
  have hne : b ≠ a := by rintro rfl; omega
  rw [farRule_lm h]
  simp [farRule, AlgElement.ofTerms_coeff, hne]

theorem runRule_lc {x y : Fin m} (r : List (Fin m)) (h : (x : ℕ) = y + 1) :
    (runRule x y r : ReductionRule (Fin m) K).lc (wordOrder m) = 1 := by
  show (runRule x y r : ReductionRule (Fin m) K).relation.coeff
    ((runRule x y r : ReductionRule (Fin m) K).lm (wordOrder m)) = 1
  have hne : y ≠ x := by rintro rfl; omega
  rw [runRule_lm r h]
  simp [runRule, AlgElement.ofTerms_coeff, hne]

/-! ## The two rewriting systems -/

/-- The quadratic and far-commutation rules, and the run rules whose tail `r` satisfies `P`. -/
def system (hm : 0 < m) (P : List (Fin m) → Prop) : RewritingSystem (Fin m) K where
  rules := {R | (∃ a, R = quadRule q qi a) ∨ (∃ a b : Fin m, (b : ℕ) + 1 < a ∧ R = farRule a b) ∨
    ∃ (x y : Fin m) (r : List (Fin m)), ((x :: y :: r).map Fin.val).IsChain Step ∧ P r ∧
      R = runRule x y r}
  nonempty := ⟨quadRule q qi ⟨0, hm⟩, Or.inl ⟨_, rfl⟩⟩

/-- The completed system: every descending run gives a rule. -/
def completed (hm : 0 < m) : RewritingSystem (Fin m) K := system q qi hm fun _ => True

/-- The defining relations: only the runs of length two, which are the Yang–Baxter relations. -/
def defining (hm : 0 < m) : RewritingSystem (Fin m) K := system q qi hm fun r => r = []

theorem head_eq {x y : Fin m} {r : List (Fin m)}
    (h : ((x :: y :: r).map Fin.val).IsChain Step) : (x : ℕ) = y + 1 := by
  simp only [List.map_cons, List.isChain_cons_cons] at h
  exact h.1

variable {hm : 0 < m} {P : List (Fin m) → Prop}

/-- Every leading coefficient is `1`. -/
theorem system_lc : ∀ R ∈ (system q qi hm P).rules, IsUnit (R.lc (wordOrder m)) := by
  rintro R (⟨a, rfl⟩ | ⟨a, b, h, rfl⟩ | ⟨x, y, r, h, -, rfl⟩)
  · rw [quadRule_lc]; exact isUnit_one
  · rw [farRule_lc h]; exact isUnit_one
  · rw [runRule_lc r (head_eq h)]; exact isUnit_one

/-- The relations hold in the Hecke algebra. -/
theorem system_eval : ∀ R ∈ (system q qi hm P).rules,
    evalAlg (σ K q qi m) R.relation = 0 := by
  rintro R (⟨a, rfl⟩ | ⟨a, b, h, rfl⟩ | ⟨x, y, r, h, -, rfl⟩)
  · have e := rule_quadratic q qi a
    simp only [wordElt] at e
    rw [quadRule, evalAlg_ofTerms]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, one_smul,
      neg_smul, add_zero] at e ⊢
    rw [e]
    abel
  · have e := rule_far q qi a b h
    simp only [wordElt] at e
    rw [farRule, evalAlg_ofTerms]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, one_smul,
      neg_smul, add_zero] at e ⊢
    rw [e]
    abel
  · have hr : ∀ z ∈ r, (z : ℕ) < y := by
      intro z hz
      simp only [List.map_cons, List.isChain_cons_cons] at h
      exact lt_of_isChain_cons h.2 z (List.mem_map_of_mem hz)
    have e := rule_run q qi x y r (head_eq h) hr
    simp only [wordElt] at e
    rw [runRule, evalAlg_ofTerms]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, one_smul,
      neg_smul, add_zero, List.cons_append, List.prod_cons] at e ⊢
    rw [e, add_neg_cancel]

/-! ## Irreducible words -/

/-- A word irreducible for the system is normal, when every run that a word can contain as a
leading word has a tail allowed by `P`. -/
theorem isNormalWord_of_normalForm
    (hP : ∀ (x y : Fin m) (r : List (Fin m)), ((x :: y :: r).map Fin.val).IsChain Step → P r)
    {w : List (Fin m)} (hw : NormalFormMonomial (wordOrder m) (system q qi hm P) w) :
    IsNormalWord w := by
  intro u hu hlead
  obtain ⟨s, t, hst⟩ := hu
  obtain ⟨w₁, w₂, rfl, h₁, h₂⟩ := List.map_eq_append_iff.mp hst.symm
  obtain ⟨w₀, w₃, rfl, h₃, h₄⟩ := List.map_eq_append_iff.mp h₁
  have hinf : w₃ <:+: w₀ ++ w₃ ++ w₂ := ⟨w₀, w₂, rfl⟩
  rcases hlead with ⟨a, ha⟩ | ⟨a, b, ha, hab⟩ | ⟨x, v, hv, hv0, hc⟩
  · rw [ha] at h₄
    obtain ⟨a', l, rfl, ha', hl⟩ := List.map_eq_cons_iff.mp h₄
    obtain ⟨a'', l', rfl, ha'', hl'⟩ := List.map_eq_cons_iff.mp hl
    obtain rfl := List.map_eq_nil_iff.mp hl'
    obtain rfl : a' = a'' := Fin.ext (ha'.trans ha''.symm)
    exact hw _ (Or.inl ⟨a', rfl⟩) (by rw [quadRule_lm]; exact hinf)
  · rw [ha] at h₄
    obtain ⟨a', l, rfl, ha', hl⟩ := List.map_eq_cons_iff.mp h₄
    obtain ⟨b', l', rfl, hb', hl'⟩ := List.map_eq_cons_iff.mp hl
    obtain rfl := List.map_eq_nil_iff.mp hl'
    have hab' : (b' : ℕ) + 1 < a' := by omega
    exact hw _ (Or.inr (Or.inl ⟨a', b', hab', rfl⟩)) (by rw [farRule_lm hab']; exact hinf)
  · rw [hv] at h₄
    obtain ⟨w₄, w₅, rfl, h₅, h₆⟩ := List.map_eq_append_iff.mp h₄
    obtain ⟨x', l, rfl, hx', hl⟩ := List.map_eq_cons_iff.mp h₅
    obtain ⟨x'', l', rfl, hx'', hl'⟩ := List.map_eq_cons_iff.mp h₆
    obtain rfl := List.map_eq_nil_iff.mp hl'
    obtain rfl : x' = x'' := Fin.ext (hx'.trans hx''.symm)
    obtain ⟨y, r, rfl⟩ := List.exists_cons_of_ne_nil
      (show l ≠ [] by rintro rfl; exact hv0 hl.symm)
    have hc' : ((x' :: y :: r).map Fin.val).IsChain Step := by rw [h₅]; exact hc
    exact hw _ (Or.inr (Or.inr ⟨x', y, r, hc', hP x' y r hc', rfl⟩))
      (by rw [runRule_lm r (head_eq hc')]; exact hinf)

variable [DecidableEq K]

/-- If every descending run is allowed, the system is a Gröbner–Shirshov basis. -/
theorem system_isGrobnerShirshovBasis
    (hP : ∀ (x y : Fin m) (r : List (Fin m)), ((x :: y :: r).map Fin.val).IsChain Step → P r) :
    IsGrobnerShirshovBasis (Fin m) K (wordOrder m) (system q qi hm P) := by
  refine isGrobnerShirshovBasis_of_model (σ K q qi m) (system_lc q qi) (system_eval q qi) ?_
  let ι : {w // NormalFormMonomial (wordOrder m) (system q qi hm P) w} → NormalWord m :=
    fun i => ⟨i.1, isNormalWord_of_normalForm q qi hP i.2⟩
  have hι : Function.Injective ι := fun i j hij =>
    Subtype.ext (congrArg (fun z : NormalWord m => z.1) hij)
  have h := (gsBasis q qi m).linearIndependent.comp ι hι
  have e : (gsBasis q qi m) ∘ ι = fun i => (i.1.map (σ K q qi m)).prod :=
    funext fun i => gsBasis_apply q qi m (ι i)
  rwa [e] at h

/-- **The completed Hecke system is a Gröbner–Shirshov basis** for every number of generators,
over every commutative ring and for all parameters. -/
theorem completed_isGrobnerShirshovBasis (hm : 0 < m) :
    IsGrobnerShirshovBasis (Fin m) K (wordOrder m) (completed q qi hm) :=
  system_isGrobnerShirshovBasis q qi fun _ _ _ _ => trivial

/-- The irreducible words of the completed system are a basis of the algebra it presents. -/
theorem completed_normalFormBasis (hm : 0 < m) :
    NormalFormBasis (wordOrder m) (completed q qi hm) :=
  normalFormBasis_of_isGrobnerShirshovBasis (completed_isGrobnerShirshovBasis q qi hm)
    (system_lc q qi)

/-- Normal forms for the completed system are unique. -/
theorem completed_normalForm_unique (hm : 0 < m) {f n₁ n₂ : AlgElement (Fin m) K}
    (h₁ : ReducesToNF (wordOrder m) (completed q qi hm) f n₁)
    (h₂ : ReducesToNF (wordOrder m) (completed q qi hm) f n₂) : AlgElement.CoeffEq n₁ n₂ :=
  Diamond.reductionUnique _ _ (completed_isGrobnerShirshovBasis q qi hm) (system_lc q qi) f _ _
    h₁ h₂

/-- **Up to two generators the defining relations are already a Gröbner–Shirshov basis.** -/
theorem defining_isGrobnerShirshovBasis_of_le_two (hm : 0 < m) (h2 : m ≤ 2) :
    IsGrobnerShirshovBasis (Fin m) K (wordOrder m) (defining q qi hm) := by
  refine system_isGrobnerShirshovBasis q qi fun x y r h => ?_
  rcases r with _ | ⟨z, r⟩
  · rfl
  · simp only [List.map_cons, List.isChain_cons_cons, Step] at h
    have := x.isLt
    omega

/-! ## Three or more generators -/

/-- A rule `u → v` identifies `a u b` with `a v b` in the quotient. -/
theorem toQuot_eq {sys : RewritingSystem (Fin m) K} {R : ReductionRule (Fin m) K}
    (hR : R ∈ sys.rules) {u v : List (Fin m)}
    (e : R.relation = AlgElement.ofTerms [(u, 1), (v, -1)]) (a b : List (Fin m)) :
    toQuot sys (FreeAlg.mk (AlgElement.single (a ++ u ++ b) (1 : K))) =
      toQuot sys (FreeAlg.mk (AlgElement.single (a ++ v ++ b) (1 : K))) := by
  rw [← sub_eq_zero, ← map_sub, toQuot_eq_zero_iff]
  have h := mem_systemIdeal_of_context hR a b
  convert h using 1
  refine FreeAlg.ext fun w => ?_
  rw [coeff_sub, coeff_single_one, coeff_single_one, FreeAlg.coeff_mk, e,
    AlgElement.contextMul_ofTerms_pair_coeff]
  simp only [AlgElement.ofTerms_coeff, List.filter_cons, List.filter_nil, decide_eq_true_eq,
    eq_comm (a := w)]
  split_ifs <;> simp

omit [DecidableEq K] in
/-- The word `σ₁σ₂σ₁σ₀` and the word `σ₂σ₁σ₀σ₂` are irreducible for the defining rules. -/
theorem defining_irreducible (hm : 0 < m) {w : List (Fin m)}
    (hw : w.map Fin.val = [1, 2, 1, 0] ∨ w.map Fin.val = [2, 1, 0, 2]) :
    NormalFormMonomial (wordOrder m) (defining q qi hm) w := by
  have key : ∀ l : List ℕ, l <:+: w.map Fin.val →
      (l <:+: [1, 2, 1, 0] ∨ l <:+: [2, 1, 0, 2]) ∧ ∀ z ∈ l, z ≤ 2 := by
    intro l hl
    have hl' : l <:+: [1, 2, 1, 0] ∨ l <:+: [2, 1, 0, 2] := by
      rcases hw with h | h <;> rw [h] at hl
      · exact Or.inl hl
      · exact Or.inr hl
    refine ⟨hl', fun z hz => ?_⟩
    rcases hl' with h | h <;> have := h.subset hz <;> simp at this <;> omega
  rintro R (⟨a, rfl⟩ | ⟨a, b, h, rfl⟩ | ⟨x, y, r, h, rfl, rfl⟩) hinf
  · rw [quadRule_lm] at hinf
    obtain ⟨h₁, h₂⟩ := key _ (hinf.map Fin.val)
    simp only [List.map_cons, List.map_nil] at h₁ h₂
    have ha := h₂ a (by simp)
    generalize (a : ℕ) = a at h₁ ha
    interval_cases a <;> revert h₁ <;> decide
  · rw [farRule_lm h] at hinf
    obtain ⟨h₁, h₂⟩ := key _ (hinf.map Fin.val)
    simp only [List.map_cons, List.map_nil] at h₁ h₂
    have ha := h₂ a (by simp)
    generalize (a : ℕ) = a at h₁ ha h
    generalize (b : ℕ) = b at h₁ h
    obtain rfl : b = 0 := by omega
    obtain rfl : a = 2 := by omega
    revert h₁
    decide
  · have hxy := head_eq h
    rw [runRule_lm _ hxy] at hinf
    obtain ⟨h₁, h₂⟩ := key _ (hinf.map Fin.val)
    simp only [List.cons_append, List.nil_append, List.map_cons, List.map_nil, hxy] at h₁ h₂
    have ha := h₂ (y + 1) (by simp)
    generalize (y : ℕ) = y at h₁ ha
    have : y ≤ 1 := by omega
    interval_cases y <;> revert h₁ <;> decide

/-- **From three generators on, the irreducible words of the defining rules are linearly
dependent** in the algebra that the rules present, over every nonzero commutative ring. -/
theorem defining_not_linearIndependent [Nontrivial K] (h3 : 3 ≤ m) :
    ¬ LinearIndependent K (nfVec (ord := wordOrder m)
      (sys := defining q qi (Nat.lt_of_lt_of_le (Nat.succ_pos 2) h3))) := by
  intro h
  set s0 : Fin m := ⟨0, by omega⟩
  set s1 : Fin m := ⟨1, by omega⟩
  set s2 : Fin m := ⟨2, by omega⟩
  have hm : 0 < m := by omega
  have hyb : (runRule s2 s1 [] : ReductionRule (Fin m) K) ∈ (defining q qi hm).rules :=
    Or.inr (Or.inr ⟨s2, s1, [], by simp [Step, s1, s2], rfl, rfl⟩)
  have hfc : (farRule s2 s0 : ReductionRule (Fin m) K) ∈ (defining q qi hm).rules :=
    Or.inr (Or.inl ⟨s2, s0, by simp [s0, s2], rfl⟩)
  have e₁ := toQuot_eq hyb rfl [] [s0]
  have e₂ := toQuot_eq hfc rfl [s2, s1] []
  have h₁ := defining_irreducible q qi hm (w := [s1, s2, s1, s0]) (Or.inl rfl)
  have h₂ := defining_irreducible q qi hm (w := [s2, s1, s0, s2]) (Or.inr rfl)
  have hinj := h.injective (a₁ := ⟨_, h₁⟩) (a₂ := ⟨_, h₂⟩) (e₁.symm.trans e₂)
  have := congrArg (fun z => z.1.map Fin.val) hinj
  simp [s0, s1, s2] at this

/-- **The defining relations of `H_{m+1}` are a Gröbner–Shirshov basis exactly when `m ≤ 2`**,
over every nonzero commutative ring and for all parameters. -/
theorem defining_isGrobnerShirshovBasis_iff [Nontrivial K] (hm : 0 < m) :
    IsGrobnerShirshovBasis (Fin m) K (wordOrder m) (defining q qi hm) ↔ m ≤ 2 := by
  refine ⟨fun h => ?_, defining_isGrobnerShirshovBasis_of_le_two q qi hm⟩
  by_contra hc
  have h3 : 3 ≤ m := by omega
  have hli := ((compositionDiamond_tfae (system_lc q qi (hm := hm) (P := fun r => r = []))).out
    0 3 rfl rfl).mp h
  exact defining_not_linearIndependent q qi h3 hli

/-- **The irreducible words of the defining relations are a basis exactly when `m ≤ 2`.** -/
theorem defining_normalFormBasis_iff [Nontrivial K] (hm : 0 < m) :
    NormalFormBasis (wordOrder m) (defining q qi hm) ↔ m ≤ 2 :=
  (compositionDiamond (system_lc q qi)).symm.trans (defining_isGrobnerShirshovBasis_iff q qi hm)

end QOU.GrobnerShirshov.HeckeCommRing

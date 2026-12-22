import QOU.BraidsAndKnots.CupOneRelationBasis
import QOU.BraidsAndKnots.CupNormalWordEnum
import QOU.GrobnerShirshov.HomogeneousGrading

/-!
# The Hilbert identity of the cup algebra: an instance of `CupHilbert` at every rank

The vacuum ring is `A_E = k⟨x₁,…,xₙ⟩ / (Σ E_ij x_i x_j)`. Fix an admissible order on words in
which the cup relation has leading word `x_a x_b` with `a ≠ b` and unit coefficient `E_ab`
(hypotheses `hab`, `hu`, `hlead`). Dividing by `E_ab`, the relation becomes the single rewriting
rule `x_a x_b ↦ −E_ab⁻¹ Σ_{(i,j) ≠ (a,b)} E_ij x_i x_j` (`cupData`, with `relMA_eq` recording that
the rule's relation is `E_ab⁻¹` times the cup).

* One rule with `a ≠ b` has no self-overlap, so the words with no factor `a b` are a basis of the
  quotient (`CupOneRelationBasis.normalFormBasis_one`, the corpus diamond lemma).
* The rule is homogeneous of degree two, so the words of length `d` with no factor `a b` are a
  basis of the degree-`d` piece (`HomogeneousGrading.exists_degPart_basis`).
* Those words number `cnt d` (`CupNormalWordEnum.card_normalWords`), and `cnt` satisfies the
  recursion of `1/(1 − n t + t²)` (`CupNormalWordCount.cnt_cupHilbert`).

Hence `cupHilbert`: the graded ranks of the cup algebra satisfy `CupHilbert n`, over every
nontrivial commutative ring `k` with decidable equality. This discharges the named Koszulity
hypothesis `VacuumRingCupHilbert.CupHilbert` whenever the cup has an off-diagonal unit leading
term, which is a condition on the order of the generators, not on `n`.
-/

namespace QOU.BraidsAndKnots.CupAlgebraHilbertInstance

open UGB.GrobnerShirshov UGB.GrobnerShirshov.Diamond QOU.GrobnerShirshov.Quadratic
  QOU.GrobnerShirshov.HomogeneousGrading QOU.BraidsAndKnots.VacuumRingCupHilbert
  QOU.BraidsAndKnots.CupNormalWordEnum Finset

variable {n : ℕ} {k : Type*} [CommRing k] (ord : AdmissibleOrder (Fin n))
  (E : Fin n → Fin n → k) (a b : Fin n) (u : kˣ)

/-- The off-leading part of the cup, `Σ_{(i,j) ≠ (a,b)} E_ij x_i x_j`. -/
noncomputable def rest : MA (Fin n) k :=
  ∑ p ∈ (univ : Finset (Fin n × Fin n)).filter (· ≠ (a, b)), E p.1 p.2 • ofW [p.1, p.2]

/-- The cup `Σ E_ij x_i x_j`. -/
noncomputable def cup : MA (Fin n) k :=
  ∑ p : Fin n × Fin n, E p.1 p.2 • ofW [p.1, p.2]

theorem rest_apply (m : Monomial (Fin n)) :
    rest E a b (FreeMonoid.ofList m) =
      ∑ p ∈ (univ : Finset (Fin n × Fin n)).filter (· ≠ (a, b)),
        if [p.1, p.2] = m then E p.1 p.2 else 0 := by
  unfold rest
  show (∑ p ∈ (univ : Finset (Fin n × Fin n)).filter (· ≠ (a, b)),
      (E p.1 p.2 • ofW [p.1, p.2] : FreeMonoid (Fin n) →₀ k)) (FreeMonoid.ofList m) = _
  rw [Finsupp.finset_sum_apply]
  refine sum_congr rfl fun p _ => ?_
  rw [Finsupp.smul_apply, ofW_apply, smul_eq_mul, mul_ite, mul_one, mul_zero]

theorem rest_apply_eq_zero {m : Monomial (Fin n)} (hm : m.length ≠ 2) :
    rest E a b (FreeMonoid.ofList m) = 0 := by
  rw [rest_apply]
  refine sum_eq_zero fun p _ => if_neg fun h => hm (by rw [← h]; rfl)

theorem rest_apply_pair (i j : Fin n) :
    rest E a b (FreeMonoid.ofList [i, j]) = if (i, j) = (a, b) then 0 else E i j := by
  rw [rest_apply]
  have : ∀ p ∈ (univ : Finset (Fin n × Fin n)).filter (· ≠ (a, b)),
      (if [p.1, p.2] = [i, j] then E p.1 p.2 else 0) = if p = (i, j) then E i j else 0 := by
    intro p _
    by_cases h : p = (i, j)
    · subst h; simp
    · rw [if_neg h, if_neg]
      intro h'
      simp only [List.cons.injEq, and_true] at h'
      exact h (Prod.ext h'.1 h'.2)
  rw [sum_congr rfl this, sum_ite_eq']
  simp only [mem_filter, mem_univ, true_and]
  by_cases h : (i, j) = (a, b) <;> simp [h]

/-- The rule data: one pair `(a, b)`, right-hand side `−E_ab⁻¹ · rest`. -/
noncomputable def cupData
    (hlead : ∀ i j, E i j ≠ 0 → (i, j) ≠ (a, b) → ord.lt [i, j] [a, b]) :
    QuadData (Fin n) k ord where
  pairs := {(a, b)}
  pairs_ne := Set.singleton_nonempty _
  R _ _ := -((↑u⁻¹ : k) • rest E a b)
  R_lt := by
    intro p hp w hw
    rw [Set.mem_singleton_iff] at hp
    subst hp
    rw [Finsupp.mem_support_iff] at hw
    rw [← FreeMonoid.ofList_toList w] at hw
    set m := FreeMonoid.toList w
    have hw' : rest E a b (FreeMonoid.ofList m) ≠ 0 := by
      intro h; apply hw; simp [h]
    by_cases hl : m.length = 2
    · match m, hl, hw' with
      | [i, j], _, hw' =>
        rw [rest_apply_pair] at hw'
        split_ifs at hw' with hij
        · exact absurd rfl hw'
        · exact hlead i j hw' hij
    · exact absurd (rest_apply_eq_zero E a b hl) hw'

variable (hu : (u : k) = E a b)
  (hlead : ∀ i j, E i j ≠ 0 → (i, j) ≠ (a, b) → ord.lt [i, j] [a, b])

include hu in
/-- The rule's relation is `E_ab⁻¹` times the cup, so the quotient is the cup algebra. -/
theorem relMA_eq : (cupData ord E a b u hlead).relMA a b = (↑u⁻¹ : k) • cup E := by
  have hsplit : cup E = E a b • ofW [a, b] + rest E a b := by
    rw [cup, rest, Finset.filter_ne', ← Finset.add_sum_erase _ _ (mem_univ (a, b))]
  rw [QuadData.relMA, hsplit, smul_add, ← hu, smul_smul, Units.inv_mul, one_smul]
  show ofW [a, b] - -((↑u⁻¹ : k) • rest E a b) = _
  rw [sub_neg_eq_add]

variable [Nontrivial k]

theorem homogeneous : Homogeneous (cupData ord E a b u hlead).sys := by
  rintro r ⟨p, rfl⟩
  refine ⟨2, fun m hm => ?_⟩
  by_contra hl
  apply hm
  show (cupData ord E a b u hlead).relMA p.1.1 p.1.2 (FreeMonoid.ofList m) = 0
  obtain ⟨⟨x, y⟩, hp⟩ := p
  simp only [cupData, Set.mem_singleton_iff, Prod.mk.injEq] at hp
  obtain ⟨rfl, rfl⟩ := hp
  show ((ofW [x, y] : FreeMonoid (Fin n) →₀ k) - -((↑u⁻¹ : k) • rest E x y))
    (FreeMonoid.ofList m) = 0
  rw [Finsupp.sub_apply, Finsupp.neg_apply, Finsupp.smul_apply]
  rw [show (rest E x y : FreeMonoid (Fin n) →₀ k) (FreeMonoid.ofList m) = 0 from
    rest_apply_eq_zero E x y hl, smul_zero, neg_zero, sub_zero, ofW_apply]
  rw [if_neg]
  rintro rfl
  exact hl rfl

theorem normalFormMonomial_iff (m : Monomial (Fin n)) :
    NormalFormMonomial ord (cupData ord E a b u hlead).sys m ↔ ¬ [a, b] <:+: m := by
  rw [QuadData.normalFormMonomial_iff]
  simp [cupData]

variable [DecidableEq k]

/-- **The degree-`d` piece of the cup algebra has rank `cnt d`.** -/
theorem finrank_degPart (hab : a ≠ b) (d : ℕ) :
    (Module.finrank k (degPart (cupData ord E a b u hlead).sys d) : ℤ) =
      CupNormalWordCount.cnt a b d := by
  obtain ⟨B⟩ := exists_degPart_basis (homogeneous ord E a b u hlead)
    (CupOneRelationBasis.normalFormBasis_one (cupData ord E a b u hlead) hab rfl) d
  rw [Module.finrank_eq_nat_card_basis B, ← card_normalWords a b d]
  norm_cast
  rw [← Nat.card_eq_finsetCard]
  refine Nat.card_congr
    { toFun := fun m => ⟨m.val.val, (mem_normalWords a b d _).2
        ⟨m.prop, (normalFormMonomial_iff ord E a b u hlead _).1 m.val.prop⟩⟩
      invFun := fun l => ⟨⟨l.val, (normalFormMonomial_iff ord E a b u hlead _).2
        ((mem_normalWords a b d _).1 l.prop).2⟩, ((mem_normalWords a b d _).1 l.prop).1⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }

/-- **The Koszulity hypothesis holds**: the graded ranks of the cup algebra satisfy the
recursion of `1/(1 − n t + t²)`. -/
theorem cupHilbert (hab : a ≠ b) :
    CupHilbert (n : ℤ)
      (fun d => (Module.finrank k (degPart (cupData ord E a b u hlead).sys d) : ℤ)) := by
  have h : (fun d => (Module.finrank k (degPart (cupData ord E a b u hlead).sys d) : ℤ)) =
      CupNormalWordCount.cnt a b :=
    funext (finrank_degPart ord E a b u hlead hab)
  rw [h]
  exact CupNormalWordCount.cnt_cupHilbert a b hab

end QOU.BraidsAndKnots.CupAlgebraHilbertInstance

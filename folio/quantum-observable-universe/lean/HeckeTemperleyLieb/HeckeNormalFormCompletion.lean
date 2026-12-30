import Mathlib.Algebra.FreeAlgebra
import Mathlib.Tactic.NoncommRing
import QOU.GrobnerShirshov.HeckeBasisStatements

/-!
# Why the three defining rules of the Hecke normal form must be completed

Letters `0, …, m - 1` stand for the generators `σ₁, …, σₙ₋₁` with `n = m + 1`. The word `σ₃σ₂σ₃σ₁` is `[2, 1, 2, 0]`.
-/

namespace QOU.GrobnerShirshov.HeckeNormalFormCompletion

open UGB.GrobnerShirshov UGB.GrobnerShirshov.NFBasis
open QOU.SchurWeyl.HeckeGS QOU.GrobnerShirshov.HeckeCommRing

/-- The completed rule holds in every monoid whose elements satisfy the braid relations. -/
theorem run_identity {M : Type*} [Monoid M] {m : ℕ} (φ : Fin m → M)
    (far : ∀ a b : Fin m, (b : ℕ) + 1 < a → φ a * φ b = φ b * φ a)
    (braid : ∀ x y : Fin m, (x : ℕ) = y + 1 → φ x * φ y * φ x = φ y * φ x * φ y)
    {x y : Fin m} {r : List (Fin m)} (h : ((x :: y :: r).map Fin.val).IsChain Step) :
    ((x :: y :: r ++ [x]).map φ).prod = ((y :: x :: y :: r).map φ).prod := by
  have hxy : (x : ℕ) = y + 1 := head_eq h
  have hr : ∀ z ∈ r, (z : ℕ) < y := fun z hz => by
    have c : ((y : ℕ) :: r.map Fin.val).IsChain Step := by
      simp only [List.map_cons, List.isChain_cons_cons] at h; exact h.2
    exact lt_of_isChain_cons c z (List.mem_map_of_mem hz)
  have hc : (r.map φ).prod * φ x = φ x * (r.map φ).prod := by
    clear h
    induction r with
    | nil => simp
    | cons z r ih =>
      have hz := hr z (by simp)
      rw [List.map_cons, List.prod_cons, mul_assoc, ih fun w hw => hr w (by simp [hw]), ← mul_assoc, ← far x z (by omega), mul_assoc]
  simp only [List.cons_append, List.map_cons, List.map_append, List.prod_cons, List.prod_append, List.map_nil, List.prod_nil, mul_one]
  rw [hc]
  simp only [← mul_assoc]
  rw [braid x y hxy]

/-- The irreducible words of the completed system are the normal words. -/
theorem completed_irreducible_iff {K : Type*} [CommRing K] (s t : K) {m : ℕ} (hm : 0 < m) (w : List (Fin m)) :
    NormalFormMonomial (wordOrder m) (completed s t hm) w ↔ IsNormalWord w := by
  refine ⟨isNormalWord_of_normalForm s t fun _ _ _ _ => trivial, fun hw => ?_⟩
  rintro R (⟨a, rfl⟩ | ⟨a, b, h, rfl⟩ | ⟨x, y, r, h, -, rfl⟩) hinf
  · rw [quadRule_lm] at hinf
    exact hw _ (hinf.map Fin.val) (Or.inl ⟨a, rfl⟩)
  · rw [farRule_lm h] at hinf
    exact hw _ (hinf.map Fin.val) (Or.inr (Or.inl ⟨a, b, rfl, h⟩))
  · rw [runRule_lm r (head_eq h)] at hinf
    exact hw _ (hinf.map Fin.val) (Or.inr (Or.inr ⟨x, (y :: r).map Fin.val, by simp, by simp, h⟩))

/-- **Every item of the page.** `K` is a non-zero commutative ring, `σ² = sσ + t` with `s, t` arbitrary, and `n = m + 1`.

1. For `n ≥ 4` the Yang–Baxter rule for `(σ₂, σ₃)` and the far-commutation rule for `(σ₃, σ₁)` overlap in the word `σ₃σ₂σ₃σ₁`. They
   rewrite it to `σ₂σ₃σ₂σ₁` and to `σ₃σ₂σ₁σ₃`. Both words are irreducible for the three rules, they are different, and they have the same
   class in the algebra. So the normal form depends on the order of the rules. The difference of the two rewritings is the
   S-polynomial.
2. The three rules form a Gröbner–Shirshov basis exactly when `n ≤ 3`.
3. The completed rule is an identity of the braid relations alone, in every monoid. With an empty tail it is the Yang–Baxter rule.
   For `(i, j) = (3, 1)` it rewrites `σ₃σ₂σ₁σ₃` to `σ₂σ₃σ₂σ₁`, so `σ₃σ₂σ₁σ₃` is no longer irreducible, while `σ₂σ₃σ₂σ₁` is.
4. The completed system is a Gröbner–Shirshov basis for every `n ≥ 2`; every leading coefficient is a unit; normal forms are unique;
   the irreducible words are a basis of the algebra that the three rules present, and they correspond to the permutations of `n`
   letters by taking products of adjacent transpositions, so there are `n!` of them. -/
theorem normal_form_completion_every_item {K : Type*} [CommRing K] [Nontrivial K] [DecidableEq K] (s t : K) {m : ℕ} (hm : 0 < m) :
    (∀ a b c : Fin m, (a : ℕ) = 0 → (b : ℕ) = 1 → (c : ℕ) = 2 →
      ((runRule c b [] : ReductionRule (Fin m) K) ∈ (defining s t hm).rules ∧
        (runRule c b [] : ReductionRule (Fin m) K).lm (wordOrder m) ++ [a] = [c, b, c, a] ∧
        (farRule c a : ReductionRule (Fin m) K) ∈ (defining s t hm).rules ∧
        [c, b] ++ (farRule c a : ReductionRule (Fin m) K).lm (wordOrder m) = [c, b, c, a]) ∧
      (NormalFormMonomial (wordOrder m) (defining s t hm) [b, c, b, a] ∧
        NormalFormMonomial (wordOrder m) (defining s t hm) [c, b, a, c] ∧ [b, c, b, a] ≠ [c, b, a, c]) ∧
      toQuot (defining s t hm) (FreeAlg.mk (AlgElement.single [b, c, b, a] (1 : K))) =
        toQuot (defining s t hm) (FreeAlg.mk (AlgElement.single [c, b, a, c] (1 : K))) ∧
      (let x := FreeAlgebra.ι K (X := Fin m)
       x c * x b * (x c * x a - x a * x c) - (x c * x b * x c - x b * x c * x b) * x a = x b * x c * x b * x a - x c * x b * x a * x c) ∧
      ((runRule c b [a] : ReductionRule (Fin m) K) ∈ (completed s t hm).rules ∧
        (runRule c b [a] : ReductionRule (Fin m) K).lm (wordOrder m) = [c, b, a, c] ∧
        (runRule c b [a] : ReductionRule (Fin m) K).relation = AlgElement.ofTerms [([c, b, a, c], 1), ([b, c, b, a], -1)] ∧
        ¬ NormalFormMonomial (wordOrder m) (completed s t hm) [c, b, a, c] ∧
        NormalFormMonomial (wordOrder m) (completed s t hm) [b, c, b, a])) ∧
    (IsGrobnerShirshovBasis (Fin m) K (wordOrder m) (defining s t hm) ↔ m + 1 ≤ 3) ∧
    (∀ {M : Type*} [Monoid M] (φ : Fin m → M), (∀ a b : Fin m, (b : ℕ) + 1 < a → φ a * φ b = φ b * φ a) →
      (∀ x y : Fin m, (x : ℕ) = y + 1 → φ x * φ y * φ x = φ y * φ x * φ y) →
      ∀ (x y : Fin m) (r : List (Fin m)), ((x :: y :: r).map Fin.val).IsChain Step →
        ((x :: y :: r ++ [x]).map φ).prod = ((y :: x :: y :: r).map φ).prod) ∧
    (IsGrobnerShirshovBasis (Fin m) K (wordOrder m) (completed s t hm) ∧
      (∀ r ∈ (completed s t hm).rules, IsUnit (r.lc (wordOrder m))) ∧
      (∀ f n₁ n₂ : AlgElement (Fin m) K, ReducesToNF (wordOrder m) (completed s t hm) f n₁ →
        ReducesToNF (wordOrder m) (completed s t hm) f n₂ → AlgElement.CoeffEq n₁ n₂) ∧
      NormalFormBasis (wordOrder m) (completed s t hm) ∧
      (∀ {A : Type*} [Ring A] [Algebra K A] (φ : Fin m → A), (∀ r ∈ (completed s t hm).rules, evalAlg φ r.relation = 0) ↔
        ∀ r ∈ (defining s t hm).rules, evalAlg φ r.relation = 0) ∧
      Nat.card {w // NormalFormMonomial (wordOrder m) (completed s t hm) w} = (m + 1).factorial ∧
      ∃ e : {w // NormalFormMonomial (wordOrder m) (completed s t hm) w} ≃ Equiv.Perm (Fin (m + 1)),
        ∀ w, e w = (w.1.map QOU.SchurWeyl.HeckeCoset.adjT).prod) := by
  have B := hecke_groebner_shirshov_basis s t hm
  let e : {w // NormalFormMonomial (wordOrder m) (completed s t hm) w} ≃ NormalWord m :=
    Equiv.subtypeEquivRight fun w => completed_irreducible_iff s t hm w
  refine ⟨fun a b c ha hb hc => ?_, (B.2.2.1 inferInstance).1, fun φ h1 h2 x y r h => run_identity φ h1 h2 h,
    B.2.1.1, system_lc s t, B.2.1.2.1, B.2.1.2.2, fun φ => B.2.2.2 φ, (Nat.card_congr e).trans (card_normalWord m),
    e.trans (normalPermEquiv m), fun w => normalPermEquiv_apply m (e w)⟩
  have hbc : (c : ℕ) = b + 1 := by omega
  have hac : (a : ℕ) + 1 < c := by omega
  have r1 : (runRule c b [] : ReductionRule (Fin m) K) ∈ (defining s t hm).rules :=
    Or.inr (Or.inr ⟨c, b, [], by simp [Step, hbc], rfl, rfl⟩)
  have r2 : (farRule c a : ReductionRule (Fin m) K) ∈ (defining s t hm).rules := Or.inr (Or.inl ⟨c, a, hac, rfl⟩)
  have r3 : (runRule c b [a] : ReductionRule (Fin m) K) ∈ (completed s t hm).rules :=
    Or.inr (Or.inr ⟨c, b, [a], by simp [Step, ha, hb, hc], trivial, rfl⟩)
  have i1 := defining_irreducible s t hm (w := [b, c, b, a]) (Or.inl (by simp [ha, hb, hc]))
  have i2 := defining_irreducible s t hm (w := [c, b, a, c]) (Or.inr (by simp [ha, hb, hc]))
  have e₁ := toQuot_eq r1 rfl [] [a]
  have e₂ := toQuot_eq r2 rfl [c, b] []
  refine ⟨⟨r1, by rw [runRule_lm _ hbc]; rfl, r2, by rw [farRule_lm hac]; rfl⟩, ⟨i1, i2, fun h => ?_⟩, e₁.symm.trans e₂, ?_,
    r3, runRule_lm _ hbc, rfl, fun h => h _ r3 (by rw [runRule_lm _ hbc]; exact List.infix_rfl), ?_⟩
  · have := congrArg Fin.val (List.cons.inj h).1
    omega
  · intro x
    noncomm_ring
  · rw [completed_irreducible_iff]
    show IsNormal _
    simp only [List.map_cons, List.map_nil, ha, hb, hc]
    exact isNormal_append (A := [1]) (B := [2, 1, 0]) (m := 2) (isNormal_of_isChain (by simp)) (by simp) (by simp [Step]) (by simp)

end QOU.GrobnerShirshov.HeckeNormalFormCompletion

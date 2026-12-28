import HeckeTemperleyLieb.TLExceptionalModules
import HeckeTemperleyLieb.TLGenericCommAlgebra

/-!
# Commutative algebras in the Temperley–Lieb category, in two statements

* `commutative_algebras_away_from_roots` states every item of the page of that name.
* `exceptional_algebras_local_modules` states every item of the page of that name: the modules over the
  algebras of type `E₆` and `E₈`.

**Status:** no sorry; no axioms beyond Lean's standard three.
-/

namespace QOU.HeckeTemperleyLieb

open CategoryTheory MonoidalCategory MonObj _root_.MathlibExt SeparableAlgebra RibbonTrace
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open TLGlued TLGluedTensor TLGluedMonoidal TLGluedBraided TLPathPresheaf

/-- **Away from roots of unity there are no commutative separable algebras but the unit.** Let
`A^{4n} - 1` be invertible for every `n ≥ 1`. Then all quantum integers are invertible,
and the twist of `V_l` is the scalar `ι^{l²} A^{l (l + 2)}`.
(1) If the morphisms `𝟙 ⟶ B` are the multiples of the unit, without repetition, then the unit of `B`
is an isomorphism. (2) The same for `B = V₀ ⊕ ⨁ V_l^{n_l}`, and all `n_l` with `l ≠ 0` are zero.
(3) The general statement in a balanced linear category: the summands besides the unit have scalar
twists `t a` with `t a * t b - 1` invertible. -/
theorem commutative_algebras_away_from_roots :
    (∀ {K : Type*} [CommRing K] {δ ε : K} {T : MarkovTower δ ε} {hε : δ * ε = 1} {A ι : K}
        (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (hι : ι ^ 2 = -1),
        (∀ n, 1 ≤ n → IsUnit (A ^ (4 * n) - 1)) →
        letI := braidedCategory (T := T) (hε := hε) hA hδ hι
        letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
        (∀ n, IsUnit (qint δ (n + 1))) ∧
        (∀ {k : ℕ} (hU : ∀ j ≤ k, IsUnit (qint δ (j + 1))) (l : ℕ) (hl : l ≤ k),
          BalancedCategory.twist (obj T hε hU l (by omega)) =
            (ι ^ (l * l) * A ^ (l * (l + 2))) • 𝟙 (obj T hε hU l (by omega))) ∧
        (∀ (B : TLMonObj T hε) [MonObj B], Separable B →
          (Function.Bijective fun c : K => c • η[B]) → IsCommMonObj B → IsIso η[B]) ∧
        ∀ {k : ℕ} (hU : ∀ j ≤ k, IsUnit (qint δ (j + 1))) (B : TLMonObj T hε) [MonObj B],
          Separable B → ∀ {n : Fin (k + 1) → ℕ}, n 0 = 1 →
          IsSumOf (fun l : Fin (k + 1) => obj T hε hU l (by omega)) B n → IsCommMonObj B →
            IsIso η[B] ∧ (Nontrivial K → ∀ l, l ≠ 0 → n l = 0)) ∧
    ∀ {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C] [BalancedCategory C]
      {K : Type*} [CommRing K] [Preadditive C] [Linear K C] [MonoidalPreadditive C] [MonoidalLinear K C]
      {ι : Type*} [Fintype ι] {A : C} [MonObj A] [IsCommMonObj A], Separable A →
      ∀ {X : ι → C} {t : ι → K}, (∀ a, BalancedCategory.twist (X a) = t a • 𝟙 (X a)) →
        (∀ a b, IsUnit (t a * t b - 1)) → (∀ c d : 𝟙_ C ⟶ 𝟙_ C, c ≫ η[A] = d ≫ η[A] → c = d) →
        ∀ (e : A ⟶ 𝟙_ C) (i : ∀ a, X a ⟶ A) (r : ∀ a, A ⟶ X a),
          e ≫ η[A] + ∑ a, r a ≫ i a = 𝟙 A → IsIso η[A] :=
  ⟨fun hA hδ hι hg => ⟨isUnit_qint_generic hA hδ hg,
      fun hU l hl => twist_obj (hA := hA) (hδ := hδ) (hι := hι) hU l hl, fun B _ hB hc => isIso_one_generic hA hδ hι hg B hB hc,
      fun hU B _ hB _ hn hs => isIso_one_of_isSumOf hA hδ hι hg hU B hB hn hs⟩,
    fun hA _ _ ht hu hc e i r => TwistedCommAlgebra.isIso_one hA ht hu hc e i r⟩

variable {K : Type*} [CommRing K] {δ ε : K}

/-- **The modules over the exceptional algebras.** At level `10` there is a commutative separable algebra
on `V₀ ⊕ V₆` with one module for every vertex of `E₆`; the local ones belong to the three ends and are
`V₀ ⊕ V₆`, `V₄ ⊕ V₁₀` and `V₃ ⊕ V₇`. At level `28` there is one on `V₀ ⊕ V₁₀ ⊕ V₁₈ ⊕ V₂₈` with one module
for every vertex of `E₈`; the local ones are the algebra and `V₆ ⊕ V₁₂ ⊕ V₁₆ ⊕ V₂₂`. `IsModuleList` says
that these modules are pairwise without morphisms, have only scalar endomorphisms, give all modules as
summands of finite sums, and that the named ones give all local modules in the same way. -/
theorem exceptional_algebras_local_modules (T : MarkovTower δ ε) (hε : δ * ε = 1) {q ι : K}
    (hq : IsUnit q) (hδ : δ = q ^ 2 + Ring.inverse q ^ 2) (hι : ι ^ 2 = -1) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    (∀ hg : ∀ j ≤ 10, IsUnit (qint δ (j + 1)), qint δ (10 + 2) = 0 → (-q ^ 2) ^ (10 + 2) = -1 →
      IsUnit (2 * (((10 : ℕ) : K) + 2)) →
      ∃ (B : TLMonObj T hε) (_ : MonObj B) (M : Fin 6 → Mod_ (TLMonObj T hε) B),
        IsSumOf (fun l : Fin (10 + 1) => obj T hε hg l (by omega)) B
          (fun l => if (l : ℕ) = 0 ∨ (l : ℕ) = 6 then 1 else 0) ∧
        IsCommMonObj B ∧ Separable B ∧ Nonempty (M 0 ≅ Mod_.regular B) ∧
        IsSumOf (fun l : Fin (10 + 1) => obj T hε hg l (by omega)) (M 4).X
          (fun l => if (l : ℕ) = 4 ∨ (l : ℕ) = 10 then 1 else 0) ∧
        IsSumOf (fun l : Fin (10 + 1) => obj T hε hg l (by omega)) (M 5).X
          (fun l => if (l : ℕ) = 3 ∨ (l : ℕ) = 7 then 1 else 0) ∧
        IsModuleList K M fun c => c = 0 ∨ c = 4 ∨ c = 5) ∧
    ∀ hg : ∀ j ≤ 28, IsUnit (qint δ (j + 1)), qint δ (28 + 2) = 0 → (-q ^ 2) ^ (28 + 2) = -1 →
      IsUnit (2 * (((28 : ℕ) : K) + 2)) →
      ∃ (B : TLMonObj T hε) (_ : MonObj B) (M : Fin 8 → Mod_ (TLMonObj T hε) B),
        IsSumOf (fun l : Fin (28 + 1) => obj T hε hg l (by omega)) B
          (fun l => if (l : ℕ) = 0 ∨ (l : ℕ) = 10 ∨ (l : ℕ) = 18 ∨ (l : ℕ) = 28 then 1 else 0) ∧
        IsCommMonObj B ∧ Separable B ∧ Nonempty (M 0 ≅ Mod_.regular B) ∧
        IsSumOf (fun l : Fin (28 + 1) => obj T hε hg l (by omega)) (M 6).X
          (fun l => if (l : ℕ) = 6 ∨ (l : ℕ) = 12 ∨ (l : ℕ) = 16 ∨ (l : ℕ) = 22 then 1 else 0) ∧
        IsModuleList K M fun c => c = 0 ∨ c = 6 :=
  ⟨fun hg h0 hz hℓ => modules_six T hε hg hq hδ hι h0 hz hℓ,
    fun hg h0 hz hℓ => modules_eight T hε hg hq hδ hι h0 hz hℓ⟩

end QOU.HeckeTemperleyLieb

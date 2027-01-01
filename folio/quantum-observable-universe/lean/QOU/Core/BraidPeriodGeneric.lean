import MathlibExt.BraidPeriodConjecture
import Mathlib.Algebra.MvPolynomial.CommRing

/-!
# The braid period conjecture over an arbitrary `ℚ`-algebra

**Human-readable statement** (semantic equivalent, owner ruling 2026-11-28):

> Fix a commutative `ℚ`-algebra `A` and a value `ev w ∈ A` for each word `w` of positive
> integers, with `ev [] = 1`. Realise the formal multiple zeta symbol `z(w)` by `ev w`.
> The **braid period conjecture** (`PeriodConjecture D.rel (wordVal ev)`) says that every
> `ℚ`-polynomial relation among the values `ev w` follows from the associator relations `D.rel`.
> Everything the real-valued module `Zeta/BraidPeriodRealisation` proves about real
> multiple zeta values is an instance of the statements here at `A = ℝ`, `ev = mzv`:
>
> 1. `realises_stuffle_of_mul`: if `ev` multiplies by the stuffle rule, the stuffle relations hold.
> 2. `bpc_zeta_algebraicIndependent`: the conjecture, Brown's motivic data and `ev [] = 1` give
>    that `ev [2], ev [3], ev [5], …` are algebraically independent over `ℚ`.
> 3. `bpc_zeta_odd_not_mem_range`, `bpc_zeta_odd_div_zeta_two_pow`,
>    `bpc_zeta_odd_div_sq_pow`: the consequences for irrationality, with `ev [2] = p² / 6`
>    supplied as a hypothesis on a chosen element `p` (at `ℝ`, `p = π`, Euler).
> 4. `bpc_hoffman_linearIndependent`, `bpc_zagier_lower_bound`: Zagier's lower bound
>    `d_k ≤ dim_ℚ Z_k`.
>
> No real-number analysis occurs in this file. The one archimedean fact (stuffle
> multiplicativity of the real series, `MZV.mzv_mul`, and `ζ(2) = π²/6`) is supplied at the
> instance.
-/

set_option autoImplicit false

namespace BraidPeriod.Gen

open MvPolynomial MZV BraidPeriod

variable {A : Type*} [CommRing A] [Algebra ℚ A] (ev : List ℕ → A)

/-- The realisation of the formal symbols `z(w)` by the values `ev w`. -/
def wordVal : MZVWord → A := fun w => ev w.1

theorem aeval_z {w : List ℕ} (h1 : ev [] = 1) (hw : Admissible w) :
    aeval (wordVal ev) (z w) = ev w := by
  by_cases hne : w = []
  · subst hne; simp [z, h1]
  · simp [z, hw, hne, wordVal, aeval_X]
    exact aeval_X _ _

theorem aeval_zSum (h1 : ev [] = 1) {ws : List (List ℕ)} (h : ∀ w ∈ ws, Admissible w) :
    aeval (wordVal ev) (zSum ws) = (ws.map ev).sum := by
  induction ws with
  | nil => simp [zSum]
  | cons w ws ih =>
    have h' : ∀ u ∈ ws, Admissible u := fun u hu => h u (by simp [hu])
    have := ih h'
    simp only [zSum, List.map_cons, List.sum_cons, map_add] at this ⊢
    rw [this, aeval_z ev h1 (h w (by simp))]

/-- **The stuffle relations hold** as soon as `ev` multiplies by the stuffle rule. -/
theorem realises_stuffle_of_mul (h1 : ev [] = 1)
    (hmul : ∀ {u v : List ℕ}, Admissible u → Admissible v →
      ev u * ev v = ((stuffle u v).map ev).sum) :
    Realises stuffleRel (wordVal ev) := by
  rintro r ⟨u, v, hu, hv, rfl⟩
  rw [map_sub, map_mul, aeval_z ev h1 hu, aeval_z ev h1 hv,
    aeval_zSum ev h1 (admissible_of_mem_stuffle hu hv), hmul hu hv, sub_self]

/-- Stuffle plus the shuffle and Hoffman relations give the double-shuffle relations. -/
theorem realises_doubleShuffle (hst : Realises stuffleRel (wordVal ev))
    (hsh : Realises shuffleRel (wordVal ev) ∧ Realises hoffmanRel (wordVal ev)) :
    Realises doubleShuffle (wordVal ev) := by
  rintro r ((hr | hr) | hr)
  · exact hst r hr
  · exact hsh.1 r hr
  · exact hsh.2 r hr

variable {D : BraidPeriodData}

/-- **BPC ⇒ `ev [2], ev [3], ev [5], …` algebraically independent over `ℚ`.** -/
theorem bpc_zeta_algebraicIndependent (h1 : ev [] = 1)
    (hD : Realises D.rel (wordVal ev)) (M : MotivicMZVData D.rel)
    (h : PeriodConjecture D.rel (wordVal ev)) :
    AlgebraicIndependent ℚ fun i : ℕ => ev (zagierGen i) := by
  have := h.algebraicIndependent_of_comp hD M.φ (fun i => z (zagierGen i))
    M.zeta_algebraicIndependent
  simpa [aeval_z ev h1 (admissible_zagierGen _)] using this

/-- **BPC ⇒ every `ev [2n+3]` is not in the image of `ℚ`** (`Irrational` at `ℝ`). -/
theorem bpc_zeta_odd_not_mem_range (h1 : ev [] = 1)
    (hD : Realises D.rel (wordVal ev)) (M : MotivicMZVData D.rel)
    (h : PeriodConjecture D.rel (wordVal ev)) (n : ℕ) :
    ev [2 * n + 3] ∉ Set.range (algebraMap ℚ A) := by
  rintro ⟨q, hq⟩
  have hT := (bpc_zeta_algebraicIndependent ev h1 hD M h).transcendental (n + 1)
  exact hT (by simpa [zagierGen, hq] using isAlgebraic_algebraMap (R := ℚ) (A := A) q)

/-- **BPC ⇒ `ev [2n+3] ≠ q · ev [2]^j`** for every rational `q` and `j`. -/
theorem bpc_zeta_odd_div_zeta_two_pow (h1 : ev [] = 1)
    (hD : Realises D.rel (wordVal ev)) (M : MotivicMZVData D.rel)
    (h : PeriodConjecture D.rel (wordVal ev)) (n j : ℕ) (q : ℚ) :
    ev [2 * n + 3] ≠ algebraMap ℚ A q * ev [2] ^ j := by
  intro hq
  have hai := bpc_zeta_algebraicIndependent ev h1 hD M h
  set P : MvPolynomial ℕ ℚ := X (n + 1) - C q * X 0 ^ j with hP
  have hP0 : aeval (fun i : ℕ => ev (zagierGen i)) P = 0 := by
    simp [hP, zagierGen, hq, Algebra.smul_def]
  have hPz : P = 0 := hai (by rw [hP0, map_zero])
  have hc := congrArg (fun P : MvPolynomial ℕ ℚ => P.coeff (Finsupp.single (n + 1) 1)) hPz
  rw [hP, coeff_sub, coeff_C_mul, X_pow_eq_monomial, coeff_monomial, coeff_X] at hc
  have hne : Finsupp.single 0 j ≠ Finsupp.single (n + 1) 1 := by
    intro he
    have := congrArg (fun f : ℕ →₀ ℕ => f (n + 1)) he
    simp at this
  simp [hne, hne.symm] at hc

/-- **BPC ⇒ `ev [2n+3] / p^(2j)` is not rational** when `ev [2] = p² / 6`
(at `ℝ`, `p = π`). Stated without division: `ev [2n+3] ≠ q · p^(2j)`. -/
theorem bpc_zeta_odd_div_sq_pow (h1 : ev [] = 1)
    (hD : Realises D.rel (wordVal ev)) (M : MotivicMZVData D.rel)
    (h : PeriodConjecture D.rel (wordVal ev)) (p : A)
    (hp : ev [2] = algebraMap ℚ A (1 / 6) * p ^ 2) (n j : ℕ) (q : ℚ) :
    ev [2 * n + 3] ≠ algebraMap ℚ A q * p ^ (2 * j) := by
  intro hq
  apply bpc_zeta_odd_div_zeta_two_pow ev h1 hD M h n j (q * 6 ^ j)
  rw [hq, hp, mul_pow, ← pow_mul, ← map_pow, ← mul_assoc, ← map_mul]
  congr 2
  rw [mul_assoc, ← mul_pow]
  norm_num

/-- **BPC ⇒ the Hoffman values of weight `k` are `ℚ`-linearly independent.** -/
theorem bpc_hoffman_linearIndependent (h1 : ev [] = 1)
    (hD : Realises D.rel (wordVal ev)) (M : MotivicMZVData D.rel)
    (h : PeriodConjecture D.rel (wordVal ev)) (k : ℕ) :
    LinearIndependent ℚ fun i : Fin (hoffmanWords k).length => ev ((hoffmanWords k).get i) := by
  have := h.linearIndependent_of_comp hD M.φ (fun i => z ((hoffmanWords k).get i))
    (M.hoffman_linearIndependent k)
  convert this using 1
  funext i
  rw [aeval_z ev h1 (admissible_of_mem_hoffmanWords (List.get_mem _ _))]

/-- The `ℚ`-span `Z_k` of the values of the admissible words of weight `k`. -/
def valueSpan (k : ℕ) : Submodule ℚ A :=
  Submodule.span ℚ (ev '' {w | Admissible w ∧ w.sum = k})

/-- **BPC ⇒ Zagier's lower bound `d_k ≤ dim_ℚ Z_k`.** -/
theorem bpc_zagier_lower_bound (h1 : ev [] = 1)
    (hD : Realises D.rel (wordVal ev)) (M : MotivicMZVData D.rel)
    (h : PeriodConjecture D.rel (wordVal ev)) (k : ℕ) :
    (padovan k : Cardinal) ≤ Module.rank ℚ (valueSpan ev k) := by
  have hli := bpc_hoffman_linearIndependent ev h1 hD M h k
  have hmem : ∀ i : Fin (hoffmanWords k).length, ev ((hoffmanWords k).get i) ∈ valueSpan ev k :=
    fun i => Submodule.subset_span ⟨_, ⟨admissible_of_mem_hoffmanWords (List.get_mem _ _),
      (mem_hoffmanWords (List.get_mem _ _)).2⟩, rfl⟩
  have hli' : LinearIndependent ℚ fun i : Fin (hoffmanWords k).length =>
      (⟨ev ((hoffmanWords k).get i), hmem i⟩ : valueSpan ev k) :=
    LinearIndependent.of_comp (valueSpan ev k).subtype hli
  have := hli'.cardinal_lift_le_rank
  simpa [hoffmanWords_length] using this

end BraidPeriod.Gen

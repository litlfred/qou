import MathlibExt.BraidPeriodConjecture
import QOU.Transcendental.MathlibExt.MultipleZetaReal
import Mathlib.RingTheory.Real.Irrational

/-!
# The braid period conjecture at the archimedean place

Archimedean step: T2 `BraidPeriod.mzvVal`

**Human-readable statement** (semantic equivalent, owner ruling 2026-11-28; prose in the
speculations remark `rh-braid-period-conjecture`):

> Realise each formal MZV symbol `z(s₁, …, s_r)` by the real number
> `ζ(s₁, …, s_r) = Σ_{n₁ > ⋯ > n_r ≥ 1} n₁^{-s₁} ⋯ n_r^{-s_r}`.
> The **braid period conjecture** `BraidPeriodConjecture D` says: every polynomial relation over
> `ℚ` among multiple zeta values follows from the associator (pentagon/hexagon = braid)
> relations `D.rel`. Equivalently (`bpc_iff_ker_eq`) the kernel of
> `ℚ[z(w)] → ℝ` equals the ideal of braid relations, and (`bpc_iff_injective`) the formal
> period algebra injects into `ℝ`.
>
> **Proved here, for every associator relation set `D` and every motivic data `M` (Brown):**
> 1. `stuffle_realised`: the stuffle relations hold for real MZVs (from `MZV.mzv_mul`).
> 2. `doubleShuffle_imp_bpc`: the double-shuffle conjecture (IKZ 2006) implies BPC(D).
> 3. `bpc_zeta_algebraicIndependent`: BPC(D) ⇒ `ζ(2), ζ(3), ζ(5), ζ(7), …` are algebraically
>    independent over `ℚ`.
> 4. `bpc_zeta_odd_irrational`: BPC(D) ⇒ every `ζ(2n+1)` is irrational (Apéry: `n = 1`
>    unconditionally; Ball–Rivoal: infinitely many).
> 5. `bpc_zeta_odd_div_pi_pow_irrational`: BPC(D) ⇒ `ζ(2n+1) / π^{2j}` is irrational for all
>    `n ≥ 1`, `j ≥ 0`.
> 6. `bpc_hoffman_linearIndependent`, `bpc_zagier_lower_bound`: BPC(D) ⇒ the `d_k` Hoffman MZVs
>    of weight `k` are `ℚ`-linearly independent, so `d_k ≤ dim_ℚ Z_k` with
>    `Z_k = span_ℚ {ζ(w) : w admissible of weight k}`. With Deligne–Goncharov's
>    `dim Z_k ≤ d_k` this is Zagier's dimension conjecture `dim Z_k = d_k`.
>
> **Named, not proved:** `ShuffleRealised` (real MZVs satisfy shuffle and Hoffman relations:
> Kontsevich's iterated-integral formula, IKZ 2006), `BraidRealisation D` (the KZ associator's
> coefficients satisfy `D.rel`: Drinfeld 1990, Le–Murakami 1996), and the conjecture itself.
>
> **What BPC does not give.** It does not imply Rohrlich–Lang (relations among `Γ(a/N)`): those
> are periods of CM motives (Fermat curves), pure of weight 1, not mixed Tate. Both are instances
> of the Grothendieck period conjecture (André 2004). It says nothing about the zeros of `ζ`
> (RH), nor Selberg's `1/4`; and it is about periods, not Galois: Ihara's question whether
> `Gal(ℚ̄/ℚ) → GT` is onto is separate (Brown proved injectivity on the motivic side).
-/

set_option autoImplicit false

namespace BraidPeriod

open MvPolynomial MZV

/-- The archimedean realisation `z(w) ↦ ζ(w) ∈ ℝ`. -/
noncomputable def mzvVal (w : MZVWord) : ℝ := mzv w.1

/-- `z w` evaluates to `ζ(w)` on every admissible word (the empty word gives `1`). -/
theorem aeval_z {w : List ℕ} (hw : Admissible w) : aeval mzvVal (z w) = mzv w := by
  by_cases hne : w = []
  · subst hne; simp [z, Admissible]
  · simp [z, hw, hne, mzvVal]

theorem aeval_zSum {ws : List (List ℕ)} (h : ∀ w ∈ ws, Admissible w) :
    aeval mzvVal (zSum ws) = (ws.map mzv).sum := by
  induction ws with
  | nil => simp [zSum]
  | cons w ws ih =>
    have h' : ∀ u ∈ ws, Admissible u := fun u hu => h u (by simp [hu])
    have := ih h'
    simp only [zSum, List.map_cons, List.sum_cons, map_add] at this ⊢
    rw [this, aeval_z (h w (by simp))]

/-- **The stuffle relations hold for real MZVs** (series multiplication). -/
theorem stuffle_realised : Realises stuffleRel mzvVal := by
  rintro r ⟨u, v, hu, hv, rfl⟩
  rw [map_sub, map_mul, aeval_z hu, aeval_z hv, aeval_zSum (admissible_of_mem_stuffle hu hv),
    mzv_mul hu hv, sub_self]

/-- **Named:** real MZVs satisfy the shuffle relations and Hoffman's regularisation relations
(Kontsevich's iterated-integral representation; Ihara–Kaneko–Zagier 2006). Classical, not
yet formalised here. -/
def ShuffleRealised : Prop := Realises shuffleRel mzvVal ∧ Realises hoffmanRel mzvVal

theorem doubleShuffle_realised (h : ShuffleRealised) : Realises doubleShuffle mzvVal := by
  rintro r ((hr | hr) | hr)
  · exact stuffle_realised r hr
  · exact h.1 r hr
  · exact h.2 r hr

/-- **Named:** the KZ associator realises the braid relations: the coefficients of `Φ_KZ` are
signed MZVs (Le–Murakami 1996) and `Φ_KZ` satisfies the pentagon and hexagon (Drinfeld 1990). -/
def BraidRealisation (D : BraidPeriodData) : Prop := Realises D.rel mzvVal

/-- **The braid period conjecture**: the braid (associator) relations generate every
`ℚ`-polynomial relation among real multiple zeta values. -/
def BraidPeriodConjecture (D : BraidPeriodData) : Prop := PeriodConjecture D.rel mzvVal

/-- **The double-shuffle conjecture** (Ihara–Kaneko–Zagier 2006). -/
def DoubleShuffleConjecture : Prop := PeriodConjecture doubleShuffle mzvVal

theorem bpc_iff_ker_eq {D : BraidPeriodData} (hD : BraidRealisation D) :
    BraidPeriodConjecture D ↔
      RingHom.ker (aeval mzvVal : MvPolynomial MZVWord ℚ →ₐ[ℚ] ℝ) = Ideal.span D.rel :=
  periodConjecture_iff_ker_eq hD

theorem bpc_iff_injective {D : BraidPeriodData} (hD : BraidRealisation D) :
    BraidPeriodConjecture D ↔ Function.Injective (realise D.rel mzvVal hD) :=
  periodConjecture_iff_injective hD

/-- **Double shuffle ⇒ braid.** By Furusho's pentagon ⇒ double shuffle, every double-shuffle
relation is a braid consequence, so the double-shuffle conjecture is the stronger one. -/
theorem doubleShuffle_imp_bpc (D : BraidPeriodData) (h : DoubleShuffleConjecture) :
    BraidPeriodConjecture D :=
  PeriodConjecture.mono h D.doubleShuffle_le

/-- **BPC ⇒ `ζ(2), ζ(3), ζ(5), …` algebraically independent over `ℚ`.** -/
theorem bpc_zeta_algebraicIndependent {D : BraidPeriodData} (hD : BraidRealisation D)
    (M : MotivicMZVData D.rel) (h : BraidPeriodConjecture D) :
    AlgebraicIndependent ℚ fun i : ℕ => mzv (zagierGen i) := by
  have := h.algebraicIndependent_of_comp hD M.φ (fun i => z (zagierGen i))
    M.zeta_algebraicIndependent
  simpa [aeval_z (admissible_zagierGen _)] using this

/-- **BPC ⇒ every odd zeta value `ζ(2n+1)`, `n ≥ 1`, is irrational.** -/
theorem bpc_zeta_odd_irrational {D : BraidPeriodData} (hD : BraidRealisation D)
    (M : MotivicMZVData D.rel) (h : BraidPeriodConjecture D) (n : ℕ) :
    Irrational (mzv [2 * n + 3]) :=
  ((bpc_zeta_algebraicIndependent hD M h).transcendental (n + 1)).irrational

/-- **BPC ⇒ `ζ(2n+3) / ζ(2)^j ∉ ℚ`** for every `j`. -/
theorem bpc_zeta_odd_div_zeta_two_pow {D : BraidPeriodData} (hD : BraidRealisation D)
    (M : MotivicMZVData D.rel) (h : BraidPeriodConjecture D) (n j : ℕ) (q : ℚ) :
    mzv [2 * n + 3] ≠ q * mzv [2] ^ j := by
  intro hq
  have hai := bpc_zeta_algebraicIndependent hD M h
  set P : MvPolynomial ℕ ℚ := X (n + 1) - C q * X 0 ^ j with hP
  have hP0 : aeval (fun i : ℕ => mzv (zagierGen i)) P = 0 := by
    simp [hP, zagierGen, hq]
  have hPz : P = 0 := hai (by rw [hP0, map_zero])
  have hc := congrArg (coeff (Finsupp.single (n + 1) 1)) hPz
  rw [hP, coeff_sub, coeff_C_mul, X_pow_eq_monomial, coeff_monomial, coeff_X] at hc
  rw [if_neg (by
    intro he
    have := congrArg (fun f : ℕ →₀ ℕ => f (n + 1)) he
    simp at this)] at hc
  simp at hc

/-- **BPC ⇒ `ζ(2n+3) / π^{2j}` is irrational** for all `n, j ≥ 0`
(e.g. `ζ(3)/π²`, `ζ(5)/π⁴`). Uses `ζ(2) = π²/6` (Euler, `mzv_singleton_two`). -/
theorem bpc_zeta_odd_div_pi_pow_irrational {D : BraidPeriodData} (hD : BraidRealisation D)
    (M : MotivicMZVData D.rel) (h : BraidPeriodConjecture D) (n j : ℕ) :
    Irrational (mzv [2 * n + 3] / Real.pi ^ (2 * j)) := by
  rintro ⟨q, hq⟩
  apply bpc_zeta_odd_div_zeta_two_pow hD M h n j (q * 6 ^ j)
  have hpi : Real.pi ^ (2 * j) ≠ 0 := pow_ne_zero _ Real.pi_ne_zero
  have h1 : mzv [2 * n + 3] = q * Real.pi ^ (2 * j) := by
    rw [hq]; field_simp
  rw [h1, mzv_singleton_two, pow_mul]
  push_cast
  rw [div_pow]
  have h6 : (6 : ℝ) ^ j ≠ 0 := pow_ne_zero _ (by norm_num)
  field_simp

/-- **BPC ⇒ the Hoffman MZVs of weight `k` are `ℚ`-linearly independent.** -/
theorem bpc_hoffman_linearIndependent {D : BraidPeriodData} (hD : BraidRealisation D)
    (M : MotivicMZVData D.rel) (h : BraidPeriodConjecture D) (k : ℕ) :
    LinearIndependent ℚ fun i : Fin (hoffmanWords k).length => mzv ((hoffmanWords k).get i) := by
  have := h.linearIndependent_of_comp hD M.φ (fun i => z ((hoffmanWords k).get i))
    (M.hoffman_linearIndependent k)
  convert this using 1
  funext i
  rw [aeval_z (admissible_of_mem_hoffmanWords (List.get_mem _ _))]

/-- The `ℚ`-span `Z_k` of the multiple zeta values of weight `k`. -/
noncomputable def zetaSpan (k : ℕ) : Submodule ℚ ℝ :=
  Submodule.span ℚ (mzv '' {w | Admissible w ∧ w.sum = k})

/-- **BPC ⇒ Zagier's lower bound `d_k ≤ dim_ℚ Z_k`.** -/
theorem bpc_zagier_lower_bound {D : BraidPeriodData} (hD : BraidRealisation D)
    (M : MotivicMZVData D.rel) (h : BraidPeriodConjecture D) (k : ℕ) :
    (padovan k : Cardinal) ≤ Module.rank ℚ (zetaSpan k) := by
  have hli := bpc_hoffman_linearIndependent hD M h k
  have hmem : ∀ i : Fin (hoffmanWords k).length, mzv ((hoffmanWords k).get i) ∈ zetaSpan k :=
    fun i => Submodule.subset_span ⟨_, ⟨admissible_of_mem_hoffmanWords (List.get_mem _ _),
      (mem_hoffmanWords (List.get_mem _ _)).2⟩, rfl⟩
  have hli' : LinearIndependent ℚ fun i : Fin (hoffmanWords k).length =>
      (⟨mzv ((hoffmanWords k).get i), hmem i⟩ : zetaSpan k) :=
    LinearIndependent.of_comp (zetaSpan k).subtype hli
  have := hli'.cardinal_lift_le_rank
  simpa [hoffmanWords_length] using this

end BraidPeriod

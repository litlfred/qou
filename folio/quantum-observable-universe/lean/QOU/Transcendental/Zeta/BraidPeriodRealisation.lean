import MathlibExt.BraidPeriodConjecture
import QOU.Transcendental.MathlibExt.MultipleZetaReal
import QOU.Transcendental.MathlibExt.MultipleZetaReal.MzvTwoTwo
import Mathlib.NumberTheory.Real.Irrational
import QOU.Core.BraidPeriodGeneric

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
> **Proved, for every associator relation set `D` and every motivic data `M` (Brown):**
> the statements below are proved once over an arbitrary commutative `ℚ`-algebra in
> `QOU.Core.BraidPeriodGeneric` (namespace `BraidPeriod.Gen`, no real analysis), and each real
> statement is that statement at `A = ℝ`, `ev = mzv`, with the one archimedean input supplied
> openly: the stuffle product `MZV.mzv_mul` and Euler's `ζ(2) = π²/6` `MZV.mzv_singleton_two`.
> 1. `Gen.realises_stuffle_of_mul` at `mzv_mul`: the stuffle relations hold for real MZVs.
> 2. `PeriodConjecture.mono` with `D.doubleShuffle_le`: the double-shuffle conjecture
>    (IKZ 2006) implies BPC(D).
> 3. `bpc_zeta_algebraicIndependent` (here): BPC(D) ⇒ `ζ(2), ζ(3), ζ(5), ζ(7), …` are
>    algebraically independent over `ℚ`.
> 4. `Gen.bpc_zeta_odd_not_mem_range`: BPC(D) ⇒ every `ζ(2n+1)` is irrational (Apéry: `n = 1`
>    unconditionally; Ball–Rivoal: infinitely many).
> 5. `Gen.bpc_zeta_odd_div_sq_pow` with `p = π`: BPC(D) ⇒ `ζ(2n+1) / π^{2j}` is irrational for
>    all `n ≥ 1`, `j ≥ 0`.
> 6. `Gen.bpc_hoffman_linearIndependent`, `Gen.bpc_zagier_lower_bound`: BPC(D) ⇒ the `d_k`
>    Hoffman MZVs of weight `k` are `ℚ`-linearly independent, so `d_k ≤ dim_ℚ Z_k` with
>    `Z_k = span_ℚ {ζ(w) : w admissible of weight k}` (`Gen.valueSpan mzv k`). With
>    Deligne–Goncharov's `dim Z_k ≤ d_k` this is Zagier's dimension conjecture `dim Z_k = d_k`.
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

/-- **Named:** real MZVs satisfy the shuffle relations and Hoffman's regularisation relations
(Kontsevich's iterated-integral representation; Ihara–Kaneko–Zagier 2006). Classical, not
yet formalised here. -/
def ShuffleRealised : Prop := Realises shuffleRel mzvVal ∧ Realises hoffmanRel mzvVal

/-- **Named:** the KZ associator realises the braid relations: the coefficients of `Φ_KZ` are
signed MZVs (Le–Murakami 1996) and `Φ_KZ` satisfies the pentagon and hexagon (Drinfeld 1990). -/
def BraidRealisation (D : BraidPeriodData) : Prop := Realises D.rel mzvVal

/-- **The braid period conjecture**: the braid (associator) relations generate every
`ℚ`-polynomial relation among real multiple zeta values. -/
def BraidPeriodConjecture (D : BraidPeriodData) : Prop := PeriodConjecture D.rel mzvVal

/-- **The double-shuffle conjecture** (Ihara–Kaneko–Zagier 2006). -/
def DoubleShuffleConjecture : Prop := PeriodConjecture doubleShuffle mzvVal

/-- **BPC ⇒ `ζ(2), ζ(3), ζ(5), …` algebraically independent over `ℚ`.** This is the one
archimedean statement of the module: the generic theorem
`BraidPeriod.Gen.bpc_zeta_algebraicIndependent` applied at `ev = mzv`, with `mzv [] = 1`. -/
theorem bpc_zeta_algebraicIndependent {D : BraidPeriodData} (hD : BraidRealisation D)
    (M : MotivicMZVData D.rel) (h : BraidPeriodConjecture D) :
    AlgebraicIndependent ℚ fun i : ℕ => mzv (zagierGen i) :=
  Gen.bpc_zeta_algebraicIndependent mzv mzv_nil hD M h

end BraidPeriod

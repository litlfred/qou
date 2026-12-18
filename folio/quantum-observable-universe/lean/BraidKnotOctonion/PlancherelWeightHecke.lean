import BraidKnotOctonion.HeckeWedderburnGeneral

/-!
# Plancherel weights of the split semisimple Hecke algebra `H_n(q)`

`prop:plancherel-weight-boundedness`, cited to Geck–Pfeiffer (Tits deformation): for semisimple
`H_n(q)` the Plancherel weights `w_λ(1) = (dim V_λ)² / n!` satisfy `0 ≤ w_λ(1) ≤ 1` and
`Σ_{λ ⊢ n} w_λ(1) = 1`.

Here `n = m + 1` and, over any commutative ring `R` with `q * qi = 1`, `q` generic and the blocks
separated (the hypotheses of the ring Wedderburn split), `heckeProductOf q qi hqi hq2 m` is the product of the irreducible representations of `H_{m+1}(q)`,
one full matrix block of size `dLambda λ = #SYT(λ)` for each `λ ⊢ m + 1`, and it is bijective
(`heckeProductOf_bijective`: `H_{m+1}(q) ≅ ∏_λ End(R^{d_λ})`, so `dim V_λ = d_λ`). The weights
are `d_λ² / (m+1)!`; the statements are made multiplied through by `(m+1)!` (divided-power
discipline: no factorial is inverted before the archimedean layer). `Σ_λ d_λ² = (m+1)!`
(`sum_dLambda_sq`, RSK–Burnside) is the normalisation; each term is a natural-number square
bounded by the total, which is `0 ≤ w_λ ≤ 1`.

No `ℝ`, no `ℚ`, no division.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl

/-- **Normalisation, `n!`-multiplied form**: `Σ_{λ ⊢ m+1} d_λ² = (m+1)!`, i.e. the Plancherel
weights `d_λ² / (m+1)!` sum to `1`. -/
theorem plancherel_sum_sq (m : ℕ) :
    ∑ lam : Partition (m + 1), (dLambda lam) ^ 2 = (m + 1).factorial :=
  sum_dLambda_sq m

/-- **Bound, `n!`-multiplied form**: `d_λ² ≤ (m+1)!`, i.e. each Plancherel weight lies in
`[0, 1]` (non-negativity is that `d_λ²` is a natural number). -/
theorem plancherel_sq_le (m : ℕ) (lam : Partition (m + 1)) :
    (dLambda lam) ^ 2 ≤ (m + 1).factorial := by
  rw [← plancherel_sum_sq m]
  exact Finset.single_le_sum (fun l _ => Nat.zero_le ((dLambda l) ^ 2)) (Finset.mem_univ lam)

/-- **`prop:plancherel-weight-boundedness`, as cited (ring-first).**  Over a commutative ring `R`
with `q * qi = 1`, `q` generic (`GenericUnits`) and the blocks separated by unit differences of
content power sums (the hypotheses of the ring Wedderburn split), `H_{m+1}(q)` is split semisimple
with one irreducible of dimension `d_λ = #SYT(λ)` for each `λ ⊢ m + 1` (the product map onto the
blocks is bijective), and the Plancherel weights `d_λ² / (m+1)!` lie in `[0, 1]` and sum to `1`,
stated multiplied through by `(m+1)!` (no division before the archimedean layer):
`d_λ² ≤ (m+1)!` and `Σ_λ d_λ² = (m+1)!`. -/
theorem plancherel_weight_boundedness_hecke {R : Type*} [CommRing R] (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (m : ℕ)
    (hsep : ∀ lam lam' : Partition (m + 1), lam ≠ lam' →
      ∃ k : ℕ, IsUnit (contentPowSumR q lam k - contentPowSumR q lam' k)) :
    Function.Bijective (heckeProductOf q qi hqi hq2 m) ∧
      (∀ lam : Partition (m + 1), (dLambda lam) ^ 2 ≤ (m + 1).factorial) ∧
      ∑ lam : Partition (m + 1), (dLambda lam) ^ 2 = (m + 1).factorial :=
  ⟨heckeProductOf_bijective q qi hqi hq2 m hsep, plancherel_sq_le m, plancherel_sum_sq m⟩

end QOU.SchurWeyl

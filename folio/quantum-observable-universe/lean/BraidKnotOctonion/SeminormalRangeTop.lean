import BraidKnotOctonion.SeminormalRange
import BraidKnotOctonion.SytSwapTransport
import HeckeTemperleyLieb.OffDiagNonvanishing

/-!
# QOU.SchurWeyl.SeminormalRangeTop — the seminormal representation is onto

**The irreducibility half of SW-5** (bean `qou-jfr8`), in the range form
`AlgHom.range (seminormalRep …) = ⊤` that the Wedderburn assembly consumes.  Surjectivity onto
the full matrix block *is* irreducibility here, and stating it this way avoids standing up a
module-over-the-algebra structure only to say "no proper submodule".

## The assembly

Five facts, each already proved, compose along a chain:

| fact | supplies |
|---|---|
| `single_self_mem_range` | the diagonal units, via the simple `q`-Jucys–Murphy spectrum |
| `syt_swapStep_connected` | a chain of admissible swaps between any two tableaux |
| `offDiag_axialDist_ne_zero` | each step's off-diagonal entry is nonzero |
| `single_mem_range_of_entry_ne_zero` | a nonzero entry promotes to a matrix unit |
| `eq_top_of_single_mem` | the units generate everything |

The third is the one that was missing until now, and its absence was not visible from the plan:
`offDiag q (-1) = 0`, so an admissible swap at distance `−1` would contribute a *vanishing* entry
and the promotion step would have nothing to consume.  `TableauCells.two_le_natAbs_axialDist`
rules that out by showing `±1` happens only in the same-row / same-column cases, which
admissibility excludes.

Note the induction composes units as a **three-factor sandwich**
`single c b 1 * single b T 1 * single T T 1`, which `Matrix.single_mul_mul_single` evaluates
directly.  The two-factor identity `single a b 1 * single b c 1 = single a c 1` is not in Mathlib
at this pin and is not needed.
-/

namespace QOU.SchurWeyl

open QOU.Mathlib (StandardYoungTableau)
open TableauCells SeminormalRep

variable {μ : YoungDiagram}

section RingForm

variable {R : Type*} [CommRing R]

/-- **One admissible swap step promotes to an off-diagonal matrix unit**, over a commutative ring:
the generator `σ_k` carries the entry `offDiag q (axialDist T k)` at `(s_k·T, T)`, a unit by
`isUnit_offDiag_axialDist`. -/
theorem single_mem_rangeOf_of_swapStep (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ) (hN : μ.cells.card = n + 1)
    {T T' : StandardYoungTableau μ} (h : SwapStep T T') :
    Matrix.single T' T (1 : R) ∈ (seminormalRepOf q qi hqi hq2 n hN).range := by
  obtain ⟨k, hk, hkn, hadm, rfl⟩ := h
  have hkle : k ≤ n := by omega
  have hk1 : k ∈ Set.Icc 1 μ.cells.card := ⟨hk, by omega⟩
  have hk2 : k + 1 ∈ Set.Icc 1 μ.cells.card := ⟨by omega, hkn⟩
  have hne : swapTableau T k hk hkn hadm ≠ T := swapTableau_ne T hk hkn hadm
  set i : Fin n := ⟨k - 1, by omega⟩ with hidef
  have hik : (i : ℕ) + 1 = k := by simp only [hidef]; omega
  have hgen : seminormalGen q n hN i = genMat q k hk hkn := by
    unfold seminormalGen
    congr 1
  have hentry : IsUnit (seminormalRepOf q qi hqi hq2 n hN (Hecke.σ R q qi n i)
      (swapTableau T k hk hkn hadm) T) := by
    rw [seminormalRepOf_σ, hgen, genMat_swap q k hk hkn hadm hne]
    exact isUnit_offDiag_axialDist q (IsUnit.of_mul_eq_one (a := q) qi hqi) hq2 T hk1 hk2 hadm
  exact single_mem_rangeOf_of_entry_isUnit q qi hqi hq2 n hN hentry

/-- **Every matrix unit lies in the image**, over a commutative ring. -/
theorem single_mem_rangeOf (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ) (hN : μ.cells.card = n + 1)
    (T T' : StandardYoungTableau μ) :
    Matrix.single T' T (1 : R) ∈ (seminormalRepOf q qi hqi hq2 n hN).range := by
  have hchain : Relation.ReflTransGen (SwapStep (μ := μ)) T T' := syt_swapStep_connected T T'
  induction hchain with
  | refl => exact single_self_mem_rangeOf q qi hqi hq2 n hN T
  | @tail b c _ hbc ih =>
    have hstep := single_mem_rangeOf_of_swapStep q qi hqi hq2 n hN hbc
    have hprod : Matrix.single c b (1 : R) * Matrix.single b T 1 * Matrix.single T T 1
        = Matrix.single c T 1 := by
      rw [Matrix.single_mul_mul_single]
      simp
    rw [← hprod]
    exact mul_mem (mul_mem hstep ih) (single_self_mem_rangeOf q qi hqi hq2 n hN T)

/-- **The seminormal representation is surjective onto the matrix block**, over a commutative
ring with `q` a unit and the seminormal denominators units. -/
theorem seminormalRepOf_range_eq_top (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ) (hN : μ.cells.card = n + 1) :
    (seminormalRepOf q qi hqi hq2 n hN).range = ⊤ :=
  eq_top_of_single_mem _ (fun T' T => single_mem_rangeOf q qi hqi hq2 n hN T T')

end RingForm

/-- **One admissible swap step promotes to an off-diagonal matrix unit.**  Field form of
`single_mem_rangeOf_of_swapStep`. -/
theorem single_mem_range_of_swapStep {K : Type*} [Field K] (q : K) (hq0 : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) (n : ℕ)
    (hN : μ.cells.card = n + 1) {T T' : StandardYoungTableau μ} (h : SwapStep T T') :
    Matrix.single T' T (1 : K) ∈ (seminormalRep q hq0 hq2 n hN).range :=
  single_mem_rangeOf_of_swapStep q q⁻¹ (mul_inv_cancel₀ hq0)
    (GenericParameter.notRootOfUnity_iff_genericUnits.mp hq2) n hN h

/-- **Every matrix unit lies in the image.**  Field form of `single_mem_rangeOf`. -/
theorem single_mem_range {K : Type*} [Field K] (q : K) (hq0 : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) (n : ℕ)
    (hN : μ.cells.card = n + 1) (T T' : StandardYoungTableau μ) :
    Matrix.single T' T (1 : K) ∈ (seminormalRep q hq0 hq2 n hN).range :=
  single_mem_rangeOf q q⁻¹ (mul_inv_cancel₀ hq0)
    (GenericParameter.notRootOfUnity_iff_genericUnits.mp hq2) n hN T T'

/-- **The seminormal representation is surjective onto the matrix block.**

`ρ_λ : H_n(q) →ₐ[K] M_{#SYT λ}(K)` hits *everything* — the irreducibility statement SW-7 consumes.
Field form of `seminormalRepOf_range_eq_top`. -/
theorem seminormalRep_range_eq_top {K : Type*} [Field K] (q : K) (hq0 : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) (n : ℕ)
    (hN : μ.cells.card = n + 1) :
    (seminormalRep q hq0 hq2 n hN).range = ⊤ :=
  seminormalRepOf_range_eq_top q q⁻¹ (mul_inv_cancel₀ hq0)
    (GenericParameter.notRootOfUnity_iff_genericUnits.mp hq2) n hN

end QOU.SchurWeyl

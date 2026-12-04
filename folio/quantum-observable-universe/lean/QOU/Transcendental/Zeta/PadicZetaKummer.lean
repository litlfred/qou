import MathlibExt.PadicZetaKummer
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues

/-!
# The `p`-adic zeta function from Kummer's congruences alone: the completion step

Fix a prime `p` and an even residue class `i` with `(p − 1) ∤ i`. Along the class
`k = i + (p − 1) n` the Euler-regularised values

`ζ*(1 − k) = −(1 − p^{k−1}) B_k / k = (1 − p^{k−1}) ζ(1 − k)`

satisfy Kummer's congruences (`KummerAdams.kummerCongruence`, proved for every prime
and every level): if `n ≡ n'` mod `p^{e−1}` then the values agree mod `p^e`. That is exactly
uniform continuity of `n ↦ ζ*(1 − k)` for the `p`-adic metric on `n`. The natural numbers are
dense in `ℤ_p` and `ℚ_p` is complete, so the map extends uniquely to a uniformly continuous
function on `ℤ_p`: the Kubota–Leopoldt branch `ζ_{p,i}`.

No complex analysis, no integral, no measure: the `p`-adic continuation of `ζ` is built from
congruences between Bernoulli numbers alone.

The congruence half (`Admissible`, `weight`, `padicNorm_zetaReg_weight_sub_le`) is algebraic and
lives in `MathlibExt.PadicZetaKummer`. This file holds only the non-archimedean completion
(density of `ℕ` in `ℤ_p`, completeness of `ℚ_p`) and the bridge to Mathlib's `riemannZeta`.

Archimedean step: none (p-adic completion only)

* `padicZeta p i : ℤ_[p] → ℚ_[p]`, the extension by density.
* `uniformContinuous_padicZeta`: it is uniformly continuous.
* `padicZeta_natCast`: at `s = n ∈ ℕ` it is `ζ*(1 − k)`, `k = i + (p − 1) n`.
* `padicZeta_unique`: it is the only continuous function with these values.
* `zetaReg_eq_riemannZeta`: `ζ*(1 − k) = (1 − p^{k−1}) · riemannZeta (1 − k)` in `ℂ`, so the
  interpolated values are Mathlib's `ζ` with the Euler factor at `p` removed.

The parameter is `s = n`, the position along the class; Washington's `L_p(1 − k, ω^i)` is the same
function read through `k = i + (p − 1) s`.

Reference: L. C. Washington, *Introduction to Cyclotomic Fields*, 2nd ed., GTM 83, §5.2 and
Cor. 5.14; T. Kubota, H.-W. Leopoldt, *Eine p-adische Theorie der Zetawerte I*, J. reine angew.
Math. 214/215 (1964).

Sorry-free, axiom-free.
-/

open Kummer PadicZetaKummer

namespace QOU.Transcendental.Zeta.PadicZetaKummer

variable {p : ℕ} [hp : Fact p.Prime] {i : ℕ}

variable (p i)

/-- The natural numbers inside `ℤ_p`. -/
def natPts : Set ℤ_[p] := Set.range (Nat.cast : ℕ → ℤ_[p])

lemma dense_natPts : Dense (natPts p) := PadicInt.denseRange_natCast

/-- `ℕ` carrying the `p`-adic pseudometric pulled back along `ℕ → ℤ_p`: the points of
`ℤ_p` that are named by a natural number, each carrying its name (no choice). -/
def NatP (_p : ℕ) : Type := ℕ

noncomputable instance : PseudoMetricSpace (NatP p) :=
  PseudoMetricSpace.induced (fun n : ℕ => (n : ℤ_[p])) inferInstance

/-- The inclusion `ℕ → ℤ_p`, on the named points. -/
noncomputable def natEmb : NatP p → ℤ_[p] := fun n : ℕ => (n : ℤ_[p])

/-- The Kummer values as a function on `ℕ ⊆ ℤ_p`. -/
noncomputable def onNat (n : NatP p) : ℚ_[p] :=
  (zetaReg p (weight p i (show ℕ from n)) : ℚ_[p])

variable {p i}

lemma onNat_eq (n : ℕ) : onNat p i (show NatP p from n) = (zetaReg p (weight p i n) : ℚ_[p]) :=
  rfl

lemma uniformInducing_val : IsUniformInducing (natEmb p) :=
  isUniformInducing_iff_uniformSpace.2 rfl

lemma denseRange_val : DenseRange (natEmb p) :=
  PadicInt.denseRange_natCast

/-- **Kummer = uniform continuity.** -/
theorem uniformContinuous_onNat (hi : Admissible p i) : UniformContinuous (onNat p i) := by
  rw [Metric.uniformContinuous_iff]
  intro ε hε
  have hp1 : (1 : ℝ) < p := by exact_mod_cast hp.out.one_lt
  obtain ⟨m, hm⟩ := exists_pow_lt_of_lt_one hε (inv_lt_one_of_one_lt₀ hp1)
  refine ⟨(p : ℝ) ^ (-(m : ℤ)), zpow_pos (by linarith) _, ?_⟩
  intro n n' hab
  change dist ((show ℕ from n : ℕ) : ℤ_[p]) ((show ℕ from n' : ℕ) : ℤ_[p]) < _ at hab
  change dist (zetaReg p (weight p i (show ℕ from n)) : ℚ_[p])
    (zetaReg p (weight p i (show ℕ from n')) : ℚ_[p]) < ε
  generalize (show ℕ from n) = n at hab ⊢
  generalize (show ℕ from n') = n' at hab ⊢
  rw [dist_eq_norm, ← Rat.cast_sub, Padic.eq_padicNorm]
  rw [dist_eq_norm] at hab
  have hdiv : ((p : ℤ) ^ m) ∣ ((n : ℤ) - n') := by
    rw [← PadicInt.norm_int_le_pow_iff_dvd]
    push_cast; exact hab.le
  have key := padicNorm_zetaReg_weight_sub_le hi (e := m + 1) (by omega)
    (by simpa using hdiv)
  calc ((padicNorm p (zetaReg p (weight p i n) - zetaReg p (weight p i n')) : ℚ) : ℝ)
      ≤ (((p : ℚ)⁻¹ ^ (m + 1) : ℚ) : ℝ) := by exact_mod_cast key
    _ ≤ ((p : ℝ)⁻¹) ^ m := by
        push_cast
        exact pow_le_pow_of_le_one (inv_nonneg.2 (Nat.cast_nonneg _))
          (inv_le_one_of_one_le₀ hp1.le) (Nat.le_succ m)
    _ < ε := hm

variable (p i)

/-- **The `p`-adic zeta function on the class `i`**, `ζ_{p,i} : ℤ_p → ℚ_p`: the extension by
density of `n ↦ ζ*(1 − (i + (p − 1) n))` from `ℕ` to `ℤ_p`. -/
noncomputable def padicZeta : ℤ_[p] → ℚ_[p] :=
  (uniformInducing_val.isDenseInducing denseRange_val).extend (onNat p i)

variable {p i}

/-- `ζ_{p,i}` is uniformly continuous on `ℤ_p`. -/
theorem uniformContinuous_padicZeta (hi : Admissible p i) : UniformContinuous (padicZeta p i) :=
  uniformContinuous_uniformly_extend uniformInducing_val denseRange_val (uniformContinuous_onNat hi)

theorem continuous_padicZeta (hi : Admissible p i) : Continuous (padicZeta p i) :=
  (uniformContinuous_padicZeta hi).continuous

/-- **Interpolation.** At `s = n ∈ ℕ`, `ζ_{p,i}(n) = ζ*(1 − k)` with `k = i + (p − 1) n`. -/
theorem padicZeta_natCast (hi : Admissible p i) (n : ℕ) :
    padicZeta p i (n : ℤ_[p]) = (zetaReg p (i + (p - 1) * n) : ℚ_[p]) := by
  have := uniformly_extend_of_ind uniformInducing_val denseRange_val (uniformContinuous_onNat hi)
    (show NatP p from n)
  exact this

/-- **Uniqueness.** `ζ_{p,i}` is the only continuous function on `ℤ_p` with these values on `ℕ`. -/
theorem padicZeta_unique (hi : Admissible p i) (f : ℤ_[p] → ℚ_[p]) (hf : Continuous f)
    (hval : ∀ n : ℕ, f n = (zetaReg p (i + (p - 1) * n) : ℚ_[p])) : f = padicZeta p i :=
  PadicInt.denseRange_natCast.equalizer hf (continuous_padicZeta hi)
    (funext fun n => by simp only [Function.comp_apply, hval, padicZeta_natCast hi])

/-- The regularised values are Mathlib's `ζ` at negative odd integers with the Euler factor at `p`
removed: for even `k ≥ 2`, `ζ*(1 − k) = (1 − p^{k−1}) · ζ(1 − k)`. -/
theorem zetaReg_eq_riemannZeta (p : ℕ) {k : ℕ} (hk : 2 ≤ k) (he : Even k) :
    (zetaReg p k : ℂ) = (1 - (p : ℂ) ^ (k - 1)) * riemannZeta (1 - k) := by
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  have hz := riemannZeta_neg_nat_eq_bernoulli j
  have hj : Odd j := by
    rcases he with ⟨r, hr⟩; exact ⟨r - 1, by omega⟩
  have h1 : (1 : ℂ) - ((j + 1 : ℕ) : ℂ) = -(j : ℂ) := by push_cast; ring
  rw [h1, hz, hj.neg_one_pow]
  simp only [zetaReg, Nat.add_sub_cancel]
  push_cast
  ring

end QOU.Transcendental.Zeta.PadicZetaKummer

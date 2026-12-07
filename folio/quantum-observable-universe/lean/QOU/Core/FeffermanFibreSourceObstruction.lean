/-
# The Fefferman fibre obstruction to the gravitational-coupling conjecture

Bean `qou-5fdx` (gravity route B, epic `qou-e5dy`, milestone `qou-0uga`). Thread "Derive the
Standard Model scope", 2026-12-07. Audit:
`docs/audits/2026-12-07-gravity-route-b-fibre-obstruction.md`.

`conj:gravitational-coupling-fefferman` asks for a coupling `κ` such that the Fefferman metric
`g_θ` on `C(M³)` satisfies `Ric − ½ R g = κ T^{(q)}`, with `T^{(q)}` the stress-energy of the gauge
and matter terms of `𝔖_q`. Those terms are built from fields on `M³`, pulled back along
`π : C(M³) → M³`.

**Statement.** Contract the Einstein equation with the null fibre generator `K = ∂_σ`. The metric
term drops (`g(K, K) = 0`), so `G(K, K) = κ T(K, K)`. On the Fefferman metric `G(K, K) = Ric(K, K)
= 1/2` (`sparling_graham_vacuum_einstein_obstruction`, contact twist). A stress tensor assembled
from covectors that annihilate `K` (pulled-back fields) and multiples of `g` has `T(K, K) = 0`.
So the equation `G + Λ g = κ T` has **no solution for any `κ` and any `Λ`** with such a source.
The source that does work is the rank-one term `½ ξ ⊗ ξ` of
`fefferman_einstein_rank_one_decomposition`, whose covector `ξ = σ_θ − (R_W/2) θ` has `ξ(K) = 1`:
it couples to the fibre.

Scope: the adapted coframe of `FeffermanLorentzianHorizonEntropy` (constant Webster curvature
Sasakian CR three-manifolds: `S³`, `ℍ¹`, `UT(Σ_Bring)`), which already refutes a statement
quantified over all compact strictly pseudoconvex `M³`. For general `M³` the same contraction
works with `Ric(K, K) > 0` from Sparling's characterisation (Graham 1987; Čap–Gover 2006), cited,
not formalised here.

Tier: standard Lorentzian algebra. No measured value enters.
-/
import QOU.Core.FeffermanLorentzianHorizonEntropy

namespace QOU.GravitySpacetime.FeffermanFibreSourceObstruction

open Matrix QOU.GravitySpacetime.FeffermanLorentzianHorizonEntropy

variable {K : Type*} [Field K]

/-- Value of a symmetric bilinear form on the null fibre generator `K = ∂_σ`. -/
def fibreValue (T : Matrix (Fin 4) (Fin 4) K) : K :=
  dotProduct fibreGenVec (T *ᵥ fibreGenVec)

theorem fibreValue_eq (T : Matrix (Fin 4) (Fin 4) K) : fibreValue T = T 1 1 := by
  simp [fibreValue, fibreGenVec, dotProduct, mulVec, Fin.sum_univ_four]

/-- A covector annihilates the fibre generator iff its `σ`-component vanishes; covectors pulled
back from `M³` have this property. -/
def AnnihilatesFibre (α : Fin 4 → K) : Prop := α 1 = 0

/-- The metric is null on the fibre. -/
theorem fibreValue_gram : fibreValue (feffermanGram (0 : K) 1 1) = 0 := by
  rw [fibreValue_eq]; simp [feffermanGram]

/-- `Ric(K, K) = 1/2` and `G(K, K) = 1/2` on the Fefferman metric. -/
theorem fibreValue_einstein (R_W : K) : fibreValue (feffermanEinstein R_W) = 1 / 2 := by
  rw [fibreValue_eq]
  simp [feffermanEinstein, feffermanRicci, feffermanGram]

/-- An outer product `α ⊗ β` vanishes on `(K, K)` as soon as one factor annihilates `K`. -/
theorem fibreValue_outer {α β : Fin 4 → K} (h : AnnihilatesFibre α ∨ AnnihilatesFibre β) :
    fibreValue (vecMulVec α β) = 0 := by
  rw [fibreValue_eq]
  rcases h with h | h <;> simp [vecMulVec, AnnihilatesFibre] at h ⊢ <;> simp [h]

/-- **Pulled-back stress tensors vanish on the fibre.** A finite combination of outer products of
covectors that annihilate `K`, plus a multiple of the metric, has `T(K, K) = 0`. -/
theorem fibreValue_pulledBack {ι : Type*} (s : Finset ι) (c : ι → K) (α β : ι → Fin 4 → K)
    (hα : ∀ i ∈ s, AnnihilatesFibre (α i)) (f : K) :
    fibreValue (∑ i ∈ s, c i • vecMulVec (α i) (β i) + f • feffermanGram (0 : K) 1 1) = 0 := by
  rw [fibreValue_eq]
  simp only [add_apply, smul_apply, Matrix.sum_apply, smul_eq_mul]
  have h1 : ∀ i ∈ s, c i * vecMulVec (α i) (β i) 1 1 = 0 := by
    intro i hi
    have := hα i hi
    simp [vecMulVec, AnnihilatesFibre] at this ⊢
    simp [this]
  rw [Finset.sum_eq_zero h1]
  simp [feffermanGram]

/-- **Necessary condition.** If `G + Λ g = κ T` on the Fefferman metric, then `κ T(K, K) = 1/2`. -/
theorem kappa_fibreValue_of_einstein (R_W κ Λ : K) (T : Matrix (Fin 4) (Fin 4) K)
    (h : feffermanEinstein R_W + Λ • feffermanGram (0 : K) 1 1 = κ • T) :
    κ * fibreValue T = 1 / 2 := by
  have hK := congr_arg (fun M : Matrix (Fin 4) (Fin 4) K => M 1 1) h
  simp [feffermanEinstein, feffermanRicci, feffermanGram] at hK
  rw [fibreValue_eq]
  simpa using hK.symm

/-- **The obstruction.** No coupling `κ` and no cosmological term `Λ` make the Fefferman metric
satisfy `G + Λ g = κ T` for a source with `T(K, K) = 0`. -/
theorem no_einstein_of_fibreValue_zero (h2 : (2 : K) ≠ 0) (R_W κ Λ : K)
    (T : Matrix (Fin 4) (Fin 4) K) (hT : fibreValue T = 0) :
    feffermanEinstein R_W + Λ • feffermanGram (0 : K) 1 1 ≠ κ • T := by
  intro h
  have := kappa_fibreValue_of_einstein R_W κ Λ T h
  rw [hT, mul_zero] at this
  exact div_ne_zero one_ne_zero h2 this.symm

/-- In particular, no source assembled from pulled-back fields works, for any `κ` and `Λ`. -/
theorem no_einstein_pulledBack (h2 : (2 : K) ≠ 0) (R_W κ Λ : K) {ι : Type*} (s : Finset ι)
    (c : ι → K) (α β : ι → Fin 4 → K) (hα : ∀ i ∈ s, AnnihilatesFibre (α i)) (f : K) :
    feffermanEinstein R_W + Λ • feffermanGram (0 : K) 1 1 ≠
      κ • (∑ i ∈ s, c i • vecMulVec (α i) (β i) + f • feffermanGram (0 : K) 1 1) :=
  no_einstein_of_fibreValue_zero h2 R_W κ Λ _ (fibreValue_pulledBack s c α β hα f)

/-- The source that works is fibre-coupled: the covector `ξ = σ_θ − (R_W/2) θ` of the rank-one
decomposition takes the value `1` on `K`. -/
theorem waveCovec_on_fibre (R_W : K) : dotProduct (feffermanWaveCovec R_W) fibreGenVec = 1 := by
  simp [feffermanWaveCovec, fibreGenVec, dotProduct, Fin.sum_univ_four]

/-- `ξ` does not annihilate the fibre. -/
theorem waveCovec_not_annihilates (R_W : K) : ¬ AnnihilatesFibre (feffermanWaveCovec R_W) := by
  simp [AnnihilatesFibre, feffermanWaveCovec]

end QOU.GravitySpacetime.FeffermanFibreSourceObstruction

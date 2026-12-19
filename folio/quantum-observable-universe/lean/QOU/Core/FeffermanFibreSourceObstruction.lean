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

**Ring-first (owner ruling 2026-12-07).** Everything here is over a commutative ring `R`. The
Fefferman value `Ric(K, K) = 1/2` enters as the hypothesis `2 · G(K, K) = 1`, which is what
`FeffermanLorentzianHorizonEntropy.sparling_graham_vacuum_einstein_obstruction` proves over a
field (`G(K, K) = Ric(K, K)` because `g(K, K) = 0`). The metric is the ring-generic
`feffermanGram`.

Tier: standard Lorentzian algebra. No measured value enters.
-/
import QOU.Core.FeffermanLorentzianHorizonEntropy

namespace QOU.GravitySpacetime.FeffermanFibreSourceObstruction

open Matrix QOU.GravitySpacetime.FeffermanLorentzianHorizonEntropy

variable {R : Type*} [CommRing R]

/-- Value of a bilinear form on the null fibre generator `K = ∂_σ`. -/
def fibreValue (T : Matrix (Fin 4) (Fin 4) R) : R :=
  dotProduct fibreGenVec (T *ᵥ fibreGenVec)

theorem fibreValue_eq (T : Matrix (Fin 4) (Fin 4) R) : fibreValue T = T 1 1 := by
  simp [fibreValue, fibreGenVec, dotProduct, mulVec, Fin.sum_univ_four]

/-- A covector annihilates the fibre generator iff its `σ`-component vanishes; covectors pulled
back from `M³` have this property. -/
def AnnihilatesFibre (α : Fin 4 → R) : Prop := α 1 = 0

/-- The Fefferman metric is null on the fibre, for every Reeb shift and Levi form. -/
theorem fibreValue_gram (cR ℓ₁ ℓ₂ : R) : fibreValue (feffermanGram cR ℓ₁ ℓ₂) = 0 := by
  rw [fibreValue_eq]; simp [feffermanGram]

/-- An outer product `α ⊗ β` vanishes on `(K, K)` as soon as one factor annihilates `K`. -/
theorem fibreValue_outer {α β : Fin 4 → R} (h : AnnihilatesFibre α ∨ AnnihilatesFibre β) :
    fibreValue (vecMulVec α β) = 0 := by
  rw [fibreValue_eq]
  rcases h with h | h <;> simp [vecMulVec, AnnihilatesFibre] at h ⊢ <;> simp [h]

/-- **Pulled-back stress tensors vanish on the fibre.** A finite combination of outer products of
covectors that annihilate `K`, plus a multiple of the metric, has `T(K, K) = 0`. -/
theorem fibreValue_pulledBack {ι : Type*} (s : Finset ι) (c : ι → R) (α β : ι → Fin 4 → R)
    (hα : ∀ i ∈ s, AnnihilatesFibre (α i)) (f cR ℓ₁ ℓ₂ : R) :
    fibreValue (∑ i ∈ s, c i • vecMulVec (α i) (β i) + f • feffermanGram cR ℓ₁ ℓ₂) = 0 := by
  rw [fibreValue_eq]
  simp only [add_apply (A := _), Matrix.sum_apply,
    (smul_apply : ∀ (r : R) (A : Matrix (Fin 4) (Fin 4) R) i j, (r • A) i j = r • A i j),
    smul_eq_mul]
  have h1 : ∀ i ∈ s, c i * vecMulVec (α i) (β i) 1 1 = 0 := by
    intro i hi
    have := hα i hi
    simp [vecMulVec, AnnihilatesFibre] at this ⊢
    simp [this]
  rw [Finset.sum_eq_zero h1]
  simp [feffermanGram]

/-- **Necessary condition.** If `G + Λ g = κ T` with `g` the Fefferman metric, then
`G(K, K) = κ T(K, K)`. -/
theorem fibreValue_of_einstein (G T : Matrix (Fin 4) (Fin 4) R) (κ Λ cR ℓ₁ ℓ₂ : R)
    (h : G + Λ • feffermanGram cR ℓ₁ ℓ₂ = κ • T) :
    fibreValue G = κ * fibreValue T := by
  have hK := congr_arg (fun M : Matrix (Fin 4) (Fin 4) R => M 1 1) h
  simp [feffermanGram] at hK
  rw [fibreValue_eq, fibreValue_eq]
  exact hK

/-- **The obstruction.** If `2 · G(K, K) = 1` (the Fefferman value `Ric(K, K) = 1/2`) and the
ring is nontrivial, no `κ` and no `Λ` give `G + Λ g = κ T` for a source with `T(K, K) = 0`. -/
theorem no_einstein_of_fibreValue_zero [Nontrivial R] (G T : Matrix (Fin 4) (Fin 4) R)
    (hG : 2 * fibreValue G = 1) (κ Λ cR ℓ₁ ℓ₂ : R) (hT : fibreValue T = 0) :
    G + Λ • feffermanGram cR ℓ₁ ℓ₂ ≠ κ • T := by
  intro h
  have := fibreValue_of_einstein G T κ Λ cR ℓ₁ ℓ₂ h
  rw [this, hT, mul_zero, mul_zero] at hG
  exact zero_ne_one hG

/-- In particular, no source assembled from pulled-back fields works, for any `κ` and `Λ`. -/
theorem no_einstein_pulledBack [Nontrivial R] (G : Matrix (Fin 4) (Fin 4) R)
    (hG : 2 * fibreValue G = 1) (κ Λ cR ℓ₁ ℓ₂ : R) {ι : Type*} (s : Finset ι)
    (c : ι → R) (α β : ι → Fin 4 → R) (hα : ∀ i ∈ s, AnnihilatesFibre (α i)) (f : R) :
    G + Λ • feffermanGram cR ℓ₁ ℓ₂ ≠
      κ • (∑ i ∈ s, c i • vecMulVec (α i) (β i) + f • feffermanGram cR ℓ₁ ℓ₂) :=
  no_einstein_of_fibreValue_zero G _ hG κ Λ cR ℓ₁ ℓ₂ (fibreValue_pulledBack s c α β hα f cR ℓ₁ ℓ₂)

/-- The fibre-coupled covector `ξ = σ_θ − h R_W θ` (with `h` standing for `1/2`, so `ξ` is the
wave covector `feffermanWaveCovec R_W` of the rank-one decomposition). -/
def waveCovecRing (h R_W : R) : Fin 4 → R := ![-(h * R_W), 1, 0, 0]

/-- `ξ(K) = 1`: the source that solves the equation couples to the fibre. -/
theorem waveCovecRing_on_fibre (h R_W : R) : dotProduct (waveCovecRing h R_W) fibreGenVec = 1 := by
  simp [waveCovecRing, fibreGenVec, dotProduct, Fin.sum_univ_four]

/-- `ξ` does not annihilate the fibre (nontrivial ring). -/
theorem waveCovecRing_not_annihilates [Nontrivial R] (h R_W : R) :
    ¬ AnnihilatesFibre (waveCovecRing h R_W) := by
  simp [AnnihilatesFibre, waveCovecRing]

end QOU.GravitySpacetime.FeffermanFibreSourceObstruction

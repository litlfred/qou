import QOU.PreTranscription.T2FureyCayleyDicksonAether
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Module

/-!
# Stage `T2`: the two Cayley–Dickson parameters of the doubled aether are not choices

`T2FureyCayleyDicksonAether` doubles the aether `k_q = K[x]/(x² − δx + 1)` twice, with parameters
`γ` (`CD2 K δ γ`) and `γ'` (`CD3 K δ γ γ'`). This file shows that, once the aether is split by a root
with `h = q − q⁻¹` a unit (two-strand chirality), the parameters can be rescaled by any unit, so the
twice-doubled aether does not depend on them up to isomorphism.

* `resc2_mul`, `resc2_conj`, `resc2_bijective`: for `z` in the aether, `(a, b) ↦ (a, b z)` is a
  multiplicative, conjugation-preserving map `CD2 K δ (γ N(z)) → CD2 K δ γ`, bijective when `z` is
  invertible.
* `resc23_mul`, `resc23_bijective`: the same map applied to both halves is multiplicative
  `CD3 K δ (γ N(z)) γ' → CD3 K δ γ γ'`, bijective when `z` is invertible.
* `resc3_mul`, `resc3_bijective`: for `y` in the quaternion step, `(p, s) ↦ (p, y s)` is multiplicative
  `CD3 K δ γ (γ' N(y)) → CD3 K δ γ γ'`, bijective when `y` is invertible.
* `norm_surj`, `norm_unit_invertible`: with `q q⁻¹ = 1` and `h` a unit, every `u ∈ K` is the norm of an
  aether element, and an element of unit norm is invertible.

* `classical_braid_defect`: the braiding read off the classical (cross-product) split of the triple,
  `2R = h + δ τ` with `τ` the flip, satisfies the braid relation only up to `δ h² (τ₁ − τ₂)`: the
  `gl₃` Hecke braiding is **not** obtained from the classical triple unless `δ h² = 0`, i.e. `q² = ±1`.

So for units `γ, γ'` the algebras `CD3 K δ γ γ'` and `CD3 K δ 1 1` are isomorphic: choose `z` with
`N(z) = γ` and `y = (z', 0)` with `N(z') = γ'`. The colour triple of `T2OctonionColourTriple` therefore
carries no choice of `γ, γ'`.

Ring-first: `[CommRing K]`, no `Matrix`, no division, no `sorry`.

## References

* [springer-veldkamp2000] T. A. Springer, F. D. Veldkamp, *Octonions, Jordan Algebras and Exceptional
  Groups*, Springer 2000, §1.5–1.6 (doubling; the parameter matters only up to norms).
-/

set_option autoImplicit false
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

namespace QOU.PreTranscription.T2OctonionDoublingRescale

open QOU.PreTranscription.T2FureyCayleyDicksonAether

variable {K : Type*} [CommRing K] {δ γ γ' : K}

/-- `(a, b) ↦ (a, b z)`, from the doubling with parameter `γ N(z)` to the one with `γ`. -/
def resc2 (z : Aeth K δ) (u : CD2 K δ (γ * Aeth.norm z)) : CD2 K δ γ := ⟨u.fst, Aeth.mul u.snd z⟩

/-- The same map on both halves of the octonion step. -/
def resc23 (z : Aeth K δ) (u : CD3 K δ (γ * Aeth.norm z) γ') : CD3 K δ γ γ' :=
  ⟨resc2 z u.fst, resc2 z u.snd⟩

/-- `(p, s) ↦ (p, y s)`, from the doubling with parameter `γ' N(y)` to the one with `γ'`. -/
def resc3 (y : CD2 K δ γ) (u : CD3 K δ γ (γ' * CD2.norm y)) : CD3 K δ γ γ' :=
  ⟨u.fst, CD2.mul y u.snd⟩

theorem resc2_mul (z : Aeth K δ) (u v : CD2 K δ (γ * Aeth.norm z)) :
    resc2 z (CD2.mul u v) = CD2.mul (resc2 z u) (resc2 z v) := by
  ext <;> simp only [resc2, CD2.mul, Aeth.sub, Aeth.mul, Aeth.smul, Aeth.conj, Aeth.add,
    Aeth.norm] <;> ring

theorem resc2_conj (z : Aeth K δ) (u : CD2 K δ (γ * Aeth.norm z)) :
    resc2 z (CD2.conj u) = CD2.conj (resc2 z u) := by
  ext <;> simp only [resc2, CD2.conj, Aeth.mul, Aeth.neg, Aeth.conj] <;> ring

set_option maxHeartbeats 4000000 in
theorem resc23_mul (z : Aeth K δ) (u v : CD3 K δ (γ * Aeth.norm z) γ') :
    resc23 z (CD3.mul u v) = CD3.mul (resc23 z u) (resc23 z v) := by
  ext <;> simp only [resc23, resc2, CD3.mul, CD2.sub, CD2.smul, CD2.add, CD2.mul, CD2.conj,
    Aeth.sub, Aeth.mul, Aeth.smul, Aeth.conj, Aeth.add, Aeth.neg, Aeth.norm] <;> ring

set_option maxHeartbeats 4000000 in
theorem resc3_mul (y : CD2 K δ γ) (u v : CD3 K δ γ (γ' * CD2.norm y)) :
    resc3 y (CD3.mul u v) = CD3.mul (resc3 y u) (resc3 y v) := by
  ext <;> simp only [resc3, CD3.mul, CD2.sub, CD2.smul, CD2.add, CD2.mul, CD2.conj, CD2.norm,
    Aeth.sub, Aeth.mul, Aeth.smul, Aeth.conj, Aeth.add, Aeth.neg, Aeth.norm] <;> ring

theorem resc2_bijective (z z' : Aeth K δ) (hz : Aeth.mul z z' = Aeth.one) :
    Function.Bijective (resc2 (γ := γ) z) := by
  have assoc : ∀ a b c : Aeth K δ, Aeth.mul (Aeth.mul a b) c = Aeth.mul a (Aeth.mul b c) := by
    intro a b c; ext <;> simp only [Aeth.mul] <;> ring
  have mul_one : ∀ a : Aeth K δ, Aeth.mul a Aeth.one = a := by
    intro a; ext <;> simp only [Aeth.mul, Aeth.one, Aeth.ofK] <;> ring
  constructor
  · intro u v huv
    have hs := congrArg CD2.snd huv
    have hf := congrArg CD2.fst huv
    simp only [resc2] at hs hf
    have key : u.snd = v.snd := by
      have := congrArg (fun w => Aeth.mul w z') hs
      simp only [assoc, hz, mul_one] at this
      exact this
    exact CD2.ext hf key
  · intro w
    refine ⟨⟨w.fst, Aeth.mul w.snd z'⟩, ?_⟩
    have e : Aeth.mul (Aeth.mul w.snd z') z = w.snd := by
      have hc : Aeth.mul z' z = Aeth.one := by
        rw [← hz]; ext <;> simp only [Aeth.mul] <;> ring
      rw [assoc, hc, mul_one]
    simp only [resc2, e]

theorem resc3_bijective (y y' : CD2 K δ γ) (hy : CD2.mul y y' = CD2.one)
    (hy' : CD2.mul y' y = CD2.one) :
    Function.Bijective (resc3 (γ' := γ') y) := by
  have assoc : ∀ a b c : CD2 K δ γ, CD2.mul (CD2.mul a b) c = CD2.mul a (CD2.mul b c) := by
    intro a b c
    ext <;> simp only [CD2.mul, Aeth.sub, Aeth.mul, Aeth.smul, Aeth.conj, Aeth.add] <;> ring
  have one_mul : ∀ a : CD2 K δ γ, CD2.mul CD2.one a = a := by
    intro a
    ext <;> simp only [CD2.mul, CD2.one, CD2.ofK, Aeth.sub, Aeth.mul, Aeth.smul, Aeth.conj,
      Aeth.add, Aeth.ofK, Aeth.zero] <;> ring
  constructor
  · intro u v huv
    have hs := congrArg CD3.snd huv
    have hf := congrArg CD3.fst huv
    simp only [resc3] at hs hf
    have key : u.snd = v.snd := by
      have := congrArg (CD2.mul y') hs
      rwa [← assoc, ← assoc, hy', one_mul, one_mul] at this
    exact CD3.ext hf key
  · intro w
    refine ⟨⟨w.fst, CD2.mul y' w.snd⟩, ?_⟩
    simp only [resc3]
    rw [← assoc, hy, one_mul]

theorem resc23_bijective (z z' : Aeth K δ) (hz : Aeth.mul z z' = Aeth.one) :
    Function.Bijective (resc23 (γ := γ) (γ' := γ') z) := by
  obtain ⟨hi, hs⟩ := resc2_bijective (γ := γ) z z' hz
  constructor
  · intro u v huv
    have h1 := hi (congrArg CD3.fst huv)
    have h2 := hi (congrArg CD3.snd huv)
    exact CD3.ext h1 h2
  · intro w
    obtain ⟨a, ha⟩ := hs w.fst
    obtain ⟨b, hb⟩ := hs w.snd
    exact ⟨⟨a, b⟩, by simp only [resc23, ha, hb]⟩

/-- **Every element is a norm** of the split aether, once `h = q − q⁻¹` is a unit. -/
theorem norm_surj (q qi hi u : K) (hq : q * qi = 1) (hh : (q - qi) * hi = 1) :
    Aeth.norm (⟨1 - (u - 1) * hi * qi, (u - 1) * hi⟩ : Aeth K (q + qi)) = u := by
  simp only [Aeth.norm]
  grind

/-- An aether element whose norm is a unit is invertible, with inverse `z̄ / N(z)`. -/
theorem norm_unit_invertible (z : Aeth K δ) (n : K) (hn : Aeth.norm z * n = 1) :
    Aeth.mul z (Aeth.smul n (Aeth.conj z)) = Aeth.one := by
  ext <;> simp only [Aeth.mul, Aeth.smul, Aeth.conj, Aeth.one, Aeth.ofK, Aeth.norm] at hn ⊢ <;>
    grind

/-- **The classical triple carries no Hecke braiding.** In any `K`-algebra, if `τ₁, τ₂` are involutions
satisfying the braid relation, then `Rᵢ = h + δ τᵢ` (twice the operator acting by `q` on the symmetric and
`−q⁻¹` on the antisymmetric part, when `δ = q + q⁻¹`, `h = q − q⁻¹`) has braid defect `δ h² (τ₁ − τ₂)`. -/
theorem classical_braid_defect {A : Type*} [Ring A] [Algebra K A] (δ h : K) (τ₁ τ₂ : A)
    (h1 : τ₁ * τ₁ = 1) (h2 : τ₂ * τ₂ = 1) (hb : τ₁ * τ₂ * τ₁ = τ₂ * τ₁ * τ₂) :
    (h • (1 : A) + δ • τ₁) * (h • (1 : A) + δ • τ₂) * (h • (1 : A) + δ • τ₁) -
      (h • (1 : A) + δ • τ₂) * (h • (1 : A) + δ • τ₁) * (h • (1 : A) + δ • τ₂) =
      (δ * h ^ 2) • (τ₁ - τ₂) := by
  have h1' : τ₁ * (τ₁ * τ₂) = τ₂ := by rw [← mul_assoc, h1, one_mul]
  have h2' : τ₂ * (τ₂ * τ₁) = τ₁ := by rw [← mul_assoc, h2, one_mul]
  have hb' : τ₁ * (τ₂ * τ₁) = τ₂ * (τ₁ * τ₂) := by simpa [mul_assoc] using hb
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul,
    mul_assoc, h1, h2, h1', h2', hb']
  simp only [smul_sub, smul_add]
  module

end QOU.PreTranscription.T2OctonionDoublingRescale

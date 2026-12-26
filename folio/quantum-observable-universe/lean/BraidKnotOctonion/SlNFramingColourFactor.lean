import BraidKnotOctonion.ColourChannels
import BraidKnotOctonion.AntisymmetriserFullTwist

/-!
# The `𝔰𝔩_N` framing and the one-gluon colour factors

`R` is a commutative ring, `V = R^N`, `N = m + 1`, `q * qi = 1`, `Ř` the braiding of `U_q(𝔤𝔩_N)` on
`V ⊗ V`, `ν` the inverse of `N` in `R`, `x` an `N`-th root of `q` and `c` its inverse, `c = q^{-1/N}`.

* `slN_colour_framing`: `c Ř` acts on the symmetric channel as `x^{N-1}` and on the antisymmetric one as
  `-c^{N+1}`; the operator `Σ gT a b ⊗ gT b a` of the Casimir of `𝔰𝔩_N` acts on the two classical channels
  as `2 c_S = 1 - ν` and `2 c_A = -1 - ν`; `N · 2 c_S = N - 1`, `N · 2 c_A = -(N + 1)`; and `c_A = -2 c_S`
  exactly when `N = 3`.
* `channels`: if `q + qi` is a unit the two channels are free, complementary eigenspaces of `Ř`.
* `rescale_hecke`: rescaling preserves the quadratic relation.
* `forced_framing_eq_inv`: over an ordered commutative ring `c > 0` makes the monodromy of `V` around
  `Λ^N V` trivial exactly when `c x = 1`.

-- Ref: [kassel1995] Kassel, *Quantum Groups*, ch. VIII (Jimbo R-matrix)
-/

namespace QOU.Braiding.SlNFraming

open QOU.OrientedSkein.GLn TensorProduct QOU.SchurWeyl.HeckeInclusion

universe u

section Generic

variable {R : Type u} [CommRing R]

/-- `c_A = -2 c_S` exactly when `N = 3`. -/
theorem sl_ratio_eq_two_iff {N ν : R} (hν : N * ν = 1) : -1 - ν = -2 * (1 - ν) ↔ N = 3 := by
  constructor
  · intro h
    linear_combination N * h + 3 * hν
  · rintro rfl
    linear_combination -hν

/-- The same with a quotient: if `N` and `N - 1` are units, `(1 + 1/N) / (1 - 1/N) = 2` exactly when `N = 3`. -/
theorem sl_ratio_inverse_eq_two_iff {N : R} (hN : IsUnit N) (hN1 : IsUnit (N - 1)) :
    (1 + Ring.inverse N) * Ring.inverse (1 - Ring.inverse N) = 2 ↔ N = 3 := by
  have e := Ring.mul_inverse_cancel _ hN
  have hu : IsUnit (1 - Ring.inverse N) := by
    have h : 1 - Ring.inverse N = (N - 1) * Ring.inverse N := by linear_combination -e
    rw [h]
    exact hN1.mul hN.ringInverse
  rw [eq_comm, Ring.eq_mul_inverse_iff_mul_eq _ _ _ hu, ← sl_ratio_eq_two_iff e]
  constructor <;> intro h <;> linear_combination h

/-- Rescaling preserves a quadratic relation. -/
theorem rescale_hecke {A : Type*} [Ring A] [Algebra R A] (σ : A) (a b c : R)
    (h : (σ - algebraMap R A a) * (σ - algebraMap R A b) = 0) :
    (c • σ - algebraMap R A (c * a)) * (c • σ - algebraMap R A (c * b)) = 0 := by
  have e : ∀ t, c • σ - algebraMap R A (c * t) = c • (σ - algebraMap R A t) := fun t => by
    rw [smul_sub, Algebra.smul_def c (algebraMap R A t), map_mul]
  rw [e, e, smul_mul_smul_comm, h, smul_zero]

variable {q qi c x ν : R}

/-- **The `𝔰𝔩_N` framing reproduces the colour factors.** -/
theorem slN_colour_framing (h : q * qi = 1) (m : ℕ) (hν : ((m + 1 : ℕ) : R) * ν = 1)
    (hq : x ^ (m + 1) = q) (hc : c * x = 1) :
    (∀ i j : Fin (m + 1), (c • (S (n := m + 1) q qi).hom) (chan q (i, j))
        = (if i ≤ j then x ^ m else -c ^ (m + 2)) • chan q (i, j)) ∧
      (∀ i j : Fin (m + 1), (∑ a, ∑ b, TensorProduct.map (gT ν a b) (gT ν b a)) (chan (1 : R) (i, j))
        = (if i ≤ j then 1 - ν else -1 - ν) • chan (1 : R) (i, j)) ∧
      (∑ a : Fin (m + 1), ∑ b, gT ν a b ∘ₗ gT ν b a = (((m + 1 : ℕ) : R) - ν) • LinearMap.id) ∧
      (∑ a : Fin (m + 1), ∑ b, leib (gT ν a b) ∘ₗ leib (gT ν b a)
        = (2 * (((m + 1 : ℕ) : R) - ν)) • LinearMap.id
          + (2 : R) • ∑ a, ∑ b, TensorProduct.map (gT ν a b) (gT ν b a)) ∧
      ((m + 1 : ℕ) : R) * (1 - ν) = m ∧ ((m + 1 : ℕ) : R) * (-1 - ν) = -((m + 2 : ℕ) : R) ∧
      (-1 - ν = -2 * (1 - ν) ↔ ((m + 1 : ℕ) : R) = 3) := by
  have hcp : ∀ k : ℕ, c ^ k * x ^ k = 1 := fun k => by rw [← mul_pow, hc, one_pow]
  have hcq : c * q = x ^ m := by
    rw [← hq, pow_succ]; linear_combination x ^ m * hc
  have hqi : c * qi = c ^ (m + 2) := by
    have h1 : qi = c ^ (m + 1) := by
      have h2 := hcp (m + 1)
      rw [hq] at h2
      linear_combination c ^ (m + 1) * h - qi * h2
    rw [h1]; ring
  refine ⟨fun i j => ?_, fun i j => ?_, casimir_V ν hν, ?_, ?_, ?_, sl_ratio_eq_two_iff hν⟩
  · rw [LinearMap.smul_apply]
    split_ifs with hij
    · rw [chan_sym q qi h i j hij, smul_smul, hcq]
    · rw [chan_anti q qi h i j (not_le.mp hij), smul_smul, mul_neg, hqi]
  · rw [exchange ν hν]
    exact exchange_chan ν i j
  · rw [casimir_VV ν hν, exchange ν hν]
  · push_cast at hν ⊢; linear_combination -hν
  · push_cast at hν ⊢; linear_combination -hν

/-- **The two channels.** If `q + qi` is a unit, the channel vectors are a basis of `V ⊗ V`; those with
`i ≤ j` span `ker (Ř - q)`, those with `j < i` span `ker (Ř + qi)`. -/
theorem channels {n : ℕ} (h : q * qi = 1) (hu : IsUnit (q + qi)) :
    (∃ B : Module.Basis (Fin n × Fin n) R (XX R n), ⇑B = chan q) ∧
      LinearMap.ker ((S (n := n) q qi).hom - q • LinearMap.id)
        = Submodule.span R (chan q '' {p | p.1 ≤ p.2}) ∧
      LinearMap.ker ((S (n := n) q qi).hom - (-qi) • LinearMap.id)
        = Submodule.span R (chan q '' {p | p.2 < p.1}) :=
  ⟨⟨chanBasis q qi h hu, funext (chanBasis_apply q qi h hu)⟩, ker_sub q qi h hu, ker_add q qi h hu⟩

end Generic

section Ordered

variable {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {q qi c x : R}

/-- **The framing is forced.** With `q = x^N`, `x > 0`, a scalar `c > 0` makes the monodromy of `V` around
`Λ^N V` under `c Ř` the identity exactly when `c x = 1`, that is `c = q^{-1/N}`. -/
theorem forced_framing_eq_inv (h : q * qi = 1) (m : ℕ) (hc : 0 < c) (hx : 0 < x)
    (hq : x ^ (m + 1) = q) :
    (∀ v : P R (m + 1) (m + 2), ((crossing (n := m + 1) q qi h).heckeAction (m + 1)
        (around (fun i => c • sg q qi (m + 1) i) (m + 1))).asHom.hom
      (((crossing (n := m + 1) q qi h).heckeAction (m + 1)
        (heckeIncl R q qi m (antisymm q qi m))).asHom.hom v)
      = ((crossing (n := m + 1) q qi h).heckeAction (m + 1)
        (heckeIncl R q qi m (antisymm q qi m))).asHom.hom v) ↔ c * x = 1 :=
  monodromy_trivial_iff h m hc hx hq

end Ordered

end QOU.Braiding.SlNFraming

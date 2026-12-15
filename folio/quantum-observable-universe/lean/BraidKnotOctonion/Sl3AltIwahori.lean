import BraidKnotOctonion.MurphyFirstRowIdeal
import HeckeTemperleyLieb.HeckeCarrierEquiv
import HeckeTemperleyLieb.Sl3AltFirstColumn

/-!
# From the skein presentation at `(q, qi)` to the Iwahori presentation at `Q = qi²`

Issue #13014, step 4 (2b). The `𝔰𝔩₃` tower is written in the skein presentation
`σ² = (q − qi)σ + q·qi`, where `Alt₄` is the `q`-antisymmetriser. The Murphy basis lives in the
Iwahori presentation `T² = (Q − 1)T + Q`, where `x₄` is the symmetriser. The map between them
sends `σ_i ↦ −q · T_i` with `Q = qi²`. It is the composite of two isomorphisms, each built over
any commutative ring with `q · qi = 1`:

* `signFlip`: `H(q, qi) ≃ H(qi, q)`, `σ_i ↦ −σ_i`. Swapping the two eigenvalues `q` and `−qi`
  of a generator is the sign twist; the braid and far-commutation relations are homogeneous of
  odd and even degree, so the sign passes through them.
* `QOU.SchurWeyl.carrierEquiv` at `c = q`, `d = qi`, `Q = qi²`: `σ_i ↦ q · T_i`.

Under the composite, `−qi · σ_i ↦ T_i`, so the antisymmetriser factor `1 − qi σ_i` goes to the
symmetriser factor `1 + T_i`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.Sl3AltIwahori

open QOU.SchurWeyl
open QOU.Hecke (IwahoriHecke)

variable (R : Type*) [CommRing R] (q qi : R) (n : ℕ)

/-- **The sign twist** `σ_i ↦ −σ_i`, from `H(q, qi)` to `H(qi, q)`. -/
noncomputable def signFlipHom : Hecke R q qi n →ₐ[R] Hecke R qi q n :=
  Hecke.lift R q qi n (fun i => -Hecke.σ R qi q n i)
    (by
      intro i
      rw [neg_mul_neg, Hecke.σ_quadratic]
      simp only [smul_neg, neg_smul]
      rw [show qi - q = -(q - qi) by ring, neg_smul, mul_comm qi q])
    (by
      intro i hi
      simp only [neg_mul_neg, mul_neg, neg_mul]
      rw [Hecke.σ_braid])
    (by
      intro i j hij
      simp only [neg_mul_neg]
      exact Hecke.σ_commute R qi q n i j hij)

@[simp] theorem signFlipHom_σ (i : Fin n) :
    signFlipHom R q qi n (Hecke.σ R q qi n i) = -Hecke.σ R qi q n i := by
  simp [signFlipHom, Hecke.lift_σ]

/-- The sign twist is an isomorphism: it is its own inverse up to swapping the parameters. -/
noncomputable def signFlip : Hecke R q qi n ≃ₐ[R] Hecke R qi q n :=
  AlgEquiv.ofAlgHom (signFlipHom R q qi n) (signFlipHom R qi q n)
    (Hecke.hom_ext R qi q n fun i => by simp)
    (Hecke.hom_ext R q qi n fun i => by simp)

variable {q qi}

/-- **Skein at `(q, qi)` is Iwahori at `qi²`**, `σ_i ↦ −q · T_i`, over any commutative ring with
`q · qi = 1`. -/
noncomputable def toIwahoriSq (hqi : q * qi = 1) : Hecke R q qi n ≃ₐ[R] IwahoriHecke R (qi ^ 2) n :=
  (signFlip R q qi n).trans
    (carrierEquiv R qi q (qi ^ 2) q qi n
      (by linear_combination qi * hqi)
      (by linear_combination (q * qi) * hqi)
      (by linear_combination hqi))

theorem toIwahoriSq_σ (hqi : q * qi = 1) (i : Fin n) :
    toIwahoriSq R n hqi (Hecke.σ R q qi n i) = -(q • QOU.Hecke.IwahoriHecke.σ R (qi ^ 2) n i) := by
  simp [toIwahoriSq, signFlip, carrierEquiv, toIwahori, Hecke.lift_σ]

/-- `qi²` is invertible, with inverse `q²`. -/
def invertibleSq (hqi : q * qi = 1) : Invertible (qi ^ 2) :=
  ⟨q ^ 2, by linear_combination (q * qi + 1) * hqi, by linear_combination (q * qi + 1) * hqi⟩

/-! ### `Alt₄` goes to the product of the three symmetriser coset sums -/

section AltImage

open QOU.MassTheory.BridgeASl3Tower HeckeTemperleyLieb.Sl3AltFirstColumn

variable (q qi)

/-- The normalised skein generator `t_i = −qi · σ_i`, which goes to `T_i`. -/
noncomputable def t (i : Fin n) : Hecke R q qi n := (-qi) • Hecke.σ R q qi n i

/-- **`Alt₄` as a product of coset sums** in the normalised generators:
`Alt₄ = (1 + t₀ + t₁t₀ + t₂t₁t₀)(1 + t₁ + t₂t₁)(1 + t₂)`. -/
theorem alt4_eq_prod :
    alt4 q qi = (1 + t R q qi 3 0 + t R q qi 3 1 * t R q qi 3 0
        + t R q qi 3 2 * (t R q qi 3 1 * t R q qi 3 0))
      * ((1 + t R q qi 3 1 + t R q qi 3 2 * t R q qi 3 1) * (1 + t R q qi 3 2)) := by
  simp only [alt4, A123, F, t, smul_mul_assoc, mul_smul_comm, smul_smul, mul_add, add_mul,
    sub_mul, mul_sub, one_mul, mul_one, mul_assoc]
  module

variable {q qi}

theorem toIwahoriSq_t (hqi : q * qi = 1) (i : Fin n) :
    toIwahoriSq R n hqi (t R q qi n i) = QOU.Hecke.IwahoriHecke.σ R (qi ^ 2) n i := by
  rw [t, map_smul, toIwahoriSq_σ, smul_neg, neg_smul, neg_neg, smul_smul,
    show qi * q = 1 by linear_combination hqi, one_smul]

theorem iota_t (m : ℕ) (i : Fin 3) :
    iota R q qi m (t R q qi 3 i) = t R q qi (m + 3) ⟨i, by omega⟩ := by
  rw [t, map_smul, iota_σ, t]

/-- The generator `T_k` of `H^Iw_{m+4}(qi²)` for `k < 3`. -/
noncomputable abbrev T3 (qi : R) (m : ℕ) (k : ℕ) (hk : k < m + 3 := by omega) :
    QOU.Hecke.IwahoriHecke R (qi ^ 2) (m + 3) :=
  QOU.Hecke.IwahoriHecke.σ R (qi ^ 2) (m + 3) ⟨k, hk⟩

/-- **The image of `Alt₄`** in the Iwahori presentation. -/
theorem toIwahoriSq_altAt (hqi : q * qi = 1) (m : ℕ) :
    toIwahoriSq R (m + 3) hqi (altAt R q qi m)
      = (1 + T3 R qi m 0 + T3 R qi m 1 * T3 R qi m 0 + T3 R qi m 2 * (T3 R qi m 1 * T3 R qi m 0))
        * ((1 + T3 R qi m 1 + T3 R qi m 2 * T3 R qi m 1) * (1 + T3 R qi m 2)) := by
  rw [← iota_alt4, alt4_eq_prod]
  simp only [map_mul, map_add, map_one, iota_t, toIwahoriSq_t]
  rfl

end AltImage

end QOU.BraidKnot.Sl3AltIwahori

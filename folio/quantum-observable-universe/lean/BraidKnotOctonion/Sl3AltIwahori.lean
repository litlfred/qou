import BraidKnotOctonion.MurphyFirstRowIdeal
import HeckeTemperleyLieb.HeckeCarrierEquiv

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

end QOU.BraidKnot.Sl3AltIwahori

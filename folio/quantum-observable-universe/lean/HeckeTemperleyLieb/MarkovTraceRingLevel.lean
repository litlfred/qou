import HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower

/-!
# The Markov trace on the Hecke tower over a commutative ring, for every `n`

Serves `thm:markov-trace-ring-level` (the ring-level half of `thm:jones-markov-trace`).

Let `R` be a commutative ring, `q` a unit (`q * qi = 1`) and `1 + q²` a unit (`(1 + q²) * dinv = 1`).
The two-colour (`d = 2`) normalised Ocneanu trace `normalizedOcneanuTrace R hqi 2 dinv n` of
`HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower` is, for every `n`, a linear functional on
`Hecke R q qi n` (the paper's `H_{n+1}(R, q)`, relation `σ² = (q − q⁻¹)σ + 1`) with

1. `tr(1) = 1`;
2. `tr(x y) = tr(y x)`;
3. `tr(ι x) = tr(x)` along the tower inclusion `ι`;
4. `tr(ι x · σ_last) = z · tr(x)` with `z = q³ · (1 + q²)⁻¹`, and
   `tr(ι x · σ_last⁻¹) = q⁻¹ (1 + q²)⁻¹ · tr(x)`;
5. the Temperley–Lieb normalisation `tr(ι x · (q − σ_last)) = q (1 + q²)⁻¹ · tr(x)`, that is
   `tr(e) = 1/[2]_q`, since `q (1 + q²)⁻¹ · (q + q⁻¹) = 1`.

Existence only: uniqueness, the block weights and the Schur–Weyl vanishing are the transcribed
statement `thm:jones-markov-trace` (cited, Jones 1987). No field, no `ℂ`, no transcription.
-/

set_option autoImplicit false

namespace HeckeTemperleyLieb.MarkovTraceRingLevel

open QOU.SchurWeyl HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower

variable (R : Type*) [CommRing R]

/-- **Ring-level Markov trace on the Hecke tower, all `n`, at `z = q³ (1 + q²)⁻¹`.** -/
theorem markov_trace_ring_level {q qi : R} (hqi : q * qi = 1) {dinv : R}
    (hdinv : (1 + q ^ 2) * dinv = 1) (n : ℕ) (x y : Hecke R q qi n) :
    normalizedOcneanuTrace R hqi 2 dinv n 1 = 1 ∧
      normalizedOcneanuTrace R hqi 2 dinv n (x * y) =
        normalizedOcneanuTrace R hqi 2 dinv n (y * x) ∧
      normalizedOcneanuTrace R hqi 2 dinv (n + 1) (heckeEmbed R q qi n x) =
        normalizedOcneanuTrace R hqi 2 dinv n x ∧
      normalizedOcneanuTrace R hqi 2 dinv (n + 1)
          (heckeEmbed R q qi n x * Hecke.σ R q qi (n + 1) (Fin.last n)) =
        (q ^ 3 * dinv) * normalizedOcneanuTrace R hqi 2 dinv n x ∧
      normalizedOcneanuTrace R hqi 2 dinv (n + 1)
          (heckeEmbed R q qi n x * Hecke.σInv R q qi (n + 1) (Fin.last n)) =
        (qi * dinv) * normalizedOcneanuTrace R hqi 2 dinv n x ∧
      normalizedOcneanuTrace R hqi 2 dinv (n + 1)
          (heckeEmbed R q qi n x * (q • (1 : Hecke R q qi (n + 1)) -
            Hecke.σ R q qi (n + 1) (Fin.last n))) =
        (q * dinv) * normalizedOcneanuTrace R hqi 2 dinv n x ∧
      (q * dinv) * (q + qi) = 1 := by
  have hD : qDimPoly q 2 * dinv = 1 := by
    rw [(conventionD_d2_parameters R q).1, hdinv]
  obtain ⟨h1, h2, h3, h4, h5⟩ :=
    normalizedOcneanuTrace_axioms R hqi (d := 2) (by norm_num) hD n x y
  have h4' := h4
  rw [(conventionD_d2_parameters R q).2] at h4'
  refine ⟨h1, h2, h3, h4', h5, ?_, ?_⟩
  · rw [mul_sub, mul_smul_comm, mul_one, map_sub, map_smul, h3, h4', smul_eq_mul]
    have : q = q * ((1 + q ^ 2) * dinv) := by rw [hdinv, mul_one]
    calc q * normalizedOcneanuTrace R hqi 2 dinv n x -
          q ^ 3 * dinv * normalizedOcneanuTrace R hqi 2 dinv n x
        = (q * ((1 + q ^ 2) * dinv) - q ^ 3 * dinv) *
            normalizedOcneanuTrace R hqi 2 dinv n x := by rw [← this]; ring
      _ = q * dinv * normalizedOcneanuTrace R hqi 2 dinv n x := by ring
  · calc q * dinv * (q + qi) = (q * q + q * qi) * dinv := by ring
      _ = (1 + q ^ 2) * dinv := by rw [hqi]; ring
      _ = 1 := hdinv

end HeckeTemperleyLieb.MarkovTraceRingLevel

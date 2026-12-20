import Mathlib.Algebra.Star.BigOperators
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Fin

/-!
# μ–τ reflection from plain complex conjugation (P10b)

`docs/audits/2026-12-13-quark-ratio-and-pmns-resolution-results.md`, section P10b. When the
charged-lepton lift `M` is real (`star` fixes every entry) and the CP part of the neutrino residual
symmetry is plain conjugation, two facts give μ–τ reflection symmetry:

* `conj_eigenvector`: if `M v = ω v` then `M (star v) = star ω · star v`, so conjugation carries the
  `ω`-row (μ) to the `ω̄`-row (τ);
* `tau_entry_eq_star_mu_entry`: for a real neutrino column `n`, the τ entry is the conjugate of the
  μ entry, hence `mu_tau_moduli_equal`: `|U_μi|² = |U_τi|²`.

Stated over a commutative `*`-ring with plain functions `Fin 3 → R` (stage `T2`, no `Matrix`).
That `|sin δ| = 1` and `θ₂₃ = 45°` follow is the standard consequence (Harrison–Scott 2002,
Grimus–Lavoura 2004) and is checked numerically in the P10b witness, not restated here.
-/

namespace QOU.StandardModel.MuTauReflection

open Finset

variable {R : Type*} [CommRing R] [StarRing R]

/-- The sesquilinear pairing `⟨x, y⟩ = Σ star (x i) * y i`. -/
def dot (x y : Fin 3 → R) : R := ∑ i, star (x i) * y i

/-- A real operator maps an `ω`-eigenvector to a `star ω`-eigenvector of its conjugate. -/
theorem conj_eigenvector (M : Fin 3 → Fin 3 → R) (hM : ∀ i j, star (M i j) = M i j)
    (v : Fin 3 → R) (ω : R) (hv : ∀ i, ∑ j, M i j * v j = ω * v i) :
    ∀ i, ∑ j, M i j * star (v j) = star ω * star (v i) := by
  intro i
  have h := congrArg star (hv i)
  rw [star_sum, star_mul'] at h
  simpa [star_mul', hM] using h

/-- For a real column `n`, the entry against `star v` is the conjugate of the entry against `v`. -/
theorem tau_entry_eq_star_mu_entry (v n : Fin 3 → R) (hn : ∀ i, star (n i) = n i) :
    dot (fun i => star (v i)) n = star (dot v n) := by
  unfold dot
  rw [star_sum]
  refine sum_congr rfl fun i _ => ?_
  rw [star_mul', hn, star_star]

/-- μ–τ reflection: the squared moduli of the μ and τ entries agree. -/
theorem mu_tau_moduli_equal (v n : Fin 3 → R) (hn : ∀ i, star (n i) = n i) :
    dot (fun i => star (v i)) n * star (dot (fun i => star (v i)) n) =
      dot v n * star (dot v n) := by
  rw [tau_entry_eq_star_mu_entry v n hn, star_star, mul_comm]

end QOU.StandardModel.MuTauReflection

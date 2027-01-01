import QOU.BringsSurface.QFromEpsilon
import QOU.Observations.Conjectures

/-!
# When the surreal assumptions hold

* `kashaevSurreal_iff`: `KashaevSurreal` says exactly that `2π L(k) / ω - vol k` is infinitesimal
  for every knot `k`;
* `kashaevSurreal_figureEight`: it holds for the asymptotic expansion of the Kashaev invariant of
  the figure-eight knot;
* `not_onPModularHecke_of_card_one`: `OnPModularHecke` fails for every family of cells with one
  cell on one strand, so it fails for the Kazhdan–Lusztig cells of the Hecke algebras;
* `reebEpsilonSurreal`: `1/ω` is a Reeb infinitesimal.

-- Ref: [kashaev1997]; [murakami-murakami2001]; [conway1976].
-/

set_option autoImplicit false

universe u

namespace QOU.AppendixSurreals

variable (K : Type u) [SurrealField K]

/-- **`KashaevSurreal` as one condition**: the scaled logarithm is infinitely close to the
volume. -/
theorem kashaevSurreal_iff (p : ℝ) (Knot : Type) (L : Knot → K) (vol : Knot → ℝ) :
    KashaevSurreal K p Knot L vol ↔ ∀ k, SurrealField.IsInfinitesimal
      (2 * SurrealBase.ofReal (K := K) p * L k / omegaSurreal K - SurrealBase.ofReal (K := K) (vol k)) := by
  constructor
  · intro h k
    have := standardPart_spec (h.scaled_log_isFinite k)
    rwa [h.st_volume_eq_asymptotic k] at this
  · intro h
    have hf : ∀ k, SurrealField.IsFinite (2 * SurrealBase.ofReal (K := K) p * L k / omegaSurreal K) :=
      fun k => by simpa using (h k).isFinite.add (ofReal_isFinite (vol k))
    exact ⟨hf, fun k => (SurrealField.isFinite_decomposition (hf k)).unique (standardPart_spec (hf k)) (h k)⟩

/-- **The figure-eight knot.** The logarithm of its Kashaev invariant has the expansion
`(vol · ω + 3 π log ω - π (log 3) / 2) / 2π` up to a term which tends to `0`. With this value
`KashaevSurreal` holds. Here `logOmega` is any infinite number that is infinitesimal compared with
`ω`, and `logThree` any real number. -/
theorem kashaevSurreal_figureEight (p logThree vol : ℝ) (hp : 0 < p) {logOmega : K}
    (h1 : ∀ n : ℕ, (n : K) < logOmega)
    (h2 : SurrealField.IsInfinitesimal (logOmega / omegaSurreal K)) :
    KashaevSurreal K p Unit
      (fun _ => (SurrealBase.ofReal (K := K) vol * omegaSurreal K + (3 * SurrealBase.ofReal (K := K) p * logOmega -
        SurrealBase.ofReal (K := K) p * SurrealBase.ofReal (K := K) logThree / 2)) / (2 * SurrealBase.ofReal (K := K) p))
      fun _ => vol := by
  rw [kashaevSurreal_iff]
  intro _
  have hω := omegaSurreal_ne_zero K
  have hpK : (2 * SurrealBase.ofReal (K := K) p : K) ≠ 0 := mul_ne_zero two_ne_zero fun h => hp.ne' (by
    exact (SurrealBase.ofReal_strictMono (K := K)).injective (by rw [h, map_zero]))
  have := (kashaev_subleading_remainder_divergence K p logThree vol hp h1 h2).1
  rwa [mul_div_cancel₀ _ hpK, add_div, mul_div_cancel_right₀ _ hω, add_sub_cancel_left]

/-- **`OnPModularHecke` fails when there is one cell on one strand.** The class asks for `p`
cells there, and `H_1` has one. -/
theorem not_onPModularHecke_of_card_one {p : ℕ} [Fact (Nat.Prime p)] {Cell : ℕ → Type}
    [∀ n, Fintype (Cell n)] (frobCell : ∀ n, (ZMod p)ˣ → Cell n → Cell n)
    (cellDepth : ∀ n, Cell n → ℕ) (h1 : Fintype.card (Cell 1) = 1) :
    ¬ OnPModularHecke p Cell frobCell cellDepth := fun h => by
  have h2 := OnPModularHecke.card_cells_eq_pow (h := h) 1
  rw [h1, pow_one] at h2
  exact (Fact.out : Nat.Prime p).one_lt.ne h2

/-- **`1/ω` is a Reeb infinitesimal.** -/
noncomputable def reebEpsilonSurreal : AlgebraicSubstrate.ReebEpsilon K where
  epsilon := epsilonSurreal K
  epsilon_pos := epsilonSurreal_pos K
  nat_mul_lt_one := fun n => by
    have h := ((epsilonSurreal_isInfinitesimal K).mul_finite (ofReal_isFinite (K := K) n)) 1 one_pos
    rw [map_natCast, map_one] at h
    exact (_root_.mul_comm _ _).trans_lt ((le_abs_self _).trans_lt h)

end QOU.AppendixSurreals

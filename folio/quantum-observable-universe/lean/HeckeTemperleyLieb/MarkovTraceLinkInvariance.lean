import HeckeTemperleyLieb.MarkovTraceUnique

/-!
# QOU.BraidKnot.MarkovTraceLinkInvariance — the two Markov moves for a Markov trace on `H_n(q)`

**Tier-3 (bean `60iz`, epic `08a2`) — general-`H_n(q)` completion of the Jones /
knot-invariant mechanism**, stated on the canonical σ-form presentation
`QOU.SchurWeyl.Hecke K q qi n` (presentation C of the 2026-12-07 owner ruling, bean
`qou-img9`; migration plan `docs/plans/2026-12-15-hecke-canonical-presentation-migration.md`).
It used to sit on the abstract `IwahoriHeckeAPI` record, whose ring and trace were fields; that
record is retired and this file now uses a genuine Markov trace family on the presented
algebra, `QOU.SchurWeyl.HeckeCoset.MarkovTraceFamily` (`MarkovTraceUnique.lean`), whose
existence and uniqueness for each parameter `z` are proved elsewhere on main.

Per Markov's theorem the closure of a braid is a well-defined link invariant
exactly when the trace functional is invariant under the **two Markov moves**:

* **Move I (stabilisation)** `tr_{n+1}(ι a · σ_n) = z · tr_n(a)` — `markov_move_one`,
  the defining property `tr_markov` of a Markov trace family;
* **Move II (conjugation)** `tr(b · a · b⁻¹) = tr(a)` — `markov_move_two`, from cyclicity.

`jonesOfBraid` evaluates the trace on the Hecke image of a positive braid word. Ring-first:
any commutative ring `K`, no field, no division.
-/

namespace QOU.BraidKnot.MarkovTraceLinkInvariance

open QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.HeckeInclusion

variable {K : Type*} [CommRing K] {q qi z : K}

/-- **Value of a positive braid word** `w` (a list of generator indices) under a Markov trace
family on `H_{n+1}(q)`: `tr_n(∏_k σ_{w_k})`, the product taken in list order. -/
noncomputable def jonesOfBraid (U : MarkovTraceFamily K q qi z) (n : ℕ) (w : List (Fin n)) : K :=
  U.tr n (List.foldr (· * ·) 1 (w.map (Hecke.σ K q qi n)))

/-- **Markov move I — stabilisation.** Adding a strand and a positive crossing multiplies the
trace by `z`. -/
theorem markov_move_one (U : MarkovTraceFamily K q qi z) (n : ℕ) (a : Hecke K q qi n) :
    U.tr (n + 1) (heckeIncl K q qi n a * Hecke.σ K q qi (n + 1) (Fin.last n)) = z * U.tr n a :=
  U.tr_markov n a

/-- **Markov move II — conjugation invariance.** For any `a` and any `b` with a left inverse
`binv` (`binv * b = 1`), `tr(b · a · binv) = tr(a)`: by cyclicity,
`tr((b a)·binv) = tr(binv·(b a)) = tr((binv b)·a) = tr(a)`. -/
theorem markov_move_two (U : MarkovTraceFamily K q qi z) (n : ℕ)
    (a b binv : Hecke K q qi n) (hb : binv * b = 1) :
    U.tr n (b * a * binv) = U.tr n a := by
  rw [U.tr_cyclic n (b * a) binv, ← mul_assoc, hb, one_mul]

/-- Conjugating the Hecke image of a braid word by any left-invertible element (for instance a
generator `σ_i`, which is a unit when `q · qi` is) does not change its value. -/
theorem jonesOfBraid_conj (U : MarkovTraceFamily K q qi z) (n : ℕ) (w : List (Fin n))
    (b binv : Hecke K q qi n) (hb : binv * b = 1) :
    U.tr n (b * List.foldr (· * ·) 1 (w.map (Hecke.σ K q qi n)) * binv) = jonesOfBraid U n w :=
  markov_move_two U n _ b binv hb

end QOU.BraidKnot.MarkovTraceLinkInvariance

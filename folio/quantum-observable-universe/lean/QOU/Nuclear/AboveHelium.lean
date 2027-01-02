import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.Ring.Defs

set_option autoImplicit false

/-!
# Above helium-4: what several space states allow

A nucleon has energy `e`, the pair with isospin zero and spin one has energy `d`, and a piece closed in both labels has zero.

* One turn for the whole piece, with a cost `K` for space states beyond the first. `E` is the label energy of a piece of `m`
  nucleons, and `r` is the energy of the best separate pieces. `no_gain`: nothing is gained when `r ≤ E`. `six_iff`: a closed
  piece of six gains against helium-4 and a deuteron exactly when `K < d`. `no_six`: it does not when the closed pair lies above
  the deuteron and six nucleons cost at least what that pair costs.
* Only touching nucleons meet. `neutron_contact`: the energy of two touching neutrons is at least zero when `3 v ≤ u`.
  `star`: a nucleon and `n` half units of spin around it. `layer_iff`: when a layer lies below separate pieces.
-/

namespace QOU.Nuclear.AboveHelium

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The gain of the joined piece is at most the gain of the separate pieces. -/
theorem no_gain {m e E K r : R} (hK : 0 ≤ K) (h : r ≤ E) : m * e - (E + K) ≤ m * e - r := by linarith

/-- Closed piece of six with cost `K`, against helium-4 (gain `4 e`) and a deuteron (gain `2 e - d`). -/
theorem six_iff (e d K : R) : 4 * e + (2 * e - d) < 6 * e - (0 + K) ↔ K < d := by constructor <;> intro h <;> linarith

/-- `P` is the cost of a closed pair. -/
theorem no_six {e d K P : R} (h1 : d ≤ P) (h2 : P ≤ K) : ¬ 4 * e + (2 * e - d) < 6 * e - (0 + K) := by
  rw [six_iff]; linarith

/-- Two touching neutrons: isospin one costs `u`, and the spin energy `s` is at least `-3 v`. -/
theorem neutron_contact {u v s : R} (h : 3 * v ≤ u) (hs : -3 * v ≤ s) : 0 ≤ u + s := by linarith

/-- A spin one half coupled to a spin `n / 2` has total `(n + 1) / 2` or `(n - 1) / 2`. With `c` twice the total, twice the
value of `4 s · J` is `c (c + 2) - n (n + 2) - 3`. It is at least `-2 (z + 2)` when `n ≤ z`. The case `n = 0`, `c = -1` is no
spin, and the bound holds there too. -/
theorem star {n c z : ℤ} (h0 : 0 ≤ n) (hz : n ≤ z) (hc : c = n + 1 ∨ c = n - 1) :
    -2 * (z + 2) ≤ c * (c + 2) - n * (n + 2) - 3 := by
  rcases hc with rfl | rfl <;> ring_nf <;> linarith

/-- Here `w` stands for `u + v`. A layer with energy `-a w` for each nucleon and holding cost `12 t`, against pieces with at least `-b w`. -/
theorem layer_iff (a b t w : R) : 12 * t - a * w < -b * w ↔ 12 * t < (a - b) * w := by
  constructor <;> intro h <;> linarith

end QOU.Nuclear.AboveHelium

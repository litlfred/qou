import Mathlib.Tactic

/-!
# QOU.Nuclear.PauliLadderSymmetry — Pauli filling of a spin-paired ladder

Beans `qou-o16c` (asymmetry) and `qou-r6r0` (pairing). Exact algebra over a generic commutative
ring, no energy map and no measured value.

One nucleon species fills a ladder of levels `0, d, 2d, …`, each holding two nucleons (spin up and
down). With `n` nucleons the occupation energy is

* `n = 2m`: `ladderEven d m = d·m·(m − 1)`;
* `n = 2m + 1`: `ladderOdd d m = d·m·m` (the odd nucleon sits alone on level `m`).

Results:

* `sym_energy_even`: for `N = 2a`, `Z = 2b` with `a + b = 2c` (so `A/2 = 2c`),
  `8·(E(N) + E(Z) − 2·E(A/2)) = d·(N − Z)²`, i.e. the asymmetry cost is `d·(N−Z)²/8`;
* `delta3_even_centre`: the three-point filter at an even centre `n = 2m` is `d/2`
  (`E(2m−1) − 2E(2m) + E(2m+1) = d`);
* `delta3_odd_centre`: at an odd centre `n = 2m+1` it is `0`.

So the ladder supplies a symmetry term and the mean-field part of the odd-even staggering
(Satuła–Dobaczewski–Nazarewicz 1998, PRL 81, 3599), but no gap at odd centres: a pairing gap
needs a pairing strength that this file does not provide. The spacing `d` is a free parameter
here; its value (Fermi gas at the corpus radius law) is a separate, unproved step.
-/

namespace QOU.Nuclear.PauliLadderSymmetry

variable {R : Type*} [CommRing R]

/-- Occupation energy of `2m` nucleons of one species. -/
def ladderEven (d m : R) : R := d * m * (m - 1)

/-- Occupation energy of `2m + 1` nucleons of one species. -/
def ladderOdd (d m : R) : R := d * m * m

/-- Asymmetry cost of the ladder: `8·(E(2a) + E(2b) − 2E(2c)) = d·(2a − 2b)²` when `a + b = 2c`. -/
theorem sym_energy_even (d a b c : R) (h : a + b = 2 * c) :
    8 * (ladderEven d a + ladderEven d b - 2 * ladderEven d c) = d * (2 * a - 2 * b) ^ 2 := by
  unfold ladderEven
  linear_combination (4 * d * (a + b + 2 * c) - 8 * d) * h

/-- Three-point filter at an even centre `n = 2m`: `E(2m−1) − 2E(2m) + E(2m+1) = d`. -/
theorem delta3_even_centre (d m : R) :
    ladderOdd d (m - 1) - 2 * ladderEven d m + ladderOdd d m = d := by
  unfold ladderOdd ladderEven; ring

/-- Three-point filter at an odd centre `n = 2m+1`: `E(2m) − 2E(2m+1) + E(2m+2) = 0`. -/
theorem delta3_odd_centre (d m : R) :
    ladderEven d m - 2 * ladderOdd d m + ladderEven d (m + 1) = 0 := by
  unfold ladderOdd ladderEven; ring

end QOU.Nuclear.PauliLadderSymmetry

import QOU.Observations.LeptonChargeClassTrace

/-!
# Farey words of the lepton and photon braids

Under `B₃ → SL(2, ℤ)` of `LeptonChargeClassTrace` (`σ₀ ↦ R`, `σ₁⁻¹ ↦ L`), the pseudo-Anosov
words of the corpus are positive words in `R = [[1,1],[0,1]]` and `L = [[1,0],[1,1]]`:

* `σ₀σ₁⁻¹ ↦ R L` (`img_V`), the monodromy of the figure-eight knot complement as a
  once-punctured torus bundle;
* `σ₀²σ₁⁻¹ ↦ R² L` (`img_mu`), and `σ₀⁴σ₁⁻¹ ↦ R⁴ L` (`img_tau`);
* `Δ = σ₀σ₁σ₀ ↦ [[0,1],[−1,0]]` (`img_delta`), of order 4, which is periodic.

A cyclic word `R^{a₁} L^{b₁} ⋯` with all exponents positive is the input to the layered
(Floyd–Hatcher, Jørgensen) triangulation of the corresponding once-punctured torus bundle, one ideal
tetrahedron per letter. Guéritaud–Futer (Geom. Topol. 10 (2006) 1239–1284) proved that this
triangulation is the canonical (Epstein–Penner) one. That theorem is cited, not proved here.
This file proves only the matrix identities. No measured value enters.

Caution. The closure of a 3-braid `β` is not in general the punctured torus bundle with this
monodromy: the complement of `closure(β) ∪ axis` is a 4-punctured-sphere bundle with monodromy `β`.
The two agree for the figure-eight knot, whose own complement is the punctured torus bundle `R L`.
-/

namespace QOU.Observations.LeptonFareyWords

open QOU.Observations.LeptonChargeClassTrace

/-- `R = [[1,1],[0,1]]`. -/
def R : Matrix (Fin 2) (Fin 2) ℤ := !![1, 1; 0, 1]

/-- `L = [[1,0],[1,1]]`. -/
def L : Matrix (Fin 2) (Fin 2) ℤ := !![1, 0; 1, 1]

theorem img_V : imgZ [(0, true), (1, false)] = R * L := by
  simp [imgZ, genZ, R, L]

theorem img_mu : imgZ [(0, true), (0, true), (1, false)] = R * R * L := by
  simp [imgZ, genZ, R, L]

theorem img_tau :
    imgZ [(0, true), (0, true), (0, true), (0, true), (1, false)] = R * R * R * R * L := by
  simp [imgZ, genZ, R, L]

theorem img_delta : imgZ [(0, true), (1, true), (0, true)] = !![0, 1; -1, 0] := by
  simp [imgZ, genZ]

/-- `Δ` has order 4 in `SL(2, ℤ)`: `Δ² = −1`. -/
theorem delta_sq : (!![0, 1; -1, 0] : Matrix (Fin 2) (Fin 2) ℤ) ^ 2 = -1 := by decide

end QOU.Observations.LeptonFareyWords

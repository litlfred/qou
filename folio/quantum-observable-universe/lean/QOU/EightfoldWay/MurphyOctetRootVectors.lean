import QOU.Core.QuantumGroupWords
import QOU.EightfoldWay.MurphyOctetMiddleOrders
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases

/-!
# The isospin tables of the baryon octet are root vectors of `U_q(sl₃)`

`MurphyOctetQDeformedGmo` and `MurphyOctetMiddleOrders` define tables `isoE*` and `isoF*` that change one quark `d` into `u` and
back, in four orders of the flavours. Here they are derived from the action of the quantum group on words of three letters
(`QOU.Core.QuantumGroupWords`), where the letters are numbered `0 < 1 < 2` in the order of the flavours.

* `u < s < d` and `d < s < u`: `u` and `d` are not neighbours, and the tables are the root vectors `E_θ = E₁E₂ - q⁻¹E₂E₁` and
  `F_θ = F₂F₁ - qF₁F₂`, times `q` or `q²` (`isoEUSD_eq`, `isoFUSD_eq`, `isoEDSU_eq`, `isoFDSU_eq`).
* `u < d < s` and `s < u < d`: they are the simple root vectors `E₁, F₁` and `E₂, F₂`, times `1`, `q` or `q²` (`isoE_eq`,
  `isoF_eq`, `isoESUD_eq`, `isoFSUD_eq`).

Each theorem is for an arbitrary function on words, so the operator on a word of the one content uses only the words of the other.
Everything holds over a commutative ring, for a unit `q`; `p` stands for `q⁻¹`.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.MurphyOctetRootVectors

open QOU.Core.QuantumGroupWords QOU.EightfoldWay.MurphyOctetQDeformedGmo QOU.EightfoldWay.MurphyOctetMiddleOrders

variable {R : Type*} [CommRing R]

/-- The words of content `uds`, in the order `uds, usd, dus, dsu, sud, sdu`. -/
def words6 (u d s : Fin 3) : Fin 6 → Fin 3 × Fin 3 × Fin 3 := ![(u, d, s), (u, s, d), (d, u, s), (d, s, u), (s, u, d), (s, d, u)]

/-- The words of content `uus`, in the order `uus, usu, suu`. -/
def words3 (u s : Fin 3) : Fin 3 → Fin 3 × Fin 3 × Fin 3 := ![(u, u, s), (u, s, u), (s, u, u)]

/-- In the order `u < s < d` the table `isoEUSD` is `q E_θ` on the words of content `uds`. -/
theorem isoEUSD_eq {q p : R} (h : p * q = 1) (v : Fin 3 × Fin 3 × Fin 3 → R) (i : Fin 3) :
    q * rootRaise q p 0 1 2 v (words3 0 1 i) = ∑ j, isoEUSD q i j * v (words6 0 2 1 j) := by
  rw [Fin.sum_univ_six]
  fin_cases i <;> simp [rootRaise, raise, weight, words3, words6, isoEUSD] <;> grobner

/-- In the order `u < s < d` the table `isoFUSD` is `q² F_θ` on the words of content `uus`. -/
theorem isoFUSD_eq {q p : R} (h : p * q = 1) (v : Fin 3 × Fin 3 × Fin 3 → R) (i : Fin 6) :
    q ^ 2 * rootLower q p 0 1 2 v (words6 0 2 1 i) = ∑ j, isoFUSD q i j * v (words3 0 1 j) := by
  rw [Fin.sum_univ_three]
  fin_cases i <;> simp [rootLower, lower, weight, words3, words6, isoFUSD] <;> grobner

/-- In the order `d < s < u` the step from `d` to `u` lowers the letters: `isoEDSU` is `q F_θ`. -/
theorem isoEDSU_eq {q p : R} (h : p * q = 1) (v : Fin 3 × Fin 3 × Fin 3 → R) (i : Fin 3) :
    q * rootLower q p 0 1 2 v (words3 2 1 i) = ∑ j, isoEDSU q i j * v (words6 2 0 1 j) := by
  rw [Fin.sum_univ_six]
  fin_cases i <;> simp [rootLower, lower, weight, words3, words6, isoEDSU] <;> grobner

/-- In the order `d < s < u` the table `isoFDSU` is `q² E_θ`. -/
theorem isoFDSU_eq {q p : R} (h : p * q = 1) (v : Fin 3 × Fin 3 × Fin 3 → R) (i : Fin 6) :
    q ^ 2 * rootRaise q p 0 1 2 v (words6 2 0 1 i) = ∑ j, isoFDSU q i j * v (words3 2 1 j) := by
  rw [Fin.sum_univ_three]
  fin_cases i <;> simp [rootRaise, raise, weight, words3, words6, isoFDSU] <;> grobner

/-- In the order `u < d < s` the table `isoE` is `E₁`. -/
theorem isoE_eq (q p : R) (v : Fin 3 × Fin 3 × Fin 3 → R) (i : Fin 3) :
    raise q p 0 1 v (words3 0 2 i) = ∑ j, isoE q i j * v (words6 0 1 2 j) := by
  rw [Fin.sum_univ_six]
  fin_cases i <;> simp [raise, weight, words3, words6, isoE, add_comm]

/-- In the order `u < d < s` the table `isoF` is `q F₁`. -/
theorem isoF_eq {q p : R} (h : p * q = 1) (v : Fin 3 × Fin 3 × Fin 3 → R) (i : Fin 6) :
    q * lower q p 0 1 v (words6 0 1 2 i) = ∑ j, isoF q i j * v (words3 0 2 j) := by
  rw [Fin.sum_univ_three]
  fin_cases i <;> simp [lower, weight, words3, words6, isoF] <;> grobner

/-- In the order `s < u < d` the table `isoESUD` is `q E₂`. -/
theorem isoESUD_eq {q p : R} (v : Fin 3 × Fin 3 × Fin 3 → R) (i : Fin 3) :
    q * raise q p 1 2 v (words3 1 0 i) = ∑ j, isoESUD q i j * v (words6 1 2 0 j) := by
  rw [Fin.sum_univ_six]
  fin_cases i <;> simp [raise, weight, words3, words6, isoESUD] <;> grobner

/-- In the order `s < u < d` the table `isoFSUD` is `q² F₂`. -/
theorem isoFSUD_eq {q p : R} (h : p * q = 1) (v : Fin 3 × Fin 3 × Fin 3 → R) (i : Fin 6) :
    q ^ 2 * lower q p 1 2 v (words6 1 2 0 i) = ∑ j, isoFSUD q i j * v (words3 1 0 j) := by
  rw [Fin.sum_univ_three]
  fin_cases i <;> simp [lower, weight, words3, words6, isoFSUD] <;> grobner

end QOU.EightfoldWay.MurphyOctetRootVectors

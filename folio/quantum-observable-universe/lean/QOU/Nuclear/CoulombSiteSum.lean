import Mathlib.Tactic

/-!
# Coulomb energy as a sum over the packed nucleon sites

Audit `docs/audits/2026-12-05-coulomb-site-sum-heavy-drift.md`; probe
`computations/probes/coulomb_lattice_strand_sum/` (preregistered before code).

A nucleus of `A` nucleons sits on `A` sites. Put `Z` protons on them with every placement equally
likely (the isospin average). A fixed pair of distinct sites holds two protons with probability
`Z(Z−1)/(A(A−1))`, so the mean Coulomb energy is `Z(Z−1)/(A(A−1)) · S`, with `S` the sum of the pair
repulsion over distinct site pairs. There is no self term: a nucleon does not repel itself.

* `pairProb_mul` (proved, ℕ): `C(A,Z)·Z(Z−1) = C(A−2,Z−2)·A(A−1)`, the counting behind the
  probability: of the `C(A,Z)` placements, `C(A−2,Z−2)` put protons on both sites of a given pair.
* `mirror_disp` (proved, any field): moving from `Z` to `Z+1` protons raises the energy by
  `2Z·S/(A(A−1))`.
* `SitePackedCharge` (class, **no instance**): the conjecture that the charge sits on the packed
  FCC sites with nearest-neighbour spacing `d = (3/2)·λ̄_π`, each charge smeared at the two-strand
  range `a = λ̄_π/2`. The spacing is the open part; the range is the owner-ruled
  `CrossingStrandBondRangeHypothesis` (PR #11342) read at two strands.

No measured number appears.
-/

namespace QOU.Nuclear.CoulombSiteSum

/-- Counting: placements of `Z` protons on `A` sites, against those that fill a fixed pair. -/
theorem pairProb_mul (A Z : ℕ) :
    Nat.choose (A + 2) (Z + 2) * ((Z + 2) * (Z + 1)) =
      Nat.choose A Z * ((A + 2) * (A + 1)) := by
  have h1 := Nat.succ_mul_choose_eq (A + 1) (Z + 1)
  have h2 := Nat.succ_mul_choose_eq A Z
  -- h1 : (A+2) * C(A+1, Z+1) = C(A+2, Z+2) * (Z+2)
  -- h2 : (A+1) * C(A, Z)     = C(A+1, Z+1) * (Z+1)
  calc Nat.choose (A + 2) (Z + 2) * ((Z + 2) * (Z + 1))
      = (Nat.choose (A + 2) (Z + 2) * (Z + 2)) * (Z + 1) := by ring
    _ = ((A + 2) * Nat.choose (A + 1) (Z + 1)) * (Z + 1) := by rw [← h1]
    _ = (A + 2) * (Nat.choose (A + 1) (Z + 1) * (Z + 1)) := by ring
    _ = (A + 2) * ((A + 1) * Nat.choose A Z) := by rw [← h2]
    _ = Nat.choose A Z * ((A + 2) * (A + 1)) := by ring

variable {K : Type*} [Field K]

/-- Mean Coulomb energy of `Z` protons on `A` sites with site-pair sum `S`. -/
def siteEnergy (A Z : ℕ) (S : K) : K := (Z * (Z - 1 : K)) / (A * (A - 1 : K)) * S

/-- The mirror displacement: one more proton costs `2Z·S/(A(A−1))`. -/
theorem mirror_disp (A Z : ℕ) (S : K) :
    siteEnergy A (Z + 1) S - siteEnergy A Z S = 2 * Z * S / (A * (A - 1 : K)) := by
  unfold siteEnergy
  push_cast
  ring

/-- **Conjecture (no instance).** The nuclear charge sits on the packed FCC sites, nearest-neighbour
spacing `(3/2)·λ̄_π`, each charge smeared at the two-strand range `λ̄_π/2`, and the mirror
displacement is the isospin-averaged site sum of `mirror_disp`. -/
class SitePackedCharge (K : Type*) [Field K] where
  /-- the pion length `λ̄_π` (CAL-3) -/
  lamPi : K
  /-- nearest-neighbour site spacing -/
  d : K
  /-- smearing range of one site charge -/
  a : K
  /-- site-pair repulsion sum of the `A`-site packed cluster at spacing `d`, range `a` -/
  pairSum : ℕ → K
  /-- mirror displacement of the pair `(Z, Z+1)` at mass number `A` -/
  mirror : ℕ → ℕ → K
  spacing : 2 * d = 3 * lamPi
  range : 2 * a = lamPi
  mirror_eq : ∀ A Z : ℕ, mirror A Z = 2 * Z * pairSum A / (A * (A - 1 : K))

/-- Under the conjecture the mirror displacement is the difference of mean site energies. -/
theorem SitePackedCharge.mirror_eq_diff [h : SitePackedCharge K] (A Z : ℕ) :
    h.mirror A Z = siteEnergy A (Z + 1) (h.pairSum A) - siteEnergy A Z (h.pairSum A) := by
  rw [h.mirror_eq, mirror_disp]

end QOU.Nuclear.CoulombSiteSum

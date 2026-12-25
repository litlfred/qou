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
* `mirror_disp` (proved, any commutative ring, division-free): moving from `Z` to `Z+1` protons
  raises `A(A−1)·E` by `2Z·S`.
* `SitePackedCharge` (class, **no instance**): the conjecture that the charge sits on the packed
  FCC sites with nearest-neighbour spacing `d = (3/2)·λ̄_π`, each charge smeared at the two-strand
  range `a = λ̄_π/2`. The spacing is the open part; the range is the owner-ruled
  `CrossingStrandBondRangeHypothesis` (PR #11342) read at two strands.

**Premise made explicit (2026-12-07, braid audit, issue #12889).** "Every placement equally
likely" is the symmetric-group (`S_A`, `q = 1`) average. It equals the plain trace of `n_i n_j`
over the weight-`Z` space for every `q`, but as the *state* of a nucleus it is a Reading: any
Hecke idempotent of `H_A(q)` (the `q`-symmetriser, or the `T = ½` projector) makes the pair
weight depend on the sites, and then `mirror_eq` fails (by −13 % to +8 % on the measured mirror
pairs, `docs/audits/2026-12-07-coulomb-production-site-sum.md` §6). `mirror_eq` below therefore
carries the `S_A` premise. In production the open radial shell is averaged the same way (every
choice of its filled sites equally likely), so `pairSum A` is that shell average.

No measured number appears.
-/

namespace QOU.Nuclear.CoulombSiteSum

/-- Counting: placements of `Z` protons on `A` sites, against those that fill a fixed pair. -/
theorem pairProb_mul (A Z : ℕ) :
    Nat.choose (A + 2) (Z + 2) * ((Z + 2) * (Z + 1)) =
      Nat.choose A Z * ((A + 2) * (A + 1)) := by
  have h1 := Nat.add_one_mul_choose_eq (A + 1) (Z + 1)
  have h2 := Nat.add_one_mul_choose_eq A Z
  -- h1 : (A+2) * C(A+1, Z+1) = C(A+2, Z+2) * (Z+2)
  -- h2 : (A+1) * C(A, Z)     = C(A+1, Z+1) * (Z+1)
  calc Nat.choose (A + 2) (Z + 2) * ((Z + 2) * (Z + 1))
      = (Nat.choose (A + 2) (Z + 2) * (Z + 2)) * (Z + 1) := by ring
    _ = ((A + 2) * Nat.choose (A + 1) (Z + 1)) * (Z + 1) := by rw [← h1]
    _ = (A + 2) * (Nat.choose (A + 1) (Z + 1) * (Z + 1)) := by ring
    _ = (A + 2) * ((A + 1) * Nat.choose A Z) := by rw [← h2]
    _ = Nat.choose A Z * ((A + 2) * (A + 1)) := by ring

variable {R : Type*} [CommRing R]

/-- Total Coulomb energy of `Z` protons on `A` sites, times `A(A−1)`, for site-pair sum `S`
(division-free: the mean energy is this divided by `A(A−1)`). -/
def siteEnergyNum (Z : ℕ) (S : R) : R := (Z * (Z - 1 : R)) * S

/-- The mirror displacement, division-free: one more proton adds `2Z·S` to `A(A−1)·E`. -/
theorem mirror_disp (Z : ℕ) (S : R) :
    siteEnergyNum (Z + 1) S - siteEnergyNum Z S = 2 * Z * S := by
  unfold siteEnergyNum
  push_cast
  ring

/-- **Conjecture (no instance).** The nuclear charge sits on the packed FCC sites, nearest-neighbour
spacing `(3/2)·λ̄_π`, each charge smeared at the two-strand range `λ̄_π/2`, and the mirror
displacement is the isospin-averaged site sum: `A(A−1)·ΔE_C = 2Z·S(A)`, with the isospin average
taken over `S_A` (exchangeable placements, `q = 1`; see the module note). The lengths, the pair
sum and the displacement are parameters, so an instance is a claim about them, not a choice of
them (2026-12-07, issue #12798). The spacing law follows from the range and the mean-separation
Reading (`QOU.Nuclear.SiteSpacingPairDensityMean.two_spacing_eq`). -/
class SitePackedCharge (R : Type*) [CommRing R] (lamPi d a : R) (pairSum : ℕ → R)
    (mirror : ℕ → ℕ → R) : Prop where
  spacing : 2 * d = 3 * lamPi
  range : 2 * a = lamPi
  mirror_eq : ∀ A Z : ℕ, (A * (A - 1 : R)) * mirror A Z = 2 * Z * pairSum A

/-- Under the conjecture, `A(A−1)` times the displacement is the difference of the site energies. -/
theorem SitePackedCharge.mirror_eq_diff {lamPi d a : R} {pairSum : ℕ → R} {mirror : ℕ → ℕ → R}
    [h : SitePackedCharge R lamPi d a pairSum mirror] (A Z : ℕ) :
    (A * (A - 1 : R)) * mirror A Z =
      siteEnergyNum (Z + 1) (pairSum A) - siteEnergyNum Z (pairSum A) := by
  rw [h.mirror_eq, mirror_disp]

end QOU.Nuclear.CoulombSiteSum

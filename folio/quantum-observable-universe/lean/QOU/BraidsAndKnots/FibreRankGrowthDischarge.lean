import QOU.BraidsAndKnots.FibreRankGrowth
import QOU.Core.volume_from_rigidity
import BraidKnotOctonion.VolumeConstraintForcesFibreTwo

set_option autoImplicit false

/-!
# Discharging the rank hypothesis `C(rank V, 2) = 1` from named choice N46

`lem:volume-from-rigidity` (`QOU.volume_from_rigidity`) takes the exterior
square count `exteriorSquareDim (rank V) = 1` as the field
`exterior_rank_eq_one` of `SymplecticSelfDualContext`, and
`thm:su2-emergence` (`QOU.su2_emergence_rank_forced`) takes
`exteriorSquareDim N = 1` as the hypothesis `hvol`. Both are the classical
count `rank Λ²V = C(n, 2)` applied to `Λ²V ≅ 𝟙`. For a quantum observable
universe the ranks are computed in `thm:channel-ranks`.

Named choice N46 (`conj:fibre-polynomial-growth`): the ranks
`d k = rank τ(V_k)` of the simple objects, which satisfy the Clebsch–Gordan
recurrence `FibreRanks n d`, grow at most polynomially. This file replaces
the count hypothesis by N46 in each place, at Stage `T2` (`0` `Matrix`, `0` `[Field]`,
`0` `[Invertible]`, `0` `ℂ`/`ℝ`):

* `natRank_eq_two_of_polyBounded` : N46 gives `n = 2` for a rank in `ℕ`;
* `exteriorSquareDim_eq_one_of_polyBounded`,
  `choose_two_eq_one_of_polyBounded` : N46 gives both forms of `C(n, 2) = 1`;
* `symplecticSelfDualContextOfGrowth` : builds `SymplecticSelfDualContext`
  with `exterior_rank_eq_one` proved from N46, not supplied;
* `volume_from_rigidity_of_growth` : the skew pairing is alternating (given `2`
  regular in `R`) and, given N46, `n = 2` and `C(n, 2) = 1`;
* `su2_emergence_rank_of_growth` : discharges `N = 2`, `C(N, 2) = 1`, and
  `N ≠ 3` from N46 without `Matrix` or `ℂ`;
* `rank_two_and_ranks_of_clebschGordan` : from the Clebsch–Gordan rule of an
  abstract additive, multiplicative rank and N46, `rank V = 2` and
  `rank V_k = k + 1`;
* `growth_hypotheses_satisfiable` : the hypotheses are met (non-vacuity);
  `rank_three_not_polyBounded` in `FibreRankGrowth` shows N46 is
  load-bearing.
-/

namespace QOU.BraidsAndKnots.FibreRankGrowth

/-- **N46 gives rank two, for a rank in `ℕ`.** -/
theorem natRank_eq_two_of_polyBounded {n : ℕ} {d : ℕ → ℤ}
    (h : FibreRanks (n : ℤ) d) (hd : ∀ k, 0 ≤ d k) (hpoly : PolyBounded d) :
    n = 2 := by
  have h2 : (n : ℤ) = 2 := eq_two_of_polyBounded h hd hpoly
  exact_mod_cast h2

/-- **N46 gives `C(n, 2) = 1`** in the form `d * (d - 1) / 2` of
`QOU.exteriorSquareDim`, the field of `SymplecticSelfDualContext`. -/
theorem exteriorSquareDim_eq_one_of_polyBounded {n : ℕ} {d : ℕ → ℤ}
    (h : FibreRanks (n : ℤ) d) (hd : ∀ k, 0 ≤ d k) (hpoly : PolyBounded d) :
    _root_.QOU.exteriorSquareDim n = 1 :=
  (_root_.QOU.exteriorSquareDim_eq_one_iff n).mpr
    (natRank_eq_two_of_polyBounded h hd hpoly)

/-- **N46 gives `C(n, 2) = 1`** in the form `n.choose 2` of
`QOU.BraidsAndKnots.exteriorSquareDim`, the hypothesis `hvol` of
`QOU.su2_emergence_rank_forced`. -/
theorem choose_two_eq_one_of_polyBounded {n : ℕ} {d : ℕ → ℤ}
    (h : FibreRanks (n : ℤ) d) (hd : ∀ k, 0 ≤ d k) (hpoly : PolyBounded d) :
    _root_.QOU.BraidsAndKnots.exteriorSquareDim n = 1 := by
  rw [natRank_eq_two_of_polyBounded h hd hpoly]
  rfl

/-- **`SymplecticSelfDualContext` with the rank field discharged by N46.**
Every field except `exterior_rank_eq_one` is supplied; that field is proved
from the Clebsch–Gordan ranks of `V` and their polynomial growth. -/
def symplecticSelfDualContextOfGrowth
    (V Vdual : Type) (φ φDual : V → Vdual) (neg : Vdual → Vdual)
    (alternating : ∀ v, φDual v = neg (φ v))
    (neg_involutive : ∀ w, neg (neg w) = w)
    (rank : Type → ℕ) (d : ℕ → ℤ)
    (h : FibreRanks ((rank V : ℕ) : ℤ) d) (hd : ∀ k, 0 ≤ d k)
    (hpoly : PolyBounded d) : _root_.QOU.SymplecticSelfDualContext where
  V := V
  Vdual := Vdual
  φ := φ
  φDual := φDual
  neg := neg
  alternating := alternating
  neg_involutive := neg_involutive
  rank := rank
  exterior_rank_eq_one := exteriorSquareDim_eq_one_of_polyBounded h hd hpoly

/-- With `2` regular in `R`, a skew-symmetric pairing `B w v = -B v w` vanishes on the
diagonal, so it factors through `Λ²V` (denominator-free `[CommRing R]` form, zero `Invertible`). -/
theorem skew_pairing_alternating {R M : Type*} [CommRing R]
    (h2 : ∀ x : R, (2 : R) * x = 0 → x = 0) (B : M → M → R)
    (hskew : ∀ v w, B w v = -B v w) (v : M) : B v v = 0 :=
  h2 (B v v) (by linear_combination hskew v v)

/-- **Volume form from rigidity, given N46.** The skew pairing is
alternating, and the fibre rank is two with `C(n, 2) = 1`; no
rank-naturality class and no `C(n, 2) = 1` hypothesis. -/
theorem volume_from_rigidity_of_growth {R M : Type*} [CommRing R]
    (h2 : ∀ x : R, (2 : R) * x = 0 → x = 0)
    (B : M → M → R) (hskew : ∀ v w, B w v = -B v w)
    {n : ℕ} {d : ℕ → ℤ}
    (h : FibreRanks (n : ℤ) d) (hd : ∀ k, 0 ≤ d k) (hpoly : PolyBounded d) :
    (∀ v, B v v = 0) ∧ n = 2 ∧ _root_.QOU.exteriorSquareDim n = 1 :=
  ⟨skew_pairing_alternating h2 B hskew, natRank_eq_two_of_polyBounded h hd hpoly,
    exteriorSquareDim_eq_one_of_polyBounded h hd hpoly⟩

/-- **Rank two for `thm:su2-emergence`, given N46 (`0` `Matrix`, `0` `ℂ`).**
Discharges the volume-count hypothesis `exteriorSquareDim N = 1` and single-fibre
`N ≠ 3` exclusion directly from polynomial growth of the fibre ranks. -/
theorem su2_emergence_rank_of_growth {N : ℕ} {d : ℕ → ℤ}
    (h : FibreRanks (N : ℤ) d) (hd : ∀ k, 0 ≤ d k) (hpoly : PolyBounded d) :
    N = 2 ∧ _root_.QOU.BraidsAndKnots.exteriorSquareDim N = 1 ∧ N ≠ 3 := by
  have hN := natRank_eq_two_of_polyBounded h hd hpoly
  exact ⟨hN, choose_two_eq_one_of_polyBounded h hd hpoly, by omega⟩

/-- **Rank two and the rank formula from Clebsch–Gordan and N46.** For an
abstract isomorphism-invariant, additive, multiplicative rank with rank one
on the unit, the Clebsch–Gordan rule and polynomial growth give
`rank V₁ = 2` and `rank V_k = k + 1`. -/
theorem rank_two_and_ranks_of_clebschGordan {Obj : Type*} (D : RankDatum Obj)
    (V : ℕ → Obj) (hCG : ClebschGordan D V) (hd : ∀ k, 0 ≤ D.rank (V k))
    (hpoly : PolyBounded (fun k => D.rank (V k))) :
    D.rank (V 1) = 2 ∧ ∀ k, D.rank (V k) = (k : ℤ) + 1 := by
  have h2 : D.rank (V 1) = 2 := rank_two_of_clebschGordan D V hCG hd hpoly
  have hF := fibreRanks_of_clebschGordan D V hCG
  rw [h2] at hF
  exact ⟨h2, fun k => eq_succ_of_two hF k⟩

/-- **Non-vacuity.** The rank-two sequence `k + 1` meets the recurrence,
non-negativity and N46, so the hypotheses above can hold. -/
theorem growth_hypotheses_satisfiable :
    ∃ d : ℕ → ℤ, FibreRanks 2 d ∧ (∀ k, 0 ≤ d k) ∧ PolyBounded d :=
  ⟨ranks 2, ranks_fibreRanks 2, ranks_nonneg_of_two_le (by norm_num),
    polyBounded_of_two (ranks_fibreRanks 2)⟩

end QOU.BraidsAndKnots.FibreRankGrowth

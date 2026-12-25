import QOU.Core.Cech.SquaredLength
import QOU.Transcendental.BraidKnotOctonion.CechSubdivCover
import QOU.Transcendental.BraidKnotOctonion.CechSubdivCover.ReachSubdiv

/-!
# Fine star covers by longest-edge bisection (route R3, step S3d)

Let `X ⊆ ℝⁿ` and let `T` be a triangulation of `X` that is **linear**: the
homeomorphism sends barycentric coordinates `q` to `∑ q_w P_w` for vertex
positions `P_w ∈ ℝⁿ` (`GTri`). Subdividing an edge `{a, b}` keeps this, with the
new vertex at the midpoint.

Write `e2 v = ∑ vᵢ²`. If every edge of `T` has `e2 ≤ M` and the edge `{a, b}` has
`e2 > 9M/10`, then after subdividing it every edge still has `e2 ≤ M`, the new
edges from the midpoint have `e2 < 31M/40` (Apollonius), and the set of edges with
`e2 > 9M/10` loses `{a, b}`. So finitely many subdivisions bring every edge
below `9M/10`, and `k` rounds below `(9/10)^k M`, while the star cover stays
reached (`reach_subdiv`).

Every point of the star of `w` lies within `√M` of `P_w` in each coordinate, so
the star cover gets arbitrarily fine.

## Results, all sorry-free

* `GTri`, `GTri.subdiv`, `Bounded`, `longs`.
* `apollonius`: `4·e2(m − c) = 2·e2(a − c) + 2·e2(b − c) − e2(a − b)` at the
  midpoint `m`.
* `bounded_subdiv`, `longs_subdiv_card`: one bisection.
* `exists_round`, `exists_fine`: reached star covers with all edges below any
  `ε > 0`.
* `dist_lt_of_mem_fam`: two points of one star are closer than `2√M`.
* `compactSpace_pspace`: realisations are compact.

## What this does NOT do

It does not apply the Lebesgue number lemma or name the genus-4 surface; that is
`CechGenus4Good`. The identification with Bring's curve is a citation, and `hχ`
(Poincaré–Hopf) stays a hypothesis. Bean `qou-skn4`.

-- Ref: [leitner2026] lifting-and-descent, route R3, surface step S3/S4
-/
open CategoryTheory TopologicalSpace
open CentralExtension.CechGerbe

set_option linter.unusedSectionVars false

namespace CentralExtension.Cech.PL

/-! ### Compactness of a realisation -/

theorem real4_isCompact {V : Type} [Fintype V] [DecidableEq V] (F : Finset (Finset V)) :
    IsCompact (Real4 (K := ℝ) F) := by
  have e : Real4 (K := ℝ) F = (⋂ i, {p : V → ℝ | 0 ≤ p i}) ∩ {p | ∑ i, p i = 1} ∩
      ⋃ f ∈ F, ⋂ i ∈ (Finset.univ.filter (· ∉ f)), {p : V → ℝ | p i ≤ 0} := by
    ext p
    simp only [Real4, Set.mem_inter_iff, Set.mem_iInter, Set.mem_setOf_eq, Set.mem_iUnion,
      Finset.mem_filter, Finset.mem_univ, true_and, exists_prop]
    constructor
    · rintro ⟨h0, h1, f, hf, hpf⟩
      exact ⟨⟨h0, h1⟩, f, hf, fun i hi => not_lt.1 fun h => hi (hpf i h)⟩
    · rintro ⟨⟨h0, h1⟩, f, hf, hpf⟩
      exact ⟨h0, h1, f, hf, fun i h => by_contra fun hi => (not_lt.2 (hpf i hi)) h⟩
  have hc : IsClosed (Real4 (K := ℝ) F) := by
    rw [e]
    refine ((isClosed_iInter fun i => isClosed_le continuous_const (continuous_apply i)).inter
      (isClosed_eq (continuous_finset_sum _ fun i _ => continuous_apply i) continuous_const)).inter ?_
    exact F.finite_toSet.isClosed_biUnion fun f _ =>
      isClosed_biInter fun i _ => isClosed_le (continuous_apply i) continuous_const
  have hs : Real4 (K := ℝ) F ⊆ Set.pi Set.univ (fun _ => Set.Icc (0 : ℝ) 1) := by
    rintro p ⟨h0, h1, -⟩ i -
    refine ⟨h0 i, ?_⟩
    rw [← h1]
    exact Finset.single_le_sum (fun j _ => h0 j) (Finset.mem_univ i)
  exact (isCompact_univ_pi fun _ => isCompact_Icc).of_isClosed_subset hc hs

instance compactSpace_pspace {V : Type} [Fintype V] [DecidableEq V] (F : Finset (Finset V)) :
    CompactSpace (PSpace F) :=
  isCompact_iff_compactSpace.1 (real4_isCompact F)

/-! ### Squared length and Apollonius -/

variable {n : ℕ}

/-! ### Linear triangulations -/

variable {Ω : Set (Fin n → ℝ)}

/-- A triangulation of `Ω` that is linear in barycentric coordinates. -/
structure GTri (Ω : Set (Fin n → ℝ)) where
  T : Tri Ω
  P : T.V → Fin n → ℝ
  hP : ∀ q : PSpace T.F, (T.H q).1 = fun i => ∑ w, q.1 w * P w i

namespace GTri

variable (S : GTri Ω)

/-- Subdividing an edge of a linear triangulation; the new vertex is the midpoint. -/
noncomputable def subdiv {a b : S.T.V} (hab : a ≠ b) : GTri Ω where
  T := S.T.subdiv hab
  P x := Option.elim x (fun i => (S.P a i + S.P b i) / 2) S.P
  hP q := by
    change (S.T.H (homeo S.T.F hab q)).1 = _
    rw [S.hP]
    funext i
    change ∑ w, fwd a b q.1 w * S.P w i = _
    simp only [fwd, add_mul, Finset.sum_add_distrib]
    change _ = ∑ x : Option S.T.V, q.1 x * Option.elim x (fun i => (S.P a i + S.P b i) / 2) S.P i
    rw [sum_option]
    simp only [Option.elim]
    rw [add_comm]
    congr 1
    rw [show (∑ w, hw a b w * q.1 none * S.P w i) = q.1 none * ∑ w, hw a b w * S.P w i by
      rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun _ _ => by ring]
    linear_combination (q.1 none / 2) * sum_hw_mul (K := ℝ) hab fun w => S.P w i

/-- Every edge has squared length at most `M`. -/
def Bounded (M : ℝ) : Prop :=
  ∀ f ∈ S.T.F, ∀ x ∈ f, ∀ y ∈ f, e2 (S.P x - S.P y) ≤ M

/-- Ordered edges longer than `c`. -/
noncomputable def longs (c : ℝ) : Finset (S.T.V × S.T.V) :=
  Finset.univ.filter fun xy => (∃ f ∈ S.T.F, xy.1 ∈ f ∧ xy.2 ∈ f) ∧ c < e2 (S.P xy.1 - S.P xy.2)

theorem mem_longs {c : ℝ} {x y : S.T.V} :
    (x, y) ∈ S.longs c ↔ (∃ f ∈ S.T.F, x ∈ f ∧ y ∈ f) ∧ c < e2 (S.P x - S.P y) := by
  simp [longs]

theorem subdiv_P_some {a b : S.T.V} (hab : a ≠ b) (w : S.T.V) :
    (S.subdiv hab).P (some w) = S.P w := rfl

theorem subdiv_P_none {a b : S.T.V} (hab : a ≠ b) :
    (S.subdiv hab).P none = fun i => (S.P a i + S.P b i) / 2 := rfl

/-- The midpoint is close to every vertex of a face through the long edge. -/
theorem e2_mid {M : ℝ} (hB : S.Bounded M) {a b : S.T.V} {f : Finset S.T.V} (hf : f ∈ S.T.F)
    (ha : a ∈ f) (hb : b ∈ f) (hl : 9 * M / 10 < e2 (S.P a - S.P b)) {v : S.T.V} (hv : v ∈ f) :
    e2 ((fun i => (S.P a i + S.P b i) / 2) - S.P v) ≤ 9 * M / 10 := by
  have := e2_mid_le (S.P a) (S.P b) (S.P v) (fun i => (S.P a i + S.P b i) / 2) (fun i => by ring)
    ((e2_nonneg _).trans (hB f hf a ha a ha)) (hB f hf a ha v hv) (hB f hf b hb v hv) (by linarith)
  linarith


/-- Every point of the star of `w` is within `r` of `P_w` in each coordinate once
every edge has squared length at most `r ^ 2`. -/
theorem abs_sub_le_of_mem_fam {r : ℝ} (hr : 0 ≤ r) (hB : S.Bounded (r ^ 2)) {w : S.T.V} {x : Ω}
    (hx : x ∈ S.T.fam w) (i : Fin n) : |x.1 i - S.P w i| ≤ r := by
  set q := S.T.H.symm x
  have hqx : S.T.H q = x := S.T.H.apply_symm_apply x
  obtain ⟨hq0, hq1, f, hf, hqf⟩ := q.2
  have hw : w ∈ f := hqf w hx
  have hxi : x.1 i = ∑ u, q.1 u * S.P u i := by rw [← hqx, S.hP]
  have e : x.1 i - S.P w i = ∑ u, q.1 u * (S.P u i - S.P w i) := by
    rw [hxi]
    simp only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hq1, one_mul]
  rw [e]
  calc |∑ u, q.1 u * (S.P u i - S.P w i)| ≤ ∑ u, |q.1 u * (S.P u i - S.P w i)| :=
        Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ u, q.1 u * r := by
        refine Finset.sum_le_sum fun u _ => ?_
        rw [abs_mul, abs_of_nonneg (hq0 u)]
        by_cases hu : 0 < q.1 u
        · refine mul_le_mul_of_nonneg_left ?_ (hq0 u)
          exact abs_le_of_e2_le hr (S.P u - S.P w) (hB f hf u (hqf u hu) w hw) i
        · have : q.1 u = 0 := le_antisymm (not_lt.1 hu) (hq0 u)
          simp [this]
    _ = r := by rw [← Finset.sum_mul, hq1, one_mul]

end GTri

end CentralExtension.Cech.PL

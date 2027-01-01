import Mathlib.Combinatorics.Enumerative.Catalan.Basic
import Mathlib.LinearAlgebra.Trace
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import QOU.Nuclear.SpectralMeasureUnit

/-!
# The share of one bond on strands closed to the vacuum

`2(m + 1)` two-state strands closed to the vacuum span a free module `M` of rank `catalan (m + 1)`.
A bond on two of them is a cap `M → M'` followed by a cup `M' → M`, where `M'`, of rank
`catalan m`, belongs to the other `2m` strands, and cap after cup is the loop value `d`. The share
of the bond is the ratio of its trace to the trace of a full bond `d · 1`.

* `trace_bond`: the trace of the bond is `d` times the rank of `M'`.
* `trace_conj`: carrying the bond to another pair of strands by a braid does not change the trace.
  So all bonds of the closed group have one share, whatever other bonds their ends have.
* `share_closed`: with `2(m + 1)` strands the share satisfies `2(2m + 1) s = m + 2`, at every loop
  value: `1` for two strands, `1/2` for four, `2/5` for six, and always more than `1/4`.
* `share_half_iff`: it is `1/2` exactly for four strands.
* `fcc_edge_in_two_tetrahedra`: every nearest-neighbour edge of the face-centred cubic lattice lies
  in exactly two regular tetrahedra.
* `turnback_excluded`, `oneCell_excluded`: for `q > 0`, `q ≠ 1`, neither `1/[2]` nor `q³/(q² + 1)`
  is the four-strand share.
* `unit_independent`: rescaling the pair current unit keeps every resistance ratio and breaks the
  electron-unit choice, so that choice does not follow from the ratios.

What is not derived: that a nuclear bond is read on a closed tetrahedron, by this trace. The ranks
are hypotheses here (the Catalan count of planar pairings). No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Nuclear.BondShareClosedStrands

section Trace

variable {R M M' : Type*} [CommRing R] [AddCommGroup M] [Module R M]
  [AddCommGroup M'] [Module R M']

/-- **The trace of one bond** is the loop value times the rank of the module of the other strands. -/
theorem trace_bond [Module.Free R M] [Module.Finite R M] [Module.Free R M'] [Module.Finite R M']
    [StrongRankCondition R] (cup : M' →ₗ[R] M) (cap : M →ₗ[R] M') (d : R)
    (h : cap ∘ₗ cup = d • LinearMap.id) :
    LinearMap.trace R M (cup ∘ₗ cap) = d * (Module.finrank R M' : R) := by
  rw [LinearMap.trace_comp_comm', h, map_smul, LinearMap.trace_id, smul_eq_mul]

/-- **Carrying the bond by a braid** keeps its trace. -/
theorem trace_conj (b : M ≃ₗ[R] M) (e : M →ₗ[R] M) :
    LinearMap.trace R M (b.conj e) = LinearMap.trace R M e :=
  LinearMap.trace_conj' e b

end Trace

section Share

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The ratio of two consecutive Catalan numbers, without division. -/
theorem catalan_ratio (m : ℕ) : (m + 2) * catalan (m + 1) = 2 * (2 * m + 1) * catalan m := by
  have h1 := succ_mul_catalan_eq_centralBinom (m + 1)
  have h2 := succ_mul_catalan_eq_centralBinom m
  have h3 := Nat.succ_mul_centralBinom_succ m
  have h4 : (m + 1) * ((m + 2) * catalan (m + 1)) = (m + 1) * (2 * (2 * m + 1) * catalan m) := by
    calc (m + 1) * ((m + 2) * catalan (m + 1)) = (m + 1) * (m + 1).centralBinom := by
          rw [← h1]
      _ = 2 * (2 * m + 1) * m.centralBinom := h3
      _ = (m + 1) * (2 * (2 * m + 1) * catalan m) := by rw [← h2]; ring
  exact Nat.eq_of_mul_eq_mul_left (Nat.succ_pos m) h4

/-- **The share of a bond in a closed group of `2(m + 1)` strands**: `2(2m + 1) s = m + 2`. -/
theorem share_closed {M M' : Type*} [AddCommGroup M] [Module K M] [Module.Free K M]
    [Module.Finite K M] [AddCommGroup M'] [Module K M'] [Module.Free K M'] [Module.Finite K M']
    (cup : M' →ₗ[K] M) (cap : M →ₗ[K] M') {d s : K} (hd : d ≠ 0)
    (h : cap ∘ₗ cup = d • LinearMap.id) {m : ℕ} (hM : Module.finrank K M = catalan (m + 1))
    (hM' : Module.finrank K M' = catalan m)
    (hs : LinearMap.trace K M (cup ∘ₗ cap) = s * LinearMap.trace K M (d • LinearMap.id)) :
    2 * (2 * (m : K) + 1) * s = m + 2 := by
  rw [trace_bond cup cap d h, map_smul, LinearMap.trace_id, smul_eq_mul, hM, hM'] at hs
  have h1 : (catalan m : K) = s * catalan (m + 1) :=
    mul_left_cancel₀ hd (by linear_combination hs)
  have h2 : ((m : K) + 2) * catalan (m + 1) = 2 * (2 * m + 1) * catalan m := by
    exact_mod_cast catalan_ratio m
  have hpos : (0 : K) < catalan (m + 1) := by
    have hn : 0 < catalan (m + 1) := by
      refine Nat.pos_of_ne_zero fun h0 => ?_
      have := succ_mul_catalan_eq_centralBinom (m + 1)
      rw [h0, mul_zero] at this
      exact absurd this.symm (Nat.centralBinom_ne_zero _)
    exact_mod_cast hn
  exact mul_right_cancel₀ hpos.ne' (by linear_combination 2 * (2 * (m : K) + 1) * (-h1) - h2)

/-- **The share is one half exactly for four strands.** -/
theorem share_half_iff {s : K} {m : ℕ} (hs : 2 * (2 * (m : K) + 1) * s = m + 2) :
    2 * s = 1 ↔ m = 1 := by
  constructor
  · intro h
    have : (m : K) = 1 := by linear_combination hs - (2 * (m : K) + 1) * h
    exact_mod_cast this
  · rintro rfl
    have h3 : (3 : K) * (2 * s) = 3 * 1 := by push_cast at hs; linear_combination hs
    exact mul_left_cancel₀ three_ne_zero h3

/-- The share is always more than one quarter. -/
theorem share_gt_quarter {s : K} {m : ℕ} (hs : 2 * (2 * (m : K) + 1) * s = m + 2) :
    1 < 4 * s := by
  have hm : (0 : K) ≤ m := Nat.cast_nonneg m
  by_contra hn
  have := mul_le_mul_of_nonneg_left (not_lt.mp hn) (by linarith : (0 : K) ≤ 2 * m + 1)
  linarith

/-- Two strands, one bond: the share is `1`. Six strands: `5 s = 2`. -/
theorem share_two_and_six {s t : K} (hs : 2 * (2 * ((0 : ℕ) : K) + 1) * s = (0 : ℕ) + 2)
    (ht : 2 * (2 * ((2 : ℕ) : K) + 1) * t = (2 : ℕ) + 2) : s = 1 ∧ 5 * t = 2 := by
  push_cast at hs ht
  constructor <;> linarith

/-- Four strands exist: cup `1 ↦ (1, 0)` and cap `(x, y) ↦ d x + y` give a bond with share `1/2`. -/
theorem quartet_share {d s : K} (hd : d ≠ 0)
    (hs : LinearMap.trace K (K × K) (LinearMap.inl K K K ∘ₗ
        (d • LinearMap.fst K K K + LinearMap.snd K K K))
      = s * LinearMap.trace K (K × K) (d • LinearMap.id)) : 2 * s = 1 := by
  have h := share_closed (m := 1) (LinearMap.inl K K K)
    (d • LinearMap.fst K K K + LinearMap.snd K K K) hd (by ext; simp)
    (by rw [Module.finrank_prod, Module.finrank_self, catalan_two]) (by simp) hs
  exact (share_half_iff h).2 rfl

/-- **The turnback share is not the four-strand share** for `q ≠ 1`. -/
theorem turnback_excluded {q s : K} (hq : q ≠ 1) (hs : s * (q ^ 2 + 1) = q) : 2 * s ≠ 1 := by
  intro h
  have h2 : (q - 1) ^ 2 = 0 := by linear_combination 2 * hs - (q ^ 2 + 1) * h
  exact hq (sub_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp h2))

/-- **The one-cell share is not the four-strand share** for `0 < q ≠ 1`. -/
theorem oneCell_excluded {q s : K} (h0 : 0 < q) (hq : q ≠ 1) (hs : s * (q ^ 2 + 1) = q ^ 3) :
    2 * s ≠ 1 := by
  intro h
  have h2 : (q - 1) * (2 * q ^ 2 + q + 1) = 0 := by
    linear_combination (q ^ 2 + 1) * h - 2 * hs
  rcases mul_eq_zero.mp h2 with h3 | h3
  · exact hq (sub_eq_zero.mp h3)
  · have := sq_nonneg q
    linarith

end Share

section Lattice

/-- The twelve nearest-neighbour vectors of the face-centred cubic lattice. -/
def fccNN : Finset (ℤ × ℤ × ℤ) :=
  {(1, 1, 0), (1, -1, 0), (-1, 1, 0), (-1, -1, 0), (1, 0, 1), (1, 0, -1), (-1, 0, 1), (-1, 0, -1),
    (0, 1, 1), (0, 1, -1), (0, -1, 1), (0, -1, -1)}

/-- **Every nearest-neighbour edge lies in exactly two tetrahedra**: for the edge from `0` to `v`
there are exactly two pairs of further sites, each pair counted in both orders, that are
neighbours of `0`, of `v` and of each other. -/
theorem fcc_edge_in_two_tetrahedra : ∀ v ∈ fccNN,
    ((fccNN ×ˢ fccNN).filter fun p =>
      p.1 - v ∈ fccNN ∧ p.2 - v ∈ fccNN ∧ p.1 - p.2 ∈ fccNN).card = 2 * 2 := by
  decide +kernel

end Lattice

section Unit

open QOU.Nuclear.SpectralMeasureUnit

variable {K : Type*} [CommRing K] [IsDomain K]

/-- **The electron-unit choice does not follow from the resistance ratios.** If a unit `I` meets it
with `m_e ≠ 0`, then for every `c ≠ 1` the rescaled unit `c I` gives the same ratios and fails it. -/
theorem unit_independent {q I me c r₁ r₂ b₁ b₂ : K} [h : GeneratorModeUnit K q I me] (hme : me ≠ 0)
    (hc : c ≠ 1) (h₁ : b₁ = I * r₁) (h₂ : b₂ = I * r₂) :
    (c * b₁ = c * I * r₁ ∧ c * b₂ = c * I * r₂ ∧ c * b₁ * r₂ = c * b₂ * r₁) ∧
      ¬ GeneratorModeUnit K q (c * I) me := by
  refine ⟨⟨by rw [h₁]; ring, by rw [h₂]; ring, by rw [h₁, h₂]; ring⟩, fun h' => hc ?_⟩
  have e := h'.unit_eq
  rw [mul_assoc, h.unit_eq] at e
  exact mul_right_cancel₀ hme (by rw [e, one_mul])

end Unit

end QOU.Nuclear.BondShareClosedStrands

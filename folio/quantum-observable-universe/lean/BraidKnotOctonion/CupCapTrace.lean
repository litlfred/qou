import Mathlib.Combinatorics.Enumerative.Catalan.Basic
import Mathlib.LinearAlgebra.Trace
import Mathlib.Data.Finset.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# The trace of a cup after a cap

Let `cap : M → M'` and `cup : M' → M` be maps of finite free modules with `cap ∘ cup = d`. The
trace is cyclic, so `cup ∘ cap` has trace `d · rank M'`.

* `trace_cup_cap`: that trace.
* `trace_conj`: conjugating by an automorphism of `M` (carrying the pair by a braid) keeps it.
* `share_eq_rank_ratio`: the share `s`, defined by `trace (cup ∘ cap) = s · trace (d · 1)`, is the
  ratio of the ranks: `rank M' = s · rank M`.
* `four_strands`: on four closed two-state strands (`rank M = catalan 2`, `rank M' = catalan 1`) the
  share is `1/2`, for an explicit cup and cap and every loop value `d ≠ 0`.
* `channel_probability_free`: on two open strands, symmetry fixes no value for the projector.
* `share_closed`, `share_half_iff`, `share_gt_quarter`: when the ranks are consecutive Catalan
  numbers, `2(2m + 1) s = m + 2`; this is `1/2` exactly for `m = 1` and always more than `1/4`.
* `fcc_edge_in_two_tetrahedra`: every nearest-neighbour edge of the face-centred cubic lattice lies
  in exactly two regular tetrahedra.
* `bond_share_closed_strands`: these statements together.

Use: `QOU/Nuclear/BondShareClosedStrands.lean`. The cup-cap factorisation of a Temperley-Lieb
generator is standard [temperley-lieb1971], [jones1983], [kauffman1987].
-/

set_option autoImplicit false

namespace BraidKnotOctonion.CupCapTrace

variable {R M M' : Type*} [CommRing R] [AddCommGroup M] [Module R M]
  [AddCommGroup M'] [Module R M']

/-- **The trace of one bond** is the loop value times the rank of the module of the other strands. -/
theorem trace_cup_cap [Module.Free R M] [Module.Finite R M] [Module.Free R M'] [Module.Finite R M']
    [StrongRankCondition R] (cup : M' →ₗ[R] M) (cap : M →ₗ[R] M') (d : R)
    (h : cap ∘ₗ cup = d • LinearMap.id) :
    LinearMap.trace R M (cup ∘ₗ cap) = d * (Module.finrank R M' : R) := by
  rw [LinearMap.trace_comp_comm', h, map_smul, LinearMap.trace_id, smul_eq_mul]

/-- **Carrying the bond by a braid** keeps its trace. -/
theorem trace_conj (b : M ≃ₗ[R] M) (e : M →ₗ[R] M) :
    LinearMap.trace R M (b.conj e) = LinearMap.trace R M e :=
  LinearMap.trace_conj' e b

/-- **The share of a bond is the ratio of the two ranks.** -/
theorem share_eq_rank_ratio [IsDomain R] [Module.Free R M] [Module.Finite R M] [Module.Free R M']
    [Module.Finite R M'] (cup : M' →ₗ[R] M) (cap : M →ₗ[R] M') {d s : R} (hd : d ≠ 0)
    (h : cap ∘ₗ cup = d • LinearMap.id)
    (hs : LinearMap.trace R M (cup ∘ₗ cap) = s * LinearMap.trace R M (d • LinearMap.id)) :
    (Module.finrank R M' : R) = s * Module.finrank R M := by
  rw [trace_cup_cap cup cap d h, map_smul, LinearMap.trace_id, smul_eq_mul] at hs
  exact mul_left_cancel₀ hd (by linear_combination hs)

/-- Four strands: the cup `1 ↦ (1, 0)` and the cap `(x, y) ↦ d x + y` give a bond of share `1/2`. -/
theorem four_strands [IsDomain R] {d s : R} (hd : d ≠ 0)
    (hs : LinearMap.trace R (R × R) (LinearMap.inl R R R ∘ₗ
        (d • LinearMap.fst R R R + LinearMap.snd R R R))
      = s * LinearMap.trace R (R × R) (d • LinearMap.id)) :
    Module.finrank R (R × R) = catalan 2 ∧ Module.finrank R R = catalan 1 ∧ s * 2 = 1 := by
  have h := share_eq_rank_ratio (LinearMap.inl R R R) (d • LinearMap.fst R R R + LinearMap.snd R R R)
    hd (by ext; simp) hs
  have h2 : Module.finrank R (R × R) = 2 := by rw [Module.finrank_prod, Module.finrank_self]
  rw [h2, Module.finrank_self] at h
  exact ⟨by rw [h2, catalan_two], by simp, by push_cast at h; exact h.symm⟩

/-- **The channel probability is free.** The symmetric endomorphisms of two open strands are spanned
by the identity `(1, 0)` and the projector `(0, 1)`. For every `s` there is exactly one linear
functional that is `1` on the identity and `s` on the projector. -/
theorem channel_probability_free (s : R) :
    ∃! φ : R × R →ₗ[R] R, φ (1, 0) = 1 ∧ φ (0, 1) = s := by
  refine ⟨LinearMap.fst R R R + s • LinearMap.snd R R R, by simp, ?_⟩
  rintro ψ ⟨h1, h2⟩
  ext
  · simp [h1]
  · simp [h2]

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

/-- **The share of a bond in a closed group of `2(m + 1)` strands**: if `s` is the ratio of the ranks
`catalan m` and `catalan (m + 1)`, then `2(2m + 1) s = m + 2`. -/
theorem share_closed {s : K} {m : ℕ} (h1 : (catalan m : K) = s * catalan (m + 1)) :
    2 * (2 * (m : K) + 1) * s = m + 2 := by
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

end Share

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

/-- **The share of one bond on closed strands.** `M` is the module of `2(m + 1)` strands closed to
the vacuum, `M'` that of the `2m` strands the bond leaves free, and `s` the share of the bond
`cup ∘ cap` carried by any braid `b`. -/
theorem bond_share_closed_strands {K M M' : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] [AddCommGroup M] [Module K M] [Module.Free K M] [Module.Finite K M]
    [AddCommGroup M'] [Module K M'] [Module.Free K M'] [Module.Finite K M']
    (cup : M' →ₗ[K] M) (cap : M →ₗ[K] M') (b : M ≃ₗ[K] M) {d s : K} (hd : d ≠ 0)
    (h : cap ∘ₗ cup = d • LinearMap.id) {m : ℕ} (hM : Module.finrank K M = catalan (m + 1))
    (hM' : Module.finrank K M' = catalan m)
    (hs : LinearMap.trace K M (b.conj (cup ∘ₗ cap))
      = s * LinearMap.trace K M (d • LinearMap.id)) :
    LinearMap.trace K M (b.conj (cup ∘ₗ cap)) = d * (catalan m : K) ∧
      2 * (2 * (m : K) + 1) * s = m + 2 ∧ (2 * s = 1 ↔ m = 1) ∧ 1 < 4 * s ∧
      ∀ v ∈ fccNN, ((fccNN ×ˢ fccNN).filter fun p =>
        p.1 - v ∈ fccNN ∧ p.2 - v ∈ fccNN ∧ p.1 - p.2 ∈ fccNN).card = 2 * 2 := by
  have ht := trace_cup_cap cup cap d h
  rw [hM'] at ht
  rw [trace_conj] at hs ⊢
  have hr := share_eq_rank_ratio cup cap hd h hs
  rw [hM, hM'] at hr
  have hc := share_closed hr
  exact ⟨ht, hc, share_half_iff hc, share_gt_quarter hc, fcc_edge_in_two_tetrahedra⟩

end BraidKnotOctonion.CupCapTrace

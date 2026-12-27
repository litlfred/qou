import BraidKnotOctonion.WhiteheadLemma1RootOfUnity
import Mathlib.Algebra.Star.BigOperators
import Mathlib.Tactic.LinearCombination

/-!
# van der Veen's tangle formula for every Whitehead chain

The Whitehead chain `W_{a,b,c,d}` is the closure of a composition of `a` full twists, `b` belts,
`c` clasps and `d` mirror clasps. With `t = s²`, van der Veen's formula for its normalised coloured
Jones polynomial is

    J_N(W_{a,b,c,d})(t) = Σ_{n<N} [2n+1]/[N] · T(n,t)^a B(n,t)^b C(n,t)^c C(n,t⁻¹)^d.

`[N]` vanishes at `t = e^{2πi/N}`, so for `b ≥ 1` the sum is written here without that division:
`[2n+1] B(n,t) / [N] = [N(2n+1)]/[N]` and `B(n,t) = [N(2n+1)]/[2n+1]` are Laurent polynomials
(`vdvBeltFused`, `belt`), and `chainJones` is the sum with those. `qnum_mul_chainJones` recovers
the printed formula at every `s ≠ 0`.

The framing factor `t^{(N²−1)/2}` of the clasp is present exactly when `c + d = 1`, as in the source.

-- Ref: [vanderveen2008] van der Veen, AGT 8 (2008) 603–624, Lemma 1 and its proof
-/

namespace QOU.Knot.WhiteheadChain

open QOU.Knot.FigureEightVolume

/-- The belt `B(n,t) = [N(2n+1)]/[2n+1]` as a Laurent polynomial in `s = t^{1/2}`. -/
noncomputable def belt (s : ℂ) (N n : ℕ) : ℂ :=
  ∑ j ∈ Finset.range N, (s ^ (((2 * n + 1 : ℕ)) : ℤ)) ^ ((N : ℤ) - 1 - 2 * j)

/-- `[2n+1] · B(n,t) = [N(2n+1)]`. -/
theorem belt_spec {s : ℂ} (hs : s ≠ 0) (N n : ℕ) :
    vdvQnum s (((2 * n + 1 : ℕ)) : ℤ) * belt s N n = vdvQnum s ((N : ℤ) * (2 * n + 1)) := by
  have key := telescope_zpow (s ^ (((2 * n + 1 : ℕ)) : ℤ)) (zpow_ne_zero _ hs) N
  unfold vdvQnum belt
  rw [div_mul_eq_mul_div]
  congr 1
  rw [zpow_neg s, key, ← zpow_mul, ← zpow_mul]
  congr 2 <;> push_cast <;> ring

/-- The full twist `T(n,t) = t^{n(n+1)}`. -/
noncomputable def twist (s : ℂ) (n : ℕ) : ℂ := s ^ (2 * ((n : ℤ) * (n + 1)))

/-- The clasp `C(n,t)` without the framing factor `t^{(N²−1)/2}`. -/
noncomputable def claspCore (s : ℂ) (N n : ℕ) : ℂ :=
  s ^ ((N : ℤ) * ((N : ℤ) - 1)) *
    ∑ k ∈ Finset.range (N - n), s ^ (-(2 * (N : ℤ) * ((n : ℤ) + k))) *
      ∏ j ∈ Finset.range n,
        (1 - s ^ (2 * ((N : ℤ) - ((j : ℤ) + 1) - k))) * (1 - s ^ (2 * ((j : ℤ) + 1 + k)))
          / (1 - s ^ (2 * ((j : ℤ) + 1)))

theorem vdvClasp_eq {s : ℂ} (hs : s ≠ 0) (N n : ℕ) :
    vdvClasp s N n = s ^ ((N : ℤ) ^ 2 - 1) * claspCore s N n := by
  unfold vdvClasp claspCore
  rw [zpow_add₀ hs, mul_assoc]

/-- The framing factor of a clasp: `t^{(N²−1)/2}` when the chain has a single clasp (`p = c + d`),
and `1` otherwise. -/
noncomputable def framing (s : ℂ) (N p : ℕ) : ℂ := if p = 1 then s ^ ((N : ℤ) ^ 2 - 1) else 1

/-- **The normalised coloured Jones polynomial of the Whitehead chain `W_{a,b,c,d}`**, `b ≥ 1`,
at `t = s²`. -/
noncomputable def chainJones (s : ℂ) (N : ℕ) (a : ℤ) (b c d : ℕ) : ℂ :=
  ∑ n ∈ Finset.range N, vdvBeltFused s N n * belt s N n ^ (b - 1) * twist s n ^ a
    * (framing s N (c + d) * claspCore s N n) ^ c
    * (framing s⁻¹ N (c + d) * claspCore s⁻¹ N n) ^ d

/-- The Whitehead link is the chain `W_{0,1,1,0}`. -/
theorem chainJones_whitehead {s : ℂ} (hs : s ≠ 0) (N : ℕ) :
    chainJones s N 0 1 1 0 = vdvWhiteheadLinkJones s N := by
  unfold chainJones vdvWhiteheadLinkJones
  refine Finset.sum_congr rfl fun n _ => ?_
  simp [framing, vdvClasp_eq hs]

/-- **van der Veen's formula for `W_{a,b,c,d}`**, multiplied by `[N]`:
`[N] J_N = Σ_{n<N} [2n+1] T^a B^b C^c C̄^d`. -/
theorem qnum_mul_chainJones {s : ℂ} (hs : s ≠ 0) (N : ℕ) (a : ℤ) {b : ℕ} (hb : 1 ≤ b) (c d : ℕ) :
    vdvQnum s N * chainJones s N a b c d
      = ∑ n ∈ Finset.range N, vdvQnum s (((2 * n + 1 : ℕ)) : ℤ) * twist s n ^ a * belt s N n ^ b
          * (framing s N (c + d) * claspCore s N n) ^ c
          * (framing s⁻¹ N (c + d) * claspCore s⁻¹ N n) ^ d := by
  obtain ⟨b, rfl⟩ : ∃ b', b = b' + 1 := ⟨b - 1, by omega⟩
  unfold chainJones
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun n _ => ?_
  have h : vdvQnum s N * vdvBeltFused s N n = vdvQnum s (((2 * n + 1 : ℕ)) : ℤ) * belt s N n :=
    (vdvBeltFused_spec s hs N n).trans (belt_spec hs N n).symm
  rw [Nat.add_sub_cancel, pow_succ]
  linear_combination (belt s N n ^ b * twist s n ^ a
    * (framing s N (c + d) * claspCore s N n) ^ c
    * (framing s⁻¹ N (c + d) * claspCore s⁻¹ N n) ^ d) * h

/-- Complex conjugation of the clasp. -/
theorem claspCore_star (s : ℂ) (N n : ℕ) :
    claspCore (starRingEnd ℂ s) N n = starRingEnd ℂ (claspCore s N n) := by
  unfold claspCore
  simp only [map_mul, map_sum, map_prod, map_zpow₀, map_div₀, map_sub, map_one]

theorem framing_star (s : ℂ) (N p : ℕ) :
    framing (starRingEnd ℂ s) N p = starRingEnd ℂ (framing s N p) := by
  unfold framing
  split_ifs <;> simp

end QOU.Knot.WhiteheadChain

import QOU.FluidDynamics.AetherTLCellMarkovTower

/-!
# The form of Jones's trace, in one statement

`jones_trace_form_nondegenerate` states every item of the page of that name. The algebra on `n + 1`
strands is `TLFin K (q + t) n`, `qd q t m` is the quantum integer `[m + 1]`, and `u = [2]⁻¹`.

**Status:** no sorry; no axioms beyond Lean's standard three.
-/

namespace QOU.FluidDynamics.AetherTLCell

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.FluidDynamics.AetherFusionCited (qd)

/-- **The form `(x, y) ↦ τ(x y)` on the Temperley–Lieb algebra with `M = n + 1` strands.**
(0) `τ` is `[2]^{-M}` times Jones's trace, `τ 1 = 1`, and `τ` on
`M + 1` strands restricts to `τ` on `M` strands.
(a) `τ(p_M) = [M + 1] [2]^{-M}` if `[1], …, [M]` are units. (b) The form is nondegenerate if
`[1], …, [M + 1]` are units. (c) It is degenerate if `[1], …, [r]` are units and `[r + 1] = 0` for some
`r` with `1 ≤ r ≤ M`. (c') If `[1], …, [M]` are units, it is nondegenerate exactly if `[M + 1]` is not a
zero divisor. (d) Over `ℤ/p` it is nondegenerate exactly if `[3], …, [M + 1]` are not zero. -/
theorem jones_trace_form_nondegenerate :
    (∀ {K : Type*} [CommRing K] {q t u : K} (hqt : q * t = 1) (hu : u * (q + t) = 1) (n : ℕ),
      (∀ x : TLFin K (q + t) n, (aetherMarkovTower (q + t) hqt rfl hu).τ n x
        = u ^ (n + 1) * markovTr (q + t) q t n x) ∧
      (aetherMarkovTower (q + t) hqt rfl hu).τ n 1 = 1 ∧
      (∀ x : TLFin K (q + t) n, (aetherMarkovTower (q + t) hqt rfl hu).τ (n + 1) (incl (q + t) n x)
        = (aetherMarkovTower (q + t) hqt rfl hu).τ n x) ∧
      ((∀ i ≤ n, IsUnit (qd q t i)) →
        (aetherMarkovTower (q + t) hqt rfl hu).τ n (jw (q + t) n) = qd q t (n + 1) * u ^ (n + 1)) ∧
      ((∀ i ≤ n + 1, IsUnit (qd q t i)) → ∀ x : TLFin K (q + t) n,
        (∀ y, (aetherMarkovTower (q + t) hqt rfl hu).τ n (x * y) = 0) → x = 0) ∧
      (Nontrivial K → ∀ r ≤ n, (∀ i ≤ r, IsUnit (qd q t i)) → qd q t (r + 1) = 0 →
        ∃ x : TLFin K (q + t) n, x ≠ 0 ∧
          ∀ y, (aetherMarkovTower (q + t) hqt rfl hu).τ n (x * y) = 0) ∧
      ((∀ i ≤ n, IsUnit (qd q t i)) →
        ((∀ x : TLFin K (q + t) n, (∀ y, (aetherMarkovTower (q + t) hqt rfl hu).τ n (x * y) = 0) → x = 0) ↔
          ∀ c, c * qd q t (n + 1) = 0 → c = 0))) ∧
    ∀ {p : ℕ} [Fact p.Prime] {q t u : ZMod p} (hqt : q * t = 1) (hu : u * (q + t) = 1) (n : ℕ),
      (∀ x : TLFin (ZMod p) (q + t) n,
        (∀ y, (aetherMarkovTower (q + t) hqt rfl hu).τ n (x * y) = 0) → x = 0) ↔
        ∀ j, 2 ≤ j → j ≤ n + 1 → qd q t j ≠ 0 := by
  refine ⟨fun {K} _ {q t u} hqt hu n => ⟨fun _ => rfl, ?_,
    (aetherMarkovTower (q + t) hqt rfl hu).tr_incl n,
    fun h => ?_, aether_nondegenerate (q + t) hqt rfl hu n, fun _ r hr h h0 => ?_, fun h => ?_⟩,
    fun hqt hu n => aether_nondegenerate_iff_zmod hqt hu n⟩
  · induction n with
    | zero => exact (aetherMarkovTower (q + t) hqt rfl hu).tr_one
    | succ n ih => rw [← map_one (incl (q + t) n), (aetherMarkovTower (q + t) hqt rfl hu).tr_incl, ih]
  · obtain ⟨-, h1, -⟩ := tau_jw_two_routes (q + t) hqt rfl hu n h
    rw [h1, mul_comm]
  · by_contra hx
    refine aether_not_nondegenerate (q + t) hqt rfl hu n r hr h h0 fun x hxy => ?_
    by_contra h1
    exact hx ⟨x, h1, hxy⟩
  · refine (nondegenerate_iff_regular (aetherMarkovTower (q + t) hqt rfl hu)
      (aether_delta_mul_u (q + t) rfl hu) n fun k hk => ?_).trans ?_
    · rw [qint_succ_eq_qd hqt rfl]; exact h k hk
    · rw [qint_succ_eq_qd hqt rfl, mem_nonZeroDivisors_iff_right]

end QOU.FluidDynamics.AetherTLCell

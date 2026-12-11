import Mathlib.Tactic

/-!
# QOU.Nuclear.BulkEdgeShare — port conservation fixes the bulk edge share, whatever a bond carries

Owner card 2026-12-07 20:57Z ("Derive the share, then PR"). Audit
`docs/audits/2026-12-07-bulk-edge-share-derivation.md`; probe
`computations/probes/bulk_edge_share/` (preregistered).

The question: the production bulk edge share at FCC degree `12` is `s = 1/2`, while the port
cap's premise P1 (`ThreeStrandPortCapDerivation.bond_uses_one_pair`: a bond uses `p = 2` of a
nucleon's `P = 6` ports) gives `s = 1/4`. Could `1/2` come back through a multiplicity P1 does not
see (two strands per bond, both orientations, spin or isospin doubling)?

**No, for any multiplicity that every bond carries alike.** Let a bond use `p > 0` ports at each
end, let `s` be a bulk bond's occupancy, and keep the premise from which P1 was derived: `K₄` (the
corpus `⁴He`, degree `3`) uses every port of each of its nucleons, `3·p = P`. A bulk nucleon
(degree `12`) cannot use more ports than it has, `12·s·p ≤ P`. Then `4·s ≤ 1`
(`bulk_share_le_quarter`), with equality when the bulk is saturated (`bulk_share_eq_quarter`). The
value of `p` cancels, so replacing `p` by `m·p` for any `m > 0` changes nothing
(`bulk_share_le_quarter_of_multiplicity`), and `s = 1/2` is excluded (`not_half_share`).

**The exact extra premise for `1/2`.** Under saturation at both ends, `2·s = 1` holds if and only
if a bulk bond uses half the ports per end that a `K₄` bond uses, `2·p_bulk = p_K₄`
(`half_share_iff_port_halving`). That premise is named as the class `BulkBondPortHalving` (no
instance; nothing in the corpus supplies it). Equivalently (`half_share_alpha_half_used`), with one
port count for all bonds, `s = 1/2` in the bulk forces `K₄` to use at most half its ports, which
is the W6 reading P1 was derived to exclude.

**The rank-`N` antisymmetriser.** If antisymmetrisers satisfy the coset recursion
`(n+1)·A_{n+1} = A_n − n·A_n s A_n` and the top one vanishes (`Λ^{N+1}(ℂ^N) = 0`), then
`N·(A_N s A_N) = A_N` (`exchange_coeff_of_top_vanishing`): the classical `1/N = 1/4` at `N = 4`
(checked exactly in the probe, with the `q`-version `A T A = (q^N/[N]_q)·A`). The coefficient does
not depend on the degree of any nucleon, so it is not the degree-`12` share; it equals the cap
`3/12` only because `12 = 3·4` (`cap_eq_fibre_inverse_iff`).

Generic over an ordered commutative ring (the antisymmetriser lemma over any ring), division-free
(§7c). No measured value, no `q₀`.
-/

namespace QOU.Nuclear.BulkEdgeShare

section PortConservation

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **The bulk share is at most `1/4`.** A bond uses `p > 0` ports at each end, `K₄` saturates
the `P` ports of each of its degree-`3` nucleons (`3·p = P`), and a degree-`12` bulk nucleon uses
at most its ports (`12·s·p ≤ P`). Then `4·s ≤ 1`, whatever `p` and `P` are. -/
theorem bulk_share_le_quarter {p P s : K} (hp : 0 < p) (hK4 : 3 * p = P)
    (hbulk : 12 * s * p ≤ P) : 4 * s ≤ 1 := by
  by_contra h
  push_neg at h
  have h1 : 0 < (4 * s - 1) * p := mul_pos (by linarith) hp
  nlinarith

/-- **Saturated bulk: the share is exactly `1/4`.** -/
theorem bulk_share_eq_quarter {p P s : K} (hp : 0 < p) (hK4 : 3 * p = P)
    (hsat : 12 * s * p = P) : 4 * s = 1 := by
  refine le_antisymm (bulk_share_le_quarter hp hK4 hsat.le) ?_
  by_contra h
  push_neg at h
  have h1 : 0 < (1 - 4 * s) * p := mul_pos (by linarith) hp
  nlinarith

/-- **A multiplicity carried by every bond cancels.** If each bond's port use is `m·p` with
`m > 0` (two strands, two orientations, a spin or isospin doubling, …), the bound is unchanged. -/
theorem bulk_share_le_quarter_of_multiplicity {m p P s : K} (hm : 0 < m) (hp : 0 < p)
    (hK4 : 3 * (m * p) = P) (hbulk : 12 * s * (m * p) ≤ P) : 4 * s ≤ 1 :=
  bulk_share_le_quarter (mul_pos hm hp) hK4 hbulk

/-- **The production bulk share `1/2` is excluded** by `K₄` saturation and port conservation with
one per-bond port count. -/
theorem not_half_share {p P s : K} (hp : 0 < p) (hK4 : 3 * p = P) (hbulk : 12 * s * p ≤ P) :
    2 * s ≠ 1 := by
  intro h
  have := bulk_share_le_quarter hp hK4 hbulk
  nlinarith

/-- **`s = 1/2` leaves `K₄` at most half used.** With one per-bond port count `p` and a bulk that
uses at most its `P` ports, the share `2·s = 1` forces `2·(3·p) ≤ P`: the degree-`3` nucleons of
`K₄` use at most half their ports, the W6 reading. -/
theorem half_share_alpha_half_used {p P s : K} (hs : 2 * s = 1) (hbulk : 12 * s * p ≤ P) :
    2 * (3 * p) ≤ P := by
  have : 12 * s * p = 2 * (3 * p) := by linear_combination (6 * p) * hs
  linarith

/-- **Named premise (no instance): a bulk bond uses half the ports per end of a `K₄` bond.**
Nothing in the corpus supplies it; it is exactly what the share `1/2` needs
(`half_share_iff_port_halving`). -/
class BulkBondPortHalving (pAlpha pBulk : K) : Prop where
  halve : 2 * pBulk = pAlpha

/-- **The share `1/2` is equivalent to port halving.** With `K₄` saturated at `p_K₄`
(`3·p_K₄ = P`) and the bulk saturated at `p_bulk > 0` (`12·s·p_bulk = P`),
`2·s = 1 ↔ 2·p_bulk = p_K₄`. -/
theorem half_share_iff_port_halving {pAlpha pBulk P s : K} (hpb : 0 < pBulk)
    (hK4 : 3 * pAlpha = P) (hsat : 12 * s * pBulk = P) : 2 * s = 1 ↔ 2 * pBulk = pAlpha := by
  constructor
  · intro hs
    have h : 3 * (2 * pBulk - pAlpha) = 0 := by linear_combination (-6 * pBulk) * hs + hsat - hK4
    have h3 : (3 : K) ≠ 0 := by norm_num
    have := (mul_eq_zero.mp h).resolve_left h3
    linear_combination this
  · intro hh
    have h : pBulk * (12 * s - 6) = 0 := by linear_combination hsat - hK4 - 3 * hh
    have h12 := (mul_eq_zero.mp h).resolve_left hpb.ne'
    have h6 : (6 : K) * (2 * s - 1) = 0 := by linear_combination h12
    have := (mul_eq_zero.mp h6).resolve_left (by norm_num)
    linear_combination this

/-- Under the named premise and saturation at both ends, the bulk share is `1/2`. -/
theorem half_share_of_port_halving {pAlpha pBulk P s : K} [h : BulkBondPortHalving pAlpha pBulk]
    (hpb : 0 < pBulk) (hK4 : 3 * pAlpha = P) (hsat : 12 * s * pBulk = P) : 2 * s = 1 :=
  (half_share_iff_port_halving hpb hK4 hsat).mpr h.halve

/-- With P1's own numbers (`p = 2`, `P = 6`) a saturated bulk gives `4·s = 1`, the value of the
conjecture audit's `bulk_share_of_three_pairs`. -/
theorem bulk_share_P1 {s : K} (hsat : 12 * s * 2 = 6) : 4 * s = 1 :=
  bulk_share_eq_quarter (p := 2) (P := 6) two_pos (by norm_num) hsat

end PortConservation

section Antisymmetriser

variable {R : Type*} [Ring R]

/-- **The rank-`N` exchange coefficient.** If `A`, `A'` (antisymmetrisers on `n` and `n + 1`
factors) and the transposition `s` of factors `n`, `n + 1` satisfy the coset recursion
`(n + 1)·A' = A − n·(A s A)`, and the top antisymmetriser vanishes (`A' = 0`, as on
`(ℂ^n)^{⊗(n+1)}` where `Λ^{n+1}(ℂ^n) = 0`), then `n·(A s A) = A`: at `n = 4`, `A s A = A/4`. -/
theorem exchange_coeff_of_top_vanishing (A A' s : R) (n : ℕ)
    (hrec : ((n : R) + 1) * A' = A - (n : R) * (A * s * A)) (htop : A' = 0) :
    (n : R) * (A * s * A) = A := by
  rw [htop, mul_zero] at hrec
  exact (sub_eq_zero.mp hrec.symm).symm

/-- The exchange coefficient `1/N` equals the port-cap share `3/d` exactly when `d = 3·N`
(cross-multiplied): at `N = 4` only at the FCC degree `d = 12`. The coefficient itself does not
depend on `d`. -/
theorem cap_eq_fibre_inverse_iff (d N : ℕ) : 3 * N = d * 1 ↔ d = 3 * N := by omega

end Antisymmetriser

end QOU.Nuclear.BulkEdgeShare

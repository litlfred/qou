import QOU.Nuclear.TurnbackTraceShare

/-!
# Under the cup–cap bond ruling, every bond's trace share is `1/[2]`

Bean `qou-h1e0`. Audit `docs/audits/2026-12-18-ruled-bond-share-trace.md`.

Owner ruling 2026-12-07: the bond word between two nucleons is the Temperley–Lieb cup–cap
`e = q − σ` (`TurnbackTraceShare.turnback`), for every bond. The class
`TurnbackTraceShare.ClosedEdgeCarriesTurnback` asks that a closed (bulk) edge carry the turnback, and
leaves an open edge on `σ`. This file isolates what is left once the ruling is used:

* `ShareIsBondWordTrace` (primary conjecture, **no instance**): a bond's share is the Markov trace of
  its bond word. This is the one reading that remains.
* `closedEdgeCarriesTurnback_of_ruling`: under that reading and the ruling, every edge (open or
  closed) is an instance of `ClosedEdgeCarriesTurnback`.
* `ruled_share_mul`: so every bond's share `s` satisfies `s·(q² + 1) = q`, i.e. `s = 1/[2]`.
* `ruled_share_ne_zD`: for `0 < q ≠ 1` that share is not the open weight `z_D`. So any rule that
  gives an open edge `z_D = tr σ` (the one-cell rule `OneCellEdgeShareRule`, rows L1 and TL1) is not
  the trace of the ruled bond word: it needs an edge that carries `σ`, which the ruling does not
  provide.

Ring-first: no division, no field.
-/

namespace QOU.Nuclear.RuledBondShareTrace

open QOU.Nuclear.TurnbackTraceShare

section Algebra

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **Primary conjecture (no instance).** A bond's share is the Markov trace of its bond word. -/
class ShareIsBondWordTrace (tr : A → R) (bond : A) (s : R) : Prop where
  share : s = tr bond

/-- Under the cup–cap ruling (`bond = turnback q σ`) the reading gives `ClosedEdgeCarriesTurnback`
for every edge, open or closed. -/
theorem closedEdgeCarriesTurnback_of_ruling (tr : A → R) (q : R) (σ : A) (s : R)
    [h : ShareIsBondWordTrace tr (turnback q σ) s] : ClosedEdgeCarriesTurnback tr q σ s :=
  ⟨h.share⟩

/-- Every ruled bond's share is `1/[2]` under convention D: `s·(q² + 1) = q`. -/
theorem ruled_share_mul (tr : A → R) {q z s : R} {σ : A}
    (hsub : ∀ x y : A, tr (x - y) = tr x - tr y)
    (halg : ∀ r : R, tr (algebraMap R A r) = r) (hz : tr σ = z)
    (hD : z * (q ^ 2 + 1) = q ^ 3) [h : ShareIsBondWordTrace tr (turnback q σ) s] :
    s * (q ^ 2 + 1) = q := by
  rw [h.share]; exact trace_turnback_mul tr hsub halg hz hD

end Algebra

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- For `0 < q ≠ 1`, a share with `s·(q² + 1) = q` is not the open weight `z`
(`z·(q² + 1) = q³`). -/
theorem ruled_share_ne_zD {q s z : R} (hq : 0 < q) (hq1 : q ≠ 1)
    (hs : s * (q ^ 2 + 1) = q) (hz : z * (q ^ 2 + 1) = q ^ 3) : s ≠ z := by
  intro hsz
  subst hsz
  have h3 : q ^ 3 = q := hz.symm.trans hs
  have hfac : q * ((q - 1) * (q + 1)) = 0 := by linear_combination h3
  rcases mul_eq_zero.mp hfac with h0 | h0
  · exact absurd h0 (ne_of_gt hq)
  · rcases mul_eq_zero.mp h0 with h1 | h1
    · exact hq1 (by linear_combination h1)
    · have : 0 < q + 1 := by positivity
      exact absurd h1 (ne_of_gt this)

end Ordered

end QOU.Nuclear.RuledBondShareTrace

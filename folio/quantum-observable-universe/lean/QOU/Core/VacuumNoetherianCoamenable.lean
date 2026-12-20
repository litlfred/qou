import QOU.Core.VacuumNoetherianRankTwo
import QOU.BraidsAndKnots.FibreCoamenabilityBraided

/-!
# Axiom 3(b) gives co-amenability: the fibre rank is the Frobenius–Perron dimension

`QOU.BraidsAndKnots.FibreCoamenabilityBraided` reduces N46 to a premise: the fibre functor is
co-amenable (Kesten's form, `Coamenable 2 n catalan`), which holds iff the fibre rank `n` equals
`FPdim V = 2` (`tl_coamenable_iff_eq_two`). Here the premise is derived from the observability
axioms rather than assumed.

* Condition 3(b), the Noetherian vacuum algebra (the vacuum ring `T(τ V)/(τ coev)` cut out by the
  transcribed coevaluation), gives `n ≤ 2`
  (`QuantumObservableUniverse.fibreRank_le_two`).
* Faithfulness of the fibre functor on the invariant spaces, `Cat_k = dim Hom(𝟙, V^{⊗2k})` embedding
  in `τ(V)^{⊗2k}` (`InvariantsFit 2 n catalan`), gives `2 ≤ n`: already at `k = 2`, `Cat₂ = 2` does
  not fit in rank `1` (`two_le_of_invariantsFit`).
* So `n = 2 = FPdim V` (`QuantumObservableUniverse.fibreRank_eq_FPdim`), and the fibre functor is
  co-amenable (`QuantumObservableUniverse.coamenable`).

Only `2 ≤ n` is taken from faithfulness; the upper bound, which is the content of N46, comes from
the axiom. Ring-first: any nontrivial commutative ring, counts over `ℕ`; no `q`, no field.

-- Ref: [zhang1998] Non-Noetherian regular rings of dimension 2 (the cup algebra, `n ≥ 3`).
-- Ref: [kyed2008-l2-betti-coamenable] https://arxiv.org/abs/0704.1582 Thm 4.3, 4.4.
-- Ref: [egno2015] Tensor categories, §3.3 (Frobenius–Perron dimension).
-/

set_option autoImplicit false

namespace QOU

open Module QOU.BraidsAndKnots.FibreCoamenabilityBraided

universe u v w

/-- Faithfulness on the Temperley–Lieb invariants forces rank at least two: `Cat₂ = 2` invariants of
`V^{⊗4}` do not embed in a fibre of rank `n ≤ 1`. -/
theorem two_le_of_invariantsFit {n : ℕ} (hfit : InvariantsFit 2 n catalan) : 2 ≤ n := by
  have h := hfit 2
  rw [catalan_two] at h
  by_contra hlt
  interval_cases n <;> norm_num at h

/-- **Fibre rank equals FPdim.** Condition 3(b) and faithfulness on the invariants give `n = 2`,
the Frobenius–Perron dimension of the Temperley–Lieb generator (`tl_FPdim`). -/
theorem QuantumObservableUniverse.fibreRank_eq_FPdim {R : Type w} [CommRing R] [Nontrivial R]
    (Q : QuantumObservableUniverse.{u, v, w} R) {n : ℕ}
    (b : letI := Q.catInst; Basis (Fin n) R (Q.fibreFunctor.obj Q.fundamentalObj))
    (hfit : InvariantsFit 2 n catalan) : n = 2 :=
  le_antisymm (Q.fibreRank_le_two b) (two_le_of_invariantsFit hfit)

/-- **The co-amenability premise of N46 is derived from axiom 3(b).** A fibre functor of a quantum
observable universe that is faithful on the Temperley–Lieb invariants is co-amenable. -/
theorem QuantumObservableUniverse.coamenable {R : Type w} [CommRing R] [Nontrivial R]
    (Q : QuantumObservableUniverse.{u, v, w} R) {n : ℕ}
    (b : letI := Q.catInst; Basis (Fin n) R (Q.fibreFunctor.obj Q.fundamentalObj))
    (hfit : InvariantsFit 2 n catalan) : Coamenable 2 n catalan :=
  (tl_coamenable_iff_eq_two (two_le_of_invariantsFit hfit)).mpr (Q.fibreRank_eq_FPdim b hfit)

end QOU

import Mathlib.Data.Multiset.Basic
import QOU.StandardModel.ColourHaarDegreeThree
import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

set_option autoImplicit false

/-!
# The link integral for the coloured-surface sum, as a named hypothesis (S6, epic `qou-f2xg`)

Premise 2 of the string-tension result splits in two (see
`docs/audits/2026-12-25-confinement-remaining-gaps.md`). For a planar disc, the surface sum follows
from the paper's Markov trace once the plaquette is taken to be the inverse full twist
(`ColourTwistContentBridge`). For surfaces in dimension ≥ 3, three or more plaquettes can share a
link. Gluing them needs the **link integral**: the Haar state of the quantum coordinate algebra
`O_q(SL₃)`, through its Peter–Weyl decomposition.

`QuantumHaarGluing` lists exactly the properties of that integral that the gluing uses. They are
stated over a commutative ring, with no matrices and no field:

* `inv m`: the number of independent couplings (the dimension of the invariants of the tensor
  product) at a link carrying the channels `m`, which is what the Haar integral over that link
  projects onto;
* `inv_zero`, `inv_one`, `inv_two`: the empty link couples once; a single non-trivial channel does
  not couple (Haar invariance); two channels couple once exactly when one is the dual of the other
  (Schur orthogonality);
* `inv_fuse`: a link with three or more channels is reduced by fusing two of them (recoupling);
* `qdim_unit`: the quantum dimensions are units, so the factor `1 / d_λ` per link exists in `R`;
* `qdim_balanced`: the quantum dimension of the channel of `λ` is the paper's Jimbo–Markov trace
  weight `trW λ` of block `λ`, rescaled by the derived factor `qi^{2|λ|}`. Here `trW` is a
  **parameter** (the paper's trace), not a free field, and the channel data are fixed to SU(3).

The counting fields (`inv`, `fusion`) are satisfied by any rigid fusion ring, so they are not the
obstruction. The substance is that these counts are what the Haar integral over a link projects
onto, and `qdim_balanced`, which ties that integral to the paper's trace. Without the rescaling the
hypothesis has no instance at generic `q` (`raw_trace_inconsistent`). The rescaling keeps every
block ratio (`balanced_ratio`) and every nonzero block weight (`balanced_ne_zero_iff`). The paper's
(degree-three) trace satisfies the balanced tie on the trivial channel
(`paper_trace_triv_consistent`, from `ColourHaarDegreeThree`).

**No instance is given.** The library has the Haar state and Peter–Weyl basis for `O_q(SU(2))` over
a commutative ring (`CompactQuantumMetrics/OqSU2PeterWeylPerfect.lean`,
`OqSU2HaarDiagonal.lean`), but none for `O_q(SL₃)`. The cited theorem that would supply one is the
existence and uniqueness of the Haar functional on `O_q(G)` for `q` not a root of unity over a field
(Woronowicz 1987; Klimyk–Schmüdgen 1997, Ch. 11). The Markov compatibility is Jones 1987 / Wenzl
1988 for the `N = 3` specialisation. Full data are in the audit doc.

## What follows from the hypothesis (proved here)

* `free_edge_trivial`: a plaquette whose edge lies in no other plaquette (a free edge, away from the
  Wilson loop) must carry the trivial channel. So open surfaces do not contribute.
* `chain_constant`: along a chain of plaquettes glued pairwise across two-plaquette links with
  opposite orientation, the channel is constant. On a planar disc, where every interior link has
  exactly two plaquettes, the coloured sum reduces to the single-channel sum derived from the trace.
-/

namespace QOU.StandardModel.ColourHaarLinkGluing

/-- The SU(3) channel of a partition `(l₁, l₂, l₃)` with at most three rows. -/
def chan (l : ℕ × ℕ × ℕ) : ℕ × ℕ := (l.1 - l.2.1, l.2.1 - l.2.2)

/-- The size `|λ|` of a partition with at most three rows. -/
def psize (l : ℕ × ℕ × ℕ) : ℕ := l.1 + l.2.1 + l.2.2

/-- The trivial SU(3) channel. -/
def triv : ℕ × ℕ := (0, 0)

/-- The dual (conjugate) channel, `(a, b) ↦ (b, a)`. -/
def dual (c : ℕ × ℕ) : ℕ × ℕ := (c.2, c.1)

theorem dual_dual (c : ℕ × ℕ) : dual (dual c) = c := rfl

/-- **The balanced trace weight.** `trW λ` is the paper's (raw) Jimbo–Markov trace of a minimal
idempotent of block `λ`. Its balanced form rescales the trace on `n` strands by `qi^{2n}`. -/
def balanced {R : Type*} [CommRing R] (qi : R) (trW : ℕ × ℕ × ℕ → R) (l : ℕ × ℕ × ℕ) : R :=
  qi ^ (2 * psize l) * trW l

/-- **The link integral of `O_q(SL₃)`, as used by the strong-coupling gluing.** A named hypothesis
with no instance in the library.

The channel data are fixed to SU(3). The trace weights `trW` are a **parameter**: the paper's
Jimbo–Markov trace of the minimal idempotents. They are not a free field. The quantum dimension is
tied to them through the balanced normalisation (`qdim_balanced`). The unrescaled version has no
instance at generic `q` (`raw_trace_inconsistent`). -/
structure QuantumHaarGluing (R : Type*) [CommRing R] (qi : R) (trW : ℕ × ℕ × ℕ → R) where
  /-- Quantum dimension `d_λ ∈ R` of each channel. -/
  qdim : ℕ × ℕ → R
  qdim_unit : ∀ c, IsUnit (qdim c)
  /-- **The tie to the paper's trace.** For every partition with at most three rows, the quantum
  dimension of its channel is the balanced trace weight of its block. -/
  qdim_balanced : ∀ l, qdim (chan l) = balanced qi trW l
  /-- Number of independent couplings at a link carrying the channels `m`. -/
  inv : Multiset (ℕ × ℕ) → ℕ
  inv_zero : inv 0 = 1
  inv_one : ∀ c, inv {c} = if c = triv then 1 else 0
  inv_two : ∀ c d, inv {c, d} = if d = dual c then 1 else 0
  /-- Fusion multiplicities `N_{cd}^e` of the channels. -/
  fusion : ℕ × ℕ → ℕ × ℕ → ℕ × ℕ → ℕ
  /-- A link carrying three or more channels is reduced by fusing two of them. This is the
  recoupling (`6j`) step that the gluing uses where three or more plaquettes meet. -/
  inv_fuse : ∀ (c d : ℕ × ℕ) (s : Multiset (ℕ × ℕ)) (F : Finset (ℕ × ℕ)),
    (∀ e, fusion c d e ≠ 0 → e ∈ F) →
    inv (c ::ₘ d ::ₘ s) = ∑ e ∈ F, fusion c d e * inv (e ::ₘ s)

/-! ### The normalisation: raw trace inconsistent, balanced trace keeps block ratios -/

/-- **Without the rescaling there is no instance.** If the quantum dimension of each channel were
the raw trace weight, then the empty diagram (weight `1`) and the column `(1,1,1)` (weight `q⁶`,
`ColourHaarDegreeThree.jTrace_haarProj`), which share the trivial channel, would force `q⁶ = 1`. -/
theorem raw_trace_inconsistent {R : Type*} [CommRing R] (q : R) (trW : ℕ × ℕ × ℕ → R)
    (qdim : ℕ × ℕ → R) (hraw : ∀ l, qdim (chan l) = trW l)
    (h_empty : trW (0, 0, 0) = 1) (h_column : trW (1, 1, 1) = q ^ 6) : q ^ 6 = 1 := by
  rw [← h_column, ← hraw, ← h_empty, ← hraw]; rfl

/-- **The balanced trace agrees on the trivial channel.** With `q · qi = 1`, the empty diagram and
the column `(1,1,1)` have the same balanced weight. -/
theorem balanced_triv_consistent {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1)
    (trW : ℕ × ℕ × ℕ → R) (h_empty : trW (0, 0, 0) = 1) (h_column : trW (1, 1, 1) = q ^ 6) :
    balanced qi trW (1, 1, 1) = balanced qi trW (0, 0, 0) := by
  simp only [balanced, psize, h_empty, h_column]
  rw [show 2 * (1 + 1 + 1) = 6 from rfl, ← mul_pow, mul_comm, hqi]; simp

/-- **Rescaling keeps every block ratio.** For blocks of the same size, the balanced weights stand in
the same ratio as the raw ones: `balanced λ · trW μ = balanced μ · trW λ`. -/
theorem balanced_ratio {R : Type*} [CommRing R] (qi : R) (trW : ℕ × ℕ × ℕ → R)
    (l m : ℕ × ℕ × ℕ) (h : psize l = psize m) :
    balanced qi trW l * trW m = balanced qi trW m * trW l := by
  simp only [balanced, h]; ring

/-- A nonzero raw weight stays nonzero after rescaling (`q` a unit), so the confinement level, which
reads only which block weights are nonzero, is unchanged. -/
theorem balanced_ne_zero_iff {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1)
    (trW : ℕ × ℕ × ℕ → R) (l : ℕ × ℕ × ℕ) : balanced qi trW l ≠ 0 ↔ trW l ≠ 0 := by
  have hu : IsUnit (qi ^ (2 * psize l)) := (IsUnit.of_mul_eq_one_right (b := qi) q hqi).pow _
  simp only [balanced, ne_eq, hu.mul_right_eq_zero]

variable {R : Type*} [CommRing R] {qi : R} {trW : ℕ × ℕ × ℕ → R}

/-- **Free edges force the trivial channel.** -/
theorem free_edge_trivial (H : QuantumHaarGluing R qi trW) (l : ℕ × ℕ) (h : H.inv {l} ≠ 0) :
    l = triv := by
  rw [H.inv_one] at h
  by_contra hne
  exact h (if_neg hne)

/-- **Two-plaquette links with opposite orientation force equal channels.** The link sees `l` and
the dual of `m`. -/
theorem two_link_eq (H : QuantumHaarGluing R qi trW) (l m : ℕ × ℕ) (h : H.inv {l, dual m} ≠ 0) :
    m = l := by
  rw [H.inv_two] at h
  by_contra hne
  refine h (if_neg fun h' => hne ?_)
  have := congrArg dual h'
  rwa [dual_dual, dual_dual] at this

/-- **Channels are constant along a glued chain.** -/
theorem chain_constant (H : QuantumHaarGluing R qi trW) (f : ℕ → ℕ × ℕ) (k : ℕ)
    (h : ∀ i < k, H.inv {f i, dual (f (i + 1))} ≠ 0) : ∀ i ≤ k, f i = f 0 := by
  intro i hi
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [two_link_eq H (f i) (f (i + 1)) (h i (by omega)), ih (by omega)]

open QOU.StandardModel.ColourHaarDegreeThree in
/-- **The paper's trace passes the degree-three check.** Take `trW` to be the paper's Jimbo–Markov
trace of the minimal idempotents. The empty diagram has weight `1`, and the column `(1,1,1)` has
weight `τ(Q⁻¹ Alt₃)`. Their balanced weights agree, as `qdim_balanced` requires for the trivial
channel. -/
theorem paper_trace_triv_consistent {q qi : R} (hqi : q * qi = 1) (hQ : IsUnit (Qn qi))
    (trW : ℕ × ℕ × ℕ → R) (h_empty : trW (0, 0, 0) = 1)
    (h_column : trW (1, 1, 1) =
      HeckeTemperleyLieb.Sl3JimboTower.jTrace R hqi 2 3 (haarProj hQ q)) :
    balanced qi trW (1, 1, 1) = balanced qi trW (0, 0, 0) :=
  balanced_triv_consistent hqi trW h_empty (h_column.trans (jTrace_haarProj hqi hQ))

end QOU.StandardModel.ColourHaarLinkGluing

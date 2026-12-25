import Mathlib.Data.Multiset.Basic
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
* `markov_compat`: the normalised Markov trace weight of block `λ` is the `U_q(sl₃)` quantum
  dimension, `y_λ · D^{|λ|} = d_λ` with `D = d_V`. This is how the Haar state is tied to the
  paper's trace.

The counting fields (`inv`, `fusion`) are satisfied by any rigid fusion ring, so they are not the
obstruction. The substance is that these counts are what the Haar integral over a link projects
onto, and `markov_compat`, which ties that integral to the paper's trace.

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

/-- **The link integral of `O_q(SL₃)`, as used by the strong-coupling gluing.** A named hypothesis
with no instance in the library. -/
structure QuantumHaarGluing (R : Type*) [CommRing R] (Λ : Type*) [DecidableEq Λ] where
  /-- The trivial channel. -/
  triv : Λ
  /-- The dual (conjugate) channel. -/
  dual : Λ → Λ
  dual_dual : ∀ l, dual (dual l) = l
  /-- Quantum dimension `d_λ ∈ R`. -/
  qdim : Λ → R
  qdim_unit : ∀ l, IsUnit (qdim l)
  /-- Number of independent couplings at a link carrying the channels `m`. -/
  inv : Multiset Λ → ℕ
  inv_zero : inv 0 = 1
  inv_one : ∀ l, inv {l} = if l = triv then 1 else 0
  inv_two : ∀ l m, inv {l, m} = if m = dual l then 1 else 0
  /-- Fusion multiplicities `N_{λμ}^ν` of the channels. -/
  fusion : Λ → Λ → Λ → ℕ
  /-- A link carrying three or more channels is reduced by fusing two of them. This is the
  recoupling (`6j`) step that the gluing uses where three or more plaquettes meet. -/
  inv_fuse : ∀ (l m : Λ) (s : Multiset Λ) (F : Finset Λ),
    (∀ n, fusion l m n ≠ 0 → n ∈ F) →
    inv (l ::ₘ m ::ₘ s) = ∑ n ∈ F, fusion l m n * inv (n ::ₘ s)
  /-- The fundamental channel `V`. -/
  fund : Λ
  /-- Strand number of a channel (the size of its partition). -/
  size : Λ → ℕ
  /-- Markov trace weight `y_λ` of the Wedderburn block. -/
  markov : Λ → R
  /-- **The tie to the paper's trace.** The normalised Markov weight is the quantum dimension:
  `y_λ · d_V^{|λ|} = d_λ`. -/
  markov_compat : ∀ l, markov l * qdim fund ^ size l = qdim l

variable {R Λ : Type*} [CommRing R] [DecidableEq Λ]

/-- **Free edges force the trivial channel.** -/
theorem free_edge_trivial (H : QuantumHaarGluing R Λ) (l : Λ) (h : H.inv {l} ≠ 0) :
    l = H.triv := by
  rw [H.inv_one] at h
  by_contra hne
  exact h (if_neg hne)

/-- **Two-plaquette links with opposite orientation force equal channels.** The link sees `l` and
the dual of `m`. -/
theorem two_link_eq (H : QuantumHaarGluing R Λ) (l m : Λ) (h : H.inv {l, H.dual m} ≠ 0) :
    m = l := by
  rw [H.inv_two] at h
  by_contra hne
  refine h (if_neg fun h' => hne ?_)
  have := congrArg H.dual h'
  rwa [H.dual_dual, H.dual_dual] at this

/-- **Channels are constant along a glued chain.** -/
theorem chain_constant (H : QuantumHaarGluing R Λ) (f : ℕ → Λ) (k : ℕ)
    (h : ∀ i < k, H.inv {f i, H.dual (f (i + 1))} ≠ 0) : ∀ i ≤ k, f i = f 0 := by
  intro i hi
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [two_link_eq H (f i) (f (i + 1)) (h i (by omega)), ih (by omega)]

end QOU.StandardModel.ColourHaarLinkGluing

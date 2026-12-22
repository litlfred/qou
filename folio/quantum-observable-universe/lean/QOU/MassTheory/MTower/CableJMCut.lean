/-
Copyright (c) 2026 Carl Leitner. Released under CC BY 4.0.

# The cable cut through Jucys–Murphy blocks, with no units hypothesis

`CableIntertwinerUnits.block_cable_cut_of_arrows` cuts the Markov trace through a window `H_{p+1}`
given orthogonal idempotents with a central sum, a primitive first one, and arrows. Here all of
these come from the Jucys–Murphy theory of `H_{p+1}` itself (`heckeTower`):

* the idempotents are the projectors `π_v` of a set of content vectors closed under admissible
  swaps (`CableJMSpectrum`, `proj_mul_proj`, `proj_idem`);
* their sum is central (`CableJMBlocks.block_comm`);
* `π_{v_0}` is primitive (`CableJMPrimitive.prim`);
* the arrows are products of intertwiners along swap paths (`SwapPath.arrow`).

So `jm_block_cable_cut` holds over any commutative ring where `q^{2d} − 1` is a unit for `d ≠ 0`,
for every block, with combinatorial data in place of the matrix-unit hypothesis of
`CableBlockCut.block_cable_cut`.
-/
import QOU.MassTheory.MTower.CableJMBlocks
import QOU.MassTheory.MTower.CableJMHecke
import QOU.MassTheory.MTower.CableIntertwinerUnits

namespace QOU.MassTheory.MTower.CableJMCut
open QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion
open QOU.MassTheory.MTower.CableIntertwinerUnits QOU.MassTheory.MTower.CableBlockCut
open QOU.MassTheory.MTower.CableContentVectors QOU.MassTheory.MTower.CableJMSpectrum
open QOU.MassTheory.MTower.CableJMSpectrum.JMTower QOU.MassTheory.MTower.CableJMHecke
open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.OcneanuExpectationLadder
open QOU.MathlibExt.HeckeSandwichReduces

variable {R : Type*} [CommRing R]

/-- Every element of `H_n` lies in the first `n + 1` strands. -/
theorem heckeTower_A_top {q qi : R} (hq : q * qi = 1) (n : ℕ) (x : Hecke R q qi n) :
    x ∈ (heckeTower (n := n) hq).A (n + 1) := by
  have h : Algebra.adjoin R (Set.range (Hecke.σ R q qi n)) ≤ (heckeTower (n := n) hq).A (n + 1) := by
    refine Algebra.adjoin_le ?_
    rintro _ ⟨i, rfl⟩
    have : Hecke.σ R q qi n i = (heckeTower (n := n) hq).s i := by
      show _ = CableJMHecke.gen q qi n i; unfold CableJMHecke.gen; rw [dif_pos i.2]
    rw [this]; exact JMTower.s_mem_A _ (by omega)
  rw [adjoin_range_σ_eq_top] at h
  exact h trivial

section Cut
variable {C : Type*} [Ring C] [Algebra R C] {T : MarkovTrace R C} [hbt : BraidedTower T]
variable {q qi : R} (hq : q * qi = 1) (hquad : ∀ m, T.g m * T.g m = (q - qi) • T.g m + 1)

/-- **The cable cut through a Jucys–Murphy block, with no units hypothesis.** Over a ring in
which `q^{2d} − 1` is a unit for every `d ≠ 0`, let `v_0, …, v_{d−1}` be distinct indices of
`p + 2`-strand content vectors, closed under admissible swaps, each reached from `v_0` by a swap
path. Their Jucys–Murphy projectors in the window `H_{p+1}` (`p + 2` strands) carry matrix units
`e_{ik}` (intertwiner arrows), and the Markov trace cuts:
`tr(a e₀₀ b) tr(e₀₀) = Σ_k tr(a e₀ₖ) tr(eₖ₀ b)`. -/
theorem jm_block_cable_cut (OE : OcneanuExpectation T) (n p j : ℕ)
    (hgen : ∀ d : ℤ, d ≠ 0 → IsUnit ((heckeTower (n := p + 1) hq).ev d - 1))
    (d : ℕ) [NeZero d] (v : Fin d → Idx (p + 2)) (hinj : Function.Injective v)
    (hclosed : ∀ u ∈ Finset.univ.image v, ∀ k, k + 1 < p + 2 → 2 ≤ |vec u k - vec u (k + 1)| →
      ∃ w ∈ Finset.univ.image v, ∀ l < p + 2, vec w l = sw k (vec u) l)
    (path : ∀ i, SwapPath (v 0) (v i))
    (a : C) (ha : a ∈ QOU.MathlibExt.DisjointBlockTrace.shiftedUpTo T 0 (n + p))
    (b : C) (hb : b ∈ QOU.MathlibExt.DisjointBlockTrace.shiftedUpTo T n (n + p + j)) :
    let P : Fin d → Hecke R q qi (p + 1) := fun i => (heckeTower (n := p + 1) hq).proj (p + 2) (v i)
    let arr : ∀ i, Arrow (P 0) (P i) := fun i => (path i).arrow hgen le_rfl
    T.tr (a * shiftHom hq hquad n p (starUnits P arr 0 0) * b)
        * T.tr (shiftHom hq hquad n p (starUnits P arr 0 0))
      = ∑ k, T.tr (a * shiftHom hq hquad n p (starUnits P arr 0 k))
          * T.tr (shiftHom hq hquad n p (starUnits P arr k 0) * b) := by
  intro P arr
  set H := heckeTower (n := p + 1) hq
  have hm : p + 2 ≤ H.bound + 1 := le_rfl
  have hsum : ∑ k, P k = ∑ u ∈ Finset.univ.image v, H.proj (p + 2) u := by
    rw [Finset.sum_image fun x _ y _ h => hinj h]
  refine block_cable_cut_of_arrows hq hquad OE n p j d P arr ?_ ?_ ?_ ?_ a ha b hb
  · intro i k hik
    show H.proj (p + 2) (v i) * H.proj (p + 2) (v k) = 0
    rw [proj_mul_proj hgen (p + 2) hm (v k) (v i), if_neg (fun h => hik (hinj h)), zero_smul]
  · exact proj_idem hgen hm (v 0)
  · intro x
    rw [hsum]
    exact block_comm hgen hm (by omega) _ hclosed (heckeTower_A_top hq (p + 1) x)
  · intro x
    exact prim hgen (p + 2) hm (v 0) x (heckeTower_A_top hq (p + 1) x)

end Cut

end QOU.MassTheory.MTower.CableJMCut

/-
Copyright (c) 2026 Carl Leitner. Released under CC BY 4.0.

# The cable cut through the block of a shape

`CableJMCut.jm_block_cable_cut` needs a set of content-vector indices closed under admissible
swaps and a swap path to each member. Both come from a shape:

* `shapeBlock m u₀`: the indices whose vectors are content vectors with the contents of `u₀`
  (the standard tableaux of the shape of `u₀`);
* `shapeBlock_closed`: closed under admissible swaps (`IsCont.sw_adm`, `cnt_sw`);
* `shapeBlock_path`: any two members are joined by a swap path (`reach_of_cnt`);
* `jm_shape_cable_cut`: the cut for every shape, over any commutative ring where `q^{2d} − 1` is
  a unit for `d ≠ 0`; `shape_paths` supplies its paths.
-/
import QOU.MassTheory.MTower.CableJMCut
import QOU.MassTheory.MTower.CableContentShapes

namespace QOU.MassTheory.MTower.CableJMSpectrum
open QOU.MassTheory.MTower.CableContentVectors

namespace JMTower

/-- **The block of a shape**: the indices whose vectors are content vectors with the same
contents as `u₀`, i.e. the standard tableaux of the shape of `u₀`. -/
def shapeBlock (m : ℕ) (u₀ : Idx m) : Finset (Idx m) :=
  Finset.univ.filter fun w => IsCont m (vec w) ∧
    ∀ a ∈ Finset.Icc (-(m : ℤ)) m, cnt m (vec w) a = cnt m (vec u₀) a

theorem cnt_eq_zero_of_lt_abs {m : ℕ} {v : ℕ → ℤ} (hv : IsCont m v) {a : ℤ} (ha : (m : ℤ) < |a|) :
    cnt m v a = 0 := by
  rw [cnt_const v a (Nat.zero_le m) fun k _ hk => ?_, cnt_zero]
  intro h
  have := hv.abs_le k hk
  rw [h] at this; omega

theorem mem_shapeBlock_cnt {m : ℕ} {u₀ w : Idx m} (hu₀ : IsCont m (vec u₀))
    (hw : w ∈ shapeBlock m u₀) (a : ℤ) : cnt m (vec w) a = cnt m (vec u₀) a := by
  rw [shapeBlock, Finset.mem_filter] at hw
  by_cases ha : a ∈ Finset.Icc (-(m : ℤ)) m
  · exact hw.2.2 a ha
  · have : (m : ℤ) < |a| := by
      rw [Finset.mem_Icc] at ha; rw [lt_abs]; omega
    rw [cnt_eq_zero_of_lt_abs hw.2.1 this, cnt_eq_zero_of_lt_abs hu₀ this]

theorem self_mem_shapeBlock {m : ℕ} {u₀ : Idx m} (hu₀ : IsCont m (vec u₀)) :
    u₀ ∈ shapeBlock m u₀ := by
  rw [shapeBlock, Finset.mem_filter]; exact ⟨Finset.mem_univ _, hu₀, fun _ _ => rfl⟩

theorem toIdx_vec {m : ℕ} (w : Idx m) (hw : IsCont m (vec w)) : toIdx (vec w) hw = w :=
  vec_inj fun _ hk => vec_toIdx _ hw hk

/-- **The block of a shape is closed under admissible swaps.** -/
theorem shapeBlock_closed {m : ℕ} (u₀ : Idx m) :
    ∀ u ∈ shapeBlock m u₀, ∀ k, k + 1 < m → 2 ≤ |vec u k - vec u (k + 1)| →
      ∃ w ∈ shapeBlock m u₀, ∀ l < m, vec w l = sw k (vec u) l := by
  intro u hu k hk hadm
  rw [shapeBlock, Finset.mem_filter] at hu
  have hs := hu.2.1.sw_adm hk hadm
  refine ⟨toIdx _ hs, ?_, fun l hl => vec_toIdx _ hs hl⟩
  rw [shapeBlock, Finset.mem_filter]
  refine ⟨Finset.mem_univ _, (hs.congr (by omega) fun l hl => vec_toIdx _ hs hl), fun a ha => ?_⟩
  rw [cnt_congr (fun l hl => vec_toIdx _ hs hl), cnt_sw hk, hu.2.2 a ha]

/-- A reach by admissible swaps is a swap path. -/
theorem reach_path {m : ℕ} (hm : 0 < m) {u : Idx m} (hu : IsCont m (vec u)) {z : ℕ → ℤ}
    (h : Reach m (vec u) z) : ∀ hz : IsCont m z, Nonempty (SwapPath u (toIdx z hz)) := by
  induction h with
  | refl h =>
    intro hz
    rw [show toIdx _ hz = u from vec_inj fun k hk => by rw [vec_toIdx _ hz hk, h k hk]]
    exact ⟨.refl⟩
  | @step w x k hk hadm hx hr ih =>
    intro hz
    have hw := hr.isCont hm hu
    obtain ⟨p⟩ := ih hw
    exact ⟨.step k hk (by rwa [vec_toIdx _ hw (by omega), vec_toIdx _ hw hk])
      (fun l hl => by
        rw [vec_toIdx _ hz hl, hx l hl]
        exact sw_congr hk (fun l hl => (vec_toIdx _ hw hl).symm) l hl) p⟩

/-- **Every two members of the block of a shape are joined by a swap path** (Okounkov–Vershik
connectivity, `reach_of_cnt`). -/
theorem shapeBlock_path {m : ℕ} (hm : 0 < m) {u₀ u w : Idx m} (hu₀ : IsCont m (vec u₀))
    (hu : u ∈ shapeBlock m u₀) (hw : w ∈ shapeBlock m u₀) : Nonempty (SwapPath u w) := by
  obtain ⟨m', rfl⟩ : ∃ m', m = m' + 1 := ⟨m - 1, by omega⟩
  have hu' := (Finset.mem_filter.1 hu).2.1
  have hw' := (Finset.mem_filter.1 hw).2.1
  have hr := reach_of_cnt m' (vec u) (vec w) hu' hw' fun a => by
    rw [mem_shapeBlock_cnt hu₀ hu, mem_shapeBlock_cnt hu₀ hw]
  have := reach_path hm hu' hr hw'
  rwa [toIdx_vec] at this

end JMTower

end QOU.MassTheory.MTower.CableJMSpectrum

namespace QOU.MassTheory.MTower.CableJMCut
open QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion
open QOU.MassTheory.MTower.CableIntertwinerUnits QOU.MassTheory.MTower.CableBlockCut
open QOU.MassTheory.MTower.CableContentVectors QOU.MassTheory.MTower.CableJMSpectrum
open QOU.MassTheory.MTower.CableJMSpectrum.JMTower QOU.MassTheory.MTower.CableJMHecke
open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.OcneanuExpectationLadder
open QOU.MathlibExt.HeckeSandwichReduces

variable {R : Type*} [CommRing R]

/-- An enumeration of the block of a shape carries swap paths from its first member. -/
theorem shape_paths {p d : ℕ} [NeZero d] {u₀ : Idx (p + 2)} (hu₀ : IsCont (p + 2) (vec u₀))
    (v : Fin d → Idx (p + 2)) (himg : Finset.univ.image v = shapeBlock (p + 2) u₀) (i : Fin d) :
    Nonempty (SwapPath (v 0) (v i)) := by
  have hmem : ∀ k, v k ∈ shapeBlock (p + 2) u₀ := fun k => by
    rw [← himg]; exact Finset.mem_image_of_mem v (Finset.mem_univ k)
  exact shapeBlock_path (by omega) hu₀ (hmem 0) (hmem i)

section Cut
variable {C : Type*} [Ring C] [Algebra R C] {T : MarkovTrace R C} [hbt : BraidedTower T]
variable {q qi : R} (hq : q * qi = 1) (hquad : ∀ m, T.g m * T.g m = (q - qi) • T.g m + 1)

/-- **The cable cut through the block of a shape.** For a content vector `u₀` of `p + 2` strands
and any enumeration `v` of the standard tableaux of its shape (`shapeBlock`), with the swap paths
that `shape_paths` provides, the Markov trace cuts through the window `H_{p+1}`; the only
hypothesis on the ring is that `q^{2d} − 1` is a unit for `d ≠ 0`. -/
theorem jm_shape_cable_cut (OE : OcneanuExpectation T) (n p j : ℕ)
    (hgen : ∀ d : ℤ, d ≠ 0 → IsUnit ((heckeTower (n := p + 1) hq).ev d - 1))
    (u₀ : Idx (p + 2)) (d : ℕ) [NeZero d] (v : Fin d → Idx (p + 2)) (hinj : Function.Injective v)
    (himg : Finset.univ.image v = shapeBlock (p + 2) u₀)
    (path : ∀ i, SwapPath (v 0) (v i))
    (a : C) (ha : a ∈ QOU.MathlibExt.DisjointBlockTrace.shiftedUpTo T 0 (n + p))
    (b : C) (hb : b ∈ QOU.MathlibExt.DisjointBlockTrace.shiftedUpTo T n (n + p + j)) :
    let P : Fin d → Hecke R q qi (p + 1) := fun i => (heckeTower (n := p + 1) hq).proj (p + 2) (v i)
    let arr : ∀ i, Arrow (P 0) (P i) := fun i => (path i).arrow hgen le_rfl
    T.tr (a * shiftHom hq hquad n p (starUnits P arr 0 0) * b)
        * T.tr (shiftHom hq hquad n p (starUnits P arr 0 0))
      = ∑ k, T.tr (a * shiftHom hq hquad n p (starUnits P arr 0 k))
          * T.tr (shiftHom hq hquad n p (starUnits P arr k 0) * b) :=
  jm_block_cable_cut hq hquad OE n p j hgen d v hinj (by rw [himg]; exact shapeBlock_closed u₀)
    path a ha b hb

end Cut

end QOU.MassTheory.MTower.CableJMCut

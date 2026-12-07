import HeckeTemperleyLieb.OcneanuExpectationLadder

/-!
# The cut through a cable: `tr(a P b) · tr(P) = tr(a P) · tr(P b)`

Pure algebra; no measured value. Owner, 2026-12-07: "Do all of these" / "Ok. Go" (the colour-`k`
cabled trace, gap 2 of `docs/audits/2026-12-07-mass-tower-colour-walk-and-cabled-cut.md`).

`AtomWordCutTrace.chain_tr` cuts a chain where consecutive pieces share **one strand**. At colour
`k` consecutive pieces share a **cable of `k` strands** carrying the projector `P`. This file
proves the cut law through such a cable, on any braided Markov tower carrying an Ocneanu
conditional expectation (`OcneanuExpectationLadder.OcneanuExpectation`, constructed on the Hecke
tower in `OcneanuExpectationHecke`).

Generator windows (`shiftedUpTo T n L` = the algebra of `g n, …, g L` and inverses):

* left piece `a ∈ shiftedUpTo T 0 L` (strands `0 … L+1`),
* cable algebra `shiftedUpTo T n L` (strands `n … L+1`, a cable of `L − n + 2` strands),
* right piece `b ∈ shiftedUpTo T n M` (strands `n … M+1`), sharing the cable with `a`.

**Results.**

* `E_left_linear`: `E (M+1) (x · y) = x · E (M+1) y` for `x` in the window `0 … M`. It follows
  from the tower span decomposition and the two Ocneanu rules.
* `reduce_to_cable`: every `b` in the window `n … L+j` has a stand-in `b'` in the cable window
  `n … L` with `tr(c b) = tr(c b')` for every `c` in the left window `0 … L`. The right part of
  `b` is integrated out, and what survives lives on the cable.
* `absorbs_of_gens`: if `P g_i = c_i P` and `P g_i⁻¹ = d_i P` on the cable generators, then
  `P y ∈ K · P` for the whole cable algebra. (The Jones–Wenzl projector absorbs each generator
  as a scalar.)
* **`cable_cut`**: if `P` lies in the cable algebra and absorbs it, then
  `tr(a P b) · tr(P) = tr(a P) · tr(P b)`. No idempotence and no division are used.

With `P = P_k` this is the colour-`k` cut law: the paired-to-squared chart of a chain of
colour-`k` pieces glued along cables factorises, with one factor `tr(P)` per interface.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.CableCut

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.DisjointBlockTrace
  QOU.MathlibExt.HeckeSandwichReduces QOU.MathlibExt.OcneanuExpectationLadder

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {T : MarkovTrace R A}

theorem window_mono {n n' M M' : ℕ} (hn : n' ≤ n) (hM : M ≤ M') :
    shiftedUpTo T n M ≤ shiftedUpTo T n' M' := by
  refine Algebra.adjoin_mono ?_
  rintro x ⟨m, h1, h2, hx⟩
  exact ⟨m, le_trans hn h1, le_trans h2 hM, hx⟩

/-- **Left linearity of one expectation step** over the window `0 … M`. -/
theorem E_left_linear [BraidedTower T] (OE : OcneanuExpectation T) (M : ℕ) (x : A) (hx : x ∈ shiftedUpTo T 0 M) (y : A)
    (hy : y ∈ shiftedUpTo T 0 (M + 1)) : OE.E (M + 1) (x * y) = x * OE.E (M + 1) y := by
  have hspan := (towerSpan_of_braided (T := T)).step 0 M hy
  have hbase : ∀ u ∈ shiftedUpTo T 0 M, u ∈ T.H (M + 1) := fun u hu => shiftedUpTo_le T 0 M hu
  obtain ⟨u, hu, v, hv, rfl⟩ := Submodule.mem_sup.1 hspan
  have hu' : u ∈ shiftedUpTo T 0 M := hu
  rw [mul_add, map_add, map_add, mul_add,
    OE.E_base (M + 1) _ (hbase _ ((shiftedUpTo T 0 M).mul_mem hx hu')),
    OE.E_base (M + 1) u (hbase u hu')]
  congr 1
  clear hy hspan
  induction hv using Submodule.span_induction with
  | mem s hs =>
    obtain ⟨v, hv, w, hw, rfl⟩ := hs
    rw [← mul_assoc, ← mul_assoc, OE.E_sandwich (M + 1) (x * v)
        (hbase _ ((shiftedUpTo T 0 M).mul_mem hx hv)) w (hbase w hw),
      OE.E_sandwich (M + 1) v (hbase v hv) w (hbase w hw), mul_smul_comm, mul_assoc]
  | zero => simp
  | add a b _ _ ha hb => rw [mul_add, map_add, map_add, ha, hb, mul_add]
  | smul c a _ ha => rw [mul_smul_comm, map_smul, map_smul, ha, mul_smul_comm]

/-- **Integrating out the right part.** -/
theorem reduce_to_cable [BraidedTower T] (OE : OcneanuExpectation T) (n L : ℕ) (hnL : n ≤ L + 1) : ∀ (j : ℕ) (b : A),
    b ∈ shiftedUpTo T n (L + j) → ∃ b' ∈ shiftedUpTo T n L,
      (∀ c ∈ shiftedUpTo T 0 L, T.tr (c * b) = T.tr (c * b')) ∧ T.tr b = T.tr b'
  | 0, b, hb => ⟨b, hb, fun _ _ => rfl, rfl⟩
  | j + 1, b, hb => by
    have hb' : b ∈ shiftedUpTo T n ((L + j) + 1) := hb
    obtain ⟨-, hmem, htr⟩ := OE.E_step n (L + j) (by omega) b hb'
    obtain ⟨b', hb'mem, hc, ht⟩ := reduce_to_cable OE n L hnL j _ hmem
    refine ⟨b', hb'mem, fun c hc0 => ?_, htr.symm.trans ht⟩
    have hc1 : c ∈ shiftedUpTo T 0 (L + j) := window_mono le_rfl (by omega) hc0
    have hcb : c * b ∈ shiftedUpTo T 0 ((L + j) + 1) :=
      (shiftedUpTo T 0 _).mul_mem (window_mono le_rfl (by omega) hc0)
        (window_mono (Nat.zero_le n) le_rfl hb')
    obtain ⟨-, -, htr2⟩ := OE.E_step 0 (L + j) (by omega) (c * b) hcb
    rw [← htr2, E_left_linear OE (L + j) c hc1 b (window_mono (Nat.zero_le n) le_rfl hb'),
      hc c hc0]

/-- **Absorption from the generators.** -/
theorem absorbs_of_gens (P : A) (n L : ℕ)
    (hg : ∀ m, n ≤ m → m ≤ L → ∃ c : R, P * T.g m = c • P)
    (hgi : ∀ m, n ≤ m → m ≤ L → ∃ d : R, P * T.ginv m = d • P) :
    ∀ y ∈ shiftedUpTo T n L, ∃ μ : R, P * y = μ • P := by
  intro y hy
  induction hy using Algebra.adjoin_induction with
  | mem x hx =>
    obtain ⟨m, h1, h2, rfl | rfl⟩ := hx
    · exact hg m h1 h2
    · exact hgi m h1 h2
  | algebraMap r => exact ⟨r, by rw [Algebra.algebraMap_eq_smul_one, mul_smul_comm, mul_one]⟩
  | add x y _ _ hx hy =>
    obtain ⟨μ, hμ⟩ := hx
    obtain ⟨ν, hν⟩ := hy
    exact ⟨μ + ν, by rw [mul_add, hμ, hν, add_smul]⟩
  | mul x y _ _ hx hy =>
    obtain ⟨μ, hμ⟩ := hx
    obtain ⟨ν, hν⟩ := hy
    exact ⟨μ * ν, by rw [← mul_assoc, hμ, smul_mul_assoc, hν, smul_smul]⟩

/-- **The cut through a cable.** -/
theorem cable_cut [BraidedTower T] (OE : OcneanuExpectation T) (n L j : ℕ) (hnL : n ≤ L + 1) (P : A) (hP : P ∈ shiftedUpTo T n L)
    (habs : ∀ y ∈ shiftedUpTo T n L, ∃ μ : R, P * y = μ • P)
    (a : A) (ha : a ∈ shiftedUpTo T 0 L) (b : A) (hb : b ∈ shiftedUpTo T n (L + j)) :
    T.tr (a * P * b) * T.tr P = T.tr (a * P) * T.tr (P * b) := by
  obtain ⟨b', hb', hc, -⟩ := reduce_to_cable OE n L hnL j b hb
  have hP0 : P ∈ shiftedUpTo T 0 L := window_mono (Nat.zero_le n) le_rfl hP
  obtain ⟨μ, hμ⟩ := habs b' hb'
  rw [hc _ ((shiftedUpTo T 0 L).mul_mem ha hP0), hc P hP0, mul_assoc, hμ, mul_smul_comm,
    map_smul, map_smul, smul_eq_mul, smul_eq_mul]
  ring

end QOU.MassTheory.MTower.CableCut

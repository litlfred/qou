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

namespace QOU.MassTheory.MTower.CableCut

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.DisjointBlockTrace
  QOU.MathlibExt.HeckeSandwichReduces QOU.MathlibExt.OcneanuExpectationLadder Finset

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {T : MarkovTrace R A}

/-- The chain glued along cables: `Y 0 = a 0`, `Y (m+1) = Y m · P m · a (m+1)`. -/
def cableChain (a P : ℕ → A) : ℕ → A
  | 0 => a 0
  | m + 1 => cableChain a P m * P m * a (m + 1)

/-- **The chain cut through cables.** Interface `i` carries `P i` on the cable window
`n i … L i`; piece `0` lives in `0 … L 0` and piece `i + 1` in `n i … L (i + 1)`. Then
`tr(Y_m P_m) · Π_{i<m} tr(P_i) = tr(a₀ P₀) · Π_{i<m} tr(P_i a_{i+1} P_{i+1})`. -/
theorem cable_chain [BraidedTower T] (OE : OcneanuExpectation T) (a P : ℕ → A) (n L : ℕ → ℕ)
    (hnL : ∀ i, n i ≤ L i + 1) (hn : Monotone n) (hL : Monotone L)
    (hP : ∀ i, P i ∈ shiftedUpTo T (n i) (L i))
    (habs : ∀ i, ∀ y ∈ shiftedUpTo T (n i) (L i), ∃ μ : R, P i * y = μ • P i)
    (ha0 : a 0 ∈ shiftedUpTo T 0 (L 0))
    (ha : ∀ i, a (i + 1) ∈ shiftedUpTo T (n i) (L (i + 1))) :
    ∀ m, cableChain a P m ∈ shiftedUpTo T 0 (L m) ∧
      T.tr (cableChain a P m * P m) * ∏ i ∈ range m, T.tr (P i)
        = T.tr (a 0 * P 0) * ∏ i ∈ range m, T.tr (P i * a (i + 1) * P (i + 1))
  | 0 => ⟨ha0, by simp [cableChain]⟩
  | m + 1 => by
    obtain ⟨hY, ih⟩ := cable_chain OE a P n L hnL hn hL hP habs ha0 ha m
    have hLm : L m ≤ L (m + 1) := hL (Nat.le_succ m)
    have hnm : n m ≤ n (m + 1) := hn (Nat.le_succ m)
    have hb : a (m + 1) * P (m + 1) ∈ shiftedUpTo T (n m) (L m + (L (m + 1) - L m)) := by
      rw [Nat.add_sub_cancel' hLm]
      exact (shiftedUpTo T _ _).mul_mem (ha m) (window_mono hnm le_rfl (hP (m + 1)))
    have hcut := cable_cut OE (n m) (L m) (L (m + 1) - L m) (hnL m) (P m) (hP m) (habs m)
      (cableChain a P m) hY (a (m + 1) * P (m + 1)) hb
    refine ⟨?_, ?_⟩
    · show cableChain a P m * P m * a (m + 1) ∈ _
      refine (shiftedUpTo T 0 _).mul_mem ((shiftedUpTo T 0 _).mul_mem
        (window_mono le_rfl hLm hY) (window_mono (Nat.zero_le _) hLm (hP m))) ?_
      exact window_mono (Nat.zero_le _) le_rfl (ha m)
    · show T.tr (cableChain a P m * P m * a (m + 1) * P (m + 1)) * _ = _
      rw [prod_range_succ, prod_range_succ, mul_assoc (cableChain a P m * P m)]
      calc T.tr (cableChain a P m * P m * (a (m + 1) * P (m + 1))) *
            ((∏ x ∈ range m, T.tr (P x)) * T.tr (P m))
          = (T.tr (cableChain a P m * P m * (a (m + 1) * P (m + 1))) * T.tr (P m)) *
              ∏ x ∈ range m, T.tr (P x) := by ring
        _ = (T.tr (cableChain a P m * P m) * T.tr (P m * (a (m + 1) * P (m + 1)))) *
              ∏ x ∈ range m, T.tr (P x) := by rw [hcut]
        _ = (T.tr (cableChain a P m * P m) * ∏ x ∈ range m, T.tr (P x)) *
              T.tr (P m * (a (m + 1) * P (m + 1))) := by ring
        _ = _ := by rw [ih, ← mul_assoc (P m)]; ring

/-- **Colour 2.** With the Hecke relation `g² = h g + 1`, `h = q − q⁻¹`, the unnormalised
`q`-symmetriser `Q = g n + q⁻¹` of the two-strand cable absorbs `g n` as `q` and `g n⁻¹` as
`q⁻¹`, hence (by `absorbs_of_gens`) the whole cable algebra. No division by `[2]`. -/
theorem two_symmetriser_absorbs (m : ℕ) (q qi : R) (hq : q * qi = 1)
    (hquad : T.g m * T.g m = (q - qi) • T.g m + 1) :
    ∀ y ∈ shiftedUpTo T m m, ∃ μ : R, (T.g m + qi • 1) * y = μ • (T.g m + qi • 1) := by
  have hginv : T.ginv m = T.g m - (q - qi) • 1 := by
    have e : T.ginv m * (T.g m * T.g m) = T.ginv m * ((q - qi) • T.g m + 1) := by rw [hquad]
    rw [← mul_assoc, T.ginv_mul, one_mul, mul_add, mul_one, mul_smul_comm, T.ginv_mul] at e
    rw [e]; abel
  have hqq : qi * q = 1 := by rw [mul_comm]; exact hq
  refine absorbs_of_gens _ m m (fun k h1 h2 => ⟨q, ?_⟩) (fun k h1 h2 => ⟨qi, ?_⟩)
  · obtain rfl : k = m := le_antisymm h2 h1
    rw [add_mul, hquad, smul_mul_assoc, one_mul, smul_add, smul_smul, hq, one_smul]
    module
  · obtain rfl : k = m := le_antisymm h2 h1
    rw [hginv, mul_sub, add_mul, hquad, smul_mul_assoc, one_mul, mul_smul_comm, mul_one,
      smul_add, smul_smul, sub_mul, hq]
    module

end QOU.MassTheory.MTower.CableCut

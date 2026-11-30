import QOU.MassTheory.NucleonWordTraceClosedForm

/-!
# Jones polynomials of the closures of `(σ₀σ₁⁻¹)^k`, `k = 1..4`

Front F4 of the M_tower swarm (epic `qou-mtwr`, PR #10489). The words `(σ₀σ₁⁻¹)^k ∈ B₃`
close to the unknot, the figure-eight knot `4₁`, the Borromean rings `L6a4` and `8₁₈`
(KnotInfo / LinkInfo braid notation `{1,-2}^k`). This file computes, on every Markov
trace on a braided tower, the trace of each word as a polynomial in `h` and `z`, with the
same `H₃` normal-form evaluator as `QOU.Mass.NucleonWordTraceClosedForm`
(`nfStep`, closed by `ring`), and then specialises it to the Temperley–Lieb (Jones) point.

The Jones point of the `H₃` Markov trace `QOU.Machinery.H3.TRM` with `h = s − s⁻¹` is
`z = s³/(s² + 1)`: the root of `tr(antisymmetriser of H₃) = 0` other than the
one-dimensional character `z = s`. That is the convention-D Markov parameter at `s = q`
(already in the corpus: `computations/gg_rank_depends_on_z_not_basis_probe.py`). Every word
here has exponent sum `0` and three strands, so the Jones polynomial of its closure is
`V(t) = δ² · tr`, `δ = −(s + s⁻¹)`, `t = s²`. The four right-hand sides are the KnotInfo /
LinkInfo Jones polynomials. All four links are amphichiral, so `t ↔ t⁻¹` cannot matter.

## What is NOT claimed

* That a Jones polynomial identifies the link. The identification is KnotInfo's braid
  notation; the identities here are a consistency check against it, and the probe
  `computations/probes/mtower/f4_closures_volume_probe.py` reproduces them by a Kauffman
  state sum and by the Burau formula.
* Anything about hyperbolic volume.

Base ring: generic `[CommRing R]`; the Jones section is over a generic `[Field K]`.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-- Ref: [livingston-moore-knotinfo] https://knotinfo.math.indiana.edu
-/

namespace QOU.Mass.ChainWordJonesClosures

open QOU.Mass.NucleonWordTraceClosedForm QOU.Machinery.H3

section Words

variable {R : Type*} [CommRing R] (h : R)

/-- `(σ₀σ₁⁻¹)^k` as `nfStep` letters `(generator, shift, 1)`, with `σ⁻¹ = σ − h`. -/
def chainWord (k : ℕ) : List (ℕ × R × R) :=
  (List.replicate k [(0, 0, 1), (1, -h, 1)]).flatten

/-- `tr_M((σ₀σ₁⁻¹)^1)` on `H₃`, closure: unknot. -/
def chainPoly1 (z : R) : R :=
  -h*z + z^2

/-- `tr_M((σ₀σ₁⁻¹)^2)` on `H₃`, closure: figure-eight 4₁. -/
def chainPoly2 (z : R) : R :=
  h^3*z - h^2*z^2 + h^2 - h*z + z^2

/-- `tr_M((σ₀σ₁⁻¹)^3)` on `H₃`, closure: Borromean rings L6a4. -/
def chainPoly3 (z : R) : R :=
  -h^5*z + h^4*z^2 - h^4 + 1

/-- `tr_M((σ₀σ₁⁻¹)^4)` on `H₃`, closure: 8₁₈. -/
def chainPoly4 (z : R) : R :=
  h^7*z - h^6*z^2 + h^6 + h^5*z - h^4*z^2 + h^4 - h^3*z + h^2*z^2 - h^2 - h*z + z^2

set_option maxHeartbeats 1000000 in
set_option linter.unusedSimpArgs false in
theorem trM_chainWord1 (z : R) :
    trM z h ((chainWord h 1).foldl (nfStep h) ![1, 0, 0, 0, 0, 0]) = chainPoly1 h z := by
  simp only [chainWord, List.replicate, List.flatten_cons, List.flatten_nil, List.cons_append,
    List.nil_append, List.append_nil, List.foldl_cons, List.foldl_nil]
  have s0 : nfStep h ![1, 0, 0, 0, 0, 0] (0, 0, 1) =
      ![0, 1, 0, 0, 0, 0] := by
    rw [nfStep_zero]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s1 : nfStep h ![0, 1, 0, 0, 0, 0] (1, -h, 1) =
      ![0, -h, 0, 0, 1, 0] := by
    rw [nfStep_one]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  rw [s0, s1, trM_vec, chainPoly1]
  ring

set_option maxHeartbeats 1000000 in
set_option linter.unusedSimpArgs false in
theorem trM_chainWord2 (z : R) :
    trM z h ((chainWord h 2).foldl (nfStep h) ![1, 0, 0, 0, 0, 0]) = chainPoly2 h z := by
  simp only [chainWord, List.replicate, List.flatten_cons, List.flatten_nil, List.cons_append,
    List.nil_append, List.append_nil, List.foldl_cons, List.foldl_nil]
  have s0 : nfStep h ![1, 0, 0, 0, 0, 0] (0, 0, 1) =
      ![0, 1, 0, 0, 0, 0] := by
    rw [nfStep_zero]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s1 : nfStep h ![0, 1, 0, 0, 0, 0] (1, -h, 1) =
      ![0, -h, 0, 0, 1, 0] := by
    rw [nfStep_one]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s2 : nfStep h ![0, -h, 0, 0, 1, 0] (0, 0, 1) =
      ![-h, -h^2, 0, 0, 0, 1] := by
    rw [nfStep_zero]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s3 : nfStep h ![-h, -h^2, 0, 0, 0, 1] (1, -h, 1) =
      ![h^2, h^3, -h, 1, -h^2, 0] := by
    rw [nfStep_one]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  rw [s0, s1, s2, s3, trM_vec, chainPoly2]
  ring

set_option maxHeartbeats 1000000 in
set_option linter.unusedSimpArgs false in
theorem trM_chainWord3 (z : R) :
    trM z h ((chainWord h 3).foldl (nfStep h) ![1, 0, 0, 0, 0, 0]) = chainPoly3 h z := by
  simp only [chainWord, List.replicate, List.flatten_cons, List.flatten_nil, List.cons_append,
    List.nil_append, List.append_nil, List.foldl_cons, List.foldl_nil]
  have s0 : nfStep h ![1, 0, 0, 0, 0, 0] (0, 0, 1) =
      ![0, 1, 0, 0, 0, 0] := by
    rw [nfStep_zero]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s1 : nfStep h ![0, 1, 0, 0, 0, 0] (1, -h, 1) =
      ![0, -h, 0, 0, 1, 0] := by
    rw [nfStep_one]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s2 : nfStep h ![0, -h, 0, 0, 1, 0] (0, 0, 1) =
      ![-h, -h^2, 0, 0, 0, 1] := by
    rw [nfStep_zero]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s3 : nfStep h ![-h, -h^2, 0, 0, 0, 1] (1, -h, 1) =
      ![h^2, h^3, -h, 1, -h^2, 0] := by
    rw [nfStep_one]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s4 : nfStep h ![h^2, h^3, -h, 1, -h^2, 0] (0, 0, 1) =
      ![h^3, h^4 + h^2, 1, 0, 0, -h^2] := by
    rw [nfStep_zero]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s5 : nfStep h ![h^3, h^4 + h^2, 1, 0, 0, -h^2] (1, -h, 1) =
      ![1 - h^4, -h^5 - h^3, h^3, -h^2, h^4 + h^2, 0] := by
    rw [nfStep_one]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  rw [s0, s1, s2, s3, s4, s5, trM_vec, chainPoly3]
  ring

set_option maxHeartbeats 1000000 in
set_option linter.unusedSimpArgs false in
theorem trM_chainWord4 (z : R) :
    trM z h ((chainWord h 4).foldl (nfStep h) ![1, 0, 0, 0, 0, 0]) = chainPoly4 h z := by
  simp only [chainWord, List.replicate, List.flatten_cons, List.flatten_nil, List.cons_append,
    List.nil_append, List.append_nil, List.foldl_cons, List.foldl_nil]
  have s0 : nfStep h ![1, 0, 0, 0, 0, 0] (0, 0, 1) =
      ![0, 1, 0, 0, 0, 0] := by
    rw [nfStep_zero]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s1 : nfStep h ![0, 1, 0, 0, 0, 0] (1, -h, 1) =
      ![0, -h, 0, 0, 1, 0] := by
    rw [nfStep_one]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s2 : nfStep h ![0, -h, 0, 0, 1, 0] (0, 0, 1) =
      ![-h, -h^2, 0, 0, 0, 1] := by
    rw [nfStep_zero]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s3 : nfStep h ![-h, -h^2, 0, 0, 0, 1] (1, -h, 1) =
      ![h^2, h^3, -h, 1, -h^2, 0] := by
    rw [nfStep_one]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s4 : nfStep h ![h^2, h^3, -h, 1, -h^2, 0] (0, 0, 1) =
      ![h^3, h^4 + h^2, 1, 0, 0, -h^2] := by
    rw [nfStep_zero]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s5 : nfStep h ![h^3, h^4 + h^2, 1, 0, 0, -h^2] (1, -h, 1) =
      ![1 - h^4, -h^5 - h^3, h^3, -h^2, h^4 + h^2, 0] := by
    rw [nfStep_one]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s6 : nfStep h ![1 - h^4, -h^5 - h^3, h^3, -h^2, h^4 + h^2, 0] (0, 0, 1) =
      ![-h^5 - h^3, -h^6 - 2*h^4 + 1, -h^2, 0, 0, h^4 + h^2] := by
    rw [nfStep_zero]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s7 : nfStep h ![-h^5 - h^3, -h^6 - 2*h^4 + 1, -h^2, 0, 0, h^4 + h^2] (1, -h, 1) =
      ![h^6 + h^4 - h^2, h^7 + 2*h^5 - h, -h^5 - h^3, h^4 + h^2, -h^6 - 2*h^4 + 1, 0] := by
    rw [nfStep_one]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  rw [s0, s1, s2, s3, s4, s5, s6, s7, trM_vec, chainPoly4]
  ring

end Words

/-! ## On every Markov trace on a braided tower -/

section Exact

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.BraidedBlockShiftTrace

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
  (T : MarkovTrace R A) (h : R)
  (hq0 : T.g 0 * T.g 0 = h • T.g 0 + 1) (hq1 : T.g 1 * T.g 1 = h • T.g 1 + 1)
  (hbr : T.g 1 * T.g 0 * T.g 1 = T.g 0 * T.g 1 * T.g 0)

include hq0 hq1 hbr

/-- `tr((σ₀σ₁⁻¹)^1) = chainPoly1 h z` on every Markov trace whose first two generators
satisfy the quadratic relation with scalar `h` and the braid relation. -/
theorem tr_chainWord1 : T.tr (wordVal T 0 (chainWord h 1)) = chainPoly1 h T.z := by
  rw [tr_wordVal_eq_trM T h hq0 hq1 hbr _ (by simp [chainWord]), trM_chainWord1]

/-- `tr((σ₀σ₁⁻¹)^2) = chainPoly2 h z` on every Markov trace whose first two generators
satisfy the quadratic relation with scalar `h` and the braid relation. -/
theorem tr_chainWord2 : T.tr (wordVal T 0 (chainWord h 2)) = chainPoly2 h T.z := by
  rw [tr_wordVal_eq_trM T h hq0 hq1 hbr _ (by simp [chainWord]), trM_chainWord2]

/-- `tr((σ₀σ₁⁻¹)^3) = chainPoly3 h z` on every Markov trace whose first two generators
satisfy the quadratic relation with scalar `h` and the braid relation. -/
theorem tr_chainWord3 : T.tr (wordVal T 0 (chainWord h 3)) = chainPoly3 h T.z := by
  rw [tr_wordVal_eq_trM T h hq0 hq1 hbr _ (by simp [chainWord]), trM_chainWord3]

/-- `tr((σ₀σ₁⁻¹)^4) = chainPoly4 h z` on every Markov trace whose first two generators
satisfy the quadratic relation with scalar `h` and the braid relation. -/
theorem tr_chainWord4 : T.tr (wordVal T 0 (chainWord h 4)) = chainPoly4 h T.z := by
  rw [tr_wordVal_eq_trM T h hq0 hq1 hbr _ (by simp [chainWord]), trM_chainWord4]

end Exact

/-! ## The Jones point: `h = s − s⁻¹`, `z = s³/(s² + 1)`, `t = s²` -/

section Jones

variable {K : Type*} [Field K] (s : K) (hs : s ≠ 0) (hs2 : s ^ 2 + 1 ≠ 0)

include hs hs2

/-- `δ² · tr_M((σ₀σ₁⁻¹)^1) = V(t)` at `t = s²`: the KnotInfo/LinkInfo Jones polynomial of unknot. -/
theorem jones_chainWord1 :
    (s + s⁻¹) ^ 2 * chainPoly1 (s - s⁻¹) (s ^ 3 / (s ^ 2 + 1)) = (s^2) / s ^ 2 := by
  unfold chainPoly1
  field_simp
  ring

/-- `δ² · tr_M((σ₀σ₁⁻¹)^2) = V(t)` at `t = s²`: the KnotInfo/LinkInfo Jones polynomial of figure-eight 4₁. -/
theorem jones_chainWord2 :
    (s + s⁻¹) ^ 2 * chainPoly2 (s - s⁻¹) (s ^ 3 / (s ^ 2 + 1)) = (s^8 - s^6 + s^4 - s^2 + 1) / s ^ 4 := by
  unfold chainPoly2
  field_simp
  ring

/-- `δ² · tr_M((σ₀σ₁⁻¹)^3) = V(t)` at `t = s²`: the KnotInfo/LinkInfo Jones polynomial of Borromean rings L6a4. -/
theorem jones_chainWord3 :
    (s + s⁻¹) ^ 2 * chainPoly3 (s - s⁻¹) (s ^ 3 / (s ^ 2 + 1)) = (-s^12 + 3*s^10 - 2*s^8 + 4*s^6 - 2*s^4 + 3*s^2 - 1) / s ^ 6 := by
  unfold chainPoly3
  field_simp
  ring

/-- `δ² · tr_M((σ₀σ₁⁻¹)^4) = V(t)` at `t = s²`: the KnotInfo/LinkInfo Jones polynomial of 8₁₈. -/
theorem jones_chainWord4 :
    (s + s⁻¹) ^ 2 * chainPoly4 (s - s⁻¹) (s ^ 3 / (s ^ 2 + 1)) = (s^16 - 4*s^14 + 6*s^12 - 7*s^10 + 9*s^8 - 7*s^6 + 6*s^4 - 4*s^2 + 1) / s ^ 8 := by
  unfold chainPoly4
  field_simp
  ring

end Jones

end QOU.Mass.ChainWordJonesClosures

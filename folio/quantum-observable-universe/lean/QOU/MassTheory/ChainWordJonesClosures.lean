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

Base ring: generic `[CommRing R]`; the Jones section is over a generic `[CommRing K]` with `s` and
`s² + 1` units (§7c).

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

variable {K : Type*} [CommRing K] (s : Kˣ) (hs2 : IsUnit ((s : K) ^ 2 + 1))

include hs2

/-- `δ² · tr_M((σ₀σ₁⁻¹)^1) = V(t)` at `t = s²`: the KnotInfo/LinkInfo Jones polynomial of unknot. -/
theorem jones_chainWord1 :
    ((s : K) + ↑s⁻¹) ^ 2 * chainPoly1 ((s : K) - ↑s⁻¹) ((s : K) ^ 3 * Ring.inverse ((s : K) ^ 2 + 1)) =
      ((s : K)^2) * (↑s⁻¹ : K) ^ 2 := by
  unfold chainPoly1
  have e := Ring.mul_inverse_cancel _ hs2
  have hq : (s : K) * ↑s⁻¹ = 1 := s.mul_inv
  · linear_combination ((s : K)^2*((s : K)^11*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^3
      + 3*(s : K)^9*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^3 - (s : K)^8*Ring.inverse ((s : K) ^ 2 + 1)^3
      + 3*(s : K)^7*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^3 - 2*(s : K)^7*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K) - (s : K)^6*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^2 - (s : K)^6*Ring.inverse ((s : K) ^ 2 + 1)^3
      + (s : K)^5*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^3 - 2*(s : K)^5*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)
      + (s : K)^5*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^3 - (s : K)^5*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K) - (s : K)^4*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^2 - 2*(s : K)^4*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^2
      + (s : K)^4*Ring.inverse ((s : K) ^ 2 + 1)^2 + (s : K)^4*Ring.inverse ((s : K) ^ 2 + 1)
      + (s : K)^3*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^3
      + (s : K)^3*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)
      + (s : K)^3*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K) - (s : K)^2*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^2 - (s : K)*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^3
      + Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^2 + (↑s⁻¹ : K)^2)) * e
      + (-(s : K)^2*Ring.inverse ((s : K) ^ 2 + 1)^2*((s : K)^2
      + 1)^2*((s : K)^8*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^2
      + (s : K)^7*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)
      + 2*(s : K)^6*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^2
      + (s : K)^6*Ring.inverse ((s : K) ^ 2 + 1)^2 - (s : K)^6*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^2 + 2*(s : K)^5*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K) - (s : K)^5*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)
      + (s : K)^4*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^2 - (s : K)^4*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^2 - (s : K)^4*Ring.inverse ((s : K) ^ 2
      + 1) - (s : K)^3*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)
      + (s : K)^2*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^2 - (↑s⁻¹ : K)^2)) * hq

/-- `δ² · tr_M((σ₀σ₁⁻¹)^2) = V(t)` at `t = s²`: the KnotInfo/LinkInfo Jones polynomial of figure-eight 4₁. -/
theorem jones_chainWord2 :
    ((s : K) + ↑s⁻¹) ^ 2 * chainPoly2 ((s : K) - ↑s⁻¹) ((s : K) ^ 3 * Ring.inverse ((s : K) ^ 2 + 1)) =
      ((s : K)^8 - (s : K)^6 + (s : K)^4 - (s : K)^2 + 1) * (↑s⁻¹ : K) ^ 4 := by
  unfold chainPoly2
  have e := Ring.mul_inverse_cancel _ hs2
  have hq : (s : K) * ↑s⁻¹ = 1 := s.mul_inv
  · linear_combination (-(s : K)^2*((s : K)^15*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^5 - 5*(s : K)^11*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^5 - (s : K)^10*Ring.inverse ((s : K) ^ 2
      + 1)^3 - 5*(s : K)^9*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^5
      + (s : K)^9*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^5
      + 2*(s : K)^8*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^2 - (s : K)^8*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^4
      + 2*(s : K)^7*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K) - (s : K)^7*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^5 - (s : K)^7*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K) - (s : K)^6*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^4
      + 3*(s : K)^6*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^2
      + (s : K)^6*Ring.inverse ((s : K) ^ 2 + 1)^3 + (s : K)^6*Ring.inverse ((s : K) ^ 2 + 1)^2
      + (s : K)^6*Ring.inverse ((s : K) ^ 2 + 1) - (s : K)^6*(↑s⁻¹ : K)^4
      + (s : K)^5*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^5
      + 2*(s : K)^5*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K) - 4*(s : K)^5*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^5
      + 2*(s : K)^5*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^3 - (s : K)^5*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K) - (s : K)^4*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^4
      + (s : K)^4*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^2 - (s : K)^4*Ring.inverse ((s : K) ^ 2
      + 1)^2 - 2*(s : K)^4*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^2
      + (s : K)^4*(↑s⁻¹ : K)^4 - 2*(s : K)^3*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^5
      + 3*(s : K)^3*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^3 - (s : K)^3*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)
      + 2*(s : K)^3*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^3 - (s : K)^3*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)
      + (s : K)^2*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^4
      + (s : K)^2*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^2
      + (s : K)^2*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^4 - (s : K)^2*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^2
      + (s : K)^2*Ring.inverse ((s : K) ^ 2 + 1) - (s : K)^2*(↑s⁻¹ : K)^4 + (s : K)^2
      + (s : K)*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^3 - (s : K)*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^5 + (s : K)*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^3
      + Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^4 - 2*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^2 + (↑s⁻¹ : K)^4 - 2*(↑s⁻¹ : K)^2)) * e
      + ((s : K)^2*Ring.inverse ((s : K) ^ 2 + 1)^2*((s : K)^2
      + 1)^2*((s : K)^12*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^4
      + (s : K)^11*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^3 - (s : K)^10*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^4
      + (s : K)^10*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^2 - (s : K)^10*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^4 - (s : K)^9*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^3
      + (s : K)^9*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K) - (s : K)^9*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^3 - 4*(s : K)^8*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^4 - (s : K)^8*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^2
      + (s : K)^8*Ring.inverse ((s : K) ^ 2 + 1)^2 + 2*(s : K)^8*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^4 - (s : K)^8*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^2 - 4*(s : K)^7*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^3 - (s : K)^7*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)
      + 2*(s : K)^7*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^3 - (s : K)^7*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K) - (s : K)^6*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^4 - 4*(s : K)^6*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^2 - (s : K)^6*Ring.inverse ((s : K) ^ 2 + 1)^2
      + 3*(s : K)^6*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^4
      + 2*(s : K)^6*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^2 - (s : K)^6*Ring.inverse ((s : K) ^ 2
      + 1) - (s : K)^5*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^3 - 2*(s : K)^5*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)
      + 3*(s : K)^5*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^3
      + 2*(s : K)^5*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K) - (s : K)^5*(↑s⁻¹ : K)^3
      + (s : K)^4*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^4 - (s : K)^4*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^2 - 3*(s : K)^4*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^4
      + 3*(s : K)^4*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^2
      + (s : K)^4*Ring.inverse ((s : K) ^ 2
      + 1) - (s : K)^4*(↑s⁻¹ : K)^4 - (s : K)^4*(↑s⁻¹ : K)^2
      - 3*(s : K)^3*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^3
      + (s : K)^3*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K) - (s : K)^3*(↑s⁻¹ : K) - 2*(s : K)^2*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^4 - (s : K)^2*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^2
      + 3*(s : K)^2*(↑s⁻¹ : K)^4 - (s : K)^2 - (s : K)*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^3 + 2*(s : K)*(↑s⁻¹ : K)^3 - (↑s⁻¹ : K)^4 + 2*(↑s⁻¹ : K)^2)) * hq

/-- `δ² · tr_M((σ₀σ₁⁻¹)^3) = V(t)` at `t = s²`: the KnotInfo/LinkInfo Jones polynomial of Borromean rings L6a4. -/
theorem jones_chainWord3 :
    ((s : K) + ↑s⁻¹) ^ 2 * chainPoly3 ((s : K) - ↑s⁻¹) ((s : K) ^ 3 * Ring.inverse ((s : K) ^ 2 + 1)) =
      (-(s : K)^12 + 3*(s : K)^10 - 2*(s : K)^8 + 4*(s : K)^6 - 2*(s : K)^4 + 3*(s : K)^2 - 1) * (↑s⁻¹ : K) ^ 6 := by
  unfold chainPoly3
  have e := Ring.mul_inverse_cancel _ hs2
  have hq : (s : K) * ↑s⁻¹ = 1 := s.mul_inv
  · linear_combination ((s : K)^21*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^7 - (s : K)^19*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^7 - 3*(s : K)^17*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^7
      + 3*(s : K)^15*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^7
      + (s : K)^15*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^7 - (s : K)^14*Ring.inverse ((s : K) ^ 2
      + 1)^3 - (s : K)^14*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^6
      + 3*(s : K)^13*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^7
      + 2*(s : K)^13*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K) - 2*(s : K)^13*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^7
      + (s : K)^12*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^2 - (s : K)^12*Ring.inverse ((s : K) ^ 2 + 1)^3
      + 2*(s : K)^12*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^6 - (s : K)^12*(↑s⁻¹ : K)^6 - 3*(s : K)^11*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^7 - 4*(s : K)^11*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^3
      + 2*(s : K)^11*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K) - (s : K)^11*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^7 - (s : K)^11*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)
      + (s : K)^10*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^4
      + (s : K)^10*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^2
      + 2*(s : K)^10*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^2
      + (s : K)^10*Ring.inverse ((s : K) ^ 2 + 1)^2 + (s : K)^10*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^6 + (s : K)^10*Ring.inverse ((s : K) ^ 2 + 1)
      + 3*(s : K)^10*(↑s⁻¹ : K)^6 - (s : K)^9*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^7
      + 2*(s : K)^9*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^5 - 4*(s : K)^9*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^3
      + 4*(s : K)^9*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^7
      + (s : K)^9*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^3 - 3*(s : K)^9*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K) - 3*(s : K)^9*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K) - (s : K)^8*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^6
      + (s : K)^8*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^4 - 4*(s : K)^8*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^4
      + (s : K)^8*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^2
      + 2*(s : K)^8*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^6
      + (s : K)^8*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^2
      + (s : K)^8*Ring.inverse ((s : K) ^ 2 + 1) - 2*(s : K)^8*(↑s⁻¹ : K)^6
      + (s : K)^7*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^7
      + 2*(s : K)^7*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^5 - (s : K)^7*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^7
      + (s : K)^7*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^5
      + 5*(s : K)^7*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^3
      + 5*(s : K)^7*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^3 - 2*(s : K)^7*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K) - (s : K)^6*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^6
      + 2*(s : K)^6*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^6 - 5*(s : K)^6*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^4
      + 2*(s : K)^6*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^6 - 5*(s : K)^6*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^4 - (s : K)^6*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^2
      + (s : K)^6*Ring.inverse ((s : K) ^ 2 + 1) + 4*(s : K)^6*(↑s⁻¹ : K)^6
      + (s : K)^6 - 3*(s : K)^5*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^7 - (s : K)^5*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^5 - (s : K)^5*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^5
      + 4*(s : K)^5*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^3 - 2*(s : K)^5*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K) - 2*(s : K)^5*(↑s⁻¹ : K) + 3*(s : K)^4*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^6 + 4*(s : K)^4*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^6 - (s : K)^4*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^4 - (s : K)^4*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^2 - (s : K)^4*Ring.inverse ((s : K) ^ 2
      + 1) - 2*(s : K)^4*(↑s⁻¹ : K)^6 - (s : K)^4*(↑s⁻¹ : K)^2
      - (s : K)^3*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^7 - 2*(s : K)^3*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^5
      + 4*(s : K)^3*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^3 - 2*(s : K)^3*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)
      + 4*(s : K)^3*(↑s⁻¹ : K)^3 + 3*(s : K)^2*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^6 - (s : K)^2*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^4 - (s : K)^2*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^2 - (s : K)^2*Ring.inverse ((s : K) ^ 2 + 1)
      + 3*(s : K)^2*(↑s⁻¹ : K)^6 - (s : K)^2*(↑s⁻¹ : K)^4 - (s : K)^2
      - 2*(s : K)*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^5 - 2*(s : K)*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K) - 2*(s : K)*(↑s⁻¹ : K)^5 - 2*(s : K)*(↑s⁻¹ : K) - Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^2 - (↑s⁻¹ : K)^2) * e + (-Ring.inverse ((s : K) ^ 2 + 1)^2*((s : K)^2
      + 1)^2*((s : K)^18*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^6
      + (s : K)^17*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^5 - 2*(s : K)^16*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^6
      + (s : K)^16*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^4 - (s : K)^16*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^6 - 2*(s : K)^15*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^5
      + (s : K)^15*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^3 - (s : K)^15*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^5 - (s : K)^14*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^6 - 2*(s : K)^14*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^4
      + (s : K)^14*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^2
      + 3*(s : K)^14*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^6 - (s : K)^14*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^4 - (s : K)^13*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^5 - 2*(s : K)^13*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^3
      + (s : K)^13*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)
      + 3*(s : K)^13*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^5 - (s : K)^13*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^3
      + 4*(s : K)^12*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^6 - (s : K)^12*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^4 - 2*(s : K)^12*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^2
      + (s : K)^12*Ring.inverse ((s : K) ^ 2 + 1)^2 - (s : K)^12*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^6 + 3*(s : K)^12*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^4 - (s : K)^12*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^2
      + 4*(s : K)^11*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^5 - (s : K)^11*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^3 - 2*(s : K)^11*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K) - (s : K)^11*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^5
      + 3*(s : K)^11*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^3 - (s : K)^11*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K) - (s : K)^11*(↑s⁻¹ : K)^5 - (s : K)^10*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^6 + 4*(s : K)^10*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^4 - (s : K)^10*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^2 - 5*(s : K)^10*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^6 - (s : K)^10*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^4
      + 3*(s : K)^10*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^2 - (s : K)^10*Ring.inverse ((s : K) ^ 2
      + 1) - (s : K)^10*(↑s⁻¹ : K)^6 - (s : K)^10*(↑s⁻¹ : K)^4
      - (s : K)^9*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^5
      + 4*(s : K)^9*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^3 - 5*(s : K)^9*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^5 - (s : K)^9*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^3
      + 3*(s : K)^9*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)
      + 2*(s : K)^9*(↑s⁻¹ : K)^5 - (s : K)^9*(↑s⁻¹ : K)^3 - 2*(s : K)^8*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^6 - (s : K)^8*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^4
      + 5*(s : K)^8*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^6 - 5*(s : K)^8*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^4 - (s : K)^8*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^2
      + 4*(s : K)^8*(↑s⁻¹ : K)^6
      + 2*(s : K)^8*(↑s⁻¹ : K)^4 - (s : K)^8*(↑s⁻¹ : K)^2 - 2*(s : K)^7*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^5 + 5*(s : K)^7*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^5 - 5*(s : K)^7*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^3
      + 2*(s : K)^7*(↑s⁻¹ : K)^5 + 2*(s : K)^7*(↑s⁻¹ : K)^3 - (s : K)^7*(↑s⁻¹ : K)
      + (s : K)^6*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^6
      + (s : K)^6*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^6
      + 5*(s : K)^6*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^4 - 6*(s : K)^6*(↑s⁻¹ : K)^6
      + 2*(s : K)^6*(↑s⁻¹ : K)^4 + 2*(s : K)^6*(↑s⁻¹ : K)^2 - (s : K)^6
      + (s : K)^5*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^5 - 2*(s : K)^5*(↑s⁻¹ : K)^5
      + 2*(s : K)^5*(↑s⁻¹ : K)^3 + 2*(s : K)^5*(↑s⁻¹ : K) - 3*(s : K)^4*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^6 + 4*(s : K)^4*(↑s⁻¹ : K)^6 - 2*(s : K)^4*(↑s⁻¹ : K)^4
      + 2*(s : K)^4*(↑s⁻¹ : K)^2 + 2*(s : K)^3*(↑s⁻¹ : K)^5 - 2*(s : K)^3*(↑s⁻¹ : K)^3
      + (s : K)^3*(↑s⁻¹ : K) - (s : K)^2*(↑s⁻¹ : K)^6 + 2*(s : K)^2*(↑s⁻¹ : K)^4
      + 2*(s : K)^2*(↑s⁻¹ : K)^2 + (s : K)^2 + 2*(s : K)*(↑s⁻¹ : K)^5 + (s : K)*(↑s⁻¹ : K)^3
      + 2*(s : K)*(↑s⁻¹ : K) + (↑s⁻¹ : K)^2)) * hq

/-- `δ² · tr_M((σ₀σ₁⁻¹)^4) = V(t)` at `t = s²`: the KnotInfo/LinkInfo Jones polynomial of 8₁₈. -/
theorem jones_chainWord4 :
    ((s : K) + ↑s⁻¹) ^ 2 * chainPoly4 ((s : K) - ↑s⁻¹) ((s : K) ^ 3 * Ring.inverse ((s : K) ^ 2 + 1)) =
      ((s : K)^16 - 4*(s : K)^14 + 6*(s : K)^12 - 7*(s : K)^10 + 9*(s : K)^8 - 7*(s : K)^6 + 6*(s : K)^4 - 4*(s : K)^2 + 1) * (↑s⁻¹ : K) ^ 8 := by
  unfold chainPoly4
  have e := Ring.mul_inverse_cancel _ hs2
  have hq : (s : K) * ↑s⁻¹ = 1 := s.mul_inv
  · linear_combination (-(s : K)^25*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^9
      + 2*(s : K)^23*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^9
      + 2*(s : K)^21*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^9 - 3*(s : K)^19*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^9 - (s : K)^19*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^9
      + (s : K)^18*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^8
      + 4*(s : K)^17*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^9
      + 3*(s : K)^17*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^9
      + (s : K)^16*Ring.inverse ((s : K) ^ 2 + 1)^3 - 3*(s : K)^16*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^8 + (s : K)^16*(↑s⁻¹ : K)^8 + 4*(s : K)^15*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^9 - 4*(s : K)^15*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K) - (s : K)^15*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^9
      + 4*(s : K)^14*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^2
      + 2*(s : K)^14*Ring.inverse ((s : K) ^ 2 + 1)^3 + 2*(s : K)^14*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^8 - 4*(s : K)^14*(↑s⁻¹ : K)^8 - 3*(s : K)^13*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^9 + 4*(s : K)^13*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^3 - 6*(s : K)^13*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K) - 2*(s : K)^13*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^9
      + (s : K)^13*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K) - 10*(s : K)^12*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^4
      + 3*(s : K)^12*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^2 - 4*(s : K)^12*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^2 - (s : K)^12*Ring.inverse ((s : K) ^ 2
      + 1)^2 - (s : K)^12*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^8 - (s : K)^12*Ring.inverse ((s : K) ^ 2 + 1) + 6*(s : K)^12*(↑s⁻¹ : K)^8
      + 2*(s : K)^11*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^9
      + 4*(s : K)^11*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^5
      + 8*(s : K)^11*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^3 - 2*(s : K)^11*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)
      + 6*(s : K)^11*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^9
      + 4*(s : K)^11*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^3
      + 6*(s : K)^11*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)
      + 5*(s : K)^11*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)
      + 4*(s : K)^10*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^6 - 11*(s : K)^10*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^4
      + (s : K)^10*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^2 - 2*(s : K)^10*Ring.inverse ((s : K) ^ 2 + 1)^3
      + 4*(s : K)^10*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^4 - 10*(s : K)^10*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^2 - (s : K)^10*Ring.inverse ((s : K) ^ 2 + 1)^2
      + 2*(s : K)^10*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^8 - 8*(s : K)^10*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^2 - 2*(s : K)^10*Ring.inverse ((s : K) ^ 2 + 1) - 7*(s : K)^10*(↑s⁻¹ : K)^8
      + 2*(s : K)^9*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^9 - 4*(s : K)^9*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^7
      + 2*(s : K)^9*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^5
      + 4*(s : K)^9*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^3 - 2*(s : K)^9*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K) - 2*(s : K)^9*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^9 - 10*(s : K)^9*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^5 - (s : K)^9*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^3
      + 2*(s : K)^9*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)
      + 7*(s : K)^9*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)
      + (s : K)^8*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^8
      + 5*(s : K)^8*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^6 - 2*(s : K)^8*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^4
      + (s : K)^8*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^2 - (s : K)^8*Ring.inverse ((s : K) ^ 2 + 1)^3
      + 4*(s : K)^8*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^6
      + 18*(s : K)^8*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^4 - (s : K)^8*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^2
      + (s : K)^8*Ring.inverse ((s : K) ^ 2 + 1)^2 + 2*(s : K)^8*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^8 + 14*(s : K)^8*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^4 - 5*(s : K)^8*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^2 - (s : K)^8*Ring.inverse ((s : K) ^ 2 + 1)
      + 9*(s : K)^8*(↑s⁻¹ : K)^8 - (s : K)^8 - (s : K)^7*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^9 - 4*(s : K)^7*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^7 - 2*(s : K)^7*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^5 - 2*(s : K)^7*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K) - (s : K)^7*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^9
      + 4*(s : K)^7*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^7 - 15*(s : K)^7*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^5 - 3*(s : K)^7*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^3 - 2*(s : K)^7*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K) - 14*(s : K)^7*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^5 - 9*(s : K)^7*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^3
      + 5*(s : K)^7*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K) + 4*(s : K)^7*(↑s⁻¹ : K)
      + (s : K)^6*Ring.inverse ((s : K) ^ 2 + 1)^3*(↑s⁻¹ : K)^8
      + (s : K)^6*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^6 - (s : K)^6*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^4 - (s : K)^6*Ring.inverse ((s : K) ^ 2
      + 1)^3*(↑s⁻¹ : K)^2 - 4*(s : K)^6*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^8 - 2*(s : K)^6*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^6
      + 5*(s : K)^6*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^4 - 4*(s : K)^6*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^2
      + (s : K)^6*Ring.inverse ((s : K) ^ 2 + 1)^2 - (s : K)^6*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^8 + 15*(s : K)^6*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^4 - 5*(s : K)^6*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^2
      + (s : K)^6*Ring.inverse ((s : K) ^ 2
      + 1) - 7*(s : K)^6*(↑s⁻¹ : K)^8 - 4*(s : K)^6*(↑s⁻¹ : K)^2 - (s : K)^6
      + 4*(s : K)^5*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^9
      + 9*(s : K)^5*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^7
      + (s : K)^5*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^3
      + (s : K)^5*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)
      + 8*(s : K)^5*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^7 - 3*(s : K)^5*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^5 - 6*(s : K)^5*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^3
      + 3*(s : K)^5*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K) - 4*(s : K)^5*(↑s⁻¹ : K)^3
      + 2*(s : K)^5*(↑s⁻¹ : K) - 5*(s : K)^4*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^8 - 3*(s : K)^4*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^6
      + (s : K)^4*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^4 - (s : K)^4*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^2 - 3*(s : K)^4*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^8 - 7*(s : K)^4*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^6
      + 12*(s : K)^4*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^4 - 2*(s : K)^4*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^2
      + (s : K)^4*Ring.inverse ((s : K) ^ 2 + 1) + 6*(s : K)^4*(↑s⁻¹ : K)^8
      + 10*(s : K)^4*(↑s⁻¹ : K)^4 + (s : K)^4*(↑s⁻¹ : K)^2 + (s : K)^4
      + (s : K)^3*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^7 - (s : K)^3*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^5 - (s : K)^3*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^3
      + (s : K)^3*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^9
      + 5*(s : K)^3*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^7 - 3*(s : K)^3*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^5 - 5*(s : K)^3*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^3 - 4*(s : K)^3*(↑s⁻¹ : K)^5 - 4*(s : K)^3*(↑s⁻¹ : K)^3
      - 4*(s : K)^2*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^8 - 5*(s : K)^2*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^6
      + 2*(s : K)^2*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^4 - 2*(s : K)^2*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^2 - 4*(s : K)^2*(↑s⁻¹ : K)^8 - 4*(s : K)^2*(↑s⁻¹ : K)^6
      + (s : K)^2*(↑s⁻¹ : K)^4 - 2*(s : K)^2*(↑s⁻¹ : K)^2 + 4*(s : K)*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^7 + 2*(s : K)*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^5
      + 4*(s : K)*(↑s⁻¹ : K)^7 + 2*(s : K)*(↑s⁻¹ : K)^5 - Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^6 + Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^4 - (↑s⁻¹ : K)^6
      + (↑s⁻¹ : K)^4) * e + (Ring.inverse ((s : K) ^ 2 + 1)^2*((s : K)^2
      + 1)^2*((s : K)^22*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^8
      + (s : K)^21*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^7 - 3*(s : K)^20*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^8
      + (s : K)^20*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^6 - (s : K)^20*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^8 - 3*(s : K)^19*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^7
      + (s : K)^19*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^5 - (s : K)^19*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^7
      + (s : K)^18*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^8 - 3*(s : K)^18*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^6
      + (s : K)^18*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^4
      + 4*(s : K)^18*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^8 - (s : K)^18*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^6
      + (s : K)^17*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^7 - 3*(s : K)^17*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^5
      + (s : K)^17*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^3
      + 4*(s : K)^17*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^7 - (s : K)^17*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^5
      + 2*(s : K)^16*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^8
      + (s : K)^16*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^6 - 3*(s : K)^16*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^4
      + (s : K)^16*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^2 - 4*(s : K)^16*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^8
      + 4*(s : K)^16*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^6 - (s : K)^16*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^4
      + 2*(s : K)^15*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^7
      + (s : K)^15*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^5 - 3*(s : K)^15*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^3
      + (s : K)^15*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K) - 4*(s : K)^15*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^7
      + 4*(s : K)^15*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^5 - (s : K)^15*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^3 - (s : K)^15*(↑s⁻¹ : K)^7 - 6*(s : K)^14*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^8 + 2*(s : K)^14*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^6
      + (s : K)^14*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^4 - 3*(s : K)^14*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^2
      + (s : K)^14*Ring.inverse ((s : K) ^ 2 + 1)^2 - (s : K)^14*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^8 - 4*(s : K)^14*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^6
      + 4*(s : K)^14*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^4 - (s : K)^14*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^2 - (s : K)^14*(↑s⁻¹ : K)^8 - (s : K)^14*(↑s⁻¹ : K)^6
      - 6*(s : K)^13*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^7
      + 2*(s : K)^13*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^5
      + (s : K)^13*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^3 - 3*(s : K)^13*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K) - (s : K)^13*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^7 - 4*(s : K)^13*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^5
      + 4*(s : K)^13*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^3 - (s : K)^13*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)
      + 3*(s : K)^13*(↑s⁻¹ : K)^7 - (s : K)^13*(↑s⁻¹ : K)^5
      + 2*(s : K)^12*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^8 - 6*(s : K)^12*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^6
      + 2*(s : K)^12*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^4
      + (s : K)^12*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^2
      + (s : K)^12*Ring.inverse ((s : K) ^ 2 + 1)^2 + 8*(s : K)^12*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^8 - (s : K)^12*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^6 - 4*(s : K)^12*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^4
      + 4*(s : K)^12*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^2 - (s : K)^12*Ring.inverse ((s : K) ^ 2 + 1) + 5*(s : K)^12*(↑s⁻¹ : K)^8
      + 3*(s : K)^12*(↑s⁻¹ : K)^6 - (s : K)^12*(↑s⁻¹ : K)^4
      + 2*(s : K)^11*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^7 - 6*(s : K)^11*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^5
      + 2*(s : K)^11*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^3 - 3*(s : K)^11*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)
      + 8*(s : K)^11*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^7 - (s : K)^11*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^5 - 4*(s : K)^11*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^3
      + 4*(s : K)^11*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K) - (s : K)^11*(↑s⁻¹ : K)^7
      + 3*(s : K)^11*(↑s⁻¹ : K)^5 - (s : K)^11*(↑s⁻¹ : K)^3
      + (s : K)^10*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^8
      + 2*(s : K)^10*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^6 - 6*(s : K)^10*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^4 - 2*(s : K)^10*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^2 - (s : K)^10*Ring.inverse ((s : K) ^ 2
      + 1)^2 - 8*(s : K)^10*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^8
      + 8*(s : K)^10*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^6 - (s : K)^10*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^4 - 4*(s : K)^10*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^2 - (s : K)^10*Ring.inverse ((s : K) ^ 2
      + 1) - 10*(s : K)^10*(↑s⁻¹ : K)^8 - (s : K)^10*(↑s⁻¹ : K)^6
      + 3*(s : K)^10*(↑s⁻¹ : K)^4 - (s : K)^10*(↑s⁻¹ : K)^2 + (s : K)^9*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^7 + 2*(s : K)^9*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^5
      + 4*(s : K)^9*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^3 - (s : K)^9*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K) - 8*(s : K)^9*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^7
      + 8*(s : K)^9*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^5 - (s : K)^9*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^3
      + 4*(s : K)^9*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K) - 3*(s : K)^9*(↑s⁻¹ : K)^7 - (s : K)^9*(↑s⁻¹ : K)^5
      + 3*(s : K)^9*(↑s⁻¹ : K)^3 - (s : K)^9*(↑s⁻¹ : K) - 3*(s : K)^8*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^8 + (s : K)^8*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^6 - 2*(s : K)^8*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^4 - (s : K)^8*Ring.inverse ((s : K) ^ 2 + 1)^2
      + (s : K)^8*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^8 - 8*(s : K)^8*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^6
      + 8*(s : K)^8*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^4 - (s : K)^8*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^2
      + (s : K)^8*Ring.inverse ((s : K) ^ 2 + 1)
      + 13*(s : K)^8*(↑s⁻¹ : K)^8 - 3*(s : K)^8*(↑s⁻¹ : K)^6 - (s : K)^8*(↑s⁻¹ : K)^4
      + 3*(s : K)^8*(↑s⁻¹ : K)^2 - (s : K)^8 - 3*(s : K)^7*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^7 - 3*(s : K)^7*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^5 - (s : K)^7*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^3 - 2*(s : K)^7*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)
      + (s : K)^7*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^7 - 8*(s : K)^7*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^5 - 6*(s : K)^7*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^3
      + 4*(s : K)^7*(↑s⁻¹ : K)^7 - 3*(s : K)^7*(↑s⁻¹ : K)^5 - (s : K)^7*(↑s⁻¹ : K)^3
      + 3*(s : K)^7*(↑s⁻¹ : K) + (s : K)^6*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^8
      + (s : K)^6*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^6 - (s : K)^6*Ring.inverse ((s : K) ^ 2
      + 1)^2*(↑s⁻¹ : K)^4 - (s : K)^6*Ring.inverse ((s : K) ^ 2 + 1)^2*(↑s⁻¹ : K)^2
      + 4*(s : K)^6*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^8
      + (s : K)^6*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^6
      + 6*(s : K)^6*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^4 - (s : K)^6*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^2
      + (s : K)^6*Ring.inverse ((s : K) ^ 2 + 1) - 10*(s : K)^6*(↑s⁻¹ : K)^8
      + 4*(s : K)^6*(↑s⁻¹ : K)^6 - 3*(s : K)^6*(↑s⁻¹ : K)^4 - (s : K)^6*(↑s⁻¹ : K)^2 - (s : K)^6
      + 4*(s : K)^5*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^7
      + (s : K)^5*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^5
      + (s : K)^5*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^3
      + (s : K)^5*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K) - 3*(s : K)^5*(↑s⁻¹ : K)^7
      + 4*(s : K)^5*(↑s⁻¹ : K)^5 - 3*(s : K)^5*(↑s⁻¹ : K)^3
      + 3*(s : K)^5*(↑s⁻¹ : K) - 4*(s : K)^4*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^8 - 4*(s : K)^4*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^6 - (s : K)^4*Ring.inverse ((s : K) ^ 2 + 1)*(↑s⁻¹ : K)^2
      + 5*(s : K)^4*(↑s⁻¹ : K)^8 - 3*(s : K)^4*(↑s⁻¹ : K)^6 + 4*(s : K)^4*(↑s⁻¹ : K)^4
      + (s : K)^4*(↑s⁻¹ : K)^2 + (s : K)^4 + (s : K)^3*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^7 - (s : K)^3*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^5 - (s : K)^3*Ring.inverse ((s : K) ^ 2
      + 1)*(↑s⁻¹ : K)^3 - (s : K)^3*(↑s⁻¹ : K)^7 - 3*(s : K)^3*(↑s⁻¹ : K)^5
      - 6*(s : K)^3*(↑s⁻¹ : K)^3 - (s : K)^2*(↑s⁻¹ : K)^8 - (s : K)^2*(↑s⁻¹ : K)^6
      + (s : K)^2*(↑s⁻¹ : K)^4 - 2*(s : K)^2*(↑s⁻¹ : K)^2 + 3*(s : K)*(↑s⁻¹ : K)^7
      + 3*(s : K)*(↑s⁻¹ : K)^5 - (↑s⁻¹ : K)^6 + (↑s⁻¹ : K)^4)) * hq

end Jones

end QOU.Mass.ChainWordJonesClosures

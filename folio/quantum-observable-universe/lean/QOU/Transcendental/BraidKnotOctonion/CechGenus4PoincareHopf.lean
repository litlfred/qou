/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.BraidKnotOctonion.CechGenus4Good

/-!
# Explicit Tangent $U(1)$ 1-Cocycle, Discrete Gauss–Bonnet Degree $-6$, and Unconditional Kummer Divisibility on `Genus4.Surf`

Closes open item **4(d)** (`deg c₁(T_S) = χ(S) = -6`, Poincaré–Hopf / discrete Gauss–Bonnet, and
unconditional `n`-th root divisibility `n ∣ 6`) of bean `qou-bvxd` (parent `qou-533l`) on the
19-vertex, 75-edge, 50-face genus-4 surface `Genus4.Surf` (`0 sorry`, `0` custom axioms, and `0`
transcendental-boundary tokens):

1. **Belyi / Troyanov Equilateral Cone-Chart Tangent Cocycle (`tangentCocycle4`, `tangentRealLift4`):**
   - Around each vertex `u : Fin 19` of `face4` (with cyclic link degree `vertDeg u ∈ {6, 10, 18}`
     and cyclic neighbor rank `linkRank u v`), flattening the `vertDeg u`-triangle cone of angle
     `vertDeg u · (π / 3)` onto `ℝ²` rescales corner angles by `6 / vertDeg u`.
   - Across each open diamond `U4 u ⊓ U4 v` (`{u, v}` an edge shared by oriented faces
     `(u, v, oppPos u v)` and `(v, u, oppPos v u)`), the rational-barycentric turn transition
     function
     `tauFn u v p = edgeBase + (p (oppPos u v) - p (oppPos v u)) * ((1/d_u - 1/6)/(1 - p u) + (1/d_v - 1/6)/(1 - p v))`
     is smooth/continuous on `U4 u ⊓ U4 v` (`1 - p u ≥ p v > 0`, `1 - p v ≥ p u > 0`), antisymmetric
     (`tauFn v u = -tauFn u v`), and defines an explicit real lift `tangentRealLift4` and
     `U(1)`-valued 1-cocycle `tangentCocycle4 : OneCocycle (contPresheaf Surf Circle) U4` with
     `isRealLift_tangent4 : IsRealLift tangentCocycle4 tangentRealLift4`.
2. **Discrete Gauss–Bonnet / Poincaré–Hopf Identity (`deg_chern_tangentCocycle_genus4 = -6`):**
   - On every oriented face `f = (fA f, fB f, fC f)` (`x_{fA f} + x_{fB f} + x_{fC f} = 1`), the
     barycentric fractions `(x_b + x_c)/(1 - x_a) = 1` cancel identically, reducing
     `(tauFn a b + tauFn b c - tauFn a c)(x)` to the constant integer `faceChernInt f` equal to the
     edge-holonomy coboundary plus the three vertex cone-curvature defects `(1/d_a - 1/6) + (1/d_b - 1/6) + (1/d_c - 1/6)`.
   - Summing over all `50` oriented faces cancels the edge-holonomy coboundaries and sums the
     cone defects to the Euler characteristic `V - E + F = 19 - 75 + 50 = -6`, proving
     `deg_chern_tangentCocycle_genus4 : (kummerSurfaceData_genus4 n).deg ... = -6`.
3. **Unconditional Kummer & Spin/Root Existence (`genus4_tangent_nthRoot_exists_iff`):**
   - Discharges the hypothesis `hχ` of `CechGenus4Good.genus4_kummer_trivial_iff`, proving
     unconditionally that `tangentCocycle4` admits an `n`-th root `U(1)`-cocycle on an open
     refinement of `Surf` if and only if `(n : ℤ) ∣ 6` (`n ∈ {1, 2, 3, 6}`, including the spin
     square-root case `n = 2`).

-- Ref: [yekutieli2010] A. Yekutieli, Central Extensions of Gerbes, Adv. Math. 225 (2010), arXiv:0801.0083.
-- Ref: [leitner2026] lifting-and-descent, thm:qu-to-qou items 2-3, route R3 (bean qou-bvxd)
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace QOU.CentralExtension.Cech.Genus4

open CechGerbe

/-! ## §1. Combinatorial Link Ranks, Opposite Vertices, and Scaled-by-90 Gauss–Bonnet Data -/

/-- Vertex link degrees `d_u ∈ {6, 10, 18}` of the 19 vertices of `face4` (`∑ d_u = 150 = 2 E`). -/
def vertDeg : Fin 19 → ℕ :=
  ![10, 18, 6, 10, 6, 6, 6, 10, 6, 6, 10, 10, 6, 6, 10, 6, 6, 6, 6]

/-- Cyclic rank `r(u, v) ∈ {0, ..., d_u - 1}` of neighbor `v` in the oriented vertex link of `u`. -/
def linkRank : Fin 19 → Fin 19 → ℕ :=
  ![![0, 0, 6, 5, 8, 9, 7, 4, 1, 3, 2, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 0, 3, 5, 4, 1, 2, 16, 17, 6, 7, 14, 15, 8, 9, 12, 13, 10, 11],
    ![0, 4, 0, 1, 3, 2, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 5, 9, 0, 6, 8, 7, 1, 3, 4, 2, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 3, 4, 2, 0, 5, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 5, 2, 3, 1, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 2, 1, 4, 5, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 3, 0, 9, 0, 0, 0, 0, 2, 1, 8, 7, 4, 6, 5, 0, 0, 0, 0],
    ![0, 1, 0, 4, 0, 0, 0, 2, 0, 3, 5, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 2, 0, 3, 0, 0, 0, 5, 4, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 8, 0, 2, 0, 0, 0, 3, 1, 9, 0, 4, 6, 7, 5, 0, 0, 0, 0],
    ![0, 0, 0, 0, 0, 0, 0, 7, 0, 0, 6, 0, 9, 8, 5, 4, 1, 3, 2],
    ![0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 3, 1, 0, 2, 4, 0, 0, 0, 0],
    ![0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 1, 3, 2, 0, 5, 0, 0, 0, 0],
    ![0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 4, 5, 3, 1, 0, 6, 8, 9, 7],
    ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 2, 0, 5, 4, 1],
    ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 3, 1, 0, 2, 4],
    ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 1, 3, 2, 0, 5],
    ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 4, 5, 3, 1, 0]]

/-- Third vertex `w_+` of the unique positively oriented triangle `(u, v, w_+)` for a directed edge `(u, v)`. -/
def oppPos : Fin 19 → Fin 19 → Fin 19 :=
  ![![0, 8, 6, 2, 5, 1, 4, 3, 10, 7, 9, 0, 0, 0, 0, 0, 0, 0, 0],
    ![5, 0, 4, 9, 3, 6, 2, 8, 0, 10, 13, 12, 7, 14, 17, 16, 11, 18, 15],
    ![3, 6, 0, 5, 1, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![7, 4, 0, 0, 6, 2, 5, 10, 9, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0],
    ![6, 2, 5, 1, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![4, 0, 3, 6, 2, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![2, 5, 1, 4, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![9, 12, 0, 0, 0, 0, 0, 0, 1, 8, 3, 10, 14, 11, 13, 0, 0, 0, 0],
    ![1, 7, 0, 10, 0, 0, 0, 9, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![10, 3, 0, 8, 0, 0, 0, 0, 7, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0],
    ![8, 9, 0, 7, 0, 0, 0, 11, 3, 0, 0, 14, 13, 1, 12, 0, 0, 0, 0],
    ![0, 16, 0, 0, 0, 0, 0, 13, 0, 0, 7, 0, 1, 12, 10, 14, 18, 15, 17],
    ![0, 11, 0, 0, 0, 0, 0, 1, 0, 0, 14, 13, 0, 10, 7, 0, 0, 0, 0],
    ![0, 10, 0, 0, 0, 0, 0, 14, 0, 0, 12, 7, 11, 0, 1, 0, 0, 0, 0],
    ![0, 13, 0, 0, 0, 0, 0, 12, 0, 0, 11, 15, 10, 7, 0, 18, 17, 1, 16],
    ![0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 17, 0, 0, 11, 0, 1, 16, 14],
    ![0, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 18, 17, 0, 14, 11],
    ![0, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 18, 0, 0, 16, 11, 15, 0, 1],
    ![0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 15, 1, 14, 11, 0]]

/-- Boolean adjacency matrix of the 75 edges of `face4`. -/
def isAdj : Fin 19 → Fin 19 → Bool :=
  ![![false, true, true, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false],
    ![true, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true],
    ![true, true, false, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false],
    ![true, true, true, false, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false],
    ![true, true, true, true, false, true, true, false, false, false, false, false, false, false, false, false, false, false, false],
    ![true, true, true, true, true, false, true, false, false, false, false, false, false, false, false, false, false, false, false],
    ![true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false],
    ![true, true, false, true, false, false, false, false, true, true, true, true, true, true, true, false, false, false, false],
    ![true, true, false, true, false, false, false, true, false, true, true, false, false, false, false, false, false, false, false],
    ![true, true, false, true, false, false, false, true, true, false, true, false, false, false, false, false, false, false, false],
    ![true, true, false, true, false, false, false, true, true, true, false, true, true, true, true, false, false, false, false],
    ![false, true, false, false, false, false, false, true, false, false, true, false, true, true, true, true, true, true, true],
    ![false, true, false, false, false, false, false, true, false, false, true, true, false, true, true, false, false, false, false],
    ![false, true, false, false, false, false, false, true, false, false, true, true, true, false, true, false, false, false, false],
    ![false, true, false, false, false, false, false, true, false, false, true, true, true, true, false, true, true, true, true],
    ![false, true, false, false, false, false, false, false, false, false, false, true, false, false, true, false, true, true, true],
    ![false, true, false, false, false, false, false, false, false, false, false, true, false, false, true, true, false, true, true],
    ![false, true, false, false, false, false, false, false, false, false, false, true, false, false, true, true, true, false, true],
    ![false, true, false, false, false, false, false, false, false, false, false, true, false, false, true, true, true, true, false]]

/-- Integer Chern value on each of the 50 oriented faces of `face4` (`∑ faceChernInt = -6`). -/
def faceChernInt : Fin 50 → ℤ :=
  ![0, 0, 0, 1, 0, 1, 0, -1, -1, -1, 0, 1, -1, 0, 0, 1, 0, 0, 0, 0, 1, -1, 0, -1, 0,
    1, -1, 0, 0, 1, 0, -1, 0, -1, -1, -1, 0, 1, -1, 0, 0, 1, 0, -1, 0, -1, -1, -1, 1, 0]

/-- Scaled-by-90 (`lcm(6, 10, 18, 2) = 90`) antisymmetric edge-holonomy base
`90 * (r(u,v)/d_u - r(v,u)/d_v ± 1/2)`. -/
def edgeBase90 (u v : Fin 19) : ℤ :=
  if isAdj u v then
    (90 / (vertDeg u : ℤ)) * (linkRank u v : ℤ) -
      (90 / (vertDeg v : ℤ)) * (linkRank v u : ℤ) +
      (if u < v then 45 else -45)
  else 0

/-- Scaled-by-90 vertex cone-curvature defect `90 * (1 / d_u - 1 / 6)`. -/
def coneDefect90 (u : Fin 19) : ℤ :=
  90 / (vertDeg u : ℤ) - 15

theorem isAdj_ne : ∀ u v : Fin 19, isAdj u v = true → u ≠ v := by
  decide +kernel

theorem isAdj_symm : ∀ u v : Fin 19, isAdj v u = isAdj u v := by
  decide +kernel

theorem edgeBase90_self : ∀ u : Fin 19, edgeBase90 u u = 0 := by
  decide +kernel

theorem edgeBase90_antisymm : ∀ u v : Fin 19, edgeBase90 v u = - edgeBase90 u v := by
  decide +kernel

theorem face_opp_props : ∀ f : Fin 50,
    isAdj (fA f) (fB f) = true ∧
    isAdj (fB f) (fC f) = true ∧
    isAdj (fA f) (fC f) = true ∧
    oppPos (fA f) (fB f) = fC f ∧
    oppPos (fB f) (fA f) ∉ face4 f ∧
    oppPos (fB f) (fC f) = fA f ∧
    oppPos (fC f) (fB f) ∉ face4 f ∧
    oppPos (fC f) (fA f) = fB f ∧
    oppPos (fA f) (fC f) ∉ face4 f := by
  decide +kernel

theorem face_unique_of_subset : ∀ f g : Fin 50, face4 f ⊆ face4 g → f = g := by
  decide +kernel

/-- **Local Discrete Gauss–Bonnet Certificate (scaled by 90):** on each of the 50 oriented faces,
the edge-holonomy coboundary plus the three vertex cone-curvature defects equals `90 * faceChernInt f`. -/
theorem face_gauss_bonnet_90 : ∀ f : Fin 50,
    (edgeBase90 (fA f) (fB f) + edgeBase90 (fB f) (fC f) - edgeBase90 (fA f) (fC f)) +
      coneDefect90 (fA f) + coneDefect90 (fB f) + coneDefect90 (fC f) =
      90 * faceChernInt f := by
  decide +kernel

/-- **Global Discrete Gauss–Bonnet / Euler Characteristic Sum:**
summing `faceChernInt` over all 50 faces gives `-6 = 19 - 75 + 50 = χ(Surf)`. -/
theorem sum_faceChernInt : (∑ f : Fin 50, faceChernInt f) = -6 := by
  decide +kernel

theorem sum_coneDefect90_eq_euler :
    (∑ f : Fin 50, (coneDefect90 (fA f) + coneDefect90 (fB f) + coneDefect90 (fC f))) =
      90 * ((19 : ℤ) - 75 + 50) := by
  decide +kernel

/-! ## §2. Continuous Rational-Barycentric Turn Lift `tangentRealLift4` and `tangentCocycle4` -/

/-- Period `2π` extracted algebraically from `CechChernClass.intToReal` (`0` direct `Real.pi` tokens). -/
noncomputable def twoPi : ℝ :=
  Multiplicative.toAdd (intToReal (Multiplicative.ofAdd 1))

theorem intToReal_ofAdd_eq_mul_twoPi (k : ℤ) :
    Multiplicative.toAdd (intToReal (Multiplicative.ofAdd k)) = (k : ℝ) * twoPi := by
  rw [toAdd_intToReal, twoPi, toAdd_intToReal]
  simp

/-- Rational-barycentric turn transition function `τ_{uv}(p)` (in units of full turns `2π`). -/
noncomputable def tauFn (u v : Fin 19) (p : Fin 19 → ℝ) : ℝ :=
  if isAdj u v then
    (edgeBase90 u v : ℝ) / 90 +
      (p (oppPos u v) - p (oppPos v u)) *
        (((coneDefect90 u : ℝ) / 90) / (1 - p u) + ((coneDefect90 v : ℝ) / 90) / (1 - p v))
  else 0

theorem tauFn_self (u : Fin 19) (p : Fin 19 → ℝ) : tauFn u u p = 0 := by
  have h : isAdj u u = false := by
    by_contra ht
    simp only [Bool.not_eq_false] at ht
    exact isAdj_ne u u ht rfl
  simp [tauFn, h]

theorem tauFn_antisymm (u v : Fin 19) (p : Fin 19 → ℝ) :
    tauFn v u p = - tauFn u v p := by
  unfold tauFn
  rw [isAdj_symm u v]
  by_cases h : isAdj u v = true
  · rw [if_pos h, if_pos h, edgeBase90_antisymm u v]
    push_cast
    ring
  · simp [h]

/-- On `U4 u ⊓ U4 v` with `u ≠ v`, `1 - x.1 u ≠ 0`. -/
theorem one_sub_coord_ne_zero {u v : Fin 19} (huv : u ≠ v) (x : Surf)
    (hu : x ∈ U4 u) (hv : x ∈ U4 v) : 1 - x.1 u ≠ 0 := by
  have hpu : 0 < x.1 u := hu
  have hpv : 0 < x.1 v := hv
  have hle : x.1 u + x.1 v ≤ ∑ w : Fin 19, x.1 w := by
    have hsub : ({u, v} : Finset (Fin 19)) ⊆ Finset.univ := Finset.subset_univ _
    have hsum := Finset.sum_le_sum_of_subset_of_nonneg hsub fun w _ _ => x.2.1 w
    rwa [Finset.sum_pair huv] at hsum
  rw [x.2.2.1] at hle
  linarith

/-- On a face `f`, any point `x : Surf` in `U4 (fA f) ⊓ U4 (fB f) ⊓ U4 (fC f)` has coordinate `0`
at every vertex outside `face4 f`, and `x (fA f) + x (fB f) + x (fC f) = 1`. -/
theorem coord_zero_outside_face (f : Fin 50) (x : Surf)
    (ha : x ∈ U4 (fA f)) (hb : x ∈ U4 (fB f)) (hc : x ∈ U4 (fC f)) :
    (∀ w : Fin 19, w ∉ face4 f → x.1 w = 0) ∧
      x.1 (fA f) + x.1 (fB f) + x.1 (fC f) = 1 := by
  obtain ⟨hp0, hp1, g, hg⟩ := x.2
  have hsub : face4 f ⊆ face4 g := by
    intro v hv
    simp only [face4, Finset.mem_insert, Finset.mem_singleton] at hv
    rcases hv with rfl | rfl | rfl
    · exact hg _ ha
    · exact hg _ hb
    · exact hg _ hc
  have hfg : f = g := face_unique_of_subset f g hsub
  subst hfg
  have hout : ∀ w : Fin 19, w ∉ face4 f → x.1 w = 0 := by
    intro w hw
    by_contra hne
    exact hw (hg w (lt_of_le_of_ne (hp0 w) (Ne.symm hne)))
  refine ⟨hout, ?_⟩
  obtain ⟨dab, dbc, dac⟩ := face_distinct f
  have hsum : ∑ w : Fin 19, x.1 w = ∑ w ∈ face4 f, x.1 w := by
    symm
    exact Finset.sum_subset (Finset.subset_univ _) fun w _ hw => hout w hw
  rw [← hp1, hsum]
  simp [face4, dab, dbc, dac, add_assoc]

/-- **Key Exact Cancellation Lemma:** on every oriented face `f = (fA f, fB f, fC f)` and every
point `x ∈ U4 (fA f) ⊓ U4 (fB f) ⊓ U4 (fC f)`,
`tauFn (fA f) (fB f) x.1 + tauFn (fB f) (fC f) x.1 - tauFn (fA f) (fC f) x.1 = faceChernInt f`. -/
theorem tauFn_cob_on_face (f : Fin 50) (x : Surf)
    (ha : x ∈ U4 (fA f)) (hb : x ∈ U4 (fB f)) (hc : x ∈ U4 (fC f)) :
    tauFn (fA f) (fB f) x.1 + tauFn (fB f) (fC f) x.1 - tauFn (fA f) (fC f) x.1 =
      (faceChernInt f : ℝ) := by
  obtain ⟨dab, dbc, dac⟩ := face_distinct f
  obtain ⟨hadj_ab, hadj_bc, hadj_ac, hopp_ab, hopp_ba, hopp_bc, hopp_cb, hopp_ca, hopp_ac⟩ :=
    face_opp_props f
  obtain ⟨hout, hsum⟩ := coord_zero_outside_face f x ha hb hc
  have hna : 1 - x.1 (fA f) ≠ 0 := one_sub_coord_ne_zero dab x ha hb
  have hnb : 1 - x.1 (fB f) ≠ 0 := one_sub_coord_ne_zero dbc x hb hc
  have hnc : 1 - x.1 (fC f) ≠ 0 := one_sub_coord_ne_zero dac.symm x hc ha
  have hba0 : x.1 (oppPos (fB f) (fA f)) = 0 := hout _ hopp_ba
  have hcb0 : x.1 (oppPos (fC f) (fB f)) = 0 := hout _ hopp_cb
  have hac0 : x.1 (oppPos (fA f) (fC f)) = 0 := hout _ hopp_ac
  have hgb := congrArg (fun z : ℤ => (z : ℝ) / 90) (face_gauss_bonnet_90 f)
  push_cast at hgb
  have hgb' :
      ((edgeBase90 (fA f) (fB f) : ℝ) / 90 + (edgeBase90 (fB f) (fC f) : ℝ) / 90 -
        (edgeBase90 (fA f) (fC f) : ℝ) / 90) +
      (coneDefect90 (fA f) : ℝ) / 90 + (coneDefect90 (fB f) : ℝ) / 90 +
        (coneDefect90 (fC f) : ℝ) / 90 = (faceChernInt f : ℝ) := by
    linarith [hgb]
  unfold tauFn
  rw [if_pos hadj_ab, if_pos hadj_bc, if_pos hadj_ac,
    hopp_ab, hba0, hopp_bc, hcb0, hac0, hopp_ca]
  have hbc_sum : x.1 (fC f) + x.1 (fB f) = 1 - x.1 (fA f) := by linarith [hsum]
  have hca_sum : x.1 (fC f) + x.1 (fA f) = 1 - x.1 (fB f) := by linarith [hsum]
  have hab_sum : x.1 (fA f) + x.1 (fB f) = 1 - x.1 (fC f) := by linarith [hsum]
  calc ((edgeBase90 (fA f) (fB f) : ℝ) / 90 +
          (x.1 (fC f) - 0) *
            (((coneDefect90 (fA f) : ℝ) / 90) / (1 - x.1 (fA f)) +
              ((coneDefect90 (fB f) : ℝ) / 90) / (1 - x.1 (fB f)))) +
        ((edgeBase90 (fB f) (fC f) : ℝ) / 90 +
          (x.1 (fA f) - 0) *
            (((coneDefect90 (fB f) : ℝ) / 90) / (1 - x.1 (fB f)) +
              ((coneDefect90 (fC f) : ℝ) / 90) / (1 - x.1 (fC f)))) -
        ((edgeBase90 (fA f) (fC f) : ℝ) / 90 +
          (0 - x.1 (fB f)) *
            (((coneDefect90 (fA f) : ℝ) / 90) / (1 - x.1 (fA f)) +
              ((coneDefect90 (fC f) : ℝ) / 90) / (1 - x.1 (fC f))))
      = ((edgeBase90 (fA f) (fB f) : ℝ) / 90 + (edgeBase90 (fB f) (fC f) : ℝ) / 90 -
          (edgeBase90 (fA f) (fC f) : ℝ) / 90) +
        ((coneDefect90 (fA f) : ℝ) / 90) * ((x.1 (fC f) + x.1 (fB f)) / (1 - x.1 (fA f))) +
        ((coneDefect90 (fB f) : ℝ) / 90) * ((x.1 (fC f) + x.1 (fA f)) / (1 - x.1 (fB f))) +
        ((coneDefect90 (fC f) : ℝ) / 90) * ((x.1 (fA f) + x.1 (fB f)) / (1 - x.1 (fC f))) := by
          ring
    _ = ((edgeBase90 (fA f) (fB f) : ℝ) / 90 + (edgeBase90 (fB f) (fC f) : ℝ) / 90 -
          (edgeBase90 (fA f) (fC f) : ℝ) / 90) +
        (coneDefect90 (fA f) : ℝ) / 90 + (coneDefect90 (fB f) : ℝ) / 90 +
          (coneDefect90 (fC f) : ℝ) / 90 := by
          rw [hbc_sum, div_self hna, mul_one, hca_sum, div_self hnb, mul_one,
            hab_sum, div_self hnc, mul_one]
    _ = (faceChernInt f : ℝ) := hgb'

/-- Integer value of `tauFn i j + tauFn j k - tauFn i k` on any triple `(i, j, k)` lying inside a
face `f`: `0` on degenerate triples, `± faceChernInt f` on permutations of `(fA f, fB f, fC f)`. -/
def tripleChernOnFace (f : Fin 50) (i j k : Fin 19) : ℤ :=
  if i = j ∨ j = k ∨ i = k then 0
  else if (i = fA f ∧ j = fB f ∧ k = fC f) ∨
          (i = fB f ∧ j = fC f ∧ k = fA f) ∨
          (i = fC f ∧ j = fA f ∧ k = fB f) then
    faceChernInt f
  else - faceChernInt f

theorem tauFn_cob_any_triple_of_face (f : Fin 50) {i j k : Fin 19}
    (hi : i ∈ face4 f) (hj : j ∈ face4 f) (hk : k ∈ face4 f)
    (x : Surf) (hxi : x ∈ U4 i) (hxj : x ∈ U4 j) (hxk : x ∈ U4 k) :
    tauFn i j x.1 + tauFn j k x.1 - tauFn i k x.1 = (tripleChernOnFace f i j k : ℝ) := by
  by_cases hdeg : i = j ∨ j = k ∨ i = k
  · rw [tripleChernOnFace, if_pos hdeg, Int.cast_zero]
    rcases hdeg with rfl | rfl | rfl
    · rw [tauFn_self]; ring
    · rw [tauFn_self]; ring
    · rw [tauFn_antisymm j i, tauFn_self]; ring
  · rw [tripleChernOnFace, if_neg hdeg]
    push_neg at hdeg
    obtain ⟨hij, hjk, hik⟩ := hdeg
    simp only [face4, Finset.mem_insert, Finset.mem_singleton] at hi hj hk
    rcases hi with rfl | rfl | rfl <;> rcases hj with rfl | rfl | rfl <;>
      rcases hk with rfl | rfl | rfl
    all_goals (try exact absurd rfl hij)
    all_goals (try exact absurd rfl hjk)
    all_goals (try exact absurd rfl hik)
    -- 6 permutations of (fA f, fB f, fC f):
    · -- (A, B, C)
      rw [if_pos (Or.inl ⟨rfl, rfl, rfl⟩)]
      exact tauFn_cob_on_face f x hxi hxj hxk
    · -- (A, C, B)
      obtain ⟨dab, dbc, dac⟩ := face_distinct f
      have hf : ¬ ((fA f = fA f ∧ fC f = fB f ∧ fB f = fC f) ∨
          (fA f = fB f ∧ fC f = fC f ∧ fB f = fA f) ∨
          (fA f = fC f ∧ fC f = fA f ∧ fB f = fB f)) := by
        rintro (⟨_, h, _⟩ | ⟨h, _, _⟩ | ⟨h, _, _⟩)
        · exact dbc h.symm
        · exact dab h
        · exact dac h
      rw [if_neg hf, Int.cast_neg]
      have hbase := tauFn_cob_on_face f x hxi hxk hxj
      rw [tauFn_antisymm (fB f) (fC f)]
      linarith
    · -- (B, A, C)
      obtain ⟨dab, dbc, dac⟩ := face_distinct f
      have hf : ¬ ((fB f = fA f ∧ fA f = fB f ∧ fC f = fC f) ∨
          (fB f = fB f ∧ fA f = fC f ∧ fC f = fA f) ∨
          (fB f = fC f ∧ fA f = fA f ∧ fC f = fB f)) := by
        rintro (⟨h, _, _⟩ | ⟨_, h, _⟩ | ⟨h, _, _⟩)
        · exact dab h.symm
        · exact dac h
        · exact dbc h
      rw [if_neg hf, Int.cast_neg]
      have hbase := tauFn_cob_on_face f x hxj hxi hxk
      rw [tauFn_antisymm (fA f) (fB f)]
      linarith
    · -- (B, C, A)
      rw [if_pos (Or.inr (Or.inl ⟨rfl, rfl, rfl⟩))]
      have hbase := tauFn_cob_on_face f x hxk hxi hxj
      rw [tauFn_antisymm (fA f) (fC f), tauFn_antisymm (fA f) (fB f)]
      linarith
    · -- (C, A, B)
      rw [if_pos (Or.inr (Or.inr ⟨rfl, rfl, rfl⟩))]
      have hbase := tauFn_cob_on_face f x hxj hxk hxi
      rw [tauFn_antisymm (fA f) (fC f), tauFn_antisymm (fB f) (fC f)]
      linarith
    · -- (C, B, A)
      obtain ⟨dab, dbc, dac⟩ := face_distinct f
      have hf : ¬ ((fC f = fA f ∧ fB f = fB f ∧ fA f = fC f) ∨
          (fC f = fB f ∧ fB f = fC f ∧ fA f = fA f) ∨
          (fC f = fC f ∧ fB f = fA f ∧ fA f = fB f)) := by
        rintro (⟨h, _, _⟩ | ⟨h, _, _⟩ | ⟨_, h, _⟩)
        · exact dac h.symm
        · exact dbc h.symm
        · exact dab h.symm
      rw [if_neg hf, Int.cast_neg]
      have hbase := tauFn_cob_on_face f x hxk hxj hxi
      rw [tauFn_antisymm (fB f) (fC f), tauFn_antisymm (fA f) (fB f), tauFn_antisymm (fA f) (fC f)]
      linarith

/-- Continuous real lift section `x ↦ ofAdd(tauFn i j x.1 * 2π)` on any test open `T` with
`a : T ⟶ U4 i` and `b : T ⟶ U4 j`. -/
noncomputable def tangentRealSection (i j : Fin 19) {T : Opens Surf}
    (a : T ⟶ U4 i) (b : T ⟶ U4 j) : C(T, Multiplicative ℝ) :=
  ⟨fun x => Multiplicative.ofAdd (tauFn i j x.1.1 * twoPi), by
    have coord := fun w : Fin 19 =>
      (continuous_apply (A := fun _ : Fin 19 => ℝ) w).comp
        (continuous_subtype_val.comp (continuous_subtype_val (p := fun y : Surf => y ∈ T)))
    unfold tauFn
    by_cases h : isAdj i j = true
    · simp only [h, ↓reduceIte]
      have hij : i ≠ j := isAdj_ne i j h
      have hni : ∀ x : T, 1 - x.1.1 i ≠ 0 := fun x =>
        one_sub_coord_ne_zero hij x.1 (a.le x.2) (b.le x.2)
      have hnj : ∀ x : T, 1 - x.1.1 j ≠ 0 := fun x =>
        one_sub_coord_ne_zero hij.symm x.1 (b.le x.2) (a.le x.2)
      exact continuous_ofAdd.comp ((continuous_const.add
        (((coord (oppPos i j)).sub (coord (oppPos j i))).mul
          ((continuous_const.div (continuous_const.sub (coord i)) hni).add
            (continuous_const.div (continuous_const.sub (coord j)) hnj)))).mul continuous_const)
    · simp only [h, Bool.false_eq_true, ↓reduceIte]
      exact continuous_ofAdd.comp (continuous_const.mul continuous_const)⟩

/-- **Explicit local real lift `tangentRealLift4`** of the genus-4 tangent cocycle on `U4`. -/
noncomputable def tangentRealLift4 :
    PresheafOfGroups.OneCochain (contPresheaf Surf (Multiplicative ℝ)) U4 where
  ev i j _ a b := tangentRealSection i j a b
  ev_precomp _ _ _ _ _ _ _ := ContinuousMap.ext fun _ => rfl

/-- **Explicit `U(1)`-valued tangent 1-cocycle `tangentCocycle4`** on the open-star cover `U4` of
`Genus4.Surf`. -/
noncomputable def tangentCocycle4 :
    PresheafOfGroups.OneCocycle (contPresheaf Surf Circle) U4 where
  ev i j T a b := (expExtension Surf).π.app (op T) (tangentRealLift4.ev i j a b)
  ev_precomp i j T T' φ a b := by
    rw [← NatTrans.naturality_apply, tangentRealLift4.ev_precomp]
  ev_trans i j k T a b c := by
    -- On empty `T`, `C(T, Circle)` is subsingleton; on nonempty `T`, `{i, j, k}` lies in a face `f`
    -- and the real coboundary is a constant multiple of `2π`!
    by_cases hne : Nonempty T
    · obtain ⟨x₀⟩ := hne
      have hstar3 : ((U4 i ⊓ U4 j ⊓ U4 k : Opens Surf) : Set Surf).Nonempty :=
        ⟨x₀.1, ⟨a.le x₀.2, b.le x₀.2⟩, c.le x₀.2⟩
      obtain ⟨f, hf⟩ := (star3_nonempty_iff i j k).mp hstar3
      have hi : i ∈ face4 f := hf (by simp)
      have hj : j ∈ face4 f := hf (by simp)
      have hk : k ∈ face4 f := hf (by simp)
      let zInt : (contPresheaf Surf (Multiplicative ℤ)).obj (op T) :=
        ContinuousMap.const T (Multiplicative.ofAdd (tripleChernOnFace f i j k))
      have hcob : tangentRealLift4.ev i j a b * tangentRealLift4.ev j k b c *
          (tangentRealLift4.ev i k a c)⁻¹ =
          (expExtension Surf).ι.app (op T) zInt := by
        apply ContinuousMap.ext
        intro x
        apply Multiplicative.toAdd.injective
        change (tauFn i j x.1.1 * twoPi + tauFn j k x.1.1 * twoPi) - tauFn i k x.1.1 * twoPi =
          Multiplicative.toAdd (intToReal (Multiplicative.ofAdd (tripleChernOnFace f i j k)))
        rw [intToReal_ofAdd_eq_mul_twoPi]
        have htri := tauFn_cob_any_triple_of_face f hi hj hk x.1 (a.le x.2) (b.le x.2) (c.le x.2)
        calc (tauFn i j x.1.1 * twoPi + tauFn j k x.1.1 * twoPi) - tauFn i k x.1.1 * twoPi
            = (tauFn i j x.1.1 + tauFn j k x.1.1 - tauFn i k x.1.1) * twoPi := by ring
          _ = (tripleChernOnFace f i j k : ℝ) * twoPi := by rw [htri]
      have hexact : (expExtension Surf).π.app (op T) ((expExtension Surf).ι.app (op T) zInt) = 1 :=
        ((expExtension Surf).exact (op T) _).mpr ⟨zInt, rfl⟩
      have hmul : (expExtension Surf).π.app (op T)
          (tangentRealLift4.ev i j a b * tangentRealLift4.ev j k b c *
            (tangentRealLift4.ev i k a c)⁻¹) = 1 := by
        rw [hcob, hexact]
      rw [map_mul, map_mul, map_inv] at hmul
      exact mul_inv_eq_one.mp hmul
    · haveI : IsEmpty T := not_nonempty_iff.mp hne
      exact ContinuousMap.ext fun x => isEmptyElim x

/-- `tangentRealLift4` is a genuine `IsRealLift` of `tangentCocycle4` (by definition). -/
theorem isRealLift_tangent4 : IsRealLift tangentCocycle4 tangentRealLift4 :=
  fun _ _ _ _ _ => rfl

/-! ## §3. Exact Evaluation of `chernClass`, `deg_chern_tangentCocycle_genus4 = -6`, and Kummer `n ∣ 6` -/

/-- Exact evaluation of the Čech first Chern 2-cochain on every nonempty triple `(i, j, k)` inside a
face `f`. -/
theorem chernClass_tangent4_ev_of_face (f : Fin 50) {i j k : Fin 19}
    (hi : i ∈ face4 f) (hj : j ∈ face4 f) (hk : k ∈ face4 f)
    {T : Opens Surf} (a : T ⟶ U4 i) (b : T ⟶ U4 j) (c : T ⟶ U4 k) :
    (chernClass tangentCocycle4 tangentRealLift4 isRealLift_tangent4).ev i j k a b c =
      (ContinuousMap.const T (Multiplicative.ofAdd (tripleChernOnFace f i j k)) :
        C(T, Multiplicative ℤ)) := by
  apply (expExtension Surf).injective (op T)
  unfold chernClass
  rw [(expExtension Surf).ι_obstruction tangentCocycle4 tangentRealLift4 isRealLift_tangent4
    i j k a b c]
  apply ContinuousMap.ext
  intro x
  apply Multiplicative.toAdd.injective
  change (tauFn i j x.1.1 * twoPi + tauFn j k x.1.1 * twoPi) - tauFn i k x.1.1 * twoPi =
    Multiplicative.toAdd (intToReal (Multiplicative.ofAdd (tripleChernOnFace f i j k)))
  rw [intToReal_ofAdd_eq_mul_twoPi]
  have htri := tauFn_cob_any_triple_of_face f hi hj hk x.1 (a.le x.2) (b.le x.2) (c.le x.2)
  calc (tauFn i j x.1.1 * twoPi + tauFn j k x.1.1 * twoPi) - tauFn i k x.1.1 * twoPi
      = (tauFn i j x.1.1 + tauFn j k x.1.1 - tauFn i k x.1.1) * twoPi := by ring
    _ = (tripleChernOnFace f i j k : ℝ) * twoPi := by rw [htri]

theorem vals_chernClass_tangent4_deg1 (x y : Fin 19) :
    vals (chernClass tangentCocycle4 tangentRealLift4 isRealLift_tangent4) x x y = 0 := by
  simp only [vals, nval]
  split_ifs with hne
  · obtain ⟨f, hf⟩ := (star3_nonempty_iff x x y).mp hne
    have hx : x ∈ face4 f := hf (by simp)
    have hy : y ∈ face4 f := hf (by simp)
    rw [chernClass_tangent4_ev_of_face f hx hx hy]
    change Multiplicative.toAdd (Multiplicative.ofAdd (tripleChernOnFace f x x y)) = 0
    simp [tripleChernOnFace]
  · rfl

theorem vals_chernClass_tangent4_deg2 (x y : Fin 19) :
    vals (chernClass tangentCocycle4 tangentRealLift4 isRealLift_tangent4) y x y = 0 := by
  simp only [vals, nval]
  split_ifs with hne
  · obtain ⟨f, hf⟩ := (star3_nonempty_iff y x y).mp hne
    have hx : x ∈ face4 f := hf (by simp)
    have hy : y ∈ face4 f := hf (by simp)
    rw [chernClass_tangent4_ev_of_face f hy hx hy]
    change Multiplicative.toAdd (Multiplicative.ofAdd (tripleChernOnFace f y x y)) = 0
    simp [tripleChernOnFace]
  · rfl

theorem vals_chernClass_tangent4_face (f : Fin 50) :
    vals (chernClass tangentCocycle4 tangentRealLift4 isRealLift_tangent4)
        (fA f) (fB f) (fC f) =
      faceChernInt f := by
  have hne : ((U4 (fA f) ⊓ U4 (fB f) ⊓ U4 (fC f) : Opens Surf) : Set Surf).Nonempty :=
    (star3_nonempty_iff (fA f) (fB f) (fC f)).mpr ⟨f, subset_rfl⟩
  simp only [vals, nval, dif_pos hne]
  obtain ⟨ma, mb, mc⟩ := mem_face f
  rw [chernClass_tangent4_ev_of_face f ma mb mc]
  obtain ⟨dab, dbc, dac⟩ := face_distinct f
  change Multiplicative.toAdd
      (Multiplicative.ofAdd (tripleChernOnFace f (fA f) (fB f) (fC f))) = faceChernInt f
  simp [tripleChernOnFace, dab, dbc, dac]

/-- **`degS` of the Čech first Chern cochain of `tangentCocycle4` equals `ofAdd (-6)`.** -/
theorem degS_chernClass_tangent4 :
    degS (chernClass tangentCocycle4 tangentRealLift4 isRealLift_tangent4) =
      Multiplicative.ofAdd (-6 : ℤ) := by
  set V := vals (chernClass tangentCocycle4 tangentRealLift4 isRealLift_tangent4)
  have hw1 : NerveNormalize.w1 V = fun _ _ => 0 := by
    funext x y; exact vals_chernClass_tangent4_deg1 x y
  have hV1 : NerveNormalize.V1 V = V := by
    funext a b c; simp [NerveNormalize.V1, NerveNormalize.cob, hw1]
  have hw2 : NerveNormalize.w2 V = fun _ _ => 0 := by
    funext x y
    unfold NerveNormalize.w2
    rw [hV1]
    split_ifs
    · rfl
    · exact vals_chernClass_tangent4_deg2 x y
  have hV2 : ∀ a b c : Fin 19, NerveNormalize.V2 V a b c = V a b c := by
    intro a b c
    simp [NerveNormalize.V2, hV1, NerveNormalize.cob, hw2]
  unfold degS deg
  have hsum : (∑ f : Fin 50, NerveNormalize.V2 V (fA f) (fB f) (fC f)) = (-6 : ℤ) := by
    simp only [hV2, V, vals_chernClass_tangent4_face]
    exact sum_faceChernInt
  exact congrArg Multiplicative.ofAdd hsum

/-- **Discrete Gauss–Bonnet / Poincaré–Hopf Theorem on `Genus4.Surf` (`deg_chern_tangentCocycle_genus4`,
Bean `qou-bvxd` 4d):**
For every `n ≥ 1`, the colimit degree `(kummerSurfaceData_genus4 n).deg` of the Čech first Chern
class of `tangentCocycle4` equals `-6 = χ(Surf)`. -/
theorem deg_chern_tangentCocycle_genus4 (n : ℕ) [NeZero n] :
    (kummerSurfaceData_genus4 n).deg
        (cechClass (Cov := IsOpenCover (X := Surf)) cover4 cover4_isOpenCover
          (chernCocycle tangentCocycle4 tangentRealLift4 isRealLift_tangent4)) = -6 := by
  change Multiplicative.toAdd
      (genus4Equiv
        (cechClass (Cov := IsOpenCover (X := Surf)) cover4 cover4_isOpenCover
          (chernCocycle tangentCocycle4 tangentRealLift4 isRealLift_tangent4))) = -6
  rw [genus4Equiv_cechClass]
  change Multiplicative.toAdd
      (degS (chernClass tangentCocycle4 tangentRealLift4 isRealLift_tangent4)) = -6
  rw [degS_chernClass_tangent4]
  rfl

/-- **Unconditional Kummer Class Criterion on `Genus4.Surf` (discharging `hχ` of `CechGenus4Good`):**
the `μₙ`-Kummer obstruction class of `tangentCocycle4` in `Ȟ²(Surf; C(-, μₙ))` is trivial if and
only if `n ∣ 6`. -/
theorem genus4_tangent_kummer_trivial_iff (n : ℕ) [NeZero n] :
    (kummerExtension n Surf).cechObstruction cover4 cover4_isOpenCover tangentCocycle4
        (localRoot n tangentRealLift4)
        (localRoot_lift n tangentCocycle4 tangentRealLift4 isRealLift_tangent4) =
      cechClass cover4 cover4_isOpenCover TwoCocycle.one ↔ n ∣ 6 :=
  genus4_kummer_trivial_iff n cover4 cover4_isOpenCover tangentCocycle4 tangentRealLift4
    isRealLift_tangent4 (deg_chern_tangentCocycle_genus4 n)

/-- **Unconditional `n`-th Root Existence Criterion on `Genus4.Surf` (`genus4_tangent_nthRoot_exists_iff`,
Bean `qou-bvxd` 4d):**
`tangentCocycle4` admits an `n`-th root `U(1)` 1-cocycle on an open refinement of `cover4` if and
only if `(n : ℤ) ∣ 6` (`n ∈ {1, 2, 3, 6}`). -/
theorem genus4_tangent_nthRoot_exists_iff (n : ℕ) [NeZero n] :
    (∃ (𝒲 : Cover.{0} (⊤ : Opens Surf)) (_ : IsOpenCover 𝒲) (ρ : 𝒲.Refines cover4)
        (η : PresheafOfGroups.OneCocycle (contPresheaf Surf Circle) 𝒲.obj),
        ∀ (j j' : 𝒲.ι) ⦃T : Opens Surf⦄ (a : T ⟶ 𝒲.obj j) (b : T ⟶ 𝒲.obj j'),
          η.ev j j' a b ^ n = (pullOneCocycle cover4.obj ρ.r ρ.f tangentCocycle4).ev j j' a b) ↔
      (n : ℤ) ∣ 6 := by
  have h := exists_nthRoot_on_refinement_iff (D := kummerSurfaceData_genus4 n) n cover4
    cover4_isOpenCover tangentCocycle4 tangentRealLift4 isRealLift_tangent4
    isCoverDirected_isOpenCover (-6) (deg_chern_tangentCocycle_genus4 n)
  rwa [dvd_neg] at h

/-- **Spin Structure (`n = 2`) Existence Corollary on `Genus4.Surf`:**
because `(2 : ℤ) ∣ 6`, `tangentCocycle4` unconditionally admits a square-root `U(1)` 1-cocycle on
an open refinement of `cover4`. -/
theorem genus4_tangent_spin_sqrt_exists :
    ∃ (𝒲 : Cover.{0} (⊤ : Opens Surf)) (_ : IsOpenCover 𝒲) (ρ : 𝒲.Refines cover4)
      (η : PresheafOfGroups.OneCocycle (contPresheaf Surf Circle) 𝒲.obj),
      ∀ (j j' : 𝒲.ι) ⦃T : Opens Surf⦄ (a : T ⟶ 𝒲.obj j) (b : T ⟶ 𝒲.obj j'),
        η.ev j j' a b ^ 2 = (pullOneCocycle cover4.obj ρ.r ρ.f tangentCocycle4).ev j j' a b :=
  (genus4_tangent_nthRoot_exists_iff 2).mpr ⟨3, by norm_num⟩

end QOU.CentralExtension.Cech.Genus4

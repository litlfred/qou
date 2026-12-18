import Mathlib.Tactic
import QOU.BringsSurface.BringLiftedTriangulation

/-!
# Two glued q-balls: monotone transfer, loop count, patch vertices, exact curve, budgets

Follow-ups to bean `qou-g2ph` (item (d), owner's knot-convolution analysis). Pure mathematics;
the physical reading is speculative and stays out of this file.

1. **Rayleigh monotonicity in the shared vertex set** (`cond_mono`). On any finite graph with
   non-negative conductances, the Dirichlet conductance from an apex `A` to a grounded set `S`,
   `C(S) = inf { Σ_e w_e (φ a − φ b)² : φ A = 1, φ = 0 on S }`, grows with `S`: a potential
   grounded on more vertices is grounded on fewer. (That `C(S)` is the electrical conductance is
   the Dirichlet principle, standard and not proved here.) Gluing two identical balls by the
   identity grounds the shared vertices at the midpoint, so the centre-to-centre resistance
   `2 / C(S)` falls as the shared vertex set grows.
2. **Cross-ball loops** (`cross_betti`). Joining two connected graphs by `m` new edges raises the
   cycle rank `E − V + c` by `m − 1`.
3. **Vertices of a disk patch** (`disk_patch_vertices`). A triangulated disk with `m` triangles,
   `b` boundary edges and `i` interior vertices has `m + 2 − i` vertices. So the shared vertex set,
   which the Kirchhoff transfer sees, is not a function of the facet count `m`, which the Pachner
   moves see (`QOU.QTetrahedron.PachnerCounts`).
4. **The exact curve on the coned icosahedron** (`ico_strip2`, `ico_star5`, `ico_all`). Integer
   Kirchhoff certificates with the patch grounded: a 2-facet strip gives `100/413`, the 5 facets at
   a vertex give `19/92`, the whole surface gives `1/6` (and `60/217` for one facet,
   `QOU.QTetrahedron.ConedBall`). The values decrease, as item 1 requires.
5. **Compensation budget** (`budget`). An edge in `d` cells gives up `d w_j / 4` at level `j`.
   With `w_j = α r^j`, `0 ≤ r < 1` and `d α r < 4 (1 − r) g`, every partial total stays below `g`,
   so the conductance stays positive at every level.
6. **Disphenoid metric window** (`disphenoid_volume_pos_iff`). For edge lengths `(1, q, q²)` on
   opposite pairs and `q > 1`, the factored Cayley–Menger expression
   `(1 + q² − q⁴)(1 − q² + q⁴)(q⁴ + q² − 1)` is positive iff `q⁴ < q² + 1` (`q < √φ`).
7. **Photon crossing signs** (`crossing_signs`). With `λ₀ = q⁻⁴`, `λ₂ = −q⁻²`, `λ₄ = q²`:
   `λ_c² = θ_c / θ₂²` for `θ_c = q^{c(c+2)/2}`, and `λ₂` is negative in odd powers and positive in
   even ones.
-/

namespace QOU.Brings.GluedBall

/-! ## 1. Rayleigh monotonicity -/

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- Dirichlet energy. -/
def energy (w : V → V → ℝ) (φ : V → ℝ) : ℝ := ∑ a, ∑ b, w a b * (φ a - φ b) ^ 2

/-- Potentials with the apex at `1` and the grounded set at `0`. -/
def feasible (A : V) (S : Set V) : Set (V → ℝ) := {φ | φ A = 1 ∧ ∀ v ∈ S, φ v = 0}

/-- The Dirichlet conductance from `A` to `S`. -/
noncomputable def cond (w : V → V → ℝ) (A : V) (S : Set V) : ℝ :=
  sInf (energy w '' feasible A S)

theorem energy_nonneg (w : V → V → ℝ) (hw : ∀ a b, 0 ≤ w a b) (φ : V → ℝ) :
    0 ≤ energy w φ :=
  Finset.sum_nonneg fun a _ => Finset.sum_nonneg fun b _ => mul_nonneg (hw a b) (sq_nonneg _)

/-- **Grounding more vertices raises the conductance.** -/
theorem cond_mono (w : V → V → ℝ) (hw : ∀ a b, 0 ≤ w a b) (A : V) {S S' : Set V}
    (hSS : S ⊆ S') (hA : A ∉ S') : cond w A S ≤ cond w A S' := by
  apply csInf_le_csInf
  · exact ⟨0, by rintro _ ⟨φ, -, rfl⟩; exact energy_nonneg w hw φ⟩
  · refine ⟨_, ⟨fun v => if v = A then 1 else 0, ?_, rfl⟩⟩
    refine ⟨by simp, fun v hv => ?_⟩
    have : v ≠ A := fun h => hA (h ▸ hv)
    simp [this]
  · rintro _ ⟨φ, ⟨h1, h2⟩, rfl⟩
    exact ⟨φ, ⟨h1, fun v hv => h2 v (hSS hv)⟩, rfl⟩

/-! ## 2–3. Counting -/

/-- **Joining two connected graphs by `m` edges adds `m − 1` independent cycles.** -/
theorem cross_betti (E₁ V₁ E₂ V₂ m : ℤ) :
    ((E₁ + E₂ + m) - (V₁ + V₂) + 1) - ((E₁ - V₁ + 1) + (E₂ - V₂ + 1)) = m - 1 := by ring

/-- **A triangulated disk with `m` triangles and `i` interior vertices has `m + 2 − i` vertices.**
Hypotheses: `3m = 2 E_int + b` (each triangle has 3 edges), `V − E + m = 1` (Euler),
`E = E_int + b`, and `V = b + i` (the boundary is one cycle of `b` vertices). -/
theorem disk_patch_vertices (m b i Eint E Vx : ℤ) (h3 : 3 * m = 2 * Eint + b)
    (heul : Vx - E + m = 1) (hE : E = Eint + b) (hV : Vx = b + i) : Vx = m + 2 - i := by
  linarith

/-! ## 4. The exact curve on the coned icosahedron -/

open QOU.Brings.LiftedTriangulation in
/-- The 42 edges of the coned icosahedron: 30 rim edges and 12 spokes to the apex `12`. -/
def conedIcoEdges : List (ℕ × ℕ) :=
  ((icoFaces.flatMap fun t => (List.range 3).map (dedge t)).filter fun e => e.1 < e.2).eraseDups ++
    (List.range 12).map fun v => (v, 12)

/-- Net current leaving `v` for integer potentials `φ`. -/
def flow (φ : List ℤ) (v : ℕ) : ℤ :=
  (conedIcoEdges.filter fun e => e.1 = v || e.2 = v).foldl
    (fun s e => s + (φ.getD v 0 - φ.getD (if e.1 = v then e.2 else e.1) 0)) 0

/-- `φ` is a Kirchhoff solution with `G` grounded and current `φ(apex)·…` normalised by `D`:
current `D` enters at the apex and no current is lost elsewhere off `G`. -/
def isCert (φ : List ℤ) (G : List ℕ) (D : ℤ) : Bool :=
  flow φ 12 == D && G.all (fun v => φ.getD v 1 == 0) &&
    ((List.range 12).filter fun v => !G.contains v).all fun v => flow φ v == 0

theorem conedIco_edges : conedIcoEdges.length = 42 := by decide +kernel

/-- **Two facets `(0,2,1), (0,1,7)`: `R = 2·100/826 = 100/413`.** -/
theorem ico_strip2 :
    isCert [0, 0, 0, 41, 49, 41, 41, 0, 41, 56, 56, 49, 100] [0, 1, 2, 7] 826 = true := by
  decide +kernel

/-- **The 5 facets at vertex `0`: `R = 2·19/184 = 19/92`.** -/
theorem ico_star5 :
    isCert [0, 0, 0, 7, 7, 0, 0, 0, 7, 9, 7, 7, 19] [0, 1, 2, 5, 6, 7] 184 = true := by
  decide +kernel

/-- **The whole surface: `R = 2·1/12 = 1/6`.** -/
theorem ico_all :
    isCert [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1] (List.range 12) 12 = true := by
  decide +kernel

theorem ico_curve_decreasing :
    (100 : ℚ) / 413 < 60 / 217 ∧ (19 : ℚ) / 92 < 100 / 413 ∧ (1 : ℚ) / 6 < 19 / 92 := by
  norm_num

/-! ## 5. Compensation budget -/

/-- **Geometric spoke weights keep every edge positive.** -/
theorem budget (d α r g : ℝ) (hd : 0 ≤ d) (hα : 0 ≤ α) (hr0 : 0 ≤ r) (hr1 : r < 1)
    (hb : d * α * r < 4 * (1 - r) * g) (n : ℕ) :
    ∑ j ∈ Finset.range n, d / 4 * (α * r ^ (j + 1)) < g := by
  have h1 : 0 < 1 - r := by linarith
  have hgeom : ∑ j ∈ Finset.range n, r ^ (j + 1) ≤ r / (1 - r) := by
    have : ∑ j ∈ Finset.range n, r ^ (j + 1) = r * ∑ j ∈ Finset.range n, r ^ j := by
      rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by ring
    rw [this, geom_sum_eq (ne_of_lt hr1), le_div_iff₀ h1]
    have : 0 ≤ r ^ n := pow_nonneg hr0 n
    have h2 : (r ^ n - 1) / (r - 1) * (1 - r) = 1 - r ^ n := by
      have e := mul_inv_cancel₀ (show r - 1 ≠ 0 by linarith)
      linear_combination (1 - r ^ n) * e
    rw [mul_assoc, h2]; nlinarith
  have hc : 0 ≤ d / 4 * α := by positivity
  calc ∑ j ∈ Finset.range n, d / 4 * (α * r ^ (j + 1))
      = d / 4 * α * ∑ j ∈ Finset.range n, r ^ (j + 1) := by
        rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by ring
    _ ≤ d / 4 * α * (r / (1 - r)) := mul_le_mul_of_nonneg_left hgeom hc
    _ < g := by
        rw [show d / 4 * α * (r / (1 - r)) = d * α * r / (4 * (1 - r)) by
          rw [mul_comm 4 (1 - r), ← div_div]; ring]
        rw [div_lt_iff₀ (by positivity)]; linarith

/-! ## 6. Disphenoid metric window -/

/-- **The `(1, q, q²)` disphenoid has positive volume factor iff `q⁴ < q² + 1`.** -/
theorem disphenoid_volume_pos_iff (q : ℝ) (hq : 1 < q) :
    0 < (1 + q ^ 2 - q ^ 4) * (1 - q ^ 2 + q ^ 4) * (q ^ 4 + q ^ 2 - 1) ↔ q ^ 4 < q ^ 2 + 1 := by
  have hq2 : 1 < q ^ 2 := by nlinarith
  have hb : 0 < 1 - q ^ 2 + q ^ 4 := by nlinarith
  have hc : 0 < q ^ 4 + q ^ 2 - 1 := by nlinarith
  have hbc : 0 < (1 - q ^ 2 + q ^ 4) * (q ^ 4 + q ^ 2 - 1) := mul_pos hb hc
  constructor
  · intro h
    by_contra hn
    have : 1 + q ^ 2 - q ^ 4 ≤ 0 := by linarith
    have : (1 + q ^ 2 - q ^ 4) * (1 - q ^ 2 + q ^ 4) * (q ^ 4 + q ^ 2 - 1) ≤ 0 := by
      rw [mul_assoc]; exact mul_nonpos_of_nonpos_of_nonneg this hbc.le
    linarith
  · intro h
    rw [mul_assoc]; exact mul_pos (by linarith) hbc

/-! ## 7. Photon crossing signs -/

/-- **Crossing eigenvalues square to the twist ratios; `λ₂` alternates in sign.** -/
theorem crossing_signs (q : ℝ) (hq : 0 < q) (n : ℕ) :
    (q⁻¹ ^ 4) ^ 2 * (q ^ 4) ^ 2 = 1 ∧
    (-(q⁻¹ ^ 2)) ^ 2 * (q ^ 4) ^ 2 = q ^ 4 ∧
    (q ^ 2) ^ 2 * (q ^ 4) ^ 2 = q ^ 12 ∧
    (-(q⁻¹ ^ 2)) ^ (2 * n + 1) < 0 ∧ 0 < (-(q⁻¹ ^ 2)) ^ (2 * n) := by
  have hq0 : q ≠ 0 := hq.ne'
  have e := inv_mul_cancel₀ hq0
  refine ⟨?_, ?_, by ring, ?_, ?_⟩
  · rw [← mul_pow, ← mul_pow, e, one_pow, one_pow]
  · linear_combination
      (q ^ 4 * (q⁻¹ * q) ^ 3 + q ^ 4 * (q⁻¹ * q) ^ 2 + q ^ 4 * (q⁻¹ * q) + q ^ 4) * e
  · rw [pow_succ, pow_mul, neg_sq]
    exact mul_neg_of_pos_of_neg (by positivity) (by simp; positivity)
  · rw [pow_mul, neg_sq]; positivity

end QOU.Brings.GluedBall

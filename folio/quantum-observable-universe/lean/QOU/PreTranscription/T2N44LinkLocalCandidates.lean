import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# N44: which natural structures force equal tetrahedral/octahedral edge factors?

Research file (sibling `n44-linklocal`, 2026-12-18). The corpus class
`QOU.Nuclear.EdgeLinkArcFactor.EdgeLinkLocal` (no instance) is restated verbatim in §0, since
the QOU oleans are not built in this environment.

* §1 Ribbon/twist on the link circle (candidate a): per-arc twists form a 1-cochain on the
  4-cycle; sliding twist between arcs is a coboundary. Any tetrahedral/octahedral split with the
  same closed total is a coboundary away from the uniform one (`split_is_coboundary`), the closed
  value is gauge invariant (`closed_gauge_invariant`) and any two cochains with the same total are
  cohomologous (`cohomologous_of_sum_eq`). The ribbon structure fixes the total, not the split.
* §2 Lattice geometry of an FCC edge link (candidates b/c): the four link vertices, the arc types
  by inner product (tetrahedral arcs `1`, octahedral arcs `0`), the four half-planes lying in two
  planes (`half_planes_two_planes`). Dot-preserving maps keep arc types (`isometry_keeps_type`);
  isometric invariance alone does not force equal factors (`isometric_invariance_insufficient`).
  But the `ℤ`-linear involution `σ` of the lattice (D₃ coordinates) fixes the edge, permutes its
  link vertices and exchanges tetrahedral and octahedral arcs (`sigma_*`); it is not an isometry
  (`sigma_not_isometry`). With the isometric swap `τ` it generates the link rotation
  (`tau_comp_sigma_eq_rot`), so invariance under the lattice-linear link stabiliser gives an
  `EdgeLinkLocal` instance (`edgeLinkLocal_of_lattice`).
* §3 Half-twist quantisation (candidate a, refined): per-cell factors that are whole powers of
  the half-twist `q_half⁻¹`, each strictly lowering, with closed/open ratio `q⁻² = q_half⁻⁴`, are
  forced to one half-twist each (`half_twist_split_forced`, ordered ring); full-twist units admit
  no strictly lowering split (`full_twist_no_strict_split`); third-twist units admit two unequal
  splits (`third_twist_rivals`).
* §4 Chamber counts per (cell, edge) (candidate c).

Ring-first (`CommRing`; ordered ring only in §3), no `sorry`, no measured value.
-/

namespace QOU.PreTranscription.T2N44LinkLocalCandidates

open Finset

/-! ## §0 Corpus class, restated verbatim from `QOU/Nuclear/EdgeLinkArcFactor.lean` -/

/-- Rotation of the 4-cycle of arcs around an edge. -/
def rot (i : Fin 4) : Fin 4 := i + 1

/-- Corpus `EdgeLinkLocal` (restated). -/
class EdgeLinkLocal {K : Type*} [CommRing K] (L : Finset (Fin 4) → K) (a : K) (x : Fin 4 → K) :
    Prop where
  additive : ∀ S, L S = a + ∑ i ∈ S, x i
  rotation_invariant : ∀ S, L (S.map ⟨rot, by unfold rot; decide⟩) = L S

/-! ## §1 Twist cochains on the link circle: only the total is gauge invariant -/

section Gauge

variable {K : Type*} [CommRing K]

/-- Coboundary of a 0-cochain `f` on the four link vertices (vertex `i` sits between arcs
`i - 1` and `i`): sliding a twist `f i` across vertex `i`. -/
def cobdry (f : Fin 4 → K) (i : Fin 4) : K := f (rot i) - f i

theorem cobdry_sum_zero (f : Fin 4 → K) : ∑ i, cobdry f i = 0 := by
  simp only [Fin.sum_univ_four, cobdry, rot]
  have h0 : (0 : Fin 4) + 1 = 1 := by decide
  have h1 : (1 : Fin 4) + 1 = 2 := by decide
  have h2 : (2 : Fin 4) + 1 = 3 := by decide
  have h3 : (3 : Fin 4) + 1 = 0 := by decide
  rw [h0, h1, h2, h3]; ring

/-- The closed (all-arcs) share is unchanged by sliding twists. -/
theorem closed_gauge_invariant (a : K) (x f : Fin 4 → K) :
    a + ∑ i, (x i + cobdry f i) = a + ∑ i, x i := by
  rw [Finset.sum_add_distrib, cobdry_sum_zero, add_zero]

/-- **Any two twist cochains with the same closed total are cohomologous.** -/
theorem cohomologous_of_sum_eq (x x' : Fin 4 → K) (h : ∑ i, x i = ∑ i, x' i) :
    ∃ f : Fin 4 → K, ∀ i, x' i = x i + cobdry f i := by
  refine ⟨![0, x' 0 - x 0, x' 0 - x 0 + (x' 1 - x 1), x' 0 - x 0 + (x' 1 - x 1) + (x' 2 - x 2)],
    ?_⟩
  simp only [Fin.sum_univ_four] at h
  intro i
  fin_cases i <;> simp [cobdry, rot]
  linear_combination -h

/-- **A tetrahedral/octahedral split is pure gauge.** Arcs `0, 2` (tetrahedra) carrying
`u + d` and arcs `1, 3` (octahedra) carrying `u - d` differ from the uniform cochain `u` by the
coboundary of `![0, d, 0, d]`. So no structure that sees only the twist class of the closed link
can fix `d`. -/
theorem split_is_coboundary (u d : K) :
    ∀ i : Fin 4, ![u + d, u - d, u + d, u - d] i = u + cobdry ![0, d, 0, d] i := by
  intro i
  fin_cases i <;> simp [cobdry, rot] <;> ring

/-- But the partial (one-arc) share moves under the gauge: the split is visible exactly on the
open classes `k < 4`. -/
theorem single_arc_not_gauge_invariant (a u d : K) :
    (a + (u + cobdry ![0, d, 0, d] 0)) - (a + u) = d := by
  simp [cobdry, rot]

end Gauge

/-! ## §2 Lattice geometry of one FCC edge and its link -/

/-- D₃ (FCC) lattice coordinates `n ↦ n₁ b₁ + n₂ b₂ + n₃ b₃`, `b₁ = (1,1,0)`, `b₂ = (1,0,1)`,
`b₃ = (0,1,1)`. -/
abbrev P := ℤ × ℤ × ℤ

/-- Cartesian coordinates of a D₃ point. -/
def cart (n : P) : P := (n.1 + n.2.1, n.1 + n.2.2, n.2.1 + n.2.2)

/-- Euclidean inner product of the Cartesian images. -/
def dot (m n : P) : ℤ :=
  (cart m).1 * (cart n).1 + (cart m).2.1 * (cart n).2.1 + (cart m).2.2 * (cart n).2.2

/-- The edge `e = b₁ = (1,1,0)`. -/
def e : P := (1, 0, 0)

/-- The four link vertices in cyclic order: `(1,0,1), (0,1,1), (0,1,-1), (1,0,-1)`. -/
def vtx : Fin 4 → P := ![(0, 1, 0), (0, 0, 1), (1, -1, 0), (1, 0, -1)]

theorem vtx_cart :
    cart (vtx 0) = (1, 0, 1) ∧ cart (vtx 1) = (0, 1, 1) ∧ cart (vtx 2) = (0, 1, -1) ∧
      cart (vtx 3) = (1, 0, -1) := by decide

/-- Each link vertex is a nearest neighbour (norm 2) of both ends of `e` (`dot = 1` with `e`). -/
theorem vtx_common_neighbour (i : Fin 4) : dot (vtx i) (vtx i) = 2 ∧ dot (vtx i) e = 1 := by
  fin_cases i <;> decide

/-- **Arc types.** Consecutive link vertices across a tetrahedral arc are nearest neighbours
(`dot = 1`: the four points span a regular tetrahedron); across an octahedral arc they are
opposite vertices of the octahedron (`dot = 0`, distance 2). -/
theorem arc_dot :
    dot (vtx 0) (vtx 1) = 1 ∧ dot (vtx 1) (vtx 2) = 0 ∧ dot (vtx 2) (vtx 3) = 1 ∧
      dot (vtx 3) (vtx 0) = 0 := by decide

/-- Cartesian cross product. -/
def cross (u v : P) : P :=
  (u.2.1 * v.2.2 - u.2.2 * v.2.1, u.2.2 * v.1 - u.1 * v.2.2, u.1 * v.2.1 - u.2.1 * v.1)

/-- **The four half-planes around `e` lie in two planes.** The triangles `(e, v₀)` and `(e, v₂)`
are coplanar (opposite half-planes), and so are `(e, v₁)`, `(e, v₃)`. The tetrahedra fill one
pair of vertical angles and the octahedra the complementary pair. -/
theorem half_planes_two_planes :
    cross (cart e) (cart (vtx 0)) = (1, -1, -1) ∧ cross (cart e) (cart (vtx 2)) = (-1, 1, 1) ∧
      cross (cart e) (cart (vtx 1)) = (1, -1, 1) ∧ cross (cart e) (cart (vtx 3)) = (-1, 1, -1) := by
  decide

/-- **Isometries keep arc types.** Any vertex map preserving inner products sends a pair at
`dot 1` to a pair at `dot 1`, so it never sends a tetrahedral arc to an octahedral one. -/
theorem isometry_keeps_type (φ : Fin 4 → Fin 4)
    (hφ : ∀ i j, dot (vtx (φ i)) (vtx (φ j)) = dot (vtx i) (vtx j)) :
    dot (vtx (φ 0)) (vtx (φ 1)) = 1 ∧ dot (vtx (φ 1)) (vtx (φ 2)) = 0 := by
  rw [hφ, hφ]; exact ⟨arc_dot.1, arc_dot.2.1⟩

/-- The lattice involution `σ` (D₃ coordinates): `b₁ ↦ b₁`, `b₂ ↦ b₂`, `b₃ ↦ b₁ - b₃`. -/
def σ (n : P) : P := (n.1 + n.2.2, n.2.1, -n.2.2)

/-- The isometric swap `τ` of Cartesian `x, y` (`b₂ ↔ b₃`). -/
def τ (n : P) : P := (n.1, n.2.2, n.2.1)

theorem sigma_involutive (n : P) : σ (σ n) = n := by
  obtain ⟨a, b, c⟩ := n; simp [σ]

theorem sigma_additive (m n : P) : σ (m + n) = σ m + σ n := by
  obtain ⟨a, b, c⟩ := m; obtain ⟨a', b', c'⟩ := n
  simp only [σ, Prod.mk_add_mk, Prod.mk.injEq]; refine ⟨?_, trivial, ?_⟩ <;> ring

/-- `σ` fixes the edge and acts on the link vertices as `v₀ ↦ v₀, v₁ ↦ v₃, v₂ ↦ v₂, v₃ ↦ v₁`. -/
theorem sigma_link :
    σ e = e ∧ σ (vtx 0) = vtx 0 ∧ σ (vtx 1) = vtx 3 ∧ σ (vtx 2) = vtx 2 ∧ σ (vtx 3) = vtx 1 := by
  decide

/-- `σ` sends the tetrahedral arc `{v₀, v₁}` to the octahedral arc `{v₀, v₃}`, and the
octahedral arc `{v₁, v₂}` to the tetrahedral arc `{v₃, v₂}`. -/
theorem sigma_exchanges_types :
    dot (σ (vtx 0)) (σ (vtx 1)) = 0 ∧ dot (σ (vtx 1)) (σ (vtx 2)) = 1 := by decide

/-- `σ` is not an isometry. -/
theorem sigma_not_isometry : dot (σ (vtx 0)) (σ (vtx 1)) ≠ dot (vtx 0) (vtx 1) := by decide

theorem tau_link :
    τ e = e ∧ τ (vtx 0) = vtx 1 ∧ τ (vtx 1) = vtx 0 ∧ τ (vtx 2) = vtx 3 ∧ τ (vtx 3) = vtx 2 := by
  decide

theorem tau_isometry (m n : P) : dot (τ m) (τ n) = dot m n := by
  obtain ⟨a, b, c⟩ := m; obtain ⟨a', b', c'⟩ := n
  simp only [dot, cart, τ]; ring

/-- Induced action on arcs (arc `i` = `{vᵢ, vᵢ₊₁}`): `σ` sends arc `i` to arc `3 - i`, `τ` to `-i`. -/
def σa (i : Fin 4) : Fin 4 := 3 - i
def τa (i : Fin 4) : Fin 4 := -i

def σaEmb : Fin 4 ↪ Fin 4 := ⟨σa, by unfold σa; decide⟩
def τaEmb : Fin 4 ↪ Fin 4 := ⟨τa, by unfold τa; decide⟩
def rotEmb : Fin 4 ↪ Fin 4 := ⟨rot, by unfold rot; decide⟩

/-- The vertex permutations of `σ`, `τ`. -/
def σv : Fin 4 → Fin 4 := ![0, 3, 2, 1]
def τv : Fin 4 → Fin 4 := ![1, 0, 3, 2]

theorem sigma_vtx (i : Fin 4) : σ (vtx i) = vtx (σv i) := by fin_cases i <;> decide
theorem tau_vtx (i : Fin 4) : τ (vtx i) = vtx (τv i) := by fin_cases i <;> decide

/-- The arc actions are induced by the vertex actions. -/
theorem sigma_arc (i : Fin 4) :
    ({σv i, σv (i + 1)} : Finset (Fin 4)) = {σa i, σa i + 1} := by fin_cases i <;> decide
theorem tau_arc (i : Fin 4) :
    ({τv i, τv (i + 1)} : Finset (Fin 4)) = {τa i, τa i + 1} := by fin_cases i <;> decide

/-- `σ` exchanges even (tetrahedral) and odd (octahedral) arcs; `τ` keeps parity. -/
theorem sigma_arc_parity : σa 0 = 3 ∧ σa 1 = 2 ∧ σa 2 = 1 ∧ σa 3 = 0 := by decide
theorem tau_arc_parity : τa 0 = 0 ∧ τa 1 = 3 ∧ τa 2 = 2 ∧ τa 3 = 1 := by decide

/-- **The link rotation is `τ ∘ σ`.** -/
theorem tau_comp_sigma_eq_rot : σaEmb.trans τaEmb = rotEmb := by
  ext i; fin_cases i <;> decide

section Invariance

variable {K : Type*} [CommRing K]

/-- **Lattice link invariance (hypothesis class, no instance).** The share of an arc pattern is
unchanged under the arc actions of `σ` and `τ`, i.e. under the `ℤ`-linear stabiliser of the
edge and its link vertex set (not only its isometries). -/
class LatticeLinkInvariant (L : Finset (Fin 4) → K) : Prop where
  sigma_inv : ∀ S, L (S.map σaEmb) = L S
  tau_inv : ∀ S, L (S.map τaEmb) = L S

/-- **Lattice invariance gives the corpus `EdgeLinkLocal`.** -/
theorem edgeLinkLocal_of_lattice {L : Finset (Fin 4) → K} {a : K} {x : Fin 4 → K}
    (hadd : ∀ S, L S = a + ∑ i ∈ S, x i) (hL : LatticeLinkInvariant L) :
    EdgeLinkLocal L a x := by
  refine ⟨hadd, fun S => ?_⟩
  have h : S.map ⟨rot, by unfold rot; decide⟩ = (S.map σaEmb).map τaEmb := by
    rw [Finset.map_map, tau_comp_sigma_eq_rot]; rfl
  rw [h, hL.tau_inv, hL.sigma_inv]

/-- With the class, the tetrahedral and octahedral factors agree (via the corpus' `arcs_equal`
argument, here directly from `σ`). -/
theorem tet_eq_oct_of_lattice {L : Finset (Fin 4) → K} {a : K} {x : Fin 4 → K}
    (hadd : ∀ S, L S = a + ∑ i ∈ S, x i) (hL : LatticeLinkInvariant L) : x 0 = x 3 := by
  have h := hL.sigma_inv {0}
  rw [hadd, hadd] at h
  have h3 : σa 0 = 3 := by decide
  simp only [Finset.map_singleton, sum_singleton] at h
  simp only [σaEmb, Function.Embedding.coeFn_mk, h3] at h
  linear_combination -h

end Invariance

/-- The isometric half-turn about the bisector (`v_i ↦ v_{i+2}`, Cartesian `(x,y,z) ↦ (y,x,-z)`),
on arcs `i ↦ i + 2`. -/
def halfEmb : Fin 4 ↪ Fin 4 := ⟨fun i => i + 2, by decide⟩

/-- **Isometric invariance is not enough.** The additive share with factor `1` on tetrahedral
and `0` on octahedral arcs is invariant under `τ` and the half-turn (the isometries of the
link), yet the two factors differ. -/
theorem isometric_invariance_insufficient :
    let x : Fin 4 → ℤ := ![1, 0, 1, 0]
    let L : Finset (Fin 4) → ℤ := fun S => ∑ i ∈ S, x i
    (∀ S, L (S.map τaEmb) = L S) ∧ (∀ S, L (S.map halfEmb) = L S) ∧ x 0 ≠ x 1 := by
  decide

/-! ## §3 Half-twist quantisation -/

/-- **Split forced by half-twist quantisation.** In an ordered commutative ring with
`q_half > 1`, let the tetrahedral and octahedral cell factors be whole negative powers of the
half-twist (`w_T q_half^m = 1`, `w_O q_half^n = 1`), each strictly lowering (`w < 1`), and let
two of each close the link with ratio `q⁻² = q_half⁻⁴` (`w_T² w_O² q_half⁴ = 1`). Then
`m = n = 1`: one half-twist per cell. -/
theorem half_twist_split_forced {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {h wT wO : K} {m n : ℕ} (h1 : 1 < h) (hT : wT * h ^ m = 1) (hO : wO * h ^ n = 1)
    (hTlt : wT < 1) (hOlt : wO < 1) (hclose : wT ^ 2 * wO ^ 2 * h ^ 4 = 1) :
    m = 1 ∧ n = 1 := by
  have hpow : h ^ (2 * m + 2 * n) = h ^ 4 := by
    have e1 : h ^ (2 * m + 2 * n) = h ^ (2 * m + 2 * n) * (wT ^ 2 * wO ^ 2 * h ^ 4) := by
      rw [hclose, mul_one]
    rw [e1]
    calc h ^ (2 * m + 2 * n) * (wT ^ 2 * wO ^ 2 * h ^ 4)
        = (wT * h ^ m) ^ 2 * (wO * h ^ n) ^ 2 * h ^ 4 := by ring
      _ = h ^ 4 := by rw [hT, hO]; ring
  have hexp : 2 * m + 2 * n = 4 := by
    rcases lt_trichotomy (2 * m + 2 * n) 4 with hl | he | hg
    · exact absurd hpow (ne_of_lt (pow_lt_pow_right₀ h1 hl))
    · exact he
    · exact absurd hpow (ne_of_gt (pow_lt_pow_right₀ h1 hg))
  have hm : m ≠ 0 := by
    rintro rfl; rw [pow_zero, mul_one] at hT; rw [hT] at hTlt; exact lt_irrefl _ hTlt
  have hn : n ≠ 0 := by
    rintro rfl; rw [pow_zero, mul_one] at hO; rw [hO] at hOlt; exact lt_irrefl _ hOlt
  omega

/-- Exponent form, quantum `q^(1/N)`: per-cell exponents `m, n ≥ 1` with `2m + 2n = 2N`.
At `N = 2` (half-twists) the split is forced equal. -/
theorem half_twist_exponents (m n : ℕ) (h : 2 * m + 2 * n = 2 * 2) (hm : 1 ≤ m) (hn : 1 ≤ n) :
    m = 1 ∧ n = 1 := by omega

/-- At `N = 1` (full twists) no strictly lowering split exists. -/
theorem full_twist_no_strict_split (m n : ℕ) (h : 2 * m + 2 * n = 2 * 1) : m = 0 ∨ n = 0 := by
  omega

/-- At `N = 3` (third-twists) two unequal strictly lowering splits exist, `(1,2)` and `(2,1)`;
`(m, n) = (2, 1)` is the split proportional to the Ã₃ chamber counts `4 : 2` of §4. -/
theorem third_twist_rivals :
    (2 * 1 + 2 * 2 = 2 * 3 ∧ 1 ≠ 2) ∧ ∀ m n : ℕ, 2 * m + 2 * n = 2 * 3 → 1 ≤ m → 1 ≤ n →
      (m = 1 ∧ n = 2) ∨ (m = 2 ∧ n = 1) := by
  refine ⟨⟨by norm_num, by norm_num⟩, ?_⟩
  intro m n h hm hn; omega

/-! ## §4 Chamber counts per (cell, edge) -/

/-- Chambers of a cell divided evenly over its edges (site group transitive on them):
tetrahedron `T_d` (24) over 6 edges, octahedron `O_h` (48) over 12 edges, both `4` (every edge of
a polyhedron lies in 4 flags); with the Ã₃ stabiliser (order 24) of the octahedron, `2`. -/
theorem chamber_counts : 24 / 6 = 4 ∧ 48 / 12 = 4 ∧ 24 / 12 = 2 := by decide

end QOU.PreTranscription.T2N44LinkLocalCandidates

#print axioms QOU.PreTranscription.T2N44LinkLocalCandidates.cohomologous_of_sum_eq
#print axioms QOU.PreTranscription.T2N44LinkLocalCandidates.split_is_coboundary
#print axioms QOU.PreTranscription.T2N44LinkLocalCandidates.edgeLinkLocal_of_lattice
#print axioms QOU.PreTranscription.T2N44LinkLocalCandidates.tet_eq_oct_of_lattice
#print axioms QOU.PreTranscription.T2N44LinkLocalCandidates.isometric_invariance_insufficient
#print axioms QOU.PreTranscription.T2N44LinkLocalCandidates.sigma_exchanges_types
#print axioms QOU.PreTranscription.T2N44LinkLocalCandidates.half_planes_two_planes
#print axioms QOU.PreTranscription.T2N44LinkLocalCandidates.half_twist_split_forced
#print axioms QOU.PreTranscription.T2N44LinkLocalCandidates.third_twist_rivals

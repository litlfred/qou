import Mathlib.Algebra.Group.Commutator
import Mathlib.Algebra.Group.Commute.Defs
import Mathlib.Algebra.Group.Defs
import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Algebra.Ring.Units
import Mathlib.GroupTheory.Commutator.Basic
import Mathlib.Tactic.Group
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Shaped Tetrahedra, Jackson $q$-Schwarz–Christoffel Cusp Transport, and Simplicial Non-Abelian 2-Stokes

Unites four previously separate algebraic structures in the corpus strictly at
**Stage `T1`/`T2`** (`[Group G]` and `[CommRing R]` with unit group `Rˣ`;
`0 sorry`, `0` custom axioms, `0 [Field]`, `0 field_simp`, `0 ℝ/ℂ`,
`0 Matrix`, `0 ModuleCat`, `0 classical`):

1. **Simplicial Non-Abelian 2-Stokes & Bianchi Boundary Identity on $\Delta^3 = [v_0, v_1, v_2, v_3]$**
   (`tetrahedron_nonabelian_bianchi_stokes`, `flat_three_holonomy_iff_two_to_two_facet_exchange`):
   Over any (generally non-abelian) `[Group G]`, for arbitrary 1-connection edge
   parallel transports $g_{01}, g_{02}, g_{03}, g_{12}, g_{13}, g_{23} \in G$, the
   four basepointed triangular 2-facet boundary holonomies at $v_0$ (with
   $[v_1, v_2, v_3]$ whiskered back to $v_0$ along $g_{01}$) satisfy the exact
   non-abelian $2 \leftrightarrow 2$ facet-composition identity
   $$\mathrm{face}_{012} \cdot \mathrm{face}_{023}
     \;=\; \mathrm{face}_{123}^{(0)} \cdot \mathrm{face}_{013},
     \qquad
     \bigl(\mathrm{face}_{123}^{(0)}\bigr)^{-1} \cdot \mathrm{face}_{012}
       \cdot \mathrm{face}_{023} \cdot \mathrm{face}_{013}^{-1} \;=\; 1.$$
   For arbitrary non-abelian 2-connection surface holonomies
   $(\Sigma_{012}, \Sigma_{023}, \Sigma_{123}^{(0)}, \Sigma_{013}) \in G^4$
   (Yekutieli 2015; Baez–Schreiber 2007), the 3-curvature defect
   $\Omega(\Delta^3) := (\Sigma_{123}^{(0)})^{-1} \Sigma_{012} \Sigma_{023} \Sigma_{013}^{-1}$
   vanishes ($\Omega(\Delta^3) = 1$) if and only if
   $\Sigma_{012} \Sigma_{023} = \Sigma_{123}^{(0)} \Sigma_{013}$, discharging
   non-abelian surface Stokes combinatorially on every 3-simplex without `ℝ`
   manifolds.

2. **Unipotent $U_3(R)$ Steinberg–Stokes $2 \leftrightarrow 3$ Pentagon & Shaped Regge Cocycle**
   (`unipotent_stokes_two_to_three_pentagon`, `shaped_pachner_stokes_defect_eq_central_regge`,
   `klv_shaped_bipyramid_stokes_flat`):
   Over any `[CommRing R]`, `Unipotent3 R` encodes upper-unitriangular $3 \times 3$
   Stokes jump operators $(x, y, w)$ (`0 Matrix` imports) with elementary Stokes
   walls $E_{12}(x)$, $E_{23}(y)$, $E_{13}(w)$. The non-abelian $2 \leftrightarrow 3$
   bipyramid wall-crossing satisfies
   $$E_{12}(x) \star E_{23}(y) \;=\; E_{23}(y) \star E_{13}(x\,y) \star E_{12}(x)$$
   (Gaiotto–Moore–Neitzke 2013), while an axial Regge dihedral deficit $\delta \in R$
   shifting the interior flipped-edge weight to $x\,y + \delta$ produces the exact
   central 3-holonomy defect $E_{13}(-\delta)$, which vanishes if and only if
   $\delta = 0$ (satisfied identically on the Kashaev–Luo–Vartanov 2016 shaped
   $2 \leftrightarrow 3$ bipyramid).

3. **Thurston Cross-Ratio Shape Parameters $(z, z', z'') \longleftrightarrow$ Jackson
   $q$-Schwarz–Christoffel Cusp $q$-Difference Connection**
   (`thurston_shape_triple_prod_and_cycle`, `qsc_step_iff_third_cusp_form`,
   `qsc_cusp_specializations_and_facet_holonomy`):
   Over `[CommRing R]`, cleared Thurston shape triples $(z, z', z'') \in (R^\times)^3$
   with $(1 - z) z' = 1$ and $z z'' = z - 1$ satisfy $z z' z'' = -1$, exact
   $\mathbb{Z}/3\mathbb{Z}$ cyclic shift invariance $(z, z', z'') \mapsto (z', z'', z)$,
   and $z + (z')^{-1} = z' + (z'')^{-1} = z'' + z^{-1} = 1$. On the horosphere cusp
   triangle with $q$-exponent triple $(q_a, q_b, q_c) \in (R^\times)^3$ satisfying
   $q_a q_b q_c = q$, the cleared Jackson $q$-Schwarz–Christoffel 1st-order
   $q$-difference relation
   $$(1 - q\,t)\,W(q\,t) \;=\; q_a\,(1 - q_a q_b\,t)\,W(t)$$
   rewrites equivalently in third-cusp form
   $q_c (1 - q\,t)\,W(q\,t) = q_a (q_c - q\,t)\,W(t)$ with $q_c = q (q_a q_b)^{-1}$,
   specializes at $t = 0$, $t = (q_a q_b)^{-1}$, projective $\infty$, and $q = 1$,
   and induces flat cusp-facet holonomy $q_a \cdot q_b \cdot (q\,q_c^{-1})^{-1} = 1$
   in $R^\times$.

4. **Division-Free Newton–Hensel Square-Zero Smoothness ($T^1 = T^2 = 0$) & Class-3 Unipotent
   $U_4(R)$ Iterated Stokes Commutator**
   (`newton_hensel_sqZero_inv`, `ThurstonShapeTriple.lift_across_sqZero`,
   `u4_iterated_commutator_right`, `u4_class4_trivial`):
   Over any `[CommRing R]` (including characteristic $2$, zero `1/2` needed), whenever
   $r = a u_0$ satisfies $(1 - r)^2 = 0$, $u := u_0 (2 - a u_0)$ satisfies $a u = 1$, giving
   unique square-zero lifting of `ThurstonShapeTriple` across any square-zero kernel
   (Lichtenbaum–Schlessinger 1967; Schlessinger 1968). The flat 6-scalar group `U4Tuple R`
   (`0 Matrix`) satisfies `⁅u4E12 x, ⁅u4E23 y, u4E34 z⁆⁆ = u4E14 (x * y * z)` and vanishes
   on all 4-fold commutators.

## References
-- Ref: [lichtenbaum-schlessinger1967] S. Lichtenbaum and M. Schlessinger, Trans. Amer. Math. Soc. 128 (1967), 41–70.
-- Ref: [schlessinger1968] M. Schlessinger, Trans. Amer. Math. Soc. 130 (1968), 208–222.
- [thurston1978] W. P. Thurston, *The Geometry and Topology of Three-Manifolds* (1978), Ch. 4.
- [jackson1905] F. H. Jackson, *On $q$-definite integrals*, Quart. J. Pure Appl. Math. 41 (1910), 193–203 / Proc. Roy. Soc. London 76 (1905).
- [faddeev_kashaev1994] L. D. Faddeev and R. M. Kashaev, *Quantum dilogarithm*, Mod. Phys. Lett. A 9 (1994), 427–434.
- [baez-schreiber2007] J. C. Baez and U. Schreiber, *Higher gauge theory*, Contemp. Math. 431 (2007), 7–30.
- [gaiotto-moore-neitzke2013] D. Gaiotto, G. W. Moore, and A. Neitzke, *Wall-crossing, Hitchin systems, and the WKB approximation*, Adv. Math. 234 (2013), 239–403.
- [yekutieli2015] A. Yekutieli, *Nonabelian Multiplicative Integration on Surfaces*, World Scientific (2015).
- [kashaev-luo-vartanov2016] R. Kashaev, F. Luo, and G. Vartanov, *A TQFT of Turaev–Viro type on shaped triangulations*, Ann. Henri Poincaré 17 (2016), 1109–1143.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.ShapedTetrahedraScAndNonAbelianStokes

open scoped commutatorElement

/-! ## Part I: Simplicial Non-Abelian 2-Stokes & Bianchi Boundary Theorem on $\Delta^3$ (`[Group G]`) -/

section SimplicialNonAbelianStokes

/-- Simplicial 1-connection on an oriented 3-simplex $\Delta^3 = [v_0, v_1, v_2, v_3]$
valued in an arbitrary (not necessarily abelian) group `G`: assigns a parallel-transport
group element `g_{ij} : G` to each of the six directed edges $v_i \to v_j$ ($0 \le i < j \le 3$). -/
@[ext]
structure Simplex3Connection (G : Type*) where
  /-- Edge transport $v_0 \to v_1$. -/
  g01 : G
  /-- Edge transport $v_0 \to v_2$. -/
  g02 : G
  /-- Edge transport $v_0 \to v_3$. -/
  g03 : G
  /-- Edge transport $v_1 \to v_2$. -/
  g12 : G
  /-- Edge transport $v_1 \to v_3$. -/
  g13 : G
  /-- Edge transport $v_2 \to v_3$. -/
  g23 : G
  deriving DecidableEq

namespace Simplex3Connection

variable {G : Type*} [Group G]

/-- Boundary holonomy of facet $[v_0, v_1, v_2]$ basepointed at $v_0$:
$g_{01} g_{12} g_{02}^{-1}$. -/
def face012 (C : Simplex3Connection G) : G :=
  C.g01 * C.g12 * C.g02⁻¹

/-- Boundary holonomy of facet $[v_0, v_1, v_3]$ basepointed at $v_0$:
$g_{01} g_{13} g_{03}^{-1}$. -/
def face013 (C : Simplex3Connection G) : G :=
  C.g01 * C.g13 * C.g03⁻¹

/-- Boundary holonomy of facet $[v_0, v_2, v_3]$ basepointed at $v_0$:
$g_{02} g_{23} g_{03}^{-1}$. -/
def face023 (C : Simplex3Connection G) : G :=
  C.g02 * C.g23 * C.g03⁻¹

/-- Unwhiskered boundary holonomy of opposite facet $[v_1, v_2, v_3]$ basepointed at $v_1$:
$g_{12} g_{23} g_{13}^{-1}$. -/
def face123 (C : Simplex3Connection G) : G :=
  C.g12 * C.g23 * C.g13⁻¹

/-- Boundary holonomy of opposite facet $[v_1, v_2, v_3]$ whiskered back to the common
basepoint $v_0$ along $g_{01}$: $g_{01} (g_{12} g_{23} g_{13}^{-1}) g_{01}^{-1}$. -/
def face123Whiskered (C : Simplex3Connection G) : G :=
  C.g01 * (C.g12 * C.g23 * C.g13⁻¹) * C.g01⁻¹

theorem face123Whiskered_eq_conj (C : Simplex3Connection G) :
    C.face123Whiskered = C.g01 * C.face123 * C.g01⁻¹ := by
  unfold face123Whiskered face123
  group

end Simplex3Connection

/-- **Theorem 1a (`tetrahedron_nonabelian_bianchi_stokes`).**
On every 3-simplex $\Delta^3 = [v_0, v_1, v_2, v_3]$ over any `[Group G]`, the four
$v_0$-basepointed triangular facet boundary holonomies satisfy exact $2 \leftrightarrow 2$
non-abelian surface composition
$$\mathrm{face}_{012} \cdot \mathrm{face}_{023} \;=\; \mathrm{face}_{123}^{(0)} \cdot \mathrm{face}_{013}$$
and cyclic boundary cancellation
$$\bigl(\mathrm{face}_{123}^{(0)}\bigr)^{-1} \cdot \mathrm{face}_{012} \cdot
  \mathrm{face}_{023} \cdot \mathrm{face}_{013}^{-1} \;=\; 1$$
with zero commutativity assumptions and zero axioms. -/
theorem tetrahedron_nonabelian_bianchi_stokes {G : Type*} [Group G]
    (g01 g02 g03 g12 g13 g23 : G) :
    let face012 := g01 * g12 * g02⁻¹
    let face013 := g01 * g13 * g03⁻¹
    let face023 := g02 * g23 * g03⁻¹
    let face123Whiskered := g01 * (g12 * g23 * g13⁻¹) * g01⁻¹
    face012 * face023 = face123Whiskered * face013 ∧
      face123Whiskered⁻¹ * face012 * face023 * face013⁻¹ = 1 := by
  dsimp only
  constructor <;> group

/-- Structured form of `tetrahedron_nonabelian_bianchi_stokes` on `Simplex3Connection G`. -/
theorem Simplex3Connection.bianchi_stokes {G : Type*} [Group G]
    (C : Simplex3Connection G) :
    C.face012 * C.face023 = C.face123Whiskered * C.face013 ∧
      C.face123Whiskered⁻¹ * C.face012 * C.face023 * C.face013⁻¹ = 1 :=
  tetrahedron_nonabelian_bianchi_stokes C.g01 C.g02 C.g03 C.g12 C.g13 C.g23

/-- Non-abelian 3-curvature defect $\Omega(\Delta^3) := (\Sigma_{123}^{(0)})^{-1} \Sigma_{012}
\Sigma_{023} \Sigma_{013}^{-1} \in G$ of four $v_0$-basepointed surface holonomies assigned to
the boundary facets of $\Delta^3$ (Yekutieli 2015 / Baez–Schreiber 2007). -/
def threeCurvatureDefect {G : Type*} [Group G] (sig012 sig023 sig123w sig013 : G) : G :=
  sig123w⁻¹ * sig012 * sig023 * sig013⁻¹

/-- **Theorem 1b (`flat_three_holonomy_iff_two_to_two_facet_exchange`).**
A non-abelian 2-connection on the four facets of $\Delta^3$ has trivial 3-curvature
($\Omega(\Delta^3) = 1$) if and only if the two front facets compose to the whiskered
back-facet pair ($\Sigma_{012} \Sigma_{023} = \Sigma_{123}^{(0)} \Sigma_{013}$). -/
theorem flat_three_holonomy_iff_two_to_two_facet_exchange {G : Type*} [Group G]
    (sig012 sig023 sig123w sig013 : G) :
    threeCurvatureDefect sig012 sig023 sig123w sig013 = 1 ↔
      sig012 * sig023 = sig123w * sig013 := by
  unfold threeCurvatureDefect
  constructor
  · intro h
    calc
      sig012 * sig023 = sig123w * (sig123w⁻¹ * sig012 * sig023 * sig013⁻¹) * sig013 := by group
      _ = sig123w * 1 * sig013 := by rw [h]
      _ = sig123w * sig013 := by group
  · intro h
    calc
      sig123w⁻¹ * sig012 * sig023 * sig013⁻¹ = sig123w⁻¹ * (sig012 * sig023) * sig013⁻¹ := by
        group
      _ = sig123w⁻¹ * (sig123w * sig013) * sig013⁻¹ := by rw [h]
      _ = 1 := by group

/-- Every fake-flat simplicial 2-connection ($\Sigma_f = \mathrm{Hol}_1(\partial f)$ on each
facet of `C : Simplex3Connection G`) has vanishing 3-curvature defect $\Omega(\Delta^3) = 1$. -/
theorem fake_flat_simplex3_threeCurvatureDefect_eq_one {G : Type*} [Group G]
    (C : Simplex3Connection G) :
    threeCurvatureDefect C.face012 C.face023 C.face123Whiskered C.face013 = 1 :=
  (flat_three_holonomy_iff_two_to_two_facet_exchange
    C.face012 C.face023 C.face123Whiskered C.face013).mpr C.bianchi_stokes.1

end SimplicialNonAbelianStokes

/-! ## Part II: Unipotent $U_3(R)$ Steinberg–Stokes Pentagon & Shaped Regge Cocycle (`[CommRing R]`) -/

section UnipotentStokesPentagon

/-- Matrix-free coordinate carrier for the upper-unitriangular $3 \times 3$ unipotent
Stokes group $U_3(R)$ over any `[CommRing R]`: `(x, y, w)` represents
`[[1, x, w], [0, 1, y], [0, 0, 1]]` without importing `Matrix`. -/
@[ext]
structure Unipotent3 (R : Type*) where
  /-- Superdiagonal $(1, 2)$ Stokes shear entry. -/
  x : R
  /-- Superdiagonal $(2, 3)$ Stokes shear entry. -/
  y : R
  /-- Corner $(1, 3)$ central Stokes / area-defect entry. -/
  w : R
  deriving DecidableEq

namespace Unipotent3

variable {R : Type*} [CommRing R]

instance : One (Unipotent3 R) where
  one := ⟨0, 0, 0⟩

instance : Mul (Unipotent3 R) where
  mul u v := ⟨u.x + v.x, u.y + v.y, u.w + v.w + u.x * v.y⟩

instance : Inv (Unipotent3 R) where
  inv u := ⟨-u.x, -u.y, u.x * u.y - u.w⟩

@[simp] theorem one_x : (1 : Unipotent3 R).x = 0 := rfl
@[simp] theorem one_y : (1 : Unipotent3 R).y = 0 := rfl
@[simp] theorem one_w : (1 : Unipotent3 R).w = 0 := rfl

@[simp] theorem mul_x (u v : Unipotent3 R) : (u * v).x = u.x + v.x := rfl
@[simp] theorem mul_y (u v : Unipotent3 R) : (u * v).y = u.y + v.y := rfl
@[simp] theorem mul_w (u v : Unipotent3 R) : (u * v).w = u.w + v.w + u.x * v.y := rfl

@[simp] theorem inv_x (u : Unipotent3 R) : u⁻¹.x = -u.x := rfl
@[simp] theorem inv_y (u : Unipotent3 R) : u⁻¹.y = -u.y := rfl
@[simp] theorem inv_w (u : Unipotent3 R) : u⁻¹.w = u.x * u.y - u.w := rfl

/-- Exact `[Group (Unipotent3 R)]` structure over any `[CommRing R]` (`0 Matrix`). -/
instance : Group (Unipotent3 R) where
  mul_assoc a b c := by ext <;> dsimp <;> ring
  one_mul a := by ext <;> simp
  mul_one a := by ext <;> simp
  inv_mul_cancel a := by ext <;> simp

end Unipotent3

/-- Elementary $(1, 2)$ Stokes wall jump $E_{12}(x) = (x, 0, 0) \in U_3(R)$. -/
def stokesE12 {R : Type*} [CommRing R] (x : R) : Unipotent3 R := ⟨x, 0, 0⟩

/-- Elementary $(2, 3)$ Stokes wall jump $E_{23}(y) = (0, y, 0) \in U_3(R)$. -/
def stokesE23 {R : Type*} [CommRing R] (y : R) : Unipotent3 R := ⟨0, y, 0⟩

/-- Elementary $(1, 3)$ central Stokes jump $E_{13}(w) = (0, 0, w) \in U_3(R)$. -/
def stokesE13 {R : Type*} [CommRing R] (w : R) : Unipotent3 R := ⟨0, 0, w⟩

/-- Centrality and additive homomorphism of the $(1, 3)$ Stokes subgroup $E_{13}(w)$ in $U_3(R)$. -/
theorem stokesE13_central_and_add {R : Type*} [CommRing R] (u : Unipotent3 R) (w₁ w₂ : R) :
    u * stokesE13 w₁ = stokesE13 w₁ * u ∧
      stokesE13 w₁ * stokesE13 w₂ = stokesE13 (w₁ + w₂) ∧
      (stokesE13 w₁)⁻¹ = stokesE13 (-w₁) := by
  refine ⟨?_, ?_, ?_⟩ <;> ext <;> dsimp [stokesE13] <;> ring

/-- **Theorem 2a (`unipotent_stokes_two_to_three_pentagon`).**
Non-abelian Steinberg–Stokes $2 \leftrightarrow 3$ pentagon / bipyramid wall-crossing identity
over any `[CommRing R]`: crossing the two front Stokes walls $E_{12}(x) \star E_{23}(y)$
equals crossing the three back Stokes walls $E_{23}(y) \star E_{13}(x\,y) \star E_{12}(x)$
with newly created interior axial Stokes weight $x\,y$, and the group commutator
$[E_{12}(x), E_{23}(y)]$ equals $E_{13}(x\,y)$. -/
theorem unipotent_stokes_two_to_three_pentagon {R : Type*} [CommRing R] (x y : R) :
    stokesE12 x * stokesE23 y = stokesE23 y * stokesE13 (x * y) * stokesE12 x ∧
      stokesE12 x * stokesE23 y * (stokesE12 x)⁻¹ * (stokesE23 y)⁻¹ = stokesE13 (x * y) := by
  constructor <;> ext <;> dsimp [stokesE12, stokesE23, stokesE13] <;> ring

/-- **Theorem 2b (`shaped_pachner_stokes_defect_eq_central_regge`).**
When a dihedral Regge curvature twist $\delta \in R$ shifts the interior $2 \leftrightarrow 3$
axial edge Stokes weight from $x\,y$ to $x\,y + \delta$, the non-abelian 3-holonomy defect
across the bipyramid equals the exact central Stokes element $E_{13}(-\delta)$, and vanishes
($= 1$) if and only if $\delta = 0$. -/
theorem shaped_pachner_stokes_defect_eq_central_regge {R : Type*} [CommRing R]
    (x y δ : R) :
    (stokesE23 y * stokesE13 (x * y + δ) * stokesE12 x)⁻¹ * (stokesE12 x * stokesE23 y) =
      stokesE13 (-δ) ∧
    ((stokesE23 y * stokesE13 (x * y + δ) * stokesE12 x)⁻¹ * (stokesE12 x * stokesE23 y) = 1 ↔
      δ = 0) := by
  have hdef :
      (stokesE23 y * stokesE13 (x * y + δ) * stokesE12 x)⁻¹ * (stokesE12 x * stokesE23 y) =
        stokesE13 (-δ) := by
    ext <;> dsimp [stokesE12, stokesE23, stokesE13] <;> ring
  refine ⟨hdef, ?_⟩
  rw [hdef]
  constructor
  · intro h
    have hw : (stokesE13 (-δ)).w = (1 : Unipotent3 R).w := congrArg Unipotent3.w h
    dsimp [stokesE13] at hw
    linear_combination -hw
  · intro hδ
    subst hδ
    ext <;> simp [stokesE13]

/-- Kashaev–Luo–Vartanov shaped $2 \leftrightarrow 3$ bipyramid axial dihedral deficit
$\delta_{45} = 2 \pi_R - (a_{12} + a_{23} + a_{31})$: whenever the two face-sharing input
tetrahedra satisfy $a_N + b_N + c_N = \pi_R$ and $a_S + b_S + c_S = \pi_R$ and the three
axial tetrahedra carry the KLV equatorial angles $a_{12} = a_N + a_S$,
$a_{23} = b_N + b_S$, $a_{31} = c_N + c_S$, the axial deficit vanishes identically and the
twisted $2 \leftrightarrow 3$ non-abelian Stokes bipyramid is strictly flat. -/
theorem klv_shaped_bipyramid_stokes_flat {R : Type*} [CommRing R]
    (pi_R x y aN bN cN aS bS cS : R)
    (hN : aN + bN + cN = pi_R) (hS : aS + bS + cS = pi_R) :
    let a12 := aN + aS
    let a23 := bN + bS
    let a31 := cN + cS
    let δ := 2 * pi_R - (a12 + a23 + a31)
    δ = 0 ∧
      (stokesE23 y * stokesE13 (x * y + δ) * stokesE12 x)⁻¹ * (stokesE12 x * stokesE23 y) = 1 := by
  dsimp only
  have hδ : 2 * pi_R - ((aN + aS) + (bN + bS) + (cN + cS)) = 0 := by
    linear_combination -hN - hS
  exact ⟨hδ, (shaped_pachner_stokes_defect_eq_central_regge x y _).2.mpr hδ⟩

/-- Matrix-free 6-scalar coordinate carrier for the class-3 upper-unitriangular $4 \times 4$
unipotent Stokes group $U_4(R)$ over any `[CommRing R]` (`0 Matrix` imports, 4 multiplications
per group product). -/
@[ext]
structure U4Tuple (R : Type*) where
  /-- Superdiagonal $(1, 2)$ Stokes entry. -/
  e12 : R
  /-- Superdiagonal $(2, 3)$ Stokes entry. -/
  e23 : R
  /-- Superdiagonal $(3, 4)$ Stokes entry. -/
  e34 : R
  /-- Second-band $(1, 3)$ Stokes entry. -/
  e13 : R
  /-- Second-band $(2, 4)$ Stokes entry. -/
  e24 : R
  /-- Corner $(1, 4)$ central class-3 Stokes entry. -/
  e14 : R
  deriving DecidableEq

namespace U4Tuple

variable {R : Type*} [CommRing R]

instance : One (U4Tuple R) where
  one := ⟨0, 0, 0, 0, 0, 0⟩

instance : Mul (U4Tuple R) where
  mul x y :=
    ⟨x.e12 + y.e12,
     x.e23 + y.e23,
     x.e34 + y.e34,
     x.e13 + y.e13 + x.e12 * y.e23,
     x.e24 + y.e24 + x.e23 * y.e34,
     x.e14 + y.e14 + x.e12 * y.e24 + x.e13 * y.e34⟩

instance : Inv (U4Tuple R) where
  inv x :=
    ⟨-x.e12,
     -x.e23,
     -x.e34,
     x.e12 * x.e23 - x.e13,
     x.e23 * x.e34 - x.e24,
     -x.e14 + x.e12 * x.e24 + x.e13 * x.e34 - x.e12 * x.e23 * x.e34⟩

@[simp] theorem one_e12 : (1 : U4Tuple R).e12 = 0 := rfl
@[simp] theorem one_e23 : (1 : U4Tuple R).e23 = 0 := rfl
@[simp] theorem one_e34 : (1 : U4Tuple R).e34 = 0 := rfl
@[simp] theorem one_e13 : (1 : U4Tuple R).e13 = 0 := rfl
@[simp] theorem one_e24 : (1 : U4Tuple R).e24 = 0 := rfl
@[simp] theorem one_e14 : (1 : U4Tuple R).e14 = 0 := rfl

@[simp] theorem mul_e12 (x y : U4Tuple R) : (x * y).e12 = x.e12 + y.e12 := rfl
@[simp] theorem mul_e23 (x y : U4Tuple R) : (x * y).e23 = x.e23 + y.e23 := rfl
@[simp] theorem mul_e34 (x y : U4Tuple R) : (x * y).e34 = x.e34 + y.e34 := rfl
@[simp] theorem mul_e13 (x y : U4Tuple R) : (x * y).e13 = x.e13 + y.e13 + x.e12 * y.e23 := rfl
@[simp] theorem mul_e24 (x y : U4Tuple R) : (x * y).e24 = x.e24 + y.e24 + x.e23 * y.e34 := rfl
@[simp] theorem mul_e14 (x y : U4Tuple R) :
    (x * y).e14 = x.e14 + y.e14 + x.e12 * y.e24 + x.e13 * y.e34 := rfl

@[simp] theorem inv_e12 (x : U4Tuple R) : x⁻¹.e12 = -x.e12 := rfl
@[simp] theorem inv_e23 (x : U4Tuple R) : x⁻¹.e23 = -x.e23 := rfl
@[simp] theorem inv_e34 (x : U4Tuple R) : x⁻¹.e34 = -x.e34 := rfl
@[simp] theorem inv_e13 (x : U4Tuple R) : x⁻¹.e13 = x.e12 * x.e23 - x.e13 := rfl
@[simp] theorem inv_e24 (x : U4Tuple R) : x⁻¹.e24 = x.e23 * x.e34 - x.e24 := rfl
@[simp] theorem inv_e14 (x : U4Tuple R) :
    x⁻¹.e14 = -x.e14 + x.e12 * x.e24 + x.e13 * x.e34 - x.e12 * x.e23 * x.e34 := rfl

/-- Exact `[Group (U4Tuple R)]` structure over any `[CommRing R]` (`0 Matrix`). -/
instance : Group (U4Tuple R) where
  mul_assoc a b c := by ext <;> dsimp <;> ring
  one_mul a := by ext <;> simp
  mul_one a := by ext <;> simp
  inv_mul_cancel a := by ext <;> dsimp <;> ring

end U4Tuple

/-- Elementary $(1, 2)$ Stokes wall jump in $U_4(R)$. -/
def u4E12 {R : Type*} [CommRing R] (x : R) : U4Tuple R := ⟨x, 0, 0, 0, 0, 0⟩

/-- Elementary $(2, 3)$ Stokes wall jump in $U_4(R)$. -/
def u4E23 {R : Type*} [CommRing R] (y : R) : U4Tuple R := ⟨0, y, 0, 0, 0, 0⟩

/-- Elementary $(3, 4)$ Stokes wall jump in $U_4(R)$. -/
def u4E34 {R : Type*} [CommRing R] (z : R) : U4Tuple R := ⟨0, 0, z, 0, 0, 0⟩

/-- Central $(1, 4)$ class-3 Stokes jump in $U_4(R)$. -/
def u4E14 {R : Type*} [CommRing R] (w : R) : U4Tuple R := ⟨0, 0, 0, 0, 0, w⟩

/-- Centrality of $E_{14}(w)$ in `U4Tuple R`. -/
theorem u4_center_commute {R : Type*} [CommRing R] (w : R) (g : U4Tuple R) :
    Commute (u4E14 w) g := by
  change u4E14 w * g = g * u4E14 w
  ext <;> dsimp [u4E14] <;> ring

/-- **Theorem 2c (`u4_iterated_commutator_right`).**
Matrix-free class-3 iterated Stokes commutator laws in $U_4(R)$ over any `[CommRing R]`:
`⁅E12 x, ⁅E23 y, E34 z⁆⁆ = E14 (x * y * z)`, `⁅⁅E12 x, E23 y⁆, E34 z⁆ = E14 (x * y * z)`,
and vanishing of every 4-fold iterated commutator (`u4_class4_trivial`). -/
theorem u4_iterated_commutator_right {R : Type*} [CommRing R] (x y z : R) :
    ⁅u4E12 x, ⁅u4E23 y, u4E34 z⁆⁆ = u4E14 (x * y * z) := by
  ext <;> dsimp [commutatorElement_def, u4E12, u4E23, u4E34, u4E14] <;> ring

theorem u4_iterated_commutator_left {R : Type*} [CommRing R] (x y z : R) :
    ⁅⁅u4E12 x, u4E23 y⁆, u4E34 z⁆ = u4E14 (x * y * z) := by
  ext <;> dsimp [commutatorElement_def, u4E12, u4E23, u4E34, u4E14] <;> ring

theorem u4_class4_trivial {R : Type*} [CommRing R] (g₁ g₂ g₃ g₄ : U4Tuple R) :
    ⁅g₁, ⁅g₂, ⁅g₃, g₄⁆⁆⁆ = 1 := by
  ext <;> dsimp [commutatorElement_def] <;> ring

end UnipotentStokesPentagon

/-! ## Part III: Thurston Shape Triples & Jackson $q$-Schwarz–Christoffel Cusp Transport (`[CommRing R]`) -/

section ShapesAndQSchwarzChristoffel

/-- Cleared Thurston ideal-tetrahedron cross-ratio shape triple $(z, z', z'') \in (R^\times)^3$
over any `[CommRing R]`, attached to the three opposite dihedral edge pairs meeting at each
horosphere cusp triangle of $\Delta^3$:
- `(1 - z) * z' = 1` (clearing $z' = (1 - z)^{-1}$),
- `z * z'' = z - 1` (clearing $z'' = 1 - z^{-1} = (z - 1)/z$). -/
@[ext]
structure ThurstonShapeTriple (R : Type*) [CommRing R] where
  /-- Primary dihedral cross-ratio shape parameter $z \in R^\times$. -/
  z : Rˣ
  /-- Secondary dihedral cross-ratio shape parameter $z' \in R^\times$. -/
  zPrime : Rˣ
  /-- Tertiary dihedral cross-ratio shape parameter $z'' \in R^\times$. -/
  zDoublePrime : Rˣ
  /-- Cleared first Thurston relation $(1 - z) z' = 1$. -/
  one_sub_z_mul_zPrime : (1 - (z : R)) * (zPrime : R) = 1
  /-- Cleared second Thurston relation $z z'' = z - 1$. -/
  z_mul_zDoublePrime : (z : R) * (zDoublePrime : R) = (z : R) - 1

namespace ThurstonShapeTriple

variable {R : Type*} [CommRing R]

/-- **Thurston horosphere cusp product law (`z * z' * z'' = -1` in `Rˣ`)** over any
`[CommRing R]` (the algebraic lift of $e^{i\alpha} e^{i\beta} e^{i\gamma} = e^{i\pi} = -1$). -/
theorem prod_eq_neg_one (S : ThurstonShapeTriple R) :
    S.z * S.zPrime * S.zDoublePrime = -1 := by
  ext
  push_cast
  calc
    (S.z : R) * (S.zPrime : R) * (S.zDoublePrime : R)
        = ((S.z : R) * (S.zDoublePrime : R)) * (S.zPrime : R) := by ring
    _ = ((S.z : R) - 1) * (S.zPrime : R) := by rw [S.z_mul_zDoublePrime]
    _ = -((1 - (S.z : R)) * (S.zPrime : R)) := by ring
    _ = -1 := by rw [S.one_sub_z_mul_zPrime]

/-- Derived cyclic cleared relations `(1 - z') * z'' = 1`, `z' * z = z' - 1`,
`(1 - z'') * z = 1`, and `z'' * z' = z'' - 1`, plus all three reciprocal sum identities
`z + (z')⁻¹ = 1`, `z' + (z'')⁻¹ = 1`, and `z'' + z⁻¹ = 1` over any `[CommRing R]`. -/
theorem thurston_shape_triple_prod_and_cycle (S : ThurstonShapeTriple R) :
    S.z * S.zPrime * S.zDoublePrime = -1 ∧
      (1 - (S.zPrime : R)) * (S.zDoublePrime : R) = 1 ∧
      (S.zPrime : R) * (S.z : R) = (S.zPrime : R) - 1 ∧
      (S.z : R) + (↑S.zPrime⁻¹ : R) = 1 ∧
      (S.zPrime : R) + (↑S.zDoublePrime⁻¹ : R) = 1 ∧
      (S.zDoublePrime : R) + (↑S.z⁻¹ : R) = 1 := by
  have hz : (↑S.z⁻¹ : R) * (S.z : R) = 1 := Units.inv_mul S.z
  have hz' : (S.zPrime : R) * (↑S.zPrime⁻¹ : R) = 1 := Units.mul_inv S.zPrime
  have hz'' : (S.zDoublePrime : R) * (↑S.zDoublePrime⁻¹ : R) = 1 := Units.mul_inv S.zDoublePrime
  have hcyc1 : (1 - (S.zPrime : R)) * (S.zDoublePrime : R) = 1 := by
    have hmul : (S.z : R) * ((1 - (S.zPrime : R)) * (S.zDoublePrime : R)) = (S.z : R) := by
      linear_combination
        (1 - (S.zPrime : R)) * S.z_mul_zDoublePrime + S.one_sub_z_mul_zPrime
    calc
      (1 - (S.zPrime : R)) * (S.zDoublePrime : R)
          = ((↑S.z⁻¹ : R) * (S.z : R)) * ((1 - (S.zPrime : R)) * (S.zDoublePrime : R)) := by
            rw [hz, one_mul]
      _ = (↑S.z⁻¹ : R) * ((S.z : R) * ((1 - (S.zPrime : R)) * (S.zDoublePrime : R))) := by ring
      _ = (↑S.z⁻¹ : R) * (S.z : R) := by rw [hmul]
      _ = 1 := hz
  have hcyc2 : (S.zPrime : R) * (S.z : R) = (S.zPrime : R) - 1 := by
    linear_combination -S.one_sub_z_mul_zPrime
  have hrec1 : (S.z : R) + (↑S.zPrime⁻¹ : R) = 1 := by
    linear_combination (1 - (S.z : R)) * hz' - (↑S.zPrime⁻¹ : R) * S.one_sub_z_mul_zPrime
  have hrec2 : (S.zPrime : R) + (↑S.zDoublePrime⁻¹ : R) = 1 := by
    linear_combination (1 - (S.zPrime : R)) * hz'' - (↑S.zDoublePrime⁻¹ : R) * hcyc1
  have hrec3 : (S.zDoublePrime : R) + (↑S.z⁻¹ : R) = 1 := by
    linear_combination (↑S.z⁻¹ : R) * S.z_mul_zDoublePrime + (1 - (S.zDoublePrime : R)) * hz
  exact ⟨S.prod_eq_neg_one, hcyc1, hcyc2, hrec1, hrec2, hrec3⟩

/-- Cyclic $\mathbb{Z}/3\mathbb{Z}$ dihedral edge rotation $(z, z', z'') \mapsto (z', z'', z)$
on `ThurstonShapeTriple R`. -/
def rotate (S : ThurstonShapeTriple R) : ThurstonShapeTriple R where
  z := S.zPrime
  zPrime := S.zDoublePrime
  zDoublePrime := S.z
  one_sub_z_mul_zPrime := S.thurston_shape_triple_prod_and_cycle.2.1
  z_mul_zDoublePrime := S.thurston_shape_triple_prod_and_cycle.2.2.1

@[simp]
theorem rotate_three_eq_self (S : ThurstonShapeTriple R) :
    S.rotate.rotate.rotate = S := rfl

/-- Explicit inverse witness `(z * (1 - z)) * (-z'' * z' ^ 2) = 1` certifying `IsUnit (z * (1 - z))`
for every `ThurstonShapeTriple R`. -/
theorem z_mul_one_sub_z_inv_witness (S : ThurstonShapeTriple R) :
    ((S.z : R) * (1 - (S.z : R))) * (-(S.zDoublePrime : R) * (S.zPrime : R) ^ 2) = 1 := by
  calc
    ((S.z : R) * (1 - (S.z : R))) * (-(S.zDoublePrime : R) * (S.zPrime : R) ^ 2)
        = -((S.z : R) * (S.zDoublePrime : R)) * ((1 - (S.z : R)) * (S.zPrime : R)) * (S.zPrime : R) := by
          ring
    _ = -((S.z : R) - 1) * 1 * (S.zPrime : R) := by
          rw [S.z_mul_zDoublePrime, S.one_sub_z_mul_zPrime]
    _ = (1 - (S.z : R)) * (S.zPrime : R) := by ring
    _ = 1 := S.one_sub_z_mul_zPrime

/-- Two `ThurstonShapeTriple R` records are equal whenever their primary parameter `z : R` coincides
(relative étale uniqueness `T¹(B_Δ / R[z]) = 0`). -/
theorem ext_of_z_val_eq {S₁ S₂ : ThurstonShapeTriple R}
    (hz : (S₁.z : R) = (S₂.z : R)) : S₁ = S₂ := by
  have hz'_val : (S₁.zPrime : R) = (S₂.zPrime : R) := by
    have h1 := S₁.one_sub_z_mul_zPrime
    have h2 := S₂.one_sub_z_mul_zPrime
    rw [← hz] at h2
    calc
      (S₁.zPrime : R) = (S₁.zPrime : R) * ((1 - (S₁.z : R)) * (S₂.zPrime : R)) := by
        rw [h2, mul_one]
      _ = ((1 - (S₁.z : R)) * (S₁.zPrime : R)) * (S₂.zPrime : R) := by ring
      _ = 1 * (S₂.zPrime : R) := by rw [h1]
      _ = (S₂.zPrime : R) := one_mul _
  have hz''_val : (S₁.zDoublePrime : R) = (S₂.zDoublePrime : R) := by
    have h1 := S₁.z_mul_zDoublePrime
    have h2 := S₂.z_mul_zDoublePrime
    rw [← hz] at h2
    have hzin : (↑S₁.z⁻¹ : R) * (S₁.z : R) = 1 := Units.inv_mul S₁.z
    calc
      (S₁.zDoublePrime : R) = ((↑S₁.z⁻¹ : R) * (S₁.z : R)) * (S₁.zDoublePrime : R) := by
        rw [hzin, one_mul]
      _ = (↑S₁.z⁻¹ : R) * ((S₁.z : R) * (S₁.zDoublePrime : R)) := by ring
      _ = (↑S₁.z⁻¹ : R) * ((S₁.z : R) * (S₂.zDoublePrime : R)) := by rw [h1, h2]
      _ = ((↑S₁.z⁻¹ : R) * (S₁.z : R)) * (S₂.zDoublePrime : R) := by ring
      _ = (S₂.zDoublePrime : R) := by rw [hzin, one_mul]
  ext
  · exact hz
  · exact hz'_val
  · exact hz''_val

/-- Construct a `ThurstonShapeTriple R` from any `z u : R` satisfying `(z * (1 - z)) * u = 1`
(`0` division, valid in every characteristic). -/
def ofUnitWitness (z u : R) (hu : (z * (1 - z)) * u = 1) : ThurstonShapeTriple R where
  z :=
    { val := z
      inv := (1 - z) * u
      val_inv := by linear_combination hu
      inv_val := by linear_combination hu }
  zPrime :=
    { val := z * u
      inv := 1 - z
      val_inv := by linear_combination hu
      inv_val := by linear_combination hu }
  zDoublePrime :=
    { val := -(1 - z) ^ 2 * u
      inv := -z ^ 2 * u
      val_inv := by
        calc
          (-(1 - z) ^ 2 * u) * (-z ^ 2 * u) = ((z * (1 - z)) * u) ^ 2 := by ring
          _ = 1 ^ 2 := by rw [hu]
          _ = 1 := one_pow 2
      inv_val := by
        calc
          (-z ^ 2 * u) * (-(1 - z) ^ 2 * u) = ((z * (1 - z)) * u) ^ 2 := by ring
          _ = 1 ^ 2 := by rw [hu]
          _ = 1 := one_pow 2 }
  one_sub_z_mul_zPrime := by
    dsimp
    linear_combination hu
  z_mul_zDoublePrime := by
    dsimp
    calc
      z * (-(1 - z) ^ 2 * u) = -(1 - z) * ((z * (1 - z)) * u) := by ring
      _ = -(1 - z) * 1 := by rw [hu]
      _ = z - 1 := by ring

end ThurstonShapeTriple

/-- **Division-Free Newton–Hensel Square-Zero Inverse Lift (`newton_hensel_sqZero_inv`).**
Over any `[CommRing R]` (requiring zero `1/2`, hence valid in characteristic $2$ as well as $0$ and
odd $p$), whenever $r = a u_0$ satisfies $(1 - a u_0)^2 = 0$, the quadratic correction
$u := u_0 (2 - a u_0)$ satisfies $a u = 1$. -/
theorem newton_hensel_sqZero_inv {R : Type*} [CommRing R] (a u₀ : R)
    (h_sq : (1 - a * u₀) ^ 2 = 0) :
    a * (u₀ * (2 - a * u₀)) = 1 := by
  calc
    a * (u₀ * (2 - a * u₀)) = 1 - (1 - a * u₀) ^ 2 := by ring
    _ = 1 - 0 := by rw [h_sq]
    _ = 1 := sub_zero 1

/-- **Constructive Lichtenbaum–Schlessinger Square-Zero Smoothness of `ThurstonShapeTriple`
(`T² = 0` & Relative Étale `T¹ = 0`).**
Given a ring homomorphism `π : S →+* Q` with square-zero kernel (`π x = 0 → π y = 0 → x * y = 0`),
any target shape triple `Sbar : ThurstonShapeTriple Q`, any chosen primary lift `z₀ : S`
(`π z₀ = Sbar.z`), and any preimage `u₀ : S` of `-(Sbar.zDoublePrime) * (Sbar.zPrime)^2`,
there exists a **unique** `Slift : ThurstonShapeTriple S` with `(Slift.z : S) = z₀`, and it
automatically maps onto `Sbar` on all three shape parameters (`0` `Classical.choice`, `0` `1/2`). -/
theorem ThurstonShapeTriple.lift_across_sqZero
    {S Q : Type*} [CommRing S] [CommRing Q] (π : S →+* Q)
    (hI : ∀ x y : S, π x = 0 → π y = 0 → x * y = 0)
    (Sbar : ThurstonShapeTriple Q) (z₀ u₀ : S)
    (hz₀ : π z₀ = (Sbar.z : Q))
    (hu₀ : π u₀ = -(Sbar.zDoublePrime : Q) * (Sbar.zPrime : Q) ^ 2) :
    ∃! Slift : ThurstonShapeTriple S,
      (Slift.z : S) = z₀ ∧
      π (Slift.zPrime : S) = (Sbar.zPrime : Q) ∧
      π (Slift.zDoublePrime : S) = (Sbar.zDoublePrime : Q) := by
  let a : S := z₀ * (1 - z₀)
  have hπ_one_sub : π (1 - a * u₀) = 0 := by
    dsimp [a]
    rw [map_sub, map_one, map_mul, map_mul, map_sub, map_one, hz₀, hu₀,
      Sbar.z_mul_one_sub_z_inv_witness, sub_self]
  have h_sq : (1 - a * u₀) ^ 2 = 0 := by
    rw [sq]
    exact hI (1 - a * u₀) (1 - a * u₀) hπ_one_sub hπ_one_sub
  have hu : (z₀ * (1 - z₀)) * (u₀ * (2 - a * u₀)) = 1 :=
    newton_hensel_sqZero_inv a u₀ h_sq
  let Slift := ThurstonShapeTriple.ofUnitWitness z₀ (u₀ * (2 - a * u₀)) hu
  have h_z'_map : π (Slift.zPrime : S) = (Sbar.zPrime : Q) := by
    have h1 : (1 - (Sbar.z : Q)) * π (Slift.zPrime : S) = 1 := by
      have hm := congrArg π Slift.one_sub_z_mul_zPrime
      simpa [Slift, ThurstonShapeTriple.ofUnitWitness, hz₀] using hm
    calc
      π (Slift.zPrime : S) = ((Sbar.zPrime : Q) * (1 - (Sbar.z : Q))) * π (Slift.zPrime : S) := by
        have h_comm : (Sbar.zPrime : Q) * (1 - (Sbar.z : Q)) = 1 := by
          linear_combination Sbar.one_sub_z_mul_zPrime
        rw [h_comm, one_mul]
      _ = (Sbar.zPrime : Q) * ((1 - (Sbar.z : Q)) * π (Slift.zPrime : S)) := by ring
      _ = (Sbar.zPrime : Q) * 1 := by rw [h1]
      _ = (Sbar.zPrime : Q) := mul_one _
  have h_z''_map : π (Slift.zDoublePrime : S) = (Sbar.zDoublePrime : Q) := by
    have h1 : (Sbar.z : Q) * π (Slift.zDoublePrime : S) = (Sbar.z : Q) - 1 := by
      have hm := congrArg π Slift.z_mul_zDoublePrime
      simpa [Slift, ThurstonShapeTriple.ofUnitWitness, hz₀] using hm
    have hzin : (↑Sbar.z⁻¹ : Q) * (Sbar.z : Q) = 1 := Units.inv_mul Sbar.z
    calc
      π (Slift.zDoublePrime : S) = ((↑Sbar.z⁻¹ : Q) * (Sbar.z : Q)) * π (Slift.zDoublePrime : S) := by
        rw [hzin, one_mul]
      _ = (↑Sbar.z⁻¹ : Q) * ((Sbar.z : Q) * π (Slift.zDoublePrime : S)) := by ring
      _ = (↑Sbar.z⁻¹ : Q) * ((Sbar.z : Q) * (Sbar.zDoublePrime : Q)) := by
        rw [h1, Sbar.z_mul_zDoublePrime]
      _ = ((↑Sbar.z⁻¹ : Q) * (Sbar.z : Q)) * (Sbar.zDoublePrime : Q) := by ring
      _ = (Sbar.zDoublePrime : Q) := by rw [hzin, one_mul]
  refine ⟨Slift, ⟨rfl, h_z'_map, h_z''_map⟩, ?_⟩
  intro S' hS'
  exact ThurstonShapeTriple.ext_of_z_val_eq hS'.1

/-- Cleared Jackson $q$-Schwarz–Christoffel 1st-order $q$-difference transport equation on
a horosphere cusp segment over `[CommRing R]`:
$$(1 - q\,t)\,W(q\,t) \;=\; q_a\,(1 - q_a q_b\,t)\,W(t),$$
the division-free $q$-difference law of the Jackson $q$-Beta / $q$-Schwarz–Christoffel
density $W(t) = t^{a - 1} (q\,t; q)_\infty / (q_a q_b\,t; q)_\infty$ with $q_a = q^{\alpha/\pi}$
and $q_b = q^{\beta/\pi}$. -/
def IsQSchwarzChristoffelStep {R : Type*} [CommRing R]
    (q qa qb : Rˣ) (t Wt Wqt : R) : Prop :=
  (1 - (q : R) * t) * Wqt = (qa : R) * (1 - (qa : R) * (qb : R) * t) * Wt

/-- Projectively homogenised ($t = u / v$ on $\mathbb{P}^1_R$) cleared Jackson
$q$-Schwarz–Christoffel 1st-order $q$-difference relation, permitting direct evaluation
at the third cusp $t = \infty$ ($v = 0, u = 1$) without division:
$$(v - q\,u)\,W_{q} \;=\; q_a\,(v - q_a q_b\,u)\,W_0.$$ -/
def IsHomogQSchwarzChristoffelStep {R : Type*} [CommRing R]
    (q qa qb : Rˣ) (u v Wt Wqt : R) : Prop :=
  (v - (q : R) * u) * Wqt = (qa : R) * (v - (qa : R) * (qb : R) * u) * Wt

/-- **Theorem 3a (`qsc_step_iff_third_cusp_form`).**
Under the Euclidean horosphere cusp angle-sum constraint $q_a q_b q_c = q$ in `Rˣ`
($\alpha + \beta + \gamma = \pi$), the third cusp $q$-exponent is uniquely determined as
$q_c = q (q_a q_b)^{-1}$, and the cleared Jackson $q$-Schwarz–Christoffel transport equation
is strictly equivalent to the symmetric third-cusp form
$$q_c\,(1 - q\,t)\,W(q\,t) \;=\; q_a\,(q_c - q\,t)\,W(t).$$ -/
theorem qsc_step_iff_third_cusp_form {R : Type*} [CommRing R]
    (q qa qb qc : Rˣ) (hcusp : qa * qb * qc = q) (t Wt Wqt : R) :
    qc = q * (qa * qb)⁻¹ ∧
      (IsQSchwarzChristoffelStep q qa qb t Wt Wqt ↔
        (qc : R) * (1 - (q : R) * t) * Wqt = (qa : R) * ((qc : R) - (q : R) * t) * Wt) := by
  have hqc : qc = q * (qa * qb)⁻¹ := by
    calc
      qc = (qa * qb)⁻¹ * (qa * qb * qc) := by group
      _ = (qa * qb)⁻¹ * q := by rw [hcusp]
      _ = q * (qa * qb)⁻¹ := mul_comm _ _
  have hcuspR : (qa : R) * (qb : R) * (qc : R) = (q : R) := by
    have h := congrArg (fun u : Rˣ => (u : R)) hcusp
    simpa [Units.val_mul, mul_assoc] using h
  have hqcinv : (↑qc⁻¹ : R) * (qc : R) = 1 := Units.inv_mul qc
  refine ⟨hqc, ?_⟩
  unfold IsQSchwarzChristoffelStep
  constructor
  · intro h
    linear_combination (qc : R) * h - (qa : R) * t * Wt * hcuspR
  · intro h
    calc
      (1 - (q : R) * t) * Wqt
          = ((↑qc⁻¹ : R) * (qc : R)) * ((1 - (q : R) * t) * Wqt) := by rw [hqcinv, one_mul]
      _ = (↑qc⁻¹ : R) * ((qc : R) * (1 - (q : R) * t) * Wqt) := by ring
      _ = (↑qc⁻¹ : R) * ((qa : R) * ((qc : R) - (q : R) * t) * Wt) := by rw [h]
      _ = (qa : R) * (1 - (qa : R) * (qb : R) * t) * Wt := by
          linear_combination
            (qa : R) * Wt * (1 - (qa : R) * (qb : R) * t) * hqcinv +
              (↑qc⁻¹ : R) * (qa : R) * t * Wt * hcuspR

/-- **Theorem 3b (`qsc_cusp_specializations_and_facet_holonomy`).**
Along the three marked horosphere cusp vertices $(0, (q_a q_b)^{-1}, \infty)$ and in the
classical $q = 1$ limit, the cleared Jackson $q$-Schwarz–Christoffel step specializes to:
1. **Cusp $t = 0$:** `Wqt = qa * Wt` (pure vertex-$0$ monodromy weight $q_a$);
2. **Shifted cusp $t = (q_a q_b)^{-1}$:** `(1 - q * (qa * qb)⁻¹) * Wqt = 0`;
3. **Cusp $t = \infty$ ($u = 1, v = 0$ in `IsHomogQSchwarzChristoffelStep`):**
   `Wqt = qa * qc⁻¹ * Wt` (ratio of vertex-$0$ and vertex-$\infty$ cusp weights);
4. **Classical $q = 1$ limit ($q = q_a = q_b = 1 \implies q_c = 1$):**
   `IsQSchwarzChristoffelStep 1 1 1 t Wt Wt` holds identically for every $t, W_t \in R$;
5. **Simplicial cusp-facet holonomy bridge:** assigning the three cusp edge transports
   $(g_{01}, g_{12}, g_{02}) = (q_a, q_b, q\,q_c^{-1}) \in (R^\times)^3$ on facet $[v_0, v_1, v_2]$
   yields flat facet boundary holonomy $\mathrm{face}_{012} = q_a \cdot q_b \cdot (q\,q_c^{-1})^{-1} = 1$
   in $R^\times$. -/
theorem qsc_cusp_specializations_and_facet_holonomy {R : Type*} [CommRing R]
    (q qa qb qc : Rˣ) (hcusp : qa * qb * qc = q) (t Wt W0 W1 WInf : R) :
    (IsQSchwarzChristoffelStep q qa qb 0 Wt W0 ↔ W0 = (qa : R) * Wt) ∧
      (IsQSchwarzChristoffelStep q qa qb (↑(qa * qb)⁻¹ : R) Wt W1 →
        (1 - (q : R) * (↑(qa * qb)⁻¹ : R)) * W1 = 0) ∧
      (IsHomogQSchwarzChristoffelStep q qa qb 1 0 Wt WInf ↔
        WInf = (qa : R) * (↑qc⁻¹ : R) * Wt) ∧
      IsQSchwarzChristoffelStep (1 : Rˣ) 1 1 t Wt Wt ∧
      qa * qb * (q * qc⁻¹)⁻¹ = 1 := by
  have hcuspR : (qa : R) * (qb : R) * (qc : R) = (q : R) := by
    have h := congrArg (fun u : Rˣ => (u : R)) hcusp
    simpa [Units.val_mul, mul_assoc] using h
  have hqab : (qa : R) * (qb : R) * (↑(qa * qb)⁻¹ : R) = 1 := by
    have h := Units.mul_inv (qa * qb)
    rw [Units.val_mul] at h
    exact h
  have hqinv : (↑q⁻¹ : R) * (q : R) = 1 := Units.inv_mul q
  have hqcinv : (qc : R) * (↑qc⁻¹ : R) = 1 := Units.mul_inv qc
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · unfold IsQSchwarzChristoffelStep
    constructor <;> intro h <;> linear_combination h
  · intro h
    unfold IsQSchwarzChristoffelStep at h
    linear_combination h - (qa : R) * Wt * hqab
  · unfold IsHomogQSchwarzChristoffelStep
    constructor
    · intro h
      have h1 : (q : R) * WInf = (qa : R) * ((qa : R) * (qb : R)) * Wt := by
        linear_combination -h
      calc
        WInf = ((↑q⁻¹ : R) * (q : R)) * WInf := by rw [hqinv, one_mul]
        _ = (↑q⁻¹ : R) * ((q : R) * WInf) := by ring
        _ = (↑q⁻¹ : R) * ((qa : R) * ((qa : R) * (qb : R)) * Wt) := by rw [h1]
        _ = (qa : R) * (↑qc⁻¹ : R) * Wt := by
            linear_combination
              (↑q⁻¹ : R) * (qa : R) * (↑qc⁻¹ : R) * Wt * hcuspR -
                (↑q⁻¹ : R) * (qa : R) ^ 2 * (qb : R) * Wt * hqcinv +
                (qa : R) * (↑qc⁻¹ : R) * Wt * hqinv
    · intro h
      rw [h]
      linear_combination
        (qa : R) * (↑qc⁻¹ : R) * Wt * hcuspR - (qa : R) ^ 2 * (qb : R) * Wt * hqcinv
  · unfold IsQSchwarzChristoffelStep
    push_cast
    ring
  · calc
      qa * qb * (q * qc⁻¹)⁻¹ = (qa * qb * qc) * q⁻¹ := by group
      _ = q * q⁻¹ := by rw [hcusp]
      _ = 1 := mul_inv_cancel q

end ShapesAndQSchwarzChristoffel

/-! ## Part IV: Master Unification Theorem (`shaped_tetrahedra_qsc_and_nonabelian_stokes`) -/

/-- **Master Stage-`T1`/`T2` Unification (`shaped_tetrahedra_qsc_and_nonabelian_stokes`).**
Combines into one `0 sorry`, `0` axiom, `0 [Field]`, `0 Matrix`, `0 ℝ/ℂ`, `0 classical`
statement:
1. **Simplicial Non-Abelian 2-Stokes & Bianchi Boundary Law** on $\Delta^3$ over any `[Group G]`:
   $\mathrm{face}_{012} \cdot \mathrm{face}_{023} = \mathrm{face}_{123}^{(0)} \cdot \mathrm{face}_{013}$
   and $\Omega(\Delta^3) = 1 \iff \Sigma_{012} \Sigma_{023} = \Sigma_{123}^{(0)} \Sigma_{013}$;
2. **Unipotent $U_3(R)$ Steinberg–Stokes $2 \leftrightarrow 3$ Pentagon & Shaped Regge Cocycle**
   over any `[CommRing R]`:
   $E_{12}(x) \star E_{23}(y) = E_{23}(y) \star E_{13}(x\,y) \star E_{12}(x)$, with twisted
   axial Regge defect $E_{13}(-\delta)$ vanishing iff $\delta = 0$ (and vanishing identically on
   the Kashaev–Luo–Vartanov shaped $2 \leftrightarrow 3$ bipyramid);
3. **Thurston Cross-Ratio Shape Triple & $\mathbb{Z}/3\mathbb{Z}$ Dihedral Cycle** over `[CommRing R]`:
   $z z' z'' = -1$, $(1 - z') z'' = 1$, $z' z = z' - 1$, and
   $z + (z')^{-1} = z' + (z'')^{-1} = z'' + z^{-1} = 1$;
4. **Jackson $q$-Schwarz–Christoffel Cusp $q$-Difference Connection & Facet Holonomy** over `[CommRing R]`:
   for $q_a q_b q_c = q$, $q_c = q (q_a q_b)^{-1}$, the cleared $q$-difference transport
   $(1 - q\,t)\,W(q\,t) = q_a (1 - q_a q_b\,t)\,W(t)$ is equivalent to
   $q_c (1 - q\,t)\,W(q\,t) = q_a (q_c - q\,t)\,W(t)$, specializes at $t = 0$ to
   $W_0 = q_a W_t$, at projective $\infty$ to $W_\infty = q_a q_c^{-1} W_t$, and at $q = 1$,
   and induces flat simplicial cusp-facet holonomy $q_a \cdot q_b \cdot (q\,q_c^{-1})^{-1} = 1$;
5. **Division-Free Newton–Hensel Square-Zero Smoothness & Class-3 $U_4(R)$ Iterated Stokes Commutator**
   over `[CommRing R]`: $(1 - a u_0)^2 = 0 \implies a (u_0 (2 - a u_0)) = 1$ (zero `1/2`), and
   `⁅u4E12 x, ⁅u4E23 y, u4E34 z⁆⁆ = u4E14 (x * y * z)`. -/
theorem shaped_tetrahedra_qsc_and_nonabelian_stokes
    {G : Type*} [Group G] (g01 g02 g03 g12 g13 g23 sig012 sig023 sig123w sig013 : G)
    {R : Type*} [CommRing R] (x y z_stokes δ a_nh u₀ : R) (S : ThurstonShapeTriple R)
    (q qa qb qc : Rˣ) (hcusp : qa * qb * qc = q) (t Wt Wqt W0 WInf : R) :
    (let face012 := g01 * g12 * g02⁻¹
     let face013 := g01 * g13 * g03⁻¹
     let face023 := g02 * g23 * g03⁻¹
     let face123Whiskered := g01 * (g12 * g23 * g13⁻¹) * g01⁻¹
     (face012 * face023 = face123Whiskered * face013 ∧
       face123Whiskered⁻¹ * face012 * face023 * face013⁻¹ = 1) ∧
     (threeCurvatureDefect sig012 sig023 sig123w sig013 = 1 ↔
       sig012 * sig023 = sig123w * sig013)) ∧
    (stokesE12 x * stokesE23 y = stokesE23 y * stokesE13 (x * y) * stokesE12 x ∧
      (stokesE23 y * stokesE13 (x * y + δ) * stokesE12 x)⁻¹ * (stokesE12 x * stokesE23 y) =
        stokesE13 (-δ) ∧
      ((stokesE23 y * stokesE13 (x * y + δ) * stokesE12 x)⁻¹ * (stokesE12 x * stokesE23 y) = 1 ↔
        δ = 0) ∧
      ⁅u4E12 x, ⁅u4E23 y, u4E34 z_stokes⁆⁆ = u4E14 (x * y * z_stokes)) ∧
    (S.z * S.zPrime * S.zDoublePrime = -1 ∧
      (1 - (S.zPrime : R)) * (S.zDoublePrime : R) = 1 ∧
      (S.zPrime : R) * (S.z : R) = (S.zPrime : R) - 1 ∧
      (S.z : R) + (↑S.zPrime⁻¹ : R) = 1 ∧
      (S.zPrime : R) + (↑S.zDoublePrime⁻¹ : R) = 1 ∧
      (S.zDoublePrime : R) + (↑S.z⁻¹ : R) = 1 ∧
      ((1 - a_nh * u₀) ^ 2 = 0 → a_nh * (u₀ * (2 - a_nh * u₀)) = 1)) ∧
    (qc = q * (qa * qb)⁻¹ ∧
      (IsQSchwarzChristoffelStep q qa qb t Wt Wqt ↔
        (qc : R) * (1 - (q : R) * t) * Wqt = (qa : R) * ((qc : R) - (q : R) * t) * Wt) ∧
      (IsQSchwarzChristoffelStep q qa qb 0 Wt W0 ↔ W0 = (qa : R) * Wt) ∧
      (IsHomogQSchwarzChristoffelStep q qa qb 1 0 Wt WInf ↔
        WInf = (qa : R) * (↑qc⁻¹ : R) * Wt) ∧
      qa * qb * (q * qc⁻¹)⁻¹ = 1) := by
  have h1 := tetrahedron_nonabelian_bianchi_stokes g01 g02 g03 g12 g13 g23
  have h1b := flat_three_holonomy_iff_two_to_two_facet_exchange sig012 sig023 sig123w sig013
  have h2a := (unipotent_stokes_two_to_three_pentagon x y).1
  have h2b := shaped_pachner_stokes_defect_eq_central_regge x y δ
  have h2c := u4_iterated_commutator_right x y z_stokes
  have h3 := S.thurston_shape_triple_prod_and_cycle
  have h4a := qsc_step_iff_third_cusp_form q qa qb qc hcusp t Wt Wqt
  have h4b := qsc_cusp_specializations_and_facet_holonomy q qa qb qc hcusp t Wt W0 Wt WInf
  exact ⟨⟨h1, h1b⟩, ⟨h2a, h2b.1, h2b.2, h2c⟩,
    ⟨h3.1, h3.2.1, h3.2.2.1, h3.2.2.2.1, h3.2.2.2.2.1, h3.2.2.2.2.2,
      newton_hensel_sqZero_inv a_nh u₀⟩,
    ⟨h4a.1, h4a.2, h4b.1, h4b.2.2.1, h4b.2.2.2.2⟩⟩

/-- **Every item of `prop:shaped-tetrahedra-qsc-and-nonabelian-stokes` in one statement.** It adds to
`shaped_tetrahedra_qsc_and_nonabelian_stokes` two clauses. A shape triple lifts uniquely across a surjective ring homomorphism with
square-zero kernel once the lift of `z` is chosen. If the two slots of the transport relation at `t = 0` are equal to one element
`W`, the relation says `(1 - q_a) W = 0`. -/
theorem shaped_tetrahedra_every_item :
    (∀ {G : Type*} [Group G] (g01 g02 g03 g12 g13 g23 sig012 sig023 sig123w sig013 : G),
      let face012 := g01 * g12 * g02⁻¹
      let face013 := g01 * g13 * g03⁻¹
      let face023 := g02 * g23 * g03⁻¹
      let face123w := g01 * (g12 * g23 * g13⁻¹) * g01⁻¹
      (face012 * face023 = face123w * face013 ∧ face123w⁻¹ * face012 * face023 * face013⁻¹ = 1) ∧
        threeCurvatureDefect sig012 sig023 sig123w sig013 = sig123w⁻¹ * sig012 * sig023 * sig013⁻¹ ∧
        (threeCurvatureDefect sig012 sig023 sig123w sig013 = 1 ↔ sig012 * sig023 = sig123w * sig013)) ∧
    (∀ {R : Type*} [CommRing R] (x y w δ : R),
      stokesE12 x * stokesE23 y = stokesE23 y * stokesE13 (x * y) * stokesE12 x ∧
      (stokesE23 y * stokesE13 (x * y + δ) * stokesE12 x)⁻¹ * (stokesE12 x * stokesE23 y) = stokesE13 (-δ) ∧
      (stokesE13 (-δ) = 1 ↔ δ = 0) ∧ ⁅u4E12 x, ⁅u4E23 y, u4E34 w⁆⁆ = u4E14 (x * y * w)) ∧
    ((∀ {R : Type*} [CommRing R] (S : ThurstonShapeTriple R),
        S.z * S.zPrime * S.zDoublePrime = -1 ∧ (1 - (S.zPrime : R)) * (S.zDoublePrime : R) = 1 ∧
        (S.zPrime : R) * (S.z : R) = (S.zPrime : R) - 1 ∧ (S.z : R) + (↑S.zPrime⁻¹ : R) = 1 ∧
        (S.zPrime : R) + (↑S.zDoublePrime⁻¹ : R) = 1 ∧ (S.zDoublePrime : R) + (↑S.z⁻¹ : R) = 1) ∧
      (∀ {R : Type*} [CommRing R] (a u₀ : R), (1 - a * u₀) ^ 2 = 0 → a * (u₀ * (2 - a * u₀)) = 1) ∧
      ∀ {R Q : Type*} [CommRing R] [CommRing Q] (π : R →+* Q), Function.Surjective π →
        (∀ x y : R, π x = 0 → π y = 0 → x * y = 0) → ∀ (S : ThurstonShapeTriple Q) (z₀ : R), π z₀ = (S.z : Q) →
          ∃! L : ThurstonShapeTriple R, (L.z : R) = z₀ ∧ π (L.zPrime : R) = (S.zPrime : Q) ∧
            π (L.zDoublePrime : R) = (S.zDoublePrime : Q)) ∧
    ∀ {R : Type*} [CommRing R] (q qa qb qc : Rˣ), qa * qb * qc = q → ∀ t Wt Wqt W0 WInf : R,
      qc = q * (qa * qb)⁻¹ ∧
      ((1 - (q : R) * t) * Wqt = (qa : R) * (1 - (qa : R) * (qb : R) * t) * Wt ↔
        (qc : R) * (1 - (q : R) * t) * Wqt = (qa : R) * ((qc : R) - (q : R) * t) * Wt) ∧
      (IsQSchwarzChristoffelStep q qa qb 0 Wt W0 ↔ W0 = (qa : R) * Wt) ∧
      (IsQSchwarzChristoffelStep q qa qb 0 W0 W0 ↔ (1 - (qa : R)) * W0 = 0) ∧
      (IsHomogQSchwarzChristoffelStep q qa qb 1 0 Wt WInf ↔ WInf = (qa : R) * (↑qc⁻¹ : R) * Wt) ∧
      qa * qb * (q * qc⁻¹)⁻¹ = 1 := by
  refine ⟨fun g01 g02 g03 g12 g13 g23 s1 s2 s3 s4 => ⟨tetrahedron_nonabelian_bianchi_stokes g01 g02 g03 g12 g13 g23, rfl,
      flat_three_holonomy_iff_two_to_two_facet_exchange s1 s2 s3 s4⟩, fun x y w δ => ?_,
    ⟨fun S => S.thurston_shape_triple_prod_and_cycle, fun a u₀ => newton_hensel_sqZero_inv a u₀, fun π hπ hI S z₀ hz => ?_⟩,
    fun q qa qb qc hc t Wt Wqt W0 WInf => ?_⟩
  · have k := shaped_pachner_stokes_defect_eq_central_regge x y δ
    refine ⟨(unipotent_stokes_two_to_three_pentagon x y).1, k.1, ?_, u4_iterated_commutator_right x y w⟩
    rw [← k.1]
    exact k.2
  · obtain ⟨u₀, hu⟩ := hπ (-(S.zDoublePrime : _) * (S.zPrime : _) ^ 2)
    exact ThurstonShapeTriple.lift_across_sqZero π hI S z₀ u₀ hz hu
  · have h4a := qsc_step_iff_third_cusp_form q qa qb qc hc t Wt Wqt
    have h4b := qsc_cusp_specializations_and_facet_holonomy q qa qb qc hc t Wt W0 Wt WInf
    have h4c := qsc_cusp_specializations_and_facet_holonomy q qa qb qc hc t W0 W0 Wt WInf
    refine ⟨h4a.1, h4a.2, h4b.1, h4c.1.trans ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩, h4b.2.2.1,
      h4b.2.2.2.2⟩

end QOU.BraidsAndKnots.ShapedTetrahedraScAndNonAbelianStokes

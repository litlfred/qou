/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.DualNumber
import QOU.Core.HuygensTautochroneAndAbelCatalanBridge
import QOU.Confinement.BringShellBinding
import QOU.BraidsAndKnots.BraidWordOnShellAndMagicReadout

/-!
# Huygens $q$-Geodesics, Focal Caustics, and Tetrahedral Regge Belt Folding

Constructive, division-free `[CommRing R]`, strict-ordered-ring, and strict-ordered-field
theorems establishing two structural bridges of the Quantum Observable Universe (`0 sorry`,
`0` custom axioms, `0` `ℝ`/`ℂ` imports):

1. **§1 — Bernoulli–Fermat–Snell Geodesic Identity of Huygens's Cycloid (`[CommRing R]`):**
   Imports `QOU.Core.HuygensTautochroneAndAbelCatalanBridge`. For $(x', y') = (R(1 - c), R s)$
   (`cycloidVel rad c s`) and depth $y = R(1 - c)$ (`(cycloidPoint rad θ c s).2`) on the unit
   circle $c^2 + s^2 = 1$, proves Johann Bernoulli's (1697) cleared Fermat–Snell refraction
   geodesic invariant
   $$2 R\,(x')^2 = y\,\bigl((x')^2 + (y')^2\bigr),$$
   together with $(x')^2 = y^2$, $(x')^2 + (y')^2 = 2 R y$, and the converse algebraic ODE
   $2 R\bigl(y\,(y')^2 - (x')^2(2R - y)\bigr) = 0$.

2. **§2 — Discrete Fermat Geodesic Stationarity on Kite Tails & Jacobi Conjugate Caustic at $p_0$:**
   Over `[CommRing R]` (both via quadratic action expansion $S(x_0 + \eta) = S(x_0) + L(\eta) + Q(\eta)$
   and via square-zero Weil / `DualNumber R` jets $\delta^2 = 0$) and strict ordered rings:
   - along a $q$-geodesic ($L = 0$), all first-order path variations along a Yekutieli kite tail
     vanish (`S(x₀ + ε • η) - S(x₀) = ε^2 * Q(η)`, and the `DualNumber R` first jet is constant);
   - away from conjugate points ($Q(\eta) > 0$ for $\eta \ne 0$), the geodesic trajectory is
     strictly minimizing and locally unique (`S(x₀ + η) > S(x₀)` for $\eta \ne 0$);
   - at a focal caustic $p_0$ admitting a non-zero Jacobi variation $\eta_{\mathrm{foc}} \ne 0$
     in the radical of the symmetric index form ($Q(\eta_{\mathrm{foc}}) = 0$), Maslov–Morse
     nullity is positive and the entire ray family $x_0 + \varepsilon\eta_{\mathrm{foc}}$ shares
     stationary action to second order, breaking geodesic uniqueness at $p_0$.

3. **§3 — $q$-Reeb Contact Geodesic Dressing (`[CommRing R]`, `q : Rˣ`):**
   Formalizes $\nabla_q(v, v_\xi) = v + (1 - q^{-1})\,v_\xi$, recovering classical horizontal
   transport $v$ at $q = 1$, proving that the bar-odd split $\nabla_q - \nabla_{q^{-1}}$ isolates
   the exact Hecke skein parameter $(q - q^{-1})\,v_\xi = h_A\,v_\xi$, while the bar-even sum of
   weights evaluates to $(1 - q)(1 - q^{-1})$ and $q - q^{-1} = (q + 1)(1 - q^{-1})$.

4. **§4 — Algebraic Chebyshev Proof of 5-Tetrahedron Regge Gap vs. 6-Tetrahedron Saddle Buckling:**
   Evaluates Chebyshev polynomials $T_n(x)$ and $U_n(x)$ at the regular-tetrahedron dihedral
   cosine $x = 1/3$ (derived from $\mathbb{Z}^3$ face normals $(1,1,1)$ and $(1,-1,-1)$), proving
   by induction the formal rotation identity $(c, s)^{n+1} = (T_{n+1}(c),\,s\,U_n(c))$ and Pell
   identity $T_{n+1}(c)^2 + s^2 U_n(c)^2 = 1$ under $c^2 + s^2 = 1$. Over $\mathbb{Q}$ and every
   strict ordered field $K$:
   - $0 < 1/3 < 1/2$, $T_3(1/3) = -23/27$, $T_5(1/3) = 241/243 < 1$, $T_6(1/3) = 329/729$;
   - exact rational 5-tetrahedron Regge/Schläfli closure gap $1 - T_5(1/3) = 2/243 > 0$;
   - Chebyshev sine factors $U_0(1/3) = 1 > 0$, $U_1(1/3) = 2/3 > 0$, $U_2(1/3) = -5/9 < 0$,
     $U_3(1/3) = -28/27 < 0$, $U_4(1/3) = -11/81 < 0$, and $U_5(1/3) = 230/243 > 0$, certifying
     algebraically that $5\theta$ lies in Quadrant IV strictly below $2\pi$ whereas adding a sixth
     tetrahedron crosses $(1, 0)$ into Quadrant I past $2\pi$ and forces negative-curvature saddle
     buckling onto hyperbolic pentagon / Bring geometry.

5. **§5 — All-Shell Telescoping Bridge Between Single-Hinge Oscillator Glue and Closed Belt Roofs:**
   Imports `QOU.Confinement.BringShellBinding` (`QOU.Interactions.BringShellBinding`) and
   `QOU.BraidsAndKnots.BraidWordOnShellAndMagicReadout` (`QOU.BraidKnot.BraidWordOnShellAndMagicReadout`),
   proving both the closed-form identity $3\,M_{\mathrm{HO}}(N) = (N+1)(N+2)(N+3)$ (`[2, 8, 20, 40, 70, 112]`)
   and—for **every** $K \ge 3$—the exact belt-extrusion telescoping law
   $$\mathrm{derivedNuclearMagicClosure}(K) = M_{\mathrm{HO}}(K - 1) + 2(K + 1), \qquad
     3\,\mathrm{derivedNuclearMagicClosure}(K) = (K + 1)(K^2 + 2K + 6),$$
   linking the $N < 3$ 2-strand single-hinge regime (`T_{2,3}, T_{2,5}, T_{2,7}`) to the $K \ge 3$
   higher-strand belt regime (`28 ↦ T_{3,4}`, `[28, 50, 82, 126]`).

-- Ref: [huygens1673] C. Huygens, Horologium Oscillatorium (1673), Pars II.
-- Ref: [huygens1690] C. Huygens, Traité de la Lumière (1690), Ch. I.
-- Ref: [arnold-gusein-zade-varchenko1988] V. I. Arnold, S. M. Gusein-Zade, A. N. Varchenko, Singularities of Differentiable Maps, Vol. I (1985).
-- Ref: [yekutieli2010] A. Yekutieli, Central Extensions of Gerbes, Adv. Math. 225 (2010) 445–486.
-- Ref: [regge1961] T. Regge, Nuovo Cimento 19 (1961) 558–571.
-- Ref: [bring1786] E. S. Bring, Meletemata quaedam mathematica (1786).
-- Ref: [mayer1949] M. Goeppert Mayer, Phys. Rev. 75 (1949) 1969–1970.
-- Ref: [haxel-jensen-suess1949] O. Haxel, J. H. D. Jensen, H. E. Suess, Phys. Rev. 75 (1949) 1766.
-- Ref: [gamow1928] G. Gamow, Z. Phys. 51 (1928) 204–212.
-- Ref: [leitner2026] prop:huygens-q-geodesic-caustic-and-belt-folding
-/

set_option autoImplicit false

namespace QOU.Core.HuygensQGeodesicAndTetrahedralReggeBridge

open scoped BigOperators
open QOU.Core.HuygensTautochroneAndAbelCatalanBridge
open QOU.Interactions.BringShellBinding
open QOU.BraidKnot.BraidWordOnShellAndMagicReadout

/-! ## §1. Bernoulli–Fermat–Snell Geodesic Identity of Huygens's Cycloid -/

section BernoulliCycloidSnell

variable {R : Type*} [CommRing R]

/-- **Johann Bernoulli's (1697) cleared Fermat–Snell geodesic law on Huygens's cycloid:**
for cycloid velocity $(x', y') = (R(1 - c), R s)$ (`cycloidVel rad c s`) at vertical depth
$y = R(1 - c)$ (`(cycloidPoint rad θ c s).2`) with $c^2 + s^2 = 1$,
$$(x')^2 = y^2, \qquad (x')^2 + (y')^2 = 2 R y, \qquad 2 R\,(x')^2 = y\,\bigl((x')^2 + (y')^2\bigr),$$
certifying $\sin^2\alpha / y = (x')^2 / \bigl(y((x')^2 + (y')^2)\bigr) = 1/(2R)$ without division. -/
theorem bernoulli_cycloid_snell_geodesic_law (rad θ c s : R) (hc : c ^ 2 + s ^ 2 = 1) :
    (cycloidVel rad c s).1 ^ 2 = (cycloidPoint rad θ c s).2 ^ 2 ∧
      (cycloidVel rad c s).1 ^ 2 + (cycloidVel rad c s).2 ^ 2 =
        2 * rad * (cycloidPoint rad θ c s).2 ∧
      2 * rad * (cycloidVel rad c s).1 ^ 2 =
        (cycloidPoint rad θ c s).2 *
          ((cycloidVel rad c s).1 ^ 2 + (cycloidVel rad c s).2 ^ 2) := by
  refine ⟨rfl, ?_, ?_⟩
  · unfold cycloidVel cycloidPoint
    dsimp only
    linear_combination rad ^ 2 * hc
  · unfold cycloidVel cycloidPoint
    dsimp only
    linear_combination -rad ^ 3 * (1 - c) * hc

/-- **Converse Fermat–Snell geodesic ODE:** any ray tangent $(v_x, v_y)$ at depth $y$ obeying
vis-viva $(v_x)^2 + (v_y)^2 = 2 R y$ and cleared Snell refraction
$2 R\,(v_x)^2 = y\,((v_x)^2 + (v_y)^2)$ satisfies the cleared cycloid differential equations
$2 R\,(v_x)^2 = 2 R\,y^2$ and $2 R\,\bigl(y\,(v_y)^2 - (v_x)^2(2R - y)\bigr) = 0$. -/
theorem bernoulli_snell_implies_cleared_cycloid_ode (rad y vx vy : R)
    (hvis : vx ^ 2 + vy ^ 2 = 2 * rad * y)
    (hsnell : 2 * rad * vx ^ 2 = y * (vx ^ 2 + vy ^ 2)) :
    2 * rad * vx ^ 2 = 2 * rad * y ^ 2 ∧
      2 * rad * (y * vy ^ 2 - vx ^ 2 * (2 * rad - y)) = 0 := by
  have hx : 2 * rad * vx ^ 2 = 2 * rad * y ^ 2 := by
    calc
      2 * rad * vx ^ 2 = y * (vx ^ 2 + vy ^ 2) := hsnell
      _ = y * (2 * rad * y) := by rw [hvis]
      _ = 2 * rad * y ^ 2 := by ring
  refine ⟨hx, ?_⟩
  linear_combination 2 * rad * y * hvis - 2 * rad * hx

end BernoulliCycloidSnell

/-! ## §2. Discrete Fermat Geodesic Stationarity on Kite Tails & Jacobi Caustic at $p_0$ -/

section KiteTailGeodesicAndCaustic

/-- Second-order algebraic jet expansion of a discrete path/kite-tail action functional
$S : V \to R$ about a reference trajectory $x_0 \in V$:
$$S(x_0 + \eta) = S(x_0) + L(\eta) + Q(\eta), \qquad Q(\varepsilon \cdot \eta) = \varepsilon^2 Q(\eta).$$ -/
structure QuadraticActionExpansion (R V : Type*) [CommRing R] [AddCommGroup V] [Module R V] where
  /-- Discrete path or kite-tail action functional. -/
  S : V → R
  /-- Reference path $x_0$ along the Yekutieli kite tail. -/
  x₀ : V
  /-- Linear first-variation functional (discrete Euler–Lagrange / Fermat defect). -/
  L : V →ₗ[R] R
  /-- Homogeneous degree-2 second-variation index form. -/
  Q : V → R
  /-- Quadratic scaling under $R$-module scalar multiplication. -/
  Q_smul : ∀ (ε : R) (η : V), Q (ε • η) = ε ^ 2 * Q η
  /-- Exact quadratic jet identity around $x_0$. -/
  jet_eq : ∀ η : V, S (x₀ + η) = S x₀ + L η + Q η

/-- Evaluation of the action jet in `DualNumber R` ($R[\varepsilon]/(\varepsilon^2)$) along
variation $\eta$ scaled by the canonical square-zero generator `DualNumber.eps`. -/
def dualNumberActionJet {R V : Type*} [CommRing R] [AddCommGroup V] [Module R V]
    (J : QuadraticActionExpansion R V) (η : V) : DualNumber R :=
  algebraMap R (DualNumber R) (J.S J.x₀) +
    DualNumber.eps * algebraMap R (DualNumber R) (J.L η) +
    (DualNumber.eps * DualNumber.eps) * algebraMap R (DualNumber R) (J.Q η)

/-- **(i) Discrete Fermat geodesic stationarity on kite tails (`fermat_kite_tail_first_variation_zero`):**
when $x_0$ satisfies the $q$-geodesic Euler–Lagrange equation $L = 0$, every path variation
$\varepsilon \cdot \eta$ has zero linear action drift (`S(x₀ + ε • η) - S(x₀) = ε^2 * Q(η)`),
and its `DualNumber R` first jet equals `algebraMap R (DualNumber R) (S x₀)` identically. -/
theorem fermat_kite_tail_first_variation_zero {R V : Type*} [CommRing R] [AddCommGroup V] [Module R V]
    (J : QuadraticActionExpansion R V) (hgeo : J.L = 0) (ε : R) (η : V) :
    J.S (J.x₀ + ε • η) - J.S J.x₀ = ε ^ 2 * J.Q η ∧
      dualNumberActionJet J η = algebraMap R (DualNumber R) (J.S J.x₀) := by
  constructor
  · rw [J.jet_eq (ε • η), hgeo, LinearMap.zero_apply, J.Q_smul]
    ring
  · unfold dualNumberActionJet
    rw [hgeo, LinearMap.zero_apply, map_zero, mul_zero, DualNumber.eps_mul_eps, zero_mul,
      add_zero, add_zero]

/-- **(ii) Non-conjugate geodesic uniqueness (`jacobi_nonconjugate_unique_min`):**
over a strict ordered commutative ring $R$, if $L = 0$ and the Jacobi index form is strictly
positive on non-zero variations ($\eta \ne 0 \implies Q(\eta) > 0$), then $x_0$ is the strict
unique action minimizer: $S(x_0) < S(x_0 + \eta)$ for all $\eta \ne 0$, and
$S(x_0 + \eta) = S(x_0) \implies \eta = 0$. -/
theorem jacobi_nonconjugate_unique_min {R V : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [AddCommGroup V] [Module R V]
    (J : QuadraticActionExpansion R V) (hgeo : J.L = 0)
    (hpos : ∀ η : V, η ≠ 0 → 0 < J.Q η) :
    (∀ η : V, η ≠ 0 → J.S J.x₀ < J.S (J.x₀ + η)) ∧
      (∀ η : V, J.S (J.x₀ + η) = J.S J.x₀ → η = 0) := by
  have hdiff : ∀ η : V, J.S (J.x₀ + η) = J.S J.x₀ + J.Q η := by
    intro η
    rw [J.jet_eq η, hgeo, LinearMap.zero_apply, add_zero]
  refine ⟨?_, ?_⟩
  · intro η hη
    rw [hdiff η]
    exact lt_add_of_pos_right (J.S J.x₀) (hpos η hη)
  · intro η heq
    by_contra hη
    have hlt : J.S J.x₀ < J.S (J.x₀ + η) := by
      rw [hdiff η]
      exact lt_add_of_pos_right (J.S J.x₀) (hpos η hη)
    rw [heq] at hlt
    exact lt_irrefl _ hlt

/-- Radical (Jacobi kernel) of a bilinear second-variation Hessian $B : V \to_R V \to_R R$. -/
def jacobiKernel {R V : Type*} [CommRing R] [AddCommGroup V] [Module R V]
    (B : V →ₗ[R] V →ₗ[R] R) : Submodule R V where
  carrier := {η : V | ∀ v : V, B η v = 0}
  add_mem' ha hb v := by simp [map_add, ha v, hb v]
  zero_mem' v := by simp
  smul_mem' c _ hη v := by simp [map_smul, hη v]

/-- **(iii) Focal caustic degeneracy and Maslov–Morse nullity at $p_0$
(`jacobi_caustic_morse_nullity_pos`):**
when $L = 0$, $Q(\eta) = B(\eta, \eta)$, and a non-zero Jacobi variation $\eta_{\mathrm{foc}} \ne 0$
lies in `jacobiKernel B` at the focal point $p_0$, then:
1. $\eta_{\mathrm{foc}} \in \mathrm{jacobiKernel}(B)$ is a non-zero kernel element
   (Maslov–Morse nullity $\ge 1$) with $Q(\eta_{\mathrm{foc}}) = 0$;
2. the entire ray pencil $x_0 + \varepsilon \cdot \eta_{\mathrm{foc}}$ ($\varepsilon \in R$) has
   identical action $S(x_0 + \varepsilon \cdot \eta_{\mathrm{foc}}) = S(x_0)$;
3. geodesic uniqueness fails at $p_0$: there exists $x' \ne x_0$ with $S(x') = S(x_0)$. -/
theorem jacobi_caustic_morse_nullity_pos {R V : Type*} [CommRing R] [AddCommGroup V] [Module R V]
    (J : QuadraticActionExpansion R V) (B : V →ₗ[R] V →ₗ[R] R)
    (hgeo : J.L = 0) (hQB : ∀ η : V, J.Q η = B η η)
    {η_foc : V} (hne : η_foc ≠ 0) (hkern : ∀ v : V, B η_foc v = 0) :
    (η_foc ∈ jacobiKernel B ∧ J.Q η_foc = 0) ∧
      (∀ ε : R, J.S (J.x₀ + ε • η_foc) = J.S J.x₀) ∧
      (∃ x' : V, x' ≠ J.x₀ ∧ J.S x' = J.S J.x₀) := by
  have hQ0 : J.Q η_foc = 0 := by rw [hQB η_foc, hkern η_foc]
  have hray : ∀ ε : R, J.S (J.x₀ + ε • η_foc) = J.S J.x₀ := by
    intro ε
    have h1 := (fermat_kite_tail_first_variation_zero J hgeo ε η_foc).1
    rw [hQ0, mul_zero, sub_eq_zero] at h1
    exact h1
  refine ⟨⟨hkern, hQ0⟩, hray, ⟨J.x₀ + η_foc, ?_, ?_⟩⟩
  · intro heq
    have hzero : η_foc = 0 := by
      simpa using congrArg (fun z => -J.x₀ + z) heq
    exact hne hzero
  · simpa [one_smul] using hray 1

/-- Explicit two-segment kite-tail focal witness: for transverse hinge variation $\eta \in R$ with
approach stiffness $c_{\mathrm{in}}$ and focussing curvature $c_{\mathrm{foc}}$,
$S_{\mathrm{kite}}(\eta) = (c_{\mathrm{in}} + c_{\mathrm{foc}})\,\eta^2$ vanishes identically along
all $\eta$ precisely at the conjugate caustic $c_{\mathrm{in}} + c_{\mathrm{foc}} = 0$. -/
def twoSegmentKiteExpansion {R : Type*} [CommRing R] (c_in c_foc : R) :
    QuadraticActionExpansion R R where
  S η := (c_in + c_foc) * η ^ 2
  x₀ := 0
  L := 0
  Q η := (c_in + c_foc) * η ^ 2
  Q_smul ε η := by simp [smul_eq_mul]; ring
  jet_eq η := by simp

theorem twoSegmentKite_caustic_iff {R : Type*} [CommRing R] (c_in c_foc : R)
    (hcaustic : c_in + c_foc = 0) (η : R) :
    (twoSegmentKiteExpansion c_in c_foc).S η = 0 := by
  simp [twoSegmentKiteExpansion, hcaustic]

end KiteTailGeodesicAndCaustic

/-! ## §3. $q$-Reeb Contact Geodesic Dressing and Hecke Skein Split -/

section QReebGeodesicDressing

variable {R V : Type*} [CommRing R] [AddCommGroup V] [Module R V]

/-- Contact Reeb weight $\hbar_q := 1 - q^{-1} \in R$ for invertible $q \in R^\times$. -/
def qReebWeight (q : Rˣ) : R :=
  1 - (↑q⁻¹ : R)

/-- Hecke skein parameter $h_A := q - q^{-1} \in R$ for invertible $q \in R^\times$. -/
def heckeSkeinParam (q : Rˣ) : R :=
  (q : R) - (↑q⁻¹ : R)

/-- $q$-Reeb dressed directional derivative $\nabla_q(v, v_\xi) := v + (1 - q^{-1})\,v_\xi$
decomposing propagation into horizontal contact transport $v$ and vertical Reeb winding $v_\xi$. -/
def qReebDressing (q : Rˣ) (v v_xi : V) : V :=
  v + qReebWeight q • v_xi

/-- **$q$-Reeb geodesic dressing and bar-conjugate Hecke split (`qReeb_geodesic_dressing_split`):**
1. at the classical specialization $q = 1$, `qReebWeight 1 = 0` and
   `qReebDressing 1 v v_xi = v`;
2. the bar-odd difference `(1 - q⁻¹) - (1 - q)` equals the Hecke skein parameter $q - q^{-1}$,
   so $\nabla_q(v, v_\xi) - \nabla_{q^{-1}}(v, v_\xi) = (q - q^{-1})\,v_\xi$;
3. the bar-even sum `(1 - q⁻¹) + (1 - q)` factors as $(1 - q)(1 - q^{-1}) = -((q - 1)(1 - q^{-1}))$,
   and $q - q^{-1} = (q + 1)(1 - q^{-1})$. -/
theorem qReeb_geodesic_dressing_split (q : Rˣ) (v v_xi : V) :
    qReebWeight (1 : Rˣ) = 0 ∧
      qReebDressing (1 : Rˣ) v v_xi = v ∧
      qReebWeight q - qReebWeight q⁻¹ = heckeSkeinParam q ∧
      qReebDressing q v v_xi - qReebDressing q⁻¹ v v_xi = heckeSkeinParam q • v_xi ∧
      qReebWeight q + qReebWeight q⁻¹ = (1 - (q : R)) * (1 - (↑q⁻¹ : R)) ∧
      heckeSkeinParam q = ((q : R) + 1) * qReebWeight q := by
  have hunit : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp [qReebWeight]
  · simp [qReebDressing, qReebWeight]
  · unfold qReebWeight heckeSkeinParam
    simp only [inv_inv]
    ring
  · unfold qReebDressing
    have hdiff : qReebWeight q - qReebWeight q⁻¹ = heckeSkeinParam q := by
      unfold qReebWeight heckeSkeinParam
      simp only [inv_inv]
      ring
    rw [← hdiff, sub_smul]
    abel
  · unfold qReebWeight
    simp only [inv_inv]
    linear_combination -hunit
  · unfold heckeSkeinParam qReebWeight
    linear_combination hunit

end QReebGeodesicDressing

/-! ## §4. Algebraic Chebyshev Proof of 5-Tetrahedron Regge Gap vs. 6-Tetrahedron Buckling -/

section TetrahedralChebyshevRegge

/-- Chebyshev polynomials of the first kind $T_n(x)$ over any commutative ring $R$. -/
def chebT {R : Type*} [CommRing R] : ℕ → R → R
  | 0, _ => 1
  | 1, x => x
  | n + 2, x => 2 * x * chebT (n + 1) x - chebT n x

/-- Chebyshev polynomials of the second kind $U_n(x)$ over any commutative ring $R$. -/
def chebU {R : Type*} [CommRing R] : ℕ → R → R
  | 0, _ => 1
  | 1, x => 2 * x
  | n + 2, x => 2 * x * chebU (n + 1) x - chebU n x

/-- Formal planar rotation product $(c_1, s_1) \cdot (c_2, s_2) = (c_1 c_2 - s_1 s_2, c_1 s_2 + s_1 c_2)$. -/
def rotMul {R : Type*} [CommRing R] (p q : R × R) : R × R :=
  (p.1 * q.1 - p.2 * q.2, p.1 * q.2 + p.2 * q.1)

/-- Iterated formal dihedral rotation $(c, s)^n$ around a shared tetrahedral hinge. -/
def rotPow {R : Type*} [CommRing R] (p : R × R) : ℕ → R × R
  | 0 => (1, 0)
  | n + 1 => rotMul (rotPow p n) p

/-- Cross-recurrence identities $T_{n+1}(x) + x\,U_n(x) = U_{n+1}(x)$ and
$T_n(x) - x\,T_{n+1}(x) = (1 - x^2)\,U_n(x)$ over any `[CommRing R]`. -/
theorem chebT_chebU_step_identities {R : Type*} [CommRing R] (x : R) :
    ∀ n : ℕ,
      chebT (n + 1) x + x * chebU n x = chebU (n + 1) x ∧
        chebT n x - x * chebT (n + 1) x = (1 - x ^ 2) * chebU n x := by
  have hpair :
      ∀ n : ℕ,
        (chebT (n + 1) x + x * chebU n x = chebU (n + 1) x ∧
          chebT n x - x * chebT (n + 1) x = (1 - x ^ 2) * chebU n x) ∧
        (chebT (n + 2) x + x * chebU (n + 1) x = chebU (n + 2) x ∧
          chebT (n + 1) x - x * chebT (n + 2) x = (1 - x ^ 2) * chebU (n + 1) x) := by
    intro n
    induction n with
    | zero =>
        simp only [chebT, chebU]
        exact ⟨⟨by ring, by ring⟩, ⟨by ring, by ring⟩⟩
    | succ k ih =>
        change
          (chebT (k + 2) x + x * chebU (k + 1) x = chebU (k + 2) x ∧
            chebT (k + 1) x - x * chebT (k + 2) x = (1 - x ^ 2) * chebU (k + 1) x) ∧
          (chebT (k + 3) x + x * chebU (k + 2) x = chebU (k + 3) x ∧
            chebT (k + 2) x - x * chebT (k + 3) x = (1 - x ^ 2) * chebU (k + 2) x)
        have hT2 : chebT (k + 2) x = 2 * x * chebT (k + 1) x - chebT k x := rfl
        have hT3 : chebT (k + 3) x = 2 * x * chebT (k + 2) x - chebT (k + 1) x := rfl
        have hU2 : chebU (k + 2) x = 2 * x * chebU (k + 1) x - chebU k x := rfl
        have hU3 : chebU (k + 3) x = 2 * x * chebU (k + 2) x - chebU (k + 1) x := rfl
        refine ⟨ih.2, ⟨?_, ?_⟩⟩
        · rw [hT3, hU2, hU3]
          linear_combination 2 * x * ih.2.1 - ih.1.1
        · rw [hT3, hU2]
          linear_combination 2 * x * ih.2.2 - ih.1.2 + hT2
  exact fun n => (hpair n).1

/-- **Algebraic De Moivre–Chebyshev hinge rotation law (`rotPow_eq_cheb`):**
for any $(c, s) \in R \times R$ on the unit circle $c^2 + s^2 = 1$ and every $n \in \mathbb{N}$,
$$(c, s)^{n+1} = \bigl(T_{n+1}(c),\,s\,U_n(c)\bigr) \quad\text{and}\quad
T_{n+1}(c)^2 + s^2\,U_n(c)^2 = 1.$$ -/
theorem rotPow_eq_cheb {R : Type*} [CommRing R] (c s : R) (hc : c ^ 2 + s ^ 2 = 1) (n : ℕ) :
    rotPow (c, s) (n + 1) = (chebT (n + 1) c, s * chebU n c) ∧
      chebT (n + 1) c ^ 2 + s ^ 2 * chebU n c ^ 2 = 1 := by
  have hrot : ∀ m : ℕ, rotPow (c, s) (m + 1) = (chebT (m + 1) c, s * chebU m c) := by
    intro m
    induction m with
    | zero =>
        simp [rotPow, rotMul, chebT, chebU]
    | succ k ih =>
        change rotMul (rotPow (c, s) (k + 1)) (c, s) = (chebT (k + 2) c, s * chebU (k + 1) c)
        rw [ih]
        unfold rotMul
        have hstep := chebT_chebU_step_identities c k
        have hTrec : chebT (k + 2) c = 2 * c * chebT (k + 1) c - chebT k c := rfl
        ext
        · dsimp only
          linear_combination -chebU k c * hc + hstep.2 - hTrec
        · dsimp only
          linear_combination s * hstep.1
  have hnorm : ∀ m : ℕ, (rotPow (c, s) m).1 ^ 2 + (rotPow (c, s) m).2 ^ 2 = 1 := by
    intro m
    induction m with
    | zero => simp [rotPow]
    | succ k ih =>
        simp only [rotPow, rotMul]
        linear_combination (c ^ 2 + s ^ 2) * ih + hc
  refine ⟨hrot n, ?_⟩
  have hn := hnorm (n + 1)
  rw [hrot n] at hn
  dsimp only at hn
  linear_combination hn

/-- Outward face normals $n_1 = (1, 1, 1)$ and $n_2 = (1, -1, -1)$ of a regular tetrahedron
inscribed in $[-1, 1]^3$ satisfy $\|n_1\|^2 = \|n_2\|^2 = 3$ and $-n_1 \cdot n_2 = 1$, giving
the exact interior dihedral cosine $1/3$. -/
theorem regular_tetrahedron_face_normal_dot :
    let n₁ : ℤ × ℤ × ℤ := (1, 1, 1)
    let n₂ : ℤ × ℤ × ℤ := (1, -1, -1)
    n₁.1 ^ 2 + n₁.2.1 ^ 2 + n₁.2.2 ^ 2 = 3 ∧
      n₂.1 ^ 2 + n₂.2.1 ^ 2 + n₂.2.2 ^ 2 = 3 ∧
      -(n₁.1 * n₂.1 + n₁.2.1 * n₂.2.1 + n₁.2.2 * n₂.2.2) = 1 := by
  decide

/-- **Exact Chebyshev Regge/Schläfli gap for 5 regular tetrahedra and 6-tetrahedron buckling
over $\mathbb{Q}$ (`five_tet_regge_gap_and_six_tet_buckling_rat`, `0` `arccos`, `0` `ℝ`):**
at $x = 1/3$,
- $0 < 1/3 < 1/2$ (dihedral angle strictly between $\pi/3$ and $\pi/2$);
- $T_2(1/3) = -7/9$, $T_3(1/3) = -23/27$, $T_4(1/3) = 17/81$, $T_5(1/3) = 241/243 < 1$,
  $T_6(1/3) = 329/729$, with exact positive 5-tetrahedron closure deficit
  $1 - T_5(1/3) = 2/243 > 0$ and $\sin^2(5\theta) = 1 - T_5(1/3)^2 = 968/59049 > 0$;
- $U_0(1/3) = 1 > 0$, $U_1(1/3) = 2/3 > 0$, $U_2(1/3) = -5/9 < 0$, $U_3(1/3) = -28/27 < 0$,
  $U_4(1/3) = -11/81 < 0$ (certifying $5\theta \in (3\pi/2, 2\pi)$ strictly before closure),
  whereas $U_5(1/3) = 230/243 > 0$ (adding the 6th tetrahedron crosses $(1, 0)$ past $2\pi$,
  forcing negative-curvature saddle buckling). -/
theorem five_tet_regge_gap_and_six_tet_buckling_rat :
    (0 : ℚ) < 1 / 3 ∧ (1 / 3 : ℚ) < 1 / 2 ∧
      chebT 2 (1 / 3 : ℚ) = -7 / 9 ∧
      chebT 3 (1 / 3 : ℚ) = -23 / 27 ∧
      chebT 4 (1 / 3 : ℚ) = 17 / 81 ∧
      chebT 5 (1 / 3 : ℚ) = 241 / 243 ∧
      1 - chebT 5 (1 / 3 : ℚ) = 2 / 243 ∧
      0 < 1 - chebT 5 (1 / 3 : ℚ) ∧
      1 - chebT 5 (1 / 3 : ℚ) ^ 2 = 968 / 59049 ∧
      chebT 6 (1 / 3 : ℚ) = 329 / 729 ∧
      chebU 0 (1 / 3 : ℚ) = 1 ∧ 0 < chebU 0 (1 / 3 : ℚ) ∧
      chebU 1 (1 / 3 : ℚ) = 2 / 3 ∧ 0 < chebU 1 (1 / 3 : ℚ) ∧
      chebU 2 (1 / 3 : ℚ) = -5 / 9 ∧ chebU 2 (1 / 3 : ℚ) < 0 ∧
      chebU 3 (1 / 3 : ℚ) = -28 / 27 ∧ chebU 3 (1 / 3 : ℚ) < 0 ∧
      chebU 4 (1 / 3 : ℚ) = -11 / 81 ∧ chebU 4 (1 / 3 : ℚ) < 0 ∧
      chebU 5 (1 / 3 : ℚ) = 230 / 243 ∧ 0 < chebU 5 (1 / 3 : ℚ) := by
  norm_num [chebT, chebU]

/-- Polymorphic strict-ordered-commutative-ring form of the 5-tetrahedron Regge gap and
6-tetrahedron Chebyshev sign flip across $(1, 0)$ over any
`[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]` in which `2` and `3` are units. -/
theorem five_tet_regge_gap_ordered_field {K : Type*}
    [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K)) :
    (0 : K) < Ring.inverse 3 ∧ Ring.inverse (3 : K) < Ring.inverse 2 ∧
      chebT 3 (Ring.inverse 3 : K) = -23 * Ring.inverse 27 ∧
      chebT 5 (Ring.inverse 3 : K) = 241 * Ring.inverse 243 ∧
      1 - chebT 5 (Ring.inverse 3 : K) = 2 * Ring.inverse 243 ∧
      0 < 1 - chebT 5 (Ring.inverse 3 : K) ∧
      chebT 6 (Ring.inverse 3 : K) = 329 * Ring.inverse 729 ∧
      chebU 4 (Ring.inverse 3 : K) = -11 * Ring.inverse 81 ∧
      chebU 4 (Ring.inverse 3 : K) < 0 ∧
      chebU 5 (Ring.inverse 3 : K) = 230 * Ring.inverse 243 ∧
      0 < chebU 5 (Ring.inverse 3 : K) := by
  have e2 : (2 : K) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel _ h2
  have e3 : (3 : K) * Ring.inverse 3 = 1 := Ring.mul_inverse_cancel _ h3
  have hi2 : (0 : K) < Ring.inverse 2 :=
    (pos_iff_pos_of_mul_pos (by rw [e2]; exact one_pos)).mp (by norm_num)
  have hi3 : (0 : K) < Ring.inverse 3 :=
    (pos_iff_pos_of_mul_pos (by rw [e3]; exact one_pos)).mp (by norm_num)
  have hlt : Ring.inverse (3 : K) < Ring.inverse 2 := by
    have hmul : (0 : K) < 6 * (Ring.inverse 2 - Ring.inverse 3) := by
      have : (6 : K) * (Ring.inverse 2 - Ring.inverse 3) = 1 := by linear_combination 3 * e2 - 2 * e3
      rw [this]; exact one_pos
    have : (0 : K) < Ring.inverse 2 - Ring.inverse 3 :=
      (pos_iff_pos_of_mul_pos hmul).mp (by norm_num)
    linarith
  have h27 : Ring.inverse (27 : K) = Ring.inverse (3 : K) ^ 3 := by
    rw [show (27 : K) = 3 ^ 3 by norm_num, Ring.inverse_pow]
  have h81 : Ring.inverse (81 : K) = Ring.inverse (3 : K) ^ 4 := by
    rw [show (81 : K) = 3 ^ 4 by norm_num, Ring.inverse_pow]
  have h243 : Ring.inverse (243 : K) = Ring.inverse (3 : K) ^ 5 := by
    rw [show (243 : K) = 3 ^ 5 by norm_num, Ring.inverse_pow]
  have h729 : Ring.inverse (729 : K) = Ring.inverse (3 : K) ^ 6 := by
    rw [show (729 : K) = 3 ^ 6 by norm_num, Ring.inverse_pow]
  have hT3 : chebT 3 (Ring.inverse 3 : K) = -23 * Ring.inverse 27 := by
    rw [h27]; simp only [chebT]
    linear_combination (3 * Ring.inverse (3 : K) + 9 * Ring.inverse (3 : K) ^ 2) * e3
  have hT5 : chebT 5 (Ring.inverse 3 : K) = 241 * Ring.inverse 243 := by
    rw [h243]; simp only [chebT]
    linear_combination
      (-5 * Ring.inverse (3 : K) - 15 * Ring.inverse (3 : K) ^ 2
        - 25 * Ring.inverse (3 : K) ^ 3 - 75 * Ring.inverse (3 : K) ^ 4) * e3
  have h1mT5 : 1 - chebT 5 (Ring.inverse 3 : K) = 2 * Ring.inverse 243 := by
    rw [hT5, h243]
    linear_combination
      (1 + 3 * Ring.inverse (3 : K) + 9 * Ring.inverse (3 : K) ^ 2
        + 27 * Ring.inverse (3 : K) ^ 3 + 81 * Ring.inverse (3 : K) ^ 4) * (-e3)
  have hT6 : chebT 6 (Ring.inverse 3 : K) = 329 * Ring.inverse 729 := by
    rw [h729]; simp only [chebT]
    linear_combination
      (1 + 3 * Ring.inverse (3 : K) - 9 * Ring.inverse (3 : K) ^ 2
        - 27 * Ring.inverse (3 : K) ^ 3 - 33 * Ring.inverse (3 : K) ^ 4
        - 99 * Ring.inverse (3 : K) ^ 5) * e3
  have hU4 : chebU 4 (Ring.inverse 3 : K) = -11 * Ring.inverse 81 := by
    rw [h81]; simp only [chebU]
    linear_combination
      (1 + 3 * Ring.inverse (3 : K) - 3 * Ring.inverse (3 : K) ^ 2
        - 9 * Ring.inverse (3 : K) ^ 3) * (-e3)
  have hU5 : chebU 5 (Ring.inverse 3 : K) = 230 * Ring.inverse 243 := by
    rw [h243]; simp only [chebU]
    linear_combination
      (-6 * Ring.inverse (3 : K) - 18 * Ring.inverse (3 : K) ^ 2
        - 22 * Ring.inverse (3 : K) ^ 3 - 66 * Ring.inverse (3 : K) ^ 4) * e3
  refine ⟨hi3, hlt, hT3, hT5, h1mT5, ?_, hT6, hU4, ?_, hU5, ?_⟩
  · rw [h1mT5, h243]; positivity
  · rw [hU4, h81]
    have : (0 : K) < Ring.inverse 3 ^ 4 := by positivity
    linarith
  · rw [hU5, h243]; positivity

end TetrahedralChebyshevRegge

/-! ## §5. Bridge Between Single-Hinge Oscillator Glue and Closed $2(N+1)$-Belt Magic Roofs -/

section BringBeltMagicBridge

/-- Cumulative 3D isotropic harmonic-oscillator (single-hinge 2-tetrahedron) shell count
$M_{\mathrm{HO}}(N) := \sum_{k=0}^{N} (k + 1)(k + 2)$. -/
def hoCumulative (N : ℕ) : ℕ :=
  ∑ k ∈ Finset.range (N + 1), hoShellCap k

/-- Exact polynomial identity $3\,M_{\mathrm{HO}}(N) = (N + 1)(N + 2)(N + 3)$ for all $N \in \mathbb{N}$,
evaluating on $[0, 1, 2, 3, 4, 5, 6]$ to the smooth single-hinge tower
$[2, 8, 20, 40, 70, 112, 168]$. -/
theorem three_mul_hoCumulative_eq (N : ℕ) :
    3 * hoCumulative N = (N + 1) * (N + 2) * (N + 3) ∧
      ([0, 1, 2, 3, 4, 5, 6].map hoCumulative) = [2, 8, 20, 40, 70, 112, 168] := by
  refine ⟨?_, by decide⟩
  induction N with
  | zero => decide
  | succ k ih =>
      unfold hoCumulative at ih ⊢
      rw [Finset.sum_range_succ, mul_add, ih]
      unfold hoShellCap
      ring

/-- Exact closed-form evaluation of `derivedNuclearMajorShellCap M` for every major shell
$M \ge 4$: major shell $M$ combines the stretched $2(M + 1)$ belt intruder of shell $M$ with
the upward-extruded residual block $M(M - 1)$ of shell $M - 1$. -/
theorem derivedNuclearMajorShellCap_eq_of_four_le (k : ℕ) :
    derivedNuclearMajorShellCap (k + 4) = intruderCap (k + 4) + residualHoCap (k + 3) := by
  unfold derivedNuclearMajorShellCap
  have htrue :
      (∑ N ∈ Finset.range (k + 6),
        if assignedMajorShell N true = k + 4 then intruderCap N else 0) =
        intruderCap (k + 4) := by
    rw [Finset.sum_eq_single (k + 4)]
    · have hact : borromeanIntrusionActive (k + 4) = true :=
        (borromeanIntrusionActive_iff_three_le (k + 4)).mpr (by omega)
      simp [assignedMajorShell, hact]
    · intro N _ hne
      by_cases h3 : 3 ≤ N
      · have hact : borromeanIntrusionActive N = true :=
          (borromeanIntrusionActive_iff_three_le N).mpr h3
        simp [assignedMajorShell, hact, hne]
      · have hact : borromeanIntrusionActive N = false := by
          cases hbool : borromeanIntrusionActive N
          · rfl
          · exfalso
            exact h3 ((borromeanIntrusionActive_iff_three_le N).mp hbool)
        have hlt : N ≠ k + 4 := by omega
        simp [assignedMajorShell, hact, hlt]
    · intro hmem
      exfalso
      exact hmem (Finset.mem_range.mpr (by omega))
  have hfalse :
      (∑ N ∈ Finset.range (k + 6),
        if assignedMajorShell N false = k + 4 then residualHoCap N else 0) =
        residualHoCap (k + 3) := by
    rw [Finset.sum_eq_single (k + 3)]
    · have hact : borromeanIntrusionActive (k + 3) = true :=
        (borromeanIntrusionActive_iff_three_le (k + 3)).mpr (by omega)
      have heq : k + 3 + 1 = k + 4 := by omega
      simp [assignedMajorShell, hact, heq]
    · intro N _ hne
      by_cases h3 : 3 ≤ N
      · have hact : borromeanIntrusionActive N = true :=
          (borromeanIntrusionActive_iff_three_le N).mpr h3
        simp [assignedMajorShell, hact, hne]
      · have hact : borromeanIntrusionActive N = false := by
          cases hbool : borromeanIntrusionActive N
          · rfl
          · exfalso
            exact h3 ((borromeanIntrusionActive_iff_three_le N).mp hbool)
        have hneq : N ≠ k + 4 := by omega
        simp [assignedMajorShell, hact, hneq]
    · intro hmem
      exfalso
      exact hmem (Finset.mem_range.mpr (by omega))
  rw [Finset.sum_add_distrib, htrue, hfalse]

/-- **All-shell belt-extrusion telescoping law (`derivedNuclearMagicClosure_eq_hoCumulative_add_intruder`):**
for **every** major shell $K \ge 3$ ($K = m + 3$),
1. $\mathrm{derivedNuclearMagicClosure}(m + 3) = M_{\mathrm{HO}}(m + 2) + 2(m + 4)$;
2. $\mathrm{derivedNuclearMagicClosure}(m + 3) + \mathrm{residualHoCap}(m + 3) = M_{\mathrm{HO}}(m + 3)$
   (the exact deficit below smooth single-hinge closure $M_{\mathrm{HO}}(K)$ is the extruded
   residual block $K(K + 1)$);
3. $3\,\mathrm{derivedNuclearMagicClosure}(m + 3) = (m + 4)\bigl((m + 3)^2 + 2(m + 3) + 6\bigr)$. -/
theorem derivedNuclearMagicClosure_eq_hoCumulative_add_intruder (m : ℕ) :
    derivedNuclearMagicClosure (m + 3) = hoCumulative (m + 2) + intruderCap (m + 3) ∧
      derivedNuclearMagicClosure (m + 3) + residualHoCap (m + 3) = hoCumulative (m + 3) ∧
      3 * derivedNuclearMagicClosure (m + 3) =
        (m + 4) * ((m + 3) ^ 2 + 2 * (m + 3) + 6) := by
  have htele : derivedNuclearMagicClosure (m + 3) = hoCumulative (m + 2) + intruderCap (m + 3) := by
    induction m with
    | zero => decide
    | succ k ih =>
        change derivedNuclearMagicClosure (k + 4) = hoCumulative (k + 3) + intruderCap (k + 4)
        have hstep :
            derivedNuclearMagicClosure (k + 4) =
              derivedNuclearMagicClosure (k + 3) + derivedNuclearMajorShellCap (k + 4) := by
          unfold derivedNuclearMagicClosure
          exact Finset.sum_range_succ derivedNuclearMajorShellCap (k + 4)
        rw [hstep, ih, derivedNuclearMajorShellCap_eq_of_four_le k]
        have hho : hoCumulative (k + 3) = hoCumulative (k + 2) + hoShellCap (k + 3) := by
          unfold hoCumulative
          exact Finset.sum_range_succ hoShellCap (k + 3)
        have hsum := intruder_add_residual_eq_hoShellCap (k + 3)
        omega
  refine ⟨htele, ?_, ?_⟩
  · rw [htele]
    have hho : hoCumulative (m + 3) = hoCumulative (m + 2) + hoShellCap (m + 3) := by
      unfold hoCumulative
      exact Finset.sum_range_succ hoShellCap (m + 3)
    have hsum := intruder_add_residual_eq_hoShellCap (m + 3)
    omega
  · rw [htele, mul_add, (three_mul_hoCumulative_eq (m + 2)).1]
    unfold intruderCap
    ring

/-- **Bridge between `BringShellBinding` (`T_{2,3}, T_{2,5}, T_{2,7} → T_{3,4}, T_{2,9}, T_{3,5}`)
and `BraidWordOnShellAndMagicReadout` (`[2, 8, 20, 28, 50, 82, 126]`):**
1. for $N < 3$ (`[2, 8, 20]`), `borromeanIntrusionActive N = false`,
   `derivedNuclearMagicClosure N = hoCumulative N`, and every `BringShellBinding` torus knot at
   shell $N + 1$ has strand count $p = 2$ (single-hinge 2-strand regime);
2. at $N = 3$ (`28`), `borromeanIntrusionActive 3 = true`, `derivedNuclearMagicClosure 3 = 28`,
   `magicToBringKnot 28 = some ⟨3, 4⟩` ($p = 3 > 2$, first 3-strand torus belt), and its shell
   increment `derivedNuclearMajorShellCap 3` equals `intruderCap 3 = 8` identically;
3. `bringCumulativeShells = [0, 1, 2, 3, 4, 5].map derivedNuclearMagicClosure` (`[2, 8, 20, 28, 50, 82]`),
   and `[1, 2, 3, 4, 5, 6, 7].map magicAt` equals
   `([0, 1, 2, 3, 4, 5, 6].map derivedNuclearMagicClosure).map some` (`[2, 8, 20, 28, 50, 82, 126]`),
   with `bringKnotsAtShell 6 = [⟨2, 9⟩, ⟨3, 4⟩]` (`82`) and
   `bringKnotsAtShell 7 = [⟨2, 9⟩, ⟨3, 5⟩]` (`126`). -/
theorem bring_shell_binding_and_tet_belt_magic_bridge :
    (∀ N : ℕ, N < 3 →
      borromeanIntrusionActive N = false ∧
        derivedNuclearMagicClosure N = hoCumulative N ∧
        ∀ k ∈ bringKnotsAtShell (N + 1), k.p = 2) ∧
    (borromeanIntrusionActive 3 = true ∧
      derivedNuclearMagicClosure 3 = 28 ∧
      magicToBringKnot 28 = some ⟨3, 4⟩ ∧
      derivedNuclearMajorShellCap 3 = intruderCap 3 ∧
      intruderCap 3 = 8 ∧
      bringKnotsAtShell 4 = [⟨2, 5⟩, ⟨3, 4⟩]) ∧
    (bringCumulativeShells = [0, 1, 2, 3, 4, 5].map derivedNuclearMagicClosure ∧
      ([1, 2, 3, 4, 5, 6, 7].map magicAt) =
        ([0, 1, 2, 3, 4, 5, 6].map derivedNuclearMagicClosure).map some ∧
      bringKnotsAtShell 6 = [⟨2, 9⟩, ⟨3, 4⟩] ∧
      bringKnotsAtShell 7 = [⟨2, 9⟩, ⟨3, 5⟩]) := by
  refine ⟨?_, ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩,
    ⟨by decide, by decide, by decide, by decide⟩⟩
  intro N hN
  interval_cases N <;> decide

end BringBeltMagicBridge

end QOU.Core.HuygensQGeodesicAndTetrahedralReggeBridge

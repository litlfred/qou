/-
  The boundary pairing `∮_{∂U} ⟨d_q K, d_q K⟩_A` of the quantum pressure,
  constructed on a finite network.

  **Ground ring** (ring-first): any commutative ring `R`. The charges `K`
  take values in an `R`-algebra `A` carrying an `R`-bilinear pairing `β`
  (structure `Pairing`; the Frobenius pairing `⟨a, b⟩_A = ∫_A ab` is the
  case of interest), and `q⁻¹` is carried as an element `qinv : R`, so the
  statements hold over `ℤ[q, q⁻¹]` and specialise along any ring map. No
  division occurs: the factor `1/2` of a Dirichlet energy is never formed,
  every energy identity is stated for the doubled energy.

  Contents.
  * `dq` — the `q`-exterior derivative `d_q = q⁻¹ d + (1 − q⁻¹) π_V d` on a
    `0`-cochain, `π_V` keeping the vertical (Reeb) edges;
    `dq_eq_smul`: `d_q K` is `d K` reweighted by `1` on vertical and `q⁻¹`
    on horizontal edges.
  * `boundaryPairing` — the sum over edges leaving `U` of
    `κ · β(d_q K, d_q K')`; `boundaryPairing_eq_reweighted`: it is the
    classical pairing of the network with horizontal conductances scaled by
    `q⁻²`; `boundaryPairing_classical`: at `q⁻¹ = 1` it is the classical one.
  * `crossing_eq_flux_add_flux` — the edge pairing on `∂U` is the Green flux
    out of `U` plus the Green flux out of its complement.
  * `green_doubled` — Green's identity for the screened operator
    `L = −Δ + m²` on a region, with no factor `1/2`.
  * `energy_eq_terminal_flux` — for `K` harmonic off the terminals `S`, the
    doubled energy is twice the terminal flux pairing.
  * `terminal_response`, `terminal_pairing` — Kron reduction as an identity
    among the corner blocks `L_SS, L_SI, L_IS, L_II` of an operator in any
    ring `E`: if `M` is a left inverse of `L_II` and `L_II K_I + L_IS K_S = J_I`,
    then `L_SS K_S + L_SI K_I = (L_SS − L_SI M L_IS) K_S + L_SI M J_I`.
  * `action_eq_interior_add_dtn` — completing the square in a ring with an
    involution: the boundary part of a quadratic action is the
    Dirichlet-to-Neumann form `L_SS − L_IS* M L_IS`.

  Label: rem:quantum-pressure-remark
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Star.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Defs

namespace QOU.Information.BoundaryPairing

open Finset

/-- An `R`-bilinear pairing `A × A → R` on an `R`-algebra `A`, such as the
    Frobenius pairing `⟨a, b⟩_A = ∫_A ab`. -/
structure Pairing (R A : Type*) [CommRing R] [Ring A] [Algebra R A] where
  /-- The pairing. -/
  toFun : A → A → R
  add_left : ∀ a a' b, toFun (a + a') b = toFun a b + toFun a' b
  add_right : ∀ a b b', toFun a (b + b') = toFun a b + toFun a b'
  smul_left : ∀ (r : R) a b, toFun (r • a) b = r * toFun a b
  smul_right : ∀ (r : R) a b, toFun a (r • b) = r * toFun a b

namespace Pairing

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

instance : CoeFun (Pairing R A) (fun _ => A → A → R) := ⟨Pairing.toFun⟩

variable (β : Pairing R A)

@[simp] theorem zero_left (b : A) : β 0 b = 0 := by
  have h := β.add_left 0 0 b
  simp only [add_zero] at h
  change β.toFun 0 b = 0
  linear_combination -h

@[simp] theorem zero_right (a : A) : β a 0 = 0 := by
  have h := β.add_right a 0 0
  simp only [add_zero] at h
  change β.toFun a 0 = 0
  linear_combination -h

theorem sub_left (a a' b : A) : β (a - a') b = β a b - β a' b := by
  have h := β.add_left (a - a') a' b
  rw [sub_add_cancel] at h
  change β.toFun (a - a') b = β.toFun a b - β.toFun a' b
  linear_combination -h

theorem sub_right (a b b' : A) : β a (b - b') = β a b - β a b' := by
  have h := β.add_right a (b - b') b'
  rw [sub_add_cancel] at h
  change β.toFun a (b - b') = β.toFun a b - β.toFun a b'
  linear_combination -h

theorem sum_right {ι : Type*} [DecidableEq ι] (s : Finset ι) (a : A) (f : ι → A) :
    β a (∑ i ∈ s, f i) = ∑ i ∈ s, β a (f i) := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert j s hj ih =>
    rw [sum_insert hj, sum_insert hj, ← ih]
    exact β.add_right a (f j) _

/-- Multiplication `R × R → R` as a pairing on `R` (scalar charges). -/
def mul (R : Type*) [CommRing R] : Pairing R R where
  toFun a b := a * b
  add_left _ _ _ := add_mul _ _ _
  add_right _ _ _ := mul_add _ _ _
  smul_left r a b := by simp [smul_eq_mul, mul_assoc]
  smul_right r a b := by simp only [smul_eq_mul]; ring

end Pairing

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {V : Type*} [Fintype V] [DecidableEq V]


/-! ### The `q`-exterior derivative on `0`-cochains -/

/-- The coboundary of a `0`-cochain: `(d K)(x, y) = K y − K x`. -/
def cobound {G : Type*} [Sub G] (K : V → G) (x y : V) : G := K y - K x

/-- The vertical projection of an edge cochain: keep the vertical (Reeb)
    edges, kill the horizontal ones. -/
def projV (vert : V → V → Prop) [DecidableRel vert] (ω : V → V → A) (x y : V) : A :=
  if vert x y then ω x y else 0

/-- The `q`-exterior derivative `d_q = q⁻¹ d + (1 − q⁻¹) π_V d`, with `q⁻¹`
    carried as `qinv`. Label: def:categorical-q-ext-deriv. -/
def dq (qinv : R) (vert : V → V → Prop) [DecidableRel vert] (K : V → A) (x y : V) : A :=
  qinv • cobound K x y + (1 - qinv) • projV vert (cobound K) x y

/-- The edge weight of `d_q`: `1` on vertical edges, `q⁻¹` on horizontal ones. -/
def wq (qinv : R) (vert : V → V → Prop) [DecidableRel vert] (x y : V) : R :=
  if vert x y then 1 else qinv

omit [Fintype V] [DecidableEq V] in
theorem dq_eq_smul (qinv : R) (vert : V → V → Prop) [DecidableRel vert] (K : V → A)
    (x y : V) : dq qinv vert K x y = wq qinv vert x y • cobound K x y := by
  unfold dq wq projV
  split_ifs
  · rw [← add_smul]; congr 1; ring
  · simp

omit [Fintype V] [DecidableEq V] in
/-- At `q = 1` the `q`-exterior derivative is the coboundary. -/
theorem dq_classical (vert : V → V → Prop) [DecidableRel vert] (K : V → A) (x y : V) :
    dq (1 : R) vert K x y = cobound K x y := by
  rw [dq_eq_smul]; unfold wq; split_ifs <;> simp

/-! ### The boundary pairing -/

/-- The boundary pairing `∮_{∂U} ⟨d_q K, d_q K'⟩`: the sum over edges
    `x ∈ U`, `y ∉ U` of `κ x y · β (d_q K)(x,y) (d_q K')(x,y)`. -/
def boundaryPairing (κ : V → V → R) (β : Pairing R A) (qinv : R)
    (vert : V → V → Prop) [DecidableRel vert] (U : Finset V) (K K' : V → A) : R :=
  ∑ x ∈ U, ∑ y ∈ Uᶜ, κ x y * β (dq qinv vert K x y) (dq qinv vert K' x y)

/-- The `q`-reweighted conductances: horizontal edges scaled by `q⁻²`. -/
def κq (κ : V → V → R) (qinv : R) (vert : V → V → Prop) [DecidableRel vert]
    (x y : V) : R :=
  κ x y * wq qinv vert x y ^ 2

/-- The `d_q` boundary pairing is the classical boundary pairing of the
    network whose horizontal conductances are scaled by `q⁻²`. -/
theorem boundaryPairing_eq_reweighted (κ : V → V → R) (β : Pairing R A) (qinv : R)
    (vert : V → V → Prop) [DecidableRel vert] (U : Finset V) (K K' : V → A) :
    boundaryPairing κ β qinv vert U K K' =
      ∑ x ∈ U, ∑ y ∈ Uᶜ, κq κ qinv vert x y * β (cobound K x y) (cobound K' x y) := by
  unfold boundaryPairing κq
  refine sum_congr rfl fun x _ => sum_congr rfl fun y _ => ?_
  rw [dq_eq_smul, dq_eq_smul, β.smul_left, β.smul_right]
  ring

/-- At `q = 1` the boundary pairing is the classical one. -/
theorem boundaryPairing_classical (κ : V → V → R) (β : Pairing R A)
    (vert : V → V → Prop) [DecidableRel vert] (U : Finset V) (K K' : V → A) :
    boundaryPairing κ β 1 vert U K K' =
      ∑ x ∈ U, ∑ y ∈ Uᶜ, κ x y * β (cobound K x y) (cobound K' x y) := by
  unfold boundaryPairing
  simp only [dq_classical]

/-! ### Green flux -/

/-- The Green flux out of `U`: `∑_{x ∈ U, y ∉ U} κ x y · β (K x) (K x − K y)`,
    the discrete `∮_{∂U} ⟨K, ∂_n K⟩`. -/
def flux (κ : V → V → R) (β : Pairing R A) (U : Finset V) (K : V → A) : R :=
  ∑ x ∈ U, ∑ y ∈ Uᶜ, κ x y * β (K x) (K x - K y)

/-- The edge pairing over `∂U` splits as the flux out of `U` plus the flux
    out of its complement. Only linearity of `β` in its first argument and
    symmetry of `κ` are used. -/
theorem crossing_eq_flux_add_flux (κ : V → V → R) (hκ : ∀ x y, κ x y = κ y x)
    (β : Pairing R A) (U : Finset V) (K : V → A) :
    ∑ x ∈ U, ∑ y ∈ Uᶜ, κ x y * β (cobound K x y) (cobound K x y) =
      flux κ β U K + flux κ β Uᶜ K := by
  unfold flux cobound
  rw [compl_compl, sum_comm (s := Uᶜ) (t := U), ← sum_add_distrib]
  refine sum_congr rfl fun x _ => ?_
  rw [← sum_add_distrib]
  refine sum_congr rfl fun y _ => ?_
  rw [hκ y x]
  simp only [β.sub_left, β.sub_right]
  ring

/-! ### Green's identity for the screened operator, doubled -/

/-- The screened operator `L = −Δ + m²`:
    `(L K) x = m² K x + ∑_y κ x y (K x − K y)`. -/
def screenedOp (κ : V → V → R) (m2 : R) (K : V → A) (x : V) : A :=
  m2 • K x + ∑ y, κ x y • (K x - K y)

/-- The interior Dirichlet pairing of `U`, counted over ordered pairs. -/
def interiorEnergy (κ : V → V → R) (β : Pairing R A) (U : Finset V) (K : V → A) : R :=
  ∑ x ∈ U, ∑ y ∈ U, κ x y * β (cobound K x y) (cobound K x y)

omit [Fintype V] [DecidableEq V] in
theorem interiorEnergy_eq_two_mul (κ : V → V → R) (hκ : ∀ x y, κ x y = κ y x)
    (β : Pairing R A) (U : Finset V) (K : V → A) :
    interiorEnergy κ β U K = 2 * ∑ x ∈ U, ∑ y ∈ U, κ x y * β (K x) (K x - K y) := by
  have hswap : ∑ x ∈ U, ∑ y ∈ U, κ x y * β (K x) (K x - K y) =
      ∑ x ∈ U, ∑ y ∈ U, κ x y * β (K y) (K y - K x) := by
    rw [sum_comm]
    exact sum_congr rfl fun x _ => sum_congr rfl fun y _ => by rw [hκ]
  rw [two_mul]
  nth_rewrite 2 [hswap]
  rw [← sum_add_distrib]
  unfold interiorEnergy cobound
  refine sum_congr rfl fun x _ => ?_
  rw [← sum_add_distrib]
  refine sum_congr rfl fun y _ => ?_
  simp only [β.sub_left, β.sub_right]
  ring

/-- **Green's identity, doubled.** For a region `U` and any `0`-cochain `K`,
    `2 ∑_{x ∈ U} β(K x, (L K) x) = 2 m² ∑_{x ∈ U} β(K x, K x) + E_U(K) + 2 ∮_{∂U} ⟨K, ∂_n K⟩`. -/
theorem green_doubled (κ : V → V → R) (hκ : ∀ x y, κ x y = κ y x)
    (β : Pairing R A) (m2 : R) (U : Finset V) (K : V → A) :
    2 * ∑ x ∈ U, β (K x) (screenedOp κ m2 K x) =
      2 * m2 * ∑ x ∈ U, β (K x) (K x) + interiorEnergy κ β U K + 2 * flux κ β U K := by
  have hx : ∀ x, β (K x) (screenedOp κ m2 K x) = m2 * β (K x) (K x) +
      ∑ y ∈ U, κ x y * β (K x) (K x - K y) + ∑ y ∈ Uᶜ, κ x y * β (K x) (K x - K y) := by
    intro x
    unfold screenedOp
    rw [β.add_right, β.smul_right, β.sum_right, ← sum_add_sum_compl U]
    simp only [β.smul_right]
    ring
  rw [interiorEnergy_eq_two_mul κ hκ, flux]
  simp only [hx, sum_add_distrib, ← mul_sum]
  ring

/-- With no edges leaving `V` (`U = univ`), the doubled energy of `K` is
    twice the total pairing with `L K`; if `L K` vanishes off the terminals
    `S`, only the terminals contribute. -/
theorem energy_eq_terminal_flux (κ : V → V → R) (hκ : ∀ x y, κ x y = κ y x)
    (β : Pairing R A) (m2 : R) (S : Finset V) (K : V → A)
    (hharm : ∀ x ∉ S, screenedOp κ m2 K x = 0) :
    2 * m2 * ∑ x, β (K x) (K x) + interiorEnergy κ β univ K =
      2 * ∑ s ∈ S, β (K s) (screenedOp κ m2 K s) := by
  have h := green_doubled κ hκ β m2 univ K
  have hflux : flux κ β univ K = 0 := by simp [flux]
  rw [hflux, mul_zero, add_zero] at h
  rw [← h]
  congr 1
  rw [← sum_subset (subset_univ S)]
  intro x _ hx
  rw [hharm x hx, β.zero_right]

/-! ### Bridge to the Madelung (Bohm) pressure -/

/-- **Bohm bridge.** Take scalar charges, `β = Pairing.mul`, no shunt, and
    let `Q` be the Madelung pressure at the terminals, `K s * Q s = (−Δ K) s`
    (which is `Q_s = (−ΔK)_s / K_s` when `K s` is a unit). If `K` is harmonic
    off the terminals, the doubled Dirichlet energy of `K` is twice the
    `K²`-weighted Madelung pressure at the terminals: with `K = √ρ`, this is
    the discrete `∫ ρ Q = ∫ |∇√ρ|²`, with no factor `1/2` formed. -/
theorem energy_eq_madelung (κ : V → V → R) (hκ : ∀ x y, κ x y = κ y x)
    (S : Finset V) (K Q : V → R)
    (hharm : ∀ x ∉ S, screenedOp κ 0 K x = 0)
    (hQ : ∀ s ∈ S, K s * Q s = screenedOp κ 0 K s) :
    interiorEnergy κ (Pairing.mul R) univ K = 2 * ∑ s ∈ S, K s ^ 2 * Q s := by
  have h := energy_eq_terminal_flux κ hκ (Pairing.mul R) 0 S K hharm
  rw [mul_zero, zero_mul, zero_add] at h
  rw [h]
  congr 1
  refine sum_congr rfl fun s hs => ?_
  change K s * screenedOp κ 0 K s = K s ^ 2 * Q s
  rw [← hQ s hs]
  ring

/-! ### Terminal response: Kron reduction / Dirichlet-to-Neumann

Split the vertices into terminals `S` and interior `I`. The operator `L` has
corner blocks `L_SS, L_SI, L_IS, L_II`; charges are columns `K_S, K_I`. All
of them are elements of one ring `E` (for a network, the operator algebra of
`V`, with the blocks cut out by the two complementary idempotents), and the
response is an identity in `E`. -/

section Response

variable {E : Type*} [Ring E]

/-- **Terminal response.** Let `K` solve the interior equations
    `L_II K_I + L_IS K_S = J_I`, and let `M` be a left inverse of `L_II`.
    Then the terminal values of `L K` are the Schur complement
    `Λ = L_SS − L_SI M L_IS` (the Kron-reduced operator, the
    Dirichlet-to-Neumann map) applied to `K_S`, plus the effective charge
    `L_SI M J_I` of the interior sources. -/
theorem terminal_response (L_SS L_SI L_IS L_II M K_S K_I J_I : E) (hM : M * L_II = 1)
    (hint : L_II * K_I + L_IS * K_S = J_I) :
    L_SS * K_S + L_SI * K_I = (L_SS - L_SI * M * L_IS) * K_S + L_SI * M * J_I := by
  have hKI : K_I = M * J_I - M * L_IS * K_S := by
    rw [← hint, mul_add, ← mul_assoc, hM, one_mul, mul_assoc]; abel
  rw [hKI]; noncomm_ring

/-- The terminal pairing of a harmonic extension is the Dirichlet-to-Neumann
    form of its boundary values, plus the pairing with the effective charge:
    for any additive reading `φ` of the terminal values. -/
theorem terminal_pairing {X : Type*} [AddCommGroup X] (φ : E →+ X)
    (L_SS L_SI L_IS L_II M K_S K_I J_I : E) (hM : M * L_II = 1)
    (hint : L_II * K_I + L_IS * K_S = J_I) :
    φ (L_SS * K_S + L_SI * K_I) = φ ((L_SS - L_SI * M * L_IS) * K_S) + φ (L_SI * M * J_I) := by
  rw [terminal_response L_SS L_SI L_IS L_II M K_S K_I J_I hM hint, map_add]

end Response

/-! ### Non-abelian boundary term and its trace -/


section NonAbelian

variable {B : Type*} [Ring B]

/-- The covariant coboundary of an `B`-valued `0`-cochain along edge
    transports `T x y ∈ B`: `(d_T K)(x, y) = T x y * K y − K x`. -/
def covCobound (T : V → V → B) (K : V → B) (x y : V) : B := T x y * K y - K x

omit [Fintype V] [DecidableEq V] in
/-- With trivial transports the covariant coboundary is the coboundary. -/
theorem covCobound_one (K : V → B) (x y : V) :
    covCobound (fun _ _ => (1 : B)) K x y = cobound K x y := by
  simp [covCobound, cobound]

/-- **Wilson identity.** For a unit `h` with inverse `h'` in any ring,
    `2 − h − h⁻¹ = (h − 1)(h⁻¹ − 1)`: the Wilson-loop form of the boundary
    holonomy is exactly a product of two curvatures `F = h − 1`. -/
theorem wilson_eq_curvature_product (h h' : B) (hh' : h * h' = 1) :
    (2 : B) - h - h' = (h - 1) * (h' - 1) := by
  rw [sub_mul, mul_sub, mul_sub, hh', mul_one, one_mul, one_mul, ← one_add_one_eq_two]
  abel

/-- **Traced Wilson identity.** For any additive map `τ : B → R` (a trace,
    or the Frobenius form), the class-function boundary term
    `τ(2 − h − h⁻¹)` is the pairing `τ((h − 1)(h⁻¹ − 1))` of the curvature
    with the curvature of the reversed loop. -/
theorem trace_wilson (τ : B →+ R) (h h' : B) (hh' : h * h' = 1) :
    τ (2 - h - h') = τ ((h - 1) * (h' - 1)) := by
  rw [wilson_eq_curvature_product h h' hh']

end NonAbelian


/-! ### Order: the hypotheses of `boundaryPressure`, discharged -/

section Order

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
variable {A : Type*} [Ring A] [Algebra R A]
variable {V : Type*} [Fintype V] [DecidableEq V]

/-- With non-negative conductances and a positive semidefinite pairing, the
    boundary pairing `∮⟨d_q K, d_q K⟩` is non-negative. This is the hypothesis
    `0 ≤ bN` of `QOU.Information.boundaryPressure_nonneg`, now a theorem for
    the constructed pairing. -/
theorem boundaryPairing_nonneg (κ : V → V → R) (hκ : ∀ x y, 0 ≤ κ x y)
    (β : Pairing R A) (hβ : ∀ v, 0 ≤ β v v) (qinv : R)
    (vert : V → V → Prop) [DecidableRel vert] (U : Finset V) (K : V → A) :
    0 ≤ boundaryPairing κ β qinv vert U K K :=
  sum_nonneg fun x _ => sum_nonneg fun y _ => mul_nonneg (hκ x y) (hβ _)

/-- If `q⁻² ≤ 1`, the `d_q` boundary pairing is at most the classical one:
    the deformation only lowers horizontal conductances. -/
theorem boundaryPairing_le_classical (κ : V → V → R) (hκ : ∀ x y, 0 ≤ κ x y)
    (β : Pairing R A) (hβ : ∀ v, 0 ≤ β v v) (qinv : R) (hq : qinv ^ 2 ≤ 1)
    (vert : V → V → Prop) [DecidableRel vert] (U : Finset V) (K : V → A) :
    boundaryPairing κ β qinv vert U K K ≤ boundaryPairing κ β 1 vert U K K := by
  rw [boundaryPairing_eq_reweighted, boundaryPairing_classical]
  refine sum_le_sum fun x _ => sum_le_sum fun y _ => ?_
  unfold κq wq
  have hw : (if vert x y then (1 : R) else qinv) ^ 2 ≤ 1 := by
    split_ifs <;> simp [hq]
  have h0 : 0 ≤ κ x y * β (cobound K x y) (cobound K x y) := mul_nonneg (hκ x y) (hβ _)
  calc κ x y * (if vert x y then (1 : R) else qinv) ^ 2 * β (cobound K x y) (cobound K x y)
      = (if vert x y then (1 : R) else qinv) ^ 2 *
          (κ x y * β (cobound K x y) (cobound K x y)) := by ring
    _ ≤ 1 * (κ x y * β (cobound K x y) (cobound K x y)) :=
        mul_le_mul_of_nonneg_right hw h0
    _ = κ x y * β (cobound K x y) (cobound K x y) := one_mul _

end Order

/-! ### Completing the square: the boundary part of a quadratic action -/

section Square

variable {E : Type*} [Ring E] [StarRing E]

/-- **Completing the square.** In a ring with an involution `*` (for
    matrices, the transpose), let `L = [[L_SS, L_IS*], [L_IS, L_II]]` with
    `L_II` self-adjoint and `M` a right inverse of `L_II`. For boundary values
    `f` and interior values `φ`, the quadratic action splits as the interior
    action of `φ` minus the harmonic extension `h = −M L_IS f`, plus the
    Dirichlet-to-Neumann form of `f`:
    `Q(f, φ) = (φ − h)* L_II (φ − h) + f* Λ f`, with `Λ = L_SS − L_IS* M L_IS`.
    The two cross terms are kept apart (over a commutative ring of scalars
    they are equal and give `2 f* L_IS* φ`). -/
theorem action_eq_interior_add_dtn (L_SS L_IS L_II M f φ : E) (hII : star L_II = L_II)
    (hM : L_II * M = 1) :
    star f * L_SS * f + star f * star L_IS * φ + star φ * L_IS * f + star φ * L_II * φ =
      star (φ + M * (L_IS * f)) * L_II * (φ + M * (L_IS * f)) +
        star f * (L_SS - star L_IS * M * L_IS) * f := by
  have hM' : star M * L_II = 1 := by
    have := congrArg star hM
    rwa [star_mul, hII, star_one] at this
  have e1 : L_II * (M * (L_IS * f)) = L_IS * f := by rw [← mul_assoc, hM, one_mul]
  have e2 : star (M * (L_IS * f)) * L_II = star f * star L_IS := by
    rw [star_mul, star_mul, mul_assoc, hM', mul_one]
  rw [star_add]
  calc star f * L_SS * f + star f * star L_IS * φ + star φ * L_IS * f + star φ * L_II * φ
      = star φ * L_II * φ + star φ * (L_II * (M * (L_IS * f))) +
          (star (M * (L_IS * f)) * L_II) * φ +
          (star (M * (L_IS * f)) * L_II) * (M * (L_IS * f)) +
          star f * (L_SS - star L_IS * M * L_IS) * f := by
        rw [e1, e2]; noncomm_ring
    _ = _ := by noncomm_ring

end Square

/-! ### The Dirichlet-to-Neumann map of the network itself -/

section Network

theorem smul_sum {ι : Type*} (r : R) (s : Finset ι) (f : ι → A) :
    r • ∑ i ∈ s, f i = ∑ i ∈ s, r • f i := by
  simp only [Algebra.smul_def, mul_sum]

theorem sum_smul {ι : Type*} (s : Finset ι) (f : ι → R) (a : A) :
    (∑ i ∈ s, f i) • a = ∑ i ∈ s, f i • a := by
  simp only [Algebra.smul_def, map_sum, sum_mul]

/-- The entries of `L = −Δ + m²`. -/
def entry (κ : V → V → R) (m2 : R) (x y : V) : R :=
  (if x = y then m2 + ∑ z, κ x z else 0) - κ x y

theorem screenedOp_eq_entry (κ : V → V → R) (m2 : R) (K : V → A) (x : V) :
    screenedOp κ m2 K x = ∑ y, entry κ m2 x y • K y := by
  simp only [entry, sub_smul, ite_smul, zero_smul, sum_sub_distrib, screenedOp, smul_sub]
  rw [sum_ite_eq]
  simp only [mem_univ, if_true, add_smul, sum_smul]
  abel

/-- The Kron reduction of `L` onto `S`, with `M` in the place of the inverse of the interior
block. -/
def kron (κ : V → V → R) (m2 : R) (S : Finset V) (M : V → V → R) (s t : V) : R :=
  entry κ m2 s t - ∑ i ∈ Sᶜ, ∑ j ∈ Sᶜ, entry κ m2 s i * M i j * entry κ m2 j t

/-- **Terminal response of a network**: `(L K)_S = Λ K_S + L_SI M (L K)_I`, for every `K`, when `M`
is a left inverse of the interior block. -/
theorem network_response (κ : V → V → R) (m2 : R) (S : Finset V) (M : V → V → R)
    (hM : ∀ i ∈ Sᶜ, ∀ k ∈ Sᶜ, ∑ j ∈ Sᶜ, M i j * entry κ m2 j k = if i = k then 1 else 0)
    (K : V → A) (s : V) :
    screenedOp κ m2 K s = ∑ t ∈ S, kron κ m2 S M s t • K t +
      ∑ i ∈ Sᶜ, ∑ j ∈ Sᶜ, (entry κ m2 s i * M i j) • screenedOp κ m2 K j := by
  have hI : ∀ i ∈ Sᶜ, ∑ j ∈ Sᶜ, M i j • screenedOp κ m2 K j =
      ∑ t ∈ S, (∑ j ∈ Sᶜ, M i j * entry κ m2 j t) • K t + K i := by
    intro i hi
    simp only [screenedOp_eq_entry, smul_sum, smul_smul]
    rw [sum_comm, ← sum_add_sum_compl S]
    simp only [← sum_smul]
    congr 1
    rw [sum_congr rfl fun k hk => by rw [hM i hi k hk]]
    simp only [ite_smul, one_smul, zero_smul]
    rw [sum_ite_eq, if_pos hi]
  have h2 : ∑ i ∈ Sᶜ, ∑ j ∈ Sᶜ, (entry κ m2 s i * M i j) • screenedOp κ m2 K j =
      ∑ i ∈ Sᶜ, entry κ m2 s i • (∑ t ∈ S, (∑ j ∈ Sᶜ, M i j * entry κ m2 j t) • K t + K i) :=
    sum_congr rfl fun i hi => by rw [← hI i hi, smul_sum]; simp only [smul_smul]
  have h3 : ∑ i ∈ Sᶜ, entry κ m2 s i • ∑ t ∈ S, (∑ j ∈ Sᶜ, M i j * entry κ m2 j t) • K t =
      ∑ t ∈ S, (∑ i ∈ Sᶜ, ∑ j ∈ Sᶜ, entry κ m2 s i * M i j * entry κ m2 j t) • K t := by
    simp only [smul_sum, smul_smul, sum_smul]
    rw [sum_comm]
    exact sum_congr rfl fun t _ => sum_congr rfl fun i _ => by
      simp only [mul_assoc]
  rw [h2]
  simp only [smul_add, sum_add_distrib, h3, kron, sub_smul, sum_sub_distrib]
  rw [screenedOp_eq_entry, ← sum_add_sum_compl S]
  abel

/-- **The doubled energy of a harmonic extension** is twice the Dirichlet-to-Neumann form. -/
theorem energy_eq_dtn (κ : V → V → R) (hκ : ∀ x y, κ x y = κ y x) (β : Pairing R A) (m2 : R)
    (S : Finset V) (M : V → V → R)
    (hM : ∀ i ∈ Sᶜ, ∀ k ∈ Sᶜ, ∑ j ∈ Sᶜ, M i j * entry κ m2 j k = if i = k then 1 else 0)
    (K : V → A) (hharm : ∀ x ∉ S, screenedOp κ m2 K x = 0) :
    2 * m2 * ∑ x, β (K x) (K x) + interiorEnergy κ β univ K =
      2 * ∑ s ∈ S, β (K s) (∑ t ∈ S, kron κ m2 S M s t • K t) := by
  rw [energy_eq_terminal_flux κ hκ β m2 S K hharm]
  congr 1
  refine sum_congr rfl fun s _ => ?_
  rw [network_response κ m2 S M hM K s, sum_eq_zero (s := Sᶜ), add_zero]
  exact fun i _ => sum_eq_zero fun j hj => by rw [hharm j (mem_compl.mp hj), smul_zero]

omit [Fintype V] [DecidableEq V] in
/-- The reweighted conductances are symmetric when the vertical edges are. -/
theorem κq_symm (κ : V → V → R) (hκ : ∀ x y, κ x y = κ y x) (qinv : R)
    (vert : V → V → Prop) [DecidableRel vert] (hv : ∀ x y, vert x y ↔ vert y x) (x y : V) :
    κq κ qinv vert x y = κq κ qinv vert y x := by
  simp only [κq, wq, hv x y, hκ x y]

end Network

/-- **Items (a) to (h) of the page.** -/
theorem boundary_pairing_every_item {V : Type*} [Fintype V] [DecidableEq V] :
    -- (a), and the symmetry that lets (b)-(e) be read for `κ^q`
    (∀ {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (κ : V → V → R) (β : Pairing R A)
      (qinv : R) (vert : V → V → Prop) [DecidableRel vert],
      (∀ (K : V → A) x y, dq qinv vert K x y = (if vert x y then 1 else qinv) • (K y - K x)) ∧
      (∀ (U : Finset V) (K K' : V → A), boundaryPairing κ β qinv vert U K K' =
        ∑ x ∈ U, ∑ y ∈ Uᶜ, κq κ qinv vert x y * β (K y - K x) (K' y - K' x)) ∧
      (∀ (U : Finset V) (K K' : V → A), boundaryPairing κ β 1 vert U K K' =
        ∑ x ∈ U, ∑ y ∈ Uᶜ, κ x y * β (K y - K x) (K' y - K' x)) ∧
      ((∀ x y, κ x y = κ y x) → (∀ x y, vert x y ↔ vert y x) →
        ∀ x y, κq κ qinv vert x y = κq κ qinv vert y x)) ∧
    (∀ {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (κ : V → V → R) (β : Pairing R A),
      (∀ x y, κ x y = κ y x) → ∀ K : V → A,
      -- (b)
      (∀ U : Finset V, ∑ x ∈ U, ∑ y ∈ Uᶜ, κ x y * β (K y - K x) (K y - K x) =
        flux κ β U K + flux κ β Uᶜ K) ∧
      -- (c)
      (∀ (m2 : R) (U : Finset V), 2 * ∑ x ∈ U, β (K x) (screenedOp κ m2 K x) =
        2 * m2 * ∑ x ∈ U, β (K x) (K x) + interiorEnergy κ β U K + 2 * flux κ β U K) ∧
      -- (d) for the network
      ∀ (m2 : R) (S : Finset V) (M : V → V → R),
        (∀ i ∈ Sᶜ, ∀ k ∈ Sᶜ, ∑ j ∈ Sᶜ, M i j * entry κ m2 j k = if i = k then 1 else 0) →
        (∀ (J : V → A), (∀ x ∉ S, screenedOp κ m2 K x = J x) → ∀ s, screenedOp κ m2 K s =
          ∑ t ∈ S, kron κ m2 S M s t • K t +
            ∑ i ∈ Sᶜ, ∑ j ∈ Sᶜ, (entry κ m2 s i * M i j) • J j) ∧
        ((∀ x ∉ S, screenedOp κ m2 K x = 0) →
          2 * m2 * ∑ x, β (K x) (K x) + interiorEnergy κ β univ K =
            2 * ∑ s ∈ S, β (K s) (∑ t ∈ S, kron κ m2 S M s t • K t))) ∧
    -- (d) in any ring
    (∀ {E : Type*} [Ring E] (L_SS L_SI L_IS L_II M K_S K_I J_I : E), M * L_II = 1 →
      L_II * K_I + L_IS * K_S = J_I →
        L_SS * K_S + L_SI * K_I = (L_SS - L_SI * M * L_IS) * K_S + L_SI * M * J_I) ∧
    -- (e)
    (∀ {R : Type*} [CommRing R] (κ : V → V → R), (∀ x y, κ x y = κ y x) →
      ∀ (S : Finset V) (K Q : V → R), (∀ x ∉ S, screenedOp κ 0 K x = 0) →
        (∀ s ∈ S, K s * Q s = screenedOp κ 0 K s) →
        interiorEnergy κ (Pairing.mul R) univ K = 2 * ∑ s ∈ S, K s ^ 2 * Q s) ∧
    -- (f)
    (∀ {A : Type*} [Ring A], (∀ (K : V → A) (x y : V),
        covCobound (fun _ _ => (1 : A)) K x y = K y - K x) ∧
      ∀ h h' : A, h * h' = 1 → 2 - h - h' = (h - 1) * (h' - 1) ∧
        ∀ {R : Type*} [CommRing R] (τ : A →+ R), τ (2 - h - h') = τ ((h - 1) * (h' - 1))) ∧
    -- (g)
    (∀ {E : Type*} [Ring E] [StarRing E] (L_SS L_IS L_II M f φ : E), star L_II = L_II →
      L_II * M = 1 →
      star f * L_SS * f + star f * star L_IS * φ + star φ * L_IS * f + star φ * L_II * φ =
        star (φ - -(M * L_IS * f)) * L_II * (φ - -(M * L_IS * f)) +
          star f * (L_SS - star L_IS * M * L_IS) * f) ∧
    -- (h)
    ∀ {R A : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [Ring A] [Algebra R A]
      (κ : V → V → R) (β : Pairing R A), (∀ x y, 0 ≤ κ x y) → (∀ v, 0 ≤ β v v) →
      ∀ (qinv : R) (vert : V → V → Prop) [DecidableRel vert] (U : Finset V) (K : V → A),
        0 ≤ boundaryPairing κ β qinv vert U K K ∧
        (qinv ^ 2 ≤ 1 →
          boundaryPairing κ β qinv vert U K K ≤ boundaryPairing κ β 1 vert U K K) :=
  ⟨fun κ β qinv vert _ => ⟨dq_eq_smul qinv vert, boundaryPairing_eq_reweighted κ β qinv vert,
      boundaryPairing_classical κ β vert, fun hκ hv => κq_symm κ hκ qinv vert hv⟩,
    fun κ β hκ K => ⟨fun U => crossing_eq_flux_add_flux κ hκ β U K,
      fun m2 U => green_doubled κ hκ β m2 U K, fun m2 S M hM => ⟨fun J hJ s => by
        rw [network_response κ m2 S M hM K s]
        congr 1
        exact sum_congr rfl fun i _ => sum_congr rfl fun j hj => by rw [hJ j (mem_compl.mp hj)],
        energy_eq_dtn κ hκ β m2 S M hM K⟩⟩,
    fun L_SS L_SI L_IS L_II M K_S K_I J_I hM h =>
      terminal_response L_SS L_SI L_IS L_II M K_S K_I J_I hM h,
    fun κ hκ S K Q h1 h2 => energy_eq_madelung κ hκ S K Q h1 h2,
    ⟨covCobound_one, fun h h' hh => ⟨wilson_eq_curvature_product h h' hh,
      fun τ => trace_wilson τ h h' hh⟩⟩,
    fun L_SS L_IS L_II M f φ hII hM => by
      rw [sub_neg_eq_add, mul_assoc M]
      exact action_eq_interior_add_dtn L_SS L_IS L_II M f φ hII hM,
    fun κ β hκ hβ qinv vert _ U K => ⟨boundaryPairing_nonneg κ hκ β hβ qinv vert U K,
      fun hq => boundaryPairing_le_classical κ hκ β hβ qinv hq vert U K⟩⟩

end QOU.Information.BoundaryPairing

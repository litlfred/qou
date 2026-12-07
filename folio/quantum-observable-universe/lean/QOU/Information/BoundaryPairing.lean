/-
  The boundary pairing `∮_{∂U} ⟨d_q K, d_q K⟩_A` of the quantum pressure,
  constructed on a finite network.

  **Ground ring**: any commutative ring `R`. The charges `K` take values in
  an `R`-module `H` carrying an `R`-bilinear pairing `β` (the Frobenius
  pairing `⟨a, b⟩_A = ∫_A μ(a ⊗ b)`), and `q⁻¹` is carried as an element
  `qinv : R`, so the statements hold over `ℤ[q, q⁻¹]` and specialise along
  any ring map. No division occurs: the factor `1/2` of a Dirichlet energy
  is never formed, every energy identity is stated for the doubled energy.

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
  * `energy_eq_terminal_flux` and `terminal_response` — for `K` harmonic off
    the terminals `S` (with interior sources `J`), the doubled energy is
    twice the terminal flux pairing, and the terminal values of `L K` are
    the Schur complement (Kron reduction, Dirichlet-to-Neumann map) applied
    to `K|_S`, plus the effective charge of the interior sources.

  Label: rem:quantum-pressure-remark
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.Module.BigOperators
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Algebra.Algebra.Bilinear

namespace QOU.Information.BoundaryPairing

open Finset

variable {R : Type*} [CommRing R] {H : Type*} [AddCommGroup H] [Module R H]
variable {V : Type*} [Fintype V] [DecidableEq V]

/-! ### The `q`-exterior derivative on `0`-cochains -/

/-- The coboundary of a `0`-cochain: `(d K)(x, y) = K y − K x`. -/
def cobound (K : V → H) (x y : V) : H := K y - K x

/-- The vertical projection of an edge cochain: keep the vertical (Reeb)
    edges, kill the horizontal ones. -/
def projV (vert : V → V → Prop) [DecidableRel vert] (ω : V → V → H) (x y : V) : H :=
  if vert x y then ω x y else 0

/-- The `q`-exterior derivative `d_q = q⁻¹ d + (1 − q⁻¹) π_V d`, with `q⁻¹`
    carried as `qinv`. Label: def:categorical-q-ext-deriv. -/
def dq (qinv : R) (vert : V → V → Prop) [DecidableRel vert] (K : V → H) (x y : V) : H :=
  qinv • cobound K x y + (1 - qinv) • projV vert (cobound K) x y

/-- The edge weight of `d_q`: `1` on vertical edges, `q⁻¹` on horizontal ones. -/
def wq (qinv : R) (vert : V → V → Prop) [DecidableRel vert] (x y : V) : R :=
  if vert x y then 1 else qinv

theorem dq_eq_smul (qinv : R) (vert : V → V → Prop) [DecidableRel vert] (K : V → H)
    (x y : V) : dq qinv vert K x y = wq qinv vert x y • cobound K x y := by
  unfold dq wq projV
  split_ifs
  · rw [← add_smul]; congr 1; ring
  · simp

/-- At `q = 1` the `q`-exterior derivative is the coboundary. -/
theorem dq_classical (vert : V → V → Prop) [DecidableRel vert] (K : V → H) (x y : V) :
    dq (1 : R) vert K x y = cobound K x y := by
  rw [dq_eq_smul]; unfold wq; split_ifs <;> simp

/-! ### The boundary pairing -/

/-- The boundary pairing `∮_{∂U} ⟨d_q K, d_q K'⟩`: the sum over edges
    `x ∈ U`, `y ∉ U` of `κ x y · β (d_q K)(x,y) (d_q K')(x,y)`. -/
def boundaryPairing (κ : V → V → R) (β : H →ₗ[R] H →ₗ[R] R) (qinv : R)
    (vert : V → V → Prop) [DecidableRel vert] (U : Finset V) (K K' : V → H) : R :=
  ∑ x ∈ U, ∑ y ∈ Uᶜ, κ x y * β (dq qinv vert K x y) (dq qinv vert K' x y)

/-- The `q`-reweighted conductances: horizontal edges scaled by `q⁻²`. -/
def κq (κ : V → V → R) (qinv : R) (vert : V → V → Prop) [DecidableRel vert]
    (x y : V) : R :=
  κ x y * wq qinv vert x y ^ 2

/-- The `d_q` boundary pairing is the classical boundary pairing of the
    network whose horizontal conductances are scaled by `q⁻²`. -/
theorem boundaryPairing_eq_reweighted (κ : V → V → R) (β : H →ₗ[R] H →ₗ[R] R) (qinv : R)
    (vert : V → V → Prop) [DecidableRel vert] (U : Finset V) (K K' : V → H) :
    boundaryPairing κ β qinv vert U K K' =
      ∑ x ∈ U, ∑ y ∈ Uᶜ, κq κ qinv vert x y * β (cobound K x y) (cobound K' x y) := by
  unfold boundaryPairing κq
  refine sum_congr rfl fun x _ => sum_congr rfl fun y _ => ?_
  rw [dq_eq_smul, dq_eq_smul]
  simp only [map_smul, LinearMap.smul_apply, smul_eq_mul]
  ring

/-- At `q = 1` the boundary pairing is the classical one. -/
theorem boundaryPairing_classical (κ : V → V → R) (β : H →ₗ[R] H →ₗ[R] R)
    (vert : V → V → Prop) [DecidableRel vert] (U : Finset V) (K K' : V → H) :
    boundaryPairing κ β 1 vert U K K' =
      ∑ x ∈ U, ∑ y ∈ Uᶜ, κ x y * β (cobound K x y) (cobound K' x y) := by
  unfold boundaryPairing
  simp only [dq_classical]

/-! ### Green flux -/

/-- The Green flux out of `U`: `∑_{x ∈ U, y ∉ U} κ x y · β (K x) (K x − K y)`,
    the discrete `∮_{∂U} ⟨K, ∂_n K⟩`. -/
def flux (κ : V → V → R) (β : H →ₗ[R] H →ₗ[R] R) (U : Finset V) (K : V → H) : R :=
  ∑ x ∈ U, ∑ y ∈ Uᶜ, κ x y * β (K x) (K x - K y)

/-- The edge pairing over `∂U` splits as the flux out of `U` plus the flux
    out of its complement. Only linearity of `β` in its first argument and
    symmetry of `κ` are used. -/
theorem crossing_eq_flux_add_flux (κ : V → V → R) (hκ : ∀ x y, κ x y = κ y x)
    (β : H →ₗ[R] H →ₗ[R] R) (U : Finset V) (K : V → H) :
    ∑ x ∈ U, ∑ y ∈ Uᶜ, κ x y * β (cobound K x y) (cobound K x y) =
      flux κ β U K + flux κ β Uᶜ K := by
  unfold flux cobound
  rw [compl_compl, sum_comm (s := Uᶜ) (t := U), ← sum_add_distrib]
  refine sum_congr rfl fun x _ => ?_
  rw [← sum_add_distrib]
  refine sum_congr rfl fun y _ => ?_
  rw [hκ y x]
  simp only [map_sub, LinearMap.sub_apply]
  ring

/-! ### Green's identity for the screened operator, doubled -/

/-- The screened operator `L = −Δ + m²`:
    `(L K) x = m² K x + ∑_y κ x y (K x − K y)`. -/
def screenedOp (κ : V → V → R) (m2 : R) (K : V → H) (x : V) : H :=
  m2 • K x + ∑ y, κ x y • (K x - K y)

/-- The interior Dirichlet pairing of `U`, counted over ordered pairs. -/
def interiorEnergy (κ : V → V → R) (β : H →ₗ[R] H →ₗ[R] R) (U : Finset V) (K : V → H) : R :=
  ∑ x ∈ U, ∑ y ∈ U, κ x y * β (cobound K x y) (cobound K x y)

theorem interiorEnergy_eq_two_mul (κ : V → V → R) (hκ : ∀ x y, κ x y = κ y x)
    (β : H →ₗ[R] H →ₗ[R] R) (U : Finset V) (K : V → H) :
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
  simp only [map_sub, LinearMap.sub_apply]
  ring

/-- **Green's identity, doubled.** For a region `U` and any `0`-cochain `K`,
    `2 ∑_{x ∈ U} β(K x, (L K) x) = 2 m² ∑_{x ∈ U} β(K x, K x) + E_U(K) + 2 ∮_{∂U} ⟨K, ∂_n K⟩`. -/
theorem green_doubled (κ : V → V → R) (hκ : ∀ x y, κ x y = κ y x)
    (β : H →ₗ[R] H →ₗ[R] R) (m2 : R) (U : Finset V) (K : V → H) :
    2 * ∑ x ∈ U, β (K x) (screenedOp κ m2 K x) =
      2 * m2 * ∑ x ∈ U, β (K x) (K x) + interiorEnergy κ β U K + 2 * flux κ β U K := by
  have hx : ∀ x, β (K x) (screenedOp κ m2 K x) = m2 * β (K x) (K x) +
      ∑ y ∈ U, κ x y * β (K x) (K x - K y) + ∑ y ∈ Uᶜ, κ x y * β (K x) (K x - K y) := by
    intro x
    unfold screenedOp
    rw [map_add, map_smul, smul_eq_mul, map_sum, ← sum_add_sum_compl U]
    simp only [map_smul, smul_eq_mul]
    ring
  rw [interiorEnergy_eq_two_mul κ hκ, flux]
  simp only [hx, sum_add_distrib, ← mul_sum]
  ring

/-- With no edges leaving `V` (`U = univ`), the doubled energy of `K` is
    twice the total pairing with `L K`; if `L K` vanishes off the terminals
    `S`, only the terminals contribute. -/
theorem energy_eq_terminal_flux (κ : V → V → R) (hκ : ∀ x y, κ x y = κ y x)
    (β : H →ₗ[R] H →ₗ[R] R) (m2 : R) (S : Finset V) (K : V → H)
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
  rw [hharm x hx, map_zero]

/-! ### Terminal response: Kron reduction / Dirichlet-to-Neumann -/

section Response

variable {S I : Type*} [Fintype S] [Fintype I]

/-- A scalar matrix acting on module-valued charges. -/
def act {m n : Type*} [Fintype n] (A : Matrix m n R) (v : n → H) : m → H :=
  fun i => ∑ j, A i j • v j

omit [DecidableEq V] in
theorem act_add {m n : Type*} [Fintype n] (A : Matrix m n R) (v w : n → H) :
    act A (v + w) = act A v + act A w := by
  funext i; simp [act, smul_add, sum_add_distrib]

theorem act_mul {m n p : Type*} [Fintype n] [Fintype p] (A : Matrix m n R)
    (B : Matrix n p R) (v : p → H) : act (A * B) v = act A (act B v) := by
  funext i
  simp only [act, Matrix.mul_apply, sum_smul, smul_sum, mul_smul]
  exact sum_comm

theorem act_sub_mat {m n : Type*} [Fintype n] (A B : Matrix m n R) (v : n → H) :
    act (A - B) v = act A v - act B v := by
  funext i; simp [act, sub_smul, sum_sub_distrib]

theorem act_sub_vec {m n : Type*} [Fintype n] (A : Matrix m n R) (v w : n → H) :
    act A (v - w) = act A v - act A w := by
  funext i; simp [act, smul_sub, sum_sub_distrib]

theorem act_one [DecidableEq I] (v : I → H) : act (1 : Matrix I I R) v = v := by
  funext i; simp [act, Matrix.one_apply]

/-- **Terminal response.** Let `K` solve the interior equations
    `L_II K_I + L_IS K_S = J_I`, and let `M` be a left inverse of `L_II`.
    Then the terminal values of `L K` are the Schur complement
    `Λ = L_SS − L_SI M L_IS` (the Kron-reduced operator, the
    Dirichlet-to-Neumann map) applied to `K_S`, plus the effective charge
    `L_SI M J_I` of the interior sources. -/
theorem terminal_response [DecidableEq I] (L_SS : Matrix S S R) (L_SI : Matrix S I R)
    (L_IS : Matrix I S R) (L_II M : Matrix I I R) (hM : M * L_II = 1)
    (K_S : S → H) (K_I : I → H) (J_I : I → H)
    (hint : act L_II K_I + act L_IS K_S = J_I) :
    act L_SS K_S + act L_SI K_I =
      act (L_SS - L_SI * M * L_IS) K_S + act (L_SI * M) J_I := by
  have h1 : act M J_I = K_I + act (M * L_IS) K_S := by
    rw [← hint, act_add, ← act_mul, ← act_mul, hM, act_one]
  have hKI : K_I = act M J_I - act (M * L_IS) K_S := by
    rw [h1]; abel
  rw [hKI, act_sub_vec, act_sub_mat, Matrix.mul_assoc, act_mul L_SI (M * L_IS),
    act_mul L_SI M]
  abel

/-- The terminal flux pairing of a harmonic extension is the
    Dirichlet-to-Neumann form of its boundary values, plus the pairing of
    the boundary values with the effective charge. -/
theorem terminal_pairing [DecidableEq I] (β : H →ₗ[R] H →ₗ[R] R)
    (L_SS : Matrix S S R) (L_SI : Matrix S I R)
    (L_IS : Matrix I S R) (L_II M : Matrix I I R) (hM : M * L_II = 1)
    (K_S : S → H) (K_I : I → H) (J_I : I → H)
    (hint : act L_II K_I + act L_IS K_S = J_I) :
    ∑ s, β (K_S s) ((act L_SS K_S + act L_SI K_I) s) =
      ∑ s, β (K_S s) (act (L_SS - L_SI * M * L_IS) K_S s) +
        ∑ s, β (K_S s) (act (L_SI * M) J_I s) := by
  rw [terminal_response L_SS L_SI L_IS L_II M hM K_S K_I J_I hint, ← sum_add_distrib]
  refine sum_congr rfl fun s _ => ?_
  rw [Pi.add_apply, map_add]

/-! ### The screened operator on the vertex blocks -/

/-- The matrix of `L = −Δ + m²`. -/
def lapMat (κ : V → V → R) (m2 : R) : Matrix V V R :=
  fun x y => (if x = y then m2 + ∑ z, κ x z else 0) - κ x y

theorem act_lapMat (κ : V → V → R) (m2 : R) (K : V → H) (x : V) :
    act (lapMat κ m2) K x = screenedOp κ m2 K x := by
  simp only [act, lapMat, screenedOp, sub_smul, sum_sub_distrib, ite_smul, zero_smul,
    sum_ite_eq, mem_univ, if_true, add_smul, smul_sub, Finset.sum_smul]
  abel

omit [DecidableEq V] in
/-- Splitting the action of a matrix along a predicate on the vertices. -/
theorem act_split (p : V → Prop) [DecidablePred p] (L : Matrix V V R) (K : V → H) (x : V) :
    act L K x = (∑ y : {y // p y}, L x y • K y) + ∑ y : {y // ¬p y}, L x y • K y :=
  (Fintype.sum_subtype_add_sum_subtype p fun y => L x y • K y).symm

/-- **Dirichlet-to-Neumann map of the screened network.** Split the vertices
    into terminals (`p`) and interior (`¬p`). If `L K = J` at every interior
    vertex and `M` is a left inverse of the interior block of `L`, then at
    every terminal `(L K)_s` is the Schur complement of `L` (its Kron
    reduction onto the terminals) applied to `K|_S`, plus the effective charge
    of the interior sources. -/
theorem screened_terminal_response (p : V → Prop) [DecidablePred p]
    (κ : V → V → R) (m2 : R) (K J : V → H)
    (M : Matrix {y // ¬p y} {y // ¬p y} R)
    (hM : M * (lapMat κ m2).submatrix (Subtype.val : {y // ¬p y} → V)
      (Subtype.val : {y // ¬p y} → V) = 1)
    (hint : ∀ i : {y // ¬p y}, screenedOp κ m2 K i = J i) (s : {y // p y}) :
    screenedOp κ m2 K s =
      act ((lapMat κ m2).submatrix (Subtype.val : {y // p y} → V)
            (Subtype.val : {y // p y} → V) -
          (lapMat κ m2).submatrix (Subtype.val : {y // p y} → V)
            (Subtype.val : {y // ¬p y} → V) * M *
            (lapMat κ m2).submatrix (Subtype.val : {y // ¬p y} → V)
              (Subtype.val : {y // p y} → V)) (K ∘ Subtype.val) s +
        act ((lapMat κ m2).submatrix (Subtype.val : {y // p y} → V)
          (Subtype.val : {y // ¬p y} → V) * M) (J ∘ Subtype.val) s := by
  set L := lapMat κ m2
  have hint' : act (L.submatrix (Subtype.val : {y // ¬p y} → V) (Subtype.val : {y // ¬p y} → V))
        (K ∘ Subtype.val) +
      act (L.submatrix (Subtype.val : {y // ¬p y} → V) (Subtype.val : {y // p y} → V))
        (K ∘ Subtype.val) = J ∘ Subtype.val := by
    funext i
    have h := act_split p L K i
    rw [act_lapMat, hint i] at h
    simp only [Pi.add_apply, Function.comp_apply, h, act, Matrix.submatrix_apply]
    exact add_comm _ _
  have h := congrFun (terminal_response
    (L.submatrix (Subtype.val : {y // p y} → V) (Subtype.val : {y // p y} → V))
    (L.submatrix (Subtype.val : {y // p y} → V) (Subtype.val : {y // ¬p y} → V))
    (L.submatrix (Subtype.val : {y // ¬p y} → V) (Subtype.val : {y // p y} → V))
    (L.submatrix (Subtype.val : {y // ¬p y} → V) (Subtype.val : {y // ¬p y} → V)) M hM
    (K ∘ Subtype.val) (K ∘ Subtype.val)
    (J ∘ Subtype.val) hint') s
  simp only [Pi.add_apply] at h
  rw [← h, ← act_lapMat κ m2 K s, act_split p L K s]
  simp only [act, Matrix.submatrix_apply, Function.comp_apply]

/-! ### Bridge to the Madelung (Bohm) pressure -/

/-- **Bohm bridge.** Take scalar charges, `β = LinearMap.mul`, no shunt, and
    let `Q` be the Madelung pressure at the terminals, `K s * Q s = (−Δ K) s`
    (which is `Q_s = (−ΔK)_s / K_s` when `K s` is a unit). If `K` is harmonic
    off the terminals, the doubled Dirichlet energy of `K` is twice the
    `K²`-weighted Madelung pressure at the terminals: with `K = √ρ`, this is
    the discrete `∫ ρ Q = ∫ |∇√ρ|²`, with no factor `1/2` formed. -/
theorem energy_eq_madelung (κ : V → V → R) (hκ : ∀ x y, κ x y = κ y x)
    (S : Finset V) (K Q : V → R)
    (hharm : ∀ x ∉ S, screenedOp κ 0 K x = 0)
    (hQ : ∀ s ∈ S, K s * Q s = screenedOp κ 0 K s) :
    interiorEnergy κ (LinearMap.mul R R) univ K = 2 * ∑ s ∈ S, K s ^ 2 * Q s := by
  have h := energy_eq_terminal_flux κ hκ (LinearMap.mul R R) 0 S K hharm
  rw [mul_zero, zero_mul, zero_add] at h
  rw [h]
  congr 1
  refine sum_congr rfl fun s hs => ?_
  rw [LinearMap.mul_apply', ← hQ s hs]
  ring

/-! ### Non-abelian boundary term and its trace -/

section NonAbelian

variable {A : Type*} [Ring A]

/-- The covariant coboundary of an `A`-valued `0`-cochain along edge
    transports `T x y ∈ A`: `(d_T K)(x, y) = T x y * K y − K x`. -/
def covCobound (T : V → V → A) (K : V → A) (x y : V) : A := T x y * K y - K x

omit [Fintype V] [DecidableEq V] in
/-- With trivial transports the covariant coboundary is the coboundary. -/
theorem covCobound_one (K : V → A) (x y : V) :
    covCobound (fun _ _ => (1 : A)) K x y = cobound K x y := by
  simp [covCobound, cobound]

/-- **Wilson identity.** For a unit `h` with inverse `h'` in any ring,
    `2 − h − h⁻¹ = (h − 1)(h⁻¹ − 1)`: the Wilson-loop form of the boundary
    holonomy is exactly a product of two curvatures `F = h − 1`. -/
theorem wilson_eq_curvature_product (h h' : A) (hh' : h * h' = 1) :
    (2 : A) - h - h' = (h - 1) * (h' - 1) := by
  rw [sub_mul, mul_sub, mul_sub, hh', mul_one, one_mul, one_mul, ← one_add_one_eq_two]
  abel

/-- **Traced Wilson identity.** For any additive map `τ : A → R` (a trace,
    or the Frobenius form), the class-function boundary term
    `τ(2 − h − h⁻¹)` is the pairing `τ((h − 1)(h⁻¹ − 1))` of the curvature
    with the curvature of the reversed loop. -/
theorem trace_wilson (τ : A →+ R) (h h' : A) (hh' : h * h' = 1) :
    τ (2 - h - h') = τ ((h - 1) * (h' - 1)) := by
  rw [wilson_eq_curvature_product h h' hh']

end NonAbelian

end Response

/-! ### Order: the hypotheses of `boundaryPressure`, discharged -/

section Order

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
variable {H : Type*} [AddCommGroup H] [Module R H]
variable {V : Type*} [Fintype V] [DecidableEq V]

/-- With non-negative conductances and a positive semidefinite pairing, the
    boundary pairing `∮⟨d_q K, d_q K⟩` is non-negative. This is the hypothesis
    `0 ≤ bN` of `QOU.Information.boundaryPressure_nonneg`, now a theorem for
    the constructed pairing. -/
theorem boundaryPairing_nonneg (κ : V → V → R) (hκ : ∀ x y, 0 ≤ κ x y)
    (β : H →ₗ[R] H →ₗ[R] R) (hβ : ∀ v, 0 ≤ β v v) (qinv : R)
    (vert : V → V → Prop) [DecidableRel vert] (U : Finset V) (K : V → H) :
    0 ≤ boundaryPairing κ β qinv vert U K K :=
  sum_nonneg fun x _ => sum_nonneg fun y _ => mul_nonneg (hκ x y) (hβ _)

/-- If `q⁻² ≤ 1`, the `d_q` boundary pairing is at most the classical one:
    the deformation only lowers horizontal conductances. -/
theorem boundaryPairing_le_classical (κ : V → V → R) (hκ : ∀ x y, 0 ≤ κ x y)
    (β : H →ₗ[R] H →ₗ[R] R) (hβ : ∀ v, 0 ≤ β v v) (qinv : R) (hq : qinv ^ 2 ≤ 1)
    (vert : V → V → Prop) [DecidableRel vert] (U : Finset V) (K : V → H) :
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

open Matrix

variable {R : Type*} [CommRing R] {S I : Type*} [Fintype S] [Fintype I]

omit [Fintype S] in
theorem dot_mulVec_symm (A : Matrix I I R) (hA : Aᵀ = A) (x y : I → R) :
    x ⬝ᵥ (A *ᵥ y) = y ⬝ᵥ (A *ᵥ x) := by
  rw [dotProduct_mulVec, ← hA, vecMul_transpose, dotProduct_comm, hA]

theorem dot_mulVec_transpose (B : Matrix I S R) (f : S → R) (v : I → R) :
    f ⬝ᵥ (Bᵀ *ᵥ v) = v ⬝ᵥ (B *ᵥ f) := by
  rw [dotProduct_mulVec, vecMul_transpose, dotProduct_comm]

/-- **Completing the square.** Let `L = [[L_SS, L_ISᵀ], [L_IS, L_II]]` with
    `L_II` symmetric and `M` a right inverse of `L_II`. For boundary values
    `f` and interior values `φ`, the quadratic action splits as the interior
    action of `φ` minus the harmonic extension `h = −M L_IS f`, plus the
    Dirichlet-to-Neumann form of `f`:
    `Q(f, φ) = (φ − h)·L_II(φ − h) + f·Λ f`, with `Λ = L_SS − L_ISᵀ M L_IS`.
    So the dependence of a Gaussian action on the boundary values, after the
    interior is integrated out, is exactly the Kron-reduced form. -/
theorem action_eq_interior_add_dtn [DecidableEq I] (L_SS : Matrix S S R) (L_IS : Matrix I S R)
    (L_II M : Matrix I I R) (hII : L_IIᵀ = L_II) (hM : L_II * M = 1)
    (f : S → R) (φ : I → R) :
    f ⬝ᵥ (L_SS *ᵥ f) + 2 * (f ⬝ᵥ (L_ISᵀ *ᵥ φ)) + φ ⬝ᵥ (L_II *ᵥ φ) =
      (φ + M *ᵥ (L_IS *ᵥ f)) ⬝ᵥ (L_II *ᵥ (φ + M *ᵥ (L_IS *ᵥ f))) +
        f ⬝ᵥ ((L_SS - L_ISᵀ * M * L_IS) *ᵥ f) := by
  set g := L_IS *ᵥ f
  have hLM : L_II *ᵥ (M *ᵥ g) = g := by rw [mulVec_mulVec, hM, one_mulVec]
  have h1 : (M *ᵥ g) ⬝ᵥ (L_II *ᵥ φ) = φ ⬝ᵥ g := by
    rw [dot_mulVec_symm L_II hII, hLM]
  have h2 : f ⬝ᵥ ((L_ISᵀ * M * L_IS) *ᵥ f) = (M *ᵥ g) ⬝ᵥ g := by
    rw [← mulVec_mulVec, ← mulVec_mulVec, dot_mulVec_transpose]
  have h3 : f ⬝ᵥ (L_ISᵀ *ᵥ φ) = φ ⬝ᵥ g := dot_mulVec_transpose L_IS f φ
  rw [sub_mulVec, dotProduct_sub, h2, h3, mulVec_add, hLM, add_dotProduct, dotProduct_add,
    dotProduct_add, h1]
  ring

end Square

end QOU.Information.BoundaryPairing

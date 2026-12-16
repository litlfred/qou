import Mathlib.Tactic

/-!
# The rank-(1,1) q-tensor element on the nucleon block is one number

The braid side of `conj:shared-spin-isospin-element`. `U_q(sl₂)` acts on `V = R²` by
`K = diag(q, q⁻¹)`, `E = e₁₂`, `F = e₂₁`, with the coproduct
`Δ K = K ⊗ K`, `Δ E = E ⊗ K + 1 ⊗ E`, `Δ F = F ⊗ 1 + K⁻¹ ⊗ F` (the one of
`QOU.BraidsAndKnots.QuantumSchurWeylSl2`) and antipode `S E = −E K⁻¹`, `S F = −K F`.
The adjoint action is `ad_E A = (E A − A E) K⁻¹`, `ad_F A = F A − K⁻¹ A K F`,
`ad_K A = K A K⁻¹`.

Basis-free and ring-first (no `Matrix`, no division): `q` and `qi` are elements of a
commutative ring with `q * qi = 1`.

* `qtr_adE`, `qtr_adF`, `qtr_adK`: in any ring `A` with a cyclic additive functional `τ`
  (for `End V`, the trace) and a unit `K`, the quantum trace `x ↦ τ (K x)` is invariant
  under the adjoint action. So its kernel is an `ad`-submodule; when `[2]_q = q + q⁻¹` is a
  unit, `1` spans a complement and the kernel is the adjoint (spin-1) copy. At `q² = −1`
  this fails.
* Weight-zero operators on `V` are diagonal, `diag(a, b)`, for `q² − 1` a non-zero-divisor
  (`(K A K⁻¹)₀₁ = q² A₀₁`). On them `qtr = q a + q⁻¹ b`, and `Z = ad_E F = diag(q⁻¹, −q)`.
  `two_mul_diag`: `[2]_q · diag(a, b) = qtr · 1 + (a − b) · Z`.
  `diag_of_qtr_zero`: `qtr = 0` forces `diag(a, b) = (q a) · Z`.
* `nucleon_block_rank_one`: on `V ⊠ V` (spin ⊠ isospin), a diagonal operator killed by
  both partial quantum traces is `β · (Z ⊗ Z)` with `β = q² a₀₀`. Its four nucleon elements
  are `β · (qi², −1, −1, q²)` (spin-up proton, spin-up neutron, spin-down proton,
  spin-down neutron).
* `nucleon_elements_proportional`: two such operators (the `(adjoint, adjoint)` components
  of a magnetic and of an axial operator) satisfy `B₀₀ · A_st = A₀₀ · B_st`.
* `neutron_up_eq`: the spin-up neutron element is `−q²` times the spin-up proton element;
  `neutron_up_eq_neg_iff`: it is minus the proton element iff `(q² − 1) · a₀₀ = 0`.
* `undeformed_rank_one_iff`: the undeformed `σ_z τ₃` pattern `(1, −1, −1, 1)` lies in the
  `(adjoint, adjoint)` part iff `q² = 1`.

**What is a hypothesis, not a theorem, here.** Three identifications are stated, not
formalised: (i) the coordinate facts `Z = ad_E F` and "weight zero is diagonal" (a 2 × 2
computation); (ii) when `[2]_q` is a unit, the `(adjoint, adjoint)` part of
`End V ⊗ End V` is the joint kernel of the two partial quantum traces, since
`End V = R · 1 ⊕ ker qtr` as `ad`-modules; (iii) the reduction from `V^{⊗3} ⊠ V^{⊗3}` to
the nucleon block (the `q`-Wigner–Eckart step: compressing onto a `(½, ½)` isotypic copy
commutes with `ad`, and an operator on the multiplicity space rides along entrywise).
The exponent's sign is a convention: the other standard coproduct (or calling the other
basis vector the proton) gives `−q⁻²`; that the ratio differs from `−1` at `q² ≠ 1` is not.

No measured value enters.
-/

namespace QOU.StandardModel.NucleonQTensorElement

variable {R : Type*} [CommRing R]

section Invariance

variable {A : Type*} [Ring A] (τ : A →+ R) (hτ : ∀ x y : A, τ (x * y) = τ (y * x))
variable (K Ki E F : A) (hK : K * Ki = 1) (hK' : Ki * K = 1)

/-- `ad_E x = (E x − x E) K⁻¹`. -/
def adE (x : A) : A := (E * x - x * E) * Ki

/-- `ad_F x = F x − K⁻¹ x K F`. -/
def adF (x : A) : A := F * x - Ki * x * K * F

/-- `ad_K x = K x K⁻¹`. -/
def adK (x : A) : A := K * x * Ki

/-- The quantum trace `x ↦ τ (K x)`. -/
def qtr (x : A) : R := τ (K * x)

include hτ hK' in
/-- `ad_E` lands in the kernel of the quantum trace (`ε(E) = 0`). -/
theorem qtr_adE (x : A) : qtr τ K (adE Ki E x) = 0 := by
  unfold qtr adE
  rw [show K * ((E * x - x * E) * Ki) = (K * (E * x - x * E)) * Ki by noncomm_ring, hτ,
    ← mul_assoc, hK', one_mul, map_sub, hτ E x, sub_self]

include hτ hK in
/-- `ad_F` lands in the kernel of the quantum trace (`ε(F) = 0`). -/
theorem qtr_adF (x : A) : qtr τ K (adF K Ki F x) = 0 := by
  unfold qtr adF
  have e : K * (F * x - Ki * x * K * F) = (K * F) * x - x * (K * F) := by
    rw [mul_sub, show K * (Ki * x * K * F) = (K * Ki) * (x * (K * F)) by noncomm_ring, hK,
      one_mul, ← mul_assoc]
  rw [e, map_sub, hτ x (K * F), sub_self]

include hτ hK' in
/-- `ad_K` preserves the quantum trace (`ε(K) = 1`). -/
theorem qtr_adK (x : A) : qtr τ K (adK K Ki x) = qtr τ K x := by
  unfold qtr adK
  rw [show K * (K * x * Ki) = (K * (K * x)) * Ki by noncomm_ring, hτ, ← mul_assoc, hK', one_mul]

end Invariance

/-! ## Diagonal operators on `V` -/

/-- The quantum trace of `diag(a, b)`: `q a + q⁻¹ b`. -/
def qtrD (q qi a b : R) : R := q * a + qi * b

/-- The weight-zero split: `[2]_q · diag(a, b) = qtr · 1 + (a − b) · Z`, `Z = diag(q⁻¹, −q)`. -/
theorem two_mul_diag (q qi a b : R) :
    (q + qi) * a = qtrD q qi a b + (a - b) * qi ∧
      (q + qi) * b = qtrD q qi a b + (a - b) * (-q) := by
  unfold qtrD; constructor <;> ring

/-- `qtr Z = 0`. -/
theorem qtr_Z (q qi : R) : qtrD q qi qi (-q) = 0 := by unfold qtrD; ring

/-- The weight-zero part of the adjoint copy is one line: `qtr = 0` forces
`diag(a, b) = (q a) · Z`. -/
theorem diag_of_qtr_zero {q qi : R} (h : q * qi = 1) (a b : R) (h0 : qtrD q qi a b = 0) :
    a = (q * a) * qi ∧ b = (q * a) * (-q) := by
  unfold qtrD at h0
  constructor
  · linear_combination (-a) * h
  · linear_combination q * h0 - b * h

/-! ## The nucleon block `V ⊠ V` (spin ⊠ isospin)

A weight-`(0,0)` operator on `V ⊠ V` is diagonal; write its entries `a s t`, `s` the spin
index and `t` the isospin index (`0` = up / proton, `1` = down / neutron). The
`(adjoint, adjoint)` part is the joint kernel of the two partial quantum traces. -/

/-- The spin partial quantum trace vanishes. -/
def SpinQtrZero (q qi : R) (a : Fin 2 → Fin 2 → R) : Prop := ∀ t, q * a 0 t + qi * a 1 t = 0

/-- The isospin partial quantum trace vanishes. -/
def IsoQtrZero (q qi : R) (a : Fin 2 → Fin 2 → R) : Prop := ∀ s, q * a s 0 + qi * a s 1 = 0

/-- The diagonal of `Z`: `z 0 = q⁻¹`, `z 1 = −q`. -/
def z (q qi : R) : Fin 2 → R := ![qi, -q]

/-- `Z ⊗ Z` lies in the `(adjoint, adjoint)` part. -/
theorem ZZ_adjoint_adjoint (q qi : R) :
    SpinQtrZero q qi (fun s t => z q qi s * z q qi t) ∧
      IsoQtrZero q qi (fun s t => z q qi s * z q qi t) := by
  constructor <;> intro i <;> fin_cases i <;> simp [z] <;> ring

/-- **The nucleon element is one number.** A weight-`(0,0)` operator in the
`(adjoint, adjoint)` part is `β · (Z ⊗ Z)` with `β = q² a₀₀`. -/
theorem nucleon_block_rank_one {q qi : R} (h : q * qi = 1) (a : Fin 2 → Fin 2 → R)
    (hs : SpinQtrZero q qi a) (hi : IsoQtrZero q qi a) :
    ∀ s t, a s t = (q * q * a 0 0) * (z q qi s * z q qi t) := by
  have s0 := hs 0; have s1 := hs 1; have i0 := hi 0
  intro s t; fin_cases s <;> fin_cases t <;> simp [z]
  · linear_combination (-(a 0 0) * (q * qi + 1)) * h
  · linear_combination q * i0 + (q * q * a 0 0 - a 0 1) * h
  · linear_combination q * s0 + (q * q * a 0 0 - a 1 0) * h
  · linear_combination q * s1 - q ^ 3 * i0 + (q * q * a 0 1 - a 1 1) * h

/-- The spin-up neutron element is `−q²` times the spin-up proton element. -/
theorem neutron_up_eq {q qi : R} (h : q * qi = 1) (a : Fin 2 → Fin 2 → R)
    (hs : SpinQtrZero q qi a) (hi : IsoQtrZero q qi a) : a 0 1 = -(q * q) * a 0 0 := by
  have := nucleon_block_rank_one h a hs hi 0 1
  rw [this]; simp [z]; linear_combination (q * q * a 0 0) * h

/-- The neutron element is minus the proton element iff `(q² − 1) a₀₀ = 0`. -/
theorem neutron_up_eq_neg_iff {q qi : R} (h : q * qi = 1) (a : Fin 2 → Fin 2 → R)
    (hs : SpinQtrZero q qi a) (hi : IsoQtrZero q qi a) :
    a 0 1 = -a 0 0 ↔ (q * q - 1) * a 0 0 = 0 := by
  rw [neutron_up_eq h a hs hi]
  constructor
  · intro e; linear_combination -e
  · intro e; linear_combination -e

/-- **Two channels read proportional elements.** Two operators in the
`(adjoint, adjoint)` weight-`(0,0)` part (a magnetic and an axial one) satisfy
`B₀₀ · A_st = A₀₀ · B_st` on every nucleon state. -/
theorem nucleon_elements_proportional {q qi : R} (h : q * qi = 1)
    (a b : Fin 2 → Fin 2 → R) (has : SpinQtrZero q qi a) (hai : IsoQtrZero q qi a)
    (hbs : SpinQtrZero q qi b) (hbi : IsoQtrZero q qi b) :
    ∀ s t, b 0 0 * a s t = a 0 0 * b s t := by
  intro s t
  rw [nucleon_block_rank_one h a has hai s t, nucleon_block_rank_one h b hbs hbi s t]
  ring

/-- The undeformed pattern `σ_z τ₃ = (1, −1, −1, 1)`. -/
def undeformed : Fin 2 → Fin 2 → R := fun s t => (if s = 0 then 1 else -1) * (if t = 0 then 1 else -1)

/-- **The undeformed operator is in the `(adjoint, adjoint)` part iff `q² = 1`.** -/
theorem undeformed_rank_one_iff {q qi : R} (h : q * qi = 1) :
    (SpinQtrZero q qi undeformed ∧ IsoQtrZero q qi undeformed) ↔ q * q = 1 := by
  constructor
  · rintro ⟨hs, -⟩
    have := hs 0
    simp [undeformed] at this
    linear_combination q * this + h
  · intro hq
    have hqi : qi = q := by linear_combination -(qi * hq) + q * h
    constructor <;> intro i <;> fin_cases i <;> simp [undeformed, hqi]

end QOU.StandardModel.NucleonQTensorElement

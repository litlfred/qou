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

* `nucleon_block_of_coefficients`: the step from three quarks to the nucleon block, for the matrix coefficients of any operator
  algebra with a spin and an isospin action.
* `nucleon_q_tensor_element`: every item of `prop:nucleon-q-tensor-element` in one statement.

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

/-! ## Every item in one statement -/

/-- The diagonal of `K`. -/
def kd (q qi : R) : Fin 2 → R := ![q, qi]

/-- **The matrix coefficients of one action on a copy of `V`.** `c i j x` is the coefficient `p i (x (w j))` of an operator `x`,
where `w 0, w 1` spans a copy of `V` in a module and `p 0, p 1` are the coordinates of a module map to `V`. The fields say how the
coefficients change when `x` is multiplied by `K`, `E`, `F` on the left or on the right. -/
structure BlockCoeff {A : Type*} [Ring A] (q qi : R) (K E F : A) (c : Fin 2 → Fin 2 → A →+ R) : Prop where
  kl : ∀ i j x, c i j (K * x) = kd q qi i * c i j x
  kr : ∀ i j x, c i j (x * K) = kd q qi j * c i j x
  el0 : ∀ j x, c 0 j (E * x) = c 1 j x
  el1 : ∀ j x, c 1 j (E * x) = 0
  er0 : ∀ i x, c i 0 (x * E) = 0
  er1 : ∀ i x, c i 1 (x * E) = c i 0 x
  fl0 : ∀ j x, c 0 j (F * x) = 0
  fl1 : ∀ j x, c 1 j (F * x) = c 0 j x
  fr0 : ∀ i x, c i 0 (x * F) = c i 1 x
  fr1 : ∀ i x, c i 1 (x * F) = 0

namespace BlockCoeff

variable {A : Type*} [Ring A] {q qi : R} {K Ki E F : A} {c : Fin 2 → Fin 2 → A →+ R}

theorem kd_mul (h : q * qi = 1) (i : Fin 2) : kd qi q i * kd q qi i = 1 := by
  fin_cases i
  · exact (mul_comm _ _).trans h
  · exact h

theorem kir (p : BlockCoeff q qi K E F c) (h : q * qi = 1) (hK : Ki * K = 1) (i j : Fin 2) (x : A) :
    c i j (x * Ki) = kd qi q j * c i j x := by
  have e := p.kr i j (x * Ki)
  rw [mul_assoc, hK, mul_one] at e
  linear_combination (-kd qi q j) * e - c i j (x * Ki) * kd_mul h j

theorem kil (p : BlockCoeff q qi K E F c) (h : q * qi = 1) (hK : K * Ki = 1) (i j : Fin 2) (x : A) :
    c i j (Ki * x) = kd qi q i * c i j x := by
  have e := p.kl i j (Ki * x)
  rw [← mul_assoc, hK, one_mul] at e
  linear_combination (-kd qi q i) * e - c i j (Ki * x) * kd_mul h i

/-- An operator of weight zero has coefficients of weight zero. -/
theorem weight (p : BlockCoeff q qi K E F c) (h : q * qi = 1) (hK : Ki * K = 1) {a : A} (ha : K * a * Ki = a) (i j : Fin 2) :
    kd q qi i * c i j a * kd qi q j = c i j a := by
  have e := p.kir h hK i j (K * a)
  rw [ha, p.kl] at e
  linear_combination -e

/-- The partial quantum trace of a sum of a value of `ad_E` and a value of `ad_F` is zero. -/
theorem qtr_zero (p : BlockCoeff q qi K E F c) (h : q * qi = 1) (hK : Ki * K = 1) (hK' : K * Ki = 1) (b d : A) :
    ∑ i, kd q qi i * c i i (adE Ki E b + adF K Ki F d) = 0 := by
  have e : ∀ i, c i i (adE Ki E b) = kd qi q i * (c i i (E * b) - c i i (b * E)) := fun i => by
    rw [adE, p.kir h hK, map_sub]
  have f0 : c 0 0 (adF K Ki F d) = -(qi * (qi * c 0 1 d)) := by
    rw [adF, map_sub, p.fl0, p.fr0, p.kr, p.kil h hK']
    simp [kd]
  have f1 : c 1 1 (adF K Ki F d) = c 0 1 d := by
    rw [adF, map_sub, p.fl1, p.fr1, sub_zero]
  rw [Fin.sum_univ_two, map_add, map_add, e, e, f0, f1, p.el0, p.er0, p.el1, p.er1]
  simp [kd]
  linear_combination (-(qi * c 0 1 d)) * h

end BlockCoeff

/-- **An operator on the block, weight `(0, 0)` and in the kernel of both partial quantum traces.** -/
theorem nucleon_block_matrix {q qi : R} (h : q * qi = 1) (hreg : ∀ r : R, (q * q - 1) * r = 0 → r = 0)
    (a : Fin 2 → Fin 2 → Fin 2 → Fin 2 → R)
    (ws : ∀ s t s' t', kd q qi s * a s t s' t' * kd qi q s' = a s t s' t')
    (wi : ∀ s t s' t', kd q qi t * a s t s' t' * kd qi q t' = a s t s' t')
    (ts : ∀ t t', ∑ s, kd q qi s * a s t s t' = 0) (ti : ∀ s s', ∑ t, kd q qi t * a s t s' t = 0) :
    ∃ β : R, (∀ s t s' t', a s t s' t' = if s = s' ∧ t = t' then β * (z q qi s * z q qi t) else 0) ∧
      a 0 0 0 0 = β * qi ^ 2 ∧ a 0 1 0 1 = β * (-1) ∧ a 1 0 1 0 = β * (-1) ∧ a 1 1 1 1 = β * q ^ 2 ∧
      a 0 1 0 1 = -q ^ 2 * a 0 0 0 0 ∧ (a 0 1 0 1 = -a 0 0 0 0 ↔ (q ^ 2 - 1) * β = 0) := by
  have h' : qi * q = 1 := (mul_comm _ _).trans h
  have r1 : ∀ r : R, q * r * q = r → r = 0 := fun r hr => hreg r (by linear_combination hr)
  have r2 : ∀ r : R, qi * r * qi = r → r = 0 := fun r hr => hreg r (by linear_combination (-(q * q)) * hr + r * (q * qi + 1) * h)
  have o : ∀ (f : Fin 2 → Fin 2 → R), (∀ s s', kd q qi s * f s s' * kd qi q s' = f s s') → ∀ s s', s ≠ s' → f s s' = 0 := by
    intro f hf s s' hne
    have := hf s s'
    fin_cases s <;> fin_cases s' <;> simp [kd] at hne this ⊢
    · exact r1 _ this
    · exact r2 _ this
  have o1 : ∀ s t s' t', s ≠ s' → a s t s' t' = 0 := fun s t s' t' => o (fun s s' => a s t s' t') (fun s s' => ws s t s' t') s s'
  have o2 : ∀ s t s' t', t ≠ t' → a s t s' t' = 0 := fun s t s' t' => o (fun t t' => a s t s' t') (fun t t' => wi s t s' t') t t'
  have hs : SpinQtrZero q qi fun s t => a s t s t := fun t => by simpa [Fin.sum_univ_two, kd] using ts t t
  have hi : IsoQtrZero q qi fun s t => a s t s t := fun s => by simpa [Fin.sum_univ_two, kd] using ti s s
  have m := nucleon_block_rank_one h _ hs hi
  have n := neutron_up_eq h _ hs hi
  refine ⟨q * q * a 0 0 0 0, fun s t s' t' => ?_, ?_, ?_, ?_, ?_, by linear_combination n, ?_⟩
  · split_ifs with c
    · obtain ⟨rfl, rfl⟩ := c
      exact m s t
    · by_cases c1 : s = s'
      · exact o2 _ _ _ _ fun c2 => c ⟨c1, c2⟩
      · exact o1 _ _ _ _ c1
  · have := m 0 0; simp [z] at this; linear_combination this
  · have := m 0 1; simp [z] at this; linear_combination this - q * q * a 0 0 0 0 * h
  · have := m 1 0; simp [z] at this; linear_combination this - q * q * a 0 0 0 0 * h
  · have := m 1 1; simp [z] at this; linear_combination this
  · refine (neutron_up_eq_neg_iff h _ hs hi).trans ⟨fun k => by linear_combination (q * q) * k, fun k => ?_⟩
    linear_combination (qi * qi) * k - (q * q - 1) * a 0 0 0 0 * (q * qi + 1) * h

/-- **From three quarks to the nucleon block.** `A` is an algebra of operators with a spin action `Ks, Es, Fs` and an isospin action
`Kt, Et, Ft`, and `c s t s' t'` are the matrix coefficients on a copy of the nucleon block, for example in the operators on three
quarks. If `a` has weight `(0, 0)` and is a sum of values of `ad_E` and `ad_F` for both actions, which holds in the
(adjoint, adjoint) part, then its coefficients are those of `β Z ⊗ Z`. -/
theorem nucleon_block_of_coefficients {A : Type*} [Ring A] {q qi : R} (h : q * qi = 1)
    (hreg : ∀ r : R, (q * q - 1) * r = 0 → r = 0) {Ks Ksi Es Fs Kt Kti Et Ft : A}
    (s1 : Ksi * Ks = 1) (s2 : Ks * Ksi = 1) (t1 : Kti * Kt = 1) (t2 : Kt * Kti = 1)
    (c : Fin 2 → Fin 2 → Fin 2 → Fin 2 → A →+ R)
    (cs : ∀ t t', BlockCoeff q qi Ks Es Fs fun s s' => c s t s' t') (ct : ∀ s s', BlockCoeff q qi Kt Et Ft fun t t' => c s t s' t')
    (a : A) (as : Ks * a * Ksi = a) (at' : Kt * a * Kti = a)
    (hs : ∃ b d, a = adE Ksi Es b + adF Ks Ksi Fs d) (ht : ∃ b d, a = adE Kti Et b + adF Kt Kti Ft d) :
    ∃ β : R, ∀ s t s' t', c s t s' t' a = if s = s' ∧ t = t' then β * (z q qi s * z q qi t) else 0 := by
  obtain ⟨β, hβ, -⟩ := nucleon_block_matrix h hreg (fun s t s' t' => c s t s' t' a)
    (fun s t s' t' => (cs t t').weight h s1 as s s') (fun s t s' t' => (ct s s').weight h t1 at' t t')
    (fun t t' => by obtain ⟨b, d, e⟩ := hs; rw [e]; exact (cs t t').qtr_zero h s1 s2 b d)
    (fun s s' => by obtain ⟨b, d, e⟩ := ht; rw [e]; exact (ct s s').qtr_zero h t1 t2 b d)
  exact ⟨β, hβ⟩

/-- **The nucleon block has one q-tensor element**, every item of `prop:nucleon-q-tensor-element`, over a commutative ring.
(0) In any algebra with a system `e` of 2 × 2 units, `K = diag(q, q⁻¹)`, `E = e₁₂` and `F = e₂₁` give `ad_E F = Z = diag(q⁻¹, -q)` and
`ad_E Z = -q [2] E`. The kernel of the quantum trace is stable under the adjoint action, and if `[2]` is a unit it is a complement
of the scalars, so it is the adjoint part. (1) An operator `a` on the block, with the entry `a s t s' t'` from `(s', t')` to `(s, t)`,
that has weight `(0, 0)` and lies in the kernel of both partial quantum traces is `β Z ⊗ Z`. This needs that `q² - 1` is not a zero
divisor. The same holds for the coefficients, on a copy of the block, of an operator on a larger module such as three quarks, when the
operator has weight `(0, 0)` and is a sum of values of `ad_E` and `ad_F` for the spin and for the isospin action
(`nucleon_block_of_coefficients`). Two such operators have proportional elements. (2) The neutron element is `-q²` times the proton
element, and it is minus the proton element exactly when `(q² - 1) β = 0`. (3) The undeformed operator is in
the (adjoint, adjoint) part exactly when `q² = 1`. -/
theorem nucleon_q_tensor_element {q qi : R} (h : q * qi = 1) :
    (∀ {A : Type*} [Ring A] [Algebra R A] (e : Fin 2 → Fin 2 → A), (∀ i j k l, e i j * e k l = if j = k then e i l else 0) →
      e 0 0 + e 1 1 = 1 →
      let K := q • e 0 0 + qi • e 1 1
      let Ki := qi • e 0 0 + q • e 1 1
      let Z := qi • e 0 0 - q • e 1 1
      (K * Ki = 1 ∧ Ki * K = 1) ∧ adE Ki (e 0 1) (e 1 0) = Z ∧ adE Ki (e 0 1) Z = -((q * (q + qi)) • e 0 1) ∧
      ∀ τ : A →+ R, (∀ x y, τ (x * y) = τ (y * x)) → (∀ (r : R) x, τ (r • x) = r * τ x) → τ (e 0 0) = 1 → τ (e 1 1) = 1 →
        (∀ x, qtr τ K (adE Ki (e 0 1) x) = 0 ∧ qtr τ K (adF K Ki (e 1 0) x) = 0 ∧ qtr τ K (adK K Ki x) = qtr τ K x) ∧
        qtr τ K 1 = q + qi ∧
        (IsUnit (q + qi) → ∀ x, ∃! p : R × A, x = p.1 • (1 : A) + p.2 ∧ qtr τ K p.2 = 0)) ∧
    ((∀ r : R, (q * q - 1) * r = 0 → r = 0) → ∀ a : Fin 2 → Fin 2 → Fin 2 → Fin 2 → R,
      (∀ s t s' t', kd q qi s * a s t s' t' * kd qi q s' = a s t s' t') →
      (∀ s t s' t', kd q qi t * a s t s' t' * kd qi q t' = a s t s' t') →
      (∀ t t', ∑ s, kd q qi s * a s t s t' = 0) → (∀ s s', ∑ t, kd q qi t * a s t s' t = 0) →
      ∃ β : R, (∀ s t s' t', a s t s' t' = if s = s' ∧ t = t' then β * (z q qi s * z q qi t) else 0) ∧
        a 0 0 0 0 = β * qi ^ 2 ∧ a 0 1 0 1 = β * (-1) ∧ a 1 0 1 0 = β * (-1) ∧ a 1 1 1 1 = β * q ^ 2 ∧
        a 0 1 0 1 = -q ^ 2 * a 0 0 0 0 ∧ (a 0 1 0 1 = -a 0 0 0 0 ↔ (q ^ 2 - 1) * β = 0)) ∧
    (∀ {A : Type*} [Ring A] {Ks Ksi Es Fs Kt Kti Et Ft : A}, Ksi * Ks = 1 → Ks * Ksi = 1 → Kti * Kt = 1 → Kt * Kti = 1 →
      ∀ c : Fin 2 → Fin 2 → Fin 2 → Fin 2 → A →+ R, (∀ t t', BlockCoeff q qi Ks Es Fs fun s s' => c s t s' t') →
      (∀ s s', BlockCoeff q qi Kt Et Ft fun t t' => c s t s' t') → (∀ r : R, (q * q - 1) * r = 0 → r = 0) →
      ∀ a : A, Ks * a * Ksi = a → Kt * a * Kti = a → (∃ b d, a = adE Ksi Es b + adF Ks Ksi Fs d) →
      (∃ b d, a = adE Kti Et b + adF Kt Kti Ft d) →
      ∃ β : R, ∀ s t s' t', c s t s' t' a = if s = s' ∧ t = t' then β * (z q qi s * z q qi t) else 0) ∧
    (∀ a b : Fin 2 → Fin 2 → R, SpinQtrZero q qi a → IsoQtrZero q qi a → SpinQtrZero q qi b → IsoQtrZero q qi b →
      ∀ s t, b 0 0 * a s t = a 0 0 * b s t) ∧
    ((SpinQtrZero q qi undeformed ∧ IsoQtrZero q qi undeformed) ↔ q ^ 2 = 1) := by
  have h' : qi * q = 1 := (mul_comm _ _).trans h
  refine ⟨fun {A} _ _ e he h1 => ?_, nucleon_block_matrix h,
    fun {A} _ {Ks Ksi Es Fs Kt Kti Et Ft} s1 s2 t1 t2 c cs ct hreg a as at' hs ht =>
      nucleon_block_of_coefficients h hreg s1 s2 t1 t2 c cs ct a as at' hs ht,
    fun a b h1 h2 h3 h4 => nucleon_elements_proportional h a b h1 h2 h3 h4, by rw [sq]; exact undeformed_rank_one_iff h⟩
  · intro K Ki Z
    have e2 : ∀ x y z w : R, (x • e 0 0 + y • e 1 1) * (z • e 0 0 + w • e 1 1) = (x * z) • e 0 0 + (y * w) • e 1 1 := by
      intro x y z w
      simp [add_mul, mul_add, he, smul_smul, mul_comm]
    have k1 : K * Ki = 1 := by rw [e2, h, h', one_smul, one_smul, h1]
    have k2 : Ki * K = 1 := by rw [e2, h, h', one_smul, one_smul, h1]
    refine ⟨⟨k1, k2⟩, ?_, ?_, fun τ hc hs t0 t1 => ?_⟩
    · simp [adE, Ki, Z, add_mul, mul_add, he, sub_eq_add_neg]
    · simp [adE, Ki, Z, sub_mul, mul_add, mul_sub, he, smul_smul, ← sub_smul, ← neg_smul]
      ring_nf
    · have q1 : qtr τ K 1 = q + qi := by simp [qtr, K, map_add, hs, t0, t1]
      refine ⟨fun x => ⟨qtr_adE τ hc K Ki _ k2 x, qtr_adF τ hc K Ki _ k1 x, qtr_adK τ hc K Ki k2 x⟩, q1, fun hu x => ?_⟩
      obtain ⟨u, hu⟩ := hu.exists_right_inv
      have ql : ∀ (r : R) (y : A), qtr τ K (r • (1 : A) + y) = r * (q + qi) + qtr τ K y := fun r y => by
        rw [← q1]; simp only [qtr, mul_add, map_add, mul_smul_comm, hs]
      refine ⟨(u * qtr τ K x, x - (u * qtr τ K x) • (1 : A)), ⟨by simp, ?_⟩, ?_⟩
      · have := ql (u * qtr τ K x) (x - (u * qtr τ K x) • (1 : A))
        rw [add_sub_cancel] at this
        linear_combination (-1 : R) * this - qtr τ K x * hu
      · rintro ⟨r, y⟩ ⟨h3, h4⟩
        have h5 := ql r y
        rw [h4, add_zero, ← h3] at h5
        have h6 : r = u * qtr τ K x := by rw [h5]; linear_combination (-r) * hu
        exact Prod.ext h6 (by rw [← h6]; exact eq_sub_of_add_eq' h3.symm)

end QOU.StandardModel.NucleonQTensorElement

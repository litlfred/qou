import QOU.Molecular.SigmaPiMixing
import QOU.BraidsAndKnots.QuantumSchurWeylSl2

set_option autoImplicit false

/-!
# The braid counterpart of σ–π mixing

Over a commutative ring with `q u = 1`; `h = q - u`, `[2] = q + u`, `[3] = q² + 1 + u²`. The braid
generators act by `Ř` on `V ⊗ V ⊗ V` (`QOU.QuantumSchurWeylSl2.σop`), which commutes with `U_q(sl₂)`
(`σop_comm_Uq` there).

**A strand that wraps round a symmetrised pair.** On `V(2) ⊗ V(1)` let `Ω` be the operator that is
`[3]` on total spin `3/2` and `0` on total spin `1/2` (`omega`; it commutes with `U_q(sl₂)`:
`omega_comm_K`, `omega_comm_E`, `omega_comm_F`). Embed `V(2)` in `V ⊗ V` as the symmetric part
(`iota`, `iota_symm`). Then the braid `σ₁ σ₀² σ₁`, the third strand going once round the first two, acts as
`u² + q h Ω` (`wrap_iota`). At `q = 1`, `Ω = 2 L·S + 2` (`omega_classical`), so `Ω` is a `q`-version of
the spin–orbit term, and the braid contains it with the coefficient `q h`.
* `omega_up`, `omega_down`: `Ω` on the weights `±1/2`, in the order `(π, σ)`.
* `qham_pure_iff`, `qham_pure_iff_down`: an eigenvector of `a L_z² + c Ω` of weight `±1/2` that is purely
  `π` or purely `σ` exists exactly when `[2] c` is a zero divisor. For the braid itself the condition
  is on `[2] h` (`wrap_pure_iff`): at `q = 1` the wrap is trivial and mixes nothing.
* `omega_shares`: `Ω² = [3] Ω` on weight `1/2`, with diagonal `(u², q [2])`: the shares, out of `[3]`, of
  `π` and `σ` in the line of total spin `3/2`. At `q = 1` they are `1 : 2`.

**What fails.**
* `axial_comm_omega_iff`: `a L_z²` commutes with `Ω` only for `a = 0`. So the axial term is not
  the action of a braid.
* `reflection_iff`: a flux `diag(x, y)` on one strand solves the reflection equation exactly when
  `y h (x - y) = 0`. For `q` generic, an invertible flux with `x ≠ y` is not a type-B braid generator.
* `kramers_split`: with both terms present the operators on the weights `±1/2` have the same trace, and
  their determinants differ by `a c h [2]`: the pairs `±J_z` are no longer degenerate.

**The `(2,1)` block of `H₃`.** Here the label is the spin (`0` or `1`) of the first pair of strands,
that is, the eigenvalue of `σ₀ = q - e₀`.
* `heckeBlock_pure_iff`: `a e₀ + c e₁` has an eigenvector with a sharp label exactly when `[3] c` is a zero
  divisor.
* `photon_mixes`: the photon `1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹` has none if
  `(φ₁ + q φ₀₁)(φ₁ - u φ₀₁) [3]` is not a zero divisor.

The `R`-matrix is Jimbo's (1986). Another `q`-spin–orbit term, built from the universal `R`-matrix, is in
M. Micu, Fl. Stancu, nucl-th/0006081. The reflection equation for a general two-by-two matrix is
solved in `computations/probes/bridge_b/h5_result.md`.
-/

namespace QOU.Molecular.SigmaPiMixingBraid

open QOU.Molecular.SigmaPiMixing QOU.QuantumSchurWeylSl2

variable {R : Type*} [CommRing R]

/-! ### The `q`-spin–orbit operator on `V(2) ⊗ V(1)` -/

/-- `Δ K = K ⊗ K`, with `K = diag(q², 1, u²)` on `V(2)` and `diag(q, u)` on `V(1)`. -/
def dK (q u : R) (w : Vec R) : Vec R :=
  ![pair (q ^ 3 * w 0 0) (q ^ 2 * u * w 0 1),
    pair (q * w 1 0) (u * w 1 1),
    pair (u ^ 2 * q * w 2 0) (u ^ 3 * w 2 1)]

/-- `Δ E = E ⊗ K + 1 ⊗ E`, with `E v₀ = [2] v₊`, `E v₋ = v₀`. -/
def dE (q u : R) (w : Vec R) : Vec R :=
  ![pair ((q + u) * q * w 1 0 + w 0 1) ((q + u) * u * w 1 1),
    pair (q * w 2 0 + w 1 1) (u * w 2 1),
    pair (w 2 1) 0]

/-- `Δ F = F ⊗ 1 + K⁻¹ ⊗ F`, with `F v₊ = v₀`, `F v₀ = [2] v₋`. -/
def dF (q u : R) (w : Vec R) : Vec R :=
  ![pair 0 (u ^ 2 * w 0 0),
    pair (w 0 0) (w 0 1 + w 1 0),
    pair ((q + u) * w 1 0) ((q + u) * w 1 1 + q ^ 2 * w 2 0)]

/-- `Ω`: `[3]` on total spin `3/2`, `0` on total spin `1/2`. -/
def omega (q u : R) (w : Vec R) : Vec R :=
  ![pair ((q ^ 2 + 1 + u ^ 2) * w 0 0) (u ^ 2 * w 0 1 + u * (q + u) * w 1 0),
    pair (w 0 1 + q * (q + u) * w 1 0) (q * w 2 0 + u * (q + u) * w 1 1),
    pair (q ^ 2 * w 2 0 + (q + u) * w 1 1) ((q ^ 2 + 1 + u ^ 2) * w 2 1)]

variable {q u : R}

/-- **`Ω` conserves the total weight.** -/
theorem omega_comm_K (hu : q * u = 1) (w : Vec R) :
    omega q u (dK q u w) = dK q u (omega q u w) := by
  ext i s
  fin_cases i <;> fin_cases s <;> simp [omega, dK] <;> grind

theorem omega_comm_E (hu : q * u = 1) (w : Vec R) :
    omega q u (dE q u w) = dE q u (omega q u w) := by
  ext i s
  fin_cases i <;> fin_cases s <;> simp [omega, dE] <;> grind

theorem omega_comm_F (hu : q * u = 1) (w : Vec R) :
    omega q u (dF q u w) = dF q u (omega q u w) := by
  ext i s
  fin_cases i <;> fin_cases s <;> simp [omega, dF] <;> grind

/-- **At `q = 1`, `Ω = 2 L·S + 2`.** -/
theorem omega_classical (w : Vec R) : omega 1 1 w = twoLS w + 2 • w := by
  ext i s
  fin_cases i <;> fin_cases s <;> simp [omega, twoLS, Lz, E, F, sz, e, f] <;> ring

/-! ### The braid -/

/-- `V(2) ⊗ V(1)` inside `V ⊗ V ⊗ V`: `v₊ = ↑↑`, `v₀ = u ↑↓ + ↓↑`, `v₋ = ↓↓` on the first two strands. -/
def iota (u : R) (w : Vec R) : (Fin 3 → Fin 2) → R := fun x =>
  ![pair (w 0 (x 2)) (u * w 1 (x 2)), pair (w 1 (x 2)) (w 2 (x 2))] (x 0) (x 1)

theorem iota_injective : Function.Injective (iota u) := by
  intro w w' h
  ext i s
  have h0 := congrFun h ![0, 0, s]
  have h1 := congrFun h ![1, 0, s]
  have h2 := congrFun h ![1, 1, s]
  simp [iota] at h0 h1 h2
  fin_cases i <;> assumption

/-- The coefficient of `σ₀` in terms of the letters. -/
theorem σ0_apply (g : (Fin 3 → Fin 2) → R) (a b c : Fin 2) :
    σop q u (0 : Fin 2) g ![a, b, c] = ∑ x, ∑ y, Rc q u a b x y * g ![x, y, c] := by
  have h : ∀ x y, set2 ![a, b, c] (0 : Fin 3) 1 x y = ![x, y, c] := by
    intro x y; ext i; fin_cases i <;> simp [set2]
  simp [σop, slotOp_apply, h]

/-- The coefficient of `σ₁` in terms of the letters. -/
theorem σ1_apply (g : (Fin 3 → Fin 2) → R) (a b c : Fin 2) :
    σop q u (1 : Fin 2) g ![a, b, c] = ∑ x, ∑ y, Rc q u b c x y * g ![a, x, y] := by
  have h : ∀ x y, set2 ![a, b, c] (1 : Fin 3) 2 x y = ![a, x, y] := by
    intro x y; ext i; fin_cases i <;> simp [set2]
  have h2 : (Fin.succ (1 : Fin 2)) = (2 : Fin 3) := rfl
  have h1 : (Fin.castSucc (1 : Fin 2)) = (1 : Fin 3) := rfl
  simp only [σop, slotOp_apply, h1, h2, h]
  rfl

theorem word_eq (x : Fin 3 → Fin 2) : x = ![x 0, x 1, x 2] := by
  ext i; fin_cases i <;> rfl

/-- The image of `iota` is symmetrised: the first crossing acts on it as `q`. -/
theorem iota_symm (w : Vec R) :
    σop q u (0 : Fin 2) (iota u w) = q • iota u w := by
  funext x
  rw [word_eq x, σ0_apply]
  generalize x 0 = a; generalize x 1 = b; generalize x 2 = c
  fin_cases a <;> fin_cases b <;> simp [Fin.sum_univ_two, Rc, iota] <;> grind

/-- The action of the wrapping strand on `V(2) ⊗ V(1)`. -/
def wrap (q u : R) (w : Vec R) : Vec R := u ^ 2 • w + (q * (q - u)) • omega q u w

/-- **The braid `σ₁ σ₀² σ₁` acts on the symmetrised pair and the third strand as `u² + q h Ω`.** -/
theorem wrap_iota (hu : q * u = 1) (w : Vec R) :
    σop q u (1 : Fin 2) (σop q u (0 : Fin 2) (σop q u (0 : Fin 2) (σop q u (1 : Fin 2) (iota u w))))
      = iota u (wrap q u w) := by
  funext x
  rw [word_eq x]
  generalize x 0 = a; generalize x 1 = b; generalize x 2 = c
  fin_cases a <;> fin_cases b <;> fin_cases c <;>
    simp [σ0_apply, σ1_apply, Fin.sum_univ_two, Rc, iota, wrap, omega] <;> grind

/-! ### With an axial term -/

/-- `a L_z² + c Ω`. -/
def qham (q u a c : R) (w : Vec R) : Vec R := a • Lz (Lz w) + c • omega q u w

/-- `a L_z² + c Ω` on weight `1/2`, order `(π, σ)`. -/
theorem qham_up (a c : R) (v : R × R) : qham q u a c (up v)
    = up (op2 (a + c * u ^ 2) (c * (u * (q + u))) c (c * (q * (q + u))) v) := by
  ext i s
  fin_cases i <;> fin_cases s <;> simp [qham, omega, Lz, up, op2] <;> ring

/-- `a L_z² + c Ω` on weight `-1/2`, order `(π, σ)`. -/
theorem qham_down (a c : R) (v : R × R) : qham q u a c (down v)
    = down (op2 (a + c * q ^ 2) (c * (q + u)) (c * q) (c * (u * (q + u))) v) := by
  ext i s
  fin_cases i <;> fin_cases s <;> simp [qham, omega, Lz, down, op2] <;> ring

/-- **Exact condition at weight `1/2`**: a purely `π` or purely `σ` eigenvector exists exactly when
`[2] c` is a zero divisor (or zero). -/
theorem qham_pure_iff (hu : q * u = 1) (a c : R) :
    (∃ v, CommonEigen (op2 (a + c * u ^ 2) (c * (u * (q + u))) c (c * (q * (q + u)))) label v)
      ↔ ∃ r : R, r ≠ 0 ∧ (q + u) * c * r = 0 := by
  rw [exists_commonEigen_label_iff]
  exact zeroDivisor_sq_iff (z := u) (z' := q) (by rw [mul_comm]; exact hu) (by ring)

/-- The same condition at weight `-1/2`. -/
theorem qham_pure_iff_down (hu : q * u = 1) (a c : R) :
    (∃ v, CommonEigen (op2 (a + c * q ^ 2) (c * (q + u)) (c * q) (c * (u * (q + u)))) label v)
      ↔ ∃ r : R, r ≠ 0 ∧ (q + u) * c * r = 0 := by
  rw [exists_commonEigen_label_iff]
  exact zeroDivisor_sq_iff (z := q) (z' := u) hu (by ring)

/-- **The braid mixes `σ` and `π`** at weight `1/2` unless `[2] h` is a zero divisor (or zero). The
operator is that of `wrap`. -/
theorem wrap_pure_iff (hu : q * u = 1) :
    (∃ v : R × R, v ≠ 0 ∧ (∃ x : R, wrap q u (up v) = x • up v) ∧ ∃ y : R, label v = y • v)
      ↔ ∃ r : R, r ≠ 0 ∧ (q + u) * (q - u) * r = 0 := by
  have hw : ∀ v : R × R, wrap q u (up v) = up (op2 (u ^ 2 + q * (q - u) * u ^ 2)
      (q * (q - u) * (u * (q + u))) (q * (q - u))
      (u ^ 2 + q * (q - u) * (q * (q + u))) v) := by
    intro v; ext i s
    fin_cases i <;> fin_cases s <;> simp [wrap, omega, up, op2] <;> ring
  have hup : ∀ (v v' : R × R) (x : R), up v' = x • up v ↔ v' = x • v := by
    intro v v' x
    constructor
    · intro h
      have h1 := congrFun (congrFun h 0) 1
      have h2 := congrFun (congrFun h 1) 0
      simp [up] at h1 h2
      exact Prod.ext h1 h2
    · rintro rfl
      ext i s
      fin_cases i <;> fin_cases s <;> simp [up]
  simp only [hw, hup]
  refine (exists_commonEigen_label_iff _ _ _ _).trans (zeroDivisor_sq_iff (z := q) (z' := u) hu ?_)
  linear_combination q * (q - u) * (q - u) * (q + u) * hu

/-- `Ω` on weight `1/2` is `[3]` times a projection, and its diagonal `(u², q [2])` adds up to `[3]`:
these are the shares of `π` and `σ` in the line of total spin `3/2`. -/
theorem omega_shares (hu : q * u = 1) (v : R × R) :
    op2 (u ^ 2) (u * (q + u)) 1 (q * (q + u)) (op2 (u ^ 2) (u * (q + u)) 1 (q * (q + u)) v)
      = (q ^ 2 + 1 + u ^ 2) • op2 (u ^ 2) (u * (q + u)) 1 (q * (q + u)) v
      ∧ u ^ 2 + q * (q + u) = q ^ 2 + 1 + u ^ 2 := by
  refine ⟨?_, by linear_combination hu⟩
  ext <;> simp only [op2, Prod.smul_mk, smul_eq_mul] <;> grind

/-! ### What fails -/

/-- **The axial term is not a braid**: it commutes with `Ω` only if its coefficient is `0`. -/
theorem axial_comm_omega_iff (a : R) :
    (∀ w, a • Lz (Lz (omega q u w)) = omega q u (a • Lz (Lz w))) ↔ a = 0 := by
  constructor
  · intro h
    have := congrFun (congrFun (h ![pair 0 1, pair 0 0, pair 0 0]) 1) 0
    simpa [omega, Lz, eq_comm] using this
  · rintro rfl w
    ext i s
    fin_cases i <;> fin_cases s <;> simp [omega, Lz]

/-- `Ř` on two strands. -/
def braid2 (q u : R) (g : Fin 2 → Fin 2 → R) : Fin 2 → Fin 2 → R :=
  fun a b => ∑ x, ∑ y, Rc q u a b x y * g x y

/-- The flux `diag(x, y)` on the first of two strands. -/
def flux (x y : R) (g : Fin 2 → Fin 2 → R) : Fin 2 → Fin 2 → R := fun a b => ![x, y] a * g a b

/-- **The reflection equation for a flux** holds exactly when `y h (x - y) = 0`. -/
theorem reflection_iff (x y : R) :
    (∀ g, braid2 q u (flux x y (braid2 q u (flux x y g)))
        = flux x y (braid2 q u (flux x y (braid2 q u g))))
      ↔ y * (q - u) * (x - y) = 0 := by
  constructor
  · intro h
    have := congrFun (congrFun (h ![pair 0 1, pair 0 0]) 1) 0
    simp [braid2, flux, Fin.sum_univ_two, Rc] at this
    linear_combination this
  · intro h g
    ext a b
    fin_cases a <;> fin_cases b <;> simp [braid2, flux, Fin.sum_univ_two, Rc] <;> grind

/-- **The pairs `±J_z` split** when both terms are present: the traces of the operators in `qham_up` and
`qham_down` agree, and their determinants differ by `a c h [2]`. -/
theorem kramers_split (hu : q * u = 1) (a c : R) :
    (a + c * u ^ 2) + c * (q * (q + u)) = (a + c * q ^ 2) + c * (u * (q + u)) ∧
      ((a + c * u ^ 2) * (c * (q * (q + u))) - c * (u * (q + u)) * c)
        - ((a + c * q ^ 2) * (c * (u * (q + u))) - c * (q + u) * (c * q))
        = a * c * ((q - u) * (q + u)) := by
  constructor <;> grind

/-! ### The `(2,1)` block of `H₃` -/

/-- `e₀` on the `(2,1)` block, `d = [2]`: `d` on the line where the first pair has spin `0`, and `0` on
the line where it has spin `1`. -/
def e0 (d : R) : R × R → R × R := op2 d 1 0 0
/-- `e₁` on the `(2,1)` block. -/
def e1 (d : R) : R × R → R × R := op2 0 0 1 d
/-- `σ₀ = q - e₀`. -/
def s0 (q u : R) (v : R × R) : R × R := q • v - e0 (q + u) v
/-- `σ₁ = q - e₁`. -/
def s1 (q u : R) (v : R × R) : R × R := q • v - e1 (q + u) v
/-- `σ₁⁻¹ = u - e₁`. -/
def s1inv (q u : R) (v : R × R) : R × R := u • v - e1 (q + u) v

theorem s1_s1inv (hu : q * u = 1) (v : R × R) : s1 q u (s1inv q u v) = v := by
  ext <;> simp [s1, s1inv, e1, op2] <;> grind

theorem block_braid (hu : q * u = 1) (v : R × R) :
    s0 q u (s1 q u (s0 q u v)) = s1 q u (s0 q u (s1 q u v)) := by
  ext <;> simp [s0, s1, e0, e1, op2] <;> grind

/-- **Exact condition on the block of `H₃`.** `a e₀ + c e₁` has an eigenvector on which the first pair
has a sharp spin exactly when `(d² - 1) c` is a zero divisor (or zero); `d² - 1 = [3]` (`three_eq`). -/
theorem heckeBlock_pure_iff (d a c : R) :
    (∃ v, CommonEigen (fun v => a • e0 d v + c • e1 d v) (e0 d) v)
      ↔ ∃ r : R, r ≠ 0 ∧ (d ^ 2 - 1) * c * r = 0 := by
  constructor
  · rintro ⟨⟨x, y⟩, hv, ⟨k, hk⟩, m, hm⟩
    simp only [op2, e0, e1, Prod.smul_mk, Prod.mk_add_mk, smul_eq_mul, Prod.mk.injEq] at hk hm
    obtain ⟨h1, h2⟩ := hk
    obtain ⟨h3, h4⟩ := hm
    have t1 : c * (x + d * y) = 0 := by grind
    have t2 : c * (d * x + y) = 0 := by grind
    by_cases h0 : x = 0
    · exact ⟨y, fun h => hv (by simp [h0, h]), by linear_combination d * t1 - t2⟩
    · exact ⟨x, h0, by linear_combination d * t2 - t1⟩
  · rintro ⟨r, hr, h⟩
    by_cases hs : (d ^ 2 - 1) * r = 0
    · refine ⟨(r, -(d * r)), fun h0 => hr (Prod.ext_iff.mp h0).1, ⟨0, ?_⟩, 0, ?_⟩
      · ext <;> simp [e0, e1, op2]
        linear_combination (-c) * hs
      · ext <;> simp [e0, op2]
    · refine ⟨((d ^ 2 - 1) * r, 0), fun h0 => hs (Prod.ext_iff.mp h0).1, ⟨a * d, ?_⟩, d, ?_⟩
      · ext
        · simp [e0, e1, op2]; ring
        · simp [e0, e1, op2]; linear_combination h
      · ext <;> simp [e0, op2]

theorem three_eq (hu : q * u = 1) : (q + u) ^ 2 - 1 = q ^ 2 + 1 + u ^ 2 := by
  linear_combination 2 * hu

/-- The photon `1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹` on the block. -/
def photon (q u p0 p1 p01 : R) (v : R × R) : R × R :=
  v + p0 • s0 q u v + p1 • s1 q u v + p01 • s0 q u (s1inv q u v)

/-- **The photon mixes the two spins of the first pair**: no eigenvector of it has a sharp first pair,
if `(φ₁ + q φ₀₁)(φ₁ - u φ₀₁) [3]` is not a zero divisor. -/
theorem photon_mixes (hu : q * u = 1) {p0 p1 p01 : R}
    (h : ∀ r : R, (p1 + q * p01) * (p1 - u * p01) * (q ^ 2 + 1 + u ^ 2) * r = 0 → r = 0) :
    ¬ ∃ v, CommonEigen (photon q u p0 p1 p01) (s0 q u) v := by
  rintro ⟨⟨x, y⟩, hv, ⟨k, hk⟩, m, hm⟩
  -- the commutator `[photon, σ₀]` kills `v`
  have hc : photon q u p0 p1 p01 (s0 q u (x, y)) = s0 q u (photon q u p0 p1 p01 (x, y)) := by
    rw [hk, hm]
    simp only [photon, s0, s1, s1inv, e0, e1, op2, Prod.smul_mk, Prod.mk_add_mk, Prod.mk_sub_mk,
      smul_eq_mul, Prod.mk.injEq] at hk hm ⊢
    obtain ⟨h1, h2⟩ := hk
    obtain ⟨h3, h4⟩ := hm
    constructor
    · linear_combination m * h1 - k * h3
    · linear_combination m * h2 - k * h4
  simp only [photon, s0, s1, s1inv, e0, e1, op2, Prod.smul_mk, Prod.mk_add_mk, Prod.mk_sub_mk,
    smul_eq_mul, Prod.mk.injEq] at hc
  obtain ⟨c1, c2⟩ := hc
  refine hv (Prod.ext (h x ?_) (h y ?_))
  · grind
  · grind

end QOU.Molecular.SigmaPiMixingBraid

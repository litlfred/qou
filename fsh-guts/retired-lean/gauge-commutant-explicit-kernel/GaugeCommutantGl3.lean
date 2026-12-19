import QOU.StandardModel.GaugeCommutantGl2

/-!
# Two-strand Jimbo commutant for `U_q(gl₃)` on `W ⊗ W`

Kernels on `Fin 3 × Fin 3` over a commutative domain with `q * qi = 1`, `q ≠ ±1`
and `q² ≠ -1`. Any kernel commuting with the weight operators `K₁ ⊗ K₁`,
`K₂ ⊗ K₂` (`K_c = diag` with `q` on `e_c`) and the coproducts
`ΔE_i = E_i ⊗ K_i + 1 ⊗ E_i` (`E₁ e₁ = e₀`, `E₂ e₂ = e₁`) is `u • 1 + v • h` for the
explicit kernel `gl3H` with `h (0,1) (1,0) = 1`, and `h` commutes with all four.

-- Ref: [jimbo1986] Jimbo (1986), Lett. Math. Phys. 11, 247-252
-/

namespace QOU.StandardModel.GaugeCommutantTensor

variable {R : Type*} [CommRing R]

/-- Basis of `W ⊗ W`, `W = R³`. -/
abbrev WW := Fin 3 × Fin 3

/-- Weight of a basis tensor under `K_c ⊗ K_c`: `q` to the number of entries equal to `c`. -/
def wt3 (q : R) (c : Fin 3) (x : WW) : R :=
  (if x.1 = c then q else 1) * (if x.2 = c then q else 1)

/-- The weight operator `K_c ⊗ K_c` as a diagonal kernel. -/
def gl3T (q : R) (c : Fin 3) : WW → WW → R := fun x y => if x = y then wt3 q c x else 0

/-- `ΔE₁` (`E₁ e₁ = e₀`; `K₁ = diag(q, qi, 1)`). -/
def gl3E1 (q qi : R) : WW → WW → R := fun j k =>
  if j = (0, 0) ∧ k = (0, 1) then 1
  else if j = (0, 0) ∧ k = (1, 0) then q
  else if j = (0, 1) ∧ k = (1, 1) then qi
  else if j = (1, 0) ∧ k = (1, 1) then 1
  else if j = (0, 2) ∧ k = (1, 2) then 1
  else if j = (2, 0) ∧ k = (2, 1) then 1
  else 0

/-- `ΔE₂` (`E₂ e₂ = e₁`; `K₂ = diag(1, q, qi)`). -/
def gl3E2 (q qi : R) : WW → WW → R := fun j k =>
  if j = (0, 1) ∧ k = (0, 2) then 1
  else if j = (1, 0) ∧ k = (2, 0) then 1
  else if j = (1, 1) ∧ k = (1, 2) then 1
  else if j = (1, 1) ∧ k = (2, 1) then q
  else if j = (1, 2) ∧ k = (2, 2) then qi
  else if j = (2, 1) ∧ k = (2, 2) then 1
  else 0

/-- The second commutant generator on `W ⊗ W`. -/
def gl3H (q qi : R) : WW → WW → R := fun j k =>
  if j = k ∧ j.1 = j.2 then qi
  else if j = k ∧ j.1 < j.2 then -(q - qi)
  else if j.1 = k.2 ∧ j.2 = k.1 ∧ j.1 ≠ j.2 then 1
  else 0

theorem gl3H_off (q qi : R) : gl3H q qi (0, 1) (1, 0) = 1 := by simp [gl3H]

set_option maxHeartbeats 2000000 in
/-- **Two-strand Jimbo commutant, `gl₃`.** -/
theorem gl3_commutant [IsDomain R] {q qi : R} (hq : q * qi = 1) (h1 : q - 1 ≠ 0)
    (h2 : q + 1 ≠ 0) (h3 : q ^ 2 + 1 ≠ 0) (M : WW → WW → R)
    (hT0 : kmul M (gl3T q 0) = kmul (gl3T q 0) M)
    (hT1 : kmul M (gl3T q 1) = kmul (gl3T q 1) M)
    (hE1 : kmul M (gl3E1 q qi) = kmul (gl3E1 q qi) M)
    (hE2 : kmul M (gl3E2 q qi) = kmul (gl3E2 q qi) M) :
    ∃ u v : R, M = u • kone + v • gl3H q qi := by
  have hq0 : q ≠ 0 := by rintro rfl; simp at hq
  have dqq : q * q - q ≠ 0 := by
    have : q * q - q = q * (q - 1) := by ring
    rw [this]; exact mul_ne_zero hq0 h1
  have dq2 : q * q - 1 ≠ 0 := by
    have : q * q - 1 = (q - 1) * (q + 1) := by ring
    rw [this]; exact mul_ne_zero h1 h2
  have a01 : q * q ≠ q := fun h => dqq (by rw [h]; ring)
  have a11 : q * q ≠ 1 := fun h => dq2 (by rw [h]; ring)
  have b11 : q ≠ 1 := fun h => h1 (by rw [h]; ring)
  have weq : ∀ (c : Fin 3) (hT : kmul M (gl3T q c) = kmul (gl3T q c) M) (i j : WW),
      (wt3 q c j - wt3 q c i) * M i j = 0 := by
    intro c hT i j
    have := congrFun (congrFun hT i) j
    simp only [kmul, gl3T, mul_ite, mul_zero, ite_mul, zero_mul, Finset.sum_ite_eq',
      Finset.sum_ite_eq, Finset.mem_univ, if_true] at this
    linear_combination this
  have nz0 : ∀ i j, wt3 q 0 i ≠ wt3 q 0 j → M i j = 0 := fun i j h =>
    cancel_left (sub_ne_zero.mpr (Ne.symm h)) (weq 0 hT0 i j)
  have nz1 : ∀ i j, wt3 q 1 i ≠ wt3 q 1 j → M i j = 0 := fun i j h =>
    cancel_left (sub_ne_zero.mpr (Ne.symm h)) (weq 1 hT1 i j)
  have e1 := fun i k => congrFun (congrFun hE1 i) k
  have e2 := fun i k => congrFun (congrFun hE2 i) k
  have A1 := e1 (0, 0) (0, 1)
  have A2 := e1 (0, 0) (1, 0)
  have A3 := e1 (0, 1) (1, 1)
  have A4 := e1 (1, 0) (1, 1)
  have C1 := e1 (0, 2) (1, 2)
  have C2 := e1 (0, 2) (2, 1)
  have C3 := e1 (2, 0) (1, 2)
  have C4 := e1 (2, 0) (2, 1)
  have D1 := e2 (0, 1) (0, 2)
  have D2 := e2 (0, 1) (2, 0)
  have D3 := e2 (1, 0) (0, 2)
  have D4 := e2 (1, 0) (2, 0)
  have B4 := e2 (2, 1) (2, 2)
  simp [kmul, gl3E1, gl3E2, Fintype.sum_prod_type, Fin.sum_univ_three] at A1 A2 A3 A4 C1 C2 C3 C4 D1 D2 D3 D4 B4
  have hqi : q + qi ≠ 0 := by
    intro h; apply h3; linear_combination q * h - hq
  have hx : M (0, 1) (0, 1) = M (1, 0) (1, 0) - (q - qi) * M (1, 0) (0, 1) := by
    have : (q + qi) * (M (0, 1) (0, 1) - M (1, 0) (1, 0) + (q - qi) * M (1, 0) (0, 1)) = 0 := by
      linear_combination -q * A1 + A2 + A3 - qi * A4
    have := cancel_left hqi this
    linear_combination this
  have ra : M (0, 0) (0, 0) = M (1, 0) (1, 0) + qi * M (1, 0) (0, 1) := by
    linear_combination A1 + hx
  have rx1 : M (0, 1) (0, 1) = M (1, 0) (1, 0) + (qi - q) * M (1, 0) (0, 1) := by
    linear_combination hx
  have ry1 : M (0, 1) (1, 0) = M (1, 0) (0, 1) := by
    linear_combination -A2 + q * A1 + q * hx + M (1, 0) (0, 1) * hq
  have rb : M (1, 1) (1, 1) = M (1, 0) (0, 1) * qi + M (1, 0) (1, 0) := by
    linear_combination -A4
  have rx2 : M (0, 2) (0, 2) = M (1, 0) (1, 0) + (qi - q) * M (1, 0) (0, 1) := by
    linear_combination -D1 + rx1
  have ry2 : M (0, 2) (2, 0) = M (1, 0) (0, 1) := by
    linear_combination -D2 + ry1
  have rz2 : M (2, 0) (0, 2) = M (1, 0) (0, 1) := by
    linear_combination -D3
  have rw2 : M (2, 0) (2, 0) = M (1, 0) (1, 0) := by
    linear_combination -D4
  have rx3 : M (1, 2) (1, 2) = M (1, 0) (1, 0) + (qi - q) * M (1, 0) (0, 1) := by
    linear_combination -C1 + rx2
  have ry3 : M (1, 2) (2, 1) = M (1, 0) (0, 1) := by
    linear_combination -C2 + ry2
  have rz3 : M (2, 1) (1, 2) = M (1, 0) (0, 1) := by
    linear_combination -C3 + rz2
  have rw3 : M (2, 1) (2, 1) = M (1, 0) (1, 0) := by
    linear_combination -C4 + rw2
  have rc : M (2, 2) (2, 2) = M (1, 0) (0, 1) * qi + M (1, 0) (1, 0) := by
    linear_combination -B4 + qi * rz3 + rw3
  refine ⟨M (1, 0) (1, 0), M (1, 0) (0, 1), ?_⟩
  funext x y
  obtain ⟨x1, x2⟩ := x
  obtain ⟨y1, y2⟩ := y
  fin_cases x1 <;> fin_cases x2 <;> fin_cases y1 <;> fin_cases y2 <;>
    simp [kone, gl3H, nz0, nz1, wt3, a01, a11, b11, a01.symm, a11.symm, b11.symm, ra, rx1,
      ry1, rb, rx2, ry2, rz2, rw2, rx3, ry3, rz3, rw3, rc]
  all_goals ring

set_option maxHeartbeats 4000000 in
/-- The commutant really is two-dimensional: `gl3H` commutes with the weight operators and
both `ΔE_i`. -/
theorem gl3H_commutes {q qi : R} (hq : q * qi = 1) :
    (∀ c, kmul (gl3H q qi) (gl3T q c) = kmul (gl3T q c) (gl3H q qi)) ∧
      kmul (gl3H q qi) (gl3E1 q qi) = kmul (gl3E1 q qi) (gl3H q qi) ∧
      kmul (gl3H q qi) (gl3E2 q qi) = kmul (gl3E2 q qi) (gl3H q qi) := by
  have hq' : qi * q = 1 := by rw [mul_comm]; exact hq
  refine ⟨fun c => ?_, ?_, ?_⟩
  · funext x y
    obtain ⟨x1, x2⟩ := x
    obtain ⟨y1, y2⟩ := y
    fin_cases c <;> fin_cases x1 <;> fin_cases x2 <;> fin_cases y1 <;> fin_cases y2 <;>
      simp [kmul, gl3H, gl3T, wt3, Fintype.sum_prod_type, Fin.sum_univ_three, hq'] <;> ring
  all_goals
    funext x y
    obtain ⟨x1, x2⟩ := x
    obtain ⟨y1, y2⟩ := y
    fin_cases x1 <;> fin_cases x2 <;> fin_cases y1 <;> fin_cases y2 <;>
      simp [kmul, gl3H, gl3E1, gl3E2, Fintype.sum_prod_type, Fin.sum_univ_three, hq']
  all_goals first | ring1 | linear_combination -hq

/-- **The flavour-colour gauge commutant on `(V ⊗ V) ⊗ (W ⊗ W)`.** Over a commutative domain,
with flavour parameter `q` (`U_q(gl₂)`) and colour parameter `p` (`U_p(gl₃)`) both generic,
every kernel commuting with the flavour generators on the first factor and the colour
generators on the second is a combination of `1 ⊗ 1`, `1 ⊗ h`, `g ⊗ 1`, `g ⊗ h`. Reordering
`(V ⊗ W) ⊗ (V ⊗ W)` to `(V ⊗ V) ⊗ (W ⊗ W)` is a relabelling of basis indices. -/
theorem flavour_colour_commutant [IsDomain R] {q qi p pi : R}
    (hq : q * qi = 1) (hq1 : q - 1 ≠ 0) (hq2 : q + 1 ≠ 0) (hq3 : q ^ 2 + 1 ≠ 0)
    (hp : p * pi = 1) (hp1 : p - 1 ≠ 0) (hp2 : p + 1 ≠ 0) (hp3 : p ^ 2 + 1 ≠ 0)
    (S : VV × WW → VV × WW → R)
    (hSf : ∀ X ∈ ({gl2T q, gl2E q qi} : Set (VV → VV → R)),
      kmul S (ktens X kone) = kmul (ktens X kone) S)
    (hSc : ∀ Y ∈ ({gl3T p 0, gl3T p 1, gl3E1 p pi, gl3E2 p pi} : Set (WW → WW → R)),
      kmul S (ktens kone Y) = kmul (ktens kone Y) S) :
    ∃ c₁ c₂ c₃ c₄ : R, S = c₁ • ktens kone kone + c₂ • ktens kone (gl3H p pi) +
      c₃ • ktens (gl2G q qi) kone + c₄ • ktens (gl2G q qi) (gl3H p pi) := by
  refine joint_commutant _ _ (gl2G q qi) (gl3H p pi) ?_ ?_ (a₀ := (0, 1)) (a₁ := (1, 0))
    (by decide) (gl2G_off q qi) S hSf hSc
  · intro M hM
    exact gl2_commutant hq hq1 hq2 hq3 M (hM _ (by simp)) (hM _ (by simp))
  · intro M hM
    exact gl3_commutant hp hp1 hp2 hp3 M (hM _ (by simp)) (hM _ (by simp)) (hM _ (by simp))
      (hM _ (by simp))

end QOU.StandardModel.GaugeCommutantTensor

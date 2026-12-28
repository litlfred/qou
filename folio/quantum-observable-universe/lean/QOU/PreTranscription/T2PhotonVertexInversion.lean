import Mathlib.Tactic
import QOU.MassTheory.BraidThreeSL2ZKernel
import QOU.BraidsAndKnots.BurauB3Faithful

/-!
# The braids that invert the photon vertex

Let `V = σ₀σ₁⁻¹` be the photon vertex and `Δ = σ₀σ₁σ₀` the electron word in `B₃`.
A braid `g` *inverts* `V` when `gVg⁻¹ = V⁻¹`.

* `delta_inverts`: `Δ` inverts `V`.
* `centralizer_vertex`: the centraliser of `V` is `{Vⁿ Δ²ᵏ}`.
* `inverts_iff`: the braids that invert `V` are exactly `Δ Vⁿ Δ²ᵏ`; the exponent sum of
  such a braid is `3 + 6k` (`exponentSum_of_inverts`), so its absolute value is at least `3`
  (`three_le_natAbs`).
* `isConj_delta_of_three`, `isConj_delta_inv_of_neg_three`: an inverter of exponent sum `3` is
  conjugate to `Δ`, and one of exponent sum `-3` is conjugate to `Δ⁻¹`.
* `electron_or_positron`: so the inverters of least absolute exponent sum are, up to conjugacy,
  `Δ` and `Δ⁻¹`, with no numerical condition put in.
* `not_inverts_of_pure`: no pure braid inverts `V`.
* `muon_not_inverts`: the muon word `σ₀⁴σ₁⁻¹`, also of exponent sum `3`, does not invert `V`.

No measured value enters.
-/

namespace QOU.PreTranscription.PhotonVertexInversion

open QOU.MathlibExt.Braid QOU.Mass.BorromeanWordForcing
open QOU.Mass.BorromeanWordForcing.KernelProof

/-- The photon vertex `V = σ₀σ₁⁻¹`. -/
def V : BraidGroup 2 := σ 0 * (σ 1)⁻¹

/-- `g` inverts the photon vertex. -/
def Inverts (g : BraidGroup 2) : Prop := g * V * g⁻¹ = V⁻¹

theorem delta_σ0 : (delta : BraidGroup 2) * σ 0 = σ 1 * delta := by
  have h := braid_rel
  simp only [delta]
  calc σ 0 * σ 1 * σ 0 * σ 0 = (σ 0 * σ 1 * σ 0) * σ 0 := by group
    _ = (σ 1 * σ 0 * σ 1) * σ 0 := by rw [h]
    _ = _ := by group

theorem delta_σ1 : (delta : BraidGroup 2) * σ 1 = σ 0 * delta := by
  have h := braid_rel
  simp only [delta]
  calc σ 0 * σ 1 * σ 0 * σ 1 = σ 0 * (σ 1 * σ 0 * σ 1) := by group
    _ = σ 0 * (σ 0 * σ 1 * σ 0) := by rw [← h]
    _ = _ := by group

/-- **The electron word inverts the photon vertex**: `ΔVΔ⁻¹ = V⁻¹` in `B₃`. -/
theorem delta_inverts : Inverts delta := by
  have h0 : (delta : BraidGroup 2) * σ 0 * delta⁻¹ = σ 1 := by rw [delta_σ0]; group
  have h1 : (delta : BraidGroup 2) * σ 1 * delta⁻¹ = σ 0 := by rw [delta_σ1]; group
  calc delta * V * delta⁻¹
      = (delta * σ 0 * delta⁻¹) * (delta * σ 1 * delta⁻¹)⁻¹ := by simp only [V]; group
    _ = V⁻¹ := by rw [h0, h1]; simp [V]

theorem delta_sq_commute : Commute (delta ^ 2 : BraidGroup 2) V := by
  have h := delta_inverts
  have h2 : delta * V = V⁻¹ * (delta : BraidGroup 2) := by
    rw [← h]; group
  have h3 : delta * V⁻¹ = V * (delta : BraidGroup 2) := by
    have : (delta * V * delta⁻¹)⁻¹ = (V⁻¹)⁻¹ := by rw [h]
    calc delta * V⁻¹ = (delta * V * delta⁻¹)⁻¹ * delta := by group
      _ = _ := by rw [this]; simp
  show delta ^ 2 * V = V * delta ^ 2
  calc delta ^ 2 * V = delta * (delta * V) := by rw [pow_two, mul_assoc]
    _ = (delta * V⁻¹) * delta := by rw [h2, mul_assoc]
    _ = V * delta ^ 2 := by rw [h3, pow_two, mul_assoc]

/-! ### Integer entries -/

theorem φ_entry (g h : BraidGroup 2) (i j : Fin 2) :
    φ (g * h) i j = φ g i 0 * φ h 0 j + φ g i 1 * φ h 1 j := by
  rw [φ_mul]
  exact Fin.sum_univ_two (fun k => φ g i k * φ h k j)

theorem V_eq : V = yy⁻¹ * xx * (yy * xx⁻¹) := by
  simp only [V, σ0_eq, σ1_eq]; group

theorem xinv_eq : xx⁻¹ = zz ^ (-1 : ℤ) * xx := by rw [← x_sq]; group

theorem φ_zinv (i j : Fin 2) : φ (zz ^ (-1 : ℤ)) i j = φ zz i j := by
  have h : φ (zz ^ (-1 : ℤ) * (delta ^ 4) ^ (1 : ℤ)) i j = φ zz i j := by
    congr 2; simp only [zz]; group
  have h4 : φ ((delta ^ 4) ^ (1 : ℤ)) = 1 := by simp [φ, burauNeg_delta_four]
  rwa [φ_mul, h4, mul_one] at h

/-- The entries of the image of `V` in `SL(2, ℤ)`. -/
theorem φ_V : φ V 0 0 = 2 ∧ φ V 0 1 = 1 ∧ φ V 1 0 = 1 ∧ φ V 1 1 = 1 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
  · rw [V_eq, xinv_eq]
    simp only [φ_entry, φ_zinv, φ_x, φ_y, φ_yinv, φ_z]
    simp

theorem φ_Vinv : φ V⁻¹ 0 0 = 1 ∧ φ V⁻¹ 0 1 = -1 ∧ φ V⁻¹ 1 0 = -1 ∧ φ V⁻¹ 1 1 = 2 := by
  have hV : V⁻¹ = xx * yy⁻¹ * (xx⁻¹ * yy) := by rw [V_eq]; group
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
  · rw [hV, xinv_eq]
    simp only [φ_entry, φ_zinv, φ_x, φ_y, φ_yinv, φ_z]
    simp

theorem φ_det (g : BraidGroup 2) : φ g 0 0 * φ g 1 1 - φ g 0 1 * φ g 1 0 = 1 :=
  (φ g).det_fin_two.symm.trans (burauNeg g).2

/-- A braid with diagonal image `±1` is a power of `Δ²`. -/
theorem zpow_of_scalar {c : BraidGroup 2} (h01 : φ c 0 1 = 0) (h10 : φ c 1 0 = 0)
    (h : (φ c 0 0 = 1 ∧ φ c 1 1 = 1) ∨ (φ c 0 0 = -1 ∧ φ c 1 1 = -1)) :
    ∃ k : ℤ, c = (delta ^ 2) ^ k := by
  have key : ∀ d : BraidGroup 2, φ d 0 0 = 1 → φ d 1 1 = 1 → φ d 0 1 = 0 → φ d 1 0 = 0 →
      ∃ k : ℤ, d = (delta ^ 2) ^ (2 * k) := by
    intro d a b e f
    have : burauNeg d = 1 := by
      apply Subtype.ext
      show φ d = 1
      ext i j
      fin_cases i <;> fin_cases j <;> simp [a, b, e, f]
    obtain ⟨k, hk⟩ := kernelIsDeltaFour d this
    refine ⟨k, ?_⟩
    rw [hk, zpow_mul]
    congr 1
  rcases h with ⟨a, b⟩ | ⟨a, b⟩
  · obtain ⟨k, hk⟩ := key c a b h01 h10
    exact ⟨2 * k, hk⟩
  · obtain ⟨k, hk⟩ := key (zz * c) (by rw [φ_entry, φ_z]; simp [a, h10])
      (by rw [φ_entry, φ_z]; simp [b, h01]) (by rw [φ_entry, φ_z]; simp [b, h01])
      (by rw [φ_entry, φ_z]; simp [a, h10])
    refine ⟨2 * k - 1, ?_⟩
    have : c = zz⁻¹ * (delta ^ 2) ^ (2 * k) := by rw [← hk]; group
    rw [this, zpow_sub_one]
    exact ((Commute.refl (delta ^ 2 : BraidGroup 2)).zpow_right _).inv_left.eq

/-- The descent: a braid commuting with `V` is `Vⁿ Δ²ᵏ`. -/
theorem descent : ∀ (N : ℕ) (c : BraidGroup 2), (φ c 0 1).natAbs ≤ N → Commute c V →
    ∃ n k : ℤ, c = V ^ n * (delta ^ 2) ^ k := by
  intro N
  induction N with
  | zero =>
    intro c hN hc
    have h0 : φ c 0 1 = 0 := by omega
    have e01 := congrFun (congrFun (congrArg φ hc.eq) 0) 1
    have e00 := congrFun (congrFun (congrArg φ hc.eq) 0) 0
    simp only [φ_entry, φ_V.1, φ_V.2.1, φ_V.2.2.1, φ_V.2.2.2] at e01 e00
    have hd := φ_det c
    have h1 : φ c 1 0 = 0 := by omega
    have h2 : φ c 0 0 = φ c 1 1 := by omega
    rw [h0, h2] at hd
    have hs : φ c 1 1 * φ c 1 1 = 1 := by linarith
    obtain ⟨k, hk⟩ := zpow_of_scalar h0 h1 (by
      rcases mul_self_eq_one_iff.mp hs with h | h
      · left; exact ⟨h2.trans h, h⟩
      · right; exact ⟨h2.trans h, h⟩)
    exact ⟨0, k, by simpa using hk⟩
  | succ N ih =>
    intro c hN hc
    by_cases hle : (φ c 0 1).natAbs ≤ N
    · exact ih c hle hc
    have e01 := congrFun (congrFun (congrArg φ hc.eq) 0) 1
    have e00 := congrFun (congrFun (congrArg φ hc.eq) 0) 0
    simp only [φ_entry, φ_V.1, φ_V.2.1, φ_V.2.2.1, φ_V.2.2.2] at e01 e00
    have hd := φ_det c
    have hr : φ c 1 0 = φ c 0 1 := by omega
    have hp : φ c 0 0 = φ c 1 1 + φ c 0 1 := by omega
    rw [hr, hp] at hd
    set r := φ c 0 1 with hrdef
    set u := φ c 1 1 with hudef
    have hr0 : r ≠ 0 := by omega
    have f1 : φ (c * V⁻¹) 0 1 = r - u := by
      rw [φ_entry, φ_Vinv.2.1, φ_Vinv.2.2.2, hp]; ring
    have f2 : φ (c * V) 0 1 = u + 2 * r := by
      rw [φ_entry, φ_V.2.1, φ_V.2.2.2, hp]; ring
    have hcase : (r - u).natAbs < r.natAbs ∨ (u + 2 * r).natAbs < r.natAbs := by
      have hq : u * u + u * r - r * r = 1 := by linarith
      rcases lt_or_gt_of_ne hr0 with hneg | hpos
      · rcases lt_trichotomy u 0 with hu | hu | hu
        · left
          have : r ≤ u := by nlinarith
          omega
        · exfalso; rw [hu] at hq; nlinarith
        · right
          have a : -r < u := by nlinarith
          have b : u < -(3 * r) := by nlinarith
          omega
      · rcases lt_trichotomy u 0 with hu | hu | hu
        · right
          have a : u < -r := by nlinarith
          have b : -(3 * r) < u := by nlinarith
          omega
        · exfalso; rw [hu] at hq; nlinarith
        · left
          have : u ≤ r := by nlinarith
          omega
    rcases hcase with h | h
    · obtain ⟨n, k, hk⟩ := ih (c * V⁻¹) (by rw [f1]; omega)
        (hc.mul_left (Commute.refl V).inv_left)
      refine ⟨n + 1, k, ?_⟩
      have h1 : c = V ^ n * (delta ^ 2) ^ k * V := by rw [← hk]; group
      rw [h1, mul_assoc, (delta_sq_commute.zpow_left k).eq, ← mul_assoc, zpow_add_one]
    · obtain ⟨n, k, hk⟩ := ih (c * V) (by rw [f2]; omega) (hc.mul_left (Commute.refl V))
      refine ⟨n - 1, k, ?_⟩
      have h1 : c = V ^ n * (delta ^ 2) ^ k * V⁻¹ := by rw [← hk]; group
      rw [h1, mul_assoc, (delta_sq_commute.zpow_left k).inv_right.eq, ← mul_assoc,
        zpow_sub_one]

/-- **The centraliser of the photon vertex in `B₃` is `{Vⁿ Δ²ᵏ}`.** -/
theorem centralizer_vertex (c : BraidGroup 2) :
    Commute c V ↔ ∃ n k : ℤ, c = V ^ n * (delta ^ 2) ^ k := by
  constructor
  · exact descent _ c le_rfl
  · rintro ⟨n, k, rfl⟩
    exact ((Commute.refl V).zpow_left n).mul_left (delta_sq_commute.zpow_left k)

/-- **The braids that invert the photon vertex are exactly `Δ Vⁿ Δ²ᵏ`.** -/
theorem inverts_iff (g : BraidGroup 2) :
    Inverts g ↔ ∃ n k : ℤ, g = delta * (V ^ n * (delta ^ 2) ^ k) := by
  have hd := delta_inverts
  have : Inverts g ↔ Commute (delta⁻¹ * g) V := by
    unfold Inverts at hd ⊢
    have e : V = delta⁻¹ * V⁻¹ * delta := by rw [← hd]; group
    constructor
    · intro h
      show delta⁻¹ * g * V = V * (delta⁻¹ * g)
      calc delta⁻¹ * g * V = delta⁻¹ * (g * V * g⁻¹) * g := by group
        _ = (delta⁻¹ * V⁻¹ * delta) * (delta⁻¹ * g) := by rw [h]; group
        _ = _ := by rw [← e]
    · intro h
      calc g * V * g⁻¹ = delta * ((delta⁻¹ * g) * V) * g⁻¹ := by group
        _ = delta * (V * (delta⁻¹ * g)) * g⁻¹ := by rw [h.eq]
        _ = delta * V * delta⁻¹ := by group
        _ = V⁻¹ := hd
  rw [this, centralizer_vertex]
  constructor
  · rintro ⟨n, k, h⟩; exact ⟨n, k, by rw [← h]; group⟩
  · rintro ⟨n, k, h⟩; exact ⟨n, k, by rw [h]; group⟩

/-! ### The exponent sum -/

/-- The exponent sum of a braid, as an integer. -/
def expSum (g : BraidGroup 2) : ℤ := Multiplicative.toAdd (exponentSum 2 g)

theorem exponentSum_V : expSum V = 0 := by simp [expSum, V]

theorem exponentSum_delta : expSum delta = 3 := by simp [expSum, delta]

theorem exponentSum_form (n k : ℤ) :
    expSum (delta * (V ^ n * (delta ^ 2) ^ k)) = 3 + 6 * k := by
  have hV := exponentSum_V
  have hd := exponentSum_delta
  simp only [expSum] at hV hd ⊢
  simp only [map_mul, map_zpow, map_pow, toAdd_mul, toAdd_zpow, toAdd_pow, hV, hd, smul_eq_mul,
    nsmul_eq_mul]
  push_cast
  ring

/-- The exponent sum of an inverter of the photon vertex is `3 + 6k`. -/
theorem exponentSum_of_inverts {g : BraidGroup 2} (h : Inverts g) :
    ∃ k : ℤ, expSum g = 3 + 6 * k := by
  obtain ⟨n, k, rfl⟩ := (inverts_iff g).mp h
  exact ⟨k, exponentSum_form n k⟩

/-- An inverter has absolute exponent sum at least `3`. -/
theorem three_le_natAbs {g : BraidGroup 2} (h : Inverts g) : 3 ≤ (expSum g).natAbs := by
  obtain ⟨k, hk⟩ := exponentSum_of_inverts h
  omega

/-- Every `ΔVⁿ` is a conjugate of `Δ`. -/
theorem isConj_delta_V (n : ℤ) : IsConj delta (delta * V ^ n) := by
  have hd := delta_inverts
  unfold Inverts at hd
  have hm : ∀ m : ℤ, delta * V ^ m = V ^ (-m) * (delta : BraidGroup 2) := by
    intro m
    have : delta * V ^ m * delta⁻¹ = V ^ (-m) := by
      rw [← conj_zpow, hd, inv_zpow, zpow_neg]
    rw [← this]; group
  rw [isConj_iff]
  rcases Int.even_or_odd' n with ⟨m, rfl | rfl⟩
  · refine ⟨V ^ (-m), ?_⟩
    rw [← hm m, mul_assoc, ← zpow_neg, neg_neg, ← zpow_add, two_mul]
  · refine ⟨V ^ (-m) * σ 1, ?_⟩
    have h1 : σ 1 * delta * (σ 1)⁻¹ = delta * V := by
      rw [← delta_σ0, V, mul_assoc]
    calc V ^ (-m) * σ 1 * delta * (V ^ (-m) * σ 1)⁻¹
        = V ^ (-m) * (σ 1 * delta * (σ 1)⁻¹) * (V ^ (-m))⁻¹ := by group
      _ = (V ^ (-m) * delta) * V * V ^ m := by rw [h1]; group
      _ = delta * V ^ (2 * m + 1) := by
        rw [← hm m, mul_assoc, mul_assoc, ← zpow_one_add, ← zpow_add]; congr 2; ring

/-- **An inverter of the photon vertex of exponent sum `3` is conjugate to the electron.** -/
theorem isConj_delta_of_three {g : BraidGroup 2} (h : Inverts g) (h3 : expSum g = 3) :
    IsConj delta g := by
  obtain ⟨n, k, rfl⟩ := (inverts_iff g).mp h
  rw [exponentSum_form] at h3
  obtain rfl : k = 0 := by omega
  simpa using isConj_delta_V n

theorem expSum_inv (g : BraidGroup 2) : expSum g⁻¹ = -expSum g := by simp [expSum]

theorem Inverts.inv {g : BraidGroup 2} (h : Inverts g) : Inverts g⁻¹ := by
  unfold Inverts at h ⊢
  have e : V = (g * V * g⁻¹)⁻¹ := by rw [h, inv_inv]
  calc g⁻¹ * V * g⁻¹⁻¹ = g⁻¹ * (g * V * g⁻¹)⁻¹ * g := by rw [← e, inv_inv]
    _ = V⁻¹ := by group

/-- **An inverter of exponent sum `-3` is conjugate to the positron.** -/
theorem isConj_delta_inv_of_neg_three {g : BraidGroup 2} (h : Inverts g)
    (h3 : expSum g = -3) : IsConj delta⁻¹ g := by
  have := isConj_delta_of_three h.inv (by rw [expSum_inv, h3]; rfl)
  obtain ⟨c, hc⟩ := isConj_iff.mp this
  rw [isConj_iff]
  exact ⟨c, by rw [← inv_inv g, ← hc]; group⟩

/-- **The inverters of least absolute exponent sum are the electron and the positron.** -/
theorem electron_or_positron {g : BraidGroup 2} (h : Inverts g)
    (hmin : ∀ g', Inverts g' → (expSum g).natAbs ≤ (expSum g').natAbs) :
    IsConj delta g ∨ IsConj delta⁻¹ g := by
  have h1 := hmin delta delta_inverts
  rw [exponentSum_delta] at h1
  have h2 := three_le_natAbs h
  have h1' : (expSum g).natAbs ≤ 3 := h1
  rcases (show expSum g = 3 ∨ expSum g = -3 by omega) with h | h'
  · exact Or.inl (isConj_delta_of_three ‹_› h)
  · exact Or.inr (isConj_delta_inv_of_neg_three h h')

/-! ### Pure braids -/

/-- The permutation of the three strands. -/
def strands : BraidGroup 2 →* Equiv.Perm (Fin 3) :=
  QOU.BurauB3.b3Lift (Equiv.swap 0 1) (Equiv.swap 1 2) (by decide)

/-- **No pure braid inverts the photon vertex.** -/
theorem not_inverts_of_pure {g : BraidGroup 2} (hg : strands g = 1) : ¬ Inverts g := by
  intro h
  have h1 := congrArg strands h
  have h0 : strands (σ 0) = Equiv.swap 0 1 := QOU.BurauB3.b3Lift_s1 _ _ _
  have h2 : strands (σ 1) = Equiv.swap 1 2 := QOU.BurauB3.b3Lift_s2 _ _ _
  simp only [V, map_mul, map_inv, hg, h0, h2, one_mul, inv_one, mul_one] at h1
  exact absurd h1 (by decide)

/-! ### The muon word -/

/-- **The muon word `σ₀⁴σ₁⁻¹` does not invert the photon vertex.** -/
theorem muon_not_inverts : ¬ Inverts (σ 0 ^ 4 * (σ 1)⁻¹) := by
  intro h
  have h1 : σ 0 ^ 4 * (σ 1)⁻¹ * V = V⁻¹ * (σ 0 ^ 4 * (σ 1)⁻¹) := by
    unfold Inverts at h
    rw [← h]; group
  have e : σ 0 ^ 4 * (σ 1)⁻¹ = yy⁻¹ * xx * (yy⁻¹ * xx) * (yy⁻¹ * xx) * V := by
    rw [V, ← σ0_eq]; simp only [pow_succ, pow_zero, one_mul, mul_assoc]
  have h2 := congrFun (congrFun (congrArg φ h1) 0) 0
  rw [e] at h2
  simp only [φ_entry, φ_V.1, φ_V.2.1, φ_V.2.2.1, φ_V.2.2.2, φ_Vinv.1, φ_Vinv.2.1, φ_yinv,
    φ_x] at h2
  simp at h2

end QOU.PreTranscription.PhotonVertexInversion


/-
R-TL step (2b), part B3: the library cup/cap form of the TL generator equals the corpus Kauffman
`temperleyLiebOp` (HeckeTemperleyLieb.FramedTangleRT) when A² = q. Pre-registration:
`computations/probes/mtower/rtl_front_preregistration.md`, section "Step (2b) bridge".

`Uform q i` is the closed form expected of ρ(Uᵢ) (part B2, on the diagram side):
  Uform x y = cupX q (x i) (x (i+1)) · capE q (y i) (y (i+1)) · [y k = x k for k ∉ {i, i+1}].
Theorem `temperleyLiebOp_eq_Uform`: for A : 𝕜ˣ with A² = q, every φ and v,
  temperleyLiebOp 𝕜 A m i φ v = Σ_u Uform q i v u · φ u.
So the corpus operator is the linear map with matrix `Uform`. The Kauffman scalars −A⁻¹ (cup) and
−A (cap) cancel. Sorry-free; standard axioms.
-/
import HeckeTemperleyLieb.RTL.Rho
import HeckeTemperleyLieb.FramedTangleAndReshetikhinTuraevFunctor

namespace RTL.Bridge

open HeckeTemperleyLieb.FramedTangleRT

variable {𝕜 : Type*} [CommRing 𝕜]

/-- The closed form of ρ(Uᵢ) on n = m + 2 strands, i : Fin (m + 1). -/
noncomputable def Uform (q : 𝕜) {m : ℕ} (i : Fin (m + 1)) :
    Matrix (Fin (m + 2) → Fin 2) (Fin (m + 2) → Fin 2) 𝕜 := fun x y =>
  cupX q (x ⟨i.val, by omega⟩) (x ⟨i.val + 1, by omega⟩) *
    capE q (y ⟨i.val, by omega⟩) (y ⟨i.val + 1, by omega⟩) *
    (if ∀ k : Fin (m + 2), k.val ≠ i.val → k.val ≠ i.val + 1 → y k = x k then 1 else 0)

section Pairs
variable {m : ℕ} (i : Fin (m + 1))

theorem ins_first (a b : Fin 2) (u : Fin m → Fin 2) :
    insertPair i a b u ⟨i.val, by omega⟩ = a := by
  simp [insertPair]

theorem ins_second (a b : Fin 2) (u : Fin m → Fin 2) :
    insertPair i a b u ⟨i.val + 1, by omega⟩ = b := by
  simp [insertPair]

theorem ins_del_off (a b : Fin 2) (v : Fin (m + 2) → Fin 2) (k : Fin (m + 2))
    (h1 : k.val ≠ i.val) (h2 : k.val ≠ i.val + 1) :
    insertPair i a b (deletePair i v) k = v k := by
  unfold insertPair deletePair
  by_cases hk : k.val < i.val
  · simp [hk]
  · have hk' : ¬ (k.val - 2 < i.val) := by omega
    simp only [hk, h1, h2, dite_false, hk', if_false]
    congr 1; ext; simp; omega

/-- A word agreeing with v off {i, i+1} is v with its two slots replaced. -/
theorem eq_ins_of_agree (u v : Fin (m + 2) → Fin 2)
    (h : ∀ k : Fin (m + 2), k.val ≠ i.val → k.val ≠ i.val + 1 → u k = v k) :
    u = insertPair i (u ⟨i.val, by omega⟩) (u ⟨i.val + 1, by omega⟩) (deletePair i v) := by
  funext k
  by_cases h1 : k.val = i.val
  · have : k = ⟨i.val, by omega⟩ := Fin.ext h1
    rw [this, ins_first]
  · by_cases h2 : k.val = i.val + 1
    · have : k = ⟨i.val + 1, by omega⟩ := Fin.ext h2
      rw [this, ins_second]
    · rw [ins_del_off i _ _ v k h1 h2, h k h1 h2]

end Pairs

/-- **B3.** With A² = q, the corpus Kauffman TL generator is the linear map with matrix `Uform`. -/
theorem temperleyLiebOp_eq_Uform (A : 𝕜ˣ) (q : 𝕜) (hq : ((A : 𝕜)) ^ 2 = q) {m : ℕ}
    (i : Fin (m + 1)) (φ : (Fin (m + 2) → Fin 2) → 𝕜) (v : Fin (m + 2) → Fin 2) :
    temperleyLiebOp 𝕜 A m i φ v = ∑ u, Uform q i v u * φ u := by
  set u01 := insertPair i 0 1 (deletePair i v)
  set u10 := insertPair i 1 0 (deletePair i v)
  have hne : u01 ≠ u10 := by
    intro h; have := congrFun h ⟨i.val, by omega⟩
    simp [u01, u10] at this
  have hzero : ∀ u, u ≠ u01 ∧ u ≠ u10 → Uform q i v u * φ u = 0 := by
    rintro u ⟨h01, h10⟩
    unfold Uform
    by_cases hag : ∀ k : Fin (m + 2), k.val ≠ i.val → k.val ≠ i.val + 1 → u k = v k
    · have hu := eq_ins_of_agree i u v hag
      have hcap : capE q (u ⟨i.val, by omega⟩) (u ⟨i.val + 1, by omega⟩) = 0 := by
        rcases Fin.exists_fin_two.1 ⟨u ⟨i.val, by omega⟩, rfl⟩ with ha | ha <;>
        rcases Fin.exists_fin_two.1 ⟨u ⟨i.val + 1, by omega⟩, rfl⟩ with hb | hb
        · simp [capE, ha, hb]
        · exact absurd (by rw [hu, ha, hb]) h01
        · exact absurd (by rw [hu, ha, hb]) h10
        · simp [capE, ha, hb]
      rw [hcap]; ring
    · rw [if_neg hag]; ring
  rw [Fintype.sum_eq_add u01 u10 hne hzero]
  have hag01 : ∀ k : Fin (m + 2), k.val ≠ i.val → k.val ≠ i.val + 1 → u01 k = v k :=
    fun k h1 h2 => ins_del_off i 0 1 v k h1 h2
  have hag10 : ∀ k : Fin (m + 2), k.val ≠ i.val → k.val ≠ i.val + 1 → u10 k = v k :=
    fun k h1 h2 => ins_del_off i 1 0 v k h1 h2
  have e01 : (∀ k : Fin (m + 2), k.val ≠ i.val → k.val ≠ i.val + 1 → u01 k = v k) := hag01
  unfold Uform
  simp only [u01, u10, ins_first, ins_second]
  rw [if_pos (fun k h1 h2 => (hag01 k h1 h2)), if_pos (fun k h1 h2 => (hag10 k h1 h2))]
  show cupFactor 𝕜 A _ _ * (-aVal 𝕜 A * φ _ + aInv 𝕜 A * φ _) = _
  have hAA : (A : 𝕜) * aInv 𝕜 A = 1 := by simp [aInv]
  have hRinv : Ring.inverse q = aInv 𝕜 A ^ 2 := by
    rw [← hq, ← Units.val_pow_eq_pow_val, Ring.inverse_unit, aInv, ← inv_pow,
      Units.val_pow_eq_pow_val]
  simp only [aVal, hRinv, capE, cupX, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.head_cons, Matrix.empty_val', Matrix.cons_val_fin_one]
  rcases Fin.exists_fin_two.1 ⟨v ⟨i.val, by omega⟩, rfl⟩ with ha | ha <;>
  rcases Fin.exists_fin_two.1 ⟨v ⟨i.val + 1, by omega⟩, rfl⟩ with hb | hb <;>
  simp [cupFactor, ha, hb, ← hq, aVal] <;>
    (first
      | ring1
      | linear_combination (-(↑A * aInv 𝕜 A) * φ (insertPair i 1 0 (deletePair i v))) * hAA
      | linear_combination (φ (insertPair i 0 1 (deletePair i v))) * hAA)

end RTL.Bridge

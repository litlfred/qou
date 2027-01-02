import HeckeTemperleyLieb.TLCableBraiding
import HeckeTemperleyLieb.BraidGroup

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# The cabled braid action on blocks of strands in Temperley–Lieb

Step 1 of the higher-spin Drinfeld–Kohno plan (`docs/audits/2026-12-20-drinfeld-kohno-higher-spin-plan.md`,
bean `qou-86jb`). Cut the strands `0, 1, …, N` of `TL_{N+1}(δ)` into consecutive blocks of
`r + 1` strands, block `l` starting at strand `(r + 1) l`. The cable crossing of block `j` past
block `j + 1` is `Sig j = C ((r+1) j) r r` (`TLCableBraiding.C`).

* `sig_braid`, `sig_far`: the cable crossings satisfy the Artin relations. By the second
  hexagon (`C_hex_right`), block `j` crossing the merged block `j+1 ∪ j+2` is
  `Sig (j+1) · Sig j`. Naturality (`C_mul_pl_right`) slides the crossing inside that merged block,
  `Sig (j+1)`, through it, where it becomes the same crossing on blocks `j, j+1`, that is `Sig j`.
  Hence `Sig (j+1) Sig j Sig (j+1) = Sig j Sig (j+1) Sig j`. Far commutation holds because the two
  crossings use disjoint generators.
* `cableRep`: hence a group homomorphism from the braid group on `n + 1` strands to the units of
  `TL_{N+1}(δ)`, `σ_j ↦ Sig j`, whenever the `n + 1` blocks fit (`(r+1)(n+1) ≤ N + 1`).
* `cableRep_comm_blockProd`: for **every** `p ∈ TL_{r+1}(δ)`, every braid commutes with
  `e = P_0 P_1 ⋯ P_n`, where `P_l` is `p` placed on block `l`. A crossing carries `p` on block
  `j` to `p` on block `j + 1` and back (`C_mul_pl_left`, `C_mul_pl_right`), and `p` placed on
  two different blocks commute, so the product is unchanged.

With `p` the Jones–Wenzl projector on `r + 1` strands (which needs `[2], …, [r+1]`
invertible), whose image under the tensor representation `TL → End((ℂ²)^{⊗(r+1)})` (not
formalised here) is the spin-`(r+1)/2` module `V_{r+1}` (the `q`-symmetric power, equal to
`Sym^{r+1} ℂ²` at `q = 1`), the braid group acts on the corner `e TL e` and so on
`V_{r+1}^{⊗(n+1)}`. Up to scalar normalisation this is the cabled R-matrix representation that
the KZ side must be compared with. The ring-generic content is the commutation; nothing here
uses that `p` is an idempotent.

Base ring: any commutative ring `K`, with `A` a unit and `δ = A² + A⁻²`. No analysis, no measured
values.

-- Ref: [kassel1995] Kassel, *Quantum groups*, XIII.1 (braidings), XIV (cabling).
-- Ref: [kohno1987] Kohno, Ann. Inst. Fourier 37 (1987) (the comparison this feeds).
-/

namespace QOU.HeckeTemperleyLieb.TLCableBraidAction

open QOU.MathlibExt.TemperleyLieb QOU.HeckeTemperleyLieb.TLCableBraiding
open QOU.MathlibExt.Braid

variable {K : Type*} [CommRing K] {δ A : K}

/-! ## Placed elements commute with far generators -/

section Far

variable {N : ℕ}

theorem E_comm_pl {i t M : ℕ} (h : t + M ≤ N) (hi : i + 2 ≤ t ∨ t + M + 1 ≤ i)
    (x : TLFin K δ M) : Commute (E δ N i) (pl δ t M h x) :=
  conj_of_gens (pl δ t M h) (pl δ t M h) (E δ N i) (fun j => by
    rw [pl_e]; exact (E_comm_E (by have := j.isLt; omega)).eq) x

theorem X_comm_pl {i t M : ℕ} (h : t + M ≤ N) (hi : i + 2 ≤ t ∨ t + M + 1 ≤ i)
    (x : TLFin K δ M) : Commute (X δ A N i) (pl δ t M h x) :=
  conj_of_gens (pl δ t M h) (pl δ t M h) (X δ A N i) (fun j => by
    rw [pl_e]; exact (X_comm_E (by have := j.isLt; omega)).eq) x

/-- Elements placed on disjoint blocks commute. -/
theorem pl_comm_pl {t M u L : ℕ} (h : t + M ≤ N) (h' : u + L ≤ N) (hb : t + M + 1 ≤ u)
    (x : TLFin K δ M) (y : TLFin K δ L) : Commute (pl δ t M h x) (pl δ u L h' y) :=
  (conj_of_gens (pl δ u L h') (pl δ u L h') (pl δ t M h x) (fun j => by
    rw [pl_e]; exact (E_comm_pl h (by have := j.isLt; omega) x).eq.symm) y)

end Far

/-! ## The cable crossings of equal blocks -/

section Cable

variable {N : ℕ} (r : ℕ)

variable (δ A N) in
/-- The crossing of block `j` (strands `(r+1)j, …, (r+1)j + r`) past block `j + 1`. -/
noncomputable def Sig (j : ℕ) : TLFin K δ N := C δ A N ((r + 1) * j) r r

variable (δ A N) in
/-- Its inverse. -/
noncomputable def Sigi (j : ℕ) : TLFin K δ N := Ci δ A N ((r + 1) * j) r r

variable (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2)

include hA hδ in
/-- **The braid relation for cable crossings.** -/
theorem sig_braid (j : ℕ) (hN : (r + 1) * (j + 3) ≤ N + 1) :
    Sig δ A N r j * Sig δ A N r (j + 1) * Sig δ A N r j =
      Sig δ A N r (j + 1) * Sig δ A N r j * Sig δ A N r (j + 1) := by
  set s := (r + 1) * j
  have hs : (r + 1) * (j + 1) = s + r + 1 := by simp only [s]; ring
  have hex := C_hex_right (δ := δ) (A := A) (N := N) s r r r
  have hnat := C_mul_pl_right (N := N) hA hδ s r (r + r + 1) (by nlinarith)
    (C δ A (r + r + 1) 0 r r)
  rw [pl_C _ _ _ 0 r r (by omega), pl_C _ _ _ 0 r r (by omega)] at hnat
  simp only [Nat.add_zero] at hnat
  rw [hex] at hnat
  simp only [Sig, hs]
  rw [← s.add_zero] at hnat
  simpa only [Nat.add_zero, mul_assoc] using hnat.symm

theorem sig_far (j l : ℕ) (hjl : j + 2 ≤ l) :
    Commute (Sig δ A N r j) (Sig δ A N r l) := by
  have hle : (r + 1) * j + r + r + 2 ≤ (r + 1) * l := by nlinarith
  exact (C_comm_of _ r _ r fun i h1 _ =>
    (C_comm_X (δ := δ) (A := A) (N := N) _ r r (by omega)).symm)

include hA hδ in
theorem sig_mul_sigi (j : ℕ) : Sig δ A N r j * Sigi δ A N r j = 1 := C_mul_Ci hA hδ _ r r

include hA hδ in
theorem sigi_mul_sig (j : ℕ) : Sigi δ A N r j * Sig δ A N r j = 1 := Ci_mul_C hA hδ _ r r

/-- The cable crossing as a unit. -/
noncomputable def sigUnit (j : ℕ) : (TLFin K δ N)ˣ :=
  ⟨Sig δ A N r j, Sigi δ A N r j, sig_mul_sigi r hA hδ j, sigi_mul_sig r hA hδ j⟩

include hA hδ in
theorem sigUnit_relators {n : ℕ} (hN : (r + 1) * (n + 1) ≤ N + 1) :
    ∀ w ∈ braidRelators n,
      FreeGroup.lift (fun i : Fin n => sigUnit r hA hδ (N := N) (i : ℕ)) w = 1 := by
  rintro w (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul]
    ext
    exact (sig_far r (i : ℕ) j hij).eq
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [mul_inv_eq_one]
    ext
    simp only [Units.val_mul, sigUnit]
    exact sig_braid r hA hδ i (by nlinarith)

/-- **The cabled braid representation**: `σ_j ↦` the crossing of block `j` past block `j + 1`,
for the braid group on `n + 1` strands acting on `n + 1` blocks of `r + 1` strands. -/
noncomputable def cableRep {n : ℕ} (hN : (r + 1) * (n + 1) ≤ N + 1) :
    BraidGroup n →* (TLFin K δ N)ˣ :=
  PresentedGroup.toGroup (sigUnit_relators r hA hδ hN)

theorem cableRep_σ {n : ℕ} (hN : (r + 1) * (n + 1) ≤ N + 1) (i : Fin n) :
    (cableRep r hA hδ hN (σ i) : TLFin K δ N) = Sig δ A N r i := by
  show ((PresentedGroup.toGroup (sigUnit_relators r hA hδ hN) (PresentedGroup.of i) :
    (TLFin K δ N)ˣ) : TLFin K δ N) = _
  rw [PresentedGroup.toGroup.of]
  rfl

end Cable

/-! ## The braid action preserves the block projector -/

section Projector

variable {N : ℕ} (r : ℕ) (p : TLFin K δ r)

variable (δ N) in
/-- `p` placed on block `l`, or `1` when block `l` does not fit. -/
noncomputable def P (l : ℕ) : TLFin K δ N :=
  if h : (r + 1) * l + r ≤ N then pl δ ((r + 1) * l) r h p else 1

variable (δ N) in
/-- `P_0 P_1 ⋯ P_{L-1}`. -/
noncomputable def blockProd : ℕ → TLFin K δ N
  | 0 => 1
  | L + 1 => blockProd L * P δ N r p L

theorem X_comm_P {i l : ℕ} (hi : i + 2 ≤ (r + 1) * l ∨ (r + 1) * l + r + 1 ≤ i) :
    Commute (X δ A N i) (P δ N r p l) := by
  unfold P; split_ifs with h
  · exact X_comm_pl h hi p
  · exact Commute.one_right _

theorem P_comm_P {l l' : ℕ} (hl : l < l') : Commute (P δ N r p l) (P δ N r p l') := by
  unfold P; split_ifs with h h'
  · exact pl_comm_pl h h' (by nlinarith) p p
  all_goals simp

theorem sig_comm_P_far {j l : ℕ} (hl : l + 1 ≤ j ∨ j + 2 ≤ l) :
    Commute (Sig δ A N r j) (P δ N r p l) :=
  C_comm_of _ r _ r fun i h1 h2 => X_comm_P r p (by
    rcases hl with hl | hl
    · right
      have := Nat.mul_le_mul_left (r + 1) hl
      have e : (r + 1) * (l + 1) = (r + 1) * l + r + 1 := by ring
      omega
    · left
      have := Nat.mul_le_mul_left (r + 1) hl
      have e : (r + 1) * (j + 2) = (r + 1) * j + r + r + 2 := by ring
      omega)

variable (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2)

include hA hδ in
/-- A crossing carries the pair `P_j P_{j+1}` to itself. -/
theorem sig_comm_P_pair (j : ℕ) (hN : (r + 1) * (j + 2) ≤ N + 1) :
    Commute (Sig δ A N r j) (P δ N r p j * P δ N r p (j + 1)) := by
  have h0 : (r + 1) * j + r ≤ N := by nlinarith
  have h1 : (r + 1) * (j + 1) + r ≤ N := by nlinarith
  have hs : (r + 1) * (j + 1) = (r + 1) * j + r + 1 := by ring
  have hleft := C_mul_pl_left (N := N) hA hδ ((r + 1) * j) r r (by nlinarith) p
  have hright := C_mul_pl_right (N := N) hA hδ ((r + 1) * j) r r (by nlinarith) p
  simp only [P, dif_pos h0, dif_pos h1]
  have h1' : (r + 1) * j + r + 1 + r ≤ N := hs ▸ h1
  have e1 : pl δ ((r + 1) * (j + 1)) r h1 p = pl δ ((r + 1) * j + r + 1) r h1' p := by
    congr 1
  rw [e1]
  show Sig δ A N r j * (_ * _) = (_ * _) * Sig δ A N r j
  simp only [Sig]
  rw [← mul_assoc, hleft, mul_assoc, hright, ← mul_assoc,
    ← (pl_comm_pl h0 h1' (by omega) p p).eq]

include hA hδ in
theorem sig_comm_blockProd (j : ℕ) (hN : (r + 1) * (j + 2) ≤ N + 1) :
    ∀ L, (L ≤ j ∨ j + 2 ≤ L) → Commute (Sig δ A N r j) (blockProd δ N r p L)
  | 0, _ => Commute.one_right _
  | L + 1, hL => by
    rcases Nat.lt_or_ge (L + 1) (j + 2) with h | h
    · -- `L + 1 ≤ j`
      have hLj : L + 1 ≤ j := by omega
      exact (sig_comm_blockProd j hN L (Or.inl (by omega))).mul_right
        (sig_comm_P_far r p (Or.inl hLj))
    · rcases Nat.lt_or_ge (L + 1) (j + 3) with h' | h'
      · -- `L + 1 = j + 2`: the pair
        have hLe : L = j + 1 := by omega
        subst hLe
        show Commute _ (blockProd δ N r p j * P δ N r p j * P δ N r p (j + 1))
        rw [mul_assoc]
        exact (sig_comm_blockProd j hN j (Or.inl le_rfl)).mul_right
          (sig_comm_P_pair r p hA hδ j hN)
      · exact (sig_comm_blockProd j hN L (Or.inr (by omega))).mul_right
          (sig_comm_P_far r p (Or.inr (by omega)))

include hA hδ in
/-- **Every braid preserves the block product** `e = P_0 ⋯ P_n`, for every `p`. -/
theorem cableRep_comm_blockProd {n : ℕ} (hN : (r + 1) * (n + 1) ≤ N + 1) (β : BraidGroup n) :
    Commute (cableRep r hA hδ hN β : TLFin K δ N) (blockProd δ N r p (n + 1)) := by
  let S : Subgroup (TLFin K δ N)ˣ :=
    { carrier := {u | Commute (u : TLFin K δ N) (blockProd δ N r p (n + 1))}
      mul_mem' := fun ha hb => by
        simp only [Set.mem_setOf_eq, Units.val_mul] at *; exact ha.mul_left hb
      one_mem' := by simp only [Set.mem_setOf_eq, Units.val_one]; exact Commute.one_left _
      inv_mem' := fun {u} ha => by
        simp only [Set.mem_setOf_eq] at *
        exact (Commute.units_inv_left ha) }
  have hgen : ∀ i : Fin n, cableRep r hA hδ hN (σ i) ∈ S := fun i => by
    show Commute _ _
    rw [cableRep_σ]
    have := Nat.mul_le_mul_left (r + 1) (show (i : ℕ) + 2 ≤ n + 1 by omega)
    exact sig_comm_blockProd r p hA hδ i (this.trans hN) (n + 1) (Or.inr (by omega))
  have : (cableRep r hA hδ hN).range ≤ S := by
    rw [MonoidHom.range_eq_map, ← PresentedGroup.closure_range_of, MonoidHom.map_closure,
      Subgroup.closure_le]
    rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩
    exact hgen i
  exact this ⟨β, rfl⟩

/-- Non-vacuity: two blocks of two strands in `TL_4(2)` over `ℚ` (`A = 1`). -/
noncomputable example : BraidGroup 1 →* (TLFin ℚ 2 3)ˣ :=
  cableRep (δ := 2) (A := 1) (N := 3) 1 isUnit_one (by norm_num) (n := 1) (by norm_num)

end Projector

end QOU.HeckeTemperleyLieb.TLCableBraidAction

import QOU.BraidsAndKnots.CasimirConnectionFlatness
import QOU.Core.KZHolonomyBraidRep
import HeckeTemperleyLieb.BraidGroup
import MathlibExt.KZHolonomy.FlatnessGeneral
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Data.Int.Order.Units

/-!
# Residues with a braided lift of the symmetric group

The Knizhnik–Zamolodchikov connection of a symmetric-group module and the Casimir connection of a
`𝔤𝔩_n`-module have the same shape `d − κ Σ Ω_ab d log(z_a − z_b)`. They differ in how the
symmetric group acts on the coefficients: for the first it acts honestly; for the second only a
braided lift of it acts (the Tits lifts `exp(e_j) exp(−f_j) exp(e_j)`, whose squares are signs).
`BraidedResidues` records what the monodromy construction needs in both cases:

* residues `Ω_ab` with the infinitesimal braid relations (`General.FourT`);
* units `S_j`, `j < m`, with the braid relations and `S_j Ω_ab = Ω_{s_j a, s_j b} S_j`.

`casimirK_fourT` proves the first item for `Ω_ab = x_ab x_ba + x_ba x_ab`, from the `𝔤𝔩_n`
commutation relations alone. `casimirResidues` gives both for units `S_j` that satisfy the braid
relations and send `x_ab` to `± x_{s_j a, s_j b}`; the sign drops out of `Ω_ab`.

`Cocycle` is what flatness adds: units `Φ(σ)`, the transports from a fixed point to the
configuration `p_σ`, such that `T_j = Φ(s_j) Φ(1)⁻¹` satisfies `T_j S Φ(σ) = S Φ(s_j σ)` whenever
`S` carries the residues by `σ` and strand `j` comes before strand `j+1`. This alone gives the
braid group representation `σ_j ↦ S_j T_j` (`Cocycle.rep`): applied to `Φ(1)`, the two sides of a
braid relation end at the same `S Φ(σ)`.

Everything here is over an arbitrary ring; the connection that supplies the cocycle is in
`QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.HalfTurnEq`.

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), §2–§3.
-/

namespace KZHolonomy

open QOU.BraidsAndKnots.CasimirFlatness

variable {m n : ℕ} {A : Type*} [Ring A]

/-- `S` carries the residues `Ω` to their relabelling by `π`: `S Ω_ab = Ω_{π a, π b} S`. -/
def Carries (Ω : Fin n → Fin n → A) (S : A) (π : Equiv.Perm (Fin n)) : Prop :=
  ∀ a b, S * Ω a b = Ω (π a) (π b) * S

lemma Carries.one (Ω : Fin n → Fin n → A) : Carries Ω 1 1 := fun a b => by simp

lemma Carries.mul {Ω : Fin n → Fin n → A} {S T : A} {π τ : Equiv.Perm (Fin n)}
    (hS : Carries Ω S π) (hT : Carries Ω T τ) : Carries Ω (S * T) (π * τ) := fun a b => by
  rw [mul_assoc, hT, ← mul_assoc, hS, mul_assoc]; rfl

/-- A relabelling of the residues relabels the connection form. -/
theorem Carries.kzOpOf {k : Type*} [CommRing k] [Algebra k A] {Ω : Fin n → Fin n → A} {S : A}
    {π : Equiv.Perm (Fin n)} (hS : Carries Ω S π) (x : Fin n → Fin n → k) :
    S * General.kzOpOf Ω (fun a b => x (π a) (π b)) = General.kzOpOf Ω x * S := by
  simp only [General.kzOpOf, Finset.mul_sum, Finset.sum_mul]
  conv_rhs => rw [← Equiv.sum_comp π]
  refine Finset.sum_congr rfl fun a _ => ?_
  conv_rhs => rw [← Equiv.sum_comp π]
  exact Finset.sum_congr rfl fun b _ => by rw [mul_smul_comm, smul_mul_assoc, hS]

/-- Residues with the infinitesimal braid relations and a braided lift of the adjacent
transpositions acting on them. -/
structure BraidedResidues (m : ℕ) (A : Type*) [Ring A] where
  /-- The residue on `z_a = z_b`. -/
  Ω : Fin (m + 1) → Fin (m + 1) → A
  fourT : General.FourT Ω
  /-- The lift of the adjacent transposition `s_j`. -/
  S : Fin m → Aˣ
  comm : ∀ i j : Fin m, (i : ℕ) + 2 ≤ j → S i * S j = S j * S i
  braid : ∀ i k : Fin m, (k : ℕ) = i + 1 → S i * S k * S i = S k * S i * S k
  carries : ∀ j, Carries Ω (S j : A) (adjSwap j)

/-- **The Casimir residues satisfy the infinitesimal braid relations.** -/
theorem casimirK_fourT {x : Fin n → Fin n → A} (hx : GLRelations x) :
    General.FourT (casimirK x) where
  symm := casimirK_symm x
  disj _ _ _ _ hac had hbc hbd := casimirK_commute_of_disjoint hx hac had hbc hbd
  tri a b d hab hbd had := by
    have h := (casimirK_commute_A2 hx hab had hbd).sub_right (Commute.refl (casimirK x a b))
    rwa [show casimirK x a b + casimirK x b d + casimirK x a d - casimirK x a b =
      casimirK x a d + casimirK x b d by abel] at h

/-- If `S x_ab = ε_a ε_b x_{π a, π b} S` with signs `ε`, then `S` relabels the Casimir residues. -/
theorem carries_casimirK {x : Fin n → Fin n → A} {S : A} {π : Equiv.Perm (Fin n)} (ε : Fin n → ℤˣ)
    (h : ∀ a b, S * x a b = ((ε a * ε b : ℤˣ) : ℤ) • (x (π a) (π b) * S)) :
    Carries (casimirK x) S π := fun a b => by
  have key : ∀ a b, S * (x a b * x b a) = x (π a) (π b) * x (π b) (π a) * S := fun a b => by
    rw [← mul_assoc, h, smul_mul_assoc, mul_assoc, h, mul_smul_comm, smul_smul, ← Units.val_mul,
      mul_comm (ε b), Int.units_mul_self, Units.val_one, one_smul, mul_assoc]
  rw [casimirK, casimirK, mul_add, add_mul, key, key]

/-- **The Casimir residues of a `𝔤𝔩_{m+1}`-module** with a braided lift `S_j` of the adjacent
transpositions that acts on the root vectors by relabelling up to sign. -/
def casimirResidues {x : Fin (m + 1) → Fin (m + 1) → A} (hx : GLRelations x) (S : Fin m → Aˣ)
    (comm : ∀ i j : Fin m, (i : ℕ) + 2 ≤ j → S i * S j = S j * S i)
    (braid : ∀ i k : Fin m, (k : ℕ) = i + 1 → S i * S k * S i = S k * S i * S k)
    (ε : Fin m → Fin (m + 1) → ℤˣ)
    (h : ∀ j a b, (S j : A) * x a b =
      ((ε j a * ε j b : ℤˣ) : ℤ) • (x (adjSwap j a) (adjSwap j b) * S j)) :
    BraidedResidues m A where
  Ω := casimirK x
  fourT := casimirK_fourT hx
  S := S
  comm := comm
  braid := braid
  carries j := carries_casimirK (ε j) (h j)

/-- **Base change with a formal coupling.** Push the data through a ring homomorphism `f` and
multiply the residues by an element `c` that commutes with the image of `f`. For `f : A → A⟦h⟧`
and `c = h` this is the family `h Ω_ab` over formal power series. -/
def BraidedResidues.scale {B : Type*} [Ring B] (D : BraidedResidues m A) (f : A →+* B) (c : B)
    (hc : ∀ a, Commute c (f a)) : BraidedResidues m B where
  Ω a b := c * f (D.Ω a b)
  fourT := by
    have key : ∀ {u v : A}, Commute u v → Commute (c * f u) (c * f v) := fun {u v} h =>
      ((Commute.refl c).mul_right (hc v)).mul_left ((hc u).symm.mul_right (h.map f))
    refine ⟨fun a b => by rw [D.fourT.symm], fun a b d e h1 h2 h3 h4 =>
      key (D.fourT.disj a b d e h1 h2 h3 h4), fun a b d h1 h2 h3 => ?_⟩
    rw [← mul_add, ← map_add]
    exact key (D.fourT.tri a b d h1 h2 h3)
  S j := Units.map f (D.S j)
  comm i j h := by rw [← map_mul, D.comm i j h, map_mul]
  braid i k h := by rw [← map_mul, ← map_mul, D.braid i k h, map_mul, map_mul]
  carries j a b := by
    show f (D.S j) * (c * f _) = c * f _ * f (D.S j)
    rw [← mul_assoc, ← (hc _).eq, mul_assoc, ← map_mul, D.carries j a b, map_mul, mul_assoc]

/-- Weights for the data `D`: commuting elements `w_a` that commute with the residues and are
relabelled by the lifts `S_j`. -/
structure BraidedResidues.Weights (D : BraidedResidues m A) (w : Fin (m + 1) → A) : Prop where
  comm : ∀ a b, Commute (w a) (w b)
  res : ∀ c a b, Commute (w c) (D.Ω a b)
  carries : ∀ j a, (D.S j : A) * w a = w (adjSwap j a) * D.S j

/-- **Shift by weights**: the residues `Ω_ab + w_a + w_b`, with the same lifts. -/
def BraidedResidues.addWeights (D : BraidedResidues m A) {w : Fin (m + 1) → A} (h : D.Weights w) :
    BraidedResidues m A where
  Ω a b := D.Ω a b + (w a + w b)
  fourT := by
    have hw : ∀ a b c d, Commute (w a + w b) (D.Ω c d) := fun a b c d =>
      (h.res a c d).add_left (h.res b c d)
    have hww : ∀ a b c d, Commute (w a + w b) (w c + w d) := fun a b c d =>
      ((h.comm a c).add_right (h.comm a d)).add_left ((h.comm b c).add_right (h.comm b d))
    refine ⟨fun a b => by rw [D.fourT.symm, add_comm (w a)], fun a b c d h1 h2 h3 h4 => ?_,
      fun a b d h1 h2 h3 => ?_⟩
    · exact ((D.fourT.disj a b c d h1 h2 h3 h4).add_right (hw c d a b).symm).add_left
        ((hw a b c d).add_right (hww a b c d))
    · rw [add_add_add_comm]
      exact ((D.fourT.tri a b d h1 h2 h3).add_right
        ((hw a d a b).symm.add_right (hw b d a b).symm)).add_left
        (((hw a b a d).add_right (hw a b b d)).add_right
          ((hww a b a d).add_right (hww a b b d)))
  S := D.S
  comm := D.comm
  braid := D.braid
  carries j a b := by
    simp only [mul_add, add_mul, h.carries, D.carries j a b]

/-- The diagonal elements `x_aa` are weights for the Casimir residues. -/
theorem casimirResidues_weights {x : Fin (m + 1) → Fin (m + 1) → A} (hx : GLRelations x)
    (S : Fin m → Aˣ) (comm) (braid) (ε) (h) :
    (casimirResidues hx S comm braid ε h).Weights (fun a => x a a) where
  comm a b := by
    by_cases hab : a = b
    · subst hab; exact Commute.refl _
    · exact commute_of_ne hx hab (Ne.symm hab)
  res c a b := by
    show Commute _ (casimirK x a b)
    by_cases hab : a = b
    · subst hab
      have hc : Commute (x c c) (x a a) := by
        by_cases hca : c = a
        · rw [hca]
        · exact commute_of_ne hx hca (Ne.symm hca)
      exact (hc.mul_right hc).add_right (hc.mul_right hc)
    · exact diag_commute_casimirK hx c hab
  carries j a := by
    show (S j : A) * x a a = x (adjSwap j a) (adjSwap j a) * S j
    rw [h, Int.units_mul_self, Units.val_one, one_smul]

/-! ### The braid group representation of a cocycle -/

open QOU.MathlibExt.Braid

/-- Units `Φ(σ)` with the exchange rule of the transport of a flat connection. -/
structure BraidedResidues.Cocycle (D : BraidedResidues m A) where
  /-- The transport from the centre to the configuration `p_σ`. -/
  Φ : Equiv.Perm (Fin (m + 1)) → Aˣ
  exchange : ∀ (j : Fin m) (S : Aˣ) (σ : Equiv.Perm (Fin (m + 1))), Carries D.Ω (S : A) σ →
    σ⁻¹ j.castSucc < σ⁻¹ j.succ →
      Φ (adjSwap j) * (Φ 1)⁻¹ * (S * Φ σ) = S * Φ (adjSwap j * σ)

namespace BraidedResidues.Cocycle

variable {D : BraidedResidues m A} (C : D.Cocycle)

/-- The transport `T_j` along the half-turn. -/
def halfTurn (j : Fin m) : Aˣ := C.Φ (adjSwap j) * (C.Φ 1)⁻¹

/-- The image `S_j T_j` of the `j`-th Artin generator. -/
def gen (j : Fin m) : Aˣ := D.S j * C.halfTurn j

lemma gen_mul (j : Fin m) {S : Aˣ} {σ : Equiv.Perm (Fin (m + 1))} (hS : Carries D.Ω (S : A) σ)
    (hσ : σ⁻¹ j.castSucc < σ⁻¹ j.succ) :
    C.gen j * (S * C.Φ σ) = D.S j * S * C.Φ (adjSwap j * σ) := by
  rw [gen, halfTurn, mul_assoc, C.exchange j S σ hS hσ, mul_assoc]

lemma gen_braid (i k : Fin m) (hk : (k : ℕ) = i + 1) :
    C.gen i * C.gen k * C.gen i = C.gen k * C.gen i * C.gen k := by
  refine mul_right_cancel (b := 1 * C.Φ 1) ?_
  have hci : ((i.castSucc : Fin (m + 1)) : ℕ) = i := rfl
  have hsi : ((i.succ : Fin (m + 1)) : ℕ) = i + 1 := rfl
  have hck : ((k.castSucc : Fin (m + 1)) : ℕ) = k := rfl
  have hsk : ((k.succ : Fin (m + 1)) : ℕ) = k + 1 := rfl
  have h1 : Carries D.Ω ((1 : Aˣ) : A) 1 := Carries.one _
  have hi : Carries D.Ω ((D.S i * 1 : Aˣ) : A) (adjSwap i * 1) := (D.carries i).mul h1
  have hk' : Carries D.Ω ((D.S k * 1 : Aˣ) : A) (adjSwap k * 1) := (D.carries k).mul h1
  have L1 := C.gen_mul i h1 (by simp)
  have L2 := C.gen_mul k hi (by
    apply order_of_val
    simp only [mul_one, adjSwap_inv, adjSwap_val, hck, hsk]
    split_ifs <;> omega)
  have L3 := C.gen_mul i (S := D.S k * (D.S i * 1)) ((D.carries k).mul hi) (by
    apply order_of_val
    simp only [mul_one, mul_inv_rev, adjSwap_inv, Equiv.Perm.coe_mul, Function.comp_apply,
      adjSwap_val, hci, hsi]
    split_ifs <;> omega)
  have R1 := C.gen_mul k h1 (by simp)
  have R2 := C.gen_mul i hk' (by
    apply order_of_val
    simp only [mul_one, adjSwap_inv, adjSwap_val, hci, hsi]
    split_ifs <;> omega)
  have R3 := C.gen_mul k (S := D.S i * (D.S k * 1)) ((D.carries i).mul hk') (by
    apply order_of_val
    simp only [mul_one, mul_inv_rev, adjSwap_inv, Equiv.Perm.coe_mul, Function.comp_apply,
      adjSwap_val, hck, hsk]
    split_ifs <;> omega)
  rw [mul_assoc (C.gen i * C.gen k), mul_assoc (C.gen i), L1, L2, L3,
    mul_assoc (C.gen k * C.gen i), mul_assoc (C.gen k), R1, R2, R3]
  simp only [mul_one, ← mul_assoc, adjSwap_braid i k hk, D.braid i k hk]

lemma gen_comm (i j : Fin m) (h : (i : ℕ) + 2 ≤ j) : C.gen i * C.gen j = C.gen j * C.gen i := by
  refine mul_right_cancel (b := 1 * C.Φ 1) ?_
  have hci : ((i.castSucc : Fin (m + 1)) : ℕ) = i := rfl
  have hsi : ((i.succ : Fin (m + 1)) : ℕ) = i + 1 := rfl
  have hcj : ((j.castSucc : Fin (m + 1)) : ℕ) = j := rfl
  have hsj : ((j.succ : Fin (m + 1)) : ℕ) = j + 1 := rfl
  have h1 : Carries D.Ω ((1 : Aˣ) : A) 1 := Carries.one _
  have L1 := C.gen_mul j h1 (by simp)
  have L2 := C.gen_mul i (S := D.S j * 1) ((D.carries j).mul h1) (by
    apply order_of_val
    simp only [mul_one, adjSwap_inv, adjSwap_val, hci, hsi]
    split_ifs <;> omega)
  have R1 := C.gen_mul i h1 (by simp)
  have R2 := C.gen_mul j (S := D.S i * 1) ((D.carries i).mul h1) (by
    apply order_of_val
    simp only [mul_one, adjSwap_inv, adjSwap_val, hcj, hsj]
    split_ifs <;> omega)
  rw [mul_assoc (C.gen i), L1, L2, mul_assoc (C.gen j), R1, R2]
  simp only [mul_one, adjSwap_comm i j h, D.comm i j h]

lemma lift_gen_relators : ∀ r ∈ braidRelators m, FreeGroup.lift C.gen r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [C.gen_comm i j hij]; group
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [C.gen_braid i ⟨(i : ℕ) + 1, h⟩ rfl, mul_inv_cancel]

/-- **The representation of a cocycle**, `B_{m+1} → Aˣ`, `σ_j ↦ S_j T_j`. -/
def rep : BraidGroup m →* Aˣ := PresentedGroup.toGroup C.lift_gen_relators

@[simp] theorem rep_σ (j : Fin m) : C.rep (σ j) = D.S j * C.halfTurn j :=
  PresentedGroup.toGroup.of C.lift_gen_relators (x := j)

/-- What commutes with the lifts and the transports `T_j` commutes with the representation. -/
theorem commute_rep {c : A} (hS : ∀ j, Commute c (D.S j : A))
    (hT : ∀ j, Commute c (C.halfTurn j : A)) (b : BraidGroup m) : Commute c (C.rep b : A) := by
  induction b using PresentedGroup.induction_on with
  | _ w =>
    induction w using FreeGroup.induction_on with
    | one => erw [map_one]; exact Commute.one_right c
    | of j =>
      show Commute c (C.rep (σ j) : A)
      rw [rep_σ, Units.val_mul]
      exact (hS j).mul_right (hT j)
    | inv_of j ih =>
      erw [map_inv, map_inv]
      exact ih.units_inv_right
    | mul x y hx hy =>
      erw [map_mul, map_mul, Units.val_mul]
      exact hx.mul_right hy

/-- A family of units whose images under jointly injective ring homomorphisms are cocycles is a
cocycle. -/
def ofImages {I : Type*} {B : I → Type*} [∀ N, Ring (B N)] (f : ∀ N, A →+* B N)
    (hinj : ∀ a b, (∀ N, f N a = f N b) → a = b) {D' : ∀ N, BraidedResidues m (B N)}
    (hΩ : ∀ N a b, (D' N).Ω a b = f N (D.Ω a b)) (C' : ∀ N, (D' N).Cocycle)
    (Φ : Equiv.Perm (Fin (m + 1)) → Aˣ) (hΦ : ∀ N σ, Units.map (f N : A →* B N) (Φ σ) = (C' N).Φ σ) :
    D.Cocycle where
  Φ := Φ
  exchange j S σ hS hσ := by
    refine Units.ext (hinj _ _ fun N => ?_)
    have h := (C' N).exchange j (Units.map (f N : A →* B N) S) σ (fun a b => by
      rw [hΩ, hΩ]
      show f N S * f N _ = f N _ * f N S
      rw [← map_mul, ← map_mul, hS]) hσ
    rw [← hΦ, ← hΦ, ← hΦ, ← hΦ, ← map_inv, ← map_mul, ← map_mul, ← map_mul, ← map_mul] at h
    exact congrArg Units.val h

lemma map_halfTurn {B : Type*} [Ring B] (f : A →+* B) {D' : BraidedResidues m B} (C' : D'.Cocycle)
    (h : ∀ σ, Units.map (f : A →* B) (C.Φ σ) = C'.Φ σ) (j : Fin m) :
    Units.map (f : A →* B) (C.halfTurn j) = C'.halfTurn j := by
  rw [halfTurn, halfTurn, map_mul, map_inv, h, h]

end BraidedResidues.Cocycle

end KZHolonomy

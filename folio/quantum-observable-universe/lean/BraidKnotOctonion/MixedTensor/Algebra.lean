import BraidKnotOctonion.MixedTensor.Standard

/-!
# The two-sided Hecke algebra and its representation on the mixed tensor space

`TwoHecke t r m n` is the algebra `H^r_{m,n}(t)` of Kosuda: generators `g_1, …, g_{m−1}`, `g*_1, …, g*_{n−1}` and, for
`m, n ≥ 1`, a further generator `e`, with the relations (B1), (B2), (H), their starred forms, (HH), (K1), (K1*), (K2), (K2*),
(K3) and (K4) of Halverson, *A q-rational Murnaghan–Nakayama rule*, Section 1. The generators are numbered from `0` here.
The parameter `t` is a unit of a commutative ring.

* `ofBasic`: relations with values in an algebra give a homomorphism.
* `act`: for `t = q²` the algebra acts on the mixed tensor space of `U_q(gl_d)`, `r = d`, by
  `g_i ↦ q σ_i`, `g*_j ↦ q σ*_j`, `e ↦ coev ∘ ev`, and the action commutes with `U_q(gl_d)`.

(K4) is stated as `e g⁻¹ g* e g = e g⁻¹ g* e g*` and `g e g⁻¹ g* e = g* e g⁻¹ g* e` with `g = g_{m−1}`, `g* = g*_1`. By
(H), (H*), (K2) and (K2*) the forms with other signs of the exponents are equivalent.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MixedTensor

open Finset QOU.IwahoriHecke.TensorEmbedGL QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.QuantumGL
open HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower QOU.Braiding.JimboCoproduct QOU.SchurWeyl

variable {R : Type*} [CommRing R]

/-! ## The algebra -/

/-- The generators. -/
inductive Gen (m n : ℕ) : Type
  | g (i : ℕ) (h : i + 1 < m) : Gen m n
  | gs (j : ℕ) (h : j + 1 < n) : Gen m n
  | e (h : 0 < m ∧ 0 < n) : Gen m n

/-- The relations of `H^r_{m,n}(t)` for elements `G i`, `Gs j`, `E` of an algebra. -/
structure Rels {A : Type*} [Ring A] [Algebra R A] (t : Rˣ) (r m n : ℕ) (G Gs : ℕ → A) (E : A) : Prop where
  comm : ∀ i j, i + 1 < j → j + 1 < m → G i * G j = G j * G i
  comms : ∀ i j, i + 1 < j → j + 1 < n → Gs i * Gs j = Gs j * Gs i
  braid : ∀ i, i + 2 < m → G (i + 1) * G i * G (i + 1) = G i * G (i + 1) * G i
  braids : ∀ i, i + 2 < n → Gs (i + 1) * Gs i * Gs (i + 1) = Gs i * Gs (i + 1) * Gs i
  quad : ∀ i, i + 1 < m → G i * G i = ((t : R) - 1) • G i + (t : R) • (1 : A)
  quads : ∀ j, j + 1 < n → Gs j * Gs j = ((t : R) - 1) • Gs j + (t : R) • (1 : A)
  mixed : ∀ i j, i + 1 < m → j + 1 < n → G i * Gs j = Gs j * G i
  e_comm : ∀ i, i + 2 < m → 0 < n → E * G i = G i * E
  e_comms : ∀ j, 0 < j → j + 1 < n → 0 < m → E * Gs j = Gs j * E
  e_g_e : 1 < m → 0 < n → E * G (m - 2) * E = ((t : R) ^ r) • E
  e_gs_e : 0 < m → 1 < n → E * Gs 0 * E = ((t : R) ^ r) • E
  e_e : 0 < m → 0 < n → E * E = (∑ k ∈ range r, (t : R) ^ k) • E
  slide_right : 1 < m → 1 < n →
    E * (((t⁻¹ : Rˣ) : R) • (G (m - 2) - ((t : R) - 1) • (1 : A))) * Gs 0 * E * G (m - 2) =
      E * (((t⁻¹ : Rˣ) : R) • (G (m - 2) - ((t : R) - 1) • (1 : A))) * Gs 0 * E * Gs 0
  slide_left : 1 < m → 1 < n →
    G (m - 2) * E * (((t⁻¹ : Rˣ) : R) • (G (m - 2) - ((t : R) - 1) • (1 : A))) * Gs 0 * E =
      Gs 0 * E * (((t⁻¹ : Rˣ) : R) • (G (m - 2) - ((t : R) - 1) • (1 : A))) * Gs 0 * E

section Free

variable (R) (m n : ℕ)

/-- `g_i` in the free algebra; `1` if there is no such generator. -/
def fG (i : ℕ) : FreeAlgebra R (Gen m n) := if h : i + 1 < m then FreeAlgebra.ι R (.g i h) else 1

/-- `g*_j` in the free algebra; `1` if there is no such generator. -/
def fGs (j : ℕ) : FreeAlgebra R (Gen m n) := if h : j + 1 < n then FreeAlgebra.ι R (.gs j h) else 1

/-- `e` in the free algebra; `0` if `m = 0` or `n = 0`. -/
def fE : FreeAlgebra R (Gen m n) := if h : 0 < m ∧ 0 < n then FreeAlgebra.ι R (.e h) else 0

end Free

/-- The defining relations. -/
inductive TwoRel (t : Rˣ) (r m n : ℕ) : FreeAlgebra R (Gen m n) → FreeAlgebra R (Gen m n) → Prop
  | comm (i j) : i + 1 < j → j + 1 < m → TwoRel t r m n (fG R m n i * fG R m n j) (fG R m n j * fG R m n i)
  | comms (i j) : i + 1 < j → j + 1 < n → TwoRel t r m n (fGs R m n i * fGs R m n j) (fGs R m n j * fGs R m n i)
  | braid (i) : i + 2 < m → TwoRel t r m n (fG R m n (i + 1) * fG R m n i * fG R m n (i + 1))
      (fG R m n i * fG R m n (i + 1) * fG R m n i)
  | braids (i) : i + 2 < n → TwoRel t r m n (fGs R m n (i + 1) * fGs R m n i * fGs R m n (i + 1))
      (fGs R m n i * fGs R m n (i + 1) * fGs R m n i)
  | quad (i) : i + 1 < m → TwoRel t r m n (fG R m n i * fG R m n i) (((t : R) - 1) • fG R m n i + (t : R) • 1)
  | quads (j) : j + 1 < n → TwoRel t r m n (fGs R m n j * fGs R m n j) (((t : R) - 1) • fGs R m n j + (t : R) • 1)
  | mixed (i j) : i + 1 < m → j + 1 < n → TwoRel t r m n (fG R m n i * fGs R m n j) (fGs R m n j * fG R m n i)
  | e_comm (i) : i + 2 < m → 0 < n → TwoRel t r m n (fE R m n * fG R m n i) (fG R m n i * fE R m n)
  | e_comms (j) : 0 < j → j + 1 < n → 0 < m → TwoRel t r m n (fE R m n * fGs R m n j) (fGs R m n j * fE R m n)
  | e_g_e : 1 < m → 0 < n → TwoRel t r m n (fE R m n * fG R m n (m - 2) * fE R m n) (((t : R) ^ r) • fE R m n)
  | e_gs_e : 0 < m → 1 < n → TwoRel t r m n (fE R m n * fGs R m n 0 * fE R m n) (((t : R) ^ r) • fE R m n)
  | e_e : 0 < m → 0 < n → TwoRel t r m n (fE R m n * fE R m n) ((∑ k ∈ range r, (t : R) ^ k) • fE R m n)
  | slide_right : 1 < m → 1 < n → TwoRel t r m n
      (fE R m n * (((t⁻¹ : Rˣ) : R) • (fG R m n (m - 2) - ((t : R) - 1) • 1)) * fGs R m n 0 * fE R m n * fG R m n (m - 2))
      (fE R m n * (((t⁻¹ : Rˣ) : R) • (fG R m n (m - 2) - ((t : R) - 1) • 1)) * fGs R m n 0 * fE R m n * fGs R m n 0)
  | slide_left : 1 < m → 1 < n → TwoRel t r m n
      (fG R m n (m - 2) * fE R m n * (((t⁻¹ : Rˣ) : R) • (fG R m n (m - 2) - ((t : R) - 1) • 1)) * fGs R m n 0 * fE R m n)
      (fGs R m n 0 * fE R m n * (((t⁻¹ : Rˣ) : R) • (fG R m n (m - 2) - ((t : R) - 1) • 1)) * fGs R m n 0 * fE R m n)

/-- **The two-sided Hecke algebra `H^r_{m,n}(t)`.** -/
abbrev TwoHecke (t : Rˣ) (r m n : ℕ) : Type _ := RingQuot (TwoRel t r m n)

namespace TwoHecke

variable (t : Rˣ) (r m n : ℕ)

/-- The quotient map. -/
noncomputable def mk : FreeAlgebra R (Gen m n) →ₐ[R] TwoHecke t r m n := RingQuot.mkAlgHom R (TwoRel t r m n)

/-- The generator `g_i`; `1` if `i + 1 ≥ m`. -/
noncomputable def g (i : ℕ) : TwoHecke t r m n := mk t r m n (fG R m n i)

/-- The generator `g*_j`; `1` if `j + 1 ≥ n`. -/
noncomputable def gs (j : ℕ) : TwoHecke t r m n := mk t r m n (fGs R m n j)

/-- The generator `e`; `0` if `m = 0` or `n = 0`. -/
noncomputable def e : TwoHecke t r m n := mk t r m n (fE R m n)

theorem rels : Rels t r m n (g t r m n) (gs t r m n) (e t r m n) := by
  have h : ∀ {x y}, TwoRel t r m n x y → mk t r m n x = mk t r m n y := fun h => RingQuot.mkAlgHom_rel R h
  constructor
  · intro i j h1 h2; have e1 := h (.comm i j h1 h2); simp only [map_mul] at e1; exact e1
  · intro i j h1 h2; have e1 := h (.comms i j h1 h2); simp only [map_mul] at e1; exact e1
  · intro i h1; have e1 := h (.braid i h1); simp only [map_mul] at e1; exact e1
  · intro i h1; have e1 := h (.braids i h1); simp only [map_mul] at e1; exact e1
  · intro i h1; have e1 := h (.quad i h1); simp only [map_mul, map_add, map_smul, map_one] at e1; exact e1
  · intro i h1; have e1 := h (.quads i h1); simp only [map_mul, map_add, map_smul, map_one] at e1; exact e1
  · intro i j h1 h2; have e1 := h (.mixed i j h1 h2); simp only [map_mul] at e1; exact e1
  · intro i h1 h2; have e1 := h (.e_comm i h1 h2); simp only [map_mul] at e1; exact e1
  · intro j h1 h2 h3; have e1 := h (.e_comms j h1 h2 h3); simp only [map_mul] at e1; exact e1
  · intro h1 h2; have e1 := h (.e_g_e h1 h2); simp only [map_mul, map_smul] at e1; exact e1
  · intro h1 h2; have e1 := h (.e_gs_e h1 h2); simp only [map_mul, map_smul] at e1; exact e1
  · intro h1 h2; have e1 := h (.e_e h1 h2); simp only [map_mul, map_smul] at e1; exact e1
  · intro h1 h2; have e1 := h (.slide_right h1 h2); simp only [map_mul, map_smul, map_sub, map_one] at e1; exact e1
  · intro h1 h2; have e1 := h (.slide_left h1 h2); simp only [map_mul, map_smul, map_sub, map_one] at e1; exact e1

variable {t r m n} {A : Type*} [Ring A] [Algebra R A] {G Gs : ℕ → A} {E : A}

/-- The values on the generators. -/
def genVal (m n : ℕ) (G Gs : ℕ → A) (E : A) : Gen m n → A
  | .g i _ => G i
  | .gs j _ => Gs j
  | .e _ => E

/-- **Elements that satisfy the relations give a homomorphism.** -/
noncomputable def ofRels (H : Rels t r m n G Gs E) : TwoHecke t r m n →ₐ[R] A :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R (genVal m n G Gs E), by
    have hG : ∀ i, i + 1 < m → FreeAlgebra.lift R (genVal m n G Gs E) (fG R m n i) = G i := fun i hi => by
      rw [fG, dif_pos hi, FreeAlgebra.lift_ι_apply]; rfl
    have hGs : ∀ i, i + 1 < n → FreeAlgebra.lift R (genVal m n G Gs E) (fGs R m n i) = Gs i := fun i hi => by
      rw [fGs, dif_pos hi, FreeAlgebra.lift_ι_apply]; rfl
    have hE : 0 < m → 0 < n → FreeAlgebra.lift R (genVal m n G Gs E) (fE R m n) = E := fun h1 h2 => by
      rw [fE, dif_pos ⟨h1, h2⟩, FreeAlgebra.lift_ι_apply]; rfl
    rintro x y (⟨i, j, h1, h2⟩ | ⟨i, j, h1, h2⟩ | ⟨i, h1⟩ | ⟨i, h1⟩ | ⟨i, h1⟩ | ⟨i, h1⟩ | ⟨i, j, h1, h2⟩ | ⟨i, h1, h2⟩ |
      ⟨j, h1, h2, h3⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩)
    · simp only [map_mul, hG i (by omega), hG j h2]; exact H.comm i j h1 h2
    · simp only [map_mul, hGs i (by omega), hGs j h2]; exact H.comms i j h1 h2
    · simp only [map_mul, hG i (by omega), hG (i + 1) (by omega)]; exact H.braid i h1
    · simp only [map_mul, hGs i (by omega), hGs (i + 1) (by omega)]; exact H.braids i h1
    · simp only [map_mul, map_add, map_smul, map_one, hG i h1]; exact H.quad i h1
    · simp only [map_mul, map_add, map_smul, map_one, hGs i h1]; exact H.quads i h1
    · simp only [map_mul, hG i h1, hGs j h2]; exact H.mixed i j h1 h2
    · simp only [map_mul, hG i (by omega), hE (by omega) h2]; exact H.e_comm i h1 h2
    · simp only [map_mul, hGs j h2, hE h3 (by omega)]; exact H.e_comms j h1 h2 h3
    · simp only [map_mul, map_smul, hG (m - 2) (by omega), hE (by omega) h2]; exact H.e_g_e h1 h2
    · simp only [map_mul, map_smul, hGs 0 (by omega), hE h1 (by omega)]; exact H.e_gs_e h1 h2
    · simp only [map_mul, map_smul, hE h1 h2]; exact H.e_e h1 h2
    · simp only [map_mul, map_smul, map_sub, map_one, hG (m - 2) (by omega), hGs 0 (by omega),
        hE (by omega) (by omega)]; exact H.slide_right h1 h2
    · simp only [map_mul, map_smul, map_sub, map_one, hG (m - 2) (by omega), hGs 0 (by omega),
        hE (by omega) (by omega)]; exact H.slide_left h1 h2⟩

theorem ofRels_mk (H : Rels t r m n G Gs E) (x : FreeAlgebra R (Gen m n)) :
    ofRels H (mk t r m n x) = FreeAlgebra.lift R (genVal m n G Gs E) x := RingQuot.liftAlgHom_mkAlgHom_apply ..

theorem ofRels_g (H : Rels t r m n G Gs E) {i : ℕ} (hi : i + 1 < m) : ofRels H (g t r m n i) = G i := by
  rw [g, ofRels_mk, fG, dif_pos hi, FreeAlgebra.lift_ι_apply]; rfl

theorem ofRels_gs (H : Rels t r m n G Gs E) {j : ℕ} (hj : j + 1 < n) : ofRels H (gs t r m n j) = Gs j := by
  rw [gs, ofRels_mk, fGs, dif_pos hj, FreeAlgebra.lift_ι_apply]; rfl

theorem ofRels_e (H : Rels t r m n G Gs E) (hm : 0 < m) (hn : 0 < n) : ofRels H (e t r m n) = E := by
  rw [e, ofRels_mk, fE, dif_pos ⟨hm, hn⟩, FreeAlgebra.lift_ι_apply]; rfl

end TwoHecke

/-! ## The braidings as operators of the algebra -/

variable {d : ℕ} {q qi : R} {m n : ℕ}

theorem brd_comm {i j : ℕ} (hij : i + 1 < j) (hj : j + 1 < n) (hqi : q * qi = 1) :
    brd (d := d) q qi n i * brd q qi n j = brd q qi n j * brd q qi n i := by
  obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  have h := congrArg (jimboEnd (d := d) hqi) (Hecke.σ_commute R q qi n ⟨j, by omega⟩ ⟨i, by omega⟩ (by simp; omega))
  simp only [map_mul, jimboEnd_σ, ← brd_eq] at h
  exact h.symm

theorem brd_braid {i : ℕ} (hi : i + 2 < n) (hqi : q * qi = 1) :
    brd (d := d) q qi n (i + 1) * brd q qi n i * brd q qi n (i + 1) = brd q qi n i * brd q qi n (i + 1) * brd q qi n i := by
  obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  have h := congrArg (jimboEnd (d := d) hqi) (Hecke.σ_braid R q qi n ⟨i, by omega⟩ (by simp; omega))
  simp only [map_mul, jimboEnd_σ, ← brd_eq] at h
  exact h.symm

/-- The inverses of two elements with the braid relation. -/
theorem inv_braid {A : Type*} [Monoid A] {a b a' b' : A} (ha : a * a' = 1) (ha' : a' * a = 1) (hb : b * b' = 1)
    (hb' : b' * b = 1) (h : a * b * a = b * a * b) : a' * b' * a' = b' * a' * b' := by
  have h1 : (a * b * a) * (a' * b' * a') = 1 := by
    rw [show (a * b * a) * (a' * b' * a') = a * (b * (a * a') * b') * a' by simp only [mul_assoc], ha, mul_one, hb, mul_one, ha]
  have h2 : (b' * a' * b') * (b * a * b) = 1 := by
    rw [show (b' * a' * b') * (b * a * b) = b' * (a' * (b' * b) * a) * b by simp only [mul_assoc], hb', mul_one, ha', mul_one,
      hb']
  exact (left_inv_eq_right_inv h2 (h ▸ h1)).symm

theorem bri_sq (hqi : q * qi = 1) {i : ℕ} (hi : i + 1 < n) :
    bri (d := d) q qi n i * bri q qi n i = (qi - q) • bri q qi n i + 1 := by
  have h := brd_sq (d := d) hqi hi
  rw [bri, if_pos hi]
  simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, one_mul, h]
  module

theorem isHom_brd (hqi : q * qi = 1) (n i : ℕ) :
    IsHom (word (d := d) q qi n) (word q qi n) (brd q qi n i) := by
  by_cases hi : i + 1 < n
  · obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    have h : brd (d := d) q qi (n + 1) i = rhoGL q qi hqi n (Hecke.σ R q qi n ⟨i, by omega⟩) := by
      rw [QOU.SkewHowe.rhoGL_eq_jimboEnd, jimboEnd_σ, ← brd_eq]
    rw [h]
    exact ⟨fun i j hij v => LinearMap.congr_fun (rhoGL_commute_raise q qi hqi n hij _) v,
      fun i j hij v => LinearMap.congr_fun (rhoGL_commute_lower q qi hqi n hij _) v,
      fun h v => LinearMap.congr_fun (rhoGL_commute_cartan q qi hqi n h _) v⟩
  · rw [brd_of_not hi]
    exact ⟨fun _ _ _ _ => rfl, fun _ _ _ _ => rfl, fun _ _ => rfl⟩

theorem isHom_brd_dword (hqi : q * qi = 1) (n j : ℕ) :
    IsHom (dword (d := d) q qi n) (dword q qi n) (brd qi q n j) :=
  have h := isHom_brd (d := d) (show qi * q = 1 by rw [mul_comm, hqi]) n j
  ⟨h.dn, h.up, fun x v => h.wt (cowt x) v⟩

theorem brd_mem (hqi : q * qi = 1) (m n i : ℕ) : opV R d m n (brd q qi m i) ∈ com (mixed q qi m n) :=
  (isHom_brd hqi m i).ext1 q qi _

theorem brd_mem' (hqi : q * qi = 1) (m n j : ℕ) : opW R d m n (brd qi q n j) ∈ com (mixed q qi m n) :=
  (isHom_brd_dword hqi n j).ext2 q qi _

theorem bri_mem (hqi : q * qi = 1) (m n i : ℕ) : opV R d m n (bri q qi m i) ∈ com (mixed q qi m n) := by
  rw [bri]
  split_ifs
  · rw [map_sub, map_smul, map_one]
    exact sub_mem (brd_mem hqi m n i) (Subalgebra.smul_mem _ (one_mem _) _)
  · rw [map_one]; exact one_mem _

theorem bri_mem' (hqi : q * qi = 1) (m n j : ℕ) : opW R d m n (bri qi q n j) ∈ com (mixed q qi m n) := by
  rw [bri]
  split_ifs
  · rw [map_sub, map_smul, map_one]
    exact sub_mem (brd_mem' hqi m n j) (Subalgebra.smul_mem _ (one_mem _) _)
  · rw [map_one]; exact one_mem _

theorem con0_mem (hqi : q * qi = 1) : ∀ m n, con0 R d q m n ∈ com (mixed q qi m n)
  | m + 1, n + 1 => isHom_cup_cap hqi m n
  | 0, _ => zero_mem _
  | _ + 1, 0 => zero_mem _

/-! ## The relations on the mixed tensor space -/

/-- Relations between elements of a subalgebra hold in the subalgebra. -/
theorem Rels.codRestrict {A : Type*} [Ring A] [Algebra R A] {t : Rˣ} {r : ℕ} {G Gs : ℕ → A} {E : A}
    (H : Rels t r m n G Gs E) (S : Subalgebra R A) (hG : ∀ i, G i ∈ S) (hGs : ∀ j, Gs j ∈ S) (hE : E ∈ S) :
    Rels t r m n (fun i => (⟨G i, hG i⟩ : S)) (fun j => ⟨Gs j, hGs j⟩) ⟨E, hE⟩ where
  comm i j h1 h2 := Subtype.ext (H.comm i j h1 h2)
  comms i j h1 h2 := Subtype.ext (H.comms i j h1 h2)
  braid i h := Subtype.ext (H.braid i h)
  braids i h := Subtype.ext (H.braids i h)
  quad i h := Subtype.ext (H.quad i h)
  quads i h := Subtype.ext (H.quads i h)
  mixed i j h1 h2 := Subtype.ext (H.mixed i j h1 h2)
  e_comm i h1 h2 := Subtype.ext (H.e_comm i h1 h2)
  e_comms i h1 h2 h3 := Subtype.ext (H.e_comms i h1 h2 h3)
  e_g_e h1 h2 := Subtype.ext (H.e_g_e h1 h2)
  e_gs_e h1 h2 := Subtype.ext (H.e_gs_e h1 h2)
  e_e h1 h2 := Subtype.ext (H.e_e h1 h2)
  slide_right h1 h2 := Subtype.ext (H.slide_right h1 h2)
  slide_left h1 h2 := Subtype.ext (H.slide_left h1 h2)

theorem cap_cap_brd (hqi : q * qi = 1) (v : (Fin (m + 2) → Fin d) × (Fin (n + 2) → Fin d) → R) :
    cap q m n (cap q (m + 1) (n + 1) (opV R d (m + 2) (n + 2) (brd q qi (m + 2) m) v)) =
      cap q m n (cap q (m + 1) (n + 1) (opW R d (m + 2) (n + 2) (bri qi q (n + 2) 0) v)) := by
  have hqi' : qi * q = 1 := by rw [mul_comm, hqi]
  have h := cap_cap_opW (q := q) (qi := qi) (opV R d (m + 2) (n + 2) (brd q qi (m + 2) m)
    (opW R d (m + 2) (n + 2) (bri qi q (n + 2) 0) v))
  have h1 : opW R d (m + 2) (n + 2) (brd qi q (n + 2) 0) (opV R d (m + 2) (n + 2) (brd q qi (m + 2) m)
      (opW R d (m + 2) (n + 2) (bri qi q (n + 2) 0) v)) = opV R d (m + 2) (n + 2) (brd q qi (m + 2) m) v := by
    rw [← Module.End.mul_apply, ← (opV_opW _ _).eq, Module.End.mul_apply, ← Module.End.mul_apply (opW R d _ _ _),
      ← map_mul, brd_mul_bri hqi', map_one]; rfl
  have h2 : opV R d (m + 2) (n + 2) (bri q qi (m + 2) m) (opV R d (m + 2) (n + 2) (brd q qi (m + 2) m)
      (opW R d (m + 2) (n + 2) (bri qi q (n + 2) 0) v)) = opW R d (m + 2) (n + 2) (bri qi q (n + 2) 0) v := by
    rw [← Module.End.mul_apply, ← map_mul, bri_mul_brd hqi, map_one]; rfl
  rwa [h1, h2] at h

theorem brd_cup_cup (hqi : q * qi = 1) (v : (Fin m → Fin d) × (Fin n → Fin d) → R) :
    opV R d (m + 2) (n + 2) (brd q qi (m + 2) m) (cup q (m + 1) (n + 1) (cup q m n v)) =
      opW R d (m + 2) (n + 2) (bri qi q (n + 2) 0) (cup q (m + 1) (n + 1) (cup q m n v)) := by
  have hqi' : qi * q = 1 := by rw [mul_comm, hqi]
  have h := opW_cup_cup (q := q) (qi := qi) v
  have h1 := congrArg (fun u => opW R d (m + 2) (n + 2) (bri qi q (n + 2) 0)
    (opV R d (m + 2) (n + 2) (brd q qi (m + 2) m) u)) h
  rw [← Module.End.mul_apply (opV R d _ _ _) (opV R d _ _ _), ← map_mul, brd_mul_bri hqi, map_one,
    ← Module.End.mul_apply (opV R d _ _ _) (opW R d _ _ _), (opV_opW _ _).eq, Module.End.mul_apply,
    ← Module.End.mul_apply (opW R d _ _ _) (opW R d _ _ _), ← map_mul, bri_mul_brd hqi', map_one] at h1
  exact h1

variable (d) in
/-- The operator of `g_i`. -/
def gOp (q : Rˣ) (m n i : ℕ) : Module.End R ((Fin m → Fin d) × (Fin n → Fin d) → R) :=
  (q : R) • opV R d m n (brd (q : R) ((q⁻¹ : Rˣ) : R) m i)

variable (d) in
/-- The operator of `g*_j`. -/
def gsOp (q : Rˣ) (m n j : ℕ) : Module.End R ((Fin m → Fin d) × (Fin n → Fin d) → R) :=
  (q : R) • opW R d m n (bri ((q⁻¹ : Rˣ) : R) (q : R) n j)

/-- The operator of `g_i⁻¹`. -/
theorem gOp_inv (q : Rˣ) {i : ℕ} (hi : i + 1 < m) :
    (((q ^ 2)⁻¹ : Rˣ) : R) • (gOp d q m n i - (((q ^ 2 : Rˣ) : R) - 1) • 1) =
      ((q⁻¹ : Rˣ) : R) • opV R d m n (bri (q : R) ((q⁻¹ : Rˣ) : R) m i) := by
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  rw [gOp, bri, if_pos hi, map_sub, map_smul, map_one, ← inv_pow, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val]
  generalize opV R d m n (brd (q : R) ((q⁻¹ : Rˣ) : R) m i) = X
  generalize (q : R) = a at *
  generalize ((q⁻¹ : Rˣ) : R) = b at *
  rw [smul_sub, smul_sub, smul_smul, smul_smul, smul_smul]
  congr 2
  · linear_combination b * hqi
  · linear_combination a * b * hqi

theorem con0_succ (m n : ℕ) : con0 R d (q := q) (m + 1) (n + 1) = cup q m n ∘ₗ cap q m n := rfl

theorem rels_op (q : Rˣ) (m n : ℕ) :
    Rels (q ^ 2) d m n (gOp d q m n) (gsOp d q m n) (con0 R d (q : R) m n) := by
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hqi' : ((q⁻¹ : Rˣ) : R) * (q : R) = 1 := q.inv_mul
  have hbri : ∀ {n i j : ℕ}, i + 1 < j → j + 1 < n → bri (d := d) ((q⁻¹ : Rˣ) : R) (q : R) n i *
      bri ((q⁻¹ : Rˣ) : R) (q : R) n j =
      bri ((q⁻¹ : Rˣ) : R) (q : R) n j * bri ((q⁻¹ : Rˣ) : R) (q : R) n i := fun {n i j} h1 h2 => by
    rw [bri, bri, if_pos (by omega), if_pos h2]
    simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, one_mul, brd_comm h1 h2 hqi']
    module
  constructor
  · intro i j h1 h2
    rw [gOp, gOp, smul_mul_smul_comm, smul_mul_smul_comm, ← map_mul, ← map_mul, brd_comm h1 h2 hqi]
  · intro i j h1 h2
    rw [gsOp, gsOp, smul_mul_smul_comm, smul_mul_smul_comm, ← map_mul, ← map_mul, hbri h1 h2]
  · intro i h1
    simp only [gOp, smul_mul_smul_comm, ← map_mul, brd_braid h1 hqi]
  · intro i h1
    simp only [gsOp, smul_mul_smul_comm, ← map_mul]
    rw [inv_braid (brd_mul_bri hqi' n (i + 1)) (bri_mul_brd hqi' n (i + 1)) (brd_mul_bri hqi' n i) (bri_mul_brd hqi' n i)
      (brd_braid h1 hqi')]
  · intro i h1
    rw [gOp, smul_mul_smul_comm, ← map_mul, brd_sq hqi h1, map_add, map_smul, map_one, Units.val_pow_eq_pow_val]
    generalize opV R d m n _ = X
    rw [smul_add, smul_smul, smul_smul, ← pow_two]
    congr 2
    linear_combination -(q : R) * hqi
  · intro i h1
    rw [gsOp, smul_mul_smul_comm, ← map_mul, bri_sq hqi' h1, map_add, map_smul, map_one, Units.val_pow_eq_pow_val]
    generalize opW R d m n _ = X
    rw [smul_add, smul_smul, smul_smul, ← pow_two]
    congr 2
    linear_combination -(q : R) * hqi
  · intro i j _ _
    rw [gOp, gsOp, smul_mul_smul_comm, smul_mul_smul_comm, (opV_opW _ _).eq]
  · intro i h1 h2
    obtain ⟨m, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
    obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    rw [gOp, mul_smul_comm, smul_mul_assoc, con0_succ, Module.End.mul_eq_comp, Module.End.mul_eq_comp, LinearMap.comp_assoc,
      cap_opV (extL_brd (by omega)), ← LinearMap.comp_assoc, ← LinearMap.comp_assoc, cup_opV (extL_brd (by omega))]
  · intro j h1 h2 h3
    obtain ⟨m, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
    obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    obtain ⟨j, rfl⟩ : ∃ k, j = k + 1 := ⟨j - 1, by omega⟩
    rw [gsOp, mul_smul_comm, smul_mul_assoc, con0_succ, Module.End.mul_eq_comp, Module.End.mul_eq_comp, LinearMap.comp_assoc,
      cap_opW (extR_bri j), ← LinearMap.comp_assoc, ← LinearMap.comp_assoc, cup_opW (extR_bri j)]
  · intro h1 h2
    obtain ⟨m, rfl⟩ : ∃ k, m = k + 2 := ⟨m - 2, by omega⟩
    obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    refine LinearMap.ext fun v => ?_
    change cup (q : R) (m + 1) n (cap (q : R) (m + 1) n ((q : R) • opV R d (m + 2) (n + 1) (brd _ _ (m + 2) m)
      (cup (q : R) (m + 1) n (cap (q : R) (m + 1) n v)))) = _
    rw [map_smul, cap_brd_cup hqi, smul_smul, map_smul, ← mul_assoc, hqi, one_mul, Units.val_pow_eq_pow_val]
    rfl
  · intro h1 h2
    obtain ⟨m, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
    obtain ⟨n, rfl⟩ : ∃ k, n = k + 2 := ⟨n - 2, by omega⟩
    refine LinearMap.ext fun v => ?_
    change cup (q : R) m (n + 1) (cap (q : R) m (n + 1) ((q : R) • opW R d (m + 1) (n + 2) (bri _ _ (n + 2) 0)
      (cup (q : R) m (n + 1) (cap (q : R) m (n + 1) v)))) = _
    rw [map_smul, cap_bri_cup hqi, smul_smul, map_smul, ← mul_assoc, hqi, one_mul, Units.val_pow_eq_pow_val]
    rfl
  · intro h1 h2
    obtain ⟨m, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
    obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    refine LinearMap.ext fun v => ?_
    change cup (q : R) m n (cap (q : R) m n (cup (q : R) m n (cap (q : R) m n v))) = _
    rw [cap_cup, map_smul, Units.val_pow_eq_pow_val]
    rfl
  all_goals
    intro h1 h2
    rw [gOp_inv q (show m - 2 + 1 < m by omega)]
    obtain ⟨m, rfl⟩ : ∃ k, m = k + 2 := ⟨m - 2, by omega⟩
    obtain ⟨n, rfl⟩ : ∃ k, n = k + 2 := ⟨n - 2, by omega⟩
    have key : ∀ v, con0 R d (q : R) (m + 2) (n + 2) (((q⁻¹ : Rˣ) : R) • opV R d (m + 2) (n + 2)
        (bri (q : R) ((q⁻¹ : Rˣ) : R) (m + 2) m) (gsOp d q (m + 2) (n + 2) 0 (con0 R d (q : R) (m + 2) (n + 2) v))) =
        cup (q : R) (m + 1) (n + 1) (cup (q : R) m n (cap (q : R) m n (cap (q : R) (m + 1) (n + 1) v))) := fun v => by
      rw [gsOp, LinearMap.smul_apply, map_smul, map_smul, map_smul, smul_smul, hqi', one_smul, ← Module.End.mul_apply (opV R d _ _ _),
        (opV_opW _ _).eq]
      exact congrArg (cup (q : R) (m + 1) (n + 1)) (cap_bri_bri_cup hqi (cap (q : R) (m + 1) (n + 1) v))
    refine LinearMap.ext fun v => ?_
  · refine (key _).trans (Eq.trans ?_ (key _).symm)
    change _ = cup (q : R) (m + 1) (n + 1) (cup (q : R) m n (cap (q : R) m n (cap (q : R) (m + 1) (n + 1)
      ((q : R) • opW R d _ _ _ v))))
    rw [map_smul, map_smul, ← cap_cap_brd hqi, ← map_smul, ← map_smul]
    rfl
  · refine (congrArg (gOp d q (m + 2) (n + 2) m) (key v)).trans
      (Eq.trans ?_ (congrArg (gsOp d q (m + 2) (n + 2) 0) (key v)).symm)
    exact congrArg ((q : R) • ·) (brd_cup_cup hqi _)

theorem gOp_mem (q : Rˣ) (m n i : ℕ) : gOp d q m n i ∈ com (mixed (q : R) ((q⁻¹ : Rˣ) : R) m n) :=
  Subalgebra.smul_mem _ (brd_mem q.mul_inv m n i) _

theorem gsOp_mem (q : Rˣ) (m n j : ℕ) : gsOp d q m n j ∈ com (mixed (q : R) ((q⁻¹ : Rˣ) : R) m n) :=
  Subalgebra.smul_mem _ (bri_mem' q.mul_inv m n j) _

variable (d) in
/-- **The two-sided Hecke algebra acts on the mixed tensor space, and the action commutes with `U_q(gl_d)`.** -/
noncomputable def act (q : Rˣ) (m n : ℕ) :
    TwoHecke (q ^ 2) d m n →ₐ[R] com (mixed (d := d) (q : R) ((q⁻¹ : Rˣ) : R) m n) :=
  TwoHecke.ofRels ((rels_op q m n).codRestrict _ (gOp_mem q m n) (gsOp_mem q m n) (con0_mem q.mul_inv m n))

end QOU.SchurWeyl.MixedTensor

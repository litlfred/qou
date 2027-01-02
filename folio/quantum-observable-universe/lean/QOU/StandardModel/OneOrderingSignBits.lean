import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic
import Mathlib.LinearAlgebra.Alternating.Basic
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.Tactic

/-!
# One ordering, how many sign bits?

Bean `qou-pm7s` (epic "One ordering choice fixes every open ± sign", 2026-12-04).
Owner (Carl), 2026-12-04: "dlex → also chiral? and general ±", "dlex + dirac → chiral
order / complexity / tower", and "make signs / chiral choices conditional on one choice,
not many".

A deg-lex order has two parts. The **degree** part is invariant under every relabelling of
the letters; it gives the filtration (complexity, the tower). The **lex** part is a total
order on the letters; it is the only place a sign can come from. This file makes both
halves exact, and then counts how many independent bits the open signs of the corpus need.

## Results

1. **Lex order = orientation** (`topMonomial_perm`). In the exterior algebra (the associated
   graded of the Clifford algebra for the degree filtration) the top monomial written in the
   order `π` is `sgn π` times the one written in the standard order. So the lex tie-break of
   deg-lex carries exactly one bit, the parity class of the letter order, and nothing more.
   The degree part does not see it.
2. **Two Clifford letters = a complex structure** (`J_sq`, `reorder_J`). If `e₁² = e₂² = 1`
   and `e₁e₂ = −e₂e₁`, then `J = e₁e₂` has `J² = −1`, and the reversed order gives `−J`.
   On a real surface (Bring's surface) the lex order of the two Clifford letters **is** a
   choice of complex structure, i.e. Bring's orientation.
3. **Dirac chirality** (`gamma_sq`, `gamma_anticomm_e₁`, `gamma_anticomm_e₂`,
   `gamma_anticomm_dirac`). With a central `ι`, `ι² = −1`, the operator `γ = ι·e₁e₂` has
   `γ² = 1` and anticommutes with every Dirac operator `D = e₁a + e₂b` (`a, b` commuting with
   the letters). So `γ` is a chirality grading for `D`, and the Dirac relations alone are
   symmetric under `γ ↦ −γ` (`neg_gamma_sq`, `neg_gamma_anticomm_dirac`): Dirac does not fix
   the sign.
4. **What fixes `γ`** (`gamma_reorder`, `gamma_conj`, `gamma_reorder_conj`). Reversing the lex
   order flips `γ`. Replacing `ι` by `−ι` (the Stokes phase `±i`) flips `γ`. Doing both fixes
   `γ`. So deg-lex + Dirac fixes chirality **relative to** the choice of `ι`: the chirality
   bit, Bring's orientation and the Stokes phase are one bit, up to a derived relative sign.
5. **One bit, relative signs** (`equivariant_sign_eq`). A sign `s : ℤˣ → ℤˣ` that flips
   when the bit flips is `s o = s 1 * o`. So every sign equivariant for the same involution
   is one bit times a constant; the constants are relative signs, to be derived, not chosen.
6. **Two independent involutions need two bits** (`two_bits_bijective`). If one sign flips
   only with the first involution and another only with the second, the pair of signs
   determines the pair of bits and conversely. With `q₀` real, complex conjugation fixes
   `q₀` and inversion moves it (`BringConjGm.conj_not_inversion_at_real`), so the complex
   bit (items 2–4) and the mirror / time bit (`q ↦ q⁻¹`, `Aut(Gm) = {±1}`, crossing,
   `σ ↦ σ⁻¹`) are independent: two bits, not one. On the unit circle they coincide
   (`BringConjGm.conj_eq_inv_of_normSq_one`, `one_bit_on_diagonal`).

All statements are over an arbitrary ring. No empirical value enters. Nothing here adopts an
ordering: choosing the order is a core-definition choice for the owner.
-/

namespace QOU.StandardModel.OneOrderingSignBits

/-! ## 1. The lex part of deg-lex is one parity bit -/

section TopMonomial

variable (R : Type*) [CommRing R] {M : Type*} [AddCommGroup M] [Module R M]

/-- The top monomial `ι(v (π 0)) ⋯ ι(v (π (n−1)))` written in the letter order `π` equals
`sgn π` times the monomial in the standard order. The lex tie-break carries exactly the
parity of the letter order. -/
theorem topMonomial_perm {n : ℕ} (v : Fin n → M) (π : Equiv.Perm (Fin n)) :
    ExteriorAlgebra.ιMulti R n (v ∘ π) =
      (Equiv.Perm.sign π : ℤ) • ExteriorAlgebra.ιMulti R n v := by
  rw [AlternatingMap.map_perm]
  rfl

/-- Two orders in the same parity class give the same top monomial. -/
theorem topMonomial_even {n : ℕ} (v : Fin n → M) (π : Equiv.Perm (Fin n))
    (hπ : Equiv.Perm.sign π = 1) :
    ExteriorAlgebra.ιMulti R n (v ∘ π) = ExteriorAlgebra.ιMulti R n v := by
  rw [topMonomial_perm, hπ]; simp

/-- Reversing two letters flips the top monomial. -/
theorem topMonomial_swap {n : ℕ} (v : Fin n → M) (i j : Fin n) (hij : i ≠ j) :
    ExteriorAlgebra.ιMulti R n (v ∘ Equiv.swap i j) = -ExteriorAlgebra.ιMulti R n v := by
  rw [topMonomial_perm, Equiv.Perm.sign_swap hij]; simp

end TopMonomial

/-! ## 2–4. Two Clifford letters, the complex structure and Dirac chirality -/

section Clifford

variable {A : Type*} [Ring A]

/-- Two anticommuting Clifford letters of square one. -/
structure CliffordPair (e₁ e₂ : A) : Prop where
  sq₁ : e₁ * e₁ = 1
  sq₂ : e₂ * e₂ = 1
  anti : e₁ * e₂ = -(e₂ * e₁)

variable {e₁ e₂ : A}

/-- The ordered product `e₁e₂` is a complex structure. -/
theorem J_sq (h : CliffordPair e₁ e₂) : (e₁ * e₂) * (e₁ * e₂) = -1 := by
  calc (e₁ * e₂) * (e₁ * e₂) = e₁ * (e₂ * e₁) * e₂ := by noncomm_ring
    _ = e₁ * (-(e₁ * e₂)) * e₂ := by rw [h.anti]; noncomm_ring
    _ = -((e₁ * e₁) * (e₂ * e₂)) := by noncomm_ring
    _ = -1 := by rw [h.sq₁, h.sq₂, one_mul]

/-- The reversed lex order gives the opposite complex structure. -/
theorem reorder_J (h : CliffordPair e₁ e₂) : e₂ * e₁ = -(e₁ * e₂) := by
  rw [h.anti]; simp

/-- The reversed pair is again a Clifford pair. -/
theorem CliffordPair.swap (h : CliffordPair e₁ e₂) : CliffordPair e₂ e₁ :=
  ⟨h.sq₂, h.sq₁, by rw [reorder_J h, h.anti, neg_neg]⟩

/-- A central square root of `−1` (the Stokes phase). -/
structure CentralI (ι : A) : Prop where
  sq : ι * ι = -1
  comm : ∀ a : A, ι * a = a * ι

/-- The chirality operator for the lex order `e₁ < e₂` and the phase `ι`. -/
def gamma (ι e₁ e₂ : A) : A := ι * (e₁ * e₂)

variable {ι : A}

theorem gamma_sq (h : CliffordPair e₁ e₂) (hι : CentralI ι) :
    gamma ι e₁ e₂ * gamma ι e₁ e₂ = 1 := by
  unfold gamma
  calc ι * (e₁ * e₂) * (ι * (e₁ * e₂)) = (ι * ι) * ((e₁ * e₂) * (e₁ * e₂)) := by
        rw [mul_assoc, ← mul_assoc (e₁ * e₂) ι, ← hι.comm (e₁ * e₂)]; noncomm_ring
    _ = 1 := by rw [hι.sq, J_sq h]; noncomm_ring

theorem gamma_anticomm_e₁ (h : CliffordPair e₁ e₂) (hι : CentralI ι) :
    gamma ι e₁ e₂ * e₁ = -(e₁ * gamma ι e₁ e₂) := by
  unfold gamma
  have : e₁ * e₂ * e₁ = -(e₁ * (e₁ * e₂)) := by
    calc e₁ * e₂ * e₁ = e₁ * (e₂ * e₁) := by noncomm_ring
      _ = e₁ * (-(e₁ * e₂)) := by rw [reorder_J h]
      _ = -(e₁ * (e₁ * e₂)) := by noncomm_ring
  calc ι * (e₁ * e₂) * e₁ = ι * (e₁ * e₂ * e₁) := by noncomm_ring
    _ = -(ι * (e₁ * (e₁ * e₂))) := by rw [this]; noncomm_ring
    _ = -(e₁ * (ι * (e₁ * e₂))) := by rw [← mul_assoc ι e₁, hι.comm e₁]; noncomm_ring

theorem gamma_anticomm_e₂ (h : CliffordPair e₁ e₂) (hι : CentralI ι) :
    gamma ι e₁ e₂ * e₂ = -(e₂ * gamma ι e₁ e₂) := by
  unfold gamma
  have : e₁ * e₂ * e₂ = -(e₂ * (e₁ * e₂)) := by
    calc e₁ * e₂ * e₂ = e₁ * (e₂ * e₂) := by noncomm_ring
      _ = e₁ := by rw [h.sq₂, mul_one]
      _ = -((e₂ * e₁) * e₂) := by
          rw [reorder_J h, neg_mul, neg_neg, mul_assoc, h.sq₂, mul_one]
      _ = -(e₂ * (e₁ * e₂)) := by noncomm_ring
  calc ι * (e₁ * e₂) * e₂ = ι * (e₁ * e₂ * e₂) := by noncomm_ring
    _ = -(ι * (e₂ * (e₁ * e₂))) := by rw [this]; noncomm_ring
    _ = -(e₂ * (ι * (e₁ * e₂))) := by rw [← mul_assoc ι e₂, hι.comm e₂]; noncomm_ring

/-- `γ` anticommutes with every Dirac operator `D = e₁a + e₂b`, `a, b` commuting with the
letters. So `γ` is a chirality grading of `D`. -/
theorem gamma_anticomm_dirac (h : CliffordPair e₁ e₂) (hι : CentralI ι) {a b : A}
    (ha₁ : a * e₁ = e₁ * a) (ha₂ : a * e₂ = e₂ * a) (ha : a * ι = ι * a)
    (hb₁ : b * e₁ = e₁ * b) (hb₂ : b * e₂ = e₂ * b) (hb : b * ι = ι * b) :
    gamma ι e₁ e₂ * (e₁ * a + e₂ * b) = -((e₁ * a + e₂ * b) * gamma ι e₁ e₂) := by
  have hγa : gamma ι e₁ e₂ * a = a * gamma ι e₁ e₂ := by
    unfold gamma
    calc ι * (e₁ * e₂) * a = ι * (e₁ * (e₂ * a)) := by noncomm_ring
      _ = ι * (e₁ * (a * e₂)) := by rw [ha₂]
      _ = ι * ((e₁ * a) * e₂) := by noncomm_ring
      _ = ι * ((a * e₁) * e₂) := by rw [ha₁]
      _ = (ι * a) * (e₁ * e₂) := by noncomm_ring
      _ = a * (ι * (e₁ * e₂)) := by rw [← ha]; noncomm_ring
  have hγb : gamma ι e₁ e₂ * b = b * gamma ι e₁ e₂ := by
    unfold gamma
    calc ι * (e₁ * e₂) * b = ι * (e₁ * (e₂ * b)) := by noncomm_ring
      _ = ι * (e₁ * (b * e₂)) := by rw [hb₂]
      _ = ι * ((e₁ * b) * e₂) := by noncomm_ring
      _ = ι * ((b * e₁) * e₂) := by rw [hb₁]
      _ = (ι * b) * (e₁ * e₂) := by noncomm_ring
      _ = b * (ι * (e₁ * e₂)) := by rw [← hb]; noncomm_ring
  calc gamma ι e₁ e₂ * (e₁ * a + e₂ * b)
      = (gamma ι e₁ e₂ * e₁) * a + (gamma ι e₁ e₂ * e₂) * b := by noncomm_ring
    _ = -(e₁ * (gamma ι e₁ e₂ * a)) - e₂ * (gamma ι e₁ e₂ * b) := by
        rw [gamma_anticomm_e₁ h hι, gamma_anticomm_e₂ h hι]; noncomm_ring
    _ = -((e₁ * a + e₂ * b) * gamma ι e₁ e₂) := by rw [hγa, hγb]; noncomm_ring

/-- The Dirac relations do not fix the sign of `γ`: `−γ` satisfies them too. -/
theorem neg_gamma_sq (h : CliffordPair e₁ e₂) (hι : CentralI ι) :
    (-gamma ι e₁ e₂) * (-gamma ι e₁ e₂) = 1 := by
  rw [neg_mul_neg]; exact gamma_sq h hι

theorem neg_gamma_anticomm_dirac (h : CliffordPair e₁ e₂) (hι : CentralI ι) {a b : A}
    (ha₁ : a * e₁ = e₁ * a) (ha₂ : a * e₂ = e₂ * a) (ha : a * ι = ι * a)
    (hb₁ : b * e₁ = e₁ * b) (hb₂ : b * e₂ = e₂ * b) (hb : b * ι = ι * b) :
    (-gamma ι e₁ e₂) * (e₁ * a + e₂ * b) = -((e₁ * a + e₂ * b) * (-gamma ι e₁ e₂)) := by
  rw [neg_mul, gamma_anticomm_dirac h hι ha₁ ha₂ ha hb₁ hb₂ hb]; noncomm_ring

/-- The phase `−ι` is again a central square root of `−1`. -/
theorem CentralI.neg (hι : CentralI ι) : CentralI (-ι) :=
  ⟨by rw [neg_mul_neg]; exact hι.sq, fun a => by rw [neg_mul, mul_neg, hι.comm a]⟩

/-- Reversing the lex order flips `γ`. -/
theorem gamma_reorder (h : CliffordPair e₁ e₂) : gamma ι e₂ e₁ = -gamma ι e₁ e₂ := by
  unfold gamma; rw [reorder_J h]; noncomm_ring

/-- Replacing the Stokes phase `ι` by `−ι` flips `γ`. -/
theorem gamma_conj : gamma (-ι) e₁ e₂ = -gamma ι e₁ e₂ := by
  unfold gamma; noncomm_ring

/-- Reversing the order **and** the phase fixes `γ`: on a surface, chirality is one bit. -/
theorem gamma_reorder_conj (h : CliffordPair e₁ e₂) : gamma (-ι) e₂ e₁ = gamma ι e₁ e₂ := by
  rw [gamma_conj, gamma_reorder h, neg_neg]

end Clifford

/-! ## 5–6. Counting bits -/

/-- A sign that flips with the bit is one bit times a constant (the relative sign). -/
theorem equivariant_sign_eq (s : ℤˣ → ℤˣ) (hs : ∀ o, s (-o) = -s o) (o : ℤˣ) :
    s o = s 1 * o := by
  rcases Int.units_eq_one_or o with rfl | rfl
  · simp
  · rw [hs 1]; simp

/-- Two signs, each equivariant for its own involution of `ℤˣ × ℤˣ`, determine both bits. -/
theorem two_bits_bijective (s₁ s₂ : ℤˣ → ℤˣ) (h₁ : ∀ o, s₁ (-o) = -s₁ o)
    (h₂ : ∀ o, s₂ (-o) = -s₂ o) :
    Function.Bijective (fun o : ℤˣ × ℤˣ => (s₁ o.1, s₂ o.2)) := by
  have inj : ∀ (s : ℤˣ → ℤˣ), (∀ o, s (-o) = -s o) → Function.Bijective s := by
    intro s hs
    have key := equivariant_sign_eq s hs
    refine ⟨fun a b hab => ?_, fun c => ⟨(s 1)⁻¹ * c, by rw [key]; group⟩⟩
    rw [key a, key b] at hab
    exact mul_left_cancel hab
  exact (inj s₁ h₁).prodMap (inj s₂ h₂)

/-- On the diagonal (the two involutions identified, as on the unit circle where conjugation is
inversion), both signs are one bit times their relative sign. -/
theorem one_bit_on_diagonal (s₁ s₂ : ℤˣ → ℤˣ) (h₁ : ∀ o, s₁ (-o) = -s₁ o)
    (h₂ : ∀ o, s₂ (-o) = -s₂ o) (o : ℤˣ) :
    (s₁ o, s₂ o) = (s₁ 1 * o, s₂ 1 * o) := by
  rw [equivariant_sign_eq s₁ h₁, equivariant_sign_eq s₂ h₂]

/-! ## 7. The product of the two bits reads writhe parity (meson vs electron) -/

section ProductBit

variable {A : Type*} [Ring A]

/-- A Hecke letter at unit parameter `q`: `s² = (q − q⁻¹)s + 1`. -/
def IsLetter {K : Type*} [CommRing K] [Algebra K A] (q : Kˣ) (s : A) : Prop :=
  s * s = ((q : K) - ((q⁻¹ : Kˣ) : K)) • s + 1

/-- The product of the time flip `s ↦ s⁻¹` and the eigenline swap `s ↦ −s⁻¹` is `s ↦ −s`. It
is again a Hecke letter, at unit parameter `−q`. -/
theorem neg_letter {K : Type*} [CommRing K] [Algebra K A] {q : Kˣ} {s : A} (hs : IsLetter q s) :
    IsLetter (-q) (-s) := by
  unfold IsLetter at *
  rw [neg_mul_neg, hs, smul_neg]
  congr 1
  have hinv : ((((-q)⁻¹ : Kˣ) : K)) = -(((q⁻¹ : Kˣ) : K)) := by
    have : (-q)⁻¹ = -(q⁻¹) := by
      ext
      simp
    rw [this, Units.val_neg]
  rw [Units.val_neg, hinv, show -(q : K) - -((q⁻¹ : Kˣ) : K) = -((q : K) - ((q⁻¹ : Kˣ) : K)) by ring,
    neg_smul, neg_neg]

/-- On a braid word the product bit acts by `(−1)^length`. -/
theorem word_neg (l : List A) : (l.map (fun s => -s)).prod = (-1) ^ l.length * l.prod := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.map_cons, List.prod_cons, List.length_cons, ih, pow_succ]
    have hc : a * (-1 : A) ^ l.length = (-1) ^ l.length * a :=
      ((Commute.neg_one_left a).pow_left l.length).symm.eq
    rw [← mul_assoc, neg_mul, hc]
    simp [mul_assoc]

/-- Even words (the meson `σ²`, the lepton ladder `T(2,2k)`) are blind to the product bit. -/
theorem even_word_blind (l : List A) (h : Even l.length) :
    (l.map (fun s => -s)).prod = l.prod := by
  rw [word_neg, h.neg_one_pow, one_mul]

/-- Odd words (the electron `σ₀σ₁σ₀`) change sign under the product bit. -/
theorem odd_word_flips (l : List A) (h : Odd l.length) :
    (l.map (fun s => -s)).prod = -l.prod := by
  rw [word_neg, h.neg_one_pow, neg_one_mul]

/-- At fixed words, the meson `σ₁σ₁` (two strands) and the electron `σ₀σ₁σ₀` (three strands)
are separated by the product bit. This is **not** a closure invariant: the factor is
`(−1)^length = sgn(perm) = (−1)^(n − c)`, which a Markov stabilisation changes
(`stabilised_meson_flips`). Its Markov-invariant form `(−1)^c` is `+1` for both. -/
theorem meson_electron_separated (s₀ s₁ : A) :
    ([s₁, s₁].map (fun s => -s)).prod = [s₁, s₁].prod ∧
      ([s₀, s₁, s₀].map (fun s => -s)).prod = -[s₀, s₁, s₀].prod :=
  ⟨even_word_blind _ ⟨1, rfl⟩, odd_word_flips _ ⟨1, rfl⟩⟩

/-- The stabilised meson `σ₀σ₀σ₁` (three strands, conjugate to the electron) flips exactly like
the electron: at equal strand count the product bit does not separate them. -/
theorem stabilised_meson_flips (s₀ s₁ : A) :
    ([s₀, s₀, s₁].map (fun s => -s)).prod = -[s₀, s₀, s₁].prod :=
  odd_word_flips _ ⟨1, rfl⟩

end ProductBit

end QOU.StandardModel.OneOrderingSignBits

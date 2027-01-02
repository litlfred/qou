import Mathlib.Algebra.Ring.AddAut
import QOU.StandardModel.Particles.Words
import QOU.MassTheory.BorromeanWordForcing

/-!
# Particle words in the braid group: turns, letters `V`, duals and mirrors

The particle words of `QOU.StandardModel.Particles.Words` are lists of crossings. Here they are read
in the braid group (`toBraid`), and four things are proved about them.

* **The dual.** The antiparticle is the dual process (`antiparticleDual`): the word turned by half a
  turn (`halfTurn`), on dual strands. `particle_duals`: for the charged leptons, the neutrino, the
  words on two strands, the Higgs mechanism and the nucleon, the word of the antiparticle is the same
  braid as the particle's or a conjugate of it, so the two differ only in the strand weights.
* **The mirror.** The mirror word (`crossingReversal`) is the picture of the antiparticle that is read
  at `q⁻¹`. `not_conj_mirror`: a word of non-zero writhe is not conjugate to its mirror word. This covers the muon, tau, electron, neutrino, `W`, `Z`, Higgs carrier and charged pion words.
  `V_pow_conj_mirror`: every power of the photon letter `V = σ₀σ₁⁻¹` is conjugate to its mirror.
* **The turns.** `turn = σ₀²` is the full twist of two strands. The boson words are its powers and the
  muon and tau words are its powers followed by one `σ₁⁻¹` (`muon_turns`, `tau_turns`); the
  mirror word makes the inverse turns. `electron_sq`: two electron words are one full twist of three
  strands. `turned_trace`: full twists change the trace in `SL(2, ℤ)` only by a sign.
* **The letters `V`.** Write `R` and `L` for the images of `σ₀` and `σ₁⁻¹`. A positive word is a list
  of blocks `R^a L^b` with `a, b ≥ 1`, and each block holds one `V`, where `R` changes to `L`.
  `one_block_of_trace`: a block word of trace 6 or 8 has exactly one block. So the muon and the tau
  hold one `V` each (`muon_one_V`, `tau_one_V`), as do their antiparticles and their mirror words, and a run `σ₀^k` and the
  electron hold none (`run_no_V`, `electron_no_V`).

Not proved here: that a braid with `|trace| > 2` has a hyperbolic mapping torus, and any volume.
That step is Thurston's theorem on mapping tori, cited and not used.
-- Ref: [thurston1978]
-/

set_option autoImplicit false

namespace QOU.StandardModel.Particles.SectorTwists

open QOU.BraidKnot QOU.Knot.BraidClosure QOU.StandardModel.Particles
open QOU.MathlibExt.Braid QOU.Mass.BorromeanWordForcing

/-! ## Words as braids -/

/-- One crossing as an element of the braid group on `m + 1` strands. -/
def letter {m : ℕ} (c : BraidCrossing (m + 1)) : BraidGroup m :=
  if c.positive then σ (n := m) c.gen else (σ (n := m) c.gen)⁻¹

/-- A word as an element of the braid group on `m + 1` strands. -/
def toBraid {m : ℕ} (w : BraidWord (m + 1)) : BraidGroup m := (w.map letter).prod

@[simp] theorem toBraid_nil {m : ℕ} : toBraid ([] : BraidWord (m + 1)) = 1 := rfl

@[simp] theorem toBraid_cons {m : ℕ} (c : BraidCrossing (m + 1)) (w : BraidWord (m + 1)) :
    toBraid (c :: w) = letter c * toBraid w := by simp [toBraid]

/-- The exponent sum of the braid is the writhe of the word. -/
theorem exponentSum_toBraid {m : ℕ} (w : BraidWord (m + 1)) :
    exponentSum m (toBraid w) = Multiplicative.ofAdd (BraidWord.writhe w) := by
  induction w with
  | nil => simp
  | cons c w ih =>
    rw [toBraid_cons, map_mul, ih, BraidWord.writhe_cons, ofAdd_add]
    congr 1
    cases h : c.positive <;> simp [letter, h, exponentSum_σ]

/-! ## The mirror -/

/-- **A word of non-zero writhe is not conjugate to its mirror word**, so as a braid the mirror
picture of the antiparticle differs from the particle. -/
theorem not_conj_mirror {m : ℕ} (w : BraidWord (m + 1)) (h : BraidWord.writhe w ≠ 0) :
    ¬ IsConj (toBraid w) (toBraid (crossingReversal w)) := by
  intro hc
  have h1 := (exponentSum m).map_isConj hc
  rw [isConj_iff_eq, exponentSum_toBraid, exponentSum_toBraid, writhe_crossingReversal] at h1
  have h2 := congrArg Multiplicative.toAdd h1
  simp only [toAdd_ofAdd] at h2
  omega

/-- The words with non-zero writhe, each against its mirror word. -/
theorem particles_not_conj_mirror :
    ¬ IsConj (toBraid electronWord) (toBraid (crossingReversal electronWord)) ∧
    ¬ IsConj (toBraid muonWord) (toBraid (crossingReversal muonWord)) ∧
    ¬ IsConj (toBraid tauWord) (toBraid (crossingReversal tauWord)) ∧
    ¬ IsConj (toBraid pionPlusWord) (toBraid (crossingReversal pionPlusWord)) ∧
    ¬ IsConj (toBraid wBosonWord) (toBraid (crossingReversal wBosonWord)) ∧
    ¬ IsConj (toBraid zBosonWord) (toBraid (crossingReversal zBosonWord)) ∧
    ¬ IsConj (toBraid higgsBosonWord) (toBraid (crossingReversal higgsBosonWord)) :=
  ⟨not_conj_mirror _ (by decide), not_conj_mirror _ (by decide), not_conj_mirror _ (by decide),
    not_conj_mirror _ (by decide), not_conj_mirror _ (by decide), not_conj_mirror _ (by decide),
    not_conj_mirror _ (by decide)⟩

/-- The photon letter `V = σ₀σ₁⁻¹`. -/
def V : BraidGroup 2 := σ 0 * (σ 1)⁻¹

/-- Its mirror `V̄ = σ₀⁻¹σ₁`. -/
def Vbar : BraidGroup 2 := (σ 0)⁻¹ * σ 1

theorem V_conj_mirror : IsConj V Vbar := by
  rw [isConj_iff]
  refine ⟨(σ 0)⁻¹ * (σ 0 * σ 1 * σ 0), ?_⟩
  have h0 := delta_conj_σ0
  have h1 := delta_conj_σ1
  calc (σ 0)⁻¹ * (σ 0 * σ 1 * σ 0) * V * ((σ 0)⁻¹ * (σ 0 * σ 1 * σ 0))⁻¹
      = (σ 0)⁻¹ * ((σ 0 * σ 1 * σ 0) * σ 0 * (σ 0 * σ 1 * σ 0)⁻¹) *
          ((σ 0 * σ 1 * σ 0) * σ 1 * (σ 0 * σ 1 * σ 0)⁻¹)⁻¹ * σ 0 := by rw [V]; group
    _ = Vbar := by rw [h0, h1, Vbar]; group

/-- **Every power of `V` is conjugate to its mirror**: the photon letter, the word `V²` of the Higgs
mechanism and the nucleon word `V³`. -/
theorem V_pow_conj_mirror (n : ℕ) : IsConj (V ^ n) (Vbar ^ n) := V_conj_mirror.pow n

/-! ## The turns -/

/-- One full twist of the first two strands. -/
def turn : BraidGroup 2 := σ 0 ^ 2

/-- The boson words on two strands are powers of the full twist of two strands: pion 1 turn, `W` 2,
`Z` 3, Higgs carrier 4. -/
theorem boson_turns (k : ℕ) :
    toBraid (torusWord2 (2 * k) true) = ((σ 0 : BraidGroup 1) ^ 2) ^ k ∧
    toBraid (crossingReversal (torusWord2 (2 * k) true)) = (((σ 0 : BraidGroup 1) ^ 2) ^ k)⁻¹ := by
  constructor
  · rw [← pow_mul]; simp [toBraid, torusWord2, letter]
  · rw [← pow_mul, ← inv_pow]
    simp [toBraid, torusWord2, letter, crossingReversal, flipSign]

/-- **The muon is two turns and one `σ₁⁻¹`**, which is also `σ₀³V`. The mirror word makes the inverse
turns and holds `V̄`. -/
theorem muon_turns :
    toBraid muonWord = turn ^ 2 * (σ 1)⁻¹ ∧ toBraid muonWord = σ 0 ^ 3 * V ∧
    toBraid (crossingReversal muonWord) = (turn ^ 2)⁻¹ * σ 1 ∧
    toBraid (crossingReversal muonWord) = (σ 0 ^ 3)⁻¹ * Vbar := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp [toBraid, muonWord, letter, flipSign, turn, V, Vbar, pow_succ, mul_assoc]

/-- **The tau is three turns and one `σ₁⁻¹`**, which is also `σ₀⁵V`, with the same mirror
statement. -/
theorem tau_turns :
    toBraid tauWord = turn ^ 3 * (σ 1)⁻¹ ∧ toBraid tauWord = σ 0 ^ 5 * V ∧
    toBraid (crossingReversal tauWord) = (turn ^ 3)⁻¹ * σ 1 ∧
    toBraid (crossingReversal tauWord) = (σ 0 ^ 5)⁻¹ * Vbar := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp [toBraid, tauWord, letter, flipSign, turn, V, Vbar, pow_succ, mul_assoc]

/-- The full twist of three strands. -/
def fullTwist : BraidGroup 2 := (σ 0 * σ 1) ^ 3

/-- **Two electron words are one full twist of three strands**, and two words of its mirror one
inverse full twist. -/
theorem electron_sq :
    toBraid electronWord ^ 2 = fullTwist ∧
    toBraid (crossingReversal electronWord) ^ 2 = fullTwist⁻¹ := by
  have r := braid_rel
  have e : (σ 0 * σ 1 * σ 0 : BraidGroup 2) ^ 2 = fullTwist := by
    calc (σ 0 * σ 1 * σ 0 : BraidGroup 2) ^ 2 = σ 0 * σ 1 * σ 0 * (σ 0 * σ 1 * σ 0) := pow_two _
      _ = σ 0 * σ 1 * σ 0 * (σ 1 * σ 0 * σ 1) := by rw [← r]
      _ = fullTwist := by simp only [fullTwist, pow_succ, pow_zero, one_mul, mul_assoc]
  have e1 : toBraid electronWord = σ 0 * σ 1 * σ 0 := by
    simp [toBraid, electronWord, letter, mul_assoc]
  have e2 : toBraid (crossingReversal electronWord) = (σ 0 * σ 1 * σ 0)⁻¹ := by
    simp [toBraid, electronWord, letter, flipSign, mul_assoc]
  exact ⟨by rw [e1, e], by rw [e2, inv_pow, e]⟩

/-- The scalars of the turns. If `x` is an eigenvector of one crossing `g` with eigenvalue `c`, then
`k` turns multiply it by `c^{2k}`. For `c = q` (the triplet) this is `q^{2k}` and for `c = -q⁻¹` (the
singlet) it is `q^{-2k}` (`turn_scalar_singlet`). -/
theorem turn_scalar {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {g x : A} {c : R}
    (h : g * x = c • x) (k : ℕ) : (g ^ 2) ^ k * x = c ^ (2 * k) • x := by
  rw [← pow_mul]
  induction 2 * k with
  | zero => simp
  | succ n ih => rw [pow_succ, mul_assoc, h, mul_smul_comm, ih, smul_smul, pow_succ, mul_comm]

theorem turn_scalar_singlet {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {g x : A} {u : R}
    (h : g * x = (-u) • x) (k : ℕ) : (g ^ 2) ^ k * x = u ^ (2 * k) • x := by
  rw [turn_scalar h, pow_mul, neg_sq, ← pow_mul]

/-- The mirror undoes the turns: on the same vector the mirror's scalar is the inverse one. -/
theorem turn_scalar_mirror {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {g g' x : A} {c c' : R}
    (h : g * x = c • x) (hg : g' * g = 1) (hc : c' * c = 1) (k : ℕ) :
    (g' ^ 2) ^ k * x = c' ^ (2 * k) • x := by
  refine turn_scalar ?_ k
  calc g' * x = c' • (g' * (c • x)) := by rw [mul_smul_comm, smul_smul, hc, one_smul]
    _ = c' • x := by rw [← h, ← mul_assoc, hg, one_mul]

/-! ## The action on `ℤ × ℤ` and the letters `V`

`SL(2, ℤ)` is used through its action on `ℤ × ℤ`: a matrix is the additive automorphism whose values
at `(1, 0)` and `(0, 1)` are its columns. -/

/-- Multiplicative automorphism group of `ℤ × ℤ` (in Lean v4.35, `AddAut` carries an `AddGroup`
instance; `Multiplicative` recovers the composition `Group` structure). -/
abbrev Z2Aut := Multiplicative (AddAut (ℤ × ℤ))

/-- Apply a `Z2Aut` element to a vector in `ℤ × ℤ`. -/
abbrev z2Apply (f : Z2Aut) : AddAut (ℤ × ℤ) := Multiplicative.toAdd f

instance : CoeFun Z2Aut (fun _ => ℤ × ℤ → ℤ × ℤ) := ⟨fun f v => z2Apply f v⟩

@[ext] theorem z2Aut_ext {f g : Z2Aut} (h : ∀ v, f v = g v) : f = g :=
  Equiv.injective Multiplicative.toAdd (AddEquiv.ext h)

@[simp] theorem z2Aut_mul_apply (f g : Z2Aut) (v : ℤ × ℤ) : (f * g) v = f (g v) := rfl

@[simp] theorem z2Aut_one_apply (v : ℤ × ℤ) : (1 : Z2Aut) v = v := rfl

/-- `R^n`: `(x, y) ↦ (x + n y, y)`. -/
def shearR (n : ℤ) : Z2Aut := Multiplicative.ofAdd
  { toFun := fun v => (v.1 + n * v.2, v.2)
    invFun := fun v => (v.1 - n * v.2, v.2)
    left_inv := fun v => by simp
    right_inv := fun v => by simp
    map_add' := fun v w => by ext <;> simp; ring }

/-- `L^n`: `(x, y) ↦ (x, n x + y)`. -/
def shearL (n : ℤ) : Z2Aut := Multiplicative.ofAdd
  { toFun := fun v => (v.1, n * v.1 + v.2)
    invFun := fun v => (v.1, v.2 - n * v.1)
    left_inv := fun v => by simp
    right_inv := fun v => by simp
    map_add' := fun v w => by ext <;> simp; ring }

@[simp] theorem shearR_apply (n x y : ℤ) : shearR n (x, y) = (x + n * y, y) := rfl

@[simp] theorem shearL_apply (n x y : ℤ) : shearL n (x, y) = (x, n * x + y) := rfl

/-- The images of the generators: `σ₀ ↦ R`, `σ₁ ↦ L⁻¹`. -/
def gen : Fin 2 → Z2Aut
  | 0 => shearR 1
  | 1 => shearL (-1)

theorem gen_relators : ∀ r ∈ braidRelators 2, (FreeGroup.lift gen) r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
  · exfalso; have := i.isLt; have := j.isLt; omega
  · have hi : i = 0 := by ext; have := i.isLt; simp at h ⊢; omega
    subst hi
    simp only [map_mul, map_inv, FreeGroup.lift_apply_of, mul_inv_eq_one]
    ext ⟨x, y⟩ <;> simp [gen]

/-- The action `ρ` of `B₃` on `ℤ × ℤ`, the integer Burau representation at `t = -1`
(`burauNeg` in `QOU.Mass.BorromeanWordForcing`, written without a matrix). -/
def ρ : BraidGroup 2 →* Z2Aut := PresentedGroup.toGroup gen_relators

theorem ρ_σ (i : Fin 2) : ρ (σ i) = gen i := PresentedGroup.toGroup.of _

/-- An additive automorphism is determined by its values at `(1, 0)` and `(0, 1)`. -/
theorem apply_eq (f : Z2Aut) (x y : ℤ) :
    f (x, y) = (x * (f (1, 0)).1 + y * (f (0, 1)).1, x * (f (1, 0)).2 + y * (f (0, 1)).2) := by
  have h : ((x, y) : ℤ × ℤ) = x • (1, 0) + y • (0, 1) := by simp
  change z2Apply f (x, y) = _
  rw [h, map_add, map_zsmul, map_zsmul]
  ext <;> simp

/-- The trace of an additive automorphism of `ℤ × ℤ`. -/
def trace (f : Z2Aut) : ℤ := (f (1, 0)).1 + (f (0, 1)).2

theorem trace_mul_comm (f g : Z2Aut) : trace (f * g) = trace (g * f) := by
  simp only [trace, z2Aut_mul_apply]
  have hfg1 : f (g (1, 0)) =
      ((g (1, 0)).1 * (f (1, 0)).1 + (g (1, 0)).2 * (f (0, 1)).1,
       (g (1, 0)).1 * (f (1, 0)).2 + (g (1, 0)).2 * (f (0, 1)).2) := apply_eq f _ _
  have hfg2 : f (g (0, 1)) =
      ((g (0, 1)).1 * (f (1, 0)).1 + (g (0, 1)).2 * (f (0, 1)).1,
       (g (0, 1)).1 * (f (1, 0)).2 + (g (0, 1)).2 * (f (0, 1)).2) := apply_eq f _ _
  have hgf1 : g (f (1, 0)) =
      ((f (1, 0)).1 * (g (1, 0)).1 + (f (1, 0)).2 * (g (0, 1)).1,
       (f (1, 0)).1 * (g (1, 0)).2 + (f (1, 0)).2 * (g (0, 1)).2) := apply_eq g _ _
  have hgf2 : g (f (0, 1)) =
      ((f (0, 1)).1 * (g (1, 0)).1 + (f (0, 1)).2 * (g (0, 1)).1,
       (f (0, 1)).1 * (g (1, 0)).2 + (f (0, 1)).2 * (g (0, 1)).2) := apply_eq g _ _
  change (f (g (1, 0))).1 + (f (g (0, 1))).2 = (g (f (1, 0))).1 + (g (f (0, 1))).2
  rw [hfg1, hfg2, hgf1, hgf2]
  ring

/-- The trace of a braid of three strands. -/
def tr (g : BraidGroup 2) : ℤ := trace (ρ g)

theorem tr_conj {g h : BraidGroup 2} (hc : IsConj g h) : tr g = tr h := by
  obtain ⟨c, rfl⟩ := isConj_iff.mp hc
  rw [tr, tr, map_mul, trace_mul_comm, ← map_mul]
  congr 2; group

/-- The full twist of three strands acts as `-1`. -/
theorem image_fullTwist (v : ℤ × ℤ) : ρ fullTwist v = -v := by
  obtain ⟨x, y⟩ := v
  simp only [fullTwist, map_mul, ρ_σ, gen, pow_succ, pow_zero, one_mul, z2Aut_mul_apply,
    shearL_apply, shearR_apply, Prod.neg_mk, Prod.mk.injEq]
  constructor <;> ring

/-- **Full twists change the trace only by a sign**, so they neither make nor remove a letter `V`. -/
theorem turned_trace (g : BraidGroup 2) (k : ℕ) : tr (g * fullTwist ^ k) = (-1) ^ k * tr g := by
  induction k with
  | zero => simp
  | succ k ih =>
    have e : tr (g * fullTwist ^ (k + 1)) = -tr (g * fullTwist ^ k) := by
      rw [pow_succ, ← mul_assoc, tr, map_mul]
      simp only [tr, trace, z2Aut_mul_apply, image_fullTwist]
      simp only [map_neg, Prod.fst_neg, Prod.snd_neg]
      ring
    rw [e, ih, pow_succ]; ring

/-- The image of the block `σ₀^a σ₁^{-b}`, that is `R^a L^b`. -/
def block (p : ℕ × ℕ) : Z2Aut := shearR p.1 * shearL p.2

theorem block_apply (p : ℕ × ℕ) (x y : ℤ) :
    block p (x, y) = (x + p.1 * (p.2 * x + y), p.2 * x + y) := rfl

/-- The product of a list of blocks. -/
def blocks (l : List (ℕ × ℕ)) : Z2Aut := (l.map block).prod

theorem image_run (n : ℕ) : ρ (σ 0 ^ n) = shearR n := by
  induction n with
  | zero => ext ⟨x, y⟩ <;> simp
  | succ n ih =>
    rw [pow_succ, map_mul, ih, ρ_σ]
    ext ⟨x, y⟩ <;> simp [gen]
    ring

theorem image_run_inv (n : ℕ) : ρ (σ 0 ^ n)⁻¹ = shearR (-n) := by
  rw [map_inv, image_run, inv_eq_iff_mul_eq_one]
  ext ⟨x, y⟩ <;> simp

theorem image_run' (n : ℕ) : ρ ((σ 1)⁻¹ ^ n) = shearL n := by
  rw [inv_pow, map_inv, inv_eq_iff_mul_eq_one]
  induction n with
  | zero => ext ⟨x, y⟩ <;> simp
  | succ n ih =>
    have e : shearL ((n + 1 : ℕ) : ℤ) = shearL 1 * shearL n := by
      ext ⟨x, y⟩ <;> simp
      ring
    have e1 : ρ (σ 1) * shearL 1 = 1 := by
      rw [ρ_σ]; ext ⟨x, y⟩ <;> simp [gen]
    rw [e, pow_succ, map_mul, mul_assoc, ← mul_assoc (ρ (σ 1)), e1, one_mul, ih]

theorem image_block (a b : ℕ) : ρ (σ 0 ^ a * (σ 1)⁻¹ ^ b) = block (a, b) := by
  rw [map_mul, image_run, image_run']; rfl

/-- Every block has both runs non-empty. -/
def Full (l : List (ℕ × ℕ)) : Prop := ∀ p ∈ l, 1 ≤ p.1 ∧ 1 ≤ p.2

/-- Lower bounds for the values at `(1, 0)` and `(0, 1)`. -/
def Above (f : Z2Aut) (a b c d : ℤ) : Prop :=
  a ≤ (f (1, 0)).1 ∧ b ≤ (f (0, 1)).1 ∧ c ≤ (f (1, 0)).2 ∧ d ≤ (f (0, 1)).2

theorem above_mul {p : ℕ × ℕ} (hp : 1 ≤ p.1 ∧ 1 ≤ p.2) {f : Z2Aut}
    {a b c d : ℤ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d) (h : Above f a b c d) :
    Above (block p * f) (2 * a + c) (2 * b + d) (a + c) (b + d) := by
  obtain ⟨h0, h1, h2, h3⟩ := h
  have h4 : (1 : ℤ) ≤ p.1 := by exact_mod_cast hp.1
  have h5 : (1 : ℤ) ≤ p.2 := by exact_mod_cast hp.2
  have key : ∀ (v : ℤ × ℤ) (x y : ℤ), 0 ≤ x → 0 ≤ y → x ≤ v.1 → y ≤ v.2 →
      2 * x + y ≤ (block p v).1 ∧ x + y ≤ (block p v).2 := by
    rintro ⟨s, t⟩ x y hx hy hs ht
    simp only at hs ht
    have h6 : x + y ≤ p.2 * s + t := by nlinarith
    rw [block_apply]
    exact ⟨by nlinarith, h6⟩
  exact ⟨(key _ _ _ ha hc h0 h2).1, (key _ _ _ hb hd h1 h3).1, (key _ _ _ ha hc h0 h2).2,
    (key _ _ _ hb hd h1 h3).2⟩

theorem above_one {l : List (ℕ × ℕ)} (hl : Full l) (h : l ≠ []) : Above (blocks l) 2 1 1 1 := by
  induction l with
  | nil => exact absurd rfl h
  | cons p l ih =>
    have hp := hl p (by simp)
    have hl' : Full l := fun x hx => hl x (by simp [hx])
    have e : blocks (p :: l) = block p * blocks l := by simp [blocks]
    rw [e]
    rcases eq_or_ne l [] with rfl | hne
    · have := above_mul hp (f := 1) (a := 1) (b := 0) (c := 0) (d := 1)
        (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by simp [Above])
      simpa [blocks] using this
    · have := above_mul hp (by norm_num) (by norm_num) (by norm_num) (by norm_num) (ih hl' hne)
      obtain ⟨h0, h1, h2, h3⟩ := this
      exact ⟨by linarith, by linarith, by linarith, by linarith⟩

theorem trace_one_block (a b : ℕ) : trace (blocks [(a, b)]) = 2 + a * b := by
  simp [blocks, trace, block_apply]; ring

theorem trace_two_blocks (a b c d : ℕ) :
    trace (blocks [(a, b), (c, d)]) = 2 + (a + c) * (b + d) + a * b * c * d := by
  simp [blocks, trace, block_apply]; ring

/-- Three blocks or more have trace at least 18, the trace of `V³`. -/
theorem trace_three_blocks {l : List (ℕ × ℕ)} (hl : Full l) (h : 3 ≤ l.length) :
    18 ≤ trace (blocks l) := by
  match l, h with
  | p :: r :: s :: l, _ =>
    have h1 : Above (blocks (s :: l)) 2 1 1 1 :=
      above_one (fun x hx => hl x (by simp at hx ⊢; tauto)) (by simp)
    have h2 := above_mul (hl r (by simp)) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1
    have h3 := above_mul (hl p (by simp)) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h2
    have e : blocks (p :: r :: s :: l) = block p * (block r * blocks (s :: l)) := by simp [blocks]
    rw [e, trace]
    linarith [h3.1, h3.2.2.2]

/-- Any list of at least one full block has trace at least 3, the trace of `V`. -/
theorem trace_blocks {l : List (ℕ × ℕ)} (hl : Full l) (h : l ≠ []) : 3 ≤ trace (blocks l) := by
  have := above_one hl h
  rw [trace]; linarith [this.1, this.2.2.2]

/-- **A block word of trace 6 or 8 has exactly one block.** Two blocks have trace 7 or at least 10,
three or more at least 18. -/
theorem one_block_of_trace {l : List (ℕ × ℕ)} (hl : Full l)
    (h : trace (blocks l) = 6 ∨ trace (blocks l) = 8) : l.length = 1 := by
  match l with
  | [] => simp [blocks, trace] at h
  | [_] => rfl
  | [(a, b), (c, d)] =>
    exfalso
    obtain ⟨ha, hb⟩ := hl (a, b) (by simp)
    obtain ⟨hc, hd⟩ := hl (c, d) (by simp)
    rw [trace_two_blocks] at h
    simp only at ha hb hc hd
    have h' : 2 + (a + c) * (b + d) + a * b * c * d = 6 ∨
        2 + (a + c) * (b + d) + a * b * c * d = 8 := by exact_mod_cast h
    have h1 : 1 ≤ a * b := Nat.mul_pos ha hb
    have h2 : 1 ≤ a * b * c := Nat.mul_pos h1 hc
    have h3 : 1 ≤ a * b * c * d := Nat.mul_pos h2 hd
    have h4 : a + c ≤ 2 := by
      by_contra hn
      have : 3 * 2 ≤ (a + c) * (b + d) := Nat.mul_le_mul (by omega) (by omega)
      omega
    have h5 : b + d ≤ 2 := by
      by_contra hn
      have : 2 * 3 ≤ (a + c) * (b + d) := Nat.mul_le_mul (by omega) (by omega)
      omega
    obtain ⟨rfl, rfl, rfl, rfl⟩ : a = 1 ∧ b = 1 ∧ c = 1 ∧ d = 1 := by omega
    omega
  | p :: r :: s :: l =>
    have := trace_three_blocks hl (by simp)
    omega

/-- The number of letters `V` of a braid of three strands: `g` **holds `n` letters `V`** when its
image is conjugate in `SL(2, ℤ)` to a product of `n` full blocks, and every such product has `n`. -/
def HoldsV (g : BraidGroup 2) (n : ℕ) : Prop :=
  (∃ (l : List (ℕ × ℕ)) (h : BraidGroup 2), Full l ∧ l.length = n ∧ IsConj g h ∧
    ρ h = blocks l) ∧
  ∀ (l : List (ℕ × ℕ)) (h : BraidGroup 2), Full l → IsConj g h →
    ρ h = blocks l → l.length = n

/-- A braid conjugate to `σ₀^a σ₁^{-b}` with trace 6 or 8 holds exactly one `V`. -/
theorem holds_one {g : BraidGroup 2} {a b : ℕ} (ha : 1 ≤ a) (hb : 1 ≤ b)
    (hc : IsConj g (σ 0 ^ a * (σ 1)⁻¹ ^ b)) (ht : a * b = 4 ∨ a * b = 6) : HoldsV g 1 := by
  refine ⟨⟨[(a, b)], _, by simp [Full, ha, hb], rfl, hc, by rw [image_block]; simp [blocks]⟩, ?_⟩
  intro l h hl hgh hi
  refine one_block_of_trace hl ?_
  have h1 : tr h = 2 + a * b := by
    rw [← tr_conj hgh, tr_conj hc, tr, image_block, ← trace_one_block]; simp [blocks]
  rw [← hi]
  have h2 : (a * b : ℤ) = 4 ∨ (a * b : ℤ) = 6 := by exact_mod_cast ht
  rw [tr] at h1; omega

/-- The mirror `σ₀^{-n}σ₁` of `σ₀^n σ₁⁻¹` is conjugate to `σ₀ σ₁^{-n}`. -/
theorem mirror_block (n : ℕ) :
    IsConj ((σ 0 ^ n)⁻¹ * σ 1 : BraidGroup 2) (σ 0 ^ 1 * (σ 1)⁻¹ ^ n) := by
  rw [isConj_iff]
  refine ⟨σ 0 * (σ 0 * σ 1 * σ 0), ?_⟩
  have h0 := delta_conj_σ0
  have h1 := delta_conj_σ1
  set D : BraidGroup 2 := σ 0 * σ 1 * σ 0
  have h2 : D * (σ 0 ^ n)⁻¹ * D⁻¹ = (σ 1 ^ n)⁻¹ := by rw [← h0, conj_pow]; group
  calc σ 0 * D * ((σ 0 ^ n)⁻¹ * σ 1) * (σ 0 * D)⁻¹
      = σ 0 * (D * (σ 0 ^ n)⁻¹ * D⁻¹) * (D * σ 1 * D⁻¹) * (σ 0)⁻¹ := by group
    _ = σ 0 ^ 1 * (σ 1)⁻¹ ^ n := by rw [h2, h1, inv_pow]; group

/-- **The muon holds exactly one `V`, and so does its mirror word.** -/
theorem muon_one_V :
    HoldsV (toBraid muonWord) 1 ∧ HoldsV (toBraid (crossingReversal muonWord)) 1 := by
  constructor
  · refine holds_one (a := 4) (b := 1) (by norm_num) le_rfl ?_ (Or.inl rfl)
    rw [muon_turns.1, turn, ← pow_mul, pow_one]
  · refine holds_one (a := 1) (b := 4) le_rfl (by norm_num) ?_ (Or.inl rfl)
    rw [muon_turns.2.2.1, turn, ← pow_mul]; exact mirror_block 4

/-- **The tau holds exactly one `V`, and so does its mirror word.** -/
theorem tau_one_V :
    HoldsV (toBraid tauWord) 1 ∧ HoldsV (toBraid (crossingReversal tauWord)) 1 := by
  constructor
  · refine holds_one (a := 6) (b := 1) (by norm_num) le_rfl ?_ (Or.inr rfl)
    rw [tau_turns.1, turn, ← pow_mul, pow_one]
  · refine holds_one (a := 1) (b := 6) le_rfl (by norm_num) ?_ (Or.inr rfl)
    rw [tau_turns.2.2.1, turn, ← pow_mul]; exact mirror_block 6

/-- A braid of trace below 3 is conjugate to no block word, so it holds no `V`. -/
theorem no_V {g : BraidGroup 2} (ht : tr g < 3) (l : List (ℕ × ℕ)) (h : BraidGroup 2)
    (hl : Full l) (hne : l ≠ []) (hc : IsConj g h) :
    ρ h ≠ blocks l := by
  intro hi
  have := trace_blocks hl hne
  rw [← hi] at this
  rw [tr_conj hc, tr] at ht
  omega

theorem tr_run (k : ℕ) : tr (σ 0 ^ k) = 2 ∧ tr ((σ 0 ^ k)⁻¹) = 2 := by
  constructor
  · rw [tr, image_run]; simp [trace]
  · rw [tr, image_run_inv]; simp [trace]

theorem tr_electron :
    tr (toBraid electronWord) = 0 ∧ tr (toBraid (crossingReversal electronWord)) = 0 := by
  have h : ∀ v : ℤ × ℤ, ρ (σ 0 * σ 1 * σ 0) v = (v.2, -v.1) := by
    rintro ⟨x, y⟩
    simp only [map_mul, ρ_σ, gen, z2Aut_mul_apply, shearL_apply, shearR_apply, Prod.mk.injEq]
    constructor <;> ring
  have h' : ∀ v : ℤ × ℤ, ρ (σ 0 * σ 1 * σ 0)⁻¹ v = (-v.2, v.1) := by
    intro v
    apply (z2Apply (ρ (σ 0 * σ 1 * σ 0))).injective
    change (ρ (σ 0 * σ 1 * σ 0) * ρ (σ 0 * σ 1 * σ 0)⁻¹) v = ρ (σ 0 * σ 1 * σ 0) (-v.2, v.1)
    rw [← map_mul, mul_inv_cancel, map_one, h]; simp
  have e1 : toBraid electronWord = σ 0 * σ 1 * σ 0 := by
    simp [toBraid, electronWord, letter, mul_assoc]
  have e2 : toBraid (crossingReversal electronWord) = (σ 0 * σ 1 * σ 0)⁻¹ := by
    simp [toBraid, electronWord, letter, flipSign, mul_assoc]
  constructor
  · rw [e1, tr, trace, h, h]; simp
  · rw [e2, tr, trace, h', h']; simp

/-- **A run `σ₀^k` holds no `V`, and neither does its mirror**, for every `k`. The words of the
mesons, `W`, `Z` and Higgs carrier become these runs when a third strand is added. -/
theorem run_no_V (k : ℕ) (l : List (ℕ × ℕ)) (h : BraidGroup 2) (hl : Full l) (hne : l ≠ []) :
    (IsConj (σ 0 ^ k) h → ρ h ≠ blocks l) ∧
    (IsConj (σ 0 ^ k)⁻¹ h → ρ h ≠ blocks l) :=
  ⟨no_V (by rw [(tr_run k).1]; norm_num) l h hl hne,
    no_V (by rw [(tr_run k).2]; norm_num) l h hl hne⟩

/-- **The electron and its mirror word hold no `V`.** -/
theorem electron_no_V (l : List (ℕ × ℕ)) (h : BraidGroup 2) (hl : Full l) (hne : l ≠ []) :
    (IsConj (toBraid electronWord) h → ρ h ≠ blocks l) ∧
    (IsConj (toBraid (crossingReversal electronWord)) h →
      ρ h ≠ blocks l) :=
  ⟨no_V (by rw [tr_electron.1]; norm_num) l h hl hne,
    no_V (by rw [tr_electron.2]; norm_num) l h hl hne⟩

/-- **Adding `σ₁⁻¹` puts one `V` into the `W` and `Z` words** and gives the muon and the tau; the
words themselves hold none. -/
theorem stabilise_adds_V :
    muonWord = stabilise wBosonWord ∧ HoldsV (toBraid (stabilise wBosonWord)) 1 ∧
    tauWord = stabilise zBosonWord ∧ HoldsV (toBraid (stabilise zBosonWord)) 1 :=
  ⟨rfl, muon_one_V.1, rfl, tau_one_V.1⟩

/-! ## The antimuon and the antitau -/

/-- **Antimuon** (`def:antimuon`): the muon word turned by half a turn, `σ₀⁻¹σ₁⁴`. Its strands are
dual strands, as `antiparticleDual` says. -/
def antimuonWord : BraidWord 3 := halfTurn muonWord

/-- **Antitau** (`def:antitau`): the tau word turned by half a turn, `σ₀⁻¹σ₁⁶`. -/
def antitauWord : BraidWord 3 := halfTurn tauWord

/-- The antimuon and the antitau have the writhes `3` and `5` and the linking numbers `2` and `3` of
the muon and the tau, and their mirror words the opposite ones (`linkingSum` is twice the linking
number). -/
theorem antilepton_readouts :
    (BraidWord.writhe antimuonWord = 3 ∧ linkingSum antimuonWord = 4 ∧
      BraidWord.writhe antitauWord = 5 ∧ linkingSum antitauWord = 6) ∧
    (BraidWord.writhe (crossingReversal muonWord) = -3 ∧
      linkingSum (crossingReversal muonWord) = -4 ∧
      BraidWord.writhe (crossingReversal tauWord) = -5 ∧
      linkingSum (crossingReversal tauWord) = -6) := by decide

/-- `σ₀^n σ₁⁻¹` is conjugate to its half turn `σ₀⁻¹σ₁^n`: the half twist exchanges `σ₀` and `σ₁`, and
conjugation by `σ₀⁻¹` moves the last letter to the front. -/
theorem dual_conj (n : ℕ) :
    IsConj (σ 0 ^ n * (σ 1)⁻¹ : BraidGroup 2) ((σ 0)⁻¹ * σ 1 ^ n) := by
  rw [isConj_iff]
  refine ⟨(σ 0)⁻¹ * (σ 0 * σ 1 * σ 0), ?_⟩
  have h0 := delta_conj_σ0
  have h1 := delta_conj_σ1
  set D : BraidGroup 2 := σ 0 * σ 1 * σ 0
  have h2 : D * σ 0 ^ n * D⁻¹ = σ 1 ^ n := by rw [← h0, conj_pow]
  calc (σ 0)⁻¹ * D * (σ 0 ^ n * (σ 1)⁻¹) * ((σ 0)⁻¹ * D)⁻¹
      = (σ 0)⁻¹ * (D * σ 0 ^ n * D⁻¹) * (D * σ 1 * D⁻¹)⁻¹ * σ 0 := by group
    _ = (σ 0)⁻¹ * σ 1 ^ n := by rw [h2, h1]; group

/-- The antimuon word read as a braid, and its conjugacy to the muon. -/
theorem antimuon_conj :
    toBraid antimuonWord = (σ 0)⁻¹ * σ 1 ^ 4 ∧ IsConj (toBraid muonWord) (toBraid antimuonWord) := by
  have h : toBraid antimuonWord = (σ 0)⁻¹ * σ 1 ^ 4 := by
    simp [toBraid, antimuonWord, halfTurn, flipGen, muonWord, letter, pow_succ, mul_assoc]
  refine ⟨h, ?_⟩
  rw [h, muon_turns.1, turn, ← pow_mul]; exact dual_conj 4

/-- The antitau word read as a braid, and its conjugacy to the tau. -/
theorem antitau_conj :
    toBraid antitauWord = (σ 0)⁻¹ * σ 1 ^ 6 ∧ IsConj (toBraid tauWord) (toBraid antitauWord) := by
  have h : toBraid antitauWord = (σ 0)⁻¹ * σ 1 ^ 6 := by
    simp [toBraid, antitauWord, halfTurn, flipGen, tauWord, letter, pow_succ, mul_assoc]
  refine ⟨h, ?_⟩
  rw [h, tau_turns.1, turn, ← pow_mul]; exact dual_conj 6

/-- The number of letters `V` depends only on the conjugacy class. -/
theorem HoldsV.of_conj {g g' : BraidGroup 2} {n : ℕ} (h : HoldsV g n) (hc : IsConj g g') :
    HoldsV g' n := by
  obtain ⟨⟨l, k, hl, hn, hk, hi⟩, h2⟩ := h
  exact ⟨⟨l, k, hl, hn, hc.symm.trans hk, hi⟩, fun l k hl hk hi => h2 l k hl (hc.trans hk) hi⟩

/-! ## The four statements of the paper -/

/-- **The turns of the particle words** (`prop:particle-word-turns`).
Items 1 and 2: on two strands the pion, `W`, `Z` and Higgs words are 1, 2, 3 and 4 turns, their
mirrors the inverse turns, and two neutrino words are one turn. Item 3: the muon and the tau are 2
and 3 turns followed by `σ₁⁻¹`, their mirror words the inverse turns followed by `σ₁`. Item 4: two
electron words are one full twist of three strands. Item 5: `k` turns multiply an eigenvector of the
crossing for `q` by `q^{2k}` and one for `-q⁻¹` by `q^{-2k}`, and inverse turns do the inverse. -/
theorem particle_turns {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {q qi : R}
    (hq : qi * q = 1) {g gi t s : A} (hg : gi * g = 1) (ht : g * t = q • t)
    (hs : g * s = (-qi) • s) :
    (toBraid pionPlusWord = (σ 0 : BraidGroup 1) ^ 2 ∧
      toBraid wBosonWord = ((σ 0 : BraidGroup 1) ^ 2) ^ 2 ∧
      toBraid zBosonWord = ((σ 0 : BraidGroup 1) ^ 2) ^ 3 ∧
      toBraid higgsBosonWord = ((σ 0 : BraidGroup 1) ^ 2) ^ 4 ∧
      toBraid neutrinoWord ^ 2 = (σ 0 : BraidGroup 1) ^ 2) ∧
    (toBraid (crossingReversal pionPlusWord) = ((σ 0 : BraidGroup 1) ^ 2)⁻¹ ∧
      toBraid (crossingReversal wBosonWord) = (((σ 0 : BraidGroup 1) ^ 2) ^ 2)⁻¹ ∧
      toBraid (crossingReversal zBosonWord) = (((σ 0 : BraidGroup 1) ^ 2) ^ 3)⁻¹ ∧
      toBraid (crossingReversal higgsBosonWord) = (((σ 0 : BraidGroup 1) ^ 2) ^ 4)⁻¹) ∧
    (toBraid muonWord = turn ^ 2 * (σ 1)⁻¹ ∧ toBraid (crossingReversal muonWord) = (turn ^ 2)⁻¹ * σ 1 ∧
      toBraid tauWord = turn ^ 3 * (σ 1)⁻¹ ∧
      toBraid (crossingReversal tauWord) = (turn ^ 3)⁻¹ * σ 1) ∧
    (toBraid electronWord ^ 2 = fullTwist ∧ toBraid positronWord ^ 2 = fullTwist⁻¹) ∧
    ∀ k : ℕ, (g ^ 2) ^ k * t = q ^ (2 * k) • t ∧ (g ^ 2) ^ k * s = qi ^ (2 * k) • s ∧
      (gi ^ 2) ^ k * t = qi ^ (2 * k) • t ∧ (gi ^ 2) ^ k * s = q ^ (2 * k) • s := by
  refine ⟨⟨?_, (boson_turns 2).1, (boson_turns 3).1, (boson_turns 4).1, ?_⟩,
    ⟨?_, (boson_turns 2).2, (boson_turns 3).2, (boson_turns 4).2⟩,
    ⟨muon_turns.1, muon_turns.2.2.1, tau_turns.1, tau_turns.2.2.1⟩, electron_sq, fun k => ?_⟩
  · have := (boson_turns 1).1; rwa [pow_one] at this
  · simp [toBraid, neutrinoWord, torusWord2, letter]
  · have := (boson_turns 1).2; rwa [pow_one] at this
  · refine ⟨turn_scalar ht k, turn_scalar_singlet hs k, turn_scalar_mirror ht hg hq k, ?_⟩
    have h := turn_scalar_mirror (c' := -q) hs hg (by rw [neg_mul_neg, mul_comm, hq]) k
    have e : (-q) ^ (2 * k) = q ^ (2 * k) := by rw [pow_mul, neg_sq, ← pow_mul]
    rwa [e] at h

/-- `g` **holds no letter `V`**: no conjugate of `g` has a non-empty product of full blocks as its
image. -/
def HoldsNoV (g : BraidGroup 2) : Prop :=
  ∀ (l : List (ℕ × ℕ)) (h : BraidGroup 2), Full l → l ≠ [] → IsConj g h →
    ρ h ≠ blocks l

/-- **The letters `V` of the particle words** (`prop:particle-word-vertex-letters`).
Item 1: runs `σ₀^k` and their inverses hold none. Item 2: neither do the electron and its mirror word.
Item 3: the muon and the tau, which are the runs `σ₀⁴` and `σ₀⁶` followed by `σ₁⁻¹`, their
antiparticles and their mirror words hold exactly one. Item 4: full twists change the trace only by a sign. -/
theorem particle_letters :
    (∀ k : ℕ, HoldsNoV (σ 0 ^ k) ∧ HoldsNoV (σ 0 ^ k)⁻¹) ∧
    (HoldsNoV (toBraid electronWord) ∧ HoldsNoV (toBraid positronWord)) ∧
    (toBraid muonWord = σ 0 ^ 4 * (σ 1)⁻¹ ∧ toBraid tauWord = σ 0 ^ 6 * (σ 1)⁻¹ ∧
      HoldsV (toBraid muonWord) 1 ∧ HoldsV (toBraid antimuonWord) 1 ∧
      HoldsV (toBraid (crossingReversal muonWord)) 1 ∧
      HoldsV (toBraid tauWord) 1 ∧ HoldsV (toBraid antitauWord) 1 ∧
      HoldsV (toBraid (crossingReversal tauWord)) 1) ∧
    ∀ (g : BraidGroup 2) (k : ℕ), tr (g * fullTwist ^ k) = (-1) ^ k * tr g :=
  ⟨fun k => ⟨fun l h hl hne => (run_no_V k l h hl hne).1, fun l h hl hne => (run_no_V k l h hl hne).2⟩,
    ⟨fun l h hl hne => (electron_no_V l h hl hne).1, fun l h hl hne => (electron_no_V l h hl hne).2⟩,
    ⟨by rw [muon_turns.1, turn, ← pow_mul], by rw [tau_turns.1, turn, ← pow_mul],
      muon_one_V.1, muon_one_V.1.of_conj antimuon_conj.2, muon_one_V.2,
      tau_one_V.1, tau_one_V.1.of_conj antitau_conj.2, tau_one_V.2⟩,
    turned_trace⟩

/-- **Which particle words are conjugate to their mirrors** (`prop:particle-word-mirrors`).
Item 1: no word of non-zero writhe is. Item 2: this covers the electron, muon, tau, neutrino, pion,
`W`, `Z` and Higgs words. Item 3: every power of `V` is, and the words `V²` and `V³` are those of the
Higgs mass mechanism and of the nucleon. -/
theorem particle_mirrors :
    (∀ (m : ℕ) (w : BraidWord (m + 1)), BraidWord.writhe w ≠ 0 →
      ¬ IsConj (toBraid w) (toBraid (crossingReversal w))) ∧
    (¬ IsConj (toBraid electronWord) (toBraid positronWord) ∧
      ¬ IsConj (toBraid muonWord) (toBraid (crossingReversal muonWord)) ∧
      ¬ IsConj (toBraid tauWord) (toBraid (crossingReversal tauWord)) ∧
      ¬ IsConj (toBraid neutrinoWord) (toBraid antineutrinoWord) ∧
      ¬ IsConj (toBraid pionPlusWord) (toBraid (crossingReversal pionPlusWord)) ∧
      ¬ IsConj (toBraid wBosonWord) (toBraid (crossingReversal wBosonWord)) ∧
      ¬ IsConj (toBraid zBosonWord) (toBraid (crossingReversal zBosonWord)) ∧
      ¬ IsConj (toBraid higgsBosonWord) (toBraid (crossingReversal higgsBosonWord))) ∧
    (∀ n : ℕ, IsConj (V ^ n) (Vbar ^ n)) ∧
    (toBraid higgsFieldWord = V ^ 2 ∧ toBraid (crossingReversal higgsFieldWord) = Vbar ^ 2 ∧
      toBraid borromeanBraidWord3 = V ^ 3 ∧
      toBraid (crossingReversal borromeanBraidWord3) = Vbar ^ 3) := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7⟩ := particles_not_conj_mirror
  refine ⟨fun m w h => not_conj_mirror w h,
    ⟨h1, h2, h3, not_conj_mirror neutrinoWord (by decide), h4, h5, h6, h7⟩, V_pow_conj_mirror,
    ?_, ?_, ?_, ?_⟩ <;>
    simp [toBraid, higgsFieldWord, borromeanBraidWord3, letter, flipSign, V, Vbar, pow_succ,
      mul_assoc]

/-- **The antiparticle has the braid class of the particle** (`prop:particle-word-duals`).
Item 1: every antiparticle keeps the writhe of its particle. Item 2: on two strands a word is its own
half turn. Item 3: the half turn of the electron word is the same braid. Item 4: the antimuon
`σ₀⁻¹σ₁⁴` and the antitau `σ₀⁻¹σ₁⁶` are conjugate to the muon and the tau. Item 5: the half turns of
the words `V²` and `V³` are their mirror words, which are conjugate to them. -/
theorem particle_duals :
    (∀ (n : ℕ) (x : WeightedWord n),
      BraidWord.writhe (antiparticleDual x).word = BraidWord.writhe x.word) ∧
    (∀ (k : ℕ) (b : Bool), halfTurn (torusWord2 k b) = torusWord2 k b) ∧
    toBraid (halfTurn electronWord) = toBraid electronWord ∧
    (toBraid antimuonWord = (σ 0)⁻¹ * σ 1 ^ 4 ∧ IsConj (toBraid muonWord) (toBraid antimuonWord) ∧
      toBraid antitauWord = (σ 0)⁻¹ * σ 1 ^ 6 ∧ IsConj (toBraid tauWord) (toBraid antitauWord)) ∧
    (halfTurn higgsFieldWord = crossingReversal higgsFieldWord ∧
      IsConj (toBraid higgsFieldWord) (toBraid (halfTurn higgsFieldWord)) ∧
      halfTurn borromeanBraidWord3 = crossingReversal borromeanBraidWord3 ∧
      IsConj (toBraid borromeanBraidWord3) (toBraid (halfTurn borromeanBraidWord3))) := by
  obtain ⟨_, _, _, hH, hH', hB, hB'⟩ := particle_mirrors
  have eH : halfTurn higgsFieldWord = crossingReversal higgsFieldWord := by decide
  have eB : halfTurn borromeanBraidWord3 = crossingReversal borromeanBraidWord3 := by decide
  refine ⟨fun n x => writhe_antiparticleDual x, fun k b => ?_, ?_,
    ⟨antimuon_conj.1, antimuon_conj.2, antitau_conj.1, antitau_conj.2⟩, eH, ?_, eB, ?_⟩
  · simp [halfTurn, torusWord2, flipGen]
  · have r := braid_rel
    have e1 : toBraid electronWord = σ 0 * σ 1 * σ 0 := by
      simp [toBraid, electronWord, letter, mul_assoc]
    have e2 : toBraid (halfTurn electronWord) = σ 1 * σ 0 * σ 1 := by
      simp [toBraid, halfTurn, flipGen, electronWord, letter, mul_assoc]
    rw [e1, e2, r]
  · rw [eH, hH, hH']; exact V_pow_conj_mirror 2
  · rw [eB, hB, hB']; exact V_pow_conj_mirror 3

end QOU.StandardModel.Particles.SectorTwists

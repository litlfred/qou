import QOU.StandardModel.Particles.Words
import QOU.MassTheory.BorromeanWordForcing

/-!
# Particle and antiparticle words in the braid group: turns, letters `V`, and mirrors

The particle words of `QOU.StandardModel.Particles.Words` are lists of crossings. Here they are read
in the braid group (`toBraid`), and three things are proved about each of them.

* **The mirror.** `not_conj_mirror`: a word of non-zero writhe is not conjugate to its antiparticle
  word. This covers the muon, tau, electron, neutrino, `W`, `Z`, Higgs carrier and charged pion words.
  `V_pow_conj_mirror`: every power of the photon letter `V = σ₀σ₁⁻¹` is conjugate to its mirror.
* **The turns.** `turn = σ₀²` is the full twist of two strands. The boson words are its powers and the
  muon and tau words are its powers followed by one `σ₁⁻¹` (`muon_turns`, `tau_turns`); the
  antiparticle makes the inverse turns. `electron_sq`: two electron words are one full twist of three
  strands. `turned_trace`: full twists change the trace in `SL(2, ℤ)` only by a sign.
* **The letters `V`.** Write `R` and `L` for the images of `σ₀` and `σ₁⁻¹`. A positive word is a list
  of blocks `R^a L^b` with `a, b ≥ 1`, and each block holds one `V`, where `R` changes to `L`.
  `one_block_of_trace`: a block word of trace 6 or 8 has exactly one block. So the muon and the tau
  hold one `V` each (`muon_one_V`, `tau_one_V`), as do their antiparticles, and a run `σ₀^k` and the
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

/-- **A word of non-zero writhe is not conjugate to its mirror word**, so as a braid the antiparticle
differs from the particle. -/
theorem not_conj_mirror {m : ℕ} (w : BraidWord (m + 1)) (h : BraidWord.writhe w ≠ 0) :
    ¬ IsConj (toBraid w) (toBraid (crossingReversal w)) := by
  intro hc
  have h1 := (exponentSum m).map_isConj hc
  rw [isConj_iff_eq, exponentSum_toBraid, exponentSum_toBraid, writhe_crossingReversal] at h1
  have h2 := congrArg Multiplicative.toAdd h1
  simp only [toAdd_ofAdd] at h2
  omega

/-- The words with non-zero writhe, each against its antiparticle word. -/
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

/-- **The muon is two turns and one `σ₁⁻¹`**, which is also `σ₀³V`. The antimuon makes the inverse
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

/-- **Two electron words are one full twist of three strands**, and two positron words one inverse
full twist. -/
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

/-- The mirror undoes the turns: on the same vector the antiparticle's scalar is the inverse one. -/
theorem turn_scalar_mirror {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {g g' x : A} {c c' : R}
    (h : g * x = c • x) (hg : g' * g = 1) (hc : c' * c = 1) (k : ℕ) :
    (g' ^ 2) ^ k * x = c' ^ (2 * k) • x := by
  refine turn_scalar ?_ k
  calc g' * x = c' • (g' * (c • x)) := by rw [mul_smul_comm, smul_smul, hc, one_smul]
    _ = c' • x := by rw [← h, ← mul_assoc, hg, one_mul]

/-! ## The image in `SL(2, ℤ)` and the letters `V` -/

/-- The trace of a braid of three strands in `SL(2, ℤ)`. -/
def tr (g : BraidGroup 2) : ℤ := (burauNeg g : Matrix (Fin 2) (Fin 2) ℤ).trace

theorem tr_conj {g h : BraidGroup 2} (hc : IsConj g h) : tr g = tr h := by
  obtain ⟨c, rfl⟩ := isConj_iff.mp hc
  simp only [tr, map_mul, Matrix.SpecialLinearGroup.coe_mul]
  rw [Matrix.trace_mul_comm, ← Matrix.mul_assoc, ← Matrix.SpecialLinearGroup.coe_mul, ← map_mul]
  simp

theorem image_fullTwist :
    (burauNeg fullTwist : Matrix (Fin 2) (Fin 2) ℤ) = -1 := by
  have h : (burauNeg (σ 0 * σ 1) : Matrix (Fin 2) (Fin 2) ℤ) = !![0, 1; -1, 1] := by
    simp [burauNeg_σ, burauGen]
  rw [fullTwist, map_pow, Matrix.SpecialLinearGroup.coe_pow, h]
  ext i j; fin_cases i <;> fin_cases j <;> simp [pow_succ]

/-- **Full twists change the trace only by a sign**, so they neither make nor remove a letter `V`. -/
theorem turned_trace (g : BraidGroup 2) (k : ℕ) : tr (g * fullTwist ^ k) = (-1) ^ k * tr g := by
  rw [tr, map_mul, Matrix.SpecialLinearGroup.coe_mul, map_pow, Matrix.SpecialLinearGroup.coe_pow,
    image_fullTwist, tr]
  rcases Nat.even_or_odd k with h | h <;> simp [h.neg_one_pow]

/-- The image of the block `σ₀^a σ₁^{-b}`, that is `R^a L^b`. -/
def block (p : ℕ × ℕ) : Matrix (Fin 2) (Fin 2) ℤ := !![1 + p.1 * p.2, p.1; p.2, 1]

/-- The product of a list of blocks. -/
def blocks (l : List (ℕ × ℕ)) : Matrix (Fin 2) (Fin 2) ℤ := (l.map block).prod

theorem image_run (n : ℕ) :
    (burauNeg (σ 0 ^ n) : Matrix (Fin 2) (Fin 2) ℤ) = !![1, (n : ℤ); 0, 1] := by
  induction n with
  | zero => simp [Matrix.one_fin_two]
  | succ n ih =>
    rw [pow_succ, map_mul, Matrix.SpecialLinearGroup.coe_mul, ih, burauNeg_σ]
    simp [burauGen]; ring

theorem image_run' (n : ℕ) :
    (burauNeg ((σ 1)⁻¹ ^ n) : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 0; (n : ℤ), 1] := by
  induction n with
  | zero => simp [Matrix.one_fin_two]
  | succ n ih =>
    rw [pow_succ, map_mul, Matrix.SpecialLinearGroup.coe_mul, ih, map_inv, burauNeg_σ]
    simp [burauGen, Matrix.adjugate_fin_two]

theorem image_block (a b : ℕ) :
    (burauNeg (σ 0 ^ a * (σ 1)⁻¹ ^ b) : Matrix (Fin 2) (Fin 2) ℤ) = block (a, b) := by
  rw [map_mul, Matrix.SpecialLinearGroup.coe_mul, image_run, image_run']
  simp [block]

/-- Every block has both runs non-empty. -/
def Full (l : List (ℕ × ℕ)) : Prop := ∀ p ∈ l, 1 ≤ p.1 ∧ 1 ≤ p.2

/-- Entrywise lower bound for a product of blocks. -/
def Above (M : Matrix (Fin 2) (Fin 2) ℤ) (a b c d : ℤ) : Prop :=
  a ≤ M 0 0 ∧ b ≤ M 0 1 ∧ c ≤ M 1 0 ∧ d ≤ M 1 1

theorem above_mul {p : ℕ × ℕ} (hp : 1 ≤ p.1 ∧ 1 ≤ p.2) {M : Matrix (Fin 2) (Fin 2) ℤ}
    {a b c d : ℤ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d) (h : Above M a b c d) :
    Above (block p * M) (2 * a + c) (2 * b + d) (a + c) (b + d) := by
  obtain ⟨h0, h1, h2, h3⟩ := h
  have h4 : (1 : ℤ) ≤ p.1 := by exact_mod_cast hp.1
  have h5 : (1 : ℤ) ≤ p.2 := by exact_mod_cast hp.2
  have h6 : (1 : ℤ) ≤ p.1 * p.2 := by nlinarith
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp only [block, Matrix.mul_apply, Fin.sum_univ_two, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val', Matrix.cons_val_fin_one] <;>
    nlinarith

theorem above_one {l : List (ℕ × ℕ)} (hl : Full l) (h : l ≠ []) : Above (blocks l) 2 1 1 1 := by
  induction l with
  | nil => exact absurd rfl h
  | cons p l ih =>
    have hp := hl p (by simp)
    have hl' : Full l := fun x hx => hl x (by simp [hx])
    have e : blocks (p :: l) = block p * blocks l := by simp [blocks]
    rw [e]
    rcases eq_or_ne l [] with rfl | hne
    · have := above_mul hp (M := 1) (a := 1) (b := 0) (c := 0) (d := 1)
        (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by simp [Above])
      simpa [blocks] using this
    · have := above_mul hp (by norm_num) (by norm_num) (by norm_num) (by norm_num) (ih hl' hne)
      obtain ⟨h0, h1, h2, h3⟩ := this
      exact ⟨by linarith, by linarith, by linarith, by linarith⟩

theorem trace_one_block (a b : ℕ) : (blocks [(a, b)]).trace = 2 + a * b := by
  simp [blocks, block, Matrix.trace_fin_two]; ring

theorem trace_two_blocks (a b c d : ℕ) :
    (blocks [(a, b), (c, d)]).trace = 2 + (a + c) * (b + d) + a * b * c * d := by
  simp [blocks, block, Matrix.trace_fin_two]; ring

/-- Three blocks or more have trace at least 18, the trace of `V³`. -/
theorem trace_three_blocks {l : List (ℕ × ℕ)} (hl : Full l) (h : 3 ≤ l.length) :
    18 ≤ (blocks l).trace := by
  match l, h with
  | p :: r :: s :: l, _ =>
    have h1 : Above (blocks (s :: l)) 2 1 1 1 :=
      above_one (fun x hx => hl x (by simp at hx ⊢; tauto)) (by simp)
    have h2 := above_mul (hl r (by simp)) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1
    have h3 := above_mul (hl p (by simp)) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h2
    have e : blocks (p :: r :: s :: l) = block p * (block r * blocks (s :: l)) := by simp [blocks]
    rw [e, Matrix.trace_fin_two]
    linarith [h3.1, h3.2.2.2]

/-- Any list of at least one full block has trace at least 3, the trace of `V`. -/
theorem trace_blocks {l : List (ℕ × ℕ)} (hl : Full l) (h : l ≠ []) : 3 ≤ (blocks l).trace := by
  have := above_one hl h
  rw [Matrix.trace_fin_two]; linarith [this.1, this.2.2.2]

/-- **A block word of trace 6 or 8 has exactly one block.** Two blocks have trace 7 or at least 10,
three or more at least 18. -/
theorem one_block_of_trace {l : List (ℕ × ℕ)} (hl : Full l)
    (h : (blocks l).trace = 6 ∨ (blocks l).trace = 8) : l.length = 1 := by
  match l with
  | [] => simp [blocks] at h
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
    (burauNeg h : Matrix (Fin 2) (Fin 2) ℤ) = blocks l) ∧
  ∀ (l : List (ℕ × ℕ)) (h : BraidGroup 2), Full l → IsConj g h →
    (burauNeg h : Matrix (Fin 2) (Fin 2) ℤ) = blocks l → l.length = n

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

/-- **The muon holds exactly one `V`, and so does the antimuon.** -/
theorem muon_one_V :
    HoldsV (toBraid muonWord) 1 ∧ HoldsV (toBraid (crossingReversal muonWord)) 1 := by
  constructor
  · refine holds_one (a := 4) (b := 1) (by norm_num) le_rfl ?_ (Or.inl rfl)
    rw [muon_turns.1, turn, ← pow_mul, pow_one]
  · refine holds_one (a := 1) (b := 4) le_rfl (by norm_num) ?_ (Or.inl rfl)
    rw [muon_turns.2.2.1, turn, ← pow_mul]; exact mirror_block 4

/-- **The tau holds exactly one `V`, and so does the antitau.** -/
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
    (burauNeg h : Matrix (Fin 2) (Fin 2) ℤ) ≠ blocks l := by
  intro hi
  have := trace_blocks hl hne
  rw [← hi] at this
  rw [tr_conj hc, tr] at ht
  omega

theorem tr_run (k : ℕ) : tr (σ 0 ^ k) = 2 ∧ tr ((σ 0 ^ k)⁻¹) = 2 := by
  constructor
  · rw [tr, image_run]; simp [Matrix.trace_fin_two]
  · rw [tr, map_inv, Matrix.SpecialLinearGroup.coe_inv, image_run]
    simp [Matrix.trace_fin_two, Matrix.adjugate_fin_two]

theorem tr_electron :
    tr (toBraid electronWord) = 0 ∧ tr (toBraid (crossingReversal electronWord)) = 0 := by
  constructor <;>
    simp [tr, toBraid, electronWord, letter, flipSign, burauNeg_σ, burauGen,
      Matrix.trace_fin_two, Matrix.adjugate_fin_two]

/-- **A run `σ₀^k` holds no `V`, and neither does its mirror**, for every `k`. The words of the
mesons, `W`, `Z` and Higgs carrier become these runs when a third strand is added. -/
theorem run_no_V (k : ℕ) (l : List (ℕ × ℕ)) (h : BraidGroup 2) (hl : Full l) (hne : l ≠ []) :
    (IsConj (σ 0 ^ k) h → (burauNeg h : Matrix (Fin 2) (Fin 2) ℤ) ≠ blocks l) ∧
    (IsConj (σ 0 ^ k)⁻¹ h → (burauNeg h : Matrix (Fin 2) (Fin 2) ℤ) ≠ blocks l) :=
  ⟨no_V (by rw [(tr_run k).1]; norm_num) l h hl hne,
    no_V (by rw [(tr_run k).2]; norm_num) l h hl hne⟩

/-- **The electron and the positron hold no `V`.** -/
theorem electron_no_V (l : List (ℕ × ℕ)) (h : BraidGroup 2) (hl : Full l) (hne : l ≠ []) :
    (IsConj (toBraid electronWord) h → (burauNeg h : Matrix (Fin 2) (Fin 2) ℤ) ≠ blocks l) ∧
    (IsConj (toBraid (crossingReversal electronWord)) h →
      (burauNeg h : Matrix (Fin 2) (Fin 2) ℤ) ≠ blocks l) :=
  ⟨no_V (by rw [tr_electron.1]; norm_num) l h hl hne,
    no_V (by rw [tr_electron.2]; norm_num) l h hl hne⟩

/-- **Adding `σ₁⁻¹` puts one `V` into the `W` and `Z` words** and gives the muon and the tau; the
words themselves hold none. -/
theorem stabilise_adds_V :
    muonWord = stabilise wBosonWord ∧ HoldsV (toBraid (stabilise wBosonWord)) 1 ∧
    tauWord = stabilise zBosonWord ∧ HoldsV (toBraid (stabilise zBosonWord)) 1 :=
  ⟨rfl, muon_one_V.1, rfl, tau_one_V.1⟩

/-! ## The antimuon and the antitau -/

/-- **Antimuon** (`def:antimuon`): the mirror word `σ₀⁻⁴σ₁` of the muon. -/
def antimuonWord : BraidWord 3 := crossingReversal muonWord

/-- **Antitau** (`def:antitau`): the mirror word `σ₀⁻⁶σ₁` of the tau. -/
def antitauWord : BraidWord 3 := crossingReversal tauWord

/-- The antimuon and the antitau have the opposite writhes of the muon and the tau, `-3` and `-5`,
and their closures have linking numbers `-2` and `-3` (`linkingSum` is twice the linking number). -/
theorem antilepton_readouts :
    BraidWord.writhe antimuonWord = -3 ∧ linkingSum antimuonWord = -4 ∧
    BraidWord.writhe antitauWord = -5 ∧ linkingSum antitauWord = -6 := by decide

/-! ## The three statements of the paper -/

/-- **The turns of the particle words** (`prop:particle-word-turns`).
Items 1 and 2: on two strands the pion, `W`, `Z` and Higgs words are 1, 2, 3 and 4 turns, their
mirrors the inverse turns, and two neutrino words are one turn. Item 3: the muon and the tau are 2
and 3 turns followed by `σ₁⁻¹`, their mirrors the inverse turns followed by `σ₁`. Item 4: two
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
    (toBraid muonWord = turn ^ 2 * (σ 1)⁻¹ ∧ toBraid antimuonWord = (turn ^ 2)⁻¹ * σ 1 ∧
      toBraid tauWord = turn ^ 3 * (σ 1)⁻¹ ∧ toBraid antitauWord = (turn ^ 3)⁻¹ * σ 1) ∧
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
    (burauNeg h : Matrix (Fin 2) (Fin 2) ℤ) ≠ blocks l

/-- **The letters `V` of the particle words** (`prop:particle-word-vertex-letters`).
Item 1: runs `σ₀^k` and their inverses hold none. Item 2: neither do the electron and the positron.
Item 3: the muon and the tau, which are the runs `σ₀⁴` and `σ₀⁶` followed by `σ₁⁻¹`, and their
antiparticles hold exactly one. Item 4: full twists change the trace only by a sign. -/
theorem particle_letters :
    (∀ k : ℕ, HoldsNoV (σ 0 ^ k) ∧ HoldsNoV (σ 0 ^ k)⁻¹) ∧
    (HoldsNoV (toBraid electronWord) ∧ HoldsNoV (toBraid positronWord)) ∧
    (toBraid muonWord = σ 0 ^ 4 * (σ 1)⁻¹ ∧ toBraid tauWord = σ 0 ^ 6 * (σ 1)⁻¹ ∧
      HoldsV (toBraid muonWord) 1 ∧ HoldsV (toBraid antimuonWord) 1 ∧
      HoldsV (toBraid tauWord) 1 ∧ HoldsV (toBraid antitauWord) 1) ∧
    ∀ (g : BraidGroup 2) (k : ℕ), tr (g * fullTwist ^ k) = (-1) ^ k * tr g :=
  ⟨fun k => ⟨fun l h hl hne => (run_no_V k l h hl hne).1, fun l h hl hne => (run_no_V k l h hl hne).2⟩,
    ⟨fun l h hl hne => (electron_no_V l h hl hne).1, fun l h hl hne => (electron_no_V l h hl hne).2⟩,
    ⟨by rw [muon_turns.1, turn, ← pow_mul], by rw [tau_turns.1, turn, ← pow_mul],
      muon_one_V.1, muon_one_V.2, tau_one_V.1, tau_one_V.2⟩,
    turned_trace⟩

/-- **Which particle words are conjugate to their mirrors** (`prop:particle-word-mirrors`).
Item 1: no word of non-zero writhe is. Item 2: this covers the electron, muon, tau, neutrino, pion,
`W`, `Z` and Higgs words. Item 3: every power of `V` is, and the words `V²` and `V³` are those of the
Higgs mass mechanism and of the nucleon. -/
theorem particle_mirrors :
    (∀ (m : ℕ) (w : BraidWord (m + 1)), BraidWord.writhe w ≠ 0 →
      ¬ IsConj (toBraid w) (toBraid (crossingReversal w))) ∧
    (¬ IsConj (toBraid electronWord) (toBraid positronWord) ∧
      ¬ IsConj (toBraid muonWord) (toBraid antimuonWord) ∧
      ¬ IsConj (toBraid tauWord) (toBraid antitauWord) ∧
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

end QOU.StandardModel.Particles.SectorTwists

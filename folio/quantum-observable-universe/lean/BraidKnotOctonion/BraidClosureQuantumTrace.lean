import BraidKnotOctonion.EnhancedClosureValue
import BraidKnotOctonion.JimboGLEnd

/-!
# The closure of a braid is its quantum trace

Let `R` be a commutative ring, `q` a unit, `d ≥ 1`, and let `V = R^d` carry Jimbo's braiding `Ř`.
A braid on `n` strands acts on `V^{⊗ n}`, through the Hecke algebra `H_n(q)`.

* `glModel`: the vertex model of `V` on link diagrams. The crossings weigh the entries of `Ř` and
  `Ř⁻¹`, and a full turn weighs `K̃ = diag(q^{1-d}, q^{3-d}, …, q^{d-1})`.
* `glModel_braidClosure`: the state sum of the closure of a braid word is `Tr(K̃^{⊗ n} ρ(β))`, the
  quantum trace of the action.
* `quantumTrace_eq_markov`: `Tr(K̃^{⊗ n} ρ(x)) = [d]^n tr(x)` for every `x ∈ H_n(q)`, where `tr` is
  the Markov trace with `z = q^d / [d]`, whenever `[d]` is a unit.
* `braid_closure_is_quantum_trace`: the statement of the page.

-- Ref: [turaev1988] Turaev, "The Yang–Baxter equation and invariants of links", Invent. Math. 92
-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252.
-/

namespace BraidKnotOctonion.BraidClosureQuantumTrace

open PLDiagram QOU.SchurWeyl QOU.SchurWeyl.JimboGLEnd QOU.IwahoriHecke.TensorEmbedGLEnd
open QOU.SchurWeyl.QuantumGLEnd QOU.SchurWeyl.HeckeInclusion
open QOU.SchurWeyl.Hecke (σ)
open QOU.SchurWeyl.JonesPolynomialClosure (heckeLetter heckeWord)

variable {R : Type*} [CommRing R] {d : ℕ}

/-- The coefficient of `e_c` in `Ř e_a`, for pairs of labels `a` and `c`. -/
def glR (q qi : R) (c a : Fin d × Fin d) : R :=
  if a = c then (if a.1 = a.2 then q else if a.1 < a.2 then q - qi else 0)
  else if c = a.swap then 1 else 0

/-- The coefficient of `e_c` in `Ř⁻¹ e_a`, with `Ř⁻¹ = Ř - (q - q⁻¹)`. -/
def glRinv (q qi : R) (c a : Fin d × Fin d) : R :=
  glR q qi c a - if a = c then q - qi else 0

/-- **The vertex model of the vector representation.** -/
def glModel (d : ℕ) [NeZero d] (q : Rˣ) : Model R (Fin d) where
  X s uin uout oin oout :=
    if s then glR (q : R) (↑q⁻¹ : R) (oin, uin) (uout, oout)
    else glRinv (q : R) (↑q⁻¹ : R) (uin, oin) (oout, uout)
  K i := q ^ (2 * (i : ℤ) + 1 - d)
  base := 0

/-- The weighted trace with the balanced weight `K̃ = q^{1-d} K`. -/
noncomputable def quantumTrace (q : Rˣ) (n : ℕ) (f : Module.End R ((Fin n → Fin d) → R)) : R :=
  ((q ^ ((1 - (d : ℤ)) * n) : Rˣ) : R) * qtrE (q : R) n f

/-- The balanced weight `K̃ = diag(q^{1-d}, q^{3-d}, …, q^{d-1})`. -/
def balanced (d : ℕ) (q : Rˣ) (i : Fin d) : R := ((q ^ (2 * (i : ℤ) + 1 - d) : Rˣ) : R)

theorem balanced_eq (q : Rˣ) (i : Fin d) :
    balanced d q i = ((q ^ (1 - (d : ℤ)) : Rˣ) : R) * QOU.SchurWeyl.JimboGL.wt (q : R) i := by
  rw [balanced, QOU.SchurWeyl.JimboGL.wt, ← pow_mul, ← Units.val_pow_eq_pow_val, ← Units.val_mul,
    ← zpow_natCast, ← zpow_add]
  congr 2
  push_cast; ring

theorem prod_balanced (q : Rˣ) {n : ℕ} (a : Fin n → Fin d) :
    ∏ p, balanced d q (a p) =
      ((q ^ ((1 - (d : ℤ)) * n) : Rˣ) : R) * QOU.SchurWeyl.JimboGL.dWeight (q : R) a := by
  simp only [balanced_eq, Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin]
  rw [zpow_mul, zpow_natCast, Units.val_pow_eq_pow_val]
  rfl

/-- The weighted trace is the trace of `K̃^{⊗ n} f`. -/
theorem quantumTrace_eq_trace (q : Rˣ) (n : ℕ) (f : Module.End R ((Fin n → Fin d) → R)) :
    quantumTrace q n f = LinearMap.trace R _ (cartanE (balanced d q) * f) := by
  have h : (cartanE (balanced d q) : Module.End R ((Fin n → Fin d) → R)) =
      ((q ^ ((1 - (d : ℤ)) * n) : Rˣ) : R) • cartanE (QOU.SchurWeyl.JimboGL.wt (q : R)) := by
    apply ext_δ
    intro a
    rw [LinearMap.smul_apply, cartanE_δ, cartanE_δ, prod_balanced, mul_smul]
    rfl
  rw [h, smul_mul_assoc, map_smul, ← qtrE_eq_trace, quantumTrace, smul_eq_mul]

theorem glR_symm (q qi : R) (a c : Fin d × Fin d) : glR q qi c a = glR q qi a c := by
  unfold glR
  by_cases h : a = c
  · subst h; rfl
  · rw [if_neg h, if_neg (Ne.symm h)]
    have : c = a.swap ↔ a = c.swap := ⟨fun h => by rw [h, Prod.swap_swap], fun h => by
      rw [h, Prod.swap_swap]⟩
    simp only [this]

theorem rVal_entry (q qi : R) {ι : Type*} [DecidableEq ι] (u v : Fin d) (s s' a : ι) (A : Fin d × Fin d)
    (h1 : a = s ↔ A = (u, v)) (h2 : a = s' ↔ A = (v, u)) :
    rVal q qi u v s s' a = glR q qi A (u, v) := by
  have e1 : (δ s : ι → R) a = if A = (u, v) then 1 else 0 := by
    rw [δ, Pi.single_apply]; exact if_congr h1 rfl rfl
  have e2 : (δ s' : ι → R) a = if A = (v, u) then 1 else 0 := by
    rw [δ, Pi.single_apply]; exact if_congr h2 rfl rfl
  unfold rVal glR
  simp only [Prod.swap_prod_mk, eq_comm (a := (u, v)) (b := A)]
  rcases lt_trichotomy u v with h | h | h
  · rw [if_neg h.ne, if_pos h, Pi.add_apply, Pi.smul_apply, e1, e2, if_neg h.ne, if_pos h]
    by_cases hA : A = (u, v)
    · have : A ≠ (v, u) := fun e => h.ne (Prod.mk.inj (hA.symm.trans e)).1
      simp [if_pos hA, if_neg this]
    · simp [if_neg hA]
  · subst h
    rw [if_pos rfl, if_pos rfl, Pi.smul_apply, e1]
    by_cases hA : A = (u, u) <;> simp [hA]
  · rw [if_neg h.ne', if_neg h.not_gt, e2, if_neg h.ne', if_neg h.not_gt]
    by_cases hA : A = (u, v)
    · have : A ≠ (v, u) := fun e => h.ne' (Prod.mk.inj (hA.symm.trans e)).1
      rw [if_pos hA, if_neg this]
    · rw [if_neg hA]

/-- The entries of the braiding at two neighbouring sites. -/
theorem strandBraidE_entry (q qi : R) {m : ℕ} (i : Fin m) (a c : Fin (m + 1) → Fin d) :
    strandBraidE (d := d) q qi i (δ c) a =
      if ∀ p, p ≠ i.castSucc → p ≠ i.succ → a p = c p then
        glR q qi (a i.castSucc, a i.succ) (c i.castSucc, c i.succ) else 0 := by
  have hs : ∀ p, p ≠ i.castSucc → p ≠ i.succ → (c ∘ Equiv.swap i.castSucc i.succ) p = c p :=
    fun p h1 h2 => by simp [Equiv.swap_apply_of_ne_of_ne h1 h2]
  have key : ∀ b : Fin (m + 1) → Fin d, a = b ↔ (∀ p, p ≠ i.castSucc → p ≠ i.succ → a p = b p) ∧
      (a i.castSucc, a i.succ) = (b i.castSucc, b i.succ) := fun b => by
    refine ⟨fun h => h ▸ ⟨fun _ _ _ => rfl, rfl⟩, fun ⟨h, h'⟩ => funext fun p => ?_⟩
    obtain ⟨h1, h2⟩ := Prod.mk.inj h'
    by_cases hp : p = i.castSucc
    · rw [hp, h1]
    · by_cases hp' : p = i.succ
      · rw [hp', h2]
      · exact h p hp hp'
  have k2 : a = c ∘ Equiv.swap i.castSucc i.succ ↔ (∀ p, p ≠ i.castSucc → p ≠ i.succ → a p = c p) ∧
      (a i.castSucc, a i.succ) = (c i.succ, c i.castSucc) := by
    rw [key]
    refine and_congr (forall_congr' fun p => forall₂_congr fun h1 h2 => by rw [hs p h1 h2]) ?_
    simp
  rw [strandBraidE, braidAtE_δ]
  by_cases hoff : ∀ p, p ≠ i.castSucc → p ≠ i.succ → a p = c p
  · rw [if_pos hoff]
    exact rVal_entry q qi _ _ _ _ _ _ ((key c).trans (and_iff_right hoff)) (k2.trans (and_iff_right hoff))
  · rw [if_neg hoff]
    have e1 : ¬ a = c := fun e => hoff ((key c).1 e).1
    have e2 : ¬ a = c ∘ Equiv.swap i.castSucc i.succ := fun e => hoff (k2.1 e).1
    unfold rVal
    split_ifs <;> simp [δ, e1, e2]

/-! ### The state sum -/

/-- An operator is determined by its entries, and entries multiply. -/
theorem mul_entry {n : ℕ} (f g : Module.End R ((Fin n → Fin d) → R)) (a c : Fin n → Fin d) :
    (f * g) (δ c) a = ∑ b, f (δ b) a * g (δ c) b := by
  rw [Module.End.mul_apply]
  conv_lhs => rw [pi_eq_sum_univ (g (δ c)), map_sum, Finset.sum_apply]
  refine Finset.sum_congr rfl fun b _ => ?_
  have hb : (fun j => if b = j then (1 : R) else 0) = δ b := by
    funext j; simp [δ, Pi.single_apply, eq_comm]
  rw [hb, map_smul, Pi.smul_apply, smul_eq_mul, mul_comm]

variable [NeZero d] (q : Rˣ)

/-- **The transfer matrix of a letter is its action on `V^{⊗ n}`.** -/
theorem levelMat_glModel {m : ℕ} (x : Fin m × Bool) (a c : Fin (m + 1) → Fin d) :
    levelMat (glModel d q) x a c =
      jimboE d (q : R) (↑q⁻¹ : R) (Units.mul_inv q) m (heckeLetter (q : R) (↑q⁻¹ : R) x) (δ c) a := by
  obtain ⟨i, b⟩ := x
  have hone : (δ c : (Fin (m + 1) → Fin d) → R) a =
      if ∀ p, p ≠ i.castSucc → p ≠ i.succ → a p = c p then
        (if (a i.castSucc, a i.succ) = (c i.castSucc, c i.succ) then 1 else 0) else 0 := by
    rw [δ, Pi.single_apply, ← ite_and]
    refine if_congr ⟨fun h => h ▸ ⟨fun _ _ _ => rfl, rfl⟩, fun ⟨h, h'⟩ => funext fun p => ?_⟩ rfl rfl
    obtain ⟨h1, h2⟩ := Prod.mk.inj h'
    by_cases hp : p = i.castSucc
    · rw [hp, h1]
    · by_cases hp' : p = i.succ
      · rw [hp', h2]
      · exact h p hp hp'
  change (if ∀ p, p ≠ i.castSucc → p ≠ i.succ → a p = c p then _ else (0 : R)) = _
  cases b with
  | true =>
    simp only [heckeLetter, if_true, jimboE_σ, strandBraidE_entry]
    refine if_congr Iff.rfl ?_ rfl
    simp only [glModel, if_true]
  | false =>
    simp only [heckeLetter, map_sub, map_smul, map_one, jimboE_σ, Bool.false_eq_true, if_false]
    rw [LinearMap.sub_apply, Pi.sub_apply, strandBraidE_entry, LinearMap.smul_apply, Pi.smul_apply,
      Module.End.one_apply, hone]
    by_cases hoff : ∀ p, p ≠ i.castSucc → p ≠ i.succ → a p = c p
    · rw [if_pos hoff, if_pos hoff, if_pos hoff]
      simp only [glModel, Bool.false_eq_true, if_false, glRinv, smul_eq_mul, mul_ite, mul_one, mul_zero]
      exact congrArg _ (if_congr eq_comm rfl rfl)
    · rw [if_neg hoff, if_neg hoff, if_neg hoff, smul_zero, sub_zero]

/-- The transfer matrix of a word is the action of the braid. -/
theorem prod_levelMat_glModel {m : ℕ} (w : List (Fin m × Bool)) : ∀ a c : Fin (m + 1) → Fin d,
    (w.map (levelMat (glModel d q))).prod a c =
      jimboE d (q : R) (↑q⁻¹ : R) (Units.mul_inv q) m (heckeWord (q : R) (↑q⁻¹ : R) w) (δ c) a := by
  induction w with
  | nil =>
    intro a c
    simp only [List.map_nil, List.prod_nil, QOU.SchurWeyl.JonesPolynomialClosure.heckeWord_nil, map_one,
      Module.End.one_apply, δ, Pi.single_apply]
    rfl
  | cons x w ih =>
    intro a c
    rw [QOU.SchurWeyl.JonesPolynomialClosure.heckeWord_cons, map_mul, mul_entry, List.map_cons, List.prod_cons]
    change ∑ b, _ * _ = _
    exact Finset.sum_congr rfl fun b _ => by rw [levelMat_glModel, ih]

/-- **The state sum of the closure of a braid is its quantum trace.** -/
theorem glModel_braidClosure {m : ℕ} (w : List (Fin m × Bool)) :
    value (glModel d q) (braidClosure w) = quantumTrace q (m + 1)
      (jimboE d (q : R) (↑q⁻¹ : R) (Units.mul_inv q) m (heckeWord (q : R) (↑q⁻¹ : R) w)) := by
  rw [value_braidClosure, quantumTrace, qtrE_apply, Finset.mul_sum]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [prod_levelMat_glModel, ← mul_assoc, ← prod_balanced]
  rfl

/-- The quantum dimension `[d] = q^{1-d} + q^{3-d} + … + q^{d-1}`. -/
noncomputable def quantumDim (d : ℕ) (q : Rˣ) : R := ((q ^ (1 - (d : ℤ)) : Rˣ) : R) * levelBracket d ((q : R) ^ 2)

omit [NeZero d] in
theorem quantumDim_eq_sum : quantumDim d q = ∑ i, balanced d q i := by
  rw [quantumDim, levelBracket, Finset.sum_range, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [balanced_eq, QOU.SchurWeyl.JimboGL.wt]

omit [NeZero d] in
/-- `(q - q⁻¹) [d] = q^d - q^{-d}`. -/
theorem sub_mul_quantumDim :
    ((q : R) - (↑q⁻¹ : R)) * quantumDim d q = ((q ^ d : Rˣ) : R) - ((q⁻¹ ^ d : Rˣ) : R) := by
  have h := mul_geom_sum ((q : R) ^ 2) d
  have e : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  have hz : ((q ^ (1 - (d : ℤ)) : Rˣ) : R) = (q : R) * (↑q⁻¹ : R) ^ d := by
    rw [zpow_sub, zpow_one, zpow_natCast, ← inv_pow]
    push_cast; rfl
  have ed : (q : R) ^ d * (↑q⁻¹ : R) ^ d = 1 := by rw [← mul_pow, e, one_pow]
  rw [quantumDim, levelBracket, hz]
  push_cast
  have : ((q : R) - (↑q⁻¹ : R)) * ((q : R) * (↑q⁻¹ : R) ^ d * ∑ i ∈ Finset.range d, ((q : R) ^ 2) ^ i) =
      (↑q⁻¹ : R) ^ d * (((q : R) ^ 2 - 1) * ∑ i ∈ Finset.range d, ((q : R) ^ 2) ^ i) := by
    linear_combination (-(↑q⁻¹ : R) ^ d * ∑ i ∈ Finset.range d, ((q : R) ^ 2) ^ i) * e
  rw [this, h, pow_right_comm]
  linear_combination ((q : R) ^ d) * ed

/-- The quantum trace of an element of the Hecke algebra on `m + 1` strands. -/
noncomputable def heckeTrace (d : ℕ) (q : Rˣ) (m : ℕ) (x : Hecke R (q : R) (↑q⁻¹ : R) m) : R :=
  quantumTrace q (m + 1) (jimboE d (q : R) (↑q⁻¹ : R) (Units.mul_inv q) m x)

omit [NeZero d] in
theorem zpow_succ_strand (m : ℕ) : ((q ^ ((1 - (d : ℤ)) * ((m + 1 + 1 : ℕ) : ℤ)) : Rˣ) : R) =
    ((q ^ (1 - (d : ℤ)) : Rˣ) : R) * ((q ^ ((1 - (d : ℤ)) * ((m + 1 : ℕ) : ℤ)) : Rˣ) : R) := by
  rw [← Units.val_mul, ← zpow_add]; congr 2; push_cast; ring

omit [NeZero d] in
theorem heckeTrace_comm (m : ℕ) (x y : Hecke R (q : R) (↑q⁻¹ : R) m) :
    heckeTrace d q m (x * y) = heckeTrace d q m (y * x) := by
  rw [heckeTrace, heckeTrace, quantumTrace, quantumTrace, qtrE_jimboE_comm]

omit [NeZero d] in
/-- A free strand multiplies the quantum trace by `[d]`. -/
theorem heckeTrace_incl (m : ℕ) (x : Hecke R (q : R) (↑q⁻¹ : R) m) :
    heckeTrace d q (m + 1) (heckeIncl R (q : R) (↑q⁻¹ : R) m x) = quantumDim d q * heckeTrace d q m x := by
  rw [heckeTrace, heckeTrace, quantumTrace, quantumTrace, jimboE_heckeIncl, qtrE_extLastE, quantumDim,
    zpow_succ_strand]
  ring

omit [NeZero d] in
/-- A positive stabilisation multiplies the quantum trace by `q^d`. -/
theorem heckeTrace_stab (m : ℕ) (x : Hecke R (q : R) (↑q⁻¹ : R) m) :
    heckeTrace d q (m + 1) (heckeIncl R (q : R) (↑q⁻¹ : R) m x * σ R (q : R) (↑q⁻¹ : R) (m + 1) (Fin.last m)) =
      ((q ^ d : Rˣ) : R) * heckeTrace d q m x := by
  have e : ((q ^ (1 - (d : ℤ)) : Rˣ) : R) * ((q : R) ^ 2) ^ d * (↑q⁻¹ : R) = ((q ^ d : Rˣ) : R) := by
    rw [← Units.val_pow_eq_pow_val, ← Units.val_pow_eq_pow_val, ← Units.val_mul, ← Units.val_mul]
    congr 1
    rw [← pow_mul, ← zpow_natCast, ← zpow_natCast, ← zpow_neg_one, ← zpow_add, ← zpow_add]
    congr 1; push_cast; ring
  rw [heckeTrace, heckeTrace, quantumTrace, quantumTrace, map_mul, jimboE_heckeIncl, jimboE_last,
    qtrE_extLastE_mul_last _ _ (Units.mul_inv q), zpow_succ_strand, ← e]
  ring

omit [NeZero d] in
/-- A negative stabilisation multiplies the quantum trace by `q^{-d}`. -/
theorem heckeTrace_stab_inv (m : ℕ) (x : Hecke R (q : R) (↑q⁻¹ : R) m) :
    heckeTrace d q (m + 1) (heckeIncl R (q : R) (↑q⁻¹ : R) m x *
      heckeLetter (q : R) (↑q⁻¹ : R) (Fin.last m, false)) = ((q⁻¹ ^ d : Rˣ) : R) * heckeTrace d q m x := by
  have hlin : ∀ u v : Hecke R (q : R) (↑q⁻¹ : R) (m + 1), ∀ c : R,
      heckeTrace d q (m + 1) (u - c • v) = heckeTrace d q (m + 1) u - c * heckeTrace d q (m + 1) v := by
    intro u v c
    simp only [heckeTrace, quantumTrace, map_sub, map_smul, smul_eq_mul]; ring
  have hl : heckeIncl R (q : R) (↑q⁻¹ : R) m x * heckeLetter (q : R) (↑q⁻¹ : R) (Fin.last m, false) =
      heckeIncl R (q : R) (↑q⁻¹ : R) m x * σ R (q : R) (↑q⁻¹ : R) (m + 1) (Fin.last m) -
        ((q : R) - (↑q⁻¹ : R)) • heckeIncl R (q : R) (↑q⁻¹ : R) m x := by
    simp only [heckeLetter, Bool.false_eq_true, if_false, mul_sub, mul_smul_comm, mul_one]
  rw [hl, hlin, heckeTrace_stab, heckeTrace_incl]
  linear_combination -heckeTrace d q m x * sub_mul_quantumDim (d := d) q

omit [NeZero d] in
theorem wenzlZR_mul_quantumDim (hL : IsUnit (levelBracket d ((q : R) ^ 2))) :
    wenzlZR (q : R) d * quantumDim d q = ((q ^ d : Rˣ) : R) := by
  have h1 := Ring.inverse_mul_cancel _ hL
  have h2 : ((q ^ (1 - (d : ℤ)) : Rˣ) : R) * ((q : R) ^ 2) ^ d * (↑q⁻¹ : R) = ((q ^ d : Rˣ) : R) := by
    rw [← Units.val_pow_eq_pow_val, ← Units.val_pow_eq_pow_val, ← Units.val_mul, ← Units.val_mul]
    congr 1
    rw [← pow_mul, ← zpow_natCast, ← zpow_natCast, ← zpow_neg_one, ← zpow_add, ← zpow_add]
    congr 1; push_cast; ring
  rw [wenzlZR, Ring.mul_inverse_rev, quantumDim, Ring.inverse_unit, ← h2]
  linear_combination ((q ^ (1 - (d : ℤ)) : Rˣ) : R) * ((q : R) ^ 2) ^ d * (↑q⁻¹ : R) * h1

omit [NeZero d] in
/-- **The quantum trace is `[d]^n` times the Markov trace** with `z [d] = q^d`. -/
theorem heckeTrace_eq_markov {z : R} (hz : z * quantumDim d q = ((q ^ d : Rˣ) : R))
    (T : HeckeCoset.MarkovTraceFamily R (q : R) (↑q⁻¹ : R) z)
    (m : ℕ) (x : Hecke R (q : R) (↑q⁻¹ : R) m) :
    heckeTrace d q m x = quantumDim d q ^ (m + 1) * T.tr m x := by
  have e : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  have hD : IsUnit (quantumDim d q) := isUnit_of_mul_isUnit_right (hz ▸ (q ^ d).isUnit)
  have hL : IsUnit (levelBracket d ((q : R) ^ 2)) := by
    rw [quantumDim] at hD; exact isUnit_of_mul_isUnit_right hD
  have hzL : z = wenzlZR (q : R) d :=
    hD.mul_right_cancel (hz.trans (wenzlZR_mul_quantumDim q hL).symm)
  subst hzL
  rw [HeckeCoset.markovTrace_unique T (jimboMarkovE (q : R) (↑q⁻¹ : R) e hL) m x]
  change _ = _ * jimboTraceE d (q : R) (↑q⁻¹ : R) e m x
  rw [jimboTraceE_apply, heckeTrace, quantumTrace, quantumDim, zpow_mul, zpow_natCast,
    Units.val_pow_eq_pow_val, mul_pow]
  have h1 : levelBracket d ((q : R) ^ 2) ^ (m + 1) * Ring.inverse (levelBracket d ((q : R) ^ 2)) ^ (m + 1) = 1 := by
    rw [← mul_pow, Ring.mul_inverse_cancel _ hL, one_pow]
  linear_combination (-((q ^ (1 - (d : ℤ)) : Rˣ) : R) ^ (m + 1) *
    qtrE (q : R) (m + 1) (jimboE d (q : R) (↑q⁻¹ : R) e m x)) * h1

/-- **The closure of a braid is its quantum trace.** Let `R` be a commutative ring, `q` a unit and
`d ≥ 1`.
0. `[d] = q^{1-d} + q^{3-d} + … + q^{d-1}`, and the quantum trace is `Tr(K̃^{⊗ n} ρ(x))`.
1. The state sum of the closure of a braid word is the quantum trace of the braid.
2. The quantum trace is cyclic; a free strand multiplies it by `[d]`, and a positive or negative
   stabilisation multiplies it by `q^d` or `q^{-d}`.
3. It is `[d]^n` times the Markov trace whose parameter satisfies `z [d] = q^d`; and such a trace
   exists exactly when `[d]` is a unit. -/
theorem braid_closure_is_quantum_trace :
    (quantumDim d q = ∑ i : Fin d, ((q ^ (2 * (i : ℤ) + 1 - d) : Rˣ) : R) ∧
      ∀ (m : ℕ) (x : Hecke R (q : R) (↑q⁻¹ : R) m), heckeTrace d q m x = LinearMap.trace R _
        (cartanE (fun i : Fin d => ((q ^ (2 * (i : ℤ) + 1 - d) : Rˣ) : R)) *
          jimboE d (q : R) (↑q⁻¹ : R) (Units.mul_inv q) m x)) ∧
    (∀ (m : ℕ) (w : List (Fin m × Bool)), value (glModel d q) (braidClosure w) =
      heckeTrace d q m (heckeWord (q : R) (↑q⁻¹ : R) w)) ∧
    (∀ (m : ℕ) (x y : Hecke R (q : R) (↑q⁻¹ : R) m),
      heckeTrace d q m (x * y) = heckeTrace d q m (y * x)) ∧
    (∀ (m : ℕ) (x : Hecke R (q : R) (↑q⁻¹ : R) m),
      heckeTrace d q (m + 1) (heckeIncl R (q : R) (↑q⁻¹ : R) m x) = quantumDim d q * heckeTrace d q m x ∧
      heckeTrace d q (m + 1) (heckeIncl R (q : R) (↑q⁻¹ : R) m x *
        heckeLetter (q : R) (↑q⁻¹ : R) (Fin.last m, true)) = ((q ^ d : Rˣ) : R) * heckeTrace d q m x ∧
      heckeTrace d q (m + 1) (heckeIncl R (q : R) (↑q⁻¹ : R) m x *
        heckeLetter (q : R) (↑q⁻¹ : R) (Fin.last m, false)) =
          ((q⁻¹ ^ d : Rˣ) : R) * heckeTrace d q m x) ∧
    (∀ z : R, z * quantumDim d q = ((q ^ d : Rˣ) : R) →
      ∀ T : HeckeCoset.MarkovTraceFamily R (q : R) (↑q⁻¹ : R) z, ∀ m x,
        heckeTrace d q m x = quantumDim d q ^ (m + 1) * T.tr m x) ∧
    ((∃ z : R, z * quantumDim d q = ((q ^ d : Rˣ) : R) ∧
      Nonempty (HeckeCoset.MarkovTraceFamily R (q : R) (↑q⁻¹ : R) z)) ↔ IsUnit (quantumDim d q)) := by
  refine ⟨⟨quantumDim_eq_sum q, fun m x => quantumTrace_eq_trace q _ _⟩, fun m w => glModel_braidClosure q w,
    fun m x y => heckeTrace_comm q m x y, fun m x =>
    ⟨heckeTrace_incl q m x, ?_, heckeTrace_stab_inv q m x⟩, fun z hz T m x => heckeTrace_eq_markov q hz T m x,
    fun ⟨z, hz, _⟩ => isUnit_of_mul_isUnit_right (hz ▸ (q ^ d).isUnit), fun hD => ?_⟩
  · simp only [heckeLetter, if_true]
    exact heckeTrace_stab q m x
  · have hL : IsUnit (levelBracket d ((q : R) ^ 2)) := by
      rw [quantumDim] at hD; exact isUnit_of_mul_isUnit_right hD
    exact ⟨_, wenzlZR_mul_quantumDim q hL, ⟨jimboMarkovE (q : R) (↑q⁻¹ : R) (Units.mul_inv q) hL⟩⟩

end BraidKnotOctonion.BraidClosureQuantumTrace

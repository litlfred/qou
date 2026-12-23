import MathlibExt.ReebMachine
import Mathlib.Computability.Partrec

/-!
# Reeb flows on the 3-sphere simulate Turing machines

* `exists_reeb_simulation`: for every Post–Turing machine with finitely many states and symbols there is a
  contact form on the 3-sphere whose first-return map to a disc is, on the points of the configurations, one
  step of a reversible machine that simulates it, and the orbit of an input enters one open set exactly when
  the machine halts on the input.
* `start_eq`: the starting point of an input word is given by an explicit fraction.
-/

set_option autoImplicit false

open Set Turing Complex
open scoped ContDiff

noncomputable section

namespace MathlibExt.TapeBlocks

section digits

variable {A : Type*} {d : A → ℕ} {m : ℕ}

/-- Symbols and pairs of sequences are recovered from the two numbers `3 κ(c) + e(T₀, T₁, …)` and
`e(T₋₁, T₋₂, …)`, for every injective map `e` of the sequences into `[0, 1]`. -/
theorem pair_injective {C : Type*} {κ : C → ℕ} {e : (ℕ → A) → ℝ} (hκ : Function.Injective κ)
    (he : Function.Injective e) (hm : ∀ u, e u ∈ Icc (0 : ℝ) 1) {c c' : C} {T T' : ℤ → A}
    (h1 : 3 * κ c + e (fun i => T i) = 3 * κ c' + e fun i => T' i)
    (h2 : e (fun i => T (-1 - i)) = e fun i => T' (-1 - i)) : (c, T) = (c', T') := by
  have k1 := hm fun i : ℕ => T i
  have k2 := hm fun i : ℕ => T' i
  have hc : κ c = κ c' := by
    rcases lt_trichotomy (κ c) (κ c') with h | h | h
    · have : (κ c : ℝ) + 1 ≤ κ c' := by exact_mod_cast h
      linarith [k1.1, k1.2, k2.1, k2.2]
    · exact h
    · have : (κ c' : ℝ) + 1 ≤ κ c := by exact_mod_cast h
      linarith [k1.1, k1.2, k2.1, k2.2]
  rw [hc] at h1
  have e1 := he (add_left_cancel h1)
  have e2 := he h2
  refine Prod.ext (hκ hc) (funext fun i => ?_)
  rcases le_or_gt 0 i with hi | hi
  · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hi
    exact congrFun e1 n
  · obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ -1 - i by omega)
    have := congrFun e2 n
    simp only at this
    rwa [show (-1 : ℤ) - n = i by omega] at this

theorem code_injective (hdi : Function.Injective d) (hd : ∀ a, d a < m) :
    Function.Injective (code d m) := by
  have key : ∀ (i : ℕ) (u v : ℕ → A), code d m u = code d m v → u i = v i := fun i => by
    have h1 : ∀ u v : ℕ → A, code d m u = code d m v →
        u 0 = v 0 ∧ (code d m fun i => u (i + 1)) = code d m fun i => v (i + 1) := fun u v h => by
      rw [code_succ hd u, code_succ hd v] at h
      obtain ⟨h1, h2⟩ := digit_sep (one_le hd (u 0)) (code_mem hd _) (code_mem hd _) h
      exact ⟨hdi h1, h2⟩
    induction i with
    | zero => exact fun u v h => (h1 u v h).1
    | succ i ih => exact fun u v h => ih _ _ (h1 u v h).2
  exact fun u v h => funext fun i => key i u v h

/-- The number with constant digits. -/
theorem code_const (hd : ∀ a, d a < m) (a : A) : code d m (fun _ => a) = 2 * d a / (2 * m - 1) := by
  have h := code_succ hd fun _ => a
  have hm := one_le hd a
  have h1 : (2 * m : ℝ) ≠ 0 := by positivity
  have h2 : (2 * m - 1 : ℝ) ≠ 0 := by linarith
  rw [eq_div_iff h1] at h
  rw [eq_div_iff h2]; linarith

/-- Numerator and denominator of the number whose digits are the entries of a list. -/
def horner {Γ : Type*} (g : Γ → ℕ) (B : ℕ) (l : List Γ) : ℕ × ℕ :=
  l.foldr (fun a s => (2 * g a * s.2 + s.1, B * s.2)) (0, 1)

theorem horner_pos {Γ : Type*} (g : Γ → ℕ) {B : ℕ} (hB : 0 < B) (l : List Γ) : 0 < (horner g B l).2 := by
  induction l with
  | nil => simp [horner]
  | cons a l ih => exact Nat.mul_pos hB ih

/-- A tape that carries a word and is blank after it has a fraction as its number. -/
theorem code_list {Γ : Type*} [Inhabited Γ] (hd : ∀ a, d a < m) (f : Γ → A) (h0 : d (f default) = 0)
    (l : List Γ) : code d m (fun i => f (l.getI i)) =
      (horner (d ∘ f) (2 * m) l).1 / (horner (d ∘ f) (2 * m) l).2 := by
  have hm := hd (f default)
  induction l with
  | nil =>
    have : (fun i : ℕ => f (([] : List Γ).getI i)) = fun _ => f default := by funext i; simp
    rw [this, code_const hd, h0]; simp [horner]
  | cons a l ih =>
    have hp : (0 : ℝ) < (horner (d ∘ f) (2 * m) l).2 := by exact_mod_cast horner_pos _ (by omega) l
    have hm' : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
    rw [code_succ hd]
    simp only [List.getI_cons_succ, List.getI_cons_zero, ih]
    change _ = ((2 * d (f a) * (horner (d ∘ f) (2 * m) l).2 + (horner (d ∘ f) (2 * m) l).1 : ℕ) : ℝ) /
      ((2 * m * (horner (d ∘ f) (2 * m) l).2 : ℕ) : ℝ)
    push_cast
    field_simp

theorem primrec_horner {Γ : Type*} [Primcodable Γ] {g : Γ → ℕ} (hg : Primrec g) (B : ℕ) :
    Primrec (horner g B) := by
  refine Primrec.list_foldr (h := fun _ p => (2 * g p.1 * p.2.2 + p.2.1, B * p.2.2)) Primrec.id
    (Primrec.const _) ?_
  have h1 : Primrec fun p : List Γ × Γ × ℕ × ℕ => p.2.2.2 := Primrec.snd.comp (Primrec.snd.comp Primrec.snd)
  have h2 : Primrec fun p : List Γ × Γ × ℕ × ℕ => p.2.2.1 := Primrec.fst.comp (Primrec.snd.comp Primrec.snd)
  have h3 : Primrec fun p : List Γ × Γ × ℕ × ℕ => g p.2.1 := hg.comp (Primrec.fst.comp Primrec.snd)
  exact ((Primrec.nat_add.comp (Primrec.nat_mul.comp (Primrec.nat_mul.comp (Primrec.const 2) h3) h1) h2).pair
    (Primrec.nat_mul.comp (Primrec.const B) h1))

end digits

end MathlibExt.TapeBlocks

namespace MathlibExt.SliceFlow

open MathlibExt.ReebSphere MathlibExt.ReversibleTape MathlibExt.TapeBlocks

/-- The point of the upper disc of the 3-sphere over `x + iy`. -/
def over (x y : ℝ) : E := (⟨x, y⟩, (√(1 - x ^ 2 - y ^ 2) : ℝ))

theorem base_eq (N : ℕ) (p : ℝ × ℝ) : base N p = over (p.1 / N) (p.2 / N) := by
  have : (toC ((N : ℝ)⁻¹ • p)) = ⟨p.1 / N, p.2 / N⟩ := by
    apply Complex.ext <;> simp [inv_mul_eq_div]
  simp only [base, Perturbation.lift, this, over, normSq_mk]
  simp only [ofReal_zero, zero_mul, exp_zero, mul_one]
  congr 3; ring_nf

theorem over_injective {x y x' y' : ℝ} (h : over x y = over x' y') : x = x' ∧ y = y' := by
  have := congrArg Prod.fst h
  exact ⟨congrArg re this, congrArg im this⟩

/-- An orbit that starts on the sphere stays on the sphere. -/
theorem mem_sphere_of_tangent {R : E → E} (hR : ∀ p, Tangent p (R p)) {φ : ℝ → E}
    (hφ : ∀ t, HasDerivAt φ (R (φ t)) t) (h0 : φ 0 ∈ sphere) (t : ℝ) : φ t ∈ sphere := by
  have hd : ∀ s, HasDerivAt (fun s => normSq (φ s).1 + normSq (φ s).2) 0 s := fun s => by
    have h1 : HasDerivAt (fun s => (φ s).1) (R (φ s)).1 s := (hφ s).fst
    have h2 : HasDerivAt (fun s => (φ s).2) (R (φ s)).2 s := (hφ s).snd
    have k : ∀ {u : ℝ → ℂ} {u' : ℂ}, HasDerivAt u u' s →
        HasDerivAt (fun s => normSq (u s)) (2 * ((starRingEnd ℂ) (u s) * u').re) s := fun {u u'} hu => by
      have hr := reCLM.hasFDerivAt.comp_hasDerivAt s hu
      have hi := imCLM.hasFDerivAt.comp_hasDerivAt s hu
      convert (hr.mul hr).add (hi.mul hi) using 1
      · simp only [mul_re, conj_re, conj_im, reCLM_apply, imCLM_apply, Function.comp]; ring
    convert (k h1).add (k h2) using 1
    have := hR (φ s)
    unfold Tangent at this
    linarith
  have := is_const_of_deriv_eq_zero (fun s => (hd s).differentiableAt) (fun s => (hd s).deriv) t 0
  exact this.trans h0

variable {Γ Λ : Type*} [Inhabited Γ] [Inhabited Λ]

/-- The blank cell to the right of the start. -/
def filler (Γ Λ : Type*) [Inhabited Γ] : Cell Γ Λ := (default, some none, false)

/-- The numerator of the first coordinate of the starting point of a word. -/
def num (κ₀ : ℕ) (d : Cell Γ Λ → ℕ) (m : ℕ) (l : List Γ) : ℕ :=
  (3 * κ₀ * (2 * m) + 2 * d (l.headI, none, false)) * (horner (fun a => d (a, some none, false)) (2 * m) l.tail).2 +
    (horner (fun a => d (a, some none, false)) (2 * m) l.tail).1

/-- The denominator of the first coordinate of the starting point of a word. -/
def den (N : ℕ) (d : Cell Γ Λ → ℕ) (m : ℕ) (l : List Γ) : ℕ :=
  N * (2 * m) * (horner (fun a => d (a, some none, false)) (2 * m) l.tail).2

/-- **The starting point of a word** has an explicit fraction as its first coordinate, and its second
coordinate does not depend on the word. -/
theorem start_eq {κ : Control Γ Λ → ℕ} {d : Cell Γ Λ → ℕ} {m : ℕ} (hd : ∀ a, d a < m)
    (h0 : d (filler Γ Λ) = 0) {N : ℕ} (hN : 0 < N) (l : List Γ) :
    base N (pt κ d m (start (Λ := Λ) l)) =
      over (num (κ (.main default .stay)) d m l / den N d m l)
        (2 * d (default, none, false) / (2 * m - 1) / N) := by
  have hm := hd (filler Γ Λ)
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hm' : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
  set g : Γ → ℕ := fun a => d (a, some none, false) with hg
  have hp : (0 : ℝ) < (horner g (2 * m) l.tail).2 := by exact_mod_cast horner_pos _ (by omega) l.tail
  rw [base_eq]
  have e1 : (fun i : ℕ => (start (Λ := Λ) l).2 (-1 - i)) = fun _ => (default, none, false) := by
    funext i
    have : (-1 : ℤ) - i = Int.negSucc i := by rw [Int.negSucc_eq]; ring
    simp only [start]
    rw [if_pos (by omega), this]
    simp [Tape.mk₁, Tape.mk₂, Tape.mk', Tape.nth]
  have e2 : code d m (fun i : ℕ => (start (Λ := Λ) l).2 i) =
      (2 * d (l.headI, none, false) + (horner g (2 * m) l.tail).1 / (horner g (2 * m) l.tail).2) / (2 * m) := by
    have hT : ∀ i : ℕ, (Tape.mk₁ l).nth (i : ℤ) = l.getI i := fun i => by
      cases i with
      | zero => simp [Tape.mk₁, Tape.mk₂, Tape.mk', Tape.nth, List.getI_zero_eq_headI]
      | succ i =>
        rw [Nat.cast_succ]
        change ((ListBlank.mk l).tail.nth i) = _
        rw [← ListBlank.nth_succ]; rfl
    have := code_list (A := Cell Γ Λ) hd (fun a => (a, some none, false)) h0 l.tail
    rw [code_succ hd]
    have e3 : (fun i : ℕ => (start (Λ := Λ) l).2 ((i + 1 : ℕ) : ℤ)) =
        fun i => (l.tail.getI i, some none, false) := by
      funext i
      simp only [start, hT]
      rw [if_neg (by push_cast; omega)]
      congr 1
      cases l <;> simp
    rw [e3, this]
    simp only [start, hT]
    simp only [Nat.cast_zero, le_refl, if_true, List.getI_zero_eq_headI]
    rfl
  have e4 : (start (Λ := Λ) l).1 = Control.main default Move.stay := rfl
  rw [pt, e1, e2, code_const hd, e4]
  congr 1
  simp only [num, den, ← hg]
  push_cast
  field_simp
  ring

/-- **Reeb flows simulate Turing machines.** For every Post–Turing machine `M` with finitely many states and
symbols there are a smooth contact form `α` on the 3-sphere with Reeb field `R`, an open set `U`, and an
injective map `place` from the configurations of a reversible machine that simulates `M` into a disc in the
sphere, such that

* the first return to the disc of the orbit of `place x` is at `place x'` when `x'` is the next
  configuration;
* the orbit of `place x` enters `U` exactly when the machine halts from `x`;
* the orbit of the starting point of a word enters `U` exactly when `M` halts on that word;
* the starting points are explicit: their coordinates are fractions computed from the word. -/
theorem exists_reeb_simulation [Finite Γ] [Finite Λ] (M : TM0.Machine Γ Λ) :
    ∃ (α : E → E →L[ℝ] ℝ) (R : E → E) (U : Set E) (place : Conf Γ Λ → E),
      ContDiff ℝ ∞ α ∧ IsContact α ∧ ContDiff ℝ ∞ R ∧ HasCompactSupport R ∧ (∀ p, Tangent p (R p)) ∧
      IsReeb α R ∧ IsOpen U ∧ Function.Injective place ∧ (∀ x, place x ∈ disc) ∧
      (∀ (x : Conf Γ Λ) (φ : ℝ → E), φ 0 = place x → (∀ t, HasDerivAt φ (R (φ t)) t) →
        (∀ x', step M x = some x' → ∃ T, 0 < T ∧ φ T = place x' ∧ ∀ t ∈ Ioo 0 T, φ t ∉ disc) ∧
        ((∃ t, 0 ≤ t ∧ φ t ∈ U) ↔ (Turing.eval (step M) x).Dom)) ∧
      (∀ (l : List Γ) (φ : ℝ → E), φ 0 = place (start l) → (∀ t, HasDerivAt φ (R (φ t)) t) →
        ((∃ t, 0 ≤ t ∧ φ t ∈ U) ↔ (TM0.eval M l).Dom)) ∧
      ∃ (N κ₀ m : ℕ) (d : Cell Γ Λ → ℕ) (c : ℚ), 0 < N ∧ 0 < m ∧
        ∀ l, place (start l) = over (num κ₀ d m l / den N d m l) c := by
  classical
  obtain ⟨n, ⟨e⟩⟩ := Finite.exists_equiv_fin (Cell Γ Λ)
  haveI : Finite (Control Γ Λ) := by
    cases nonempty_fintype Γ; cases nonempty_fintype Λ; infer_instance
  obtain ⟨n', ⟨e'⟩⟩ := Finite.exists_equiv_fin (Control Γ Λ)
  have hn : 0 < n := (e (filler Γ Λ)).pos
  let z : Fin n := ⟨0, hn⟩
  let d : Cell Γ Λ → ℕ := fun x => Equiv.swap (e (filler Γ Λ)) z (e x)
  let κ : Control Γ Λ → ℕ := fun x => e' x
  have hκ : Function.Injective κ := Fin.val_injective.comp e'.injective
  have hdi : Function.Injective d :=
    Fin.val_injective.comp ((Equiv.injective _).comp e.injective)
  have hd : ∀ a, d a < n := fun a => Fin.isLt _
  have h0 : d (filler Γ Λ) = 0 := by simp [d, z]
  obtain ⟨N, K, U, hN, hU, hdisc, H⟩ := exists_reeb_machine hκ hdi hd (rule_separated M)
  refine ⟨K.α, K.R, U, fun x => base N (pt κ d n x), contDiff_form K.contDiff_m, K.isContact, K.contDiff_R,
    K.hasCompactSupport_R, K.tangent_R, K.isReeb, hU, fun x y h => ?_, hdisc, H, fun l φ h1 h2 => ?_,
    N, κ (.main default .stay), n, d, 2 * d (default, none, false) / (2 * n - 1) / N, hN, hn, fun l => ?_⟩
  · simp only [base_eq] at h
    obtain ⟨h1, h2⟩ := over_injective h
    have hN' : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
    rw [div_left_inj' hN'] at h1 h2
    exact pair_injective hκ (code_injective hdi hd) (code_mem hd) h1 h2
  · exact ((H _ φ h1 h2).2).trans (eval_dom_iff M l)
  · change base N (pt κ d n (start l)) = _
    rw [start_eq hd h0 hN]; push_cast; rfl

end MathlibExt.SliceFlow

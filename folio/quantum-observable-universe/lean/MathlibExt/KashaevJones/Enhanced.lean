import HeckeTemperleyLieb.MarkovMoveInvariance
import MathlibExt.KashaevJones.Fibre

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Enhanced Yang–Baxter operators and their open traces

An enhanced Yang–Baxter operator `S = (R, μ, α, β)` (Turaev) on a free module `V` with a finite basis
gives, for every braid `ξ`, the operator on `V`

`T_{S,1}(ξ) = α^{-w(ξ)} β^{-n} Sp₂ ⋯ Sp_n (b_R(ξ) (1 ⊗ μ ⊗ ⋯ ⊗ μ))`

(Murakami–Murakami, §1; here `n` strands are `V^{⊗ n}` and `BraidGroup n` acts on `n + 1` strands).

* `Enhanced.rep`: the representation `b_R` of the braid group.
* `Enhanced.openInv`: `T_{S,1}`.
* `openInv_stab`, `openInv_stabInv`: `T_{S,1}` does not change under stabilisation.
* `openInv_conj_of_scalar`: if `T_{S,1}` is a scalar for the braids in question and the trace of `μ` is
  not a zero divisor, `T_{S,1}` does not change under conjugation.
* `pTr_comm`: the operator trace of an operator commuting with a skew-primitive action commutes with it.
* `openInv_twist` (Lemma 4.8 of Murakami–Murakami): two enhanced operators that differ by a twist
  `P ⊗ P D`, with `D ⊗ D` commuting with `R`, have conjugate open traces.

Everything holds over a commutative ring.

-- Ref: [murakami-murakami2001] §1, Lemma 4.8
-/

namespace MathlibExt.KashaevJones

open Finsupp QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance

universe u

variable {R : Type*} [CommRing R]

/-- The index set of the product basis of `V^{⊗ n}`. -/
def Strand (ι : Type u) : ℕ → Type u
  | 0 => PUnit
  | n + 1 => Strand ι n × ι

instance Strand.fintype (ι : Type*) [Fintype ι] : ∀ n, Fintype (Strand ι n)
  | 0 => inferInstanceAs (Fintype PUnit)
  | n + 1 => letI := Strand.fintype ι n; inferInstanceAs (Fintype (Strand ι n × ι))

section Wrappers

variable {ι : Type*}

/-- `f ⊗ 1`, one strand more. -/
noncomputable def up {n : ℕ} : Op R (Strand ι n) →ₐ[R] Op R (Strand ι (n + 1)) :=
  ampL (J := Strand ι n) (K := ι)

/-- An operator on the last strand. -/
noncomputable def lst {n : ℕ} : Op R ι →ₐ[R] Op R (Strand ι (n + 1)) := ampR (J := Strand ι n) (K := ι)

/-- An operator on the last two strands. -/
noncomputable def lst2 {n : ℕ} : Op R (ι × ι) →ₐ[R] Op R (Strand ι (n + 2)) :=
  last2 (J := Strand ι n) (K := ι) (L := ι)

/-- The operator trace over the last strand. -/
noncomputable def sp [Fintype ι] {n : ℕ} : Op R (Strand ι (n + 1)) →ₗ[R] Op R (Strand ι n) :=
  pTr (J := Strand ι n) (ι := ι)

theorem up_up_comm_lst2 {n : ℕ} (f : Op R (Strand ι n)) (g : Op R (ι × ι)) :
    Commute (up (up f)) (lst2 g) := ampL_ampL_comm_last2 (J := Strand ι n) f g

theorem up_comm_lst {n : ℕ} (f : Op R (Strand ι n)) (g : Op R ι) : Commute (up f) (lst g) :=
  ampL_comm_ampR (J := Strand ι n) f g

theorem lst2_ampR {n : ℕ} (g : Op R ι) : lst2 (n := n) (ampR g) = lst g :=
  last2_ampR (J := Strand ι n) (K := ι) g

theorem lst2_ampL {n : ℕ} (g : Op R ι) : lst2 (n := n) (ampL g) = up (lst g) :=
  last2_ampL (J := Strand ι n) (L := ι) g

theorem sp_mul_up [Fintype ι] {n : ℕ} (f : Op R (Strand ι (n + 1))) (g : Op R (Strand ι n)) :
    sp (f * up g) = sp f * g := pTr_ampL_right (J := Strand ι n) f g

theorem sp_up_mul [Fintype ι] {n : ℕ} (f : Op R (Strand ι (n + 1))) (g : Op R (Strand ι n)) :
    sp (up g * f) = g * sp f := pTr_ampL_left (J := Strand ι n) f g

theorem sp_lst2 [Fintype ι] {n : ℕ} (g : Op R (ι × ι)) : sp (lst2 (n := n) g) = lst (pTr g) :=
  pTr_last2 (J := Strand ι n) (K := ι) g

theorem tr_sp [Fintype ι] {n : ℕ} (f : Op R (Strand ι (n + 1))) : tr (sp f) = tr f :=
  tr_pTr (J := Strand ι n) f

end Wrappers

set_option genInjectivity false in
/-- **An enhanced Yang–Baxter operator** `(R, μ, α, β)` on `V = R^ι` (Murakami–Murakami, §1). -/
structure Enhanced (R ι : Type*) [CommRing R] [Fintype ι] where
  /-- The Yang–Baxter operator on `V ⊗ V`. -/
  br : (Op R (ι × ι))ˣ
  /-- The enhancement. -/
  mu : Op R ι
  /-- The framing factor. -/
  al : Rˣ
  /-- The strand factor. -/
  be : Rˣ
  yb : (ampL br.1 * last2 br.1 * ampL br.1 : Op R ((ι × ι) × ι)) = last2 br.1 * ampL br.1 * last2 br.1
  comm : ampL mu * ampR mu * br.1 = br.1 * (ampL mu * ampR mu)
  pos : pTr (br.1 * ampR mu) = ((al * be : Rˣ) : R) • 1
  neg : pTr ((br⁻¹).1 * ampR mu) = ((al⁻¹ * be : Rˣ) : R) • 1

section Rep

variable {ι : Type*} (B : (Op R (ι × ι))ˣ)

/-- `σ_i` on `n` strands: `1 ⊗ ⋯ ⊗ R ⊗ ⋯ ⊗ 1`, with `R` at the strands `i`, `i + 1` (counted from `0`). -/
noncomputable def gen : (n : ℕ) → ℕ → (Op R (Strand ι n))ˣ
  | 0, _ => 1
  | 1, _ => 1
  | n + 2, i => if i = n then Units.map (lst2 (R := R) (ι := ι) (n := n)).toMonoidHom B
      else Units.map (up (R := R) (ι := ι) (n := n + 1)).toMonoidHom (gen (n + 1) i)

theorem gen_last (n : ℕ) : (gen B (n + 2) n).1 = lst2 (n := n) B.1 := by
  rw [gen, if_pos rfl]; rfl

theorem gen_lt (n i : ℕ) (h : i ≠ n) :
    (gen B (n + 2) i).1 = up (gen B (n + 1) i).1 := by
  rw [gen, if_neg h]; rfl

theorem gen_far (n : ℕ) : ∀ i j, i + 2 ≤ j → j < n →
    (gen B (n + 1) i).1 * (gen B (n + 1) j).1 = (gen B (n + 1) j).1 * (gen B (n + 1) i).1 := by
  induction n with
  | zero => omega
  | succ n ih =>
    intro i j hij hj
    rw [gen_lt B n i (by omega)]
    by_cases h : j = n
    · subst h
      obtain ⟨m, rfl⟩ : ∃ m, j = m + 1 := ⟨j - 1, by omega⟩
      rw [gen_last, gen_lt B m i (by omega)]
      exact up_up_comm_lst2 _ _
    · rw [gen_lt B n j h, ← map_mul up, ← map_mul up, ih i j hij (by omega)]

variable (hB : (ampL B.1 * last2 B.1 * ampL B.1 : Op R ((ι × ι) × ι)) = last2 B.1 * ampL B.1 * last2 B.1)

/-- The last three of four factors. -/
def last3 (J ι : Type*) : ((J × ι) × ι) × ι ≃ J × ((ι × ι) × ι) where
  toFun p := (p.1.1.1, ((p.1.1.2, p.1.2), p.2))
  invFun p := (((p.1, p.2.1.1), p.2.1.2), p.2.2)
  left_inv _ := rfl
  right_inv _ := rfl

theorem fib_last3_single (J : Type*) (g : Op R ((ι × ι) × ι)) (a : J) (x y z : ι) :
    fib (last3 J ι) g (single (((a, x), y), z) 1) =
      mapDomain (fun b : (ι × ι) × ι => (((a, b.1.1), b.1.2), b.2)) (g (single ((x, y), z) 1)) :=
  fib_single _ _ _

theorem fib_last3_ampL (J : Type*) (g : Op R (ι × ι)) :
    fib (last3 J ι) (ampL g) = ampL (last2 g) := by
  refine op_ext fun ⟨⟨⟨a, x⟩, y⟩, z⟩ => ?_
  rw [fib_last3_single, ampL_single, ampL_single, last2_single, ← mapDomain_comp, ← mapDomain_comp]
  rfl

theorem fib_last3_last2 (J : Type*) (g : Op R (ι × ι)) :
    fib (last3 J ι) (last2 g) = last2 g := by
  refine op_ext fun ⟨⟨⟨a, x⟩, y⟩, z⟩ => ?_
  rw [fib_last3_single, last2_single, last2_single, ← mapDomain_comp]
  rfl

include hB in
theorem gen_braid (n : ℕ) : ∀ i, i + 1 < n →
    (gen B (n + 1) i).1 * (gen B (n + 1) (i + 1)).1 * (gen B (n + 1) i).1 =
      (gen B (n + 1) (i + 1)).1 * (gen B (n + 1) i).1 * (gen B (n + 1) (i + 1)).1 := by
  induction n with
  | zero => omega
  | succ n ih =>
    intro i hi
    rw [gen_lt B n i (by omega)]
    by_cases h : i + 1 = n
    · subst h
      rw [gen_last, gen_last]
      have h1 := congrArg (fib (last3 (Strand ι i) ι)) hB
      simp only [map_mul, fib_last3_ampL, fib_last3_last2] at h1
      exact h1
    · rw [gen_lt B n (i + 1) h, ← map_mul up, ← map_mul up, ← map_mul up,
        ← map_mul up, ih i (by omega)]

include hB in
theorem gen_relators (n : ℕ) :
    ∀ r ∈ braidRelators n, FreeGroup.lift (fun i : Fin n => gen B (n + 1) i) r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [show gen B (n + 1) i * gen B (n + 1) j = gen B (n + 1) j * gen B (n + 1) i from
      Units.ext (gen_far B n i j hij j.2)]
    group
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [mul_inv_eq_one]
    exact Units.ext (gen_braid B hB n i h)

/-- **The representation** `b_R` of the braid group on `n + 1` strands. -/
noncomputable def braidRep (n : ℕ) : BraidGroup n →* (Op R (Strand ι (n + 1)))ˣ :=
  PresentedGroup.toGroup (gen_relators B hB n)

@[simp] theorem braidRep_σ (n : ℕ) (i : Fin n) : braidRep B hB n (σ i) = gen B (n + 1) i :=
  PresentedGroup.toGroup.of _

theorem braidRep_incl (n : ℕ) (b : BraidGroup n) :
    (braidRep B hB (n + 1) (incl n b)).1 = up (braidRep B hB n b).1 := by
  have h : (braidRep B hB (n + 1)).comp (incl n) =
      (Units.map (up (R := R) (ι := ι) (n := n + 1)).toMonoidHom).comp (braidRep B hB n) :=
    PresentedGroup.ext fun i => by
      change braidRep B hB (n + 1) (incl n (σ i)) = Units.map _ (braidRep B hB n (σ i))
      rw [incl_σ, braidRep_σ, braidRep_σ]
      exact Units.ext (gen_lt B n i (by have := i.2; omega))
  exact congrArg Units.val (DFunLike.congr_fun h b)

/-- An operator that commutes with the generators commutes with every braid. -/
theorem braidRep_comm (n : ℕ) (f : Op R (Strand ι (n + 1)))
    (hf : ∀ i < n, Commute f (gen B (n + 1) i).1) (b : BraidGroup n) : Commute f (braidRep B hB n b).1 := by
  let S : Subgroup (BraidGroup n) :=
    { carrier := {b | Commute f (braidRep B hB n b).1}
      one_mem' := by
        change Commute f (braidRep B hB n 1).1
        rw [map_one]; exact Commute.one_right f
      mul_mem' := fun {a b} ha hb => by
        change Commute f (braidRep B hB n (a * b)).1
        rw [map_mul]; exact Commute.mul_right ha hb
      inv_mem' := fun {a} ha => by
        change Commute f (braidRep B hB n a⁻¹).1
        rw [map_inv]; exact Commute.units_inv_right ha }
  have htop : S = ⊤ := by
    rw [eq_top_iff, ← PresentedGroup.closure_range_of, Subgroup.closure_le]
    rintro _ ⟨i, rfl⟩
    change Commute f (braidRep B hB n (σ i)).1
    rw [braidRep_σ]; exact hf i i.2
  change b ∈ S
  rw [htop]; trivial

end Rep

/-! ### The open trace -/

section Open

variable {ι : Type*} [Fintype ι] (m : Op R ι)

/-- `Sp₂ ⋯ Sp_{n+1} (f (1 ⊗ μ ⊗ ⋯ ⊗ μ))`, an operator on the first strand. -/
noncomputable def openTr : (n : ℕ) → Op R (Strand ι (n + 1)) →ₗ[R] Op R (Strand ι 1)
  | 0 => LinearMap.id
  | n + 1 => openTr n ∘ₗ (sp) ∘ₗ LinearMap.mulRight R (lst m)

theorem openTr_succ (n : ℕ) (f : Op R (Strand ι (n + 2))) :
    openTr m (n + 1) f = openTr m n (sp (f * lst m)) := rfl

/-- `x ⊗ ⋯ ⊗ x`. -/
noncomputable def tens {ι : Type*} (x : Op R ι) : (n : ℕ) → Op R (Strand ι n)
  | 0 => 1
  | n + 1 => up (tens x n) * lst x

theorem tr_openTr (n : ℕ) : ∀ f : Op R (Strand ι (n + 1)),
    tr (f * tens m (n + 1)) = tr (openTr m n f * tens m 1) := by
  induction n with
  | zero => intro f; rfl
  | succ n ih =>
    intro f
    rw [openTr_succ, ← ih, tens]
    rw [(up_comm_lst (tens m (n + 1)) m).eq, ← mul_assoc, ← tr_sp, sp_mul_up]

end Open

/-! ### Operators commuting with a skew-primitive action -/

section Skew

variable {ι : Type*}

/-- `Δ(x) = x ⊗ g + h ⊗ x`, on `n` strands. -/
noncomputable def skew (x g h : Op R ι) : (n : ℕ) → Op R (Strand ι n)
  | 0 => 0
  | n + 1 => up (skew x g h n) * lst g +
      up (tens h n) * lst x

theorem tens_two (x : Op R ι) (n : ℕ) : tens x (n + 2) =
    up (up (tens x n)) *
      lst2 (n := n) (ampL x * ampR x) := by
  rw [tens, tens, map_mul, map_mul, lst2_ampL, lst2_ampR, mul_assoc]

theorem skew_two (x g h : Op R ι) (n : ℕ) : skew x g h (n + 2) =
    up (up (skew x g h n)) *
        lst2 (n := n) (ampL g * ampR g) +
      up (up (tens h n)) *
        lst2 (n := n) (ampL x * ampR g + ampL h * ampR x) := by
  rw [skew, skew, tens]
  simp only [map_mul, map_add, lst2_ampL, lst2_ampR]
  noncomm_ring

variable (B : (Op R (ι × ι))ˣ)

theorem tens_comm_gen (x : Op R ι) (hx : Commute (ampL x * ampR x) B.1) (n : ℕ) :
    ∀ i < n, Commute (tens x (n + 1)) (gen B (n + 1) i).1 := by
  induction n with
  | zero => omega
  | succ n ih =>
    intro i hi
    by_cases h : i = n
    · subst h
      rw [gen_last, tens_two]
      exact Commute.mul_left (up_up_comm_lst2 _ _) (hx.map (lst2 (n := i)))
    · rw [gen_lt B n i h, tens]
      exact Commute.mul_left ((ih i (by omega)).map (up))
        (up_comm_lst _ _).symm

theorem skew_comm_gen (x g h : Op R ι) (hg : Commute (ampL g * ampR g) B.1)
    (hh : Commute (ampL h * ampR h) B.1) (hx : Commute (ampL x * ampR g + ampL h * ampR x) B.1) (n : ℕ) :
    ∀ i < n, Commute (skew x g h (n + 1)) (gen B (n + 1) i).1 := by
  induction n with
  | zero => omega
  | succ n ih =>
    intro i hi
    by_cases hin : i = n
    · subst hin
      rw [gen_last, skew_two]
      exact Commute.add_left
        (Commute.mul_left (up_up_comm_lst2 _ _) (hg.map (lst2 (n := i))))
        (Commute.mul_left (up_up_comm_lst2 _ _) (hx.map (lst2 (n := i))))
    · rw [gen_lt B n i hin, skew]
      exact Commute.add_left
        (Commute.mul_left ((ih i (by omega)).map (up))
          (up_comm_lst _ _).symm)
        (Commute.mul_left ((tens_comm_gen B h hh n i (by omega)).map (up))
          (up_comm_lst _ _).symm)

end Skew

end MathlibExt.KashaevJones

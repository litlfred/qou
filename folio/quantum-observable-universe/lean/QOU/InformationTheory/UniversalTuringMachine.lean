import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Computability.Halting
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Option
import Mathlib.Data.Finite.Prod
import Mathlib.Computability.TuringMachine.StackTuringMachine

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# A universal Turing machine with finitely many states

First layer of `prop:reeb-turing-completeness-classical`. Mathlib compiles partial
recursive functions to stack machines, to tape machines, and to Post-Turing machines
(`Turing.TM0`). Here the compilation is carried out for one fixed program, the one that runs
the `n`-th partial recursive code on input `0`. The result is a single Post-Turing machine
whose alphabet and state set are finite, together with a computable encoding of `n` as an
input word, that halts on the word of `n` exactly when the `n`-th code halts on `0`.

* `exists_universal_toPartrec`: the program.
* `exists_TM0`: the Post-Turing machine, supported on finitely many states.
* `primrec_trNat_map`: binary digits are primitive recursive, so the input word is computable.
* `exists_universal_machine`: the machine with alphabet and states of the form `Fin (k + 1)`.
-/

open Turing Turing.PartrecToTM2

namespace QOU.InformationTheory

open Nat.Partrec (Code)

/-- One program `U` whose halting on input `[n]` is the halting of the `n`-th partial recursive
code on input `0`. -/
theorem exists_universal_toPartrec :
    ∃ U : ToPartrec.Code, ∀ n : ℕ, (U.eval [n]).Dom ↔ (Code.eval (Denumerable.ofNat Code n) 0).Dom := by
  have hp : Partrec fun n : ℕ => Code.eval (Denumerable.ofNat Code n) 0 :=
    Code.eval_part.comp (Computable.ofNat Code) (Computable.const 0)
  have hv : Nat.Partrec' fun v : List.Vector ℕ 1 => Code.eval (Denumerable.ofNat Code v.head) 0 :=
    Nat.Partrec'.part_iff₁.2 hp
  obtain ⟨U, hU⟩ := ToPartrec.Code.exists_code hv
  refine ⟨U, fun n => ?_⟩
  have := hU ⟨[n], rfl⟩
  have h2 : U.eval [n] = pure <$> Code.eval (Denumerable.ofNat Code n) 0 := this
  rw [h2]; rfl

/-- The input word of `n` on the tape of the compiled machine. -/
def inputWord (n : ℕ) : List (TM2to1.Γ' K' (fun _ => Γ')) :=
  TM2to1.trInit K'.main (trList [n])

/-- Every program is run by a Post-Turing machine that uses finitely many states. -/
theorem exists_TM0 (U : ToPartrec.Code) :
    ∃ (Λ : Type) (_ : Inhabited Λ) (M : TM0.Machine (TM2to1.Γ' K' (fun _ => Γ')) Λ) (S : Finset Λ),
      TM0.Supports M ↑S ∧ ∀ n, (TM0.eval M (inputWord n)).Dom ↔ (U.eval [n]).Dom := by
  letI : Inhabited Λ' := ⟨trNormal U Cont'.halt⟩
  refine ⟨_, inferInstance, TM1to0.tr (TM2to1.tr tr), _,
    TM1to0.tr_supports _ (TM2to1.tr_supports _ (tr_supports U Cont'.halt)), fun n => ?_⟩
  rw [TM1to0.tr_eval, inputWord]
  erw [TM2to1.tr_eval_dom]
  have h := PartrecToTM2.tr_eval U [n]
  have hi : (TM2.init K'.main (trList [n]) : Cfg') = PartrecToTM2.init U [n] := by
    unfold TM2.init PartrecToTM2.init
    congr 1
    funext k; cases k <;> rfl
  unfold TM2.eval
  change (StateTransition.eval (TM2.step tr) _).Dom ↔ _
  rw [hi, h]; rfl


/-- The binary encoding of `n` satisfies the division-by-two recursion. -/
theorem trNat_eq (n : ℕ) : trNat n =
    if n = 0 then [] else (if n % 2 = 0 then Γ'.bit0 else Γ'.bit1) :: trNat (n / 2) := by
  induction n using Nat.binaryRec' with
  | zero => simp [trNat, trNum]
  | bit b n h _ =>
    have hdiv : Nat.bit b n / 2 = n := by cases b <;> (simp [Nat.bit]; try omega)
    rw [hdiv]
    have key : ∀ m : Num, trNum (Num.bit1 m) = Γ'.bit1 :: trNum m := by
      intro m; cases m <;> rfl
    have key0 : ∀ m : Num, m ≠ 0 → trNum (Num.bit0 m) = Γ'.bit0 :: trNum m := by
      intro m hm; cases m
      · exact absurd rfl hm
      · rfl
    cases b
    · have hn : n ≠ 0 := fun h0 => by simpa using h h0
      have h2 : Nat.bit false n % 2 = 0 := by simp [Nat.bit]
      have h3 : Nat.bit false n ≠ 0 := by simp [Nat.bit, hn]
      rw [if_neg h3, if_pos h2]
      unfold trNat
      rw [show ((Nat.bit false n : ℕ) : Num) = Num.bit0 (n : Num) from
        Num.to_nat_inj.1 (by rw [Num.to_of_nat, Num.cast_bit0, Num.to_of_nat]; simp [Nat.bit])]
      exact key0 _ (by
        intro h0
        apply hn
        have := congrArg (fun x : Num => (x : ℕ)) h0
        simpa using this)
    · have h2 : ¬ Nat.bit true n % 2 = 0 := by simp [Nat.bit]
      have h3 : Nat.bit true n ≠ 0 := by simp [Nat.bit]
      rw [if_neg h3, if_neg h2]
      unfold trNat
      rw [show ((Nat.bit true n : ℕ) : Num) = Num.bit1 (n : Num) from
        Num.to_nat_inj.1 (by rw [Num.to_of_nat, Num.cast_bit1, Num.to_of_nat]; simp [Nat.bit])]
      exact key _

/-- Binary digits, relabelled by any map into a coded type, are primitive recursive in `n`. -/
theorem primrec_trNat_map {β : Type} [Primcodable β] (g : Γ' → β) :
    Primrec fun n : ℕ => (trNat n).map g := by
  have hstep : Primrec₂ fun (_ : Unit) (l : List (List β)) =>
      (some (if l.length = 0 then ([] : List β) else
        (if l.length % 2 = 0 then g Γ'.bit0 else g Γ'.bit1) :: (l[l.length / 2]?).getD []) :
        Option (List β)) := by
    have hl : Primrec fun p : Unit × List (List β) => p.2.length :=
      Primrec.list_length.comp Primrec.snd
    refine Primrec.option_some.comp (Primrec.ite (Primrec.eq.comp hl (Primrec.const 0))
      (Primrec.const _) (Primrec.list_cons.comp
        (Primrec.ite (Primrec.eq.comp (Primrec.nat_mod.comp hl (Primrec.const 2)) (Primrec.const 0))
          (Primrec.const _) (Primrec.const _))
        (Primrec.option_getD.comp (Primrec.list_getElem?.comp Primrec.snd
          (Primrec.nat_div.comp hl (Primrec.const 2))) (Primrec.const []))))
  have := Primrec.nat_strong_rec (fun (_ : Unit) n => (trNat n).map g) hstep (fun _ n => by
    simp only [List.length_map, List.length_range, Option.some.injEq]
    conv_rhs => rw [trNat_eq]
    by_cases h0 : n = 0
    · simp [h0]
    · have hlt : n / 2 < n := Nat.div_lt_self (Nat.pos_of_ne_zero h0) one_lt_two
      by_cases h1 : n % 2 = 0 <;> simp [h0, h1, hlt])
  exact this.comp (Primrec.const ()) Primrec.id

/-- The input word is the marked separator followed by the reversed binary digits of `n`. -/
theorem inputWord_map {β : Type} (f : TM2to1.Γ' K' (fun _ => Γ') → β) (n : ℕ) :
    (inputWord n).map f =
      f (true, Function.update (fun _ => none) K'.main (some Γ'.cons)) ::
        ((trNat n).map fun a => f (false, Function.update (fun _ => none) K'.main (some a))).reverse := by
  simp only [inputWord, TM2to1.trInit, trList, List.reverse_append, List.reverse_cons,
    List.reverse_nil, List.nil_append, List.singleton_append, List.map_cons, List.headI_cons,
    List.tail_cons, List.map_reverse, List.map_map, Function.comp_def, List.append_nil]

instance : Finite K' :=
  Finite.of_injective (fun k : K' => match k with
    | .main => (0 : Fin 4) | .rev => 1 | .aux => 2 | .stack => 3) (by
      intro a b h; cases a <;> cases b <;> simp_all)

instance : Finite (TM2to1.Γ' K' (fun _ => Γ')) :=
  inferInstanceAs (Finite (Bool × (K' → Option Γ')))

/-- A finite pointed type is some `Fin (b + 1)` with base point `0`. -/
theorem exists_equiv_fin_pointed (α : Type*) [Inhabited α] [Finite α] :
    ∃ (b : ℕ) (e : α ≃ Fin (b + 1)), e default = 0 := by
  obtain ⟨n, ⟨e⟩⟩ := Finite.exists_equiv_fin α
  cases n with
  | zero => exact (e default).elim0
  | succ b => exact ⟨b, e.trans (Equiv.swap (e default) 0), by simp⟩

/-- **A universal machine with finite alphabet and finitely many states.** Its input words are
computable, and it halts on the word of `n` exactly when the `n`-th partial recursive code halts
on input `0`. -/
theorem exists_universal_machine :
    ∃ (a b : ℕ) (M : TM0.Machine (Fin (b + 1)) (Fin (a + 1))) (w : ℕ → List (Fin (b + 1))),
      Computable w ∧
      ∀ n, (TM0.eval M (w n)).Dom ↔ (Code.eval (Denumerable.ofNat Code n) 0).Dom := by
  obtain ⟨U, hU⟩ := exists_universal_toPartrec
  obtain ⟨Λ, _, M, S, hS, hM⟩ := exists_TM0 U
  obtain ⟨b, e, he⟩ := exists_equiv_fin_pointed (TM2to1.Γ' K' (fun _ => Γ'))
  letI : Inhabited S := ⟨⟨default, hS.1⟩⟩
  obtain ⟨a, s, hs⟩ := exists_equiv_fin_pointed S
  have hinj : Function.Injective fun i => ((s.symm i : S) : Λ) :=
    Subtype.val_injective.comp s.symm.injective
  obtain ⟨g₁, hg₁⟩ := hinj.hasLeftInverse
  let f₁ : PointedMap (TM2to1.Γ' K' (fun _ => Γ')) (Fin (b + 1)) := ⟨e, he⟩
  let f₂ : PointedMap (Fin (b + 1)) (TM2to1.Γ' K' (fun _ => Γ')) :=
    ⟨e.symm, e.symm_apply_eq.2 he.symm⟩
  have hd : (s.symm (s default) : Λ) = default := by rw [Equiv.symm_apply_apply]; rfl
  let g₁' : PointedMap Λ (Fin (a + 1)) := ⟨g₁, by
    have := hg₁ (s default)
    simp only [hd] at this
    rw [this]; exact hs⟩
  refine ⟨a, b, M.map f₁ f₂ g₁' fun i => ((s.symm i : S) : Λ), fun n => (inputWord n).map f₁,
    ?_, fun n => ?_⟩
  · simp only [inputWord_map]
    exact (Primrec.list_cons.comp (Primrec.const _)
      (Primrec.list_reverse.comp (primrec_trNat_map _))).to_comp
  · rw [← hU n, ← hM n]
    have hr := TM0.Machine.map_respects M f₁ f₂ g₁' (fun i => ((s.symm i : S) : Λ)) hS
      (fun x => e.symm_apply_apply x) (fun q hq => by
        have := hg₁ (s ⟨q, hq⟩)
        simp only [Equiv.symm_apply_apply] at this
        change ((s.symm (g₁ q) : S) : Λ) = q
        rw [this, Equiv.symm_apply_apply])
    have := StateTransition.tr_eval_dom hr (a₁ := TM0.init (inputWord n)) ⟨hS.1, rfl⟩
    rw [TM0.map_init f₁ g₁'] at this
    exact this

end QOU.InformationTheory

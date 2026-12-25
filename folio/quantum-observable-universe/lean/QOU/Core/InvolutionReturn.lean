import Mathlib.Data.Fintype.EquivFin
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Logic.Function.Iterate

/-!
# QOU.Core.InvolutionReturn — two involutions and the first return to a common stopping set

Let `P` and `F` be involutions of a finite set `X` and `S ⊆ X` a set of points fixed by `F`.
Starting from `x ∈ S`, apply `P`; if the result is not in `S`, apply `F` and then `P` again, and
so on until a point of `S` is reached. The path always ends (`exists_run_mem`), running it from
its end gives back its start (`ret_ret`), and, if `P` has no fixed point and `F` fixes only
points of `S` along the path, it never ends where it started (`ret_ne_self`).

This is the bookkeeping behind crushing tetrahedra in a face pairing: `P` is the face pairing,
`F` passes through a crushed tetrahedron, and `S` is the set of faces of the tetrahedra kept.
-/

set_option autoImplicit false

namespace QOU.Core.InvolutionReturn

variable {X : Type*}

/-- `P (F P)ⁿ x`: the point reached after passing `n` times through `F`. -/
def run (P F : X → X) (n : ℕ) (x : X) : X := (P ∘ F)^[n] (P x)

variable {P F : X → X}

theorem run_zero (x : X) : run P F 0 x = P x := rfl

theorem run_succ (n : ℕ) (x : X) : run P F (n + 1) x = P (F (run P F n x)) := by
  simp only [run, Function.iterate_succ_apply', Function.comp_apply]

/-- The start of a run, moved along it, shortens it. -/
theorem run_succ' (n : ℕ) (x : X) : run P F (n + 1) x = run P F n (F (P x)) := by
  simp only [run, Function.iterate_succ_apply, Function.comp_apply]

/-- **A run backwards**: from the end of a run of length `m + j`, a run of length `j` leads to
the point that comes after `F` at step `m`. -/
theorem run_back (hP : Function.Involutive P) (hF : Function.Involutive F) (m j : ℕ) (x : X) :
    run P F j (run P F (m + j + 1) x) = F (run P F m x) := by
  induction j generalizing m with
  | zero => rw [run_zero, Nat.add_zero, run_succ, hP]
  | succ j ih => rw [run_succ, show m + (j + 1) + 1 = (m + 1) + j + 1 by omega, ih, hF, run_succ,
      hP]

/-- Every run is an involution. -/
theorem run_run (hP : Function.Involutive P) (hF : Function.Involutive F) (m : ℕ) (x : X) :
    run P F m (run P F m x) = x := by
  cases m with
  | zero => rw [run_zero, run_zero, hP]
  | succ m =>
    have h := run_back hP hF 0 m x
    rw [Nat.zero_add] at h
    rw [run_succ, h, hF, run_zero, hP]

/-- **The path ends**: from a point of `S` some run leads into `S`. -/
theorem exists_run_mem [Finite X] (hP : Function.Involutive P) (hF : Function.Involutive F)
    {S : X → Prop} (hS : ∀ x, S x → F x = x) {x : X} (hx : S x) : ∃ n, S (run P F n x) := by
  let σ : Equiv.Perm X := (hF.toPerm F).trans (hP.toPerm P)
  obtain ⟨m, hm⟩ : ∃ m, orderOf σ = m + 1 :=
    ⟨orderOf σ - 1, by have := (isOfFinOrder_of_finite σ).orderOf_pos; omega⟩
  refine ⟨m, ?_⟩
  have h : run P F m x = x := by
    have h1 : (P ∘ F)^[m + 1] x = x := by
      have h2 := congrArg (fun τ : Equiv.Perm X => τ x) (pow_orderOf_eq_one σ)
      rw [hm] at h2
      exact (congrFun (Equiv.Perm.iterate_eq_pow σ (m + 1)) x).trans h2
    rwa [Function.iterate_succ_apply, Function.comp_apply, hS x hx] at h1
  rw [h]; exact hx

section Return

variable [Finite X] {S : X → Prop} [DecidablePred S] (hP : Function.Involutive P)
  (hF : Function.Involutive F) (hS : ∀ x, S x → F x = x)

/-- The number of passages through `F` before the path from `x ∈ S` returns to `S`. -/
def steps (x : X) (hx : S x) : ℕ := Nat.find (exists_run_mem hP hF hS hx)

/-- The first return of the path from `x ∈ S` to `S`. -/
def ret (x : X) (hx : S x) : X := run P F (steps hP hF hS x hx) x

theorem ret_mem (x : X) (hx : S x) : S (ret hP hF hS x hx) :=
  Nat.find_spec (exists_run_mem hP hF hS hx)

theorem not_mem_of_lt {x : X} {hx : S x} {j : ℕ} (hj : j < steps hP hF hS x hx) :
    ¬ S (run P F j x) := Nat.find_min (exists_run_mem hP hF hS hx) hj

/-- The path back is as long as the path there. -/
theorem steps_ret (hSF : ∀ x, S (F x) ↔ S x) (x : X) (hx : S x) :
    steps hP hF hS _ (ret_mem hP hF hS x hx) = steps hP hF hS x hx := by
  refine (Nat.find_eq_iff _).2 ⟨?_, fun j hj => ?_⟩
  · rw [ret, run_run hP hF]; exact hx
  · obtain ⟨m, hm⟩ : ∃ m, steps hP hF hS x hx = m + j + 1 :=
      ⟨steps hP hF hS x hx - j - 1, by omega⟩
    rw [ret, hm, run_back hP hF, hSF]
    exact not_mem_of_lt hP hF hS (by omega)

/-- **Running the path from its end gives back its start.** -/
theorem ret_ret (hSF : ∀ x, S (F x) ↔ S x) (x : X) (hx : S x) :
    ret hP hF hS _ (ret_mem hP hF hS x hx) = x := by
  rw [ret, steps_ret hP hF hS hSF, ret, run_run hP hF]

omit [Finite X] in
/-- A property kept by `P` and `F` holds along the path. -/
theorem run_good {good : X → Prop} (hgP : ∀ x, good x → good (P x))
    (hgF : ∀ x, good x → good (F x)) {x : X} (hx : good x) (n : ℕ) : good (run P F n x) := by
  induction n with
  | zero => exact hgP _ hx
  | succ n ih => rw [run_succ]; exact hgP _ (hgF _ ih)

/-- **The path does not end where it started**, if `P` has no fixed point and `F` fixes no
good point outside `S`. -/
theorem ret_ne_self {good : X → Prop} (hgP : ∀ x, good x → good (P x))
    (hgF : ∀ x, good x → good (F x)) (hgS : ∀ x, good x → F x = x → S x) (hPne : ∀ x, P x ≠ x)
    (x : X) (hx : S x) (hgx : good x) : ret hP hF hS x hx ≠ x := by
  intro h
  rw [ret] at h
  obtain ⟨r, hr | hr⟩ : ∃ r, steps hP hF hS x hx = 2 * r ∨ steps hP hF hS x hx = 2 * r + 1 :=
    ⟨steps hP hF hS x hx / 2, by omega⟩
  · cases r with
    | zero => rw [hr] at h; exact hPne x h
    | succ r =>
      have hb := run_back hP hF r (r + 1) x
      rw [show r + (r + 1) + 1 = 2 * (r + 1) by omega, ← hr, h, run_succ] at hb
      exact hPne _ hb
  · have hb := run_back hP hF r r x
    rw [show r + r + 1 = 2 * r + 1 by omega, ← hr, h] at hb
    exact not_mem_of_lt hP hF hS (by omega) (hgS _ (run_good hgP hgF hgx r) hb.symm)

end Return

end QOU.Core.InvolutionReturn

import L6.Defs
import Mathlib.Tactic
open QOU.BraidsAndKnots.RationalAssociator.U4NF
namespace L6
open BT

def decW : ℕ → ℕ → List (Fin 3)
  | 0, _ => []
  | k + 1, n => if n = 0 then [] else decW k (n / 4) ++ [Fin.ofNat 3 (n % 4 - 1)]
def decM (n : ℕ) : Mono := (decW 8 (n / 65536), decW 8 (n % 65536))
/-- Decode `k` terms packed in one number: per term a `2^64` key digit and a `2^128` zigzag
coefficient digit. -/
def decN : ℕ → ℕ → Poly
  | 0, _ => []
  | k + 1, n =>
    let z := (n / 18446744073709551616) % 340282366920938463463374607431768211456
    let c : ℤ := if z % 2 = 0 then ((z / 2 : ℕ) : ℤ) else -(((z / 2 : ℕ) : ℤ) + 1)
    (decM (n % 18446744073709551616), c) ::
      decN k (n / 6277101735386680763835789423207666416102355444464034512896)

def encW (w : List (Fin 3)) : ℕ := w.foldl (fun a i => 4 * a + i.val + 1) 0
def zig (c : ℤ) : ℕ := if c ≥ 0 then 2 * c.toNat else 2 * (-c - 1).toNat + 1
def encN (p : Poly) : ℕ :=
  p.foldr (fun (m, c) acc => (encW m.1 * 65536 + encW m.2) +
    18446744073709551616 * (zig c + 340282366920938463463374607431768211456 * acc)) 0

section
variable {R : Type*} [Ring R] {A T : Fin 3 → R}

/-- A Lie word evaluated in a ring (commutator brackets). -/
def evBT (x y : R) : BT → R
  | X => x
  | Y => y
  | br u v => evBT x y u * evBT x y v - evBT x y v * evBT x y u

theorem stepP (l : Poly) (s len t : ℕ) (h : s + len = t) :
    ev A T (l.drop s) = ev A T ((l.drop s).take len) + ev A T (l.drop t) := by
  rw [← ev_append, ← h, ← List.drop_drop, List.take_append_drop]

theorem ev_drop_end (l : Poly) (t : ℕ) (h : l.length ≤ t) : ev A T (l.drop t) = 0 := by
  rw [List.drop_eq_nil_of_le h]; rfl

theorem ev_drop0 (l : Poly) : ev A T l = ev A T (l.drop 0) := by rw [List.drop_zero]
end
end L6

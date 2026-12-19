import QOU.BraidsAndKnots.RationalAssociator.U4NormalFormSort
import QOU.BraidsAndKnots.RationalAssociator.NaturalDenominators
open QOU.BraidsAndKnots.RationalAssociator.U4NF QOU.BraidsAndKnots.RationalAssociator.Natural
namespace Q6
def onePoly : Poly := [(([], []), 1)]
def wordPoly (N : ℕ) (px py : Poly) : List Char → Poly
  | [] => onePoly
  | ch :: s => mulS N (if ch = 'X' then px else py) (wordPoly N px py s)
def evalPoly (N : ℕ) (px py : Poly) : List (ℤ × String) → Poly
  | [] => []
  | (k, s) :: L => scaleP k (wordPoly N px py s.toList) ++ evalPoly N px py L
def scaleL (k : ℤ) : List (ℤ × String) → List (ℤ × String)
  | [] => []
  | (c, s) :: L => (k * c, s) :: scaleL k L
def Lall : List (ℤ × String) :=
  [(2903040, "")] ++ scaleL (2903040 / 24) numDeg2 ++ scaleL (2903040 / 5760) numDeg4 ++ numDeg6
def P12 : Poly := [(([], [2]), 1), (([], [0]), -1), (([], [1]), -1)]
def P13 : Poly := [(([], [0]), 1)]
def P23 : Poly := [(([], [1]), 1)]
def P24 : Poly := [(([1], []), 1)]
def P34 : Poly := [(([2], []), 1)]
/-- The five pentagon factors `2903040 · Φ(x, y)` at the substitutions of the pentagon. -/
def subs : Fin 5 → Poly × Poly := ![(P12, P23 ++ P24), (P13 ++ P23, P34), (P23, P34),
  (P12 ++ P13, P24 ++ P34), (P12, P23)]
def decW : ℕ → ℕ → List (Fin 3)
  | 0, _ => []
  | k+1, n => if n = 0 then [] else decW k (n / 4) ++ [Fin.ofNat 3 (n % 4 - 1)]
def decM (n : ℕ) : Mono := (decW 8 (n / 65536), decW 8 (n % 65536))
def decP : List (ℤ × ℕ) → Poly
  | [] => []
  | (c, n) :: L => (decM n, c) :: decP L
def encW (w : List (Fin 3)) : ℕ := w.foldl (fun a i => 4 * a + i.val + 1) 0
def encP (p : Poly) : List (ℤ × ℕ) := p.map fun (m, c) => (c, encW m.1 * 65536 + encW m.2)
def chunk (n k : ℕ) {α} (l : List α) : List α := (l.drop (n * k)).take n
def decN : ℕ → ℕ → Poly
  | 0, _ => []
  | k + 1, n =>
    let z := (n / 18446744073709551616) % 18446744073709551616
    let c : ℤ := if z % 2 = 0 then ((z / 2 : ℕ) : ℤ) else -(((z / 2 : ℕ) : ℤ) + 1)
    (decM (n % 18446744073709551616), c) :: decN k (n / 340282366920938463463374607431768211456)
def zig (c : ℤ) : ℕ := if c ≥ 0 then 2 * c.toNat else 2 * (-c - 1).toNat + 1
def encN (p : Poly) : ℕ := (encP p).foldr (fun (c, k) acc => k + 18446744073709551616 * (zig c + 18446744073709551616 * acc)) 0
end Q6

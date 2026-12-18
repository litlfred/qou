import Q6.Defs
open QOU.BraidsAndKnots.RationalAssociator.U4NF Q6

def budget : ℕ := 4000

def rawWord (px py : Poly) : List Char → ℕ × Poly
  | [] => (0, onePoly)
  | ch :: s =>
    let rq := rawWord px py s
    let m := mulPT 7 (if ch = 'X' then px else py) rq.2
    (rq.1 + m.length, normS m)

structure G where
  lits : Array String := #[]
  mods : Array String := #[]
  haves : Array String := #[]
  cnt : ℕ := 0

def fresh (g : IO.Ref G) : IO ℕ := do
  let s ← g.get; g.set { s with cnt := s.cnt + 1 }; return s.cnt

def newLit (g : IO.Ref G) (p : Poly) : IO String := do
  let n ← fresh g
  g.modify fun s => { s with lits := s.lits.push s!"def L{n} : ℕ := {encN p}" }
  return s!"(decN {p.length} L{n})"

def newCheck (g : IO.Ref G) (stmt : String) : IO String := do
  let n ← fresh g
  let txt := "import Q6.Lits\nopen QOU.BraidsAndKnots.RationalAssociator.U4NF Q6\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\nnamespace Q6\n" ++ s!"theorem c{n} : {stmt} := by decide +kernel\nend Q6\n"
  IO.FS.writeFile s!"src/Q6/C{n}.lean" txt
  g.modify fun s => { s with mods := s.mods.push s!"C{n}" }
  return s!"c{n}"

def newHave (g : IO.Ref G) (stmt proof : String) : IO String := do
  let n ← fresh g
  g.modify fun s => { s with haves := s.haves.push s!"  have h{n} : {stmt} := by\n{proof}" }
  return s!"h{n}"

def rnest (f : String → String) : List String → String
  | [] => "0"
  | [x] => f x
  | x :: xs => s!"{f x} + ({rnest f xs})"

def ev' (t : String) : String := s!"ev A T {t}"

/-- greedy grouping by weight -/
def groups {α} (w : α → ℕ) (xs : List α) : List (List α) :=
  let r := xs.foldl (fun (acc : List (List α) × List α × ℕ) x =>
    let (done, cur, tot) := acc
    if cur.isEmpty then (done, [x], w x)
    else if tot + w x ≤ budget then (done, cur ++ [x], tot + w x)
    else (done ++ [cur], [x], w x)) ([], [], 0)
  if r.2.1.isEmpty then r.1 else r.1 ++ [r.2.1]

/-- Sum tree: returns root term, value, and the have names to expand it top-down. -/
partial def sumTree (g : IO.Ref G) (xs : List (String × Poly × List String)) :
    IO (String × Poly × List String) := do
  match xs with
  | [x] => return x
  | _ =>
    let gs := groups (fun (x : String × Poly × List String) => x.2.1.length) xs
    let mut out := #[]
    for grp in gs do
      match grp with
      | [x] => out := out.push x
      | _ =>
        let v := normS (grp.foldr (fun x acc => x.2.1 ++ acc) [])
        let t ← newLit g v
        let c ← newCheck g s!"normS ({String.intercalate " ++ " (grp.map (·.1))}) = {t}"
        let h ← newHave g s!"{ev' t} = {rnest ev' (grp.map (·.1))}"
          s!"    rw [← {c}, ev_normS hc]; simp only [ev_append, add_assoc]"
        out := out.push (t, v, h :: (grp.foldr (fun x acc => x.2.2 ++ acc) []))
    sumTree g out.toList

def ranges {α} (xs : List (List α)) : List (ℕ × ℕ) :=
  (xs.foldl (fun (acc : List (ℕ × ℕ) × ℕ) grp => (acc.1 ++ [(acc.2, grp.length)], acc.2 + grp.length)) ([], 0)).1

def factor (g : IO.Ref G) (i : ℕ) : IO (String × Poly × String) := do
  let ii : Fin 5 := Fin.ofNat 5 i
  let (px, py) := subs ii
  let rows := Lall.map fun r => (r, (rawWord px py r.2.toList).1 + 1)
  let gs := groups (·.2) rows
  let rs := ranges gs
  let mut pieces := #[]
  let mut cs := #[]
  for (s, len) in rs do
    let v := normS (evalPoly 7 px py ((Lall.drop s).take len))
    let t ← newLit g v
    let c ← newCheck g s!"normS (evalPoly 7 (subs {i}).1 (subs {i}).2 ((Lall.drop {s}).take {len})) = {t}"
    pieces := pieces.push (t, v, ([] : List String)); cs := cs.push (s, len, c)
  let (root, val, exps) ← sumTree g pieces.toList
  let steps := String.intercalate ", " (cs.toList.map fun (s, len, _) => s!"stepL _ _ Lall {s} {len} {s+len} rfl")
  let norms := String.intercalate ", " (cs.toList.map fun (s, len, c) =>
    s!"← ev_normS hc (evalPoly 7 (subs {i}).1 (subs {i}).2 ((Lall.drop {s}).take {len})), {c}")
  let expand := if exps.isEmpty then "" else s!"    rw [{String.intercalate ", " exps}]\n"
  let h ← newHave g s!"Φv A T {i} = {ev' root}"
    (s!"    unfold Φv\n    rw [evL_drop0 _ _ Lall, {steps}, evL_drop_end _ _ Lall {Lall.length} (by decide +kernel)]\n    rw [{norms}]\n" ++ expand ++ "    all_goals abel")
  IO.println s!"factor {i}: {cs.size} pins, value {val.length} terms"
  return (root, val, h)

def product (g : IO.Ref G) (a : String × Poly) (b : String × Poly) : IO (String × Poly × String) := do
  let (at_, av) := a; let (bt, bv) := b
  let rows := av.map fun r => (r, (mulPT 7 [r] bv).length + 1)
  let gs := groups (·.2) rows
  let rs := ranges gs
  let mut pieces := #[]
  let mut cs := #[]
  for (s, len) in rs do
    let v := mulS 7 ((av.drop s).take len) bv
    let t ← newLit g v
    let c ← newCheck g s!"mulS 7 (({at_}.drop {s}).take {len}) {bt} = {t}"
    pieces := pieces.push (t, v, ([] : List String)); cs := cs.push (s, len, c)
  let (root, val, exps) ← sumTree g pieces.toList
  let steps := String.intercalate ", " (cs.toList.map fun (s, len, _) => s!"stepP {at_} {s} {len} {s+len} rfl")
  let muls := String.intercalate ", " (cs.toList.map fun (s, len, c) =>
    s!"← ev_mulS hT hc hz (({at_}.drop {s}).take {len}) {bt}, {c}")
  let expand := if exps.isEmpty then "" else s!"    rw [{String.intercalate ", " exps}]\n"
  let h ← newHave g s!"{ev' at_} * {ev' bt} = {ev' root}"
    (s!"    rw [ev_drop0 {at_}, {steps}, ev_drop_end {at_} {av.length} (by decide +kernel)]\n    simp only [add_zero, add_mul, zero_mul]\n    rw [{muls}]\n" ++ expand ++ "    all_goals abel")
  IO.println s!"product: {cs.size} row groups, value {val.length} terms"
  return (root, val, h)

def main : IO Unit := do
  let g ← IO.mkRef ({} : G)
  let mut fs := #[]
  let mut fh := #[]
  for i in [0, 1, 2, 3, 4] do
    let (t, v, h) ← factor g i
    fs := fs.push (t, v); fh := fh.push h
  let (st, sv, p01) ← product g fs[0]! fs[1]!
  let (et, ev_, p23) ← product g fs[2]! fs[3]!
  let (rt, rv, p34) ← product g (et, ev_) fs[4]!
  let cfin ← newCheck g s!"normS (scaleP 2903040 {st} ++ negP {rt}) = []"
  IO.println s!"final defect check: {(normS (scaleP 2903040 sv ++ negP rv)).length} terms (want 0)"
  let s ← g.get
  IO.FS.writeFile "src/Q6/Lits.lean" ("import Q6.Asm\nnamespace Q6\n" ++ String.intercalate "\n" s.lits.toList ++ "\nend Q6\n")
  let imports := String.intercalate "\n" (s.mods.toList.map (s!"import Q6.{·}"))
  let body := s!"
open QOU.BraidsAndKnots.RationalAssociator.U4NF
namespace Q6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
section
variable \{R : Type*} [Ring R] \{A T : Fin 3 → R}
  (hT : ∀ g i, T g * A i - A i * T g = evW A (dLetter g i))
  (hc : ∀ g, g ≠ 2 → Commute (T 2) (T g))
  (hz : ∀ m₁ m₂ : Mono, 7 ≤ degM m₁ + degM m₂ → evM A T m₁ * evM A T m₂ = 0)
include hT hc hz in
/-- **Degree-6 pentagon, evaluated form**: with `Φ = (1/2903040)·Lall`, in any ring with the
`U(𝔱₄)` commutation rules where products of degree `≥ 7` vanish. -/
theorem pentagon_ev :
    (2903040 : R) * (Φv A T 0 * Φv A T 1) = Φv A T 2 * Φv A T 3 * Φv A T 4 := by
{String.intercalate "\n" s.haves.toList}
  rw [{String.intercalate ", " fh.toList}, {p01}, {p23}, {p34}]
  have hfin := congrArg (ev A T) {cfin}
  rw [ev_normS hc, ev_append, ev_scaleP, ev_negP] at hfin
  have h2 : ((2903040 : ℤ) : R) * {ev' st} = {ev' rt} := by
    rw [← sub_eq_zero, sub_eq_add_neg]; exact hfin
  simpa using h2
end
end Q6
"
  IO.FS.writeFile "src/Q6/Assemble.lean" (imports ++ "\nimport Q6.Asm\n" ++ body)
  IO.FS.writeFile "checks.txt" (String.intercalate "\n" s.mods.toList)
  IO.println s!"{s.mods.size} checks, {s.lits.size} literals, {s.haves.size} haves"

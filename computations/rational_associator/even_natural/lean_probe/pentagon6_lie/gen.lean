import L6.Grade
open QOU.BraidsAndKnots.RationalAssociator.U4NF L6

def budget : ℕ := 3000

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
  IO.FS.writeFile s!"src/L6/C{n}.lean" ("import L6.Lits\nopen QOU.BraidsAndKnots.RationalAssociator.U4NF L6\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\nnamespace L6\n" ++ s!"theorem c{n} : {stmt} := by decide +kernel\nend L6\n")
  g.modify fun s => { s with mods := s.mods.push s!"C{n}" }
  return s!"c{n}"
def newHave (g : IO.Ref G) (stmt proof : String) : IO String := do
  let n ← fresh g
  g.modify fun s => { s with haves := s.haves.push s!"  have h{n} : {stmt} := by\n{proof}" }
  return s!"h{n}"
def ev' (t : String) : String := s!"ev A T {t}"
def rnest (f : String → String) : List String → String
  | [] => "0"
  | [x] => f x
  | x :: xs => s!"{f x} + ({rnest f xs})"
def groups {α} (w : α → ℕ) (xs : List α) : List (List α) :=
  let r := xs.foldl (fun (acc : List (List α) × List α × ℕ) x =>
    let (done, cur, tot) := acc
    if cur.isEmpty then (done, [x], w x)
    else if tot + w x ≤ budget then (done, cur ++ [x], tot + w x)
    else (done ++ [cur], [x], w x)) ([], [], 0)
  if r.2.1.isEmpty then r.1 else r.1 ++ [r.2.1]
def ranges {α} (xs : List (List α)) : List (ℕ × ℕ) :=
  (xs.foldl (fun (acc : List (ℕ × ℕ) × ℕ) grp => (acc.1 ++ [(acc.2, grp.length)], acc.2 + grp.length)) ([], 0)).1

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

/-- have: ev P * ev Q = ev R -/
def product (g : IO.Ref G) (pt : String) (pv : Poly) (qt : String) (qv : Poly) :
    IO (String × Poly × String) := do
  let rows := pv.map fun r => (r, (mulPT 7 [r] qv).length + qv.length / 20 + 1)
  let gs := groups (·.2) rows
  let rs := ranges gs
  let v := mulS 7 pv qv
  if rs.length == 1 then
    let t ← newLit g v
    let c ← newCheck g s!"mulS 7 {pt} {qt} = {t}"
    let h ← newHave g s!"{ev' pt} * {ev' qt} = {ev' t}" s!"    rw [← {c}, ev_mulS hT hc hz]"
    return (t, v, h)
  let mut pieces := #[]
  let mut cs := #[]
  for (s, len) in rs do
    let pv' := mulS 7 ((pv.drop s).take len) qv
    let t ← newLit g pv'
    let c ← newCheck g s!"mulS 7 (({pt}.drop {s}).take {len}) {qt} = {t}"
    pieces := pieces.push (t, pv', ([] : List String)); cs := cs.push (s, len, c)
  let (root, val, exps) ← sumTree g pieces.toList
  let steps := String.intercalate ", " (cs.toList.map fun (s, len, _) => s!"stepP {pt} {s} {len} {s+len} rfl")
  let muls := String.intercalate ", " (cs.toList.map fun (s, len, c) =>
    s!"← ev_mulS hT hc hz (({pt}.drop {s}).take {len}) {qt}, {c}")
  let expand := if exps.isEmpty then "" else s!"    rw [{String.intercalate ", " exps}]\n"
  let h ← newHave g s!"{ev' pt} * {ev' qt} = {ev' root}"
    (s!"    rw [ev_drop0 {pt}, {steps}, ev_drop_end {pt} {pv.length} (by decide +kernel)]\n    simp only [add_zero, add_mul, zero_mul]\n    rw [{muls}]\n" ++ expand ++ "    all_goals abel")
  return (root, val, h)

def btStr : BT → String
  | .X => "BT.X" | .Y => "BT.Y" | .br u v => s!"(BT.br {btStr u} {btStr v})"

/-- returns term, value, have name proving `evBT X0 Y0 t = ev term` -/
partial def tree (g : IO.Ref G) (memo : IO.Ref (List (String × (String × Poly × String))))
    (i : ℕ) (xv yv : Poly) : BT → IO (String × Poly × String)
  | .X => return (s!"(subs {i}).1", xv, "evBT.eq_1")
  | .Y => return (s!"(subs {i}).2", yv, "evBT.eq_2")
  | .br u v => do
    let key := btStr (.br u v)
    match (← memo.get).lookup key with
    | some r => return r
    | none =>
      let (ut, uv, hu) ← tree g memo i xv yv u
      let (vt, vv, hv) ← tree g memo i xv yv v
      let (r1, v1, h1) ← product g ut uv vt vv
      let (r2, v2, h2) ← product g vt vv ut uv
      let nv := normS (v1 ++ negP v2)
      let nt ← newLit g nv
      let c ← newCheck g s!"normS ({r1} ++ negP {r2}) = {nt}"
      let X0 := s!"(ev A T (subs {i}).1)"; let Y0 := s!"(ev A T (subs {i}).2)"
      let h ← newHave g s!"evBT {X0} {Y0} {key} = {ev' nt}"
        s!"    rw [evBT.eq_3, {hu}, {hv}, {h1}, {h2}, ← {c}, ev_normS hc, ev_append, ev_negP, sub_eq_add_neg]"
      let r := (nt, nv, h)
      memo.modify fun m => (key, r) :: m
      return r

def main : IO Unit := do
  let g ← IO.mkRef ({} : G)
  let mut bl : Array (Array String) := #[#[], #[], #[]]
  let mut bh : Array String := #[]
  for i in [0, 1, 2, 3, 4] do
    let ii : Fin 5 := Fin.ofNat 5 i
    let (xv, yv) := subs ii
    let memo ← IO.mkRef ([] : List (String × (String × Poly × String)))
    let mut k := 0
    for (nm, L) in [("B2T", B2T), ("B4T", B4T), ("B6T", B6T)] do
      let mut parts := #[]
      let mut hs := #[]
      for (m, t) in L do
        let (tt, tv, th) ← tree g memo i xv yv t
        parts := parts.push (m, tt, tv); hs := hs.push th
      let v := normS (parts.toList.foldr (fun (m, _, tv) acc => scaleP m tv ++ acc) [])
      let lt ← newLit g v
      let c ← newCheck g s!"normS ({String.intercalate " ++ " (parts.toList.map fun (m, tt, _) => s!"scaleP ({m}) {tt}")}) = {lt}"
      let X0 := s!"(ev A T (subs {i}).1)"; let Y0 := s!"(ev A T (subs {i}).2)"
      let h ← newHave g s!"{ev' lt} = evL {X0} {Y0} {nm}"
        (s!"    rw [← {c}, ev_normS hc]\n    simp only [ev_append, ev_scaleP, {nm}, evL, add_zero]\n    rw [{String.intercalate ", " (hs.toList.map (s!"← {·}"))}]\n    all_goals abel")
      bl := bl.modify k (·.push lt); bh := bh.push h
      k := k + 1
  let vec (a : Array String) := s!"![{String.intercalate ", " a.toList}]"
  let s ← g.get
  IO.FS.writeFile "src/L6/Lits.lean" ("import L6.Grade\nnamespace L6\n" ++ String.intercalate "\n" s.lits.toList ++ "\nend L6\n")
  let imports := String.intercalate "\n" (s.mods.toList.map (s!"import L6.{·}"))
  let concl := String.intercalate " ∧\n      " ((List.range 15).map fun j =>
    let k := j % 3; let i := j / 3
    s!"{ev' (bl[k]!)[i]!} = evL (ev A T (subs {i}).1) (ev A T (subs {i}).2) B{2*k+2}T")
  let body := s!"
open QOU.BraidsAndKnots.RationalAssociator.U4NF
namespace L6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
/-- The literal pieces `B₂, B₄, B₆` at the five substitutions. -/
def B2L : Fin 5 → Poly := {vec bl[0]!}
def B4L : Fin 5 → Poly := {vec bl[1]!}
def B6L : Fin 5 → Poly := {vec bl[2]!}
section
variable \{R : Type*} [Ring R] \{A T : Fin 3 → R}
  (hT : ∀ g i, T g * A i - A i * T g = evW A (dLetter g i))
  (hc : ∀ g, g ≠ 2 → Commute (T 2) (T g))
  (hz : ∀ m₁ m₂ : Mono, 7 ≤ degM m₁ + degM m₂ → evM A T m₁ * evM A T m₂ = 0)
include hT hc hz in
/-- The literal pieces are the Lie words evaluated at the substitutions. -/
theorem pieces :
      {concl} := by
{String.intercalate "\n" s.haves.toList}
  exact ⟨{String.intercalate ", " bh.toList}⟩
end
end L6
"
  IO.FS.writeFile "src/L6/Assemble.lean" (imports ++ "\n" ++ body)
  IO.FS.writeFile "checks.txt" (String.intercalate "\n" s.mods.toList)
  IO.println s!"{s.mods.size} checks, {s.lits.size} literals, {s.haves.size} haves"

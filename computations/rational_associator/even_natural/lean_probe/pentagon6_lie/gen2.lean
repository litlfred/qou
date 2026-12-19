import L6.Assemble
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
  g.modify fun s => { s with lits := s.lits.push s!"def M{n} : ℕ := {encN p}" }
  return s!"(decN {p.length} M{n})"
def newCheck (g : IO.Ref G) (stmt : String) : IO String := do
  let n ← fresh g
  IO.FS.writeFile s!"src/L6/E{n}.lean" ("import L6.ELits\nopen QOU.BraidsAndKnots.RationalAssociator.U4NF L6\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\nnamespace L6\n" ++ s!"theorem e{n} : {stmt} := by decide +kernel\nend L6\n")
  g.modify fun s => { s with mods := s.mods.push s!"E{n}" }
  return s!"e{n}"
def newHave (g : IO.Ref G) (stmt proof : String) : IO String := do
  let n ← fresh g
  g.modify fun s => { s with haves := s.haves.push s!"  have g{n} : {stmt} := by\n{proof}" }
  return s!"g{n}"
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


def B2v (i : Nat) : Poly := B2L (Fin.ofNat 5 i)
def B4v (i : Nat) : Poly := B4L (Fin.ofNat 5 i)
def B6v (i : Nat) : Poly := B6L (Fin.ofNat 5 i)
def nm (k i : Nat) : String := s!"(B{k}L {i})"

def main : IO Unit := do
  let g ← IO.mkRef ({} : G)
  let parts ← IO.mkRef (#[] : Array (Bool × Int × String × Poly))
  let rev ← IO.mkRef (#[] : Array String)
  let rev2 ← IO.mkRef (#[] : Array String)
  let addP (sg : Bool) (k : Int) (t : String) (v : Poly) := parts.modify (·.push (sg, k, t, v))
  let mut K : Array (String × Poly) := #[]
  let mut L22 : Array (String × Poly) := #[]
  for i in [0,1,2,3,4] do
    let sg := i < 2
    let (t22, v22, h22) ← product g (nm 2 i) (B2v i) (nm 2 i) (B2v i)
    let vk := normS (B4v i ++ scaleP 5 v22)
    let tk ← newLit g vk
    let ck ← newCheck g s!"normS ({nm 4 i} ++ scaleP 5 {t22}) = {tk}"
    let hk ← newHave g s!"{ev' tk} = {ev' (nm 4 i)} + ((5 : ℤ) : R) * {ev' t22}"
      s!"    rw [← {ck}, ev_normS hc, ev_append, ev_scaleP]"
    let (t24, v24, h24) ← product g (nm 2 i) (B2v i) (nm 4 i) (B4v i)
    let (t42, v42, h42) ← product g (nm 4 i) (B4v i) (nm 2 i) (B2v i)
    let (t222, v222, h222) ← product g t22 v22 (nm 2 i) (B2v i)
    rev.modify (·.push s!"← {h222}" |>.push s!"← {h42}" |>.push s!"← {h24}" |>.push hk |>.push s!"← {h22}")
    addP sg 241920 (nm 2 i) (B2v i); addP sg 1008 tk vk; addP sg 1 (nm 6 i) (B6v i)
    addP sg 21 t24 v24; addP sg 21 t42 v42; addP sg 70 t222 v222
    K := K.push (tk, vk); L22 := L22.push (t22, v22)
  let cross (sg : Bool) (i j : Nat) : IO Unit := do
    let (tp, vp, hp) ← product g (nm 2 i) (B2v i) (nm 2 j) (B2v j)
    let (tq, vq, hq) ← product g (nm 2 i) (B2v i) K[j]!.1 K[j]!.2
    let (tr, vr, hr) ← product g K[i]!.1 K[i]!.2 (nm 2 j) (B2v j)
    rev2.modify (·.push s!"← {hr}" |>.push s!"← {hq}" |>.push s!"← {hp}")
    addP sg 10080 tp vp; addP sg 42 tq vq; addP sg 42 tr vr
  cross true 0 1; cross false 2 3; cross false 2 4; cross false 3 4
  let (t23, v23, h23) ← product g (nm 2 2) (B2v 2) (nm 2 3) (B2v 3)
  let (tt, vt, ht) ← product g t23 v23 (nm 2 4) (B2v 4)
  rev2.modify (·.push s!"← {ht}" |>.push s!"← {h23}")
  addP false 420 tt vt
  let ps ← parts.get
  let term (p : Bool × Int × String × Poly) : String :=
    let s := s!"scaleP ({p.2.1}) {p.2.2.1}"
    if p.1 then s else s!"negP ({s})"
  let cfin ← newCheck g s!"normS ({String.intercalate " ++ " (ps.toList.map term)}) = []"
  let s ← g.get
  IO.FS.writeFile "src/L6/ELits.lean" ("import L6.Assemble\nnamespace L6\n" ++ String.intercalate "\n" s.lits.toList ++ "\nend L6\n")
  let imports := String.intercalate "\n" (s.mods.toList.map (s!"import L6.{·}"))
  let b (k i : Nat) := ev' (nm k i)
  let Kx (i : Nat) := s!"({b 4 i} + ((5 : ℤ) : R) * ({b 2 i} * {b 2 i}))"
  let S (i : Nat) := s!"(((241920 : ℤ) : R) * {b 2 i} + ((1008 : ℤ) : R) * {Kx i} + ({b 6 i} + ((21 : ℤ) : R) * ({b 2 i} * {b 4 i}) + ((21 : ℤ) : R) * ({b 4 i} * {b 2 i}) + ((70 : ℤ) : R) * ({b 2 i} * {b 2 i} * {b 2 i})))"
  let P (i j : Nat) := s!"(((10080 : ℤ) : R) * ({b 2 i} * {b 2 j}) + ((42 : ℤ) : R) * ({b 2 i} * {Kx j}) + ((42 : ℤ) : R) * ({Kx i} * {b 2 j}))"
  let target := s!"{S 0} + {S 1} + {P 0 1} - ({S 2} + {S 3} + {S 4} + {P 2 3} + {P 2 4} + {P 3 4} + ((420 : ℤ) : R) * ({b 2 2} * {b 2 3} * {b 2 4}))"
  let rv ← rev.get
  let rv2 ← rev2.get
  let body := String.intercalate "\n" s.haves.toList
  let fin := s!"  have hz0 : ev A T ({String.intercalate " ++ " (ps.toList.map term)}) = 0 := by\n    rw [← ev_normS hc, {cfin}]; rfl\n  rw [← hz0]\n  simp only [ev_append, ev_scaleP, ev_negP]\n  rw [{String.intercalate ", " ((rv2.toList ++ rv.toList))}]\n  simp only [mul_add, add_mul, Int.cast_one, one_mul]\n  abel\n"
  IO.FS.writeFile "src/L6/EDefect.lean" (imports ++ "\n\nopen QOU.BraidsAndKnots.RationalAssociator.U4NF\nnamespace L6\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\nsection\nvariable {R : Type*} [Ring R] {A T : Fin 3 → R}\n  (hT : ∀ g i, T g * A i - A i * T g = evW A (dLetter g i))\n  (hc : ∀ g, g ≠ 2 → Commute (T 2) (T g))\n  (hz : ∀ m₁ m₂ : Mono, 7 ≤ degM m₁ + degM m₂ → evM A T m₁ * evM A T m₂ = 0)\ninclude hT hc hz in\n/-- The graded pentagon defect, as an identity among the Lie pieces. -/\ntheorem defect_ev :\n    " ++ target ++ " = 0 := by\n" ++ body ++ "\n" ++ fin ++ "end\nend L6\n")
  IO.FS.writeFile "echecks.txt" (String.intercalate "\n" s.mods.toList ++ "\n")
  IO.println s!"{s.mods.size} checks, {s.lits.size} lits"

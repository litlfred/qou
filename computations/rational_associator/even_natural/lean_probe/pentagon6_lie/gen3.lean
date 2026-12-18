import L6.HDefs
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
  g.modify fun s => { s with lits := s.lits.push s!"def N{n} : ℕ := {encN p}" }
  return s!"(decN {p.length} N{n})"
def newCheck (g : IO.Ref G) (stmt : String) : IO String := do
  let n ← fresh g
  IO.FS.writeFile s!"src/L6/H{n}.lean" ("import L6.HLits\nopen QOU.BraidsAndKnots.RationalAssociator.U4NF L6\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\nnamespace L6\n" ++ s!"theorem k{n} : {stmt} := by decide +kernel\nend L6\n")
  g.modify fun s => { s with mods := s.mods.push s!"H{n}" }
  return s!"k{n}"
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

def btStr : BT → String
  | .X => "BT.X" | .Y => "BT.Y" | .br u v => s!"(BT.br {btStr u} {btStr v})"

/-- returns term, value, have name proving `evBT X0 Y0 t = ev term` -/
partial def tree (g : IO.Ref G) (memo : IO.Ref (List (String × (String × Poly × String))))
    (i : ℕ) (xv yv : Poly) : BT → IO (String × Poly × String)
  | .X => return (s!"(hsubs {i}).1", xv, "evBT.eq_1")
  | .Y => return (s!"(hsubs {i}).2", yv, "evBT.eq_2")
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
      let X0 := s!"(ev A T (hsubs {i}).1)"; let Y0 := s!"(ev A T (hsubs {i}).2)"
      let h ← newHave g s!"evBT {X0} {Y0} {key} = {ev' nt}"
        s!"    rw [evBT.eq_3, {hu}, {hv}, {h1}, {h2}, ← {c}, ev_normS hc, ev_append, ev_negP, sub_eq_add_neg]"
      let r := (nt, nv, h)
      memo.modify fun m => (key, r) :: m
      return r


def K : Int := 5806080
def ecoef : List Int := [46080, 23040, 5760, 960, 120, 12, 1]
def cst : Int := 5806080 ^ 3 * 46080

def main : IO Unit := do
  let g ← IO.mkRef ({} : G)
  let memoAll ← IO.mkRef (#[] : Array Unit)
  let _ := memoAll
  let mut Fl : Array (String × Poly × String) := #[]
  let mut Fexpr : Array String := #[]
  for i in [0,1,2] do
    let ii : Fin 3 := Fin.ofNat 3 i
    let (xv, yv) := hsubs ii
    let memo ← IO.mkRef ([] : List (String × (String × Poly × String)))
    let mut lits : Array (String × Poly) := #[]
    let mut pcs : Array String := #[]
    for (nm, L) in [("B2T", B2T), ("B4T", B4T), ("B6T", B6T)] do
      let mut parts := #[]
      let mut hs := #[]
      for (m, t) in L do
        let (tt, tv, th) ← tree g memo i xv yv t
        parts := parts.push (m, tt, tv); hs := hs.push th
      let v := normS (parts.toList.foldr (fun (m, _, tv) acc => scaleP m tv ++ acc) [])
      let lt ← newLit g v
      let c ← newCheck g s!"normS ({String.intercalate " ++ " (parts.toList.map fun (m, tt, _) => s!"scaleP ({m}) {tt}")}) = {lt}"
      let X0 := s!"(ev A T (hsubs {i}).1)"; let Y0 := s!"(ev A T (hsubs {i}).2)"
      let h ← newHave g s!"{ev' lt} = evL {X0} {Y0} {nm}"
        (s!"    rw [← {c}, ev_normS hc]\n    simp only [ev_append, ev_scaleP, {nm}, evL, add_zero]\n    rw [{String.intercalate ", " (hs.toList.map (s!"← {·}"))}]\n    all_goals abel")
      lits := lits.push (lt, v); pcs := pcs.push h
    let (b2, v2) := lits[0]!; let (b4, v4) := lits[1]!; let (b6, v6) := lits[2]!
    let (t22, v22, h22) ← product g b2 v2 b2 v2
    let (t24, v24, h24) ← product g b2 v2 b4 v4
    let (t42, v42, h42) ← product g b4 v4 b2 v2
    let (t222, v222, h222) ← product g t22 v22 b2 v2
    let vc4 := normS (v4 ++ scaleP 5 v22)
    let tc4 ← newLit g vc4
    let cc4 ← newCheck g s!"normS ({b4} ++ scaleP 5 {t22}) = {tc4}"
    let hc4 ← newHave g s!"{ev' tc4} = {ev' b4} + ((5 : ℤ) : R) * {ev' t22}" s!"    rw [← {cc4}, ev_normS hc, ev_append, ev_scaleP]"
    let vc6 := normS (v6 ++ scaleP 21 v24 ++ scaleP 21 v42 ++ scaleP 70 v222)
    let tc6 ← newLit g vc6
    let cc6 ← newCheck g s!"normS ({b6} ++ scaleP 21 {t24} ++ scaleP 21 {t42} ++ scaleP 70 {t222}) = {tc6}"
    let hc6 ← newHave g s!"{ev' tc6} = {ev' b6} + ((21 : ℤ) : R) * {ev' t24} + ((21 : ℤ) : R) * {ev' t42} + ((70 : ℤ) : R) * {ev' t222}" s!"    rw [← {cc6}, ev_normS hc]\n    simp only [ev_append, ev_scaleP]"
    let vF := normS (scaleP K oneP ++ scaleP 241920 v2 ++ scaleP 1008 vc4 ++ vc6)
    let tF ← newLit g vF
    let cF ← newCheck g s!"normS (scaleP {K} oneP ++ scaleP 241920 {b2} ++ scaleP 1008 {tc4} ++ {tc6}) = {tF}"
    let X0 := s!"(ev A T (hsubs {i}).1)"; let Y0 := s!"(ev A T (hsubs {i}).2)"
    let e (n : String) := s!"evL {X0} {Y0} {n}"
    let fx := s!"(((5806080 : ℤ) : R) + ((241920 : ℤ) : R) * {e "B2T"} + ((1008 : ℤ) : R) * ({e "B4T"} + ((5 : ℤ) : R) * ({e "B2T"} * {e "B2T"})) + ({e "B6T"} + ((21 : ℤ) : R) * ({e "B2T"} * {e "B4T"}) + ((21 : ℤ) : R) * ({e "B4T"} * {e "B2T"}) + ((70 : ℤ) : R) * ({e "B2T"} * {e "B2T"} * {e "B2T"})))"
    let hF ← newHave g s!"{ev' tF} = {fx}" s!"    rw [← {cF}, ev_normS hc]\n    simp only [ev_append, ev_scaleP, ev_oneP, mul_one]\n    rw [{hc4}, {hc6}, ← {h222}, ← {h24}, ← {h42}, ← {h22}, {pcs[0]!}, {pcs[1]!}, {pcs[2]!}]"
    Fl := Fl.push (tF, vF, hF); Fexpr := Fexpr.push fx
  -- exponentials
  let expo (xt : String) (xv : Poly) : IO (String × Poly × String × String) := do
    let mut pows : Array (String × Poly) := #[(xt, xv)]
    let mut hp : Array String := #[]
    for _ in [2,3,4,5,6] do
      let (pt, pv) := pows.back!
      let (rt, rv, rh) ← product g pt pv xt xv
      pows := pows.push (rt, rv); hp := hp.push rh
    let terms := (scaleP 46080 oneP) :: (List.range 6).map (fun k => scaleP (ecoef[k+1]!) (pows[k]!).2)
    let vE := normS (terms.foldr (· ++ ·) [])
    let tE ← newLit g vE
    let cE ← newCheck g s!"normS (scaleP 46080 oneP ++ {String.intercalate " ++ " ((List.range 6).map fun k => s!"scaleP {ecoef[k+1]!} {(pows[k]!).1}")}) = {tE}"
    let x := ev' xt
    let pw (k : Nat) : String := String.intercalate " * " (List.replicate k x)
    let ex := s!"(((46080 : ℤ) : R) + {String.intercalate " + " ((List.range 6).map fun k => s!"(({ecoef[k+1]!} : ℤ) : R) * ({pw (k+1)})")})"
    let hE ← newHave g s!"{ev' tE} = {ex}" s!"    rw [← {cE}, ev_normS hc]\n    simp only [ev_append, ev_scaleP, ev_oneP, mul_one]\n    rw [{String.intercalate ", " (hp.toList.reverse.map (s!"← {·}"))}]"
    return (tE, vE, hE, ex)
  let (tE1, vE1, hE1, ex1) ← expo "P13" P13
  let (tE2, vE2, hE2, ex2) ← expo "P23" P23
  let (tEs, vEs, hEs, exs) ← expo "sP" sP
  let (r1, v1, h1) ← product g Fl[0]!.1 Fl[0]!.2.1 tE1 vE1
  let (r2, v2, h2) ← product g r1 v1 Fl[1]!.1 Fl[1]!.2.1
  let (r3, v3, h3) ← product g r2 v2 tE2 vE2
  let (r4, v4, h4) ← product g r3 v3 Fl[2]!.1 Fl[2]!.2.1
  let cfin ← newCheck g s!"normS (scaleP {cst} {tEs} ++ negP {r4}) = []"
  let s ← g.get
  IO.FS.writeFile "src/L6/HLits.lean" ("import L6.HDefs\nnamespace L6\n" ++ String.intercalate "\n" s.lits.toList ++ "\nend L6\n")
  let imports := String.intercalate "\n" (s.mods.toList.map (s!"import L6.{·}"))
  let stmt := s!"(({cst} : ℤ) : R) * {exs} = {Fexpr[0]!} * {ex1} * {Fexpr[1]!} * {ex2} * {Fexpr[2]!}"
  let body := String.intercalate "\n" s.haves.toList
  let fin := s!"  have hz0 : ev A T (scaleP {cst} {tEs} ++ negP {r4}) = 0 := by\n    rw [← ev_normS hc, {cfin}]; rfl\n  rw [ev_append, ev_scaleP, ev_negP] at hz0\n  rw [← {Fl[0]!.2.2}, ← {Fl[1]!.2.2}, ← {Fl[2]!.2.2}, ← {hE1}, ← {hE2}, ← {hEs}, {h1}, {h2}, {h3}, {h4}]\n  exact add_neg_eq_zero.mp hz0\n"
  IO.FS.writeFile "src/L6/HAssemble.lean" (imports ++ "\n\nopen QOU.BraidsAndKnots.RationalAssociator.U4NF\nnamespace L6\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\nsection\nvariable {R : Type*} [Ring R] {A T : Fin 3 → R}\n  (hT : ∀ g i, T g * A i - A i * T g = evW A (dLetter g i))\n  (hc : ∀ g, g ≠ 2 → Commute (T 2) (T g))\n  (hz : ∀ m₁ m₂ : Mono, 7 ≤ degM m₁ + degM m₂ → evM A T m₁ * evM A T m₂ = 0)\ninclude hT hc hz in\n/-- The hexagon in `U4 7`, scaled to integers, at the normal-form level. -/\ntheorem hex_ev :\n    " ++ stmt ++ " := by\n" ++ body ++ "\n" ++ fin ++ "end\nend L6\n")
  IO.FS.writeFile "hchecks.txt" (String.intercalate "\n" s.mods.toList ++ "\n")
  IO.println s!"{s.mods.size} checks, {s.lits.size} lits"

import Lean
open Lean

/-! Constructive-strata scan (bean qou-a4r0, milestone qou-ifwe).

`lean --run AxiomStrata.lean <modules.txt> <out.csv> <prefix>...`

For every declaration of a module under one of the prefixes, one CSV row:
`module,name,kind,bits,noncomputable,restbits,ncinherited,typenc,databits,bycontra`.
`bycontra` is 1 when the declaration itself names `Classical.byContradiction`.
`databits` is the same transitive walk restricted to data positions (theorem
constants skipped; see `dataChildren`), for bean qou-b18u. The bits are TRANSITIVE except bit 128:

    1 propext   2 Classical.choice   4 Quot.sound   8 sorryAx   16 another axiom
    32 reaches a declaration of `Mathlib.Order.Zorn`
    64 reaches `Real` or `Complex`
    128 its OWN term names a classical constant (`classicalLocal`) or a Zorn lemma

The walk mirrors `Lean.CollectAxioms` (so bits 1-16 agree with `#print axioms`),
memoised over the whole environment. `<out.csv>.frontier` lists the declarations
outside the prefixes through which Zorn (Z) or choice (C) enters, with counts.
Driver and ratchet: `run.py` beside this file. -/

def bitPropext : UInt32 := 1
def bitChoice  : UInt32 := 2
def bitQuot    : UInt32 := 4
def bitSorry   : UInt32 := 8
def bitOther   : UInt32 := 16
def bitZorn    : UInt32 := 32
def bitReal    : UInt32 := 64
def bitLocal   : UInt32 := 128  -- own body names a classical / Zorn / choose constant (not transitive)

def classicalLocal (n : Name) : Bool :=
  n == `Classical.choice || n == `Classical.choose || n == `Classical.em ||
  n == `Classical.propDecidable || n == `Classical.dec || n == `Classical.decEq ||
  n == `Classical.decPred || n == `Classical.decRel || n == `Classical.byContradiction ||
  n == `Classical.byCases || n == `Classical.not_not || n == `Classical.indefiniteDescription ||
  n == `Exists.choose || n == `Classical.epsilon || n == `Classical.choose_spec ||
  n == `Exists.choose_spec || n == `Classical.ofNonempty

def children (ci : ConstantInfo) : Array Name :=
  let ty := ci.type.getUsedConstants
  match ci with
  | .defnInfo v   => ty ++ v.value.getUsedConstants
  | .thmInfo v    => ty ++ v.value.getUsedConstants
  | .opaqueInfo v => ty ++ v.value.getUsedConstants
  | .inductInfo v => ty ++ v.ctors.toArray
  | _             => ty

def ownBits (env : Environment) (zornIdx : Option ModuleIdx) (n : Name) (ci : ConstantInfo) : UInt32 :=
  let ax : UInt32 := match ci with
    | .axiomInfo _ =>
      if n == ``propext then bitPropext
      else if n == ``Classical.choice then bitChoice
      else if n == ``Quot.sound then bitQuot
      else if n == ``sorryAx then bitSorry
      else bitOther
    | _ => 0
  let z : UInt32 := match zornIdx, env.getModuleIdxFor? n with
    | some zi, some mi => if zi == mi then bitZorn else 0
    | _, _ => 0
  let r : UInt32 := if n == `Real || n == `Complex then bitReal else 0
  ax ||| z ||| r

/-- Constants a declaration uses where they can carry DATA (bean qou-b18u).
A theorem's proof is never data, so only its statement is walked; for a
definition both its type and its value are walked. A theorem constant reached
anywhere is a proof (its type is a `Prop`), so `walkData` never descends into
one. Lean abstracts the nested proofs of a definition into auxiliary
theorems (`foo.proof_1`), so skipping theorem constants skips almost all proof
subterms. What it does not skip (a proof written inline, or a `def` whose type
is a `Prop`) is walked as if it were data, so the walk can only over-report
choice in data: a declaration it calls choice-free in data is choice-free. -/
def dataChildren (ci : ConstantInfo) : Array Name :=
  match ci with
  | .thmInfo _ => ci.type.getUsedConstants
  | _ => children ci

/-- Transitive bits over `dataChildren`, skipping theorem constants. Same bit
layout as the full walk (bits 1-64); memoised in `dm`. -/
def walkData (env : Environment) (zornIdx : Option ModuleIdx)
    (dm : Std.HashMap Name UInt32) (n : Name) (ci : ConstantInfo) :
    Std.HashMap Name UInt32 × UInt32 := Id.run do
  let mut dm := dm
  if let some b := dm.get? n then return (dm, b)
  dm := dm.insert n 0
  let mut stack : Array (Name × Array Name × Nat × UInt32) :=
    #[(n, dataChildren ci, 0, ownBits env zornIdx n ci)]
  while stack.size > 0 do
    let (cn, ch, i, acc) := stack.back!
    if i < ch.size then
      let c := ch[i]!
      stack := stack.set! (stack.size - 1) (cn, ch, i + 1, acc)
      match env.find? c with
      | some (.thmInfo _) => pure ()  -- a proof: never data, never memoised as a child
      | some cci =>
        match dm.get? c with
        | some b => stack := stack.set! (stack.size - 1) (cn, ch, i + 1, acc ||| b)
        | none =>
          dm := dm.insert c 0
          stack := stack.push (c, dataChildren cci, 0, ownBits env zornIdx c cci)
      | none => pure ()
    else
      dm := dm.insert cn acc
      stack := stack.pop
      if stack.size > 0 then
        let (pn, pch, pi, pacc) := stack.back!
        stack := stack.set! (stack.size - 1) (pn, pch, pi, pacc ||| acc)
  return (dm, dm.getD n 0)

def main (args : List String) : IO Unit := do
  let modsFile := args[0]!
  let outFile := args[1]!
  let prefixes := (args.drop 2).map String.toName
  let mods := (← IO.FS.lines modsFile).filter (· ≠ "") |>.map String.toName
  initSearchPath (← findSysroot)
  let imports := mods.map fun m => ({ module := m } : Import)
  let env ← importModules (loadExts := false) imports {} (trustLevel := 1024)
  let zornIdx := env.getModuleIdx? `Mathlib.Order.Zorn
  IO.eprintln s!"loaded; zorn found {zornIdx.isSome}"
  let mut memo : Std.HashMap Name UInt32 := {}
  let mut dmemo : Std.HashMap Name UInt32 := {}
  let mut otherAx : Std.HashMap Name (Array Name) := {}
  let mut zf : Std.HashMap Name Nat := {}
  let mut cf : Std.HashMap Name Nat := {}
  let mut out : Array String := #["module,name,kind,bits,noncomputable,restbits,ncinherited,typenc,databits,bycontra"]
  let modNames := env.header.moduleNames
  -- iterative post-order DFS
  for (n, ci) in env.constants.map₁.toList do
    let some mi := env.getModuleIdxFor? n | continue
    let modName := modNames[mi.toNat]!
    unless prefixes.any (·.isPrefixOf modName) do continue
    if n.isInternal then continue
    -- compute bits of n
    let mut stack : Array (Name × Array Name × Nat × UInt32) := #[]
    if !memo.contains n then
      memo := memo.insert n 0  -- in-progress marker
      stack := stack.push (n, children ci, 0, ownBits env zornIdx n ci)
    while stack.size > 0 do
      let (cn, ch, i, acc) := stack.back!
      if i < ch.size then
        let c := ch[i]!
        stack := stack.set! (stack.size - 1) (cn, ch, i + 1, acc)
        match memo.get? c with
        | some b =>
          stack := stack.set! (stack.size - 1) (cn, ch, i + 1, acc ||| b)
        | none =>
          match env.find? c with
          | some cci =>
            memo := memo.insert c 0
            stack := stack.push (c, children cci, 0, ownBits env zornIdx c cci)
          | none => pure ()
      else
        memo := memo.insert cn acc
        stack := stack.pop
        if stack.size > 0 then
          let (pn, pch, pi, pacc) := stack.back!
          stack := stack.set! (stack.size - 1) (pn, pch, pi, pacc ||| acc)
    let b0 := memo.getD n 0
    let ch0 := children ci
    let loc := ch0.any fun c => classicalLocal c ||
      (match zornIdx, env.getModuleIdxFor? c with
       | some zi, some mi => zi == mi | _, _ => false)
    let b := b0 &&& (~~~ bitLocal) ||| (if loc then bitLocal else 0)
    if b &&& bitZorn != 0 || b &&& bitChoice != 0 then
      for c in children ci do
        match env.getModuleIdxFor? c with
        | some cmi =>
          let cm := modNames[cmi.toNat]!
          unless prefixes.any (·.isPrefixOf cm) do
            let cb := memo.getD c 0
            if cb &&& bitZorn != 0 then zf := zf.insert c (zf.getD c 0 + 1)
            else if cb &&& bitChoice != 0 then cf := cf.insert c (cf.getD c 0 + 1)
        | none => pure ()
    let kind := match ci with
      | .thmInfo _ => "thm" | .defnInfo _ => "def" | .axiomInfo _ => "axiom"
      | .inductInfo _ => "induct" | .ctorInfo _ => "ctor" | .recInfo _ => "rec"
      | .opaqueInfo _ => "opaque" | .quotInfo _ => "quot"
    let nc := if isNoncomputable env n then "1" else "0"
    if kind == "ctor" || kind == "rec" then continue
    let rest : UInt32 := ch0.foldl (fun acc c => if classicalLocal c then acc else acc ||| memo.getD c 0) 0
    let valc : Array Name := match ci with
      | .defnInfo v => v.value.getUsedConstants | .opaqueInfo v => v.value.getUsedConstants | _ => #[]
    let inh := if valc.any (fun c => c != n && isNoncomputable env c) then "1" else "0"
    let tnc := if ci.type.getUsedConstants.any (fun c => isNoncomputable env c || classicalLocal c) then "1" else "0"
    -- `omega` closing a goal it cannot decide emits `Classical.byContradiction`
    -- (measured 2026-12-05; bean qou-4ljd asked for this flag).
    let byc := if ch0.contains `Classical.byContradiction then "1" else "0"
    let (dm', db) := walkData env zornIdx dmemo n ci
    dmemo := dm'
    out := out.push s!"{modName},{n},{kind},{b},{nc},{rest},{inh},{tnc},{db},{byc}"
    if kind == "axiom" then otherAx := otherAx.insert n #[]
  IO.FS.writeFile outFile (String.intercalate "\n" out.toList ++ "\n")
  let zl := zf.toList.map fun (k, v) => s!"Z,{k},{v}"
  let cl := cf.toList.map fun (k, v) => s!"C,{k},{v}"
  IO.FS.writeFile (outFile ++ ".frontier") (String.intercalate "\n" (zl ++ cl) ++ "\n")
  IO.eprintln s!"wrote {out.size - 1} rows"

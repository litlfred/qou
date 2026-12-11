import P6.Defs
open QOU.BraidsAndKnots.RationalAssociator.U4NF P6
def hdr : String := "import P6.Defs\nopen QOU.BraidsAndKnots.RationalAssociator.U4NF P6\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\nnamespace P6\n"
def litMod (name : String) (p : Poly) : IO Unit :=
  IO.FS.writeFile s!"src/P6/L_{name}.lean" (hdr ++ s!"def {name} : List (ℤ × ℕ) := {repr (encP p)}\nend P6\n")
def csz : List ℕ := [2, 3, 10, 2, 10]
def Ei (i : Fin 5) : Poly := norm (evalPoly 7 (subs i).1 (subs i).2 Lall)
#eval show IO Unit from do
  let mut sizes := ""
  for i in [0,1,2,3,4] do
    let ii : Fin 5 := Fin.ofNat 5 i
    let cs := csz.getD i 10
    for k in List.range ((77 + cs - 1) / cs) do
      let f := norm (evalPoly 7 (subs ii).1 (subs ii).2 (chunk cs k Lall))
      litMod s!"F{i}_{k}" f
      sizes := sizes ++ s!" F{i}_{k}:{f.length}"
    litMod s!"E{i}e" (Ei ii)
  let E1 := Ei 0; let E2 := Ei 1
  let E34 := mulN 7 (Ei 2) (Ei 3)
  litMod "E34e" E34
  let n := (E1.length + 5) / 6
  for j in List.range n do
    let q := mulN 7 (chunk 6 j E1) E2
    litMod s!"Q{j}e" q
    sizes := sizes ++ s!" Q{j}:{q.length}"
  let r := mulN 7 E34 (Ei 4)
  litMod "R345e" r
  IO.println s!"nQ {n} R {r.length} {sizes}"

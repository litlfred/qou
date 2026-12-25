import Q6.Lits
open QOU.BraidsAndKnots.RationalAssociator.U4NF Q6
def hdr (imps : String) : String := imps ++ "open QOU.BraidsAndKnots.RationalAssociator.U4NF Q6\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\nnamespace Q6\n"
def main : IO Unit := do
  let E0 := decN 837 L156; let E1 := decN 713 L195
  let starts := [158, 243, 328, 413, 498, 583, 668, 753]
  let mut lits := #[]; let mut mods := #[]; let mut ms := #[]
  let mut k := 0
  for s in starts do
    let len := min 85 (837 - s)
    let q := mulS 7 ((E0.drop s).take len) E1
    lits := lits.push s!"def M{k} : ℕ := {encN q}"
    let t := s!"(decN {q.length} M{k})"
    ms := ms.push t
    IO.FS.writeFile s!"src/Q6/C348p{k}.lean" (hdr "import Q6.Lits2\n" ++ s!"theorem c348p{k} : mulS 7 (((decN 837 L156).drop {s}).take {len}) (decN 713 L195) = {t} := by decide +kernel\nend Q6\n")
    mods := mods.push s!"C348p{k}"
    k := k + 1
  let R := mulS 7 (decN 797 L362) (decN 77 L311)
  let big : ℕ := 340282366920938463463374607431768211456
  let encR := (encP R).foldr (fun (c, k) acc => k + 18446744073709551616 * (zig c + big * acc)) 0
  let decN2 := "/-- Like `decN`, with a `2^128` digit for the coefficient. -/\ndef decN2 : ℕ → ℕ → Poly\n  | 0, _ => []\n  | k + 1, n =>\n    let z := (n / 18446744073709551616) % 340282366920938463463374607431768211456\n    let c : ℤ := if z % 2 = 0 then ((z / 2 : ℕ) : ℤ) else -(((z / 2 : ℕ) : ℤ) + 1)\n    (decM (n % 18446744073709551616), c) :: decN2 k (n / 6277101735386680763835789423207666416102355444464034512896)\n"
  IO.FS.writeFile "src/Q6/Lits2.lean" ("import Q6.Lits\nopen QOU.BraidsAndKnots.RationalAssociator.U4NF\nnamespace Q6\n" ++ decN2 ++ String.intercalate "\n" lits.toList ++ s!"\ndef R2 : ℕ := {encR}\n" ++ "end Q6\n")
  IO.FS.writeFile "src/Q6/C366.lean" (hdr "import Q6.Lits2\n" ++ s!"theorem c366 : mulS 7 (((decN 797 L362).drop 0).take 797) (decN 77 L311) = (decN2 {R.length} R2) := by decide +kernel\nend Q6\n")
  IO.FS.writeFile "src/Q6/C368.lean" (hdr "import Q6.Lits2\n" ++ s!"theorem c368 : normS (scaleP 2903040 (decN 1125 L358) ++ negP (decN2 {R.length} R2)) = [] := by decide +kernel\nend Q6\n")
  IO.println s!"R {R.length} maxcoef {(R.map (fun x => x.2.natAbs)).foldl max 0} roundtrip-check-needed"
  IO.FS.writeFile "src/Q6/C348n.lean" (hdr "import Q6.Lits2\n" ++ s!"theorem c348n : normS ({String.intercalate " ++ " ms.toList}) = (decN 689 L347) := by decide +kernel\nend Q6\n")
  IO.println s!"{String.intercalate "," ms.toList}"

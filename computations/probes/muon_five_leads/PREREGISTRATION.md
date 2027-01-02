# Pass or fail rules for five leads on the muon gap (2026-12-28)

Written before any test. Kept in the project folder at the time and committed here with the results, so the order rests on
this statement and not on the git history.

Common rules. The size of the muon gap is never used to choose anything. A lead passes a step only from a definition or
theorem already on main. A new premise counts as a fail, reported as "needs a new premise" with the premise named.

1. **Electron–muon force.** Step A: main must define an interaction whose input is a pair of lepton words and whose output depends on the
   spins. Fail if none does, or if its coefficient is a named choice. Step B, only if A passes: compute its shift of the muonium
   hyperfine splitting, the 1S–2S line and positronium with nothing adjustable. Fail if any of the three contradicts data. Only then look at the mass ratio.
2. **Muon–tau mixing.** Pass if the paper's own category allows a non-zero map between the state that carries the muon mass and the one that
   carries the tau mass, with a fixed coefficient. Fail if every reading of the state has no such map or leaves the coefficient free.
3. **Cross-check with α.** Step A: list the pieces of Form C, each derived or chosen. The cross-check falls if one chosen piece can change the
   comparison by more than the proton-side bound. Step B, only if A falls: an object may be scored only if a definition on main
   fixes the link between its parameter and q. No such link: fail.
4. **Arithmetic connector.** Pass if a mass-free premise that needs arithmeticity gives the volume with coefficient 1 for the muon and is not
   equivalent to assuming the law. It must not contradict the proton law or the electron.
5. **Strips.** Pass if the five-fold turn of the muon strip selects one block of the icosahedral algebra by a rule that does not mention the muon.
   Fail if several blocks carry the same turn.

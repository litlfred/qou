import Verso
import VersoManual
import VersoBlueprint
import VersoBlueprint.Commands.Graph
import VersoBlueprint.Commands.Summary
import QOUBlueprint.Chapters.FreeFinRigid

open Verso.Genre
open Verso.Genre.Manual
open Informal

#doc (Manual) "QOU Lean Blueprint" =>

This Blueprint tracks the Lean formalisation of the Quantum Observable Universe
paper. It is a pilot: one chapter of core infrastructure, with statement text
taken from the Lean docstrings. Further chapters are added from the paper's
content blocks.

{include 0 QOUBlueprint.Chapters.FreeFinRigid}

{blueprint_graph}
{blueprint_summary}

The document is not stored as one long text. It is a knowledge graph with four layers, and the typeset paper is one reading of it.

1. **Document.** Each definition, theorem, proof, remark, table and paragraph is a separate block. A block has a short manifest that records its kind, its label and the blocks it uses directly, and a text file that holds its statement and proof. The "uses" edges between blocks are the dependency graph, and each block is also published as a node of a linked-data graph so that it can be found and checked by machine.
2. **Lean.** A definition or proved statement points to a declaration in the Lean 4 library. The Lean statement is checked by the Lean compiler; where a result depends on an open conjecture, the conjecture is a named hypothesis of the Lean statement, so the dependence is visible in its type ([formalisation notes](#app:formalisation-notes)).
3. **Compute.** Every number in the text comes from a script, and the script writes a witness file that records its inputs, its precision and its output. A value quoted in a block is tied to its witness, so it can be traced and recomputed ([compute infrastructure](#sec:authors-note-compute)).
4. **Linearised paper.** The PDF and the HTML pages are renderings of the graph in one chosen order: the chapter manifests list the blocks in reading order, and the build turns them into chapters. Cross-references in the text are links to labels in the graph, so they survive any reordering.

The three paragraphs below describe how the graph was authored, how it is verified, and the software it runs on.

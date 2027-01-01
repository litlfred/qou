/**
 * Re-export from the canonical locations. The theorem-family builders live in
 * folio-assistant-sci (mathpaper-vocabulary.ts); the rest in cat-harness-tools
 * (schemas/builders.ts, moved from cat-harness in bean 8lcl, 2026-10-30).
 * @module folio/schema/builders
 */
export {
  definition,
  theorem,
  lemma,
  proposition,
  corollary,
  conjecture,
  identification,
  proof,
} from "../../folio-assistant-sci/schemas/mathpaper-vocabulary";
export {
  algorithm,
  example,
  remark,
  prose,
  equation,
  diagram,
  table,
  figure,
  simulator,
  section,
  sectionRef,
  chapter,
  chapterRef,
  paper,
  paperRef,
  compositePublication,
  compositePublicationPartRef,
  compositePublicationRef,
  folio,
  document,
} from "../../cat-harness-tools/schemas/builders";

import { prose as _prose } from "../../cat-harness-tools/schemas/builders";

/**
 * An **introduction** block: prose that opens its section, chapter or paper, and so may name what
 * follows. Owner, 2026-12-01: *"need new content block called "intrdouction" that exists as first of
 * section/chapter/paper and is allowed forward refs/ w/o flags"*. It is a `prose` block carrying
 * `meta.position: "opening"`; the voice-leak audit (`folio/pipeline/voice-leak-audit.ts`) exempts its
 * forward links only when it is first in its container.
 */
export function introduction(spec: Parameters<typeof _prose>[0]): ReturnType<typeof _prose> {
  const s = spec as { meta?: Record<string, unknown> };
  return _prose({ ...spec, meta: { ...(s.meta ?? {}), position: "opening" } } as Parameters<typeof _prose>[0]);
}

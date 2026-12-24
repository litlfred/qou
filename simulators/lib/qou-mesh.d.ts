/** Types for simulators/lib/qou-mesh.mjs. The raw wasm-bindgen types: ../pkg-mesh/qou_mesh_wasm.d.ts. */
import type * as Raw from "../pkg-mesh/qou_mesh_wasm.js";

export type MeshKind =
  | { kind: "grid"; cols: number; rows: number }
  | { kind: "ribbon"; tetrahedra: number }
  | { kind: "complete"; n: number }
  | { kind: "bring" }
  | { kind: "slit"; cols: number; rows: number; wall_row: number; openings: number[] }
  | { kind: "aether"; k?: number; levels?: number; tail?: boolean };

export type MeshSpec = MeshKind & { modulus: number; weight?: number };

/** An exact effective resistance: residue in Z/N and, when the engine keeps it, the rational. */
export interface Resistance { residue: number | null; exact: string | null }

export interface BraidReport {
  letters: number;
  pure: boolean;
  perm: number[];
  c: number[][];
  c_flipped: number[][] | null;
  pure_flipped: boolean | null;
  ring: unknown;
}

export interface QouMesh {
  raw: typeof Raw;
  version: string;
  moduli: number[];
  mesh(spec: MeshSpec): Mesh;
  braid(opts: { strands: number; word: number[] | string; flip?: number; modulus?: number; gamma?: number[]; q?: number }): BraidReport;
}

export class Mesh {
  readonly modulus: number;
  readonly size: number;
  readonly steps: number;
  neighbours(): number[][];
  edges(): [number, number, number][];
  setQ(q: number | bigint): boolean;
  qOrder(): number;
  setRule(rule: "pressure" | "reemission" | "fieldsum"): this;
  setAmplitude(a: (number | bigint)[]): this;
  amplitude(): number[];
  pressure(): (number | null)[];
  step(count?: number): number;
  cycle(limit?: number): { preperiod: number; period: number } | null;
  energyCheck(): { dirichlet: number; twiceSumA2Q: number };
  potential(source: number, sink: number): number[] | null;
  currents(source: number, sink: number): [number, number, number][];
  resistance(x: number, y: number): Resistance;
  foster(): { sum: number; expected: number } | null;
  kronStep(): boolean;
  shunt(): number[];
  setSources(j: (number | bigint)[]): this;
  sources(): number[];
  impliedSources(): number[];
  setEmptyAether(): boolean;
  fieldSum(): number[] | null;
  setFieldSum(): boolean;
  fieldSumExact(): { P: string[]; Q: (string | null)[] } | { error: string };
  observer(keep: number):
    | { reduced: number[]; full: number[]; agree: boolean; shunt: number[]; charges: number[] }
    | { error: string };
  aetherInfo(): { m2?: number | null; hbar?: number | null; nu?: number | null; k?: number; levels?: number; tail?: boolean };
  free(): void;
}

export function loadQouMesh(opts?: { wasm?: BufferSource | URL | WebAssembly.Module }): Promise<QouMesh>;

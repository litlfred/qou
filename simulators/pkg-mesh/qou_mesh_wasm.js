/* @ts-self-types="./qou_mesh_wasm.d.ts" */

/**
 * A mesh with an amplitude over a chosen finite ring.
 */
export class MeshEngine {
    __destroy_into_raw() {
        const ptr = this.__wbg_ptr;
        this.__wbg_ptr = 0;
        MeshEngineFinalization.unregister(this);
        return ptr;
    }
    free() {
        const ptr = this.__destroy_into_raw();
        wasm.__wbg_meshengine_free(ptr, 0);
    }
    /**
     * JSON `{"m2": r, "hbar": r | null, "nu": r | null, "k": k, "levels": n, "tail": b}` for
     * the aether (`m2` is the forced shunt), or `{}` for any other mesh.
     * @returns {string}
     */
    aether_info_json() {
        let deferred1_0;
        let deferred1_1;
        try {
            const ret = wasm.meshengine_aether_info_json(this.__wbg_ptr);
            deferred1_0 = ret[0];
            deferred1_1 = ret[1];
            return getStringFromWasm0(ret[0], ret[1]);
        } finally {
            wasm.__wbindgen_free(deferred1_0, deferred1_1, 1);
        }
    }
    /**
     * Residues of the amplitude.
     * @returns {Uint32Array}
     */
    amplitude() {
        const ret = wasm.meshengine_amplitude(this.__wbg_ptr);
        var v1 = getArrayU32FromWasm0(ret[0], ret[1]).slice();
        wasm.__wbindgen_free(ret[0], ret[1] * 4, 4);
        return v1;
    }
    /**
     * Current residues along each edge `x -> y` for that potential, as JSON
     * `[[x, y, residue], ...]` with `x < y`.
     * @param {number} source
     * @param {number} sink
     * @returns {string}
     */
    currents_json(source, sink) {
        let deferred1_0;
        let deferred1_1;
        try {
            const ret = wasm.meshengine_currents_json(this.__wbg_ptr, source, sink);
            deferred1_0 = ret[0];
            deferred1_1 = ret[1];
            return getStringFromWasm0(ret[0], ret[1]);
        } finally {
            wasm.__wbindgen_free(deferred1_0, deferred1_1, 1);
        }
    }
    /**
     * `[pre-period, period]` of the orbit from the current state, or empty if not found
     * within `limit` steps.
     * @param {number} limit
     * @returns {Uint32Array}
     */
    cycle(limit) {
        const ret = wasm.meshengine_cycle(this.__wbg_ptr, limit);
        var v1 = getArrayU32FromWasm0(ret[0], ret[1]).slice();
        wasm.__wbindgen_free(ret[0], ret[1] * 4, 4);
        return v1;
    }
    /**
     * Edge weights as JSON `[[x, y, residue], ...]` with `x < y`.
     * @returns {string}
     */
    edges_json() {
        let deferred1_0;
        let deferred1_1;
        try {
            const ret = wasm.meshengine_edges_json(this.__wbg_ptr);
            deferred1_0 = ret[0];
            deferred1_1 = ret[1];
            return getStringFromWasm0(ret[0], ret[1]);
        } finally {
            wasm.__wbindgen_free(deferred1_0, deferred1_1, 1);
        }
    }
    /**
     * `[dirichlet, 2 sum a^2 Q]` as residues; they are equal on a symmetric mesh.
     * @returns {Uint32Array}
     */
    energy_check() {
        const ret = wasm.meshengine_energy_check(this.__wbg_ptr);
        var v1 = getArrayU32FromWasm0(ret[0], ret[1]).slice();
        wasm.__wbindgen_free(ret[0], ret[1] * 4, 4);
        return v1;
    }
    /**
     * Residues of the field-sum pressure `P = (L + m^2)^{-1} J` of the configuration; empty
     * when `L + m^2` has no unit-pivot inverse in this ring.
     * @returns {Uint32Array}
     */
    field_sum() {
        const ret = wasm.meshengine_field_sum(this.__wbg_ptr);
        var v1 = getArrayU32FromWasm0(ret[0], ret[1]).slice();
        wasm.__wbindgen_free(ret[0], ret[1] * 4, 4);
        return v1;
    }
    /**
     * The same configuration over the rationals, with q the integer last given to `set_q`:
     * JSON `{"P": ["p/q", ...], "Q": ["p/q" | null, ...]}`, or `{"error": ...}`. Only for the
     * aether with at most 64 levels.
     * @returns {string}
     */
    field_sum_exact_json() {
        let deferred1_0;
        let deferred1_1;
        try {
            const ret = wasm.meshengine_field_sum_exact_json(this.__wbg_ptr);
            deferred1_0 = ret[0];
            deferred1_1 = ret[1];
            return getStringFromWasm0(ret[0], ret[1]);
        } finally {
            wasm.__wbindgen_free(deferred1_0, deferred1_1, 1);
        }
    }
    /**
     * Foster's sum and `2 (|V| - 1)` as residues; empty when the Green function is not found.
     * @returns {Uint32Array}
     */
    foster() {
        const ret = wasm.meshengine_foster(this.__wbg_ptr);
        var v1 = getArrayU32FromWasm0(ret[0], ret[1]).slice();
        wasm.__wbindgen_free(ret[0], ret[1] * 4, 4);
        return v1;
    }
    /**
     * Residues of `(L + m^2) a` for the current amplitude: the sources it would need. For
     * empty aether this is zero in the bulk and non-zero only on the walls.
     * @returns {Uint32Array}
     */
    implied_sources() {
        const ret = wasm.meshengine_implied_sources(this.__wbg_ptr);
        var v1 = getArrayU32FromWasm0(ret[0], ret[1]).slice();
        wasm.__wbindgen_free(ret[0], ret[1] * 4, 4);
        return v1;
    }
    /**
     * @returns {boolean}
     */
    is_empty() {
        const ret = wasm.meshengine_is_empty(this.__wbg_ptr);
        return ret !== 0;
    }
    /**
     * Kron-eliminate the last vertex (star-mesh; with a shunt or sources, the Schur complement
     * of `L + m^2` and the effective charges). Returns `false` if the pivot is not a unit.
     * The amplitude loses that vertex.
     * @returns {boolean}
     */
    kron_step() {
        const ret = wasm.meshengine_kron_step(this.__wbg_ptr);
        return ret !== 0;
    }
    /**
     * @returns {number}
     */
    len() {
        const ret = wasm.meshengine_len(this.__wbg_ptr);
        return ret >>> 0;
    }
    /**
     * @returns {number}
     */
    modulus() {
        const ret = wasm.meshengine_modulus(this.__wbg_ptr);
        return ret >>> 0;
    }
    /**
     * Neighbour lists as a flat JSON array of arrays (for drawing edges).
     * @returns {string}
     */
    neighbours_json() {
        let deferred1_0;
        let deferred1_1;
        try {
            const ret = wasm.meshengine_neighbours_json(this.__wbg_ptr);
            deferred1_0 = ret[0];
            deferred1_1 = ret[1];
            return getStringFromWasm0(ret[0], ret[1]);
        } finally {
            wasm.__wbindgen_free(deferred1_0, deferred1_1, 1);
        }
    }
    /**
     * `kind` is `"grid"` (`cols`, `rows`), `"ribbon"` (`tetrahedra`), `"complete"` (`n`),
     * `"bring"` (Bring's map graph, 30 vertices) or `"slit"`
     * (`cols`, `rows`, `wall_row`, `openings`); `params` is JSON and may set `weight`.
     * @param {number} modulus
     * @param {string} kind
     * @param {string} params
     */
    constructor(modulus, kind, params) {
        const ptr0 = passStringToWasm0(kind, wasm.__wbindgen_malloc, wasm.__wbindgen_realloc);
        const len0 = WASM_VECTOR_LEN;
        const ptr1 = passStringToWasm0(params, wasm.__wbindgen_malloc, wasm.__wbindgen_realloc);
        const len1 = WASM_VECTOR_LEN;
        const ret = wasm.meshengine_new(modulus, ptr0, len0, ptr1, len1);
        if (ret[2]) {
            throw takeFromExternrefTable0(ret[1]);
        }
        this.__wbg_ptr = ret[0] >>> 0;
        MeshEngineFinalization.register(this, this.__wbg_ptr, this);
        return this;
    }
    /**
     * What an observer keeping only the first `keep` levels sees: Kron-reduce with the
     * sources and solve. JSON `{"reduced": [...], "full": [...], "agree": bool,
     * "shunt": [...], "charges": [...]}` (residues); `{"error": ...}` when a pivot is not a unit.
     * @param {number} keep
     * @returns {string}
     */
    observer_json(keep) {
        let deferred1_0;
        let deferred1_1;
        try {
            const ret = wasm.meshengine_observer_json(this.__wbg_ptr, keep);
            deferred1_0 = ret[0];
            deferred1_1 = ret[1];
            return getStringFromWasm0(ret[0], ret[1]);
        } finally {
            wasm.__wbindgen_free(deferred1_0, deferred1_1, 1);
        }
    }
    /**
     * Potential residues when a unit current enters at `source` and leaves at `sink`
     * (grounded). Empty when the reduced Laplacian has no unit pivot in this ring.
     * @param {number} source
     * @param {number} sink
     * @returns {Uint32Array}
     */
    potential(source, sink) {
        const ret = wasm.meshengine_potential(this.__wbg_ptr, source, sink);
        var v1 = getArrayU32FromWasm0(ret[0], ret[1]).slice();
        wasm.__wbindgen_free(ret[0], ret[1] * 4, 4);
        return v1;
    }
    /**
     * Residues of the discrete quantum pressure, `-1` where undefined.
     * @returns {BigInt64Array}
     */
    pressure() {
        const ret = wasm.meshengine_pressure(this.__wbg_ptr);
        var v1 = getArrayI64FromWasm0(ret[0], ret[1]).slice();
        wasm.__wbindgen_free(ret[0], ret[1] * 8, 8);
        return v1;
    }
    /**
     * Multiplicative order of q (the q-spiral period, a Reading), or 0 if q is not a unit.
     * @returns {number}
     */
    q_order() {
        const ret = wasm.meshengine_q_order(this.__wbg_ptr);
        return ret >>> 0;
    }
    /**
     * Effective resistance between `x` and `y`, as JSON
     * `{"residue": n | null, "exact": "p/q" | null}`.
     * @param {number} x
     * @param {number} y
     * @returns {string}
     */
    resistance_json(x, y) {
        let deferred1_0;
        let deferred1_1;
        try {
            const ret = wasm.meshengine_resistance_json(this.__wbg_ptr, x, y);
            deferred1_0 = ret[0];
            deferred1_1 = ret[1];
            return getStringFromWasm0(ret[0], ret[1]);
        } finally {
            wasm.__wbindgen_free(deferred1_0, deferred1_1, 1);
        }
    }
    /**
     * Set every amplitude (values reduced mod N). Resets the step counter.
     * @param {BigInt64Array} a
     */
    set_amplitude(a) {
        const ptr0 = passArray64ToWasm0(a, wasm.__wbindgen_malloc);
        const len0 = WASM_VECTOR_LEN;
        const ret = wasm.meshengine_set_amplitude(this.__wbg_ptr, ptr0, len0);
        if (ret[1]) {
            throw takeFromExternrefTable0(ret[0]);
        }
    }
    /**
     * Set the amplitude to the quantum dimensions `[n + 1]` (empty aether). `false` when q is
     * not a unit. Resets the step counter.
     * @returns {boolean}
     */
    set_empty_aether() {
        const ret = wasm.meshengine_set_empty_aether(this.__wbg_ptr);
        return ret !== 0;
    }
    /**
     * Set the amplitude to the field-sum pressure. `false` when it does not exist here.
     * @returns {boolean}
     */
    set_field_sum() {
        const ret = wasm.meshengine_set_field_sum(this.__wbg_ptr);
        return ret !== 0;
    }
    /**
     * Set q (reduced mod N). Returns `false` when q is not a unit (the pressure step is then
     * undefined).
     * @param {bigint} q
     * @returns {boolean}
     */
    set_q(q) {
        const ret = wasm.meshengine_set_q(this.__wbg_ptr, q);
        return ret !== 0;
    }
    /**
     * `"pressure"`, `"reemission"` or `"fieldsum"` (relax to the configuration's field-sum
     * pressure at rate `nu_q = hbar_q / 2`).
     * @param {string} rule
     */
    set_rule(rule) {
        const ptr0 = passStringToWasm0(rule, wasm.__wbindgen_malloc, wasm.__wbindgen_realloc);
        const len0 = WASM_VECTOR_LEN;
        const ret = wasm.meshengine_set_rule(this.__wbg_ptr, ptr0, len0);
        if (ret[1]) {
            throw takeFromExternrefTable0(ret[0]);
        }
    }
    /**
     * Set the particle sources `J` (values reduced mod N).
     * @param {BigInt64Array} j
     */
    set_sources(j) {
        const ptr0 = passArray64ToWasm0(j, wasm.__wbindgen_malloc);
        const len0 = WASM_VECTOR_LEN;
        const ret = wasm.meshengine_set_sources(this.__wbg_ptr, ptr0, len0);
        if (ret[1]) {
            throw takeFromExternrefTable0(ret[0]);
        }
    }
    /**
     * Residues of the shunt to ground at each vertex (the forced aether shunt
     * `[k+1] - (k+1)`, plus `hbar_q` on the last vertex when the tail is kept).
     * @returns {Uint32Array}
     */
    shunt() {
        const ret = wasm.meshengine_shunt(this.__wbg_ptr);
        var v1 = getArrayU32FromWasm0(ret[0], ret[1]).slice();
        wasm.__wbindgen_free(ret[0], ret[1] * 4, 4);
        return v1;
    }
    /**
     * Residues of the particle sources `J`.
     * @returns {Uint32Array}
     */
    sources() {
        const ret = wasm.meshengine_sources(this.__wbg_ptr);
        var v1 = getArrayU32FromWasm0(ret[0], ret[1]).slice();
        wasm.__wbindgen_free(ret[0], ret[1] * 4, 4);
        return v1;
    }
    /**
     * Advance `count` steps. Returns the number taken (fewer only if q is not a unit).
     * @param {number} count
     * @returns {number}
     */
    step(count) {
        const ret = wasm.meshengine_step(this.__wbg_ptr, count);
        return ret >>> 0;
    }
    /**
     * @returns {number}
     */
    steps() {
        const ret = wasm.meshengine_steps(this.__wbg_ptr);
        return ret;
    }
}
if (Symbol.dispose) MeshEngine.prototype[Symbol.dispose] = MeshEngine.prototype.free;

/**
 * Run a braid word and report the crossing matrix, before and after flipping letter `flip`
 * (`-1` for none), as JSON. `word` is space-separated signed generator indices, 1-based
 * (`1 -2` is sigma_1 sigma_2^{-1}). `gamma` are circulations (residues mod `modulus`) used for
 * twice the mutual helicity; `q` feeds the Hecke crossing projectors.
 * @param {number} strands
 * @param {string} word
 * @param {number} flip
 * @param {number} modulus
 * @param {BigInt64Array} gamma
 * @param {bigint} q
 * @returns {string}
 */
export function braid_json(strands, word, flip, modulus, gamma, q) {
    let deferred3_0;
    let deferred3_1;
    try {
        const ptr0 = passStringToWasm0(word, wasm.__wbindgen_malloc, wasm.__wbindgen_realloc);
        const len0 = WASM_VECTOR_LEN;
        const ptr1 = passArray64ToWasm0(gamma, wasm.__wbindgen_malloc);
        const len1 = WASM_VECTOR_LEN;
        const ret = wasm.braid_json(strands, ptr0, len0, flip, modulus, ptr1, len1, q);
        deferred3_0 = ret[0];
        deferred3_1 = ret[1];
        return getStringFromWasm0(ret[0], ret[1]);
    } finally {
        wasm.__wbindgen_free(deferred3_0, deferred3_1, 1);
    }
}

/**
 * @returns {Uint32Array}
 */
export function qou_mesh_moduli() {
    const ret = wasm.qou_mesh_moduli();
    var v1 = getArrayU32FromWasm0(ret[0], ret[1]).slice();
    wasm.__wbindgen_free(ret[0], ret[1] * 4, 4);
    return v1;
}

/**
 * @returns {string}
 */
export function qou_mesh_version() {
    let deferred1_0;
    let deferred1_1;
    try {
        const ret = wasm.qou_mesh_version();
        deferred1_0 = ret[0];
        deferred1_1 = ret[1];
        return getStringFromWasm0(ret[0], ret[1]);
    } finally {
        wasm.__wbindgen_free(deferred1_0, deferred1_1, 1);
    }
}
function __wbg_get_imports() {
    const import0 = {
        __proto__: null,
        __wbg___wbindgen_throw_6b64449b9b9ed33c: function(arg0, arg1) {
            throw new Error(getStringFromWasm0(arg0, arg1));
        },
        __wbindgen_cast_0000000000000001: function(arg0, arg1) {
            // Cast intrinsic for `Ref(String) -> Externref`.
            const ret = getStringFromWasm0(arg0, arg1);
            return ret;
        },
        __wbindgen_init_externref_table: function() {
            const table = wasm.__wbindgen_externrefs;
            const offset = table.grow(4);
            table.set(0, undefined);
            table.set(offset + 0, undefined);
            table.set(offset + 1, null);
            table.set(offset + 2, true);
            table.set(offset + 3, false);
        },
    };
    return {
        __proto__: null,
        "./qou_mesh_wasm_bg.js": import0,
    };
}

const MeshEngineFinalization = (typeof FinalizationRegistry === 'undefined')
    ? { register: () => {}, unregister: () => {} }
    : new FinalizationRegistry(ptr => wasm.__wbg_meshengine_free(ptr >>> 0, 1));

function getArrayI64FromWasm0(ptr, len) {
    ptr = ptr >>> 0;
    return getBigInt64ArrayMemory0().subarray(ptr / 8, ptr / 8 + len);
}

function getArrayU32FromWasm0(ptr, len) {
    ptr = ptr >>> 0;
    return getUint32ArrayMemory0().subarray(ptr / 4, ptr / 4 + len);
}

let cachedBigInt64ArrayMemory0 = null;
function getBigInt64ArrayMemory0() {
    if (cachedBigInt64ArrayMemory0 === null || cachedBigInt64ArrayMemory0.byteLength === 0) {
        cachedBigInt64ArrayMemory0 = new BigInt64Array(wasm.memory.buffer);
    }
    return cachedBigInt64ArrayMemory0;
}

let cachedBigUint64ArrayMemory0 = null;
function getBigUint64ArrayMemory0() {
    if (cachedBigUint64ArrayMemory0 === null || cachedBigUint64ArrayMemory0.byteLength === 0) {
        cachedBigUint64ArrayMemory0 = new BigUint64Array(wasm.memory.buffer);
    }
    return cachedBigUint64ArrayMemory0;
}

function getStringFromWasm0(ptr, len) {
    ptr = ptr >>> 0;
    return decodeText(ptr, len);
}

let cachedUint32ArrayMemory0 = null;
function getUint32ArrayMemory0() {
    if (cachedUint32ArrayMemory0 === null || cachedUint32ArrayMemory0.byteLength === 0) {
        cachedUint32ArrayMemory0 = new Uint32Array(wasm.memory.buffer);
    }
    return cachedUint32ArrayMemory0;
}

let cachedUint8ArrayMemory0 = null;
function getUint8ArrayMemory0() {
    if (cachedUint8ArrayMemory0 === null || cachedUint8ArrayMemory0.byteLength === 0) {
        cachedUint8ArrayMemory0 = new Uint8Array(wasm.memory.buffer);
    }
    return cachedUint8ArrayMemory0;
}

function passArray64ToWasm0(arg, malloc) {
    const ptr = malloc(arg.length * 8, 8) >>> 0;
    getBigUint64ArrayMemory0().set(arg, ptr / 8);
    WASM_VECTOR_LEN = arg.length;
    return ptr;
}

function passStringToWasm0(arg, malloc, realloc) {
    if (realloc === undefined) {
        const buf = cachedTextEncoder.encode(arg);
        const ptr = malloc(buf.length, 1) >>> 0;
        getUint8ArrayMemory0().subarray(ptr, ptr + buf.length).set(buf);
        WASM_VECTOR_LEN = buf.length;
        return ptr;
    }

    let len = arg.length;
    let ptr = malloc(len, 1) >>> 0;

    const mem = getUint8ArrayMemory0();

    let offset = 0;

    for (; offset < len; offset++) {
        const code = arg.charCodeAt(offset);
        if (code > 0x7F) break;
        mem[ptr + offset] = code;
    }
    if (offset !== len) {
        if (offset !== 0) {
            arg = arg.slice(offset);
        }
        ptr = realloc(ptr, len, len = offset + arg.length * 3, 1) >>> 0;
        const view = getUint8ArrayMemory0().subarray(ptr + offset, ptr + len);
        const ret = cachedTextEncoder.encodeInto(arg, view);

        offset += ret.written;
        ptr = realloc(ptr, len, offset, 1) >>> 0;
    }

    WASM_VECTOR_LEN = offset;
    return ptr;
}

function takeFromExternrefTable0(idx) {
    const value = wasm.__wbindgen_externrefs.get(idx);
    wasm.__externref_table_dealloc(idx);
    return value;
}

let cachedTextDecoder = new TextDecoder('utf-8', { ignoreBOM: true, fatal: true });
cachedTextDecoder.decode();
const MAX_SAFARI_DECODE_BYTES = 2146435072;
let numBytesDecoded = 0;
function decodeText(ptr, len) {
    numBytesDecoded += len;
    if (numBytesDecoded >= MAX_SAFARI_DECODE_BYTES) {
        cachedTextDecoder = new TextDecoder('utf-8', { ignoreBOM: true, fatal: true });
        cachedTextDecoder.decode();
        numBytesDecoded = len;
    }
    return cachedTextDecoder.decode(getUint8ArrayMemory0().subarray(ptr, ptr + len));
}

const cachedTextEncoder = new TextEncoder();

if (!('encodeInto' in cachedTextEncoder)) {
    cachedTextEncoder.encodeInto = function (arg, view) {
        const buf = cachedTextEncoder.encode(arg);
        view.set(buf);
        return {
            read: arg.length,
            written: buf.length
        };
    };
}

let WASM_VECTOR_LEN = 0;

let wasmModule, wasm;
function __wbg_finalize_init(instance, module) {
    wasm = instance.exports;
    wasmModule = module;
    cachedBigInt64ArrayMemory0 = null;
    cachedBigUint64ArrayMemory0 = null;
    cachedUint32ArrayMemory0 = null;
    cachedUint8ArrayMemory0 = null;
    wasm.__wbindgen_start();
    return wasm;
}

async function __wbg_load(module, imports) {
    if (typeof Response === 'function' && module instanceof Response) {
        if (typeof WebAssembly.instantiateStreaming === 'function') {
            try {
                return await WebAssembly.instantiateStreaming(module, imports);
            } catch (e) {
                const validResponse = module.ok && expectedResponseType(module.type);

                if (validResponse && module.headers.get('Content-Type') !== 'application/wasm') {
                    console.warn("`WebAssembly.instantiateStreaming` failed because your server does not serve Wasm with `application/wasm` MIME type. Falling back to `WebAssembly.instantiate` which is slower. Original error:\n", e);

                } else { throw e; }
            }
        }

        const bytes = await module.arrayBuffer();
        return await WebAssembly.instantiate(bytes, imports);
    } else {
        const instance = await WebAssembly.instantiate(module, imports);

        if (instance instanceof WebAssembly.Instance) {
            return { instance, module };
        } else {
            return instance;
        }
    }

    function expectedResponseType(type) {
        switch (type) {
            case 'basic': case 'cors': case 'default': return true;
        }
        return false;
    }
}

function initSync(module) {
    if (wasm !== undefined) return wasm;


    if (module !== undefined) {
        if (Object.getPrototypeOf(module) === Object.prototype) {
            ({module} = module)
        } else {
            console.warn('using deprecated parameters for `initSync()`; pass a single object instead')
        }
    }

    const imports = __wbg_get_imports();
    if (!(module instanceof WebAssembly.Module)) {
        module = new WebAssembly.Module(module);
    }
    const instance = new WebAssembly.Instance(module, imports);
    return __wbg_finalize_init(instance, module);
}

async function __wbg_init(module_or_path) {
    if (wasm !== undefined) return wasm;


    if (module_or_path !== undefined) {
        if (Object.getPrototypeOf(module_or_path) === Object.prototype) {
            ({module_or_path} = module_or_path)
        } else {
            console.warn('using deprecated parameters for the initialization function; pass a single object instead')
        }
    }

    if (module_or_path === undefined) {
        module_or_path = new URL('qou_mesh_wasm_bg.wasm', import.meta.url);
    }
    const imports = __wbg_get_imports();

    if (typeof module_or_path === 'string' || (typeof Request === 'function' && module_or_path instanceof Request) || (typeof URL === 'function' && module_or_path instanceof URL)) {
        module_or_path = fetch(module_or_path);
    }

    const { instance, module } = await __wbg_load(await module_or_path, imports);

    return __wbg_finalize_init(instance, module);
}

export { initSync, __wbg_init as default };

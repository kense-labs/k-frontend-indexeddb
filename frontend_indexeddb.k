namespace frontend_indexeddb;

import std;
import .internal.frontend_indexeddb_core;

struct IdbHandle {
    version: i64 = 1,
    open_tx: i64 = 0,
}

struct OpenResult {
    ok:            bool = false,
    rc:            i64  = 0,
    needs_upgrade: bool = false,
    version:       i64  = 0,
}

inline fn indexeddb_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_db_version_or_mode"; }
    if rc == 2 { return "version_error_downgrade"; }
    return "unknown_error";
}

inline fn open_store(db: IdbHandle&, req_ver: i64, tx_mode: i64) -> OpenResult {
    if req_ver <= 0 || db.version <= 0 || !frontend_indexeddb_core::valid_tx_mode(tx_mode) {
        return OpenResult { ok: false, rc: 1, .. };
    }
    if req_ver < db.version {
        return OpenResult { ok: false, rc: 2, version: db.version, .. };
    }
    let up = req_ver > db.version;
    if up { db.version = req_ver; }
    db.open_tx += 1;
    return OpenResult { ok: true, rc: 0, needs_upgrade: up, version: db.version };
}

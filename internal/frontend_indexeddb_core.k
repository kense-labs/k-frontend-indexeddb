namespace frontend_indexeddb_core;

inline fn valid_tx_mode(mode: i64) -> bool { return mode == 0 || mode == 1; } // 0=readonly, 1=readwrite

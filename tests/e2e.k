import std;
import frontend_indexeddb from "..";

fn main() {
    var db = frontend_indexeddb::IdbHandle { version: 2, open_tx: 0 };
    let r = frontend_indexeddb::open_store(db, 3, 1);
    assert(r.ok && r.needs_upgrade && db.version == 3 && db.open_tx == 1);

    let down = frontend_indexeddb::open_store(db, 2, 0);
    assert(!down.ok && down.rc == 2 && db.open_tx == 1);
    assert(frontend_indexeddb::indexeddb_diagnostic(down.rc) == "version_error_downgrade");

    let same = frontend_indexeddb::open_store(db, 3, 0);
    assert(same.ok && !same.needs_upgrade && db.open_tx == 2);
    print("E2E OK");
}

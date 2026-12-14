-- =====================================================
-- Wonder Chase | Obby Module: Merry Christmas
-- Di-load dinamis oleh Main.lua lewat loadstring(game:HttpGet(...))()
-- Return: table config obby ini
-- =====================================================
-- CATATAN:
--   - SPAWN_Y = 14.1 (dipakai untuk deteksi spawn ulang setelah Replay).
--   - Kalau mau teleport awal seperti TNS, tambahkan START_POS = Vector3.new(x, y, z).
-- =====================================================

return {
    TOTAL_TIME = 135, -- fallback, selalu di-override RANDOM_TIME
    SPAWN_Y = 14.1,
    PATH_GAME_START = {"Utility","ObbyColliders","GameStart"},
    PATH_GAME_STOP  = {"Utility","ObbyColliders","GameStop"},
    PATH_PORTAL     = {"Utility","Teleporters","Portal_to_Wc"},

    RANDOM_TIME = {130, 140}, -- override TOTAL_TIME random tiap lap
    ITEM_DELAY = 1.5, -- jeda (detik) antar item saat sweep, default 1 kalau tidak diisi
    FLOAT_TAGS = {"Pickup"},  -- float nyala saat menuju Pickup, mati saat menuju Checkpoint

    -- Hapus semua object bernama "Hammer" di seluruh workspace,
    -- yang lama maupun yang baru muncul belakangan (watch = true)
    DELETE_ITEMS = {
        {name = "Hammer", watch = true},
    },

    -- Satu zona berisi gabungan Pickups + Stickers (checkpoint):
    -- selalu ke item terdekat dulu, baik pickup maupun checkpoint.
    ZONE_SWEEP_MODE = true,
    ZONES = {
        {
            name = "Merry Christmas",
            folders = {
                {path = {"Pickups"}, tag = "Pickup"},
                {path = {"Stickers"}, tag = "Checkpoint"},
            }
        },
    },
}
